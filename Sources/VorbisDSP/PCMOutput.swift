// Adapted from Xiph.Org libvorbis 1.3.7 lib/mapping0.c and lib/vorbisfile.c. See LICENSE.

extension Kernel {
    func undoCoupling(_ block: Int64, _ mapping: Int64, _ blockSize: Int64, _ info: Int64) throws {
        let channels = Int(try load(info + 4, Int32.self))
        let count = Int(try load(mapping + 1156, Int32.self))
        guard (1...255).contains(channels), (0...256).contains(count), (64...8192).contains(blockSize) else {
            throw KernelFault.invalidReferenceState
        }
        if count == 0 { return }

        let planes = try int64s(at: load(block, Int64.self), count: channels)
        let frames = Int(blockSize) / 2
        for step in (0..<count).reversed() {
            let offset = Int64(step) * 4
            let mag = Int(try load(mapping + 1160 + offset, Int32.self))
            let ang = Int(try load(mapping + 2184 + offset, Int32.self))
            guard planes.indices.contains(mag), planes.indices.contains(ang), mag != ang else {
                throw KernelFault.invalidReferenceState
            }

            var magnitude = try floats(at: planes[mag], count: frames)
            var angle = try floats(at: planes[ang], count: frames)
            for bin in magnitude.indices {
                let m = magnitude[bin]
                let a = angle[bin]
                if a > 0 {
                    angle[bin] = m > 0 ? m - a : m + a
                } else {
                    magnitude[bin] = m > 0 ? m + a : m - a
                    angle[bin] = m
                }
            }
            try writeFloats(magnitude, at: planes[mag])
            try writeFloats(angle, at: planes[ang])
        }
    }

    func readDirectPCM16(_ file: Int64, output: Int64, byteLimit: Int32,
                         signed: Bool, bitstream: Int64) throws -> Int64? {
        guard try load(file + 128, Int32.self) >= 2 else { return nil }
        let state = try displaced(file, 576)
        let available: Int32
        while true {
            if try load(file + 128, Int32.self) == 4 {
                let pending = try port_vorbis_synthesis_pcmout(state, 0)
                if pending != 0 {
                    available = pending
                    break
                }
            }
            let result = try port__fetch_and_process_packet(file, 0, 1, 1)
            if result == -2 { return 0 }
            if result <= 0 { return Int64(result) }
        }

        guard available > 0 else { return Int64(available) }
        let info = try load(state + 8, Int64.self)
        let channels = try load(info + 4, Int32.self)
        guard channels == 1 || channels == 2 || channels == 6 else { return nil }
        let frameBytes = channels * 2
        let frames = min(available, byteLimit / frameBytes)
        guard frames > 0 else { return -131 }
        let planes = try load(state + 16, Int64.self)
        let offset = Int64(try load(state + 40, Int32.self)) * 4
        switch channels {
        case 1:
            let first = try displaced(load(planes, Int64.self), offset)
            guard try packMonoPCM16(source: first, frames: Int(frames), output: output,
                                    signed: signed) else { return nil }
        case 2:
            let first = try displaced(load(planes, Int64.self), offset)
            let second = try displaced(load(planes + 8, Int64.self), offset)
            guard try packStereoPCM16(left: first, right: second, frames: Int(frames), output: output,
                                      signed: signed) else { return nil }
        case 6:
            let addresses = try int64s(at: planes, count: 6).map { try displaced($0, offset) }
            guard try packSixChannelPCM16(planes: addresses, frames: Int(frames), output: output,
                                          signed: signed) else { return nil }
        default:
            return nil
        }

        _ = try port_vorbis_synthesis_read(state, frames)
        let halfRate = try port_vorbis_synthesis_halfrate_p(load(file + 104, Int64.self))
        let previousOffset = try load(file + 120, Int64.self)
        try store(file + 120, previousOffset &+ (Int64(frames) << halfRate))
        if bitstream != 0 { try store(bitstream, load(file + 144, Int32.self)) }
        return Int64(frames) * Int64(frameBytes)
    }

    func packIntegerPCM(_ pcmPointer: Int64, _ output: Int64, _ sampleCount: Int64,
                        _ channelCount: Int64, _ word: Int32, _ signed: Int32, _ bigEndian: Int32) throws {
        guard (1...8192).contains(sampleCount), (1...255).contains(channelCount),
              word == 1 || word == 2 else { throw KernelFault.invalidReferenceState }
        let frames = Int(sampleCount)
        let channels = Int(channelCount)
        let width = Int(word)
        let byteCount = frames * channels * width
        guard byteCount <= (try bufferSize(output)) else { throw KernelFault.invalidAddress }
        let planes = try int64s(at: load(pcmPointer, Int64.self), count: channels)

        if channels == 2, word == 2, bigEndian == 0,
           try packStereoPCM16(left: planes[0], right: planes[1], frames: frames, output: output,
                               signed: signed != 0) {
            return
        }

        if channels == 6, word == 2, bigEndian == 0,
           try packSixChannelPCM16(planes: planes, frames: frames, output: output, signed: signed != 0) {
            return
        }

        var bytes = [UInt8](repeating: 0, count: byteCount)
        if word == 1 {
            let bias: Int32 = signed == 0 ? 128 : 0
            for (channel, address) in planes.enumerated() {
                let samples = try floats(at: address, count: frames)
                for frame in samples.indices {
                    let value = referenceRound(Double(samples[frame] * 128))
                    let clipped = min(127, max(-128, value))
                    bytes[frame * channels + channel] = UInt8(truncatingIfNeeded: clipped + bias)
                }
            }
        } else {
            let bias: Int32 = signed == 0 ? 32768 : 0
            let highByte = bigEndian == 0 ? 1 : 0
            let lowByte = 1 - highByte
            for (channel, address) in planes.enumerated() {
                let samples = try floats(at: address, count: frames)
                for frame in samples.indices {
                    let value = referenceRound(Double(samples[frame] * 32768))
                    let clipped = min(32767, max(-32768, value)) + bias
                    let offset = (frame * channels + channel) * 2
                    bytes[offset + lowByte] = UInt8(truncatingIfNeeded: clipped)
                    bytes[offset + highByte] = UInt8(truncatingIfNeeded: clipped >> 8)
                }
            }
        }
        try write(bytes, at: output)
    }
}
