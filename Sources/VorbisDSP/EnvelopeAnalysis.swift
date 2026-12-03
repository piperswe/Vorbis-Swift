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
    let minimum: Float
    let maximumPenalty: Float
    let bands: [Band]

    init(kernel: Kernel, envelope: Int64, global: Int64, bands address: Int64) throws {
        mdct = try kernel.mdctPlan(envelope + 16)
        window = try kernel.floats(at: kernel.load(envelope + 48, Int64.self), count: 128)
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
        for i in samples.indices { samples[i] *= plan.window[i] }
        var coefficients = plan.mdct.forward(samples)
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
            let ringSize = 17
            let history = try floats(at: filter, count: ringSize)
            let current = Int(try load(filter + 68, Int32.self))
            guard history.indices.contains(current) else { throw KernelFault.invalidReferenceState }
            var index = current == 0 ? ringSize - 1 : current - 1
            let previous = history[index]
            let postMaximum = amplitude < previous ? previous : amplitude
            let postMinimum = amplitude > previous ? previous : amplitude
            var preMaximum: Float = -99999
            var preMinimum: Float = 99999
            for _ in 0..<stretch {
                index = index == 0 ? ringSize - 1 : index - 1
                let value = history[index]
                if preMaximum < value { preMaximum = value }
                if preMinimum > value { preMinimum = value }
            }
            try store(filter + Int64(current) * 4, amplitude)
            try store(filter + 68, Int32(current == ringSize - 1 ? 0 : current + 1))

            if postMaximum - preMaximum > model.preEcho + penalty { result |= 5 }
            if postMinimum - preMinimum < model.postEcho - penalty { result |= 2 }
        }
        return result
    }

    private func envelopeDecibels(_ power: Float) -> Float {
        Float(power.bitPattern & 0x7fffffff) * Float(bitPattern: 893429953)
            - Float(bitPattern: 1144989552)
    }
}
