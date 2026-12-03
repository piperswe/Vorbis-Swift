// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
@_spi(Port) public func watch_vorbis_analysis(_ v_vb: Int32, _ v_op: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    let v_internal: Int32 = (v_vb) &+ (104)
    v_value3 = load(v_internal, Int32.self)
    let v_glue_bits: Int32 = (v_vb) &+ (88)
    store(v_glue_bits, Int32(0))
    let v_time_bits: Int32 = (v_vb) &+ (92)
    store(v_time_bits, Int32(0))
    let v_floor_bits: Int32 = (v_vb) &+ (96)
    store(v_floor_bits, Int32(0))
    let v_res_bits: Int32 = (v_vb) &+ (100)
    store(v_res_bits, Int32(0))
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 15
        if v_cmp {
            let v_packetblob: Int32 = (v_value3) &+ (12)
            let v_arrayidx: Int32 = (v_packetblob) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value23: Int32 = load(v_arrayidx, Int32.self)
            watch_oggpack_reset(v_value23)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_value27: Int32 = load(watchTableBase + 25716, Int32.self)
    let v_forward: Int32 = (v_value27) &+ (12)
    let v_value29: Int32 = load(v_forward, Int32.self)
    v_call = unsafeBitCast(Int(truncatingIfNeeded: v_value29), to: (@convention(c) (Int32) -> Int32).self)(v_vb)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        v_retval_0 = v_call
    } else {
        let v_tobool1: Bool = v_op != 0
        if v_tobool1 {
            let v_call3: Int32 = watch_vorbis_bitrate_managed(v_vb)
            let v_tobool4: Bool = v_call3 != 0
            if v_tobool4 {
                v_retval_0 = -131
            } else {
                let v_opb: Int32 = (v_vb) &+ (4)
                let v_call7: Int32 = watch_oggpack_get_buffer(v_opb)
                let v_packet: Int32 = (v_op)
                store(v_packet, Int32(v_call7))
                let v_opb8: Int32 = (v_vb) &+ (4)
                let v_call9: Int32 = watch_oggpack_bytes(v_opb8)
                let v_bytes: Int32 = (v_op) &+ (4)
                store(v_bytes, Int32(v_call9))
                let v_b_o_s: Int32 = (v_op) &+ (8)
                store(v_b_o_s, Int32(0))
                let v_eofflag: Int32 = (v_vb) &+ (44)
                let v_value56: Int32 = load(v_eofflag, Int32.self)
                let v_e_o_s: Int32 = (v_op) &+ (12)
                store(v_e_o_s, Int32(v_value56))
                let v_granulepos: Int32 = (v_vb) &+ (48)
                let v_value60: Int64 = load(v_granulepos, Int64.self)
                let v_granulepos10: Int32 = (v_op) &+ (16)
                store(v_granulepos10, Int64(v_value60))
                let v_sequence: Int32 = (v_vb) &+ (56)
                let v_value64: Int64 = load(v_sequence, Int64.self)
                let v_packetno: Int32 = (v_op) &+ (24)
                store(v_packetno, Int64(v_value64))
                v_retval_0 = 0
            }
        } else {
            v_retval_0 = 0
        }
    }
    return v_retval_0
}

#endif
