// Adapted from Xiph.Org libvorbis 1.3.7 lib/mapping0.c. See LICENSE.

struct DeferredFileSynthesis {
    let plan: MDCTPlan
    let destinations: [Int64]
    var work: [[SIMD4<Float>]] = []
    var stereoWork: [SIMD2<Float>]?
    var stereoWorkIsRotated = false
    var surroundWork: [SIMD8<Float>]?
    var silentPCM: SilentInversePCM?

    var hasAlignedStereo: Bool {
        destinations.count == 2 && (destinations[0] | destinations[1]).isMultiple(of: 8)
    }
}

extension Kernel {
    private func withDeferredSynthesis<Result>(_ state: Int64, block: Int64,
                                               _ action: () throws -> Result) throws -> Result {
        fileSynthesisContext = (block, try load(state + 64, Int64.self))
        defer {
            fileSynthesisContext = nil
            deferredFileSynthesis = nil
        }
        return try action()
    }

    func synthesizeFilePacket(state: Int64, block: Int64, packet: Int64, preparedReader: PacketBitReader?) throws
        -> (status: Int32, pcmPending: Bool) {
        // File decoding consumes the transform before returning or invoking a callback.
        try withDeferredSynthesis(state, block: block) {
            let status = try synthesizePacketWithReader(block, packet, preparedReader)
            guard status == 0 else { return (status, false) }
            guard try port_vorbis_synthesis_pcmout(state, 0) == 0 else {
                if let deferred = deferredFileSynthesis { try materializeFileSynthesis(deferred) }
                return (0, true)
            }
            _ = try port_vorbis_synthesis_blockin(state, block)
            return (0, false)
        }
    }

    @_spi(Port) public func decodeSwiftPacket(state: Int64, block: Int64, packet: Int64) throws -> Int32 {
        // The Swift packet API advances the DSP before returning samples.
        try withDeferredSynthesis(state, block: block) {
            let status = try port_vorbis_synthesis(block, packet)
            guard status == 0 else { return status }
            return try port_vorbis_synthesis_blockin(state, block)
        }
    }

    @_spi(Port) public func copySwiftPCM(state: Int64, channels: Int, frames: Int) throws -> [[Float]] {
        guard (0...255).contains(channels), frames >= 0 else { throw KernelFault.invalidSize }
        if frames == 0 { return [[Float]](repeating: [], count: channels) }
        let planes = try load(state + 16, Int64.self)
        let offset = Int64(try load(state + 40, Int32.self)) * 4
        return try (0..<channels).map { channel in
            let source = try load(planes + Int64(channel) * 8, Int64.self)
            return try floats(at: displaced(source, offset), count: frames)
        }
    }

    func materializeFileSynthesis(_ deferred: DeferredFileSynthesis) throws {
        if let surround = deferred.surroundWork {
            try writeSurroundInverseWork(surround, plan: deferred.plan, destinations: deferred.destinations)
            return
        }
        if let stereo = deferred.stereoWork {
            try writeStereoInverseWork(stereo, plan: deferred.plan, leftAt: deferred.destinations[0],
                                       rightAt: deferred.destinations[1], rotated: deferred.stereoWorkIsRotated)
            return
        }
        if let silence = deferred.silentPCM {
            try writeSilentPCM(silence, to: deferred.destinations)
            return
        }
        for (channel, work) in deferred.work.enumerated() {
            try writeInverseWork(work, plan: deferred.plan, at: deferred.destinations[channel])
        }
    }

    private func boundedStereoRotations(_ left: [Float], _ right: [Float], size: Int) -> [SIMD2<Float>]? {
        guard size == 256 || size == 2048 else { return nil }
        let plan: PackedStereoInverse
        if let cached = packedStereoInversePlans[size] {
            plan = cached
        } else {
            plan = PackedStereoInverse(size: size)
            packedStereoInversePlans[size] = plan
        }
        return plan.inverseRotations(left, right)
    }

    private func writeSilentPCM(_ silence: SilentInversePCM, to outputs: [Int64]) throws {
        if outputs.count == 2, (outputs[0] | outputs[1]).isMultiple(of: 8) {
            try writeSilentStereoPCM(silence, leftAt: outputs[0], rightAt: outputs[1])
        } else {
            for output in outputs { try writeSilentInversePCM(silence, at: output) }
        }
    }

    func synthesizeCheckedMapping(_ block: Int64, _ mapping: Int64, _ blockSize: Int64, _ info: Int64,
                                _ setup: Int64, _ backend: Int64) throws -> Bool {
        let channelCount = Int(try load(info + 4, Int32.self))
        guard (1...8).contains(channelCount), (64...8192).contains(blockSize) else { return false }
        let submaps = Int(try load(mapping, Int32.self))
        if submaps != 1 {
            return try synthesizeBundledSubmaps(block, mapping, blockSize, setup, backend,
                                                channels: channelCount, submaps: submaps)
        }
        guard try int32s(at: mapping + 4, count: channelCount).allSatisfy({ $0 == 0 }) else { return false }
        let floor = Int64(try load(mapping + 1028, Int32.self))
        let residue = Int64(try load(mapping + 1092, Int32.self))
        let floors = Int64(try load(setup + 24, Int32.self))
        let residues = Int64(try load(setup + 28, Int32.self))
        guard (1...64).contains(floors), (1...64).contains(residues),
              (0..<floors).contains(floor), (0..<residues).contains(residue),
              try load(setup + 1320 + floor * 4, Int32.self) == 1 else { return false }
        let residueType = try load(setup + 2088 + residue * 4, Int32.self)
        if residueType == 1 {
            return try synthesizeBundledSubmaps(block, mapping, blockSize, setup, backend,
                                                channels: channelCount, submaps: submaps)
        }
        guard residueType == 2 else { return false }

        let floorLookups = try load(backend + 88, Int64.self)
        let floorLookup = try load(displaced(floorLookups, floor * 8), Int64.self)
        let residueLookups = try load(backend + 96, Int64.self)
        let residueLookup = try load(displaced(residueLookups, residue * 8), Int64.self)
        let readerAddress = block + 8
        guard let floorPlan = planDecodedFloor(floorLookup, setup: setup),
              let residuePlan = planResidueDecoding(residueLookup),
              var reader = bitReaders[readerAddress]?.reader else { return false }

        let mode = try load(block + 56, Int64.self)
        guard (0...1).contains(mode) else { return false }
        let transforms = try load(backend + 16 + mode * 8, Int64.self)
        let mdct = try mdctPlan(load(transforms, Int64.self))
        // The legacy path also handles differing spectral and transform sizes
        // in half-rate decoding.
        guard mdct.size == blockSize else { return false }

        let steps = Int(try load(mapping + 1156, Int32.self))
        guard (0...256).contains(steps) else { return false }
        let magnitudes = try int32s(at: mapping + 1160, count: steps)
        let angles = try int32s(at: mapping + 2184, count: steps)
        guard zip(magnitudes, angles).allSatisfy({ (0..<channelCount).contains(Int($0)) &&
            (0..<channelCount).contains(Int($1)) && $0 != $1 }) else { return false }

        let outputs = try int64s(at: load(block, Int64.self), count: channelCount)
        let frames = mdct.size / 2
        defer { bitReaders[readerAddress]?.reader = reader }
        var floorPosts: [[Int32]?] = []
        floorPosts.reserveCapacity(channelCount)
        for _ in 0..<channelCount { floorPosts.append(try floorPlan.read(&reader)) }
        guard floorPosts.contains(where: { $0 != nil }) else {
            try finishFusedSynthesis(block, mode: mode, plan: mdct, outputs: outputs, samples: [],
                                     floorPosts: floorPosts, codedEnd: 0) { _ in floorPlan.layout }
            return true
        }
        var samples = [Float](repeating: 0, count: frames * channelCount)
        let coded = residuePlan.codedFrames(frames: frames, channels: channelCount)
        try residuePlan.decodeInterleaved(samples: &samples, frames: frames, channels: channelCount, reader: &reader)

        for step in magnitudes.indices.reversed() {
            let magnitude = Int(magnitudes[step]) * frames
            let angle = Int(angles[step]) * frames
            undoMappedCoupling(&samples, magnitude: magnitude, angle: angle, bins: coded)
        }

        try finishFusedSynthesis(block, mode: mode, plan: mdct, outputs: outputs, samples: samples,
                                 floorPosts: floorPosts, codedEnd: coded.upperBound) { _ in floorPlan.layout }
        return true
    }

    @inline(__always)
    func undoMappedCoupling(_ samples: inout [Float], magnitude: Int, angle: Int, bins: Range<Int>) {
        for bin in bins {
            let m = samples[magnitude + bin]
            let a = samples[angle + bin]
            if a > 0 {
                samples[angle + bin] = m > 0 ? m - a : m + a
            } else {
                samples[magnitude + bin] = m > 0 ? m + a : m - a
                samples[angle + bin] = m
            }
        }
    }

    @inline(__always)
    func finishFusedSynthesis(_ block: Int64, mode: Int64, plan: MDCTPlan, outputs: [Int64],
                              samples: consuming [Float], floorPosts: [[Int32]?], codedEnd: Int,
                              layout: (Int) -> FloorPacketLayout) throws {
        var deferred: DeferredFileSynthesis?
        if let context = fileSynthesisContext, context.block == block, context.previousMode == mode {
            deferred = DeferredFileSynthesis(plan: plan, destinations: outputs)
        }
        if samples.isEmpty {
            let silence = silentInversePCM(for: plan)
            if var pending = deferred {
                pending.silentPCM = silence
                deferredFileSynthesis = pending
            } else {
                try writeSilentPCM(silence, to: outputs)
            }
            return
        }
        let frames = plan.size / 2
        let gains: [Float]
        if let cached = floorGains {
            gains = cached
        } else {
            gains = try floats(at: tableBase, count: 256)
            floorGains = gains
        }
        var source = consume samples
        func spectrum(for channel: Int, posts: [Int32]?) -> [Float] {
            guard let posts else { return [Float](repeating: 0, count: frames) }
            let start = channel * frames
            var input = Array(source[start..<start + frames])
            // Uncoded positive zeros stay zero under the floor gains.
            layout(channel).applyGains(posts, gains: gains, count: codedEnd, to: &input)
            return input
        }

        if outputs.count == 2, (outputs[0] | outputs[1]).isMultiple(of: 8) {
            let left = spectrum(for: 0, posts: floorPosts[0])
            let right = spectrum(for: 1, posts: floorPosts[1])
            let packed = boundedStereoRotations(left, right, size: plan.size)
            let work = packed ?? plan.inverseStereoWork(left, right)
            if var stereo = deferred {
                stereo.stereoWork = work
                stereo.stereoWorkIsRotated = packed != nil
                deferredFileSynthesis = stereo
            } else {
                try writeStereoInverseWork(work, plan: plan, leftAt: outputs[0], rightAt: outputs[1], rotated: packed != nil)
            }
            return
        }
        if outputs.count == 6, plan.size != 4_096, outputs.allSatisfy({ $0.isMultiple(of: 8) }) {
            for (channel, posts) in floorPosts.enumerated() {
                let offset = channel * frames
                if let posts {
                    layout(channel).applyGains(posts, gains: gains, count: codedEnd, at: offset, to: &source)
                } else {
                    for index in offset..<offset + frames { source[index] = 0 }
                }
            }
            if let packed = plan.checkedSurroundWork(source) {
                if var pending = deferred {
                    pending.surroundWork = packed
                    deferredFileSynthesis = pending
                } else {
                    try writeSurroundInverseWork(packed, plan: plan, destinations: outputs)
                }
                return
            }
            // The spectra already carry floor gains when the packed transform declines them.
            for channel in outputs.indices {
                let offset = channel * frames
                let input = Array(source[offset..<offset + frames])
                if deferred != nil {
                    deferred?.work.append(plan.inverseWork(input))
                } else {
                    try writeInverseMDCT(input, plan: plan, at: outputs[channel])
                }
            }
            if let deferred { deferredFileSynthesis = deferred }
            return
        }
        deferred?.work.reserveCapacity(outputs.count)
        for (channel, posts) in floorPosts.enumerated() {
            if posts == nil {
                if deferred != nil {
                    let work: [SIMD4<Float>]
                    if let cached = silentInverseWork[plan.size] {
                        work = cached
                    } else {
                        work = plan.inverseWork([Float](repeating: 0, count: frames))
                        silentInverseWork[plan.size] = work
                    }
                    deferred?.work.append(work)
                } else {
                    try writeSilentInversePCM(silentInversePCM(for: plan), at: outputs[channel])
                }
            } else {
                let input = spectrum(for: channel, posts: posts)
                if deferred != nil {
                    deferred?.work.append(plan.inverseWork(input))
                } else {
                    try writeInverseMDCT(input, plan: plan, at: outputs[channel])
                }
            }
        }
        if let deferred { deferredFileSynthesis = deferred }
    }
}
