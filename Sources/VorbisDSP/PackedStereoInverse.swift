import Foundation

struct PackedStereoInverse {
    private struct Factor {
        let cosine: SIMD8<Float>
        let sine: SIMD8<Float>

        init(angle: Double, other: Double) {
            let firstCosine = Float(cos(angle))
            let lastCosine = Float(cos(other))
            let firstSine = Float(sin(angle))
            let lastSine = Float(sin(other))
            cosine = SIMD8(firstCosine, firstCosine, firstCosine, firstCosine,
                           lastCosine, lastCosine, lastCosine, lastCosine)
            sine = SIMD8(firstSine, firstSine, firstSine, firstSine,
                         lastSine, lastSine, lastSine, lastSine)
        }
    }

    private struct Input {
        let first: Int
        let last: Int
        let rotation: Factor
    }

    private struct Rotation {
        let first: Factor
        let second: Factor
        let third: Factor
    }

    private struct Stage {
        let width: Int
        let rotations: [Rotation]
    }

    private let size: Int
    private let inputs: [Input]
    private let outputs: [Factor]
    private let firstRadixIsTwo: Bool
    private let stages: [Stage]

    init(size: Int) {
        self.size = size
        let count = size / 4
        let angle = Double.pi / Double(size / 2)
        let bits = count.trailingZeroBitCount
        let radices = (bits.isMultiple(of: 2) ? [] : [2]) + [Int](repeating: 4, count: bits / 2)
        firstRadixIsTwo = radices[0] == 2
        func originalIndex(_ index: Int) -> Int {
            var digits = index
            var place = count
            var offset = 0
            for radix in radices {
                place /= radix
                offset += (digits % radix) * place
                digits /= radix
            }
            return offset
        }
        inputs = (0..<count / 2).map { index in
            let first = originalIndex(2 * index)
            let last = originalIndex(2 * index + 1)
            let factor = Factor(angle: Double(first) * angle, other: Double(last) * angle)
            return Input(first: 2 * first, last: 2 * last, rotation: factor)
        }
        outputs = (0..<count / 2).map { index in
            Factor(angle: (Double(2 * index) + 0.25) * angle,
                   other: (Double(2 * index) + 1.25) * angle)
        }
        var prepared: [Stage] = []
        var width = radices[0] == 2 ? 1 : 2
        while width < count / 2 {
            let step = Double.pi / Double(4 * width)
            let rotations = (0..<width).map { pair in
                let first = Double(2 * pair) * step
                let last = Double(2 * pair + 1) * step
                return Rotation(first: Factor(angle: first, other: last),
                                second: Factor(angle: first * 2, other: last * 2),
                                third: Factor(angle: first * 3, other: last * 3))
            }
            prepared.append(Stage(width: width, rotations: rotations))
            width *= 4
        }
        stages = prepared
    }

    @inline(__always)
    private func rotateQuarterTurn(_ values: SIMD8<Float>) -> SIMD8<Float> {
        SIMD8(-values[1], values[0], -values[3], values[2],
              -values[5], values[4], -values[7], values[6])
    }

    @inline(__always)
    private func multiply(_ values: SIMD8<Float>, _ factor: Factor) -> SIMD8<Float> {
        values * factor.cosine + rotateQuarterTurn(values) * factor.sine
    }

    @inline(__always)
    private func appendRotation(_ first: SIMD4<Float>, _ last: SIMD4<Float>,
                                to output: inout [SIMD2<Float>]) {
        output.append(SIMD2(first[1], first[3]))
        output.append(SIMD2(-first[0], -first[2]))
        output.append(SIMD2(last[0], last[2]))
        output.append(SIMD2(-last[1], -last[3]))
    }

    func inverseRotations(_ left: [Float], _ right: [Float]) -> [SIMD2<Float>]? {
        let half = size / 2
        let pairs = size / 8
        var work = [SIMD8<Float>](repeating: .zero, count: pairs)
        var magnitudes = SIMD8<Float>.zero
        for (index, mapping) in inputs.enumerated() {
            let first = mapping.first
            let last = mapping.last
            let firstReverse = half - 1 - first
            let lastReverse = half - 1 - last
            let values = SIMD8(left[first], -left[firstReverse], right[first], -right[firstReverse],
                               left[last], -left[lastReverse], right[last], -right[lastReverse])
            magnitudes += SIMD8(abs(values[0]), abs(values[1]), abs(values[2]), abs(values[3]),
                                abs(values[4]), abs(values[5]), abs(values[6]), abs(values[7]))
            work[index] = multiply(values, mapping.rotation)
        }
        let totalLeft = (magnitudes[0] + magnitudes[1]) + (magnitudes[4] + magnitudes[5])
        let totalRight = (magnitudes[2] + magnitudes[3]) + (magnitudes[6] + magnitudes[7])
        // Bound each spectrum's norm before using the alternate transform.
        guard totalLeft <= 1, totalRight <= 1 else { return nil }
        if firstRadixIsTwo {
            for index in work.indices {
                let first = work[index].lowHalf
                let last = work[index].highHalf
                work[index] = SIMD8(lowHalf: first + last, highHalf: first - last)
            }
        } else {
            for index in stride(from: 0, to: pairs, by: 2) {
                let first = work[index]
                let last = work[index + 1]
                let sums = first + last
                let differences = first - last
                let delta = differences.highHalf
                let twist = SIMD4(-delta[1], delta[0], -delta[3], delta[2])
                work[index] = SIMD8(lowHalf: sums.lowHalf + sums.highHalf,
                                    highHalf: differences.lowHalf + twist)
                work[index + 1] = SIMD8(lowHalf: sums.lowHalf - sums.highHalf,
                                        highHalf: differences.lowHalf - twist)
            }
        }
        for stage in stages {
            let width = stage.width
            for start in stride(from: 0, to: pairs, by: 4 * width) {
                for (offset, factor) in stage.rotations.enumerated() {
                    let i = start + offset
                    let a = work[i]
                    let b = multiply(work[i + width], factor.first)
                    let c = multiply(work[i + 2 * width], factor.second)
                    let d = multiply(work[i + 3 * width], factor.third)
                    let firstSum = a + c
                    let firstDifference = a - c
                    let secondSum = b + d
                    let twist = rotateQuarterTurn(b - d)
                    work[i] = firstSum + secondSum
                    work[i + width] = firstDifference + twist
                    work[i + 2 * width] = firstSum - secondSum
                    work[i + 3 * width] = firstDifference - twist
                }
            }
        }
        var output: [SIMD2<Float>] = []
        output.reserveCapacity(size / 2)
        for index in 0..<pairs / 2 {
            let first = multiply(work[index], outputs[index])
            let mirror = pairs - 1 - index
            let last = multiply(work[mirror], outputs[mirror])
            appendRotation(first.lowHalf, last.highHalf, to: &output)
            appendRotation(first.highHalf, last.lowHalf, to: &output)
        }
        return output
    }
}
