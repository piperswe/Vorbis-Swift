// Adapted from Xiph.Org libvorbis 1.3.7 lib/psy.c. See LICENSE.

private struct ChannelCoupling {
    private static let thresholds: [Float] = [0, 0.5, 1, 1.5, 2.5, 4.5, 8.5, 16.5, 9e10]
    private static let limitedThresholds: [Float] = [0, 0.5, 1, 1.5, 2, 2.5, 4.5, 8.5, 9e10]

    let count: Int
    let channels: Int
    let partition: Int
    let normalStart: Int?
    let threshold: Double
    let pointLimit: Int
    let lowpass: Int
    let beforePoint: Float
    let afterPoint: Float
    let steps: [(magnitude: Int, angle: Int)]
    let floorGains: [Float]

    init(kernel: Kernel, global: Int64, mapping: Int64, info: Int64, blob: Int32,
         count: Int, channels: Int, partition: Int, normalize: Bool, lowpass: Int32, floorTable: Int64) throws {
        self.channels = channels
        self.count = count
        self.partition = partition
        self.lowpass = Int(lowpass)
        normalStart = normalize ? Int(try kernel.load(info + 504, Int32.self)) : nil
        threshold = try kernel.load(info + 512, Double.self)
        let block = try kernel.load(info, Int32.self)
        guard (0...1).contains(block) else { throw KernelFault.invalidReferenceState }
        let blobOffset = Int64(blob) * 4
        pointLimit = Int(try kernel.load(global + 132 + Int64(block) * 60 + blobOffset, Int32.self))
        let preIndex = Int(try kernel.load(global + 252 + blobOffset, Int32.self))
        let postIndex = Int(try kernel.load(global + 312 + blobOffset, Int32.self))
        guard Self.thresholds.indices.contains(preIndex), Self.thresholds.indices.contains(postIndex) else {
            throw KernelFault.invalidReferenceState
        }
        beforePoint = Self.thresholds[preIndex]
        afterPoint = (count > 1000 ? Self.limitedThresholds : Self.thresholds)[postIndex]
        floorGains = try kernel.floats(at: floorTable, count: 256)

        let stepCount = Int(try kernel.load(mapping + 1156, Int32.self))
        guard (0...256).contains(stepCount) else { throw KernelFault.invalidReferenceState }
        var steps: [(Int, Int)] = []
        steps.reserveCapacity(stepCount)
        for index in 0..<stepCount {
            let offset = Int64(index) * 4
            let magnitude = Int(try kernel.load(mapping + 1160 + offset, Int32.self))
            let angle = Int(try kernel.load(mapping + 2184 + offset, Int32.self))
            guard (0..<channels).contains(magnitude), (0..<channels).contains(angle), magnitude != angle else {
                throw KernelFault.invalidReferenceState
            }
            steps.append((magnitude, angle))
        }
        self.steps = steps
    }

    func quantize(_ mdct: [Float], to output: inout [Int32], active: inout [Int32]) throws {
        let originalActivity = active
        var floor = [Float](repeating: 0, count: channels * partition)
        var raw = floor
        var quantized = floor
        var flags = [Bool](repeating: false, count: channels * partition)
        var candidates: [Int] = []
        candidates.reserveCapacity(partition)

        for start in stride(from: 0, to: count, by: partition) {
            let length = min(partition, count - start)
            active = originalActivity
            for channel in 0..<channels {
                let firstBin = channel * count + start
                let scratch = channel * partition
                if active[channel] != 0 {
                    for index in 0..<length {
                        let coefficient = mdct[firstBin + index]
                        let floorIndex = Int(output[firstBin + index])
                        guard floorGains.indices.contains(floorIndex) else { throw KernelFault.invalidReferenceState }
                        let gain = floorGains[floorIndex]
                        let power = coefficient * coefficient
                        let point = start + index >= pointLimit ? afterPoint : beforePoint
                        let bin = scratch + index
                        let ratio = Float(Double(abs(coefficient)) / Double(gain))
                        flags[bin] = !(ratio < point)
                        quantized[bin] = power
                        raw[bin] = coefficient < 0 ? -power : power
                        floor[bin] = gain * gain
                    }
                    normalize(start: start, length: length, scratch: scratch, firstBin: firstBin,
                              raw: raw, quantized: &quantized, floor: floor, flags: nil,
                              output: &output, candidates: &candidates)
                } else {
                    for index in 0..<length {
                        let bin = scratch + index
                        floor[bin] = 1e-10
                        raw[bin] = 0
                        quantized[bin] = 0
                        flags[bin] = false
                        output[firstBin + index] = 0
                    }
                }
            }

            for (magnitude, angle) in steps where active[magnitude] != 0 || active[angle] != 0 {
                active[angle] = 1
                active[magnitude] = 1
                let magnitudeBin = magnitude * count + start
                let angleBin = angle * count + start
                let magnitudeScratch = magnitude * partition
                let angleScratch = angle * partition
                for index in 0..<length {
                    let m = magnitudeScratch + index
                    let a = angleScratch + index
                    if start + index < lowpass {
                        if flags[m] || flags[a] {
                            raw[m] = abs(raw[m]) + abs(raw[a])
                            quantized[m] += quantized[a]
                            flags[m] = true
                            flags[a] = true

                            let mBin = magnitudeBin + index
                            let aBin = angleBin + index
                            let x = output[mBin]
                            let y = output[aBin]
                            let delta: Int32
                            if integerMagnitude(x) > integerMagnitude(y) {
                                delta = x > 0 ? x &- y : y &- x
                            } else {
                                delta = y > 0 ? x &- y : y &- x
                                output[mBin] = y
                            }
                            if delta >= integerMagnitude(output[mBin]) &* 2 {
                                output[aBin] = 0 &- delta
                                output[mBin] = 0 &- output[mBin]
                            } else {
                                output[aBin] = delta
                            }
                        } else {
                            if start + index < pointLimit {
                                raw[m] += raw[a]
                                quantized[m] = abs(raw[m])
                            } else {
                                let energy = abs(raw[m]) + abs(raw[a])
                                raw[m] = raw[m] + raw[a] < 0 ? -energy : energy
                                quantized[m] = energy
                            }
                            raw[a] = 0
                            quantized[a] = 0
                            flags[a] = true
                            output[angleBin + index] = 0
                        }
                    }
                    let combined = floor[m] + floor[a]
                    floor[m] = combined
                    floor[a] = combined
                }
                normalize(start: start, length: length, scratch: magnitudeScratch, firstBin: magnitudeBin,
                          raw: raw, quantized: &quantized, floor: floor, flags: flags,
                          output: &output, candidates: &candidates)
            }
        }

        active = originalActivity
        for (magnitude, angle) in steps where active[magnitude] != 0 || active[angle] != 0 {
            active[magnitude] = 1
            active[angle] = 1
        }
    }

    private func normalize(start: Int, length: Int, scratch: Int, firstBin: Int,
                           raw: [Float], quantized: inout [Float], floor: [Float],
                           flags: [Bool]?, output: inout [Int32], candidates: inout [Int]) {
        let firstNormalized = normalStart.map { min(length, $0 - start) } ?? length
        candidates.removeAll(keepingCapacity: true)
        var energy: Float = 0
        for index in 0..<length {
            let bin = scratch + index
            if flags?[bin] == true { continue }
            let ratio = quantized[bin] / floor[bin]
            if index >= firstNormalized && ratio < 0.25 && (flags == nil || start + index >= pointLimit) {
                energy += ratio
                candidates.append(index)
            } else {
                let magnitude = Double(ratio).squareRoot().rounded(.toNearestOrEven)
                let value = Int32(exactly: raw[bin] < 0 ? -magnitude : magnitude) ?? .min
                output[firstBin + index] = value
                if index >= firstNormalized {
                    quantized[bin] = Float(value &* value) * floor[bin]
                }
            }
        }

        guard let first = candidates.first else { return }
        // Sorting only matters when the remaining energy can promote two bins.
        if !(Double(energy - 1) >= threshold) {
            var selected: Int? = nil
            if Double(energy) >= threshold {
                var strongest = first
                for index in candidates.dropFirst() where quantized[scratch + index] > quantized[scratch + strongest] {
                    strongest = index
                }
                selected = strongest
            }
            for index in candidates {
                let bin = scratch + index
                if index == selected {
                    output[firstBin + index] = raw[bin].sign == .minus ? -1 : 1
                    quantized[bin] = floor[bin]
                } else {
                    output[firstBin + index] = 0
                    quantized[bin] = 0
                }
            }
            return
        }

        candidates.sort { quantized[scratch + $0] > quantized[scratch + $1] }
        for index in candidates {
            let bin = scratch + index
            if Double(energy) >= threshold {
                output[firstBin + index] = raw[bin].sign == .minus ? -1 : 1
                energy -= 1
                quantized[bin] = floor[bin]
            } else {
                output[firstBin + index] = 0
                quantized[bin] = 0
            }
        }
    }

    private func integerMagnitude(_ value: Int32) -> Int32 {
        value < 0 ? 0 &- value : value
    }
}

extension Kernel {
    func coupleQuantized(_ blob: Int32, _ global: Int64, _ lookup: Int64, _ mapping: Int64,
                         _ mdctPlanes: Int64, _ workPlanes: Int64, _ nonzero: Int64,
                         _ lowpass: Int32, _ channels: Int32, _ table: Int64) throws {
        let count = Int(try load(lookup, Int32.self))
        let info = try load(lookup + 8, Int64.self)
        let normalize = try load(info + 500, Int32.self) != 0
        let partition = normalize ? Int(try load(info + 508, Int32.self)) : 16
        guard (1...8).contains(channels), (0..<15).contains(blob), (1...4096).contains(count),
              (1...512).contains(partition) else {
            return try port__vp_couple_quantize_normalize(blob, global, lookup, mapping, mdctPlanes,
                                                          workPlanes, nonzero, lowpass, channels)
        }

        let channelCount = Int(channels)
        let config = try ChannelCoupling(kernel: self, global: global, mapping: mapping, info: info,
                                         blob: blob, count: count, channels: channelCount,
                                         partition: partition, normalize: normalize, lowpass: lowpass,
                                         floorTable: table)
        let inputs = try int64s(at: mdctPlanes, count: channelCount)
        let outputs = try int64s(at: workPlanes, count: channelCount)
        var active = try int32s(at: nonzero, count: channelCount)
        var mdct: [Float] = []
        var work: [Int32] = []
        mdct.reserveCapacity(count * channelCount)
        work.reserveCapacity(count * channelCount)
        for (input, output) in zip(inputs, outputs) {
            mdct.append(contentsOf: try floats(at: input, count: count))
            work.append(contentsOf: try int32s(at: output, count: count))
        }
        try config.quantize(mdct, to: &work, active: &active)
        for (channel, address) in outputs.enumerated() {
            let start = channel * count
            try writeInt32s(work[start..<start + count], at: address)
        }
        try writeInt32s(active[...], at: nonzero)
    }
}
