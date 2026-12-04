// Adapted from Xiph.Org libvorbis 1.3.7 lib/envelope.c. See LICENSE.

struct EnvelopeAmplitudePlan {
    struct Band {
        let firstBin: Int
        let weights: [Float]
        let scale: Float
        let preEcho: Float
        let postEcho: Float
    }

    let mdct: MDCTPlan
    let window: [Float]
    let finiteWindow: Bool
    let minimum: Float
    let maximumPenalty: Float
    let bands: [Band]

    init(kernel: Kernel, envelope: Int64, global: Int64, bands address: Int64) throws {
        mdct = try kernel.mdctPlan(envelope + 16)
        window = try kernel.floats(at: kernel.load(envelope + 48, Int64.self), count: 128)
        finiteWindow = window.allSatisfy(\.isFinite)
        minimum = try kernel.load(envelope + 12, Float.self)
        maximumPenalty = try kernel.load(global + 60, Float.self)
        bands = try (0..<7).map { band in
            let base = address + Int64(band) * 24
            let first = Int(try kernel.load(base, Int32.self))
            let length = Int(try kernel.load(base + 4, Int32.self))
            guard (0...32).contains(first), (0...32 - first).contains(length) else {
                throw KernelFault.invalidReferenceState
            }
            return Band(firstBin: first, weights: try kernel.floats(at: kernel.load(base + 8, Int64.self), count: length),
                        scale: try kernel.load(base + 16, Float.self),
                        preEcho: try kernel.load(global + 4 + Int64(band) * 4, Float.self),
                        postEcho: try kernel.load(global + 32 + Int64(band) * 4, Float.self))
        }
    }
}

extension Kernel {
    func envelopeAmplitude(_ envelope: Int64, _ global: Int64, _ input: Int64,
                           _ bands: Int64, _ filters: Int64) throws -> Int32 {
        let count = Int(try load(envelope + 4, Int32.self))
        let halfStretch = try load(envelope + 232, Int32.self) / 2
        guard count == 128, (0...12).contains(halfStretch) else {
            return try port__ve_amp(envelope, global, input, bands, filters)
        }

        let plan: EnvelopeAmplitudePlan
        if let cached = envelopeAmplitudePlans[envelope] {
            plan = cached
        } else {
            plan = try EnvelopeAmplitudePlan(kernel: self, envelope: envelope, global: global, bands: bands)
            guard plan.mdct.size == count else { return try port__ve_amp(envelope, global, input, bands, filters) }
            envelopeAmplitudePlans[envelope] = plan
        }
        var samples = try floats(at: input, count: count)
        var coefficients: [Float]
        if plan.finiteWindow, samples.allSatisfy({ $0 == 0 }) {
            // The envelope reads the transform through squared magnitudes.
            coefficients = consume samples
        } else {
            for i in samples.indices { samples[i] *= plan.window[i] }
            coefficients = plan.mdct.forward(samples)
        }
        let minimum = plan.minimum
        let maximumPenalty = plan.maximumPenalty
        var penalty = maximumPenalty - Float(halfStretch - 2)
        if penalty < 0 { penalty = 0 }
        if penalty > maximumPenalty { penalty = maximumPenalty }

        let nearIndex = try load(filters + 140, Int32.self)
        guard (0..<15).contains(nearIndex) else { throw KernelFault.invalidReferenceState }
        let first = coefficients[0]
        let second = Double(coefficients[1])
        let third = Double(coefficients[2])
        let energy = Float(Double(first * first) + 0.7 * second * second + 0.2 * third * third)
        let previousPartial = try load(filters + 136, Float.self)
        let accumulated: Float
        if nearIndex == 0 {
            accumulated = previousPartial + energy
            try store(filters + 136, energy)
        } else {
            accumulated = try load(filters + 132, Float.self) + energy
            try store(filters + 136, previousPartial + energy)
        }
        let nearAddress = filters + 72 + Int64(nearIndex) * 4
        let oldest = try load(nearAddress, Float.self)
        try store(filters + 132, accumulated - oldest)
        try store(nearAddress, energy)
        try store(filters + 140, nearIndex == 14 ? Int32(0) : nearIndex + 1)

        var decay = Float(Double(envelopeDecibels(Float(Double(accumulated) * (1.0 / 16)))) * 0.5 - 15)
        for bin in 0..<(count / 4) {
            let a = coefficients[2 * bin]
            let b = coefficients[2 * bin + 1]
            var power = envelopeDecibels(a * a + b * b) * 0.5
            if power < decay { power = decay }
            if power < minimum { power = minimum }
            coefficients[bin] = power
            decay -= 8
        }

        let stretch = Int(max(2, halfStretch))
        var result: Int32 = 0
        for (band, model) in plan.bands.enumerated() {
            var amplitude: Float = 0
            for i in model.weights.indices {
                amplitude += coefficients[model.firstBin + i] * model.weights[i]
            }
            amplitude *= model.scale

            let filter = filters + Int64(band) * 144
            let history = try updateEnvelopeBand(filter, amplitude: amplitude, stretch: stretch)
            let postMaximum = amplitude < history.previous ? history.previous : amplitude
            let postMinimum = amplitude > history.previous ? history.previous : amplitude
            if postMaximum - history.maximum > model.preEcho + penalty { result |= 5 }
            if postMinimum - history.minimum < model.postEcho - penalty { result |= 2 }
        }
        return result
    }

    private func envelopeDecibels(_ power: Float) -> Float {
        Float(power.bitPattern & 0x7fffffff) * Float(bitPattern: 893429953)
            - Float(bitPattern: 1144989552)
    }
}

// Adapted from Xiph.Org libvorbis 1.3.7 lib/envelope.c. See LICENSE.
extension Kernel {
    func checkedEnvelopeSearch(_ state: Int64) throws -> Int64? {
        let info = try load(displaced(state, 8), Int64.self)
        let setup = try load(displaced(info, 48), Int64.self)
        let backend = try load(displaced(state, 136), Int64.self)
        let envelope = try load(backend, Int64.self)
        let channels = Int(try load(envelope, Int32.self))
        let step = try load(displaced(envelope, 8), Int32.self)
        let width = try load(displaced(envelope, 4), Int32.self)
        let mode = try load(displaced(state, 64), Int64.self)
        guard width == 128, step == 64, (1...8).contains(channels), (0...1).contains(mode) else { return nil }

        let currentField = try displaced(envelope, 256)
        let current = try load(currentField, Int64.self)
        let first = max(0, Int32(truncatingIfNeeded: current / Int64(step)))
        let available = try load(displaced(state, 36), Int32.self)
        let last = available / step &- 4

        let storageField = try displaced(envelope, 248)
        let markField = try displaced(envelope, 240)
        let required = Int64(last &+ 6)
        var mark = try load(markField, Int64.self)
        if required > (try load(storageField, Int64.self)) {
            try store(storageField, required)
            mark = try port_realloc(mark, required * 4)
            try store(markField, mark)
        }

        if first < last {
            let planes = try load(displaced(state, 16), Int64.self)
            let inputs = try int64s(at: planes, count: channels)
            let stretchField = try displaced(envelope, 232)
            let band = try displaced(envelope, 56)
            let filters = try load(displaced(envelope, 224), Int64.self)
            let global = try displaced(setup, 4944)
            for index in Int64(first)..<Int64(last) {
                let stretch = try load(stretchField, Int32.self) &+ 1
                try store(stretchField, min(stretch, 24))
                var flags: Int32 = 0
                let offset = index * Int64(step) * 4
                for channel in inputs.indices {
                    let input = try displaced(inputs[channel], offset)
                    let filter = try displaced(filters, Int64(channel) * 7 * 144)
                    flags |= try envelopeAmplitude(envelope, global, input, band, filter)
                }
                try store(displaced(mark, (index + 2) * 4), Int32(0))
                if flags & 1 != 0 {
                    try store(displaced(mark, index * 4), Int32(1))
                    try store(displaced(mark, (index + 1) * 4), Int32(1))
                }
                if flags & 2 != 0 {
                    try store(displaced(mark, index * 4), Int32(1))
                    if index > 0 { try store(displaced(mark, (index - 1) * 4), Int32(1)) }
                }
                if flags & 4 != 0 { try store(stretchField, Int32(-1)) }
            }
        }

        let next = Int64(last &* step)
        try store(currentField, next)
        let center = try load(displaced(state, 80), Int64.self)
        let short = try load(setup, Int64.self)
        let long = try load(displaced(setup, 8), Int64.self)
        let block = mode == 0 ? short : long
        let threshold = center &+ block / 4 &+ long / 2 &+ short / 4
        let cursorField = try displaced(envelope, 272)
        var cursor = try load(cursorField, Int64.self)
        let limit = next &- Int64(step)
        while cursor < limit {
            if cursor >= threshold { return 1 }
            try store(cursorField, cursor)
            let flag = try load(displaced(mark, cursor / Int64(step) * 4), Int32.self)
            if flag != 0, cursor > center {
                try store(displaced(envelope, 264), cursor)
                return 0
            }
            cursor = cursor &+ Int64(step)
        }
        return -1
    }
}
