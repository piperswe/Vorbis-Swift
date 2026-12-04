// Adapted from Xiph.Org libvorbis 1.3.7 lib/psy.c. See LICENSE.

@inline(__always)
func normalizedCouplingValue(_ power: Float, negative: Bool) -> Int32 {
    if power >= 0, power <= 6.25 {
        // Squared half-integer boundaries preserve round-to-nearest-even.
        let magnitude: Int32
        if power <= 0.25 {
            magnitude = 0
        } else if power < 2.25 {
            magnitude = 1
        } else {
            magnitude = 2
        }
        return negative ? -magnitude : magnitude
    }
    let magnitude = Double(power).squareRoot().rounded(.toNearestOrEven)
    return Int32(exactly: negative ? -magnitude : magnitude) ?? .min
}

private struct ChannelCoupling {
    private struct Bin {
        var floor: Float
        var raw: Float = 0
        var power: Float = 0
        var lossless = false
    }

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

    func quantize(_ mdct: [Float], to output: inout [Int32], active: inout [Int32], codedFrames: Int) throws {
        let originalActivity = active
        var bins = [Bin](repeating: Bin(floor: 0), count: channels * partition)
        var candidates: [Int] = []
        candidates.reserveCapacity(partition)

        for start in stride(from: 0, to: codedFrames, by: partition) {
            // Normalization can promote a bin anywhere in the final coded partition.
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
                        let ratio = Float(Double(abs(coefficient)) / Double(gain))
                        bins[scratch + index] = Bin(floor: gain * gain, raw: coefficient < 0 ? -power : power,
                                                    power: power, lossless: !(ratio < point))
                    }
                    normalize(start: start, length: length, scratch: scratch, firstBin: firstBin,
                              bins: &bins, coupled: false, output: &output, candidates: &candidates)
                } else {
                    for index in 0..<length {
                        bins[scratch + index] = Bin(floor: 1e-10)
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
                    let magnitudeIndex = magnitudeScratch + index
                    let angleIndex = angleScratch + index
                    var m = bins[magnitudeIndex]
                    var a = bins[angleIndex]
                    if start + index < lowpass {
                        if m.lossless || a.lossless {
                            m.raw = abs(m.raw) + abs(a.raw)
                            m.power += a.power
                            m.lossless = true
                            a.lossless = true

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
                                m.raw += a.raw
                                m.power = abs(m.raw)
                            } else {
                                let energy = abs(m.raw) + abs(a.raw)
                                m.raw = m.raw + a.raw < 0 ? -energy : energy
                                m.power = energy
                            }
                            a.raw = 0
                            a.power = 0
                            a.lossless = true
                            output[angleBin + index] = 0
                        }
                    }
                    let combined = m.floor + a.floor
                    m.floor = combined
                    a.floor = combined
                    bins[magnitudeIndex] = m
                    bins[angleIndex] = a
                }
                normalize(start: start, length: length, scratch: magnitudeScratch, firstBin: magnitudeBin,
                          bins: &bins, coupled: true, output: &output, candidates: &candidates)
            }
        }

        active = originalActivity
        for (magnitude, angle) in steps where active[magnitude] != 0 || active[angle] != 0 {
            active[magnitude] = 1
            active[angle] = 1
        }
    }

    private func normalize(start: Int, length: Int, scratch: Int, firstBin: Int,
                           bins: inout [Bin], coupled: Bool, output: inout [Int32], candidates: inout [Int]) {
        let firstNormalized = normalStart.map { min(length, $0 - start) } ?? length
        candidates.removeAll(keepingCapacity: true)
        var energy: Float = 0
        for index in 0..<length {
            let binIndex = scratch + index
            let bin = bins[binIndex]
            if coupled && bin.lossless { continue }
            let ratio = bin.power / bin.floor
            if index >= firstNormalized && ratio < 0.25 && (!coupled || start + index >= pointLimit) {
                energy += ratio
                candidates.append(index)
            } else {
                let value = normalizedCouplingValue(ratio, negative: bin.raw < 0)
                output[firstBin + index] = value
                if index >= firstNormalized {
                    bins[binIndex].power = Float(value &* value) * bin.floor
                }
            }
        }

        guard let first = candidates.first else { return }
        // Sorting only matters when the remaining energy can promote two bins.
        if !(Double(energy - 1) >= threshold) {
            var selected: Int? = nil
            if Double(energy) >= threshold {
                var strongest = first
                for index in candidates.dropFirst() where bins[scratch + index].power > bins[scratch + strongest].power {
                    strongest = index
                }
                selected = strongest
            }
            for index in candidates {
                let bin = scratch + index
                if index == selected {
                    output[firstBin + index] = bins[bin].raw.sign == .minus ? -1 : 1
                    bins[bin].power = bins[bin].floor
                } else {
                    output[firstBin + index] = 0
                    bins[bin].power = 0
                }
            }
            return
        }

        candidates.sort { bins[scratch + $0].power > bins[scratch + $1].power }
        for index in candidates {
            let bin = scratch + index
            if Double(energy) >= threshold {
                output[firstBin + index] = bins[bin].raw.sign == .minus ? -1 : 1
                energy -= 1
                bins[bin].power = bins[bin].floor
            } else {
                output[firstBin + index] = 0
                bins[bin].power = 0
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
                         _ lowpass: Int32, _ channels: Int32, _ table: Int64, setup: Int64) throws {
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
        let codedFrames = channels == 2
            ? ((try? codedStereoFrames(mapping, setup: setup, count: count)) ?? count)
            : count
        let planeBytes = count * 4
        func hasArenaPlane(_ address: Int64) throws -> Bool {
            guard address >> 32 != 1 else { return false }
            return try bufferSize(address) >= planeBytes
        }
        if channels == 2, active[0] == 0, active[1] == 0,
           rangesAreDisjoint(outputs[0], Int64(planeBytes), outputs[1], Int64(planeBytes)),
           try inputs.allSatisfy(hasArenaPlane), try outputs.allSatisfy(hasArenaPlane) {
            // With both channels inactive, coupling only clears coded bins,
            // including the remaining bins in the last normalization partition.
            let cleared = min(count, (codedFrames + partition - 1) / partition * partition)
            for output in outputs { try fill(at: output, count: cleared * 4, with: 0) }
            return
        }
        var mdct: [Float] = []
        var work: [Int32] = []
        mdct.reserveCapacity(count * channelCount)
        work.reserveCapacity(count * channelCount)
        for (input, output) in zip(inputs, outputs) {
            mdct.append(contentsOf: try floats(at: input, count: count))
            work.append(contentsOf: try int32s(at: output, count: count))
        }
        try config.quantize(mdct, to: &work, active: &active, codedFrames: codedFrames)
        for (channel, address) in outputs.enumerated() {
            let start = channel * count
            try writeInt32s(work[start..<start + count], at: address)
        }
        try writeInt32s(active[...], at: nonzero)
    }

    func codedStereoFrames(_ mapping: Int64, setup: Int64, count: Int) throws -> Int {
        guard try load(mapping, Int32.self) == 1,
              try load(displaced(mapping, 4), Int64.self) == 0 else { return count }
        let residue = Int64(try load(displaced(mapping, 1092), Int32.self))
        let residueCount = Int64(try load(displaced(setup, 28), Int32.self))
        guard (0..<64).contains(residue), residue < residueCount,
              try load(displaced(setup, 2088 + residue * 4), Int32.self) == 2 else { return count }
        let parameters = try load(displaced(setup, 2344 + residue * 8), Int64.self)
        let end = try load(displaced(parameters, 8), Int64.self)
        guard end > 0, end < Int64(count) * 2 else { return count }
        return Int((end + 1) / 2)
    }
}
