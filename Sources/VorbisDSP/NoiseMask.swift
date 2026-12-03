// Adapted from Xiph.Org libvorbis 1.3.7 lib/psy.c. See LICENSE.

private struct NoiseFit {
    private let intercept: Float
    private let slope: Float
    private let determinant: Float

    init() {
        intercept = 0
        slope = 0
        determinant = 1
    }

    init(_ totals: SIMD8<Float>) {
        let weight = totals[0], x = totals[1], xx = totals[2], y = totals[3], xy = totals[4]
        intercept = y * xx - x * xy
        slope = weight * xy - x * y
        determinant = weight * xx - x * x
    }

    @inline(__always)
    func value(at index: Int) -> Float {
        (intercept + Float(index) * slope) / determinant
    }
}

extension Kernel {
    func barkNoiseMask(_ count: Int32, _ bounds: Int64, _ spectrum: Int64, _ output: Int64,
                       _ offset: Float, _ fixedWindow: Int32) throws {
        let size = Int(count)
        guard (1...4096).contains(size) else { throw KernelFault.invalidReferenceState }
        let levels = try floats(at: spectrum, count: size)
        let packedBounds = try int64s(at: bounds, count: size)
        var prefix = [SIMD8<Float>](repeating: .zero, count: size)
        let first = levels[0] + offset
        let firstLevel = first < 1 ? 1 : first
        let halfWeight = firstLevel * firstLevel * 0.5
        var totals = SIMD8(halfWeight, halfWeight, 0, halfWeight * firstLevel, 0, 0, 0, 0)
        prefix[0] = totals
        for i in 1..<size {
            let shifted = levels[i] + offset
            let level = shifted < 1 ? 1 : shifted
            let weight = level * level
            let x = Float(i)
            let wx = weight * x
            totals += SIMD8(weight, wx, wx * x, weight * level, wx * level, 0, 0, 0)
            prefix[i] = totals
        }

        var result = [Float](repeating: 0, count: size)
        var fit = NoiseFit()
        var i = 0
        while i < size {
            let low = Int(Int32(truncatingIfNeeded: packedBounds[i] >> 16))
            let high = Int(packedBounds[i] & 0xffff)
            guard low < 0, low > -size, high < size else { break }
            let reflected = prefix[-low]
            fit = NoiseFit(prefix[high] + SIMD8(reflected[0], -reflected[1], reflected[2],
                                                 reflected[3], -reflected[4], 0, 0, 0))
            let value = fit.value(at: i)
            result[i] = (value < 0 ? 0 : value) - offset
            i += 1
        }
        while i < size {
            let low = Int(Int32(truncatingIfNeeded: packedBounds[i] >> 16))
            let high = Int(packedBounds[i] & 0xffff)
            guard (0..<size).contains(low), high < size else { break }
            fit = NoiseFit(prefix[high] - prefix[low])
            let value = fit.value(at: i)
            result[i] = (value < 0 ? 0 : value) - offset
            i += 1
        }
        while i < size {
            let value = fit.value(at: i)
            result[i] = (value < 0 ? 0 : value) - offset
            i += 1
        }

        if fixedWindow > 0 {
            let window = Int(fixedWindow)
            i = 0
            while i < size {
                let high = i + window / 2
                let low = high - window
                guard high < size, low < 0 else { break }
                guard low > -size else { throw KernelFault.invalidAddress }
                let reflected = prefix[-low]
                fit = NoiseFit(prefix[high] + SIMD8(reflected[0], -reflected[1], reflected[2],
                                                     reflected[3], -reflected[4], 0, 0, 0))
                let value = fit.value(at: i) - offset
                if value < result[i] { result[i] = value }
                i += 1
            }
            while i < size {
                let high = i + window / 2
                let low = high - window
                guard high < size, low >= 0 else { break }
                fit = NoiseFit(prefix[high] - prefix[low])
                let value = fit.value(at: i) - offset
                if value < result[i] { result[i] = value }
                i += 1
            }
            while i < size {
                let value = fit.value(at: i) - offset
                if value < result[i] { result[i] = value }
                i += 1
            }
        }
        try writeFloats(result, at: output)
    }
}
