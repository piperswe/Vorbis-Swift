// Adapted from Xiph.Org libvorbis 1.3.7 lib/mapping0.c and lib/window.c. See LICENSE.

// Preserve the correction used when tuning the reference psychoacoustic model.
private let decibelCorrection = 0.345

@inline(__always)
private func decibels(_ sample: Float) -> Float {
    Float(sample.bitPattern & 0x7fff_ffff) * Float(bitPattern: 893429953) - Float(bitPattern: 1144989552)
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
        var samples = try floats(at: pcm, count: count)
        try applyAnalysisWindow(&samples, setup: setup, windows: backend + 8, previous: previous, next: next)

        let transforms = try load(backend + 16 + current * 8, Int64.self)
        let mdctPlan = try mdctPlan(load(transforms, Int64.self))
        let fft = try fftPlan(backend + 32 + current * 24)
        guard mdctPlan.size == count, fft.size == count else { throw KernelFault.invalidReferenceState }
        try writeFloats(mdctPlan.forward(samples), at: mdct)

        let spectrum = fft.transform(samples)
        let scale = Float(Double(decibels(4 / Float(count))) + decibelCorrection)
        var logSpectrum = [Float](repeating: 0, count: count / 2)
        let dc = Float(Double(scale + decibels(spectrum[0])) + decibelCorrection)
        logSpectrum[0] = dc
        var peak = dc
        for bin in 1..<logSpectrum.count {
            let real = spectrum[2 * bin - 1]
            let imaginary = spectrum[2 * bin]
            let power = real * real + imaginary * imaginary
            let level = Float(Double(scale + 0.5 * decibels(power)) + decibelCorrection)
            logSpectrum[bin] = level
            if level > peak { peak = level }
        }
        if peak > 0 { peak = 0 }
        try writeFloats(logSpectrum, at: pcm)
        try store(displaced(localPeaks, 4 * Int64(channel)), peak)
        return peak
    }

    private func applyAnalysisWindow(_ samples: inout [Float], setup: Int64, windows: Int64,
                                     previous: Int64, next: Int64) throws {
        let previousSize = try load(setup + previous * 8, Int64.self)
        let nextSize = try load(setup + next * 8, Int64.self)
        guard (64...8192).contains(previousSize), (64...8192).contains(nextSize),
              previousSize <= samples.count, nextSize <= samples.count,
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
        let left = try floats(at: port__vorbis_window_get(leftIndex), count: leftCount)
        let right = try floats(at: port__vorbis_window_get(rightIndex), count: rightCount)
        let leftStart = (samples.count - Int(previousSize)) / 4
        let rightStart = samples.count / 2 + (samples.count - Int(nextSize)) / 4
        let rightEnd = rightStart + rightCount
        for i in 0..<leftStart { samples[i] = 0 }
        for i in 0..<leftCount { samples[leftStart + i] *= left[i] }
        for i in 0..<rightCount { samples[rightStart + i] *= right[rightCount - 1 - i] }
        for i in rightEnd..<samples.count { samples[i] = 0 }
    }

    func logMDCT(_ coefficients: Int64, _ output: Int64, _ blockSize: Int32) throws {
        let samples = try floats(at: coefficients, count: Int(blockSize) / 2)
        try writeFloats(samples.map { Float(Double(decibels($0)) + decibelCorrection) }, at: output)
    }
}
