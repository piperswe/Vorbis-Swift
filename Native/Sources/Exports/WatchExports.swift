// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.

#if _pointerBitWidth(_32)
@_spi(Port) import VorbisNativeDSP

@_cdecl("ov_bitrate")
public func watch_export_ov_bitrate(_ v_vf: Int32, _ v_i: Int32) -> Int32 {
    watch_ov_bitrate(v_vf, v_i)
}

@_cdecl("ov_bitrate_instant")
public func watch_export_ov_bitrate_instant(_ v_vf: Int32) -> Int32 {
    watch_ov_bitrate_instant(v_vf)
}

@_cdecl("ov_clear")
public func watch_export_ov_clear(_ v_vf: Int32) -> Int32 {
    watch_ov_clear(v_vf)
}

@_cdecl("ov_comment")
public func watch_export_ov_comment(_ v_vf: Int32, _ v_link: Int32) -> Int32 {
    watch_ov_comment(v_vf, v_link)
}

@_cdecl("ov_crosslap")
public func watch_export_ov_crosslap(_ v_vf1: Int32, _ v_vf2: Int32) -> Int32 {
    watch_ov_crosslap(v_vf1, v_vf2)
}

@_cdecl("ov_fopen")
public func watch_export_ov_fopen(_ v_path: Int32, _ v_vf: Int32) -> Int32 {
    watch_ov_fopen(v_path, v_vf)
}

@_cdecl("ov_halfrate")
public func watch_export_ov_halfrate(_ v_vf: Int32, _ v_flag: Int32) -> Int32 {
    watch_ov_halfrate(v_vf, v_flag)
}

@_cdecl("ov_halfrate_p")
public func watch_export_ov_halfrate_p(_ v_vf: Int32) -> Int32 {
    watch_ov_halfrate_p(v_vf)
}

@_cdecl("ov_info")
public func watch_export_ov_info(_ v_vf: Int32, _ v_link: Int32) -> Int32 {
    watch_ov_info(v_vf, v_link)
}

@_cdecl("ov_open")
public func watch_export_ov_open(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32) -> Int32 {
    watch_ov_open(v_f, v_vf, v_initial, v_ibytes)
}

@_cdecl("vswift_open_callbacks")
public func watch_export_ov_open_callbacks(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32, _ v_callbacks: Int32) -> Int32 {
    watch_ov_open_callbacks(v_f, v_vf, v_initial, v_ibytes, UnsafeRawPointer(bitPattern: Int(v_callbacks))!.loadUnaligned(as: SIMD4<Int32>.self))
}

@_cdecl("ov_pcm_seek")
public func watch_export_ov_pcm_seek(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    watch_ov_pcm_seek(v_vf, v_pos)
}

@_cdecl("ov_pcm_seek_lap")
public func watch_export_ov_pcm_seek_lap(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    watch_ov_pcm_seek_lap(v_vf, v_pos)
}

@_cdecl("ov_pcm_seek_page")
public func watch_export_ov_pcm_seek_page(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    watch_ov_pcm_seek_page(v_vf, v_pos)
}

@_cdecl("ov_pcm_seek_page_lap")
public func watch_export_ov_pcm_seek_page_lap(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    watch_ov_pcm_seek_page_lap(v_vf, v_pos)
}

@_cdecl("ov_pcm_tell")
public func watch_export_ov_pcm_tell(_ v_vf: Int32) -> Int64 {
    watch_ov_pcm_tell(v_vf)
}

@_cdecl("ov_pcm_total")
public func watch_export_ov_pcm_total(_ v_vf: Int32, _ v_i: Int32) -> Int64 {
    watch_ov_pcm_total(v_vf, v_i)
}

@_cdecl("ov_raw_seek")
public func watch_export_ov_raw_seek(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    watch_ov_raw_seek(v_vf, v_pos)
}

@_cdecl("ov_raw_seek_lap")
public func watch_export_ov_raw_seek_lap(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    watch_ov_raw_seek_lap(v_vf, v_pos)
}

@_cdecl("ov_raw_tell")
public func watch_export_ov_raw_tell(_ v_vf: Int32) -> Int64 {
    watch_ov_raw_tell(v_vf)
}

@_cdecl("ov_raw_total")
public func watch_export_ov_raw_total(_ v_vf: Int32, _ v_i: Int32) -> Int64 {
    watch_ov_raw_total(v_vf, v_i)
}

@_cdecl("ov_read")
public func watch_export_ov_read(_ v_vf: Int32, _ v_buffer: Int32, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int32) -> Int32 {
    watch_ov_read(v_vf, v_buffer, v_length, v_bigendianp, v_word, v_sgned, v_bitstream)
}

@_cdecl("ov_read_filter")
public func watch_export_ov_read_filter(_ v_vf: Int32, _ v_buffer: Int32, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int32, _ v_filter: Int32, _ v_filter_param: Int32) -> Int32 {
    watch_ov_read_filter(v_vf, v_buffer, v_length, v_bigendianp, v_word, v_sgned, v_bitstream, v_filter, v_filter_param)
}

@_cdecl("ov_read_float")
public func watch_export_ov_read_float(_ v_vf: Int32, _ v_pcm_channels: Int32, _ v_length: Int32, _ v_bitstream: Int32) -> Int32 {
    watch_ov_read_float(v_vf, v_pcm_channels, v_length, v_bitstream)
}

@_cdecl("ov_seekable")
public func watch_export_ov_seekable(_ v_vf: Int32) -> Int32 {
    watch_ov_seekable(v_vf)
}

@_cdecl("ov_serialnumber")
public func watch_export_ov_serialnumber(_ v_vf: Int32, _ v_i: Int32) -> Int32 {
    watch_ov_serialnumber(v_vf, v_i)
}

@_cdecl("ov_streams")
public func watch_export_ov_streams(_ v_vf: Int32) -> Int32 {
    watch_ov_streams(v_vf)
}

@_cdecl("ov_test")
public func watch_export_ov_test(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32) -> Int32 {
    watch_ov_test(v_f, v_vf, v_initial, v_ibytes)
}

@_cdecl("vswift_test_callbacks")
public func watch_export_ov_test_callbacks(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32, _ v_callbacks: Int32) -> Int32 {
    watch_ov_test_callbacks(v_f, v_vf, v_initial, v_ibytes, UnsafeRawPointer(bitPattern: Int(v_callbacks))!.loadUnaligned(as: SIMD4<Int32>.self))
}

@_cdecl("ov_test_open")
public func watch_export_ov_test_open(_ v_vf: Int32) -> Int32 {
    watch_ov_test_open(v_vf)
}

@_cdecl("ov_time_seek")
public func watch_export_ov_time_seek(_ v_vf: Int32, _ v_seconds: Double) -> Int32 {
    watch_ov_time_seek(v_vf, v_seconds)
}

@_cdecl("ov_time_seek_lap")
public func watch_export_ov_time_seek_lap(_ v_vf: Int32, _ v_pos: Double) -> Int32 {
    watch_ov_time_seek_lap(v_vf, v_pos)
}

@_cdecl("ov_time_seek_page")
public func watch_export_ov_time_seek_page(_ v_vf: Int32, _ v_seconds: Double) -> Int32 {
    watch_ov_time_seek_page(v_vf, v_seconds)
}

@_cdecl("ov_time_seek_page_lap")
public func watch_export_ov_time_seek_page_lap(_ v_vf: Int32, _ v_pos: Double) -> Int32 {
    watch_ov_time_seek_page_lap(v_vf, v_pos)
}

@_cdecl("ov_time_tell")
public func watch_export_ov_time_tell(_ v_vf: Int32) -> Double {
    watch_ov_time_tell(v_vf)
}

@_cdecl("ov_time_total")
public func watch_export_ov_time_total(_ v_vf: Int32, _ v_i: Int32) -> Double {
    watch_ov_time_total(v_vf, v_i)
}

@_cdecl("vorbis_analysis")
public func watch_export_vorbis_analysis(_ v_vb: Int32, _ v_op: Int32) -> Int32 {
    watch_vorbis_analysis(v_vb, v_op)
}

@_cdecl("vorbis_analysis_blockout")
public func watch_export_vorbis_analysis_blockout(_ v_v: Int32, _ v_vb: Int32) -> Int32 {
    watch_vorbis_analysis_blockout(v_v, v_vb)
}

@_cdecl("vorbis_analysis_buffer")
public func watch_export_vorbis_analysis_buffer(_ v_v: Int32, _ v_vals: Int32) -> Int32 {
    watch_vorbis_analysis_buffer(v_v, v_vals)
}

@_cdecl("vorbis_analysis_headerout")
public func watch_export_vorbis_analysis_headerout(_ v_v: Int32, _ v_vc: Int32, _ v_op: Int32, _ v_op_comm: Int32, _ v_op_code: Int32) -> Int32 {
    watch_vorbis_analysis_headerout(v_v, v_vc, v_op, v_op_comm, v_op_code)
}

@_cdecl("vorbis_analysis_init")
public func watch_export_vorbis_analysis_init(_ v_v: Int32, _ v_vi: Int32) -> Int32 {
    watch_vorbis_analysis_init(v_v, v_vi)
}

@_cdecl("vorbis_analysis_wrote")
public func watch_export_vorbis_analysis_wrote(_ v_v: Int32, _ v_vals: Int32) -> Int32 {
    watch_vorbis_analysis_wrote(v_v, v_vals)
}

@_cdecl("vorbis_bitrate_addblock")
public func watch_export_vorbis_bitrate_addblock(_ v_vb: Int32) -> Int32 {
    watch_vorbis_bitrate_addblock(v_vb)
}

@_cdecl("vorbis_bitrate_flushpacket")
public func watch_export_vorbis_bitrate_flushpacket(_ v_vd: Int32, _ v_op: Int32) -> Int32 {
    watch_vorbis_bitrate_flushpacket(v_vd, v_op)
}

@_cdecl("vorbis_block_clear")
public func watch_export_vorbis_block_clear(_ v_vb: Int32) -> Int32 {
    watch_vorbis_block_clear(v_vb)
}

@_cdecl("vorbis_block_init")
public func watch_export_vorbis_block_init(_ v_v: Int32, _ v_vb: Int32) -> Int32 {
    watch_vorbis_block_init(v_v, v_vb)
}

@_cdecl("vorbis_comment_add")
public func watch_export_vorbis_comment_add(_ v_vc: Int32, _ v_comment: Int32) -> Void {
    watch_vorbis_comment_add(v_vc, v_comment)
}

@_cdecl("vorbis_comment_add_tag")
public func watch_export_vorbis_comment_add_tag(_ v_vc: Int32, _ v_tag: Int32, _ v_contents: Int32) -> Void {
    watch_vorbis_comment_add_tag(v_vc, v_tag, v_contents)
}

@_cdecl("vorbis_comment_clear")
public func watch_export_vorbis_comment_clear(_ v_vc: Int32) -> Void {
    watch_vorbis_comment_clear(v_vc)
}

@_cdecl("vorbis_comment_init")
public func watch_export_vorbis_comment_init(_ v_vc: Int32) -> Void {
    watch_vorbis_comment_init(v_vc)
}

@_cdecl("vorbis_comment_query")
public func watch_export_vorbis_comment_query(_ v_vc: Int32, _ v_tag: Int32, _ v_count: Int32) -> Int32 {
    watch_vorbis_comment_query(v_vc, v_tag, v_count)
}

@_cdecl("vorbis_comment_query_count")
public func watch_export_vorbis_comment_query_count(_ v_vc: Int32, _ v_tag: Int32) -> Int32 {
    watch_vorbis_comment_query_count(v_vc, v_tag)
}

@_cdecl("vorbis_commentheader_out")
public func watch_export_vorbis_commentheader_out(_ v_vc: Int32, _ v_op: Int32) -> Int32 {
    watch_vorbis_commentheader_out(v_vc, v_op)
}

@_cdecl("vorbis_dsp_clear")
public func watch_export_vorbis_dsp_clear(_ v_v: Int32) -> Void {
    watch_vorbis_dsp_clear(v_v)
}

@_cdecl("vorbis_encode_ctl")
public func watch_export_vorbis_encode_ctl(_ v_vi: Int32, _ v_number: Int32, _ v_arg: Int32) -> Int32 {
    watch_vorbis_encode_ctl(v_vi, v_number, v_arg)
}

@_cdecl("vorbis_encode_init")
public func watch_export_vorbis_encode_init(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_max_bitrate: Int32, _ v_nominal_bitrate: Int32, _ v_min_bitrate: Int32) -> Int32 {
    watch_vorbis_encode_init(v_vi, v_channels, v_rate, v_max_bitrate, v_nominal_bitrate, v_min_bitrate)
}

@_cdecl("vorbis_encode_init_vbr")
public func watch_export_vorbis_encode_init_vbr(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_base_quality: Float) -> Int32 {
    watch_vorbis_encode_init_vbr(v_vi, v_channels, v_rate, v_base_quality)
}

@_cdecl("vorbis_encode_setup_init")
public func watch_export_vorbis_encode_setup_init(_ v_vi: Int32) -> Int32 {
    watch_vorbis_encode_setup_init(v_vi)
}

@_cdecl("vorbis_encode_setup_managed")
public func watch_export_vorbis_encode_setup_managed(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_max_bitrate: Int32, _ v_nominal_bitrate: Int32, _ v_min_bitrate: Int32) -> Int32 {
    watch_vorbis_encode_setup_managed(v_vi, v_channels, v_rate, v_max_bitrate, v_nominal_bitrate, v_min_bitrate)
}

@_cdecl("vorbis_encode_setup_vbr")
public func watch_export_vorbis_encode_setup_vbr(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_quality: Float) -> Int32 {
    watch_vorbis_encode_setup_vbr(v_vi, v_channels, v_rate, v_quality)
}

@_cdecl("vorbis_granule_time")
public func watch_export_vorbis_granule_time(_ v_v: Int32, _ v_granulepos: Int64) -> Double {
    watch_vorbis_granule_time(v_v, v_granulepos)
}

@_cdecl("vorbis_info_blocksize")
public func watch_export_vorbis_info_blocksize(_ v_vi: Int32, _ v_zo: Int32) -> Int32 {
    watch_vorbis_info_blocksize(v_vi, v_zo)
}

@_cdecl("vorbis_info_clear")
public func watch_export_vorbis_info_clear(_ v_vi: Int32) -> Void {
    watch_vorbis_info_clear(v_vi)
}

@_cdecl("vorbis_info_init")
public func watch_export_vorbis_info_init(_ v_vi: Int32) -> Void {
    watch_vorbis_info_init(v_vi)
}

@_cdecl("vorbis_packet_blocksize")
public func watch_export_vorbis_packet_blocksize(_ v_vi: Int32, _ v_op: Int32) -> Int32 {
    watch_vorbis_packet_blocksize(v_vi, v_op)
}

@_cdecl("vorbis_synthesis")
public func watch_export_vorbis_synthesis(_ v_vb: Int32, _ v_op: Int32) -> Int32 {
    watch_vorbis_synthesis(v_vb, v_op)
}

@_cdecl("vorbis_synthesis_blockin")
public func watch_export_vorbis_synthesis_blockin(_ v_v: Int32, _ v_vb: Int32) -> Int32 {
    watch_vorbis_synthesis_blockin(v_v, v_vb)
}

@_cdecl("vorbis_synthesis_halfrate")
public func watch_export_vorbis_synthesis_halfrate(_ v_vi: Int32, _ v_flag: Int32) -> Int32 {
    watch_vorbis_synthesis_halfrate(v_vi, v_flag)
}

@_cdecl("vorbis_synthesis_halfrate_p")
public func watch_export_vorbis_synthesis_halfrate_p(_ v_vi: Int32) -> Int32 {
    watch_vorbis_synthesis_halfrate_p(v_vi)
}

@_cdecl("vorbis_synthesis_headerin")
public func watch_export_vorbis_synthesis_headerin(_ v_vi: Int32, _ v_vc: Int32, _ v_op: Int32) -> Int32 {
    watch_vorbis_synthesis_headerin(v_vi, v_vc, v_op)
}

@_cdecl("vorbis_synthesis_idheader")
public func watch_export_vorbis_synthesis_idheader(_ v_op: Int32) -> Int32 {
    watch_vorbis_synthesis_idheader(v_op)
}

@_cdecl("vorbis_synthesis_init")
public func watch_export_vorbis_synthesis_init(_ v_v: Int32, _ v_vi: Int32) -> Int32 {
    watch_vorbis_synthesis_init(v_v, v_vi)
}

@_cdecl("vorbis_synthesis_lapout")
public func watch_export_vorbis_synthesis_lapout(_ v_v: Int32, _ v_pcm: Int32) -> Int32 {
    watch_vorbis_synthesis_lapout(v_v, v_pcm)
}

@_cdecl("vorbis_synthesis_pcmout")
public func watch_export_vorbis_synthesis_pcmout(_ v_v: Int32, _ v_pcm: Int32) -> Int32 {
    watch_vorbis_synthesis_pcmout(v_v, v_pcm)
}

@_cdecl("vorbis_synthesis_read")
public func watch_export_vorbis_synthesis_read(_ v_v: Int32, _ v_n: Int32) -> Int32 {
    watch_vorbis_synthesis_read(v_v, v_n)
}

@_cdecl("vorbis_synthesis_restart")
public func watch_export_vorbis_synthesis_restart(_ v_v: Int32) -> Int32 {
    watch_vorbis_synthesis_restart(v_v)
}

@_cdecl("vorbis_synthesis_trackonly")
public func watch_export_vorbis_synthesis_trackonly(_ v_vb: Int32, _ v_op: Int32) -> Int32 {
    watch_vorbis_synthesis_trackonly(v_vb, v_op)
}

@_cdecl("vorbis_version_string")
public func watch_export_vorbis_version_string() -> Int32 {
    watch_vorbis_version_string()
}

#endif
