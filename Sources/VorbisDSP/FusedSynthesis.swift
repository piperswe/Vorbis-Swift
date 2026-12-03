// Adapted from Xiph.Org libvorbis 1.3.7 lib/mapping0.c. See LICENSE.

extension Kernel {
    func synthesizeSingleSubmap(_ block: Int64, _ mapping: Int64, _ blockSize: Int64, _ info: Int64,
                                _ setup: Int64, _ backend: Int64) throws -> Bool {
        let channelCount = Int(try load(info + 4, Int32.self))
        guard (1...8).contains(channelCount), (64...8192).contains(blockSize),
              try load(mapping, Int32.self) == 1,
              try int32s(at: mapping + 4, count: channelCount).allSatisfy({ $0 == 0 }) else { return false }
        let floor = Int64(try load(mapping + 1028, Int32.self))
        let residue = Int64(try load(mapping + 1092, Int32.self))
        let floors = Int64(try load(setup + 24, Int32.self))
        let residues = Int64(try load(setup + 28, Int32.self))
        guard (1...64).contains(floors), (1...64).contains(residues),
              (0..<floors).contains(floor), (0..<residues).contains(residue),
              try load(setup + 1320 + floor * 4, Int32.self) == 1,
              try load(setup + 2088 + residue * 4, Int32.self) == 2 else { return false }

        let floorLookups = try load(backend + 88, Int64.self)
        let floorLookup = try load(displaced(floorLookups, floor * 8), Int64.self)
        let residueLookups = try load(backend + 96, Int64.self)
        let residueLookup = try load(displaced(residueLookups, residue * 8), Int64.self)
        let readerAddress = block + 8
        guard let floorPlan = planDecodedFloor(floorLookup, setup: setup),
              let residuePlan = planInterleavedResidue(residueLookup),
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
        var samples = [Float](repeating: 0, count: frames * channelCount)
        defer { bitReaders[readerAddress]?.reader = reader }
        var floorPosts: [[Int32]?] = []
        floorPosts.reserveCapacity(channelCount)
        for _ in 0..<channelCount { floorPosts.append(try floorPlan.read(&reader)) }
        let coded: Range<Int>
        if floorPosts.contains(where: { $0 != nil }) {
            coded = residuePlan.codedFrames(frames: frames, channels: channelCount)
            try residuePlan.decode(samples: &samples, frames: frames, channels: channelCount, reader: &reader)
        } else {
            coded = 0..<0
        }

        for step in magnitudes.indices.reversed() {
            let magnitude = Int(magnitudes[step]) * frames
            let angle = Int(angles[step]) * frames
            for bin in coded {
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

        let gains: [Float]
        if let cached = floorGains {
            gains = cached
        } else {
            gains = try floats(at: tableBase, count: 256)
            floorGains = gains
        }
        for (channel, posts) in floorPosts.enumerated() {
            let input: [Float]
            if let posts {
                let start = channel * frames
                var spectrum = Array(samples[start..<start + frames])
                // Uncoded bins hold positive zero, which stays zero under the floor gains.
                floorPlan.layout.render(posts, count: coded.upperBound, clamp: true) { spectrum[$0] *= gains[Int($1)] }
                input = spectrum
            } else {
                input = [Float](repeating: 0, count: frames)
            }
            try writeInverseMDCT(input, plan: mdct, at: outputs[channel])
        }
        return true
    }
}
