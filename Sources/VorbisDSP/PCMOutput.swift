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
