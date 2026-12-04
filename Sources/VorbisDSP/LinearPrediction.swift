// Adapted from Xiph.Org libvorbis 1.3.7 lib/lpc.c. See LICENSE.

extension Kernel {
    func fitLinearPrediction(_ source: Int64, _ destination: Int64, count: Int32, order: Int32) throws -> Float? {
        guard (1...65_536).contains(count), (1...64).contains(order) else { return nil }
        let size = Int(count)
        let taps = Int(order)
        let input = try floats(at: source, count: size).map(Double.init)
        var correlation = [Double](repeating: 0, count: taps + 1)
        for lag in 0...min(taps, size - 1) {
            var sum: Double = 0
            for index in lag..<size {
                sum += input[index] * input[index - lag]
            }
            correlation[lag] = sum
        }

        var coefficients = [Double](repeating: 0, count: taps)
        var error = correlation[0] * (1.0 + 1e-10)
        let epsilon = 1e-9 * correlation[0] + 1e-10
        for i in coefficients.indices {
            if error < epsilon { break }
            var reflection = -correlation[i + 1]
            for j in 0..<i { reflection -= coefficients[j] * correlation[i - j] }
            reflection /= error
            coefficients[i] = reflection
            let middle = i / 2
            for j in 0..<middle {
                let opposite = i - 1 - j
                let earlier = coefficients[j]
                coefficients[j] += reflection * coefficients[opposite]
                coefficients[opposite] += reflection * earlier
            }
            if !i.isMultiple(of: 2) { coefficients[middle] += coefficients[middle] * reflection }
            error *= 1 - reflection * reflection
        }

        var damping: Double = 0.99
        var output: [Float] = []
        output.reserveCapacity(taps)
        for coefficient in coefficients {
            output.append(Float(coefficient * damping))
            damping *= 0.99
        }
        try writeFloats(output, at: destination)
        return Float(error)
    }

    func extrapolateLinearPrediction(_ coefficients: Int64, _ prime: Int64, order: Int32,
                                     _ destination: Int64, count: Int64) throws -> Bool {
        guard (1...64).contains(order), (1...65_536).contains(count) else { return false }
        if coefficients >> 32 == destination >> 32 {
            let offset = Int64(UInt32(truncatingIfNeeded: destination)) - Int64(UInt32(truncatingIfNeeded: coefficients))
            // The original predictor reads its taps after every output write.
            if -count * 4 < offset, offset < Int64(order) * 4 { return false }
        }
        let taps = Int(order)
        let frames = Int(count)
        let reversed = Array(try floats(at: coefficients, count: taps).reversed())
        var work = [Float](repeating: 0, count: taps + frames)
        if prime != 0 { work.replaceSubrange(0..<taps, with: try floats(at: prime, count: taps)) }
        for frame in 0..<frames {
            var value: Float = 0
            for i in reversed.indices { value -= work[frame + i] * reversed[i] }
            work[frame + taps] = value
        }
        try writeFloats(Array(work[taps...]), at: destination)
        return true
    }
}
