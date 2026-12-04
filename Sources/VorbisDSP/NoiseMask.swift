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

private struct PairedNoiseMoments {
    var weight: SIMD2<Float>
    var x: SIMD2<Float>
    var xx: SIMD2<Float>
    var y: SIMD2<Float>
    var xy: SIMD2<Float>
}

private struct PairedNoiseFit {
    private let intercept: SIMD2<Float>
    private let slope: SIMD2<Float>
    private let determinant: SIMD2<Float>

    init() {
        intercept = .zero
        slope = .zero
        determinant = .one
    }

    @inline(__always)
    init(_ high: PairedNoiseMoments, _ low: PairedNoiseMoments, reflected: Bool) {
        let weight = reflected ? high.weight + low.weight : high.weight - low.weight
        let x = reflected ? high.x + (-low.x) : high.x - low.x
        let xx = reflected ? high.xx + low.xx : high.xx - low.xx
        let y = reflected ? high.y + low.y : high.y - low.y
        let xy = reflected ? high.xy + (-low.xy) : high.xy - low.xy
        intercept = y * xx - x * xy
        slope = weight * xy - x * y
        determinant = weight * xx - x * x
    }

    @inline(__always)
    func value(at index: Int) -> SIMD2<Float> {
        (intercept + Float(index) * slope) / determinant
    }
}

private func estimatePairedNoise(_ levels: [SIMD2<Float>], bounds packedBounds: [Int64],
                                 offset: Float, fixedWindow: Int32) throws -> [SIMD2<Float>] {
    let size = levels.count
    let minimum = SIMD2<Float>.one
    let bias = SIMD2(repeating: offset)
    let zero = SIMD2<Float>(repeating: 0)
    let first = levels[0] + bias
    let firstLevel = first.replacing(with: minimum, where: first .< minimum)
    let halfWeight = firstLevel * firstLevel * 0.5
    var total = PairedNoiseMoments(weight: halfWeight, x: halfWeight, xx: .zero, y: halfWeight * firstLevel, xy: .zero)
    var prefix: [PairedNoiseMoments] = []
    prefix.reserveCapacity(size)
    prefix.append(total)
    for i in 1..<size {
        let shifted = levels[i] + bias
        let level = shifted.replacing(with: minimum, where: shifted .< minimum)
        let weight = level * level
        let x = Float(i)
        let wx = weight * x
        total.weight += weight
        total.x += wx
        total.xx += wx * x
        total.y += weight * level
        total.xy += wx * level
        prefix.append(total)
    }
    var result = [SIMD2<Float>](repeating: .zero, count: size)
    var fit = PairedNoiseFit()
    var i = 0
    while i < size {
        let low = Int(Int32(truncatingIfNeeded: packedBounds[i] >> 16))
        let high = Int(packedBounds[i] & 0xffff)
        guard low < 0, low > -size, high < size else { break }
        fit = PairedNoiseFit(prefix[high], prefix[-low], reflected: true)
        let value = fit.value(at: i)
        result[i] = value.replacing(with: zero, where: value .< zero) - bias
        i += 1
    }
    while i < size {
        let low = Int(Int32(truncatingIfNeeded: packedBounds[i] >> 16))
        let high = Int(packedBounds[i] & 0xffff)
        guard (0..<size).contains(low), high < size else { break }
        fit = PairedNoiseFit(prefix[high], prefix[low], reflected: false)
        let value = fit.value(at: i)
        result[i] = value.replacing(with: zero, where: value .< zero) - bias
        i += 1
    }
    while i < size {
        let value = fit.value(at: i)
        result[i] = value.replacing(with: zero, where: value .< zero) - bias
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
            fit = PairedNoiseFit(prefix[high], prefix[-low], reflected: true)
            let value = fit.value(at: i) - bias
            result[i].replace(with: value, where: value .< result[i])
            i += 1
        }
        while i < size {
            let high = i + window / 2
            let low = high - window
            guard high < size, low >= 0 else { break }
            fit = PairedNoiseFit(prefix[high], prefix[low], reflected: false)
            let value = fit.value(at: i) - bias
            result[i].replace(with: value, where: value .< result[i])
            i += 1
        }
        while i < size {
            let value = fit.value(at: i) - bias
            result[i].replace(with: value, where: value .< result[i])
            i += 1
        }
    }
    return result
}

@inline(__always)
private func compandingIndex(_ level: Float) -> Int {
    let rounded = Double(level) + 0.5
    if rounded >= 39 && rounded < 2_147_483_648 { return 39 }
    if rounded > 0 && rounded < 39 { return Int(rounded) }
    return 0
}

extension Kernel {
    private func noiseMaskPlan(_ lookup: Int64, count: Int) throws -> NoiseMaskPlan {
        if let cached = noiseMaskPlans[lookup] { return cached }
        let plan = try NoiseMaskPlan(kernel: self, lookup: lookup, count: count)
        noiseMaskPlans[lookup] = plan
        return plan
    }

    func estimateMappingNoise(_ lookup: Int64, _ spectrum: Int64, _ output: Int64,
                              block: Int64, blockSize: Int32, channels: Int32, channel: Int32,
                              tone: Int64, pending: inout (source: Int64, mask: [Float])?) throws {
        if let pair = pending, pair.source == spectrum, channel == 1 {
            pending = nil
            try writeFloats(pair.mask, at: output)
            return
        }
        guard channels == 2, channel == 0,
              let right = try pairedNoiseInput(lookup, spectrum, output, block: block,
                                               blockSize: blockSize, tone: tone) else {
            try estimateNoiseMask(lookup, spectrum, output)
            return
        }
        let size = Int(blockSize) / 2
        let plan = try noiseMaskPlan(lookup, count: size)
        let first = try floats(at: spectrum, count: size)
        let second = try floats(at: right, count: size)
        let levels = first.indices.map { SIMD2(first[$0], second[$0]) }
        var residuals = try estimatePairedNoise(levels, bounds: plan.bounds, offset: 140, fixedWindow: -1)
        for bin in residuals.indices { residuals[bin] = levels[bin] - residuals[bin] }
        let estimates = try estimatePairedNoise(residuals, bounds: plan.bounds, offset: 0,
                                                fixedWindow: plan.fixedWindow)
        var leftMask: [Float] = []
        var rightMask: [Float] = []
        leftMask.reserveCapacity(size)
        rightMask.reserveCapacity(size)
        for bin in estimates.indices {
            let level = levels[bin] - residuals[bin]
            let estimate = estimates[bin]
            leftMask.append(level.x + plan.companding[compandingIndex(estimate.x)])
            rightMask.append(level.y + plan.companding[compandingIndex(estimate.y)])
        }
        try writeFloats(leftMask, at: output)
        pending = (right, rightMask)
    }

    private func pairedNoiseInput(_ lookup: Int64, _ spectrum: Int64, _ output: Int64, block: Int64,
                                  blockSize: Int32, tone: Int64) throws -> Int64? {
        let size = Int(blockSize) / 2
        guard (32...4096).contains(size), try load(lookup, Int32.self) == size else { return nil }
        let planes = try load(block, Int64.self)
        let leftPCM = try load(planes, Int64.self)
        let rightPCM = try load(displaced(planes, 8), Int64.self)
        let bytes = Int64(size) * 4
        guard spectrum == (try displaced(leftPCM, bytes)),
              disjointNoiseRanges(leftPCM, bytes * 2, rightPCM, bytes * 2),
              disjointNoiseRanges(output, bytes, leftPCM, bytes * 2),
              disjointNoiseRanges(output, bytes, rightPCM, bytes * 2),
              disjointNoiseRanges(tone, bytes, rightPCM, bytes * 2) else { return nil }
        return try displaced(rightPCM, bytes)
    }

    private func disjointNoiseRanges(_ first: Int64, _ firstCount: Int64,
                                     _ second: Int64, _ secondCount: Int64) -> Bool {
        if first >> 32 != second >> 32 { return true }
        let a = Int64(UInt32(truncatingIfNeeded: first))
        let b = Int64(UInt32(truncatingIfNeeded: second))
        return a + firstCount <= b || b + secondCount <= a
    }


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
        let plan = try noiseMaskPlan(lookup, count: size)
        let levels = try floats(at: spectrum, count: size)
        var residuals = try estimateBarkNoise(levels, bounds: plan.bounds, offset: 140, fixedWindow: -1)
        for i in residuals.indices { residuals[i] = levels[i] - residuals[i] }
        var result = try estimateBarkNoise(residuals, bounds: plan.bounds, offset: 0, fixedWindow: plan.fixedWindow)
        for i in result.indices {
            result[i] = (levels[i] - residuals[i]) + plan.companding[compandingIndex(result[i])]
        }
        try writeFloats(result, at: output)
    }
}
