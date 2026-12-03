import VorbisC
@_spi(Port) import VorbisNativeDSP

@_cdecl("ov_bitrate")
public func export_ov_bitrate(_ v_vf: Int, _ v_i: Int32) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try Int(truncatingIfNeeded: b.kernel.port_ov_bitrate(b.lookup(v_vf, as: .file), v_i))
    }
}

@_cdecl("ov_bitrate_instant")
public func export_ov_bitrate_instant(_ v_vf: Int) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try Int(truncatingIfNeeded: b.mutate(v_vf, as: .file) { try b.kernel.port_ov_bitrate_instant($0) })
    }
}

@_cdecl("ov_clear")
public func export_ov_clear(_ v_vf: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.clearFile(v_vf)
    }
}

@_cdecl("ov_comment")
public func export_ov_comment(_ v_vf: Int, _ v_link: Int32) -> Int {
    NativeBridge.shared.run(0) { b in
        return try b.linkedRecord(v_vf, link: v_link, comments: true)
    }
}

@_cdecl("ov_crosslap")
public func export_ov_crosslap(_ v_vf1: Int, _ v_vf2: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf1, as: .file) { first in try b.mutate(v_vf2, as: .file) { try b.kernel.port_ov_crosslap(first, $0) } }
    }
}

@_cdecl("ov_fopen")
public func export_ov_fopen(_ v_path: Int, _ v_vf: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.openPath(v_path, file: v_vf)
    }
}

@_cdecl("ov_halfrate")
public func export_ov_halfrate(_ v_vf: Int, _ v_flag: Int32) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_halfrate($0, v_flag) }
    }
}

@_cdecl("ov_halfrate_p")
public func export_ov_halfrate_p(_ v_vf: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_ov_halfrate_p(b.lookup(v_vf, as: .file))
    }
}

@_cdecl("ov_info")
public func export_ov_info(_ v_vf: Int, _ v_link: Int32) -> Int {
    NativeBridge.shared.run(0) { b in
        return try b.linkedRecord(v_vf, link: v_link, comments: false)
    }
}

@_cdecl("ov_open")
public func export_ov_open(_ v_f: Int, _ v_vf: Int, _ v_initial: Int, _ v_ibytes: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.openStdio(v_f, file: v_vf, initial: v_initial, count: v_ibytes, testing: false)
    }
}

@_cdecl("vswift_open_callbacks")
public func export_ov_open_callbacks(_ v_f: Int, _ v_vf: Int, _ v_initial: Int, _ v_ibytes: Int, _ v_callbacks: Int) -> Int32 {
    guard let callbacks = nativePointer(v_callbacks, ov_callbacks.self) else { return -131 }
    return NativeBridge.shared.run(-129) { b in
        try b.open(v_f, file: v_vf, initial: v_initial, count: v_ibytes, callbacks: callbacks.pointee, testing: false)
    }
}

@_cdecl("ov_pcm_seek")
public func export_ov_pcm_seek(_ v_vf: Int, _ v_pos: Int64) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_pcm_seek($0, v_pos) }
    }
}

@_cdecl("ov_pcm_seek_lap")
public func export_ov_pcm_seek_lap(_ v_vf: Int, _ v_pos: Int64) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_pcm_seek_lap($0, v_pos) }
    }
}

@_cdecl("ov_pcm_seek_page")
public func export_ov_pcm_seek_page(_ v_vf: Int, _ v_pos: Int64) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_pcm_seek_page($0, v_pos) }
    }
}

@_cdecl("ov_pcm_seek_page_lap")
public func export_ov_pcm_seek_page_lap(_ v_vf: Int, _ v_pos: Int64) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_pcm_seek_page_lap($0, v_pos) }
    }
}

@_cdecl("ov_pcm_tell")
public func export_ov_pcm_tell(_ v_vf: Int) -> Int64 {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_ov_pcm_tell(b.lookup(v_vf, as: .file))
    }
}

@_cdecl("ov_pcm_total")
public func export_ov_pcm_total(_ v_vf: Int, _ v_i: Int32) -> Int64 {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_ov_pcm_total(b.lookup(v_vf, as: .file), v_i)
    }
}

@_cdecl("ov_raw_seek")
public func export_ov_raw_seek(_ v_vf: Int, _ v_pos: Int64) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_raw_seek($0, v_pos) }
    }
}

@_cdecl("ov_raw_seek_lap")
public func export_ov_raw_seek_lap(_ v_vf: Int, _ v_pos: Int64) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_raw_seek_lap($0, v_pos) }
    }
}

@_cdecl("ov_raw_tell")
public func export_ov_raw_tell(_ v_vf: Int) -> Int64 {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_ov_raw_tell(b.lookup(v_vf, as: .file))
    }
}

@_cdecl("ov_raw_total")
public func export_ov_raw_total(_ v_vf: Int, _ v_i: Int32) -> Int64 {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_ov_raw_total(b.lookup(v_vf, as: .file), v_i)
    }
}

@_cdecl("ov_read")
public func export_ov_read(_ v_vf: Int, _ v_buffer: Int, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try b.readInteger(v_vf, output: v_buffer, count: v_length, endian: v_bigendianp, word: v_word, signed: v_sgned, link: v_bitstream)
    }
}

@_cdecl("ov_read_filter")
public func export_ov_read_filter(_ v_vf: Int, _ v_buffer: Int, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int, _ v_filter: NativeFilter?, _ v_filter_param: Int) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try b.readInteger(v_vf, output: v_buffer, count: v_length, endian: v_bigendianp, word: v_word, signed: v_sgned, link: v_bitstream, filter: v_filter, parameter: v_filter_param)
    }
}

@_cdecl("ov_read_float")
public func export_ov_read_float(_ v_vf: Int, _ v_pcm_channels: Int, _ v_length: Int32, _ v_bitstream: Int) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try b.readFloat(v_vf, output: v_pcm_channels, count: v_length, link: v_bitstream)
    }
}

@_cdecl("ov_seekable")
public func export_ov_seekable(_ v_vf: Int) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try Int(truncatingIfNeeded: b.kernel.port_ov_seekable(b.lookup(v_vf, as: .file)))
    }
}

@_cdecl("ov_serialnumber")
public func export_ov_serialnumber(_ v_vf: Int, _ v_i: Int32) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try Int(truncatingIfNeeded: b.kernel.port_ov_serialnumber(b.lookup(v_vf, as: .file), v_i))
    }
}

@_cdecl("ov_streams")
public func export_ov_streams(_ v_vf: Int) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try Int(truncatingIfNeeded: b.kernel.port_ov_streams(b.lookup(v_vf, as: .file)))
    }
}

@_cdecl("ov_test")
public func export_ov_test(_ v_f: Int, _ v_vf: Int, _ v_initial: Int, _ v_ibytes: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.openStdio(v_f, file: v_vf, initial: v_initial, count: v_ibytes, testing: true)
    }
}

@_cdecl("vswift_test_callbacks")
public func export_ov_test_callbacks(_ v_f: Int, _ v_vf: Int, _ v_initial: Int, _ v_ibytes: Int, _ v_callbacks: Int) -> Int32 {
    guard let callbacks = nativePointer(v_callbacks, ov_callbacks.self) else { return -131 }
    return NativeBridge.shared.run(-129) { b in
        try b.open(v_f, file: v_vf, initial: v_initial, count: v_ibytes, callbacks: callbacks.pointee, testing: true)
    }
}

@_cdecl("ov_test_open")
public func export_ov_test_open(_ v_vf: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_test_open($0) }
    }
}

@_cdecl("ov_time_seek")
public func export_ov_time_seek(_ v_vf: Int, _ v_seconds: Double) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_time_seek($0, v_seconds) }
    }
}

@_cdecl("ov_time_seek_lap")
public func export_ov_time_seek_lap(_ v_vf: Int, _ v_pos: Double) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_time_seek_lap($0, v_pos) }
    }
}

@_cdecl("ov_time_seek_page")
public func export_ov_time_seek_page(_ v_vf: Int, _ v_seconds: Double) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_time_seek_page($0, v_seconds) }
    }
}

@_cdecl("ov_time_seek_page_lap")
public func export_ov_time_seek_page_lap(_ v_vf: Int, _ v_pos: Double) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vf, as: .file) { try b.kernel.port_ov_time_seek_page_lap($0, v_pos) }
    }
}

@_cdecl("ov_time_tell")
public func export_ov_time_tell(_ v_vf: Int) -> Double {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_ov_time_tell(b.lookup(v_vf, as: .file))
    }
}

@_cdecl("ov_time_total")
public func export_ov_time_total(_ v_vf: Int, _ v_i: Int32) -> Double {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_ov_time_total(b.lookup(v_vf, as: .file), v_i)
    }
}

@_cdecl("vorbis_analysis")
public func export_vorbis_analysis(_ v_vb: Int, _ v_op: Int) -> Int32 {
    return NativeBridge.shared.run(-129) { b in
        let owner = try b.record(v_vb, as: .block)
        return try b.withOutputPacket(v_op, owner: owner, category: "packet", success: 0, owned: false) {
            try b.kernel.port_vorbis_analysis(owner.address, $0)
        }
    }
}

@_cdecl("vorbis_analysis_blockout")
public func export_vorbis_analysis_blockout(_ v_v: Int, _ v_vb: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_v, as: .dsp) { dsp in try b.mutate(v_vb, as: .block) { try b.kernel.port_vorbis_analysis_blockout(dsp, $0) } }
    }
}

@_cdecl("vorbis_analysis_buffer")
public func export_vorbis_analysis_buffer(_ v_v: Int, _ v_vals: Int32) -> Int {
    NativeBridge.shared.run(0) { b in
        return try b.analysisBuffer(v_v, count: v_vals)
    }
}

@_cdecl("vorbis_analysis_headerout")
public func export_vorbis_analysis_headerout(_ v_v: Int, _ v_vc: Int, _ v_op: Int, _ v_op_comm: Int, _ v_op_code: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.analysisHeaders(v_v, comments: v_vc, packets: [v_op, v_op_comm, v_op_code])
    }
}

@_cdecl("vorbis_analysis_init")
public func export_vorbis_analysis_init(_ v_v: Int, _ v_vi: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.initDSP(v_v, info: v_vi, encoding: true)
    }
}

@_cdecl("vorbis_analysis_wrote")
public func export_vorbis_analysis_wrote(_ v_v: Int, _ v_vals: Int32) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.analysisWrote(v_v, count: v_vals)
    }
}

@_cdecl("vorbis_bitrate_addblock")
public func export_vorbis_bitrate_addblock(_ v_vb: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vb, as: .block) { try b.kernel.port_vorbis_bitrate_addblock($0) }
    }
}

@_cdecl("vorbis_bitrate_flushpacket")
public func export_vorbis_bitrate_flushpacket(_ v_vd: Int, _ v_op: Int) -> Int32 {
    return NativeBridge.shared.run(-129) { b in
        let owner = try b.record(v_vd, as: .dsp)
        return try b.withOutputPacket(v_op, owner: owner, category: "packet", success: 1, owned: false) {
            try b.kernel.port_vorbis_bitrate_flushpacket(owner.address, $0)
        }
    }
}

@_cdecl("vorbis_block_clear")
public func export_vorbis_block_clear(_ v_vb: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        try b.clearRecord(v_vb, kind: .block) { _ = try b.kernel.port_vorbis_block_clear($0) }; return 0
    }
}

@_cdecl("vorbis_block_init")
public func export_vorbis_block_init(_ v_v: Int, _ v_vb: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.initBlock(v_vb, dsp: v_v)
    }
}

@_cdecl("vorbis_comment_add")
public func export_vorbis_comment_add(_ v_vc: Int, _ v_comment: Int) -> Void {
    NativeBridge.shared.run(()) { b in
        return try b.withString(v_comment) { tag in try b.mutate(v_vc, as: .comment) { try b.kernel.port_vorbis_comment_add($0, tag) } }
    }
}

@_cdecl("vorbis_comment_add_tag")
public func export_vorbis_comment_add_tag(_ v_vc: Int, _ v_tag: Int, _ v_contents: Int) -> Void {
    NativeBridge.shared.run(()) { b in
        return try b.withString(v_tag) { tag in try b.withString(v_contents) { value in try b.mutate(v_vc, as: .comment) { try b.kernel.port_vorbis_comment_add_tag($0, tag, value) } } }
    }
}

@_cdecl("vorbis_comment_clear")
public func export_vorbis_comment_clear(_ v_vc: Int) -> Void {
    NativeBridge.shared.run(()) { b in
        return try b.clearRecord(v_vc, kind: .comment, b.kernel.port_vorbis_comment_clear)
    }
}

@_cdecl("vorbis_comment_init")
public func export_vorbis_comment_init(_ v_vc: Int) -> Void {
    NativeBridge.shared.run(()) { b in
        return try b.initComments(v_vc)
    }
}

@_cdecl("vorbis_comment_query")
public func export_vorbis_comment_query(_ v_vc: Int, _ v_tag: Int, _ v_count: Int32) -> Int {
    NativeBridge.shared.run(0) { b in
        return try b.commentQuery(v_vc, tag: v_tag, index: v_count)
    }
}

@_cdecl("vorbis_comment_query_count")
public func export_vorbis_comment_query_count(_ v_vc: Int, _ v_tag: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.withString(v_tag) { try b.kernel.port_vorbis_comment_query_count(b.lookup(v_vc, as: .comment), $0) }
    }
}

@_cdecl("vorbis_commentheader_out")
public func export_vorbis_commentheader_out(_ v_vc: Int, _ v_op: Int) -> Int32 {
    return NativeBridge.shared.run(-129) { b in
        let owner = try b.record(v_vc, as: .comment)
        return try b.withOutputPacket(v_op, owner: owner, category: "packet", success: 0, owned: true) {
            try b.kernel.port_vorbis_commentheader_out(owner.address, $0)
        }
    }
}

@_cdecl("vorbis_dsp_clear")
public func export_vorbis_dsp_clear(_ v_v: Int) -> Void {
    NativeBridge.shared.run(()) { b in
        return try b.clearRecord(v_v, kind: .dsp, b.kernel.port_vorbis_dsp_clear)
    }
}

@_cdecl("vorbis_encode_ctl")
public func export_vorbis_encode_ctl(_ v_vi: Int, _ v_number: Int32, _ v_arg: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.encodeControl(v_vi, command: v_number, argument: v_arg)
    }
}

@_cdecl("vorbis_encode_init")
public func export_vorbis_encode_init(_ v_vi: Int, _ v_channels: Int, _ v_rate: Int, _ v_max_bitrate: Int, _ v_nominal_bitrate: Int, _ v_min_bitrate: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vi, as: .info) { try b.kernel.port_vorbis_encode_init($0, Int64(v_channels), Int64(v_rate), Int64(v_max_bitrate), Int64(v_nominal_bitrate), Int64(v_min_bitrate)) }
    }
}

@_cdecl("vorbis_encode_init_vbr")
public func export_vorbis_encode_init_vbr(_ v_vi: Int, _ v_channels: Int, _ v_rate: Int, _ v_base_quality: Float) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vi, as: .info) { try b.kernel.port_vorbis_encode_init_vbr($0, Int64(v_channels), Int64(v_rate), v_base_quality) }
    }
}

@_cdecl("vorbis_encode_setup_init")
public func export_vorbis_encode_setup_init(_ v_vi: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vi, as: .info) { try b.kernel.port_vorbis_encode_setup_init($0) }
    }
}

@_cdecl("vorbis_encode_setup_managed")
public func export_vorbis_encode_setup_managed(_ v_vi: Int, _ v_channels: Int, _ v_rate: Int, _ v_max_bitrate: Int, _ v_nominal_bitrate: Int, _ v_min_bitrate: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vi, as: .info) { try b.kernel.port_vorbis_encode_setup_managed($0, Int64(v_channels), Int64(v_rate), Int64(v_max_bitrate), Int64(v_nominal_bitrate), Int64(v_min_bitrate)) }
    }
}

@_cdecl("vorbis_encode_setup_vbr")
public func export_vorbis_encode_setup_vbr(_ v_vi: Int, _ v_channels: Int, _ v_rate: Int, _ v_quality: Float) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vi, as: .info) { try b.kernel.port_vorbis_encode_setup_vbr($0, Int64(v_channels), Int64(v_rate), v_quality) }
    }
}

@_cdecl("vorbis_granule_time")
public func export_vorbis_granule_time(_ v_v: Int, _ v_granulepos: Int64) -> Double {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_vorbis_granule_time(b.lookup(v_v, as: .dsp), v_granulepos)
    }
}

@_cdecl("vorbis_info_blocksize")
public func export_vorbis_info_blocksize(_ v_vi: Int, _ v_zo: Int32) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_vorbis_info_blocksize(b.lookup(v_vi, as: .info), v_zo)
    }
}

@_cdecl("vorbis_info_clear")
public func export_vorbis_info_clear(_ v_vi: Int) -> Void {
    NativeBridge.shared.run(()) { b in
        return try b.clearRecord(v_vi, kind: .info, b.kernel.port_vorbis_info_clear)
    }
}

@_cdecl("vorbis_info_init")
public func export_vorbis_info_init(_ v_vi: Int) -> Void {
    NativeBridge.shared.run(()) { b in
        return try b.initInfo(v_vi)
    }
}

@_cdecl("vorbis_packet_blocksize")
public func export_vorbis_packet_blocksize(_ v_vi: Int, _ v_op: Int) -> Int {
    NativeBridge.shared.run(-129) { b in
        return try Int(b.withPacket(v_op) { try b.kernel.port_vorbis_packet_blocksize(b.lookup(v_vi, as: .info), $0) })
    }
}

@_cdecl("vorbis_synthesis")
public func export_vorbis_synthesis(_ v_vb: Int, _ v_op: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.withPacket(v_op) { packet in try b.mutate(v_vb, as: .block) { try b.kernel.port_vorbis_synthesis($0, packet) } }
    }
}

@_cdecl("vorbis_synthesis_blockin")
public func export_vorbis_synthesis_blockin(_ v_v: Int, _ v_vb: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_v, as: .dsp) { try b.kernel.port_vorbis_synthesis_blockin($0, b.lookup(v_vb, as: .block)) }
    }
}

@_cdecl("vorbis_synthesis_halfrate")
public func export_vorbis_synthesis_halfrate(_ v_vi: Int, _ v_flag: Int32) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_vi, as: .info) { try b.kernel.port_vorbis_synthesis_halfrate($0, v_flag) }
    }
}

@_cdecl("vorbis_synthesis_halfrate_p")
public func export_vorbis_synthesis_halfrate_p(_ v_vi: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.kernel.port_vorbis_synthesis_halfrate_p(b.lookup(v_vi, as: .info))
    }
}

@_cdecl("vorbis_synthesis_headerin")
public func export_vorbis_synthesis_headerin(_ v_vi: Int, _ v_vc: Int, _ v_op: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.synthesisHeader(v_vi, comments: v_vc, packet: v_op)
    }
}

@_cdecl("vorbis_synthesis_idheader")
public func export_vorbis_synthesis_idheader(_ v_op: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.withPacket(v_op) { try b.kernel.port_vorbis_synthesis_idheader($0) }
    }
}

@_cdecl("vorbis_synthesis_init")
public func export_vorbis_synthesis_init(_ v_v: Int, _ v_vi: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.initDSP(v_v, info: v_vi, encoding: false)
    }
}

@_cdecl("vorbis_synthesis_lapout")
public func export_vorbis_synthesis_lapout(_ v_v: Int, _ v_pcm: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.synthesisPCM(v_v, output: v_pcm, lap: true)
    }
}

@_cdecl("vorbis_synthesis_pcmout")
public func export_vorbis_synthesis_pcmout(_ v_v: Int, _ v_pcm: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.synthesisPCM(v_v, output: v_pcm, lap: false)
    }
}

@_cdecl("vorbis_synthesis_read")
public func export_vorbis_synthesis_read(_ v_v: Int, _ v_n: Int32) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_v, as: .dsp) { try b.kernel.port_vorbis_synthesis_read($0, v_n) }
    }
}

@_cdecl("vorbis_synthesis_restart")
public func export_vorbis_synthesis_restart(_ v_v: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.mutate(v_v, as: .dsp) { try b.kernel.port_vorbis_synthesis_restart($0) }
    }
}

@_cdecl("vorbis_synthesis_trackonly")
public func export_vorbis_synthesis_trackonly(_ v_vb: Int, _ v_op: Int) -> Int32 {
    NativeBridge.shared.run(-129) { b in
        return try b.withPacket(v_op) { packet in try b.mutate(v_vb, as: .block) { try b.kernel.port_vorbis_synthesis_trackonly($0, packet) } }
    }
}

@_cdecl("vorbis_version_string")
public func export_vorbis_version_string() -> Int {
    NativeBridge.shared.run(0) { b in
        return try b.versionString()
    }
}
