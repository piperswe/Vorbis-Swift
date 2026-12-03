// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/analysis.c

@_spi(Port) public func port_vorbis_analysis(_ v_vb: Int64, _ v_op: Int64) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value3: Int64 = 0
    let v_internal: Int64 = (v_vb) &+ (184)
    v_value3 = load(v_internal, Int64.self)
    let v_glue_bits: Int64 = (v_vb) &+ (152)
    store(v_glue_bits, Int64(0))
    let v_time_bits: Int64 = (v_vb) &+ (160)
    store(v_time_bits, Int64(0))
    let v_floor_bits: Int64 = (v_vb) &+ (168)
    store(v_floor_bits, Int64(0))
    let v_res_bits: Int64 = (v_vb) &+ (176)
    store(v_res_bits, Int64(0))
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 15
        if v_cmp {
            let v_packetblob: Int64 = (v_value3) &+ (16)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
            let v_arrayidx: Int64 = (v_packetblob) &+ (Int64(truncatingIfNeeded: v_idxprom) &* 8)
            let v_value24: Int64 = load(v_arrayidx, Int64.self)
            port_oggpack_reset(v_value24)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_value28: Int64 = load(tableBase + 25944, Int64.self)
    let v_forward: Int64 = (v_value28) &+ (24)
    let v_value30: Int64 = load(v_forward, Int64.self)
    v_call = unsafeBitCast(Int(truncatingIfNeeded: v_value30), to: (@convention(c) (Int64) -> Int32).self)(v_vb)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        v_retval_0 = v_call
    } else {
        let v_tobool1: Bool = v_op != 0
        if v_tobool1 {
            let v_call3: Int32 = port_vorbis_bitrate_managed(v_vb)
            let v_tobool4: Bool = v_call3 != 0
            if v_tobool4 {
                v_retval_0 = -131
            } else {
                let v_opb: Int64 = (v_vb) &+ (8)
                let v_call7: Int64 = port_oggpack_get_buffer(v_opb)
                let v_packet: Int64 = (v_op)
                store(v_packet, Int64(v_call7))
                let v_opb8: Int64 = (v_vb) &+ (8)
                let v_call9: Int64 = port_oggpack_bytes(v_opb8)
                let v_bytes: Int64 = (v_op) &+ (8)
                store(v_bytes, Int64(v_call9))
                let v_b_o_s: Int64 = (v_op) &+ (16)
                store(v_b_o_s, Int64(0))
                let v_eofflag: Int64 = (v_vb) &+ (80)
                let v_value57: Int32 = load(v_eofflag, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value57)
                let v_e_o_s: Int64 = (v_op) &+ (24)
                store(v_e_o_s, Int64(v_conv))
                let v_granulepos: Int64 = (v_vb) &+ (88)
                let v_value62: Int64 = load(v_granulepos, Int64.self)
                let v_granulepos10: Int64 = (v_op) &+ (32)
                store(v_granulepos10, Int64(v_value62))
                let v_sequence: Int64 = (v_vb) &+ (96)
                let v_value66: Int64 = load(v_sequence, Int64.self)
                let v_packetno: Int64 = (v_op) &+ (40)
                store(v_packetno, Int64(v_value66))
                v_retval_0 = 0
            }
        } else {
            v_retval_0 = 0
        }
    }
    return v_retval_0
}
