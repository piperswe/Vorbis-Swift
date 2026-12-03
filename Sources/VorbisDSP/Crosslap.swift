extension Kernel {
    /// Prime both readers before sampling their channel counts, since priming can change links.
    @_spi(Port) public func crosslap(_ source: Int64, to target: Kernel, file destination: Int64) throws -> Int32 {
        if self === target { return try port_ov_crosslap(source, destination) }
        guard try load(source + 128, Int32.self) >= 2,
              try target.load(destination + 128, Int32.self) >= 2 else { return -131 }
        let sourceStatus = try port__ov_initset(source)
        guard sourceStatus == 0 else { return sourceStatus }
        let targetStatus = try target.port__ov_initprime(destination)
        guard targetStatus == 0 else { return targetStatus }

        let sourceInfo = try port_ov_info(source, -1)
        let targetInfo = try target.port_ov_info(destination, -1)
        let sourceChannels = try load(sourceInfo + 4, Int32.self)
        let targetChannels = try target.load(targetInfo + 4, Int32.self)
        guard (1...255).contains(sourceChannels), (1...255).contains(targetChannels) else { return -131 }
        let sourceSize = try port_vorbis_info_blocksize(sourceInfo, 0) >> (1 + port_ov_halfrate_p(source))
        let targetSize = try target.port_vorbis_info_blocksize(targetInfo, 0) >> (1 + target.port_ov_halfrate_p(destination))
        guard let count = Int(exactly: min(sourceSize, targetSize)), count > 0,
              let sourceSize = Int32(exactly: sourceSize) else { return -131 }
        let sourceDSP = source + 576
        let targetDSP = destination + 576
        let window = sourceSize <= targetSize
            ? try floats(at: port_vorbis_window(sourceDSP, 0), count: count)
            : try target.floats(at: target.port_vorbis_window(targetDSP, 0), count: count)

        let lapping = try allocate(Int64(sourceChannels) * 8)
        var channels: [Int64] = []
        defer {
            for channel in channels { release(channel) }
            release(lapping)
        }
        for channel in 0..<sourceChannels {
            let plane = try allocate(Int64(sourceSize) * 4)
            channels.append(plane)
            try store(lapping + Int64(channel) * 8, plane)
        }
        try port__ov_getlap(source, sourceInfo, sourceDSP, lapping, sourceSize)

        let out = try target.allocate(8)
        defer { target.release(out) }
        _ = try target.port_vorbis_synthesis_lapout(targetDSP, out)
        let planes = try target.load(out, Int64.self)
        for channel in 0..<Int(targetChannels) {
            let plane = try target.load(planes + Int64(channel) * 8, Int64.self)
            let current = try target.floats(at: plane, count: count)
            let tail = channel < channels.count ? try floats(at: channels[channel], count: count) : []
            let spliced = (0..<count).map { index in
                let weight = window[index] * window[index]
                let sample = current[index] * weight
                return tail.isEmpty ? sample : sample + tail[index] * (1 - weight)
            }
            try target.writeFloats(spliced, at: plane)
        }
        return 0
    }
}
