// Adapted from Xiph.Org libvorbis 1.3.7 lib/mdct.c. See LICENSE.

struct MDCTPlan {
    let size: Int
    let trig: [Float]
    let bitReversal: [Int]
    let scale: Float

    private static let cosinePiOverEight: Float = 0.9238795325112867
    private static let cosinePiOverFour: Float = 0.7071067811865476
    private static let cosineThreePiOverEight: Float = 0.3826834323650898

    @inline(__always)
    private static func butterfly8(_ values: inout SIMD32<Float>, at start: Int) {
        var r0 = values[start + 6] + values[start + 2]
        var r1 = values[start + 6] - values[start + 2]
        var r2 = values[start + 4] + values[start]
        let r3 = values[start + 4] - values[start]

        values[start + 6] = r0 + r2
        values[start + 4] = r0 - r2

        r0 = values[start + 5] - values[start + 1]
        r2 = values[start + 7] - values[start + 3]
        values[start] = r1 + r0
        values[start + 2] = r1 - r0

        r0 = values[start + 5] + values[start + 1]
        r1 = values[start + 7] + values[start + 3]
        values[start + 3] = r2 + r3
        values[start + 1] = r2 - r3
        values[start + 7] = r1 + r0
        values[start + 5] = r1 - r0
    }

    @inline(__always)
    private static func butterfly16(_ values: inout SIMD32<Float>, at start: Int) {
        var r0 = values[start + 1] - values[start + 9]
        var r1 = values[start] - values[start + 8]

        values[start + 8] += values[start]
        values[start + 9] += values[start + 1]
        values[start] = (r0 + r1) * cosinePiOverFour
        values[start + 1] = (r0 - r1) * cosinePiOverFour

        r0 = values[start + 3] - values[start + 11]
        r1 = values[start + 10] - values[start + 2]
        values[start + 10] += values[start + 2]
        values[start + 11] += values[start + 3]
        values[start + 2] = r0
        values[start + 3] = r1

        r0 = values[start + 12] - values[start + 4]
        r1 = values[start + 13] - values[start + 5]
        values[start + 12] += values[start + 4]
        values[start + 13] += values[start + 5]
        values[start + 4] = (r0 - r1) * cosinePiOverFour
        values[start + 5] = (r0 + r1) * cosinePiOverFour

        r0 = values[start + 14] - values[start + 6]
        r1 = values[start + 15] - values[start + 7]
        values[start + 14] += values[start + 6]
        values[start + 15] += values[start + 7]
        values[start + 6] = r0
        values[start + 7] = r1

        butterfly8(&values, at: start)
        butterfly8(&values, at: start + 8)
    }

    @inline(__always)
    private static func butterflyTile(_ values: inout SIMD32<Float>) {
        var r0 = values[30] - values[14]
        var r1 = values[31] - values[15]

        values[30] += values[14]
        values[31] += values[15]
        values[14] = r0
        values[15] = r1

        r0 = values[28] - values[12]
        r1 = values[29] - values[13]
        values[28] += values[12]
        values[29] += values[13]
        values[12] = r0 * cosinePiOverEight - r1 * cosineThreePiOverEight
        values[13] = r0 * cosineThreePiOverEight + r1 * cosinePiOverEight

        r0 = values[26] - values[10]
        r1 = values[27] - values[11]
        values[26] += values[10]
        values[27] += values[11]
        values[10] = (r0 - r1) * cosinePiOverFour
        values[11] = (r0 + r1) * cosinePiOverFour

        r0 = values[24] - values[8]
        r1 = values[25] - values[9]
        values[24] += values[8]
        values[25] += values[9]
        values[8] = r0 * cosineThreePiOverEight - r1 * cosinePiOverEight
        values[9] = r1 * cosineThreePiOverEight + r0 * cosinePiOverEight

        r0 = values[22] - values[6]
        r1 = values[7] - values[23]
        values[22] += values[6]
        values[23] += values[7]
        values[6] = r1
        values[7] = r0

        r0 = values[4] - values[20]
        r1 = values[5] - values[21]
        values[20] += values[4]
        values[21] += values[5]
        values[4] = r1 * cosinePiOverEight + r0 * cosineThreePiOverEight
        values[5] = r1 * cosineThreePiOverEight - r0 * cosinePiOverEight

        r0 = values[2] - values[18]
        r1 = values[3] - values[19]
        values[18] += values[2]
        values[19] += values[3]
        values[2] = (r1 + r0) * cosinePiOverFour
        values[3] = (r1 - r0) * cosinePiOverFour

        r0 = values[0] - values[16]
        r1 = values[1] - values[17]
        values[16] += values[0]
        values[17] += values[1]
        values[0] = r1 * cosineThreePiOverEight + r0 * cosinePiOverEight
        values[1] = r1 * cosinePiOverEight - r0 * cosineThreePiOverEight

        butterfly16(&values, at: 0)
        butterfly16(&values, at: 16)
    }

    private static func butterfly32(_ values: inout [SIMD2<Float>], at start: Int) {
        // Use fixed lane indices throughout the 32-sample butterfly.
        var tile = SIMD32<Float>(
            values[start][0], values[start][1], values[start + 1][0], values[start + 1][1],
            values[start + 2][0], values[start + 2][1], values[start + 3][0], values[start + 3][1],
            values[start + 4][0], values[start + 4][1], values[start + 5][0], values[start + 5][1],
            values[start + 6][0], values[start + 6][1], values[start + 7][0], values[start + 7][1],
            values[start + 8][0], values[start + 8][1], values[start + 9][0], values[start + 9][1],
            values[start + 10][0], values[start + 10][1], values[start + 11][0], values[start + 11][1],
            values[start + 12][0], values[start + 12][1], values[start + 13][0], values[start + 13][1],
            values[start + 14][0], values[start + 14][1], values[start + 15][0], values[start + 15][1]
        )
        butterflyTile(&tile)
        values[start] = SIMD2(tile[0], tile[1])
        values[start + 1] = SIMD2(tile[2], tile[3])
        values[start + 2] = SIMD2(tile[4], tile[5])
        values[start + 3] = SIMD2(tile[6], tile[7])
        values[start + 4] = SIMD2(tile[8], tile[9])
        values[start + 5] = SIMD2(tile[10], tile[11])
        values[start + 6] = SIMD2(tile[12], tile[13])
        values[start + 7] = SIMD2(tile[14], tile[15])
        values[start + 8] = SIMD2(tile[16], tile[17])
        values[start + 9] = SIMD2(tile[18], tile[19])
        values[start + 10] = SIMD2(tile[20], tile[21])
        values[start + 11] = SIMD2(tile[22], tile[23])
        values[start + 12] = SIMD2(tile[24], tile[25])
        values[start + 13] = SIMD2(tile[26], tile[27])
        values[start + 14] = SIMD2(tile[28], tile[29])
        values[start + 15] = SIMD2(tile[30], tile[31])
    }

    private func butterflies(_ values: inout [SIMD2<Float>]) {
        let half = size / 4
        let stages = size.trailingZeroBitCount - 5
        for stage in 0..<(stages - 1) {
            let count = half >> stage
            let pairs = count / 2
            let trigStep = 4 << stage
            for start in stride(from: half, to: size / 2, by: count) {
                var trigIndex = 0
                for index in stride(from: start + pairs - 1, through: start, by: -1) {
                    let upper = index + pairs
                    let high = values[upper]
                    let low = values[index]
                    let delta = high - low
                    let cosine = trig[trigIndex]
                    let sine = trig[trigIndex + 1]
                    values[upper] = high + low
                    values[index] = SIMD2(delta[1] * sine + delta[0] * cosine,
                                          delta[1] * cosine - delta[0] * sine)
                    trigIndex += trigStep
                }
            }
        }
        for start in stride(from: half, to: size / 2, by: 16) {
            Self.butterfly32(&values, at: start)
        }
    }

    @inline(__always)
    private func pair(_ values: [SIMD2<Float>], at index: Int) -> SIMD2<Float> {
        let offset = index >> 1
        let first = values[offset]
        if index & 1 == 0 { return first }
        return SIMD2(first[1], values[offset + 1][0])
    }

    private func reverseBits(_ values: inout [SIMD2<Float>]) {
        let half = size / 4
        for index in 0..<(size / 8) {
            let a = pair(values, at: 2 * half + bitReversal[2 * index])
            let b = pair(values, at: 2 * half + bitReversal[2 * index + 1])
            let t = size + 2 * index
            let r0 = a[1] - b[1]
            let r1 = a[0] + b[0]
            let r2 = r1 * trig[t] + r0 * trig[t + 1]
            let r3 = r1 * trig[t + 1] - r0 * trig[t]
            let average0 = (a[1] + b[1]) * 0.5
            let average1 = (a[0] - b[0]) * 0.5
            let reverse = half - (index & ~1) - 2 + (1 - (index & 1))
            values[index] = SIMD2(average0 + r2, average1 + r3)
            values[reverse] = SIMD2(average0 - r2, r3 - average1)
        }
    }

    func inverseWork(_ input: [Float]) -> [SIMD2<Float>] {
        let half = size / 2
        let quarter = size / 4
        let threeQuarters = half + quarter
        var work = [SIMD2<Float>](repeating: .zero, count: half)
        for index in 0..<(size / 16) {
            let i = half - 7 - 8 * index
            let o = threeQuarters / 2 - 2 - 2 * index
            let t = quarter + 4 * index
            work[o] = SIMD2(-input[i + 2] * trig[t + 3] - input[i] * trig[t + 2],
                            input[i] * trig[t + 3] - input[i + 2] * trig[t + 2])
            work[o + 1] = SIMD2(-input[i + 6] * trig[t + 1] - input[i + 4] * trig[t],
                                input[i + 4] * trig[t + 1] - input[i + 6] * trig[t])

            let evenInput = i - 1
            let evenOutput = threeQuarters / 2 + 2 * index
            let evenTrig = quarter - 4 - 4 * index
            work[evenOutput] = SIMD2(input[evenInput + 4] * trig[evenTrig + 3] + input[evenInput + 6] * trig[evenTrig + 2],
                                    input[evenInput + 4] * trig[evenTrig + 2] - input[evenInput + 6] * trig[evenTrig + 3])
            work[evenOutput + 1] = SIMD2(input[evenInput] * trig[evenTrig + 1] + input[evenInput + 2] * trig[evenTrig],
                                        input[evenInput] * trig[evenTrig] - input[evenInput + 2] * trig[evenTrig + 1])
        }
        butterflies(&work)
        reverseBits(&work)
        return work
    }

    @inline(__always)
    func inverseRotation(_ pair: SIMD2<Float>, at index: Int) -> (first: Float, second: Float) {
        let offset = size / 2 + 2 * index
        let cosine = trig[offset]
        let sine = trig[offset + 1]
        return (pair[0] * sine - pair[1] * cosine, -(pair[0] * cosine + pair[1] * sine))
    }

    func inverse(_ input: [Float]) -> [Float] {
        let quarter = size / 4
        let threeQuarters = 3 * quarter
        let work = inverseWork(input)
        var output = [Float](repeating: 0, count: size)
        for index in 0..<quarter {
            let rotated = inverseRotation(work[index], at: index)
            output[quarter - 1 - index] = rotated.first
            output[quarter + index] = -rotated.first
            output[threeQuarters - 1 - index] = rotated.second
            output[threeQuarters + index] = rotated.second
        }
        return output
    }

    func forward(_ input: [Float]) -> [Float] {
        let half = size / 2
        let quarter = size / 4
        let eighth = size / 8
        var work = [SIMD2<Float>](repeating: .zero, count: half)
        var left = half + quarter
        var right = left + 1
        for i in stride(from: 0, to: eighth, by: 2) {
            left -= 4
            let r0 = input[left + 2] + input[right]
            let r1 = input[left] + input[right + 2]
            let t = half - i - 2
            work[quarter + i / 2] = SIMD2(r1 * trig[t + 1] + r0 * trig[t], r1 * trig[t] - r0 * trig[t + 1])
            right += 4
        }

        right = 1
        for i in stride(from: eighth, to: half - eighth, by: 2) {
            left -= 4
            let r0 = input[left + 2] - input[right]
            let r1 = input[left] - input[right + 2]
            let t = half - i - 2
            work[quarter + i / 2] = SIMD2(r1 * trig[t + 1] + r0 * trig[t], r1 * trig[t] - r0 * trig[t + 1])
            right += 4
        }

        left = size
        for i in stride(from: half - eighth, to: half, by: 2) {
            left -= 4
            let r0 = -input[left + 2] - input[right]
            let r1 = -input[left] - input[right + 2]
            let t = half - i - 2
            work[quarter + i / 2] = SIMD2(r1 * trig[t + 1] + r0 * trig[t], r1 * trig[t] - r0 * trig[t + 1])
            right += 4
        }
        butterflies(&work)
        reverseBits(&work)

        var output = [Float](repeating: 0, count: half)
        for i in 0..<quarter {
            let pair = work[i]
            let cosine = trig[half + 2 * i]
            let sine = trig[half + 2 * i + 1]
            output[i] = (pair[0] * cosine + pair[1] * sine) * scale
            output[half - 1 - i] = (pair[0] * sine - pair[1] * cosine) * scale
        }
        return output
    }
}

extension Kernel {
    func mdctPlan(_ setup: Int64) throws -> MDCTPlan {
        let size = Int(try load(setup, Int32.self))
        guard (64...8192).contains(size), size.nonzeroBitCount == 1 else {
            throw KernelFault.invalidReferenceState
        }
        if let plan = mdctPlans[size] { return plan }
        let trigAddress = try load(setup + 8, Int64.self)
        let bitReversalAddress = try load(setup + 16, Int64.self)
        let bitReversal = try (0..<(size / 4)).map { index in
            Int(try load(bitReversalAddress + Int64(index) * 4, Int32.self))
        }
        guard bitReversal.allSatisfy({ 0 <= $0 && $0 < size / 2 - 1 }) else {
            throw KernelFault.invalidReferenceState
        }
        let plan = MDCTPlan(size: size, trig: try floats(at: trigAddress, count: size + size / 4),
                            bitReversal: bitReversal, scale: try load(setup + 24, Float.self))
        mdctPlans[size] = plan
        return plan
    }

    func mdctForward(_ setup: Int64, _ input: Int64, _ output: Int64) throws {
        let plan = try mdctPlan(setup)
        let samples = try floats(at: input, count: plan.size)
        try writeFloats(plan.forward(samples), at: output)
    }

    func mdctBackward(_ setup: Int64, _ input: Int64, _ output: Int64) throws {
        let plan = try mdctPlan(setup)
        let samples = try floats(at: input, count: plan.size / 2)
        try writeInverseMDCT(samples, plan: plan, at: output)
    }
}
