// Adapted from Xiph.Org libvorbis 1.3.7 lib/psy.c. See LICENSE.

private struct ToneCurve {
    let posts: [Float]
    let start: Int
    let end: Int
}

struct ToneMaskPlan {
    private static let bands = 17
    private static let levels = 8
    private static let curveSize = 56
    private static let curveCenter = Float(16)
    private static let noSeed = Float(-9999)

    private struct MaskSpan {
        let endPosition: Int
        let endBin: Int
    }

    private let curves: [ToneCurve]
    private let octave: [Int64]
    private let maskSpans: [MaskSpan]
    private let seedStart: Int
    private let threshold: [Float]
    private let firstOctave: Int64
    private let octaveShift: Int64
    private let linesPerEighth: Int
    private let lines: Int
    private let adjustment: Float
    private let minimumAttenuation: Float
    private let absoluteLimit: Float
    private let maximumCurveDB: Float

    init(kernel: Kernel, lookup: Int64, count: Int, lines: Int) throws {
        let info = try kernel.load(lookup + 8, Int64.self)
        let toneCurves = try kernel.load(lookup + 16, Int64.self)
        let thresholdAddress = try kernel.load(lookup + 32, Int64.self)
        let octaveAddress = try kernel.load(lookup + 40, Int64.self)
        firstOctave = try kernel.load(lookup + 56, Int64.self)
        octaveShift = try kernel.load(lookup + 64, Int64.self)
        linesPerEighth = Int(try kernel.load(lookup + 72, Int32.self))
        guard (1...lines).contains(linesPerEighth), (0..<64).contains(octaveShift) else {
            throw KernelFault.invalidReferenceState
        }
        self.lines = lines
        octave = try kernel.int64s(at: octaveAddress, count: count)
        seedStart = Int(clamping: octave[0] &- firstOctave &- Int64(linesPerEighth >> 1))
        maskSpans = try Self.makeMaskSpans(octave, start: seedStart, firstOctave: firstOctave, lines: lines)
        threshold = try kernel.floats(at: thresholdAddress, count: count)
        adjustment = try kernel.load(info + 4, Float.self)
        minimumAttenuation = try kernel.load(info + 8, Float.self)
        absoluteLimit = try kernel.load(info + 32, Float.self)
        maximumCurveDB = try kernel.load(info + 496, Float.self)

        var decodedCurves: [ToneCurve] = []
        decodedCurves.reserveCapacity(Self.bands * Self.levels)
        for band in try kernel.int64s(at: toneCurves, count: Self.bands) {
            for address in try kernel.int64s(at: band, count: Self.levels) {
                let posts = try kernel.floats(at: address, count: Self.curveSize + 2)
                let start = Int(kernel.truncateInteger(posts[0], Int32.self))
                let end = Int(kernel.truncateInteger(posts[1], Int32.self))
                guard (0...Self.curveSize).contains(start), (0...Self.curveSize).contains(end) else {
                    throw KernelFault.invalidReferenceState
                }
                decodedCurves.append(.init(posts: posts, start: start, end: end))
            }
        }
        curves = decodedCurves
    }

    func mask(_ spectrum: [Float], globalPeak: Float, localPeak: Float) throws -> [Float] {
        let offset = maximumCurveDB - globalPeak
        var attenuation = localPeak + adjustment
        if attenuation < minimumAttenuation { attenuation = minimumAttenuation }
        var mask = threshold.map { $0 + attenuation }
        var seeds = [Float](repeating: Self.noSeed, count: lines)

        var bin = 0
        while bin < spectrum.count {
            var peak = spectrum[bin]
            let position = octave[bin]
            while bin + 1 < octave.count && octave[bin + 1] == position {
                bin += 1
                if spectrum[bin] > peak { peak = spectrum[bin] }
            }
            if peak + 6 > mask[bin] {
                let band = Int(clamping: position >> octaveShift).clamped(to: 0...(Self.bands - 1))
                let choice = (Double(peak + offset) - 30) * Double(Float(0.1))
                // Out-of-range Int32 values and NaNs use the first tone curve.
                let last = Self.levels - 1
                let level = choice >= 1 && choice < Double(Int32.max) + 1
                    ? (choice >= Double(last) ? last : Int(choice))
                    : 0
                let curve = curves[band * Self.levels + level]
                let center = Float(Int32(truncatingIfNeeded: position &- firstOctave))
                let first = center + (curve.posts[0] - Self.curveCenter) * Float(linesPerEighth)
                    - Float(linesPerEighth >> 1)
                var seed = Int(Int32(exactly: first.rounded(.towardZero)) ?? .min)
                for post in curve.start..<max(curve.start, curve.end) {
                    if seed > 0 {
                        guard seed < lines else { throw KernelFault.invalidAddress }
                        let candidate = peak + curve.posts[post + 2]
                        if seeds[seed] < candidate { seeds[seed] = candidate }
                    }
                    seed += linesPerEighth
                    if seed >= lines { break }
                }
            }
            bin += 1
        }

        let runs = chaseSeedRuns(seeds)
        applySeedRuns(runs, to: &mask)
        return mask
    }

    private typealias SeedRun = (index: Int, amplitude: Float)

    private func chaseSeedRuns(_ seeds: [Float]) -> [SeedRun] {
        var stack: [SeedRun] = []
        stack.reserveCapacity(seeds.count)
        for (index, amplitude) in seeds.enumerated() {
            while stack.count >= 2 {
                let last = stack[stack.count - 1]
                let previous = stack[stack.count - 2]
                if amplitude < last.amplitude || index >= last.index + linesPerEighth
                    || !(last.amplitude <= previous.amplitude) || index >= previous.index + linesPerEighth {
                    break
                }
                stack.removeLast()
            }
            stack.append((index, amplitude))
        }
        // The chase stack can be compacted in place. Its indices become
        // exclusive run ends as each original entry is consumed.
        var endOfPreviousRun = 0
        var runCount = 0
        for index in stack.indices {
            let entry = stack[index]
            let end: Int
            if index + 1 < stack.count && stack[index + 1].amplitude > entry.amplitude {
                end = stack[index + 1].index
            } else {
                end = min(seeds.count, entry.index + linesPerEighth + 1)
            }
            guard end > endOfPreviousRun else { continue }
            if runCount > 0, stack[runCount - 1].amplitude.bitPattern == entry.amplitude.bitPattern {
                stack[runCount - 1].index = end
            } else {
                stack[runCount] = (end, entry.amplitude)
                runCount += 1
            }
            endOfPreviousRun = end
        }
        stack.removeLast(stack.count - runCount)
        return stack
    }

    private static func makeMaskSpans(_ octave: [Int64], start: Int, firstOctave: Int64,
                                      lines: Int) throws -> [MaskSpan] {
        var spans: [MaskSpan] = []
        var bin = 0
        var position = start
        while bin + 1 < octave.count {
            let next = Int(clamping: ((octave[bin] &+ octave[bin + 1]) >> 1) &- firstOctave)
            guard (0..<lines).contains(position), next < lines else { throw KernelFault.invalidAddress }
            position = max(position, next)

            let lastOctave = Int64(position) &+ firstOctave
            let firstBin = bin
            while bin < octave.count && octave[bin] <= lastOctave { bin += 1 }
            guard bin > firstBin else { throw KernelFault.invalidReferenceState }
            spans.append(MaskSpan(endPosition: position, endBin: bin))
        }
        return spans
    }

    private func applySeedRuns(_ runs: [SeedRun], to mask: inout [Float]) {
        var bin = 0
        var run = 0
        var position = seedStart
        for span in maskSpans {
            while runs[run].index <= position { run += 1 }
            var minimum = runs[run].amplitude
            if minimum > absoluteLimit { minimum = absoluteLimit }
            while position < span.endPosition {
                if runs[run].index == position + 1 { run += 1 }
                let seed = runs[run].amplitude
                if (seed > Self.noSeed && seed < minimum) || minimum == Self.noSeed { minimum = seed }
                position = min(span.endPosition, runs[run].index - 1)
            }
            for index in bin..<span.endBin {
                if mask[index] < minimum { mask[index] = minimum }
            }
            bin = span.endBin
        }

        let minimum = runs[runs.count - 1].amplitude
        for index in bin..<mask.count {
            if mask[index] < minimum { mask[index] = minimum }
        }
    }
}

private extension Int {
    func clamped(to range: ClosedRange<Int>) -> Int {
        Swift.min(Swift.max(self, range.lowerBound), range.upperBound)
    }
}

extension Kernel {
    func toneMask(_ lookup: Int64, _ logFFT: Int64, _ logMask: Int64,
                  _ globalPeak: Float, _ localPeak: Float) throws {
        let count = Int(try load(lookup, Int32.self))
        let lines = Int(try load(lookup + 76, Int32.self))
        guard (1...4096).contains(count), (1...(1 << 18)).contains(lines) else {
            return try port__vp_tonemask(lookup, logFFT, logMask, globalPeak, localPeak)
        }
        let plan: ToneMaskPlan
        if let cached = toneMaskPlans[lookup] {
            plan = cached
        } else {
            plan = try ToneMaskPlan(kernel: self, lookup: lookup, count: count, lines: lines)
            toneMaskPlans[lookup] = plan
        }
        try writeFloats(plan.mask(floats(at: logFFT, count: count), globalPeak: globalPeak, localPeak: localPeak),
                        at: logMask)
    }

    func mixNoiseAndTone(_ lookup: Int64, _ noiseAddress: Int64, _ toneAddress: Int64,
                         _ offset: Int32, _ maskAddress: Int64, _ mdctAddress: Int64,
                         _ logMDCTAddress: Int64) throws {
        let count = Int(try load(lookup, Int32.self))
        guard (0...2).contains(offset), (1...4096).contains(count) else {
            return try port__vp_offset_and_mix(lookup, noiseAddress, toneAddress, offset,
                                              maskAddress, mdctAddress, logMDCTAddress)
        }
        let info = try load(lookup + 8, Int64.self)
        let toneAttenuation = try load(info + 12 + Int64(offset) * 4, Float.self)
        let maximumNoise = try load(info + 108, Float.self)
        let offsets = try load(lookup + 24, Int64.self)
        let noiseOffset = try load(offsets + Int64(offset) * 8, Int64.self)

        let tone = try floats(at: toneAddress, count: count)
        let compensation = try floats(at: noiseOffset, count: count)
        var noise = try floats(at: noiseAddress, count: count)
        for bin in noise.indices {
            let value = noise[bin] + compensation[bin]
            noise[bin] = value > maximumNoise ? maximumNoise : value
        }
        let mask = tone.indices.map { bin in
            let tonal = tone[bin] + toneAttenuation
            return noise[bin] < tonal ? tonal : noise[bin]
        }
        try writeFloats(mask, at: maskAddress)
        if offset == 1 {
            let scale = Double(try load(lookup + 88, Float.self))
            let logMDCT = try floats(at: logMDCTAddress, count: count)
            var mdct = try floats(at: mdctAddress, count: count)
            let threshold = Float(-17.2)
            for bin in mdct.indices {
                let value = noise[bin] - logMDCT[bin]
                let above = value > threshold
                let slope = above ? 0.005 : 0.0003
                let adjustment = Float(1 - Double(value - threshold) * slope * scale)
                mdct[bin] *= above && adjustment < 0 ? 0.0001 : adjustment
            }
            try writeFloats(mdct, at: mdctAddress)
        }
    }
}
