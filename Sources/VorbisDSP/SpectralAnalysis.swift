// Adapted from Xiph.Org libvorbis 1.3.7 lib/mapping0.c and lib/window.c. See LICENSE.

// Preserve the correction used when tuning the reference psychoacoustic model.
private let decibelCorrection = 0.345

@inline(__always)
private func decibels(_ sample: Float) -> Float {
    Float(sample.bitPattern & 0x7fff_ffff) * Float(bitPattern: 893429953) - Float(bitPattern: 1144989552)
}

@inline(__always)
private func analysisLevel(_ real: Float, _ imaginary: Float, scale: Float) -> Float {
    let power = real * real + imaginary * imaginary
    return Float(Double(scale + 0.5 * decibels(power)) + decibelCorrection)
}

struct SilentStereoAnalysis {
    let coefficients: [Float]
    let levels: [Float]
    let peak: Float
}

extension Kernel {
    func analyzeChannel(_ block: Int64, _ backend: Int64, _ setup: Int64, _ size: Int32,
                        _ channel: Int32, _ workPlanes: Int64, _ mdctPlanes: Int64,
                        _ localPeaks: Int64) throws -> Float {
        let count = Int(size)
        let current = try load(block + 56, Int64.self)
        let previous = current == 0 ? 0 : try load(block + 48, Int64.self)
        let next = current == 0 ? 0 : try load(block + 64, Int64.self)
        guard (0...1).contains(current), (0...1).contains(previous), (0...1).contains(next),
              (64...8192).contains(count), count.nonzeroBitCount == 1, (0..<255).contains(channel) else {
            throw KernelFault.invalidReferenceState
        }
        let channelOffset = 8 * Int64(channel)
        let pcmPlanes = try load(block, Int64.self)
        let pcm = try load(displaced(pcmPlanes, channelOffset), Int64.self)
        let bytes = Int64(count) * 2
        let work = try port__vorbis_block_alloc(block, bytes)
        try store(displaced(workPlanes, channelOffset), work)
        let mdct = try port__vorbis_block_alloc(block, bytes)
        try store(displaced(mdctPlanes, channelOffset), mdct)
        let samples = try windowedAnalysisSamples(pcm, count: count, setup: setup, windows: backend + 8,
                                                  previous: previous, next: next)

        let transforms = try load(backend + 16 + current * 8, Int64.self)
        let mdctPlan = try mdctPlan(load(transforms, Int64.self))
        let fft = try fftPlan(backend + 32 + current * 24)
        guard mdctPlan.size == count, fft.size == count else { throw KernelFault.invalidReferenceState }
        let coefficients = mdctPlan.forward(samples)
        try writeFloats(coefficients, at: mdct)

        // The FFT can reuse the input storage after the MDCT has read it.
        return try storeAnalysisSpectrum(fft.transform(consume samples), coefficients: coefficients,
                                         at: pcm, localPeaks: localPeaks, channel: channel)
    }

    func analyzeStereoChannels(_ block: Int64, _ backend: Int64, _ setup: Int64, _ size: Int32,
                               _ workPlanes: Int64, _ mdctPlanes: Int64, _ localPeaks: Int64) throws
        -> (left: Float, right: Float, silent: Bool)? {
        let count = Int(size)
        let current = try load(block + 56, Int64.self)
        let previous = current == 0 ? 0 : try load(block + 48, Int64.self)
        let next = current == 0 ? 0 : try load(block + 64, Int64.self)
        guard (0...1).contains(current), (0...1).contains(previous), (0...1).contains(next),
              (64...8192).contains(count), count.nonzeroBitCount == 1 else {
            return nil
        }
        let planes = try load(block, Int64.self)
        let left = try load(planes, Int64.self)
        let right = try load(displaced(planes, 8), Int64.self)
        let channelBytes = Int64(count) * 4
        guard rangesAreDisjoint(left, channelBytes, right, channelBytes) else { return nil }
        let transforms = try load(backend + 16 + current * 8, Int64.self)
        let mdct = try mdctPlan(load(transforms, Int64.self))
        let fft = try fftPlan(backend + 32 + current * 24)
        guard mdct.size == count, fft.size == count else { return nil }

        func prepareInput(_ pcm: Int64, offset: Int64) throws -> (samples: [Float], coefficientsAt: Int64) {
            let bytes = Int64(count) * 2
            let work = try port__vorbis_block_alloc(block, bytes)
            try store(displaced(workPlanes, offset), work)
            let destination = try port__vorbis_block_alloc(block, bytes)
            try store(displaced(mdctPlanes, offset), destination)
            let samples = try windowedAnalysisSamples(pcm, count: count, setup: setup, windows: backend + 8,
                                                      previous: previous, next: next)
            return (samples, destination)
        }

        let first = try prepareInput(left, offset: 0)
        let second = try prepareInput(right, offset: 8)
        let half = count / 2
        let scale = Float(Double(decibels(4 / Float(count))) + decibelCorrection)
        if first.samples.allSatisfy({ $0.bitPattern == 0 }),
           second.samples.allSatisfy({ $0.bitPattern == 0 }) {
            let silence: SilentStereoAnalysis
            if let cached = silentStereoAnalysis[count] {
                silence = cached
            } else {
                // Both transforms of positive zero contain only signed zeros.
                let dc = Float(Double(scale + decibels(0)) + decibelCorrection)
                let level = analysisLevel(0, 0, scale: scale)
                let logMDCT = Float(Double(decibels(0)) + decibelCorrection)
                var levels: [Float] = [dc]
                levels.reserveCapacity(count)
                levels.append(contentsOf: repeatElement(level, count: half - 1))
                levels.append(contentsOf: repeatElement(logMDCT, count: half))
                let peak = min(0, max(dc, level))
                silence = SilentStereoAnalysis(coefficients: mdct.forward(first.samples), levels: levels, peak: peak)
                silentStereoAnalysis[count] = silence
            }
            try writeFloats(silence.coefficients, at: first.coefficientsAt)
            try writeFloats(silence.coefficients, at: second.coefficientsAt)
            try writeFloats(silence.levels, at: left)
            try store(localPeaks, silence.peak)
            try writeFloats(silence.levels, at: right)
            try store(displaced(localPeaks, 4), silence.peak)
            return (silence.peak, silence.peak, true)
        }
        let leftCoefficients = mdct.forward(first.samples)
        let rightCoefficients = mdct.forward(second.samples)
        try writeFloats(leftCoefficients, at: first.coefficientsAt)
        try writeFloats(rightCoefficients, at: second.coefficientsAt)
        let input = first.samples.indices.map { SIMD2(first.samples[$0], second.samples[$0]) }
        let spectrum = fft.transformPaired(consume input)
        let dcLeft = Float(Double(scale + decibels(spectrum[0].x)) + decibelCorrection)
        let dcRight = Float(Double(scale + decibels(spectrum[0].y)) + decibelCorrection)
        var leftPeak = dcLeft
        var rightPeak = dcRight
        var leftLevels: [Float] = []
        var rightLevels: [Float] = []
        leftLevels.reserveCapacity(count)
        rightLevels.reserveCapacity(count)
        leftLevels.append(dcLeft)
        rightLevels.append(dcRight)
        for bin in 1..<half {
            let real = spectrum[2 * bin - 1]
            let imaginary = spectrum[2 * bin]
            let leftLevel = analysisLevel(real.x, imaginary.x, scale: scale)
            let rightLevel = analysisLevel(real.y, imaginary.y, scale: scale)
            leftLevels.append(leftLevel)
            rightLevels.append(rightLevel)
            if leftLevel > leftPeak { leftPeak = leftLevel }
            if rightLevel > rightPeak { rightPeak = rightLevel }
        }
        for bin in 0..<half {
            leftLevels.append(Float(Double(decibels(leftCoefficients[bin])) + decibelCorrection))
            rightLevels.append(Float(Double(decibels(rightCoefficients[bin])) + decibelCorrection))
        }
        if leftPeak > 0 { leftPeak = 0 }
        if rightPeak > 0 { rightPeak = 0 }
        try writeFloats(leftLevels, at: left)
        try store(localPeaks, leftPeak)
        try writeFloats(rightLevels, at: right)
        try store(displaced(localPeaks, 4), rightPeak)
        return (leftPeak, rightPeak, false)
    }

    func silentStereoFloorIsAbsent(_ setup: Int64, backend: Int64, mapping: Int64,
                                   submap: Int32) throws -> Bool {
        guard (0..<16).contains(submap) else { return false }
        let floor = Int64(try load(mapping + 1028 + Int64(submap) * 4, Int32.self))
        let count = Int64(try load(setup + 24, Int32.self))
        guard count > 0, (0..<count).contains(floor), try load(setup + 1320 + floor * 4, Int32.self) == 1 else {
            return false
        }
        let lookups = try load(backend + 88, Int64.self)
        let lookup = try load(lookups + floor * 8, Int64.self)
        let info = try load(lookup + 1296, Int64.self)
        let attenuation = try load(info + 1112, Float.self)
        let logMDCT = Float(Double(decibels(0)) + decibelCorrection)
        let loudestAudibleMask = logMDCT + attenuation
        // A floor fit requires an audible bin with a nonzero quantized level.
        return loudestAudibleMask * floorFitQuantizationScale + 1023.5 < 1
    }

    @inline(__always)
    private func storeAnalysisSpectrum(_ input: consuming [Float], coefficients: [Float], at pcm: Int64,
                                       localPeaks: Int64, channel: Int32) throws -> Float {
        var spectrum = consume input
        let count = spectrum.count
        let scale = Float(Double(decibels(4 / Float(count))) + decibelCorrection)
        let dc = Float(Double(scale + decibels(spectrum[0])) + decibelCorrection)
        spectrum[0] = dc
        var peak = dc
        for bin in 1..<coefficients.count {
            let real = spectrum[2 * bin - 1]
            let imaginary = spectrum[2 * bin]
            let level = analysisLevel(real, imaginary, scale: scale)
            spectrum[bin] = level
            if level > peak { peak = level }
        }
        for (bin, coefficient) in coefficients.enumerated() {
            spectrum[coefficients.count + bin] = Float(Double(decibels(coefficient)) + decibelCorrection)
        }
        if peak > 0 { peak = 0 }
        try writeFloats(spectrum, at: pcm)
        try store(displaced(localPeaks, 4 * Int64(channel)), peak)
        return peak
    }

    private func windowedAnalysisSamples(_ pcm: Int64, count: Int, setup: Int64, windows: Int64,
                                         previous: Int64, next: Int64) throws -> [Float] {
        let previousSize = try load(setup + previous * 8, Int64.self)
        let nextSize = try load(setup + next * 8, Int64.self)
        guard (64...8192).contains(previousSize), (64...8192).contains(nextSize),
              previousSize <= count, nextSize <= count,
              previousSize.nonzeroBitCount == 1, nextSize.nonzeroBitCount == 1 else {
            throw KernelFault.invalidReferenceState
        }
        let leftIndex = try load(windows + previous * 4, Int32.self)
        let rightIndex = try load(windows + next * 4, Int32.self)
        guard (0...7).contains(leftIndex), (0...7).contains(rightIndex) else {
            throw KernelFault.invalidReferenceState
        }
        let leftCount = Int(previousSize) / 2
        let rightCount = Int(nextSize) / 2
        let left = try windowWeights(leftIndex, count: leftCount)
        if previousSize == count, nextSize == count, leftIndex == rightIndex,
           let windowed = try readSymmetricWindow(at: pcm, weights: left) {
            return windowed
        }
        var samples = try floats(at: pcm, count: count)
        let right: [Float]
        if leftIndex == rightIndex && leftCount == rightCount {
            right = left
        } else {
            right = try windowWeights(rightIndex, count: rightCount)
        }
        let leftStart = (samples.count - Int(previousSize)) / 4
        let rightStart = samples.count / 2 + (samples.count - Int(nextSize)) / 4
        let rightEnd = rightStart + rightCount
        for i in 0..<leftStart { samples[i] = 0 }
        for i in 0..<leftCount { samples[leftStart + i] *= left[i] }
        for i in 0..<rightCount { samples[rightStart + i] *= right[rightCount - 1 - i] }
        for i in rightEnd..<samples.count { samples[i] = 0 }
        return samples
    }
}
