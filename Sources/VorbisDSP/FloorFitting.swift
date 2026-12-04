// Adapted from Xiph.Org libvorbis 1.3.7 lib/floor1.c. See LICENSE.

let floorFitQuantizationScale = Float(bitPattern: 1089080993)

private struct FloorFitSums {
    var x: Int32 = 0
    var y: Int32 = 0
    var xx: Int32 = 0
    var xy: Int32 = 0
    var count: Int32 = 0

    mutating func add(x: Int32, y: Int32) {
        self.x &+= x
        self.y &+= y
        xx &+= x &* x
        xy &+= x &* y
        count &+= 1
    }
}

private struct FloorFitInterval {
    var audible = FloorFitSums()
    var masked = FloorFitSums()

    mutating func add(x: Int32, y: Int32, isAudible: Bool) {
        guard y != 0 else { return }
        if isAudible {
            audible.add(x: x, y: y)
        } else {
            masked.add(x: x, y: y)
        }
    }
}

private struct FloorFitPoint {
    var fromLeft: Int32 = -200
    var fromRight: Int32 = -200

    var value: Int32 {
        if fromLeft < 0 { return fromRight }
        if fromRight < 0 { return fromLeft }
        return (fromLeft + fromRight) >> 1
    }
}

private struct FloorFit {
    // Quantized levels occupy ten bits. Keep the audibility flag with its
    // level so both the interval sums and error checks read one sample array.
    private static let levelMask: UInt16 = 0x03ff
    private static let audibleBit: UInt16 = 0x0400

    let posts: [Int32]
    let sorted: [Int]
    let order: [Int]
    let lower: [Int]
    let upper: [Int]
    let count: Int
    let maxOver: Float
    let maxUnder: Float
    let maxError: Float
    let weight: Float
    let attenuation: Float

    init?(kernel: Kernel, lookup: Int64) throws {
        count = Int(try kernel.load(lookup + 1288, Int32.self))
        let postCount = Int(try kernel.load(lookup + 1284, Int32.self))
        guard (1...4096).contains(count), (2...65).contains(postCount) else { return nil }
        let info = try kernel.load(lookup + 1296, Int64.self)
        posts = try kernel.int32s(at: info + 836, count: postCount)
        order = try kernel.int32s(at: lookup + 520, count: postCount).map(Int.init)
        lower = try kernel.int32s(at: lookup + 1032, count: postCount - 2).map(Int.init)
        upper = try kernel.int32s(at: lookup + 780, count: postCount - 2).map(Int.init)
        sorted = try kernel.int32s(at: lookup, count: postCount).map(Int.init)
        guard posts[0] == 0, posts[1] == count, sorted.first == 0, sorted.last == count,
              zip(sorted, sorted.dropFirst()).allSatisfy({ $0 < $1 }) else { return nil }
        for i in posts.indices {
            guard order.indices.contains(order[i]), sorted[order[i]] == Int(posts[i]) else { return nil }
            if i >= 2 {
                let left = lower[i - 2], right = upper[i - 2]
                guard (0..<i).contains(left), (0..<i).contains(right),
                      posts[left] < posts[i], posts[i] < posts[right] else { return nil }
            }
        }
        maxOver = try kernel.load(info + 1096, Float.self)
        maxUnder = try kernel.load(info + 1100, Float.self)
        maxError = try kernel.load(info + 1104, Float.self)
        weight = try kernel.load(info + 1108, Float.self)
        attenuation = try kernel.load(info + 1112, Float.self)
    }

    func fit(mask: [Float], mdct: [Float]) throws -> [Int32]? {
        func quantize(_ bin: Int) -> UInt16 {
            let sample = mask[bin]
            let scaled = sample * floorFitQuantizationScale + 1023.5
            let level: UInt16
            if scaled > 0, scaled < 2_147_483_648 {
                level = scaled >= 1023 ? Self.levelMask : UInt16(scaled)
            } else {
                level = 0
            }
            return mdct[bin] + attenuation >= sample ? level | Self.audibleBit : level
        }
        var sample = quantize(0)
        var bins: [UInt16] = []
        bins.reserveCapacity(count)
        bins.append(sample)
        var intervals: [FloorFitInterval] = []
        intervals.reserveCapacity(posts.count - 1)
        var hasAudible = false
        for i in 0..<(sorted.count - 1) {
            var interval = FloorFitInterval()
            let start = sorted[i]
            let end = min(sorted[i + 1] + 1, count)
            // Adjacent intervals both include their shared endpoint.
            interval.add(x: Int32(start), y: Int32(sample & Self.levelMask), isAudible: sample & Self.audibleBit != 0)
            for bin in (start + 1)..<end {
                sample = quantize(bin)
                bins.append(sample)
                interval.add(x: Int32(bin), y: Int32(sample & Self.levelMask), isAudible: sample & Self.audibleBit != 0)
            }
            hasAudible = hasAudible || interval.audible.count != 0
            intervals.append(interval)
        }
        guard hasAudible else { return nil }

        let (first, last, _) = fitLine(intervals[...], start: 0, end: Int32(count))
        var points = [FloorFitPoint](repeating: FloorFitPoint(), count: posts.count)
        points[0] = FloorFitPoint(fromLeft: first, fromRight: first)
        points[1] = FloorFitPoint(fromLeft: last, fromRight: last)
        var leftNeighbors = [Int](repeating: 0, count: posts.count)
        var rightNeighbors = [Int](repeating: 1, count: posts.count)
        var searched = [Int](repeating: -1, count: posts.count)

        for i in 2..<posts.count {
            let position = order[i]
            let left = leftNeighbors[position]
            let right = rightNeighbors[position]
            guard searched[left] != right else { continue }
            searched[left] = right
            let leftValue = points[left].value
            let rightValue = points[right].value
            guard leftValue != -1, rightValue != -1 else { throw KernelFault.invalidReferenceState }
            if !exceedsError(start: posts[left], end: posts[right], first: leftValue, last: rightValue,
                             bins: bins) { continue }

            let (leftFirst, leftLast, validLeft) = fitLine(intervals[order[left]..<position],
                                                          start: posts[left], end: posts[i])
            let (rightFirst, rightLast, validRight) = fitLine(intervals[position..<order[right]],
                                                             start: posts[i], end: posts[right])
            guard validLeft || validRight else { continue }
            let leftStart = validLeft ? leftFirst : leftValue
            let leftEnd = validLeft ? leftLast : rightFirst
            let rightStart = validRight ? rightFirst : leftEnd
            let rightEnd = validRight ? rightLast : rightValue

            points[left].fromRight = leftStart
            if left == 0 { points[left].fromLeft = leftStart }
            points[i] = FloorFitPoint(fromLeft: leftEnd, fromRight: rightStart)
            points[right].fromLeft = rightEnd
            if right == 1 { points[right].fromRight = rightEnd }

            if leftEnd >= 0 || rightStart >= 0 {
                for bin in (0..<position).reversed() {
                    guard rightNeighbors[bin] == right else { break }
                    rightNeighbors[bin] = i
                }
                for bin in (position + 1)..<posts.count {
                    guard leftNeighbors[bin] == left else { break }
                    leftNeighbors[bin] = i
                }
            }
        }
        var output = [points[0].value, points[1].value]
        output.reserveCapacity(posts.count)
        for i in 2..<posts.count {
            let left = lower[i - 2]
            let right = upper[i - 2]
            let first = output[left] & 0x7fff
            let last = output[right] & 0x7fff
            let predicted = first + (last - first) * (posts[i] - posts[left]) / (posts[right] - posts[left])
            let value = points[i].value
            output.append(value >= 0 && predicted != value ? value : predicted | 0x8000)
        }
        return output
    }

    private func fitLine(_ intervals: ArraySlice<FloorFitInterval>, start: Int32, end: Int32)
        -> (Int32, Int32, Bool) {
        var x = 0.0
        var y = 0.0
        var xx = 0.0
        var xy = 0.0
        var count = 0.0
        for interval in intervals {
            let a = interval.audible
            let b = interval.masked
            let emphasis = Double(Float(b.count + a.count) * weight / Float(a.count + 1)) + 1
            x += Double(b.x) + Double(a.x) * emphasis
            y += Double(b.y) + Double(a.y) * emphasis
            xx += Double(b.xx) + Double(a.xx) * emphasis
            xy += Double(b.xy) + Double(a.xy) * emphasis
            count += Double(b.count) + Double(a.count) * emphasis
        }
        let denominator = count * xx - x * x
        guard denominator > 0 else { return (0, 0, false) }
        let intercept = (y * xx - xy * x) / denominator
        let slope = (count * xy - x * y) / denominator
        let first = Int32(exactly: (intercept + slope * Double(start)).rounded(.toNearestOrEven)) ?? .min
        let last = Int32(exactly: (intercept + slope * Double(end)).rounded(.toNearestOrEven)) ?? .min
        return (min(1023, max(0, first)), min(1023, max(0, last)), true)
    }

    private func exceedsError(start: Int32, end: Int32, first: Int32, last: Int32,
                              bins: [UInt16]) -> Bool {
        let width = end - start
        // These integral limits are exact for the bounded floor levels.
        if width >= 32, maxOver == 60, maxUnder == 30 {
            return exceedsStandardError(start: start, end: end, first: first, last: last, bins: bins)
        }
        let change = last - first
        let step = change / width
        let direction: Int32 = change < 0 ? -1 : 1
        let remainder = abs(change) - abs(step * width)
        var error: Int32 = 0
        var y = first
        var deviation: Int32 = 0
        for bin in Int(start)..<Int(end) {
            let sample = bins[bin]
            let value = Int32(sample & Self.levelMask)
            let difference = y - value
            deviation &+= difference &* difference
            if sample & Self.audibleBit != 0 && (bin == start || value != 0) {
                if Float(y) + maxOver < Float(value) || Float(y) - maxUnder > Float(value) {
                    return true
                }
            }
            // The floor has at most 4,096 bins. The accumulated error is
            // below twice the width, so the sign gives the crossing mask.
            error &+= remainder
            let crossing = ~((error &- width) >> 31)
            error &-= width & crossing
            y &+= step &+ (direction & crossing)
        }
        let length = Float(width)
        if maxOver * maxOver / length > maxError || maxUnder * maxUnder / length > maxError { return false }
        return Float(deviation / width) > maxError
    }

    private func exceedsStandardError(start: Int32, end: Int32, first: Int32, last: Int32, bins: [UInt16]) -> Bool {
        let width = end - start
        let change = last - first
        let slope = change / width
        let direction: Int32 = change < 0 ? -1 : 1
        let remainder = abs(change) - abs(slope * width)
        let lanes = SIMD4<Int32>(0, 1, 2, 3)
        let widthVector = SIMD4<Int32>(repeating: width)
        let offsets = lanes &* remainder
        // Each lane starts at a different point on the same integer line.
        let laneSteps = SIMD4<Int32>(0, 0, (2 * remainder) / width, (3 * remainder) / width)
        var phase = offsets &- laneSteps &* width
        var levels = SIMD4(repeating: first) &+ lanes &* slope &+ laneSteps &* direction
        let wholeStep = 4 * slope + direction * ((4 * remainder) / width)
        let phaseStep = (4 * remainder) % width
        var deviation = SIMD4<Int32>.zero
        var bin = Int(start)
        // The first audible bin is checked even when its quantized level is zero.
        if bins[bin] & Self.audibleBit != 0 && bins[bin] & Self.levelMask == 0
            && (first < -60 || first > 30) {
            return true
        }
        while bin + 4 <= Int(end) {
            let packed = SIMD4(Int32(bins[bin]), Int32(bins[bin + 1]), Int32(bins[bin + 2]), Int32(bins[bin + 3]))
            let values = packed & Int32(Self.levelMask)
            let difference = levels &- values
            let audible = ((packed & Int32(Self.audibleBit)) .!= 0) .& (values .!= 0)
            if any(audible .& ((difference .< -60) .| (difference .> 30))) { return true }
            deviation = deviation &+ (difference &* difference)
            // Advance the four lanes by a complete group while retaining each remainder.
            phase = phase &+ phaseStep
            let crossing = phase .>= widthVector
            phase.replace(with: phase &- width, where: crossing)
            levels = levels &+ wholeStep
            levels.replace(with: levels &+ direction, where: crossing)
            bin += 4
        }
        var remainderDeviation: Int32 = 0
        for lane in 0..<(Int(end) - bin) {
            let packed = bins[bin + lane]
            let value = Int32(packed & Self.levelMask)
            let difference = levels[lane] - value
            if packed & Self.audibleBit != 0, value != 0, difference < -60 || difference > 30 {
                return true
            }
            remainderDeviation &+= difference &* difference
        }
        let length = Float(width)
        if maxOver * maxOver / length > maxError || maxUnder * maxUnder / length > maxError { return false }
        let total = deviation[0] &+ deviation[1] &+ deviation[2] &+ deviation[3] &+ remainderDeviation
        return Float(total / width) > maxError
    }
}

extension Kernel {
    func fitFloor(_ block: Int64, _ lookup: Int64, _ mdct: Int64, _ mask: Int64) throws -> Int64 {
        guard let fit = try FloorFit(kernel: self, lookup: lookup) else {
            return try port_floor1_fit(block, lookup, mdct, mask)
        }
        guard let posts = try fit.fit(mask: floats(at: mask, count: fit.count),
                                      mdct: floats(at: mdct, count: fit.count)) else { return 0 }
        let output = try port__vorbis_block_alloc(block, Int64(posts.count) * 4)
        try writeInt32s(posts[...], at: output)
        return output
    }
}
