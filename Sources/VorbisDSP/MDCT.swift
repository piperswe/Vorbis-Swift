// Adapted from Xiph.Org libvorbis 1.3.7 lib/mdct.c. See LICENSE.

struct MDCTPlan {
    let size: Int
    let trig: [Float]
    let bitReversal: [Int]
    let scale: Float
    private let outputRotations: [(real: SIMD4<Float>, imaginary: SIMD4<Float>)]
    private let stageRotations: [[(sineCosine: SIMD4<Float>, cosineMinusSine: SIMD4<Float>)]]

    init(size: Int, trig: [Float], bitReversal: [Int], scale: Float) {
        self.size = size
        self.trig = trig
        self.bitReversal = bitReversal
        self.scale = scale
        outputRotations = (0..<(size / 8)).map { index in
            let offset = size / 2 + 4 * index
            let c0 = trig[offset], s0 = trig[offset + 1]
            let c1 = trig[offset + 2], s1 = trig[offset + 3]
            return (SIMD4(c0, s0, c1, s1), SIMD4(s0, -c0, s1, -c1))
        }
        stageRotations = (0..<(size.trailingZeroBitCount - 6)).map { stage in
            let step = 4 << stage
            return (0..<((size / 16) >> stage)).map { index in
                // Traversing a group backwards visits the right pair first.
                let right = 2 * index * step
                let left = right + step
                let lc = trig[left], ls = trig[left + 1]
                let rc = trig[right], rs = trig[right + 1]
                return (SIMD4(ls, lc, rs, rc), SIMD4(lc, -ls, rc, -rs))
            }
        }
    }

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

    private static func butterfly32(_ values: inout [SIMD4<Float>], at start: Int) {
        var tile = SIMD32<Float>(
            values[start][0], values[start][1], values[start][2], values[start][3],
            values[start + 1][0], values[start + 1][1], values[start + 1][2], values[start + 1][3],
            values[start + 2][0], values[start + 2][1], values[start + 2][2], values[start + 2][3],
            values[start + 3][0], values[start + 3][1], values[start + 3][2], values[start + 3][3],
            values[start + 4][0], values[start + 4][1], values[start + 4][2], values[start + 4][3],
            values[start + 5][0], values[start + 5][1], values[start + 5][2], values[start + 5][3],
            values[start + 6][0], values[start + 6][1], values[start + 6][2], values[start + 6][3],
            values[start + 7][0], values[start + 7][1], values[start + 7][2], values[start + 7][3]
        )
        butterflyTile(&tile)
        values[start] = SIMD4(tile[0], tile[1], tile[2], tile[3])
        values[start + 1] = SIMD4(tile[4], tile[5], tile[6], tile[7])
        values[start + 2] = SIMD4(tile[8], tile[9], tile[10], tile[11])
        values[start + 3] = SIMD4(tile[12], tile[13], tile[14], tile[15])
        values[start + 4] = SIMD4(tile[16], tile[17], tile[18], tile[19])
        values[start + 5] = SIMD4(tile[20], tile[21], tile[22], tile[23])
        values[start + 6] = SIMD4(tile[24], tile[25], tile[26], tile[27])
        values[start + 7] = SIMD4(tile[28], tile[29], tile[30], tile[31])
    }

    private func butterflies(_ values: inout [SIMD4<Float>]) {
        let half = size / 8
        for (stage, rotations) in stageRotations.enumerated() {
            let count = half >> stage
            let halfGroup = count / 2
            for start in stride(from: half, to: size / 4, by: count) {
                for (offset, rotation) in rotations.enumerated() {
                    let index = start + halfGroup - 1 - offset
                    let upper = index + halfGroup
                    let high = values[upper]
                    let low = values[index]
                    let delta = high - low
                    let real = SIMD4(delta[0], delta[0], delta[2], delta[2])
                    let imaginary = SIMD4(delta[1], delta[1], delta[3], delta[3])
                    values[upper] = high + low
                    values[index] = rotation.sineCosine * imaginary + rotation.cosineMinusSine * real
                }
            }
        }
        for start in stride(from: half, to: size / 4, by: 8) {
            Self.butterfly32(&values, at: start)
        }
    }

    @inline(__always)
    private func pair(_ values: [SIMD4<Float>], at index: Int) -> SIMD2<Float> {
        let offset = index >> 2
        let first = values[offset]
        switch index & 3 {
        case 0: return first.lowHalf
        case 1: return SIMD2(first[1], first[2])
        case 2: return first.highHalf
        default: return SIMD2(first[3], values[offset + 1][0])
        }
    }

    @inline(__always)
    private func reversePair(_ values: [SIMD4<Float>], at index: Int)
        -> (forward: SIMD2<Float>, reverse: SIMD2<Float>) {
        let half = size / 2
        let a = pair(values, at: half + bitReversal[2 * index])
        let b = pair(values, at: half + bitReversal[2 * index + 1])
        let t = size + 2 * index
        let r0 = a[1] - b[1]
        let r1 = a[0] + b[0]
        let r2 = r1 * trig[t] + r0 * trig[t + 1]
        let r3 = r1 * trig[t + 1] - r0 * trig[t]
        let average0 = (a[1] + b[1]) * 0.5
        let average1 = (a[0] - b[0]) * 0.5
        return (SIMD2(average0 + r2, average1 + r3), SIMD2(average0 - r2, r3 - average1))
    }

    private func reverseBits(_ values: inout [SIMD4<Float>]) {
        let half = size / 8
        for index in 0..<(half / 2) {
            let a = reversePair(values, at: 2 * index)
            let b = reversePair(values, at: 2 * index + 1)
            values[index] = SIMD4(lowHalf: a.forward, highHalf: b.forward)
            values[half - 1 - index] = SIMD4(lowHalf: b.reverse, highHalf: a.reverse)
        }
    }

    func inverseWork(_ input: [Float]) -> [SIMD4<Float>] {
        let half = size / 2
        let quarter = size / 4
        let threeQuarters = half + quarter
        var work = [SIMD4<Float>](repeating: .zero, count: quarter)
        for index in 0..<(size / 16) {
            let i = half - 7 - 8 * index
            let o = threeQuarters / 4 - 1 - index
            let t = quarter + 4 * index
            work[o] = SIMD4(-input[i + 2] * trig[t + 3] - input[i] * trig[t + 2],
                            input[i] * trig[t + 3] - input[i + 2] * trig[t + 2],
                            -input[i + 6] * trig[t + 1] - input[i + 4] * trig[t],
                            input[i + 4] * trig[t + 1] - input[i + 6] * trig[t])

            let evenInput = i - 1
            let evenOutput = threeQuarters / 4 + index
            let evenTrig = quarter - 4 - 4 * index
            work[evenOutput] = SIMD4(
                input[evenInput + 4] * trig[evenTrig + 3] + input[evenInput + 6] * trig[evenTrig + 2],
                input[evenInput + 4] * trig[evenTrig + 2] - input[evenInput + 6] * trig[evenTrig + 3],
                input[evenInput] * trig[evenTrig + 1] + input[evenInput + 2] * trig[evenTrig],
                input[evenInput] * trig[evenTrig] - input[evenInput + 2] * trig[evenTrig + 1]
            )
        }
        butterflies(&work)
        reverseBits(&work)
        return work
    }

    @inline(__always)
    func rotateOutput(_ pairs: SIMD4<Float>, at index: Int) -> SIMD4<Float> {
        let rotation = outputRotations[index]
        let real = SIMD4(pairs[0], pairs[0], pairs[2], pairs[2])
        let imaginary = SIMD4(pairs[1], pairs[1], pairs[3], pairs[3])
        return rotation.real * real + rotation.imaginary * imaginary
    }

    func inverse(_ input: [Float]) -> [Float] {
        let quarter = size / 4
        let threeQuarters = 3 * quarter
        let work = inverseWork(input)
        var output = [Float](repeating: 0, count: size)
        for index in 0..<(quarter / 2) {
            let rotated = rotateOutput(work[index], at: index)
            let first = 2 * index
            output[quarter - 1 - first] = rotated[1]
            output[quarter - 2 - first] = rotated[3]
            output[quarter + first] = -rotated[1]
            output[quarter + first + 1] = -rotated[3]
            output[threeQuarters - 1 - first] = -rotated[0]
            output[threeQuarters - 2 - first] = -rotated[2]
            output[threeQuarters + first] = -rotated[0]
            output[threeQuarters + first + 1] = -rotated[2]
        }
        return output
    }

    @inline(__always)
    private func forwardRotation(_ r0: Float, _ r1: Float, at t: Int) -> SIMD2<Float> {
        SIMD2(r1 * trig[t + 1] + r0 * trig[t], r1 * trig[t] - r0 * trig[t + 1])
    }

    func forward(_ input: [Float]) -> [Float] {
        let half = size / 2
        let quarter = size / 4
        let eighth = size / 8
        var work = [SIMD4<Float>](repeating: .zero, count: quarter)
        var left = half + quarter
        var right = left + 1
        for i in stride(from: 0, to: eighth, by: 4) {
            left -= 4
            let t = half - i - 2
            let a = forwardRotation(input[left + 2] + input[right], input[left] + input[right + 2], at: t)
            let b = forwardRotation(input[left - 2] + input[right + 4], input[left - 4] + input[right + 6], at: t - 2)
            work[eighth + i / 4] = SIMD4(lowHalf: a, highHalf: b)
            left -= 4
            right += 8
        }

        right = 1
        for i in stride(from: eighth, to: half - eighth, by: 4) {
            left -= 4
            let t = half - i - 2
            let a = forwardRotation(input[left + 2] - input[right], input[left] - input[right + 2], at: t)
            let b = forwardRotation(input[left - 2] - input[right + 4], input[left - 4] - input[right + 6], at: t - 2)
            work[eighth + i / 4] = SIMD4(lowHalf: a, highHalf: b)
            left -= 4
            right += 8
        }

        left = size
        for i in stride(from: half - eighth, to: half, by: 4) {
            left -= 4
            let t = half - i - 2
            let a = forwardRotation(-input[left + 2] - input[right], -input[left] - input[right + 2], at: t)
            let b = forwardRotation(-input[left - 2] - input[right + 4], -input[left - 4] - input[right + 6], at: t - 2)
            work[eighth + i / 4] = SIMD4(lowHalf: a, highHalf: b)
            left -= 4
            right += 8
        }
        butterflies(&work)
        reverseBits(&work)

        var output = [Float](repeating: 0, count: half)
        for index in 0..<(quarter / 2) {
            let rotated = rotateOutput(work[index], at: index) * scale
            let first = 2 * index
            output[first] = rotated[0]
            output[first + 1] = rotated[2]
            output[half - 1 - first] = rotated[1]
            output[half - 2 - first] = rotated[3]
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
