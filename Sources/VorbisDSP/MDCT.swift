// Adapted from Xiph.Org libvorbis 1.3.7 lib/mdct.c. See LICENSE.

struct MDCTPlan {
    let size: Int
    let trig: [Float]
    let bitReversal: [Int]
    let scale: Float

    private static let cosinePiOverEight: Float = 0.9238795325112867
    private static let cosinePiOverFour: Float = 0.7071067811865476
    private static let cosineThreePiOverEight: Float = 0.3826834323650898

    private static func butterfly8(_ values: inout [Float], at start: Int) {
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

    private static func butterfly16(_ values: inout [Float], at start: Int) {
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

    private static func butterfly32(_ values: inout [Float], at start: Int) {
        var r0 = values[start + 30] - values[start + 14]
        var r1 = values[start + 31] - values[start + 15]

        values[start + 30] += values[start + 14]
        values[start + 31] += values[start + 15]
        values[start + 14] = r0
        values[start + 15] = r1

        r0 = values[start + 28] - values[start + 12]
        r1 = values[start + 29] - values[start + 13]
        values[start + 28] += values[start + 12]
        values[start + 29] += values[start + 13]
        values[start + 12] = r0 * cosinePiOverEight - r1 * cosineThreePiOverEight
        values[start + 13] = r0 * cosineThreePiOverEight + r1 * cosinePiOverEight

        r0 = values[start + 26] - values[start + 10]
        r1 = values[start + 27] - values[start + 11]
        values[start + 26] += values[start + 10]
        values[start + 27] += values[start + 11]
        values[start + 10] = (r0 - r1) * cosinePiOverFour
        values[start + 11] = (r0 + r1) * cosinePiOverFour

        r0 = values[start + 24] - values[start + 8]
        r1 = values[start + 25] - values[start + 9]
        values[start + 24] += values[start + 8]
        values[start + 25] += values[start + 9]
        values[start + 8] = r0 * cosineThreePiOverEight - r1 * cosinePiOverEight
        values[start + 9] = r1 * cosineThreePiOverEight + r0 * cosinePiOverEight

        r0 = values[start + 22] - values[start + 6]
        r1 = values[start + 7] - values[start + 23]
        values[start + 22] += values[start + 6]
        values[start + 23] += values[start + 7]
        values[start + 6] = r1
        values[start + 7] = r0

        r0 = values[start + 4] - values[start + 20]
        r1 = values[start + 5] - values[start + 21]
        values[start + 20] += values[start + 4]
        values[start + 21] += values[start + 5]
        values[start + 4] = r1 * cosinePiOverEight + r0 * cosineThreePiOverEight
        values[start + 5] = r1 * cosineThreePiOverEight - r0 * cosinePiOverEight

        r0 = values[start + 2] - values[start + 18]
        r1 = values[start + 3] - values[start + 19]
        values[start + 18] += values[start + 2]
        values[start + 19] += values[start + 3]
        values[start + 2] = (r1 + r0) * cosinePiOverFour
        values[start + 3] = (r1 - r0) * cosinePiOverFour

        r0 = values[start] - values[start + 16]
        r1 = values[start + 1] - values[start + 17]
        values[start + 16] += values[start]
        values[start + 17] += values[start + 1]
        values[start] = r1 * cosineThreePiOverEight + r0 * cosinePiOverEight
        values[start + 1] = r1 * cosinePiOverEight - r0 * cosineThreePiOverEight

        butterfly16(&values, at: start)
        butterfly16(&values, at: start + 16)
    }

    @inline(__always)
    private func butterfly(_ values: inout [Float], at start: Int, count: Int, trigStep: Int) {
        let half = count / 2
        var trigIndex = 0
        for index in stride(from: start + half - 2, through: start, by: -2) {
            let upper = index + half
            let r0 = values[upper] - values[index]
            let r1 = values[upper + 1] - values[index + 1]
            values[upper] += values[index]
            values[upper + 1] += values[index + 1]
            let cosine = trig[trigIndex]
            let sine = trig[trigIndex + 1]
            values[index] = r1 * sine + r0 * cosine
            values[index + 1] = r1 * cosine - r0 * sine
            trigIndex += trigStep
        }
    }

    private func butterflies(_ values: inout [Float]) {
        let half = size / 2
        let stages = size.trailingZeroBitCount - 5
        for stage in 0..<(stages - 1) {
            let count = half >> stage
            for start in stride(from: half, to: size, by: count) {
                butterfly(&values, at: start, count: count, trigStep: 4 << stage)
            }
        }
        for start in stride(from: half, to: size, by: 32) {
            Self.butterfly32(&values, at: start)
        }
    }

    private func reverseBits(_ values: inout [Float]) {
        let half = size / 2
        let quarter = size / 4
        for index in stride(from: 0, to: quarter, by: 2) {
            let x0 = half + bitReversal[index]
            let x1 = half + bitReversal[index + 1]
            let t = size + index
            let r0 = values[x0 + 1] - values[x1 + 1]
            let r1 = values[x0] + values[x1]
            let r2 = r1 * trig[t] + r0 * trig[t + 1]
            let r3 = r1 * trig[t + 1] - r0 * trig[t]
            let average0 = (values[x0 + 1] + values[x1 + 1]) * 0.5
            let average1 = (values[x0] - values[x1]) * 0.5
            let reverse = half - (index & ~3) - 4 + (2 - (index & 2))
            values[index] = average0 + r2
            values[index + 1] = average1 + r3
            values[reverse] = average0 - r2
            values[reverse + 1] = r3 - average1
        }
    }

    func inverseWork(_ input: [Float]) -> [Float] {
        let half = size / 2
        let quarter = size / 4
        let threeQuarters = half + quarter
        var output = [Float](repeating: 0, count: size)
        for index in 0..<(size / 16) {
            let i = half - 7 - 8 * index
            let o = threeQuarters - 4 - 4 * index
            let t = quarter + 4 * index
            output[o] = -input[i + 2] * trig[t + 3] - input[i] * trig[t + 2]
            output[o + 1] = input[i] * trig[t + 3] - input[i + 2] * trig[t + 2]
            output[o + 2] = -input[i + 6] * trig[t + 1] - input[i + 4] * trig[t]
            output[o + 3] = input[i + 4] * trig[t + 1] - input[i + 6] * trig[t]

            let evenInput = i - 1
            let evenOutput = threeQuarters + 4 * index
            let evenTrig = quarter - 4 - 4 * index
            output[evenOutput] = input[evenInput + 4] * trig[evenTrig + 3] + input[evenInput + 6] * trig[evenTrig + 2]
            output[evenOutput + 1] = input[evenInput + 4] * trig[evenTrig + 2] - input[evenInput + 6] * trig[evenTrig + 3]
            output[evenOutput + 2] = input[evenInput] * trig[evenTrig + 1] + input[evenInput + 2] * trig[evenTrig]
            output[evenOutput + 3] = input[evenInput] * trig[evenTrig] - input[evenInput + 2] * trig[evenTrig + 1]
        }

        butterflies(&output)
        reverseBits(&output)
        return output
    }

    @inline(__always)
    func inverseRotation(_ a: Float, _ b: Float, at index: Int) -> (first: Float, second: Float) {
        let offset = size / 2 + 2 * index
        let cosine = trig[offset]
        let sine = trig[offset + 1]
        return (a * sine - b * cosine, -(a * cosine + b * sine))
    }

    func inverse(_ input: [Float]) -> [Float] {
        let quarter = size / 4
        let threeQuarters = 3 * quarter
        var output = inverseWork(input)
        for i in 0..<quarter {
            let rotation = inverseRotation(output[2 * i], output[2 * i + 1], at: i)
            output[threeQuarters - 1 - i] = rotation.first
            output[threeQuarters + i] = rotation.second
        }
        for i in 0..<quarter {
            let sample = output[threeQuarters - 1 - i]
            output[quarter - 1 - i] = sample
            output[quarter + i] = -sample
            output[threeQuarters - 1 - i] = output[threeQuarters + i]
        }
        return output
    }

    func forward(_ input: [Float]) -> [Float] {
        let half = size / 2
        let quarter = size / 4
        let eighth = size / 8
        var work = [Float](repeating: 0, count: size)
        var left = half + quarter
        var right = left + 1
        for i in stride(from: 0, to: eighth, by: 2) {
            left -= 4
            let r0 = input[left + 2] + input[right]
            let r1 = input[left] + input[right + 2]
            let t = half - i - 2
            work[half + i] = r1 * trig[t + 1] + r0 * trig[t]
            work[half + i + 1] = r1 * trig[t] - r0 * trig[t + 1]
            right += 4
        }

        right = 1
        for i in stride(from: eighth, to: half - eighth, by: 2) {
            left -= 4
            let r0 = input[left + 2] - input[right]
            let r1 = input[left] - input[right + 2]
            let t = half - i - 2
            work[half + i] = r1 * trig[t + 1] + r0 * trig[t]
            work[half + i + 1] = r1 * trig[t] - r0 * trig[t + 1]
            right += 4
        }

        left = size
        for i in stride(from: half - eighth, to: half, by: 2) {
            left -= 4
            let r0 = -input[left + 2] - input[right]
            let r1 = -input[left] - input[right + 2]
            let t = half - i - 2
            work[half + i] = r1 * trig[t + 1] + r0 * trig[t]
            work[half + i + 1] = r1 * trig[t] - r0 * trig[t + 1]
            right += 4
        }

        butterflies(&work)
        reverseBits(&work)

        var output = [Float](repeating: 0, count: half)
        for i in 0..<quarter {
            let a = work[2 * i]
            let b = work[2 * i + 1]
            let cosine = trig[half + 2 * i]
            let sine = trig[half + 2 * i + 1]
            output[i] = (a * cosine + b * sine) * scale
            output[half - 1 - i] = (a * sine - b * cosine) * scale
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
