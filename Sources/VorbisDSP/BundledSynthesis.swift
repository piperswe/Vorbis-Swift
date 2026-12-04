// Adapted from Xiph.Org libvorbis 1.3.7 lib/mapping0.c. See LICENSE.

struct BundledSynthesisPlan {
    struct Key: Equatable {
        let mapping: Int64
        let setup: Int64
        let backend: Int64
        let blockSize: Int64
        let channels: Int
    }

    struct Group {
        let channels: [Int]
        let channelMask: UInt8
        let usesPrefixPlanes: Bool
        let residue: ResidueDecodingPlan
        let interleaved: Bool
    }

    let key: Key
    let mdct: MDCTPlan
    let floors: [FloorDecodingPlan]
    let groups: [Group]
    let coupling: [(magnitude: Int, angle: Int)]
    let codedEnd: Int
}

extension Kernel {
    func synthesizeBundledSubmaps(_ block: Int64, _ mapping: Int64, _ blockSize: Int64,
                                  _ setup: Int64, _ backend: Int64, channels: Int,
                                  submaps: Int) throws -> Bool {
        let mode = try load(block + 56, Int64.self)
        let readerAddress = block + 8
        guard (0...1).contains(mode), var reader = bitReaders[readerAddress]?.reader else { return false }
        let key = BundledSynthesisPlan.Key(mapping: mapping, setup: setup, backend: backend,
                                            blockSize: blockSize, channels: channels)
        let modeIndex = Int(mode)
        let plan: BundledSynthesisPlan
        if let cached = bundledSynthesisPlans[modeIndex], cached.key == key {
            plan = cached
        } else {
            guard let configured = try makeBundledSynthesisPlan(key, mode: mode, submaps: submaps) else {
                return false
            }
            bundledSynthesisPlans[modeIndex] = configured
            plan = configured
        }

        let outputs = try int64s(at: load(block, Int64.self), count: channels)
        let frames = plan.mdct.size / 2
        defer { bitReaders[readerAddress]?.reader = reader }
        var floorPosts: [[Int32]?] = []
        floorPosts.reserveCapacity(channels)
        var active: UInt8 = 0
        for (channel, floor) in plan.floors.enumerated() {
            let posts = try floor.read(&reader)
            floorPosts.append(posts)
            if posts != nil { active |= 1 << channel }
        }
        for (magnitude, angle) in plan.coupling {
            let pair = (UInt8(1) << magnitude) | (UInt8(1) << angle)
            if active & pair != 0 { active |= pair }
        }

        var samples = [Float](repeating: 0, count: frames * channels)
        for group in plan.groups where group.channelMask & active != 0 {
            if group.usesPrefixPlanes {
                if group.interleaved {
                    try group.residue.decodeInterleaved(samples: &samples, frames: frames,
                                                         channels: group.channels.count, reader: &reader)
                    continue
                }
                if active & group.channelMask == group.channelMask {
                    try group.residue.decodePlanar(samples: &samples, frames: frames,
                                                   channels: group.channels.count, reader: &reader)
                    continue
                }
            }
            let bundle = group.interleaved ? group.channels : group.channels.filter {
                active & (UInt8(1) << $0) != 0
            }
            var submapSamples = [Float](repeating: 0, count: frames * bundle.count)
            if group.interleaved {
                try group.residue.decodeInterleaved(samples: &submapSamples, frames: frames,
                                                     channels: bundle.count, reader: &reader)
            } else {
                try group.residue.decodePlanar(samples: &submapSamples, frames: frames,
                                               channels: bundle.count, reader: &reader)
            }
            for (index, channel) in bundle.enumerated() {
                let source = index * frames
                let destination = channel * frames
                samples.replaceSubrange(destination..<destination + frames,
                                        with: submapSamples[source..<source + frames])
            }
        }

        for (magnitude, angle) in plan.coupling.reversed() {
            let first = magnitude * frames
            let second = angle * frames
            for bin in 0..<plan.codedEnd {
                let m = samples[first + bin]
                let a = samples[second + bin]
                if a > 0 {
                    samples[second + bin] = m > 0 ? m - a : m + a
                } else {
                    samples[first + bin] = m > 0 ? m + a : m - a
                    samples[second + bin] = m
                }
            }
        }

        let gains: [Float]
        if let cached = floorGains {
            gains = cached
        } else {
            gains = try floats(at: tableBase, count: 256)
            floorGains = gains
        }
        var deferred: DeferredFileSynthesis?
        if let context = fileSynthesisContext, context.block == block, context.previousMode == mode {
            deferred = DeferredFileSynthesis(plan: plan.mdct, destinations: outputs)
            deferred?.work.reserveCapacity(channels)
        }
        for (channel, posts) in floorPosts.enumerated() {
            let first = channel * frames
            var spectrum: [Float]
            if let posts {
                spectrum = Array(samples[first..<first + frames])
                plan.floors[channel].layout.applyGains(posts, gains: gains, count: plan.codedEnd, to: &spectrum)
            } else {
                spectrum = [Float](repeating: 0, count: frames)
            }
            if deferred != nil {
                deferred?.work.append(plan.mdct.inverseWork(spectrum))
            } else {
                try writeInverseMDCT(spectrum, plan: plan.mdct, at: outputs[channel])
            }
        }
        if let deferred { deferredFileSynthesis = deferred }
        return true
    }

    private func makeBundledSynthesisPlan(_ key: BundledSynthesisPlan.Key, mode: Int64,
                                           submaps: Int) throws -> BundledSynthesisPlan? {
        guard (1...16).contains(submaps) else { return nil }
        let mux = try int32s(at: key.mapping + 4, count: key.channels).map(Int.init)
        let floorIDs = try int32s(at: key.mapping + 1028, count: submaps).map(Int64.init)
        let residueIDs = try int32s(at: key.mapping + 1092, count: submaps).map(Int64.init)
        let floors = try load(key.setup + 24, Int32.self)
        let residues = try load(key.setup + 28, Int32.self)
        guard mux.allSatisfy({ (0..<submaps).contains($0) }),
              (1...64).contains(floors), (1...64).contains(residues),
              floorIDs.allSatisfy({ (0..<Int64(floors)).contains($0) }),
              residueIDs.allSatisfy({ (0..<Int64(residues)).contains($0) }) else { return nil }
        let transforms = try load(key.backend + 16 + mode * 8, Int64.self)
        let mdct = try mdctPlan(load(transforms, Int64.self))
        // Half-rate decoding uses different transform and spectral sizes.
        guard mdct.size == key.blockSize else { return nil }
        let frames = mdct.size / 2

        let floorLookups = try load(key.backend + 88, Int64.self)
        let residueLookups = try load(key.backend + 96, Int64.self)
        var floorPlans: [FloorDecodingPlan] = []
        for submap in mux {
            let id = floorIDs[submap]
            guard try load(key.setup + 1320 + id * 4, Int32.self) == 1 else { return nil }
            let address = try load(displaced(floorLookups, id * 8), Int64.self)
            guard let floor = planDecodedFloor(address, setup: key.setup) else { return nil }
            floorPlans.append(floor)
        }
        var groups: [BundledSynthesisPlan.Group] = []
        var codedEnd = 0
        for (submap, id) in residueIDs.enumerated() {
            let channels = mux.indices.filter { mux[$0] == submap }
            guard !channels.isEmpty else { continue }
            let type = try load(key.setup + 2088 + id * 4, Int32.self)
            guard type == 1 || type == 2 else { return nil }
            let address = try load(displaced(residueLookups, id * 8), Int64.self)
            guard let residue = planResidueDecoding(address) else { return nil }
            let mask = channels.reduce(UInt8(0)) { $0 | (UInt8(1) << $1) }
            let interleaved = type == 2
            // Mux indices are ordered. A prefix can decode into the shared planes.
            let usesPrefixPlanes = channels.last == channels.count - 1
            groups.append(.init(channels: channels, channelMask: mask, usesPrefixPlanes: usesPrefixPlanes,
                                residue: residue, interleaved: interleaved))
            let length = residue.codedFrames(frames: frames, channels: interleaved ? channels.count : 1)
            codedEnd = max(codedEnd, length.upperBound)
        }

        let steps = Int(try load(key.mapping + 1156, Int32.self))
        guard (0...256).contains(steps) else { return nil }
        let magnitudes = try int32s(at: key.mapping + 1160, count: steps).map(Int.init)
        let angles = try int32s(at: key.mapping + 2184, count: steps).map(Int.init)
        let coupling = Array(zip(magnitudes, angles)).map { (magnitude: $0.0, angle: $0.1) }
        guard coupling.allSatisfy({ mux.indices.contains($0.magnitude) && mux.indices.contains($0.angle)
            && $0.magnitude != $0.angle }) else { return nil }
        return BundledSynthesisPlan(key: key, mdct: mdct, floors: floorPlans, groups: groups,
                                     coupling: coupling, codedEnd: codedEnd)
    }
}
