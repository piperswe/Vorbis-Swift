import VorbisC
@_spi(Port) import VorbisNativeDSP

extension NativeBridge {
    func initInfo(_ host: Int) throws {
        try mutate(host, as: .info, create: true) { try kernel.port_vorbis_info_init($0) }
    }

    func initComments(_ host: Int) throws {
        try mutate(host, as: .comment, create: true) { try kernel.port_vorbis_comment_init($0) }
    }

    func clearRecord(_ host: Int, kind: NativeRecordKind, _ clear: (Int64) throws -> Void) throws {
        guard let entry = try? record(host, as: kind) else { return }
        defer { remove(entry) }
        try clear(entry.address)
        try project(entry)
    }

    func initDSP(_ host: Int, info: Int, encoding: Bool) throws -> Int32 {
        guard let output = nativePointer(host, vorbis_dsp_state.self) else { return -131 }
        output.pointee = vorbis_dsp_state()
        let info = try lookup(info, as: .info)
        return try mutate(host, as: .dsp, create: true) { address in
            if encoding { return try kernel.port_vorbis_analysis_init(address, info) }
            return try kernel.port_vorbis_synthesis_init(address, info)
        }
    }

    func initBlock(_ host: Int, dsp: Int) throws -> Int32 {
        guard let output = nativePointer(host, vorbis_block.self) else { return -131 }
        output.pointee = vorbis_block()
        let dsp = try lookup(dsp, as: .dsp)
        return try mutate(host, as: .block, create: true) { try kernel.port_vorbis_block_init(dsp, $0) }
    }

    func synthesisHeader(_ info: Int, comments: Int, packet: Int) throws -> Int32 {
        let vi = try record(info, as: .info)
        let vc = try record(comments, as: .comment)
        let result = try withPacket(packet) { try kernel.port_vorbis_synthesis_headerin(vi.address, vc.address, $0) }
        try project(vi)
        try project(vc)
        return result
    }

    func analysisBuffer(_ host: Int, count: Int32) throws -> Int {
        guard count >= 0 else { return 0 }
        let entry = try record(host, as: .dsp)
        let planes = try kernel.port_vorbis_analysis_buffer(entry.address, count)
        guard planes != 0 else { return 0 }
        let info = try kernel.load(entry.address + 8, Int64.self)
        let channels = try Int(kernel.load(info + 4, Int32.self))
        let samples = try floatPlanes(planes, channels: channels, count: Int(count))
        let native = entry.storage("analysis").planes(samples)
        entry.analysis = (native, planes, channels, Int(count))
        nativePointer(host, vorbis_dsp_state.self)?.pointee.pcm = native
        try project(entry)
        return Int(bitPattern: native)
    }

    func analysisWrote(_ host: Int, count: Int32) throws -> Int32 {
        let entry = try record(host, as: .dsp)
        if count > 0, let (native, planes, channels, limit) = entry.analysis {
            guard count <= limit else { return -131 }
            for channel in 0..<channels {
                let samples = Array(UnsafeBufferPointer(start: native[channel], count: Int(count)))
                try kernel.writeFloats(samples, at: kernel.load(planes + Int64(channel) * 8, Int64.self))
            }
        }
        let result = try kernel.port_vorbis_analysis_wrote(entry.address, count)
        try project(entry)
        return result
    }

    func analysisHeaders(_ host: Int, comments: Int, packets: [Int]) throws -> Int32 {
        let entry = try record(host, as: .dsp)
        let comments = try lookup(comments, as: .comment)
        var records: [Int64] = []
        defer { for record in records { kernel.release(record) } }
        for _ in packets { try records.append(kernel.allocate(48)) }
        let result = try kernel.port_vorbis_analysis_headerout(entry.address, comments, records[0], records[1], records[2])
        if result == 0 {
            let storage = entry.storage("headers")
            for (record, packet) in zip(records, packets) { try outputPacket(record, to: packet, storage: storage) }
        }
        return result
    }

    func synthesisPCM(_ host: Int, output: Int, lap: Bool) throws -> Int32 {
        let entry = try record(host, as: .dsp)
        let planes = try kernel.allocate(8)
        defer { kernel.release(planes) }
        let count = try lap ? kernel.port_vorbis_synthesis_lapout(entry.address, output == 0 ? 0 : planes)
                            : kernel.port_vorbis_synthesis_pcmout(entry.address, output == 0 ? 0 : planes)
        if count > 0, let result = nativePointer(output, UnsafeMutablePointer<UnsafeMutablePointer<Float>?>?.self) {
            let info = try kernel.load(entry.address + 8, Int64.self)
            let channels = try Int(kernel.load(info + 4, Int32.self))
            let samples = try floatPlanes(kernel.load(planes, Int64.self), channels: channels, count: Int(count))
            result.pointee = entry.storage("synthesis").planes(samples)
            nativePointer(host, vorbis_dsp_state.self)?.pointee.pcmret = result.pointee
        }
        // PCM inspection only fills the plane list. The mutating DSP calls
        // project its state, and lapout may update it as well.
        if lap { try project(entry) }
        return count
    }

    func commentQuery(_ host: Int, tag: Int, index: Int32) throws -> Int {
        let entry = try record(host, as: .comment)
        let text = try withString(tag) { try kernel.port_vorbis_comment_query(entry.address, $0, index) }
        for (base, size, pointer) in entry.commentRanges where text >= base && text <= base + Int64(size) {
            return Int(bitPattern: pointer.advanced(by: Int(text - base)))
        }
        return 0
    }

    func encodeControl(_ host: Int, command: Int32, argument: Int) throws -> Int32 {
        let entry = try record(host, as: .info)
        guard argument != 0 else { return try kernel.port_vorbis_encode_ctl(entry.address, command, 0) }
        let address = try kernel.allocate(64)
        defer { kernel.release(address) }
        let read = command & 0xf == 0
        switch command {
        case 0x10...0x13:
            guard let value = nativePointer(argument, ovectl_ratemanage_arg.self) else { return -131 }
            if !read {
                try kernel.store(address, value.pointee.management_active)
                try kernel.store(address + 8, Int64(value.pointee.bitrate_hard_min))
                try kernel.store(address + 16, Int64(value.pointee.bitrate_hard_max))
                try kernel.store(address + 24, value.pointee.bitrate_hard_window)
                try kernel.store(address + 32, Int64(value.pointee.bitrate_av_lo))
                try kernel.store(address + 40, Int64(value.pointee.bitrate_av_hi))
                try kernel.store(address + 48, value.pointee.bitrate_av_window)
                try kernel.store(address + 56, value.pointee.bitrate_av_window_center)
            }
            let status = try kernel.port_vorbis_encode_ctl(entry.address, command, address)
            if status == 0 && read {
                value.pointee.management_active = try kernel.load(address, Int32.self)
                value.pointee.bitrate_hard_min = try long(address + 8)
                value.pointee.bitrate_hard_max = try long(address + 16)
                value.pointee.bitrate_hard_window = try kernel.load(address + 24, Double.self)
                value.pointee.bitrate_av_lo = try long(address + 32)
                value.pointee.bitrate_av_hi = try long(address + 40)
                value.pointee.bitrate_av_window = try kernel.load(address + 48, Double.self)
                value.pointee.bitrate_av_window_center = try kernel.load(address + 56, Double.self)
            }
            return status
        case 0x14, 0x15:
            guard let value = nativePointer(argument, ovectl_ratemanage2_arg.self) else { return -131 }
            if command == 0x15 {
                try kernel.store(address, value.pointee.management_active)
                try kernel.store(address + 8, Int64(value.pointee.bitrate_limit_min_kbps))
                try kernel.store(address + 16, Int64(value.pointee.bitrate_limit_max_kbps))
                try kernel.store(address + 24, Int64(value.pointee.bitrate_limit_reservoir_bits))
                try kernel.store(address + 32, value.pointee.bitrate_limit_reservoir_bias)
                try kernel.store(address + 40, Int64(value.pointee.bitrate_average_kbps))
                try kernel.store(address + 48, value.pointee.bitrate_average_damping)
            }
            let status = try kernel.port_vorbis_encode_ctl(entry.address, command, address)
            if status == 0 && command == 0x14 {
                value.pointee.management_active = try kernel.load(address, Int32.self)
                value.pointee.bitrate_limit_min_kbps = try long(address + 8)
                value.pointee.bitrate_limit_max_kbps = try long(address + 16)
                value.pointee.bitrate_limit_reservoir_bits = try long(address + 24)
                value.pointee.bitrate_limit_reservoir_bias = try kernel.load(address + 32, Double.self)
                value.pointee.bitrate_average_kbps = try long(address + 40)
                value.pointee.bitrate_average_damping = try kernel.load(address + 48, Double.self)
            }
            return status
        case 0x20, 0x21, 0x30, 0x31:
            guard let value = nativePointer(argument, Double.self) else { return -131 }
            if !read { try kernel.store(address, value.pointee) }
            let status = try kernel.port_vorbis_encode_ctl(entry.address, command, address)
            if status == 0 && read { value.pointee = try kernel.load(address, Double.self) }
            return status
        case 0x40, 0x41:
            guard let value = nativePointer(argument, Int32.self) else { return -131 }
            if !read { try kernel.store(address, value.pointee) }
            let status = try kernel.port_vorbis_encode_ctl(entry.address, command, address)
            if status == 0 && read { value.pointee = try kernel.load(address, Int32.self) }
            return status
        default: return try kernel.port_vorbis_encode_ctl(entry.address, command, 0)
        }
    }
}
