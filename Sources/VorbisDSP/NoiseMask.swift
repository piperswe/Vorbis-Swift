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

    init(_ totals: SIMD4<Float>, xy: Float) {
        let weight = totals[0], x = totals[1], xx = totals[2], y = totals[3]
        intercept = y * xx - x * xy
        slope = weight * xy - x * y
        determinant = weight * xx - x * x
    }

    @inline(__always)
    func value(at index: Int) -> Float {
        (intercept + Float(index) * slope) / determinant
    }
}

struct NoiseMaskPlan {
    let bounds: [Int64]
    let companding: [Float]
    let fixedWindow: Int32

    init(kernel: Kernel, lookup: Int64, count: Int) throws {
        let bark = try kernel.load(lookup + 48, Int64.self)
        let info = try kernel.load(lookup + 8, Int64.self)
        fixedWindow = try kernel.load(info + 128, Int32.self)
        companding = try kernel.floats(at: info + 336, count: 40)
        bounds = try kernel.int64s(at: bark, count: count)
    }
}

private func estimateBarkNoise(_ levels: [Float], bounds packedBounds: [Int64],
                               offset: Float, fixedWindow: Int32) throws -> [Float] {
    let size = levels.count
    // Keep the fifth moment separate from the four packed moments.
    var prefix: [SIMD4<Float>] = []
    prefix.reserveCapacity(size)
    var products: [Float] = []
    products.reserveCapacity(size)
    let first = levels[0] + offset
    let firstLevel = first < 1 ? 1 : first
    let halfWeight = firstLevel * firstLevel * 0.5
    var totals = SIMD4(halfWeight, halfWeight, 0, halfWeight * firstLevel)
    var xy: Float = 0
    prefix.append(totals)
    products.append(xy)
    for i in 1..<size {
        let shifted = levels[i] + offset
        let level = shifted < 1 ? 1 : shifted
        let weight = level * level
        let x = Float(i)
        let wx = weight * x
        totals += SIMD4(weight, wx, wx * x, weight * level)
        xy += wx * level
        prefix.append(totals)
        products.append(xy)
    }

    var result = [Float](repeating: 0, count: size)
    var fit = NoiseFit()
    var i = 0
    while i < size {
        let low = Int(Int32(truncatingIfNeeded: packedBounds[i] >> 16))
        let high = Int(packedBounds[i] & 0xffff)
        guard low < 0, low > -size, high < size else { break }
        let reflected = prefix[-low]
        fit = NoiseFit(prefix[high] + SIMD4(reflected[0], -reflected[1], reflected[2], reflected[3]),
                       xy: products[high] + (-products[-low]))
        let value = fit.value(at: i)
        result[i] = (value < 0 ? 0 : value) - offset
        i += 1
    }
    while i < size {
        let low = Int(Int32(truncatingIfNeeded: packedBounds[i] >> 16))
        let high = Int(packedBounds[i] & 0xffff)
        guard (0..<size).contains(low), high < size else { break }
        fit = NoiseFit(prefix[high] - prefix[low], xy: products[high] - products[low])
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
            fit = NoiseFit(prefix[high] + SIMD4(reflected[0], -reflected[1], reflected[2], reflected[3]),
                       xy: products[high] + (-products[-low]))
            let value = fit.value(at: i) - offset
            if value < result[i] { result[i] = value }
            i += 1
        }
        while i < size {
            let high = i + window / 2
            let low = high - window
            guard high < size, low >= 0 else { break }
            fit = NoiseFit(prefix[high] - prefix[low], xy: products[high] - products[low])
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
    return result
}

extension Kernel {
    func barkNoiseMask(_ count: Int32, _ bounds: Int64, _ spectrum: Int64, _ output: Int64,
                       _ offset: Float, _ fixedWindow: Int32) throws {
        let size = Int(count)
        guard (1...4096).contains(size) else { throw KernelFault.invalidReferenceState }
        let levels = try floats(at: spectrum, count: size)
        let packedBounds = try int64s(at: bounds, count: size)
        let result = try estimateBarkNoise(levels, bounds: packedBounds, offset: offset, fixedWindow: fixedWindow)
        try writeFloats(result, at: output)
    }

    func estimateNoiseMask(_ lookup: Int64, _ spectrum: Int64, _ output: Int64) throws {
        let size = Int(try load(lookup, Int32.self))
        guard (1...4096).contains(size) else { throw KernelFault.invalidReferenceState }
        let distance = Int64(UInt32(truncatingIfNeeded: spectrum)) - Int64(UInt32(truncatingIfNeeded: output))
        if spectrum >> 32 == output >> 32, abs(distance) < Int64(size) * 4 {
            try port__vp_noisemask(lookup, spectrum, output)
            return
        }
        let plan: NoiseMaskPlan
        if let cached = noiseMaskPlans[lookup] {
            plan = cached
        } else {
            plan = try NoiseMaskPlan(kernel: self, lookup: lookup, count: size)
            noiseMaskPlans[lookup] = plan
        }
        let levels = try floats(at: spectrum, count: size)
        var residuals = try estimateBarkNoise(levels, bounds: plan.bounds, offset: 140, fixedWindow: -1)
        for i in residuals.indices { residuals[i] = levels[i] - residuals[i] }
        var result = try estimateBarkNoise(residuals, bounds: plan.bounds, offset: 0, fixedWindow: plan.fixedWindow)
        for i in result.indices {
            let rounded = Double(result[i]) + 0.5
            let level: Int
            if rounded >= 39 && rounded < 2_147_483_648 {
                level = 39
            } else if rounded > 0 && rounded < 39 {
                level = Int(rounded)
            } else {
                level = 0
            }
            result[i] = (levels[i] - residuals[i]) + plan.companding[level]
        }
        try writeFloats(result, at: output)
    }
}
