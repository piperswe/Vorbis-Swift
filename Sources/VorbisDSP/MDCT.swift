// Adapted from Xiph.Org libvorbis 1.3.7 lib/mdct.c. See LICENSE.

private protocol ButterflySample {
    static func + (_ lhs: Self, _ rhs: Self) -> Self
    static func - (_ lhs: Self, _ rhs: Self) -> Self
    static func * (_ lhs: Self, _ rhs: Float) -> Self
}

private extension ButterflySample {
    @inline(__always)
    static func += (_ lhs: inout Self, _ rhs: Self) { lhs = lhs + rhs }
}

extension Float: ButterflySample {}
extension SIMD2: ButterflySample where Scalar == Float {}

private protocol ButterflyBuffer {
    associatedtype Sample: ButterflySample
    subscript(index: Int) -> Sample { get set }
}

extension SIMD32: ButterflyBuffer where Scalar == Float {
    fileprivate typealias Sample = Float
}

extension Array: ButterflyBuffer where Element == SIMD2<Float> {
    fileprivate typealias Sample = Element
}

extension SIMD8: ButterflySample where Scalar == Float {}

private struct SurroundWork: ButterflyBuffer {
    var values: [SIMD8<Float>]
    subscript(index: Int) -> SIMD8<Float> {
        get { values[index] }
        set { values[index] = newValue }
    }
}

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
    private static func butterfly8<Buffer: ButterflyBuffer>(_ values: inout Buffer, at start: Int) {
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
    private static func butterfly16<Buffer: ButterflyBuffer>(_ values: inout Buffer, at start: Int) {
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
    private static func butterflyTile<Buffer: ButterflyBuffer>(_ values: inout Buffer, at start: Int) {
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
        butterflyTile(&tile, at: 0)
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

    @inline(__always)
    private func stereoButterfly(_ values: inout [SIMD2<Float>], at start: Int, count: Int, trigStep: Int) {
        let half = count / 2
        var trigIndex = 0
        for index in stride(from: start + half - 2, through: start, by: -2) {
            let upper = index + half
            let r0 = values[upper] - values[index]
            let r1 = values[upper + 1] - values[index + 1]
            values[upper] = values[upper] + values[index]
            values[upper + 1] = values[upper + 1] + values[index + 1]
            let cosine = trig[trigIndex]
            let sine = trig[trigIndex + 1]
            values[index] = r1 * sine + r0 * cosine
            values[index + 1] = r1 * cosine - r0 * sine
            trigIndex += trigStep
        }
    }

    private func stereoButterflies(_ values: inout [SIMD2<Float>]) {
        let half = size / 2
        let stages = size.trailingZeroBitCount - 5
        for stage in 0..<(stages - 1) {
            let count = half >> stage
            for start in stride(from: half, to: size, by: count) {
                stereoButterfly(&values, at: start, count: count, trigStep: 4 << stage)
            }
        }
        for start in stride(from: half, to: size, by: 32) {
            Self.butterflyTile(&values, at: start)
        }
    }

    private func reverseStereoBits(_ values: inout [SIMD2<Float>]) {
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

    func inverseStereoWork(_ left: [Float], _ right: [Float]) -> [SIMD2<Float>] {
        let half = size / 2
        let quarter = size / 4
        let threeQuarters = half + quarter
        var output = [SIMD2<Float>](repeating: .zero, count: size)
        for index in 0..<(size / 16) {
            let i = half - 7 - 8 * index
            let o = threeQuarters - 4 - 4 * index
            let t = quarter + 4 * index
            output[o] = negated(SIMD2(left[i + 2], right[i + 2])) * trig[t + 3] - SIMD2(left[i], right[i]) * trig[t + 2]
            output[o + 1] = SIMD2(left[i], right[i]) * trig[t + 3] - SIMD2(left[i + 2], right[i + 2]) * trig[t + 2]
            output[o + 2] = negated(SIMD2(left[i + 6], right[i + 6])) * trig[t + 1] - SIMD2(left[i + 4], right[i + 4]) * trig[t]
            output[o + 3] = SIMD2(left[i + 4], right[i + 4]) * trig[t + 1] - SIMD2(left[i + 6], right[i + 6]) * trig[t]

            let evenInput = i - 1
            let evenOutput = threeQuarters + 4 * index
            let evenTrig = quarter - 4 - 4 * index
            output[evenOutput] = SIMD2(left[evenInput + 4], right[evenInput + 4]) * trig[evenTrig + 3] + SIMD2(left[evenInput + 6], right[evenInput + 6]) * trig[evenTrig + 2]
            output[evenOutput + 1] = SIMD2(left[evenInput + 4], right[evenInput + 4]) * trig[evenTrig + 2] - SIMD2(left[evenInput + 6], right[evenInput + 6]) * trig[evenTrig + 3]
            output[evenOutput + 2] = SIMD2(left[evenInput], right[evenInput]) * trig[evenTrig + 1] + SIMD2(left[evenInput + 2], right[evenInput + 2]) * trig[evenTrig]
            output[evenOutput + 3] = SIMD2(left[evenInput], right[evenInput]) * trig[evenTrig] - SIMD2(left[evenInput + 2], right[evenInput + 2]) * trig[evenTrig + 1]
        }

        stereoButterflies(&output)
        reverseStereoBits(&output)
        return output
    }

    @inline(__always)
    private func negated(_ samples: SIMD2<Float>) -> SIMD2<Float> {
        SIMD2(-samples[0], -samples[1])
    }

    @inline(__always)
    func inverseStereoRotation(_ a: SIMD2<Float>, _ b: SIMD2<Float>, at index: Int)
        -> (first: SIMD2<Float>, second: SIMD2<Float>) {
        let t = size / 2 + 2 * index
        let cosine = trig[t]
        let sine = trig[t + 1]
        return (a * sine - b * cosine, negated(a * cosine + b * sine))
    }

    @inline(__always)
    private func surroundButterfly(_ values: inout SurroundWork, at start: Int, count: Int, trigStep: Int) {
        let half = count / 2
        var trigIndex = 0
        for index in stride(from: start + half - 2, through: start, by: -2) {
            let upper = index + half
            let r0 = values[upper] - values[index]
            let r1 = values[upper + 1] - values[index + 1]
            values[upper] = values[upper] + values[index]
            values[upper + 1] = values[upper + 1] + values[index + 1]
            let cosine = trig[trigIndex]
            let sine = trig[trigIndex + 1]
            values[index] = r1 * sine + r0 * cosine
            values[index + 1] = r1 * cosine - r0 * sine
            trigIndex += trigStep
        }
    }

    private func surroundButterflies(_ values: inout SurroundWork) {
        let half = size / 2
        let stages = size.trailingZeroBitCount - 5
        for stage in 0..<(stages - 1) {
            let count = half >> stage
            for start in stride(from: half, to: size, by: count) {
                surroundButterfly(&values, at: start, count: count, trigStep: 4 << stage)
            }
        }
        for start in stride(from: half, to: size, by: 32) {
            Self.butterflyTile(&values, at: start)
        }
    }

    private func reverseSurroundBits(_ values: inout SurroundWork) {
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

    func checkedSurroundWork(_ input: [[Float]]) -> [SIMD8<Float>]? {
        let left = input[0], right = input[1], center = input[2]
        let low = input[3], rearLeft = input[4], rearRight = input[5]
        // Keep intermediate butterfly sums finite. Other inputs use the scalar transform.
        let magnitude = SIMD8<Float>(repeating: 1e20)
        var packed: [SIMD8<Float>] = []
        packed.reserveCapacity(size / 2)
        for bin in 0..<(size / 2) {
            let value = SIMD8(left[bin], right[bin], center[bin], low[bin],
                              rearLeft[bin], rearRight[bin], 0, 0)
            guard all(value .>= -magnitude), all(value .<= magnitude) else { return nil }
            packed.append(value)
        }
        return inverseSurroundWork(packed)
    }

    private func inverseSurroundWork(_ input: [SIMD8<Float>]) -> [SIMD8<Float>] {
        let half = size / 2
        let quarter = size / 4
        let threeQuarters = half + quarter
        var output = SurroundWork(values: [SIMD8<Float>](repeating: .zero, count: size))
        for index in 0..<(size / 16) {
            let i = half - 7 - 8 * index
            let o = threeQuarters - 4 - 4 * index
            let t = quarter + 4 * index
            output[o] = negatedSurround(input[i + 2]) * trig[t + 3] - input[i] * trig[t + 2]
            output[o + 1] = input[i] * trig[t + 3] - input[i + 2] * trig[t + 2]
            output[o + 2] = negatedSurround(input[i + 6]) * trig[t + 1] - input[i + 4] * trig[t]
            output[o + 3] = input[i + 4] * trig[t + 1] - input[i + 6] * trig[t]

            let evenInput = i - 1
            let evenOutput = threeQuarters + 4 * index
            let evenTrig = quarter - 4 - 4 * index
            output[evenOutput] = input[evenInput + 4] * trig[evenTrig + 3] + input[evenInput + 6] * trig[evenTrig + 2]
            output[evenOutput + 1] = input[evenInput + 4] * trig[evenTrig + 2] - input[evenInput + 6] * trig[evenTrig + 3]
            output[evenOutput + 2] = input[evenInput] * trig[evenTrig + 1] + input[evenInput + 2] * trig[evenTrig]
            output[evenOutput + 3] = input[evenInput] * trig[evenTrig] - input[evenInput + 2] * trig[evenTrig + 1]
        }

        surroundButterflies(&output)
        reverseSurroundBits(&output)
        return output.values
    }

    @inline(__always)
    private func negatedSurround(_ samples: SIMD8<Float>) -> SIMD8<Float> {
        SIMD8(-samples[0], -samples[1], -samples[2], -samples[3],
              -samples[4], -samples[5], -samples[6], -samples[7])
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
