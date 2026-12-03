// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
@_spi(Port) public func watch_vorbis_packet_blocksize(_ v_vi: Int32, _ v_op: Int32) -> Int32 {
    var v_call7: Int32 = 0
    var v_opb: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value4: Int32 = 0
    var v_value48: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_opb = Int32(truncatingIfNeeded: stack.allocate(20 * Int(1)))
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value4 = load(v_codec_setup, Int32.self)
    let v_cmp: Bool = v_value4 == 0
    if v_cmp {
        v_retval_0 = -129
    } else {
        let v_modes: Int32 = (v_value4) &+ (8)
        let v_value11: Int32 = load(v_modes, Int32.self)
        let v_cmp1: Bool = v_value11 <= 0
        if v_cmp1 {
            v_retval_0 = -129
        } else {
            let v_packet: Int32 = (v_op)
            let v_value16: Int32 = load(v_packet, Int32.self)
            let v_bytes: Int32 = (v_op) &+ (4)
            let v_value18: Int32 = load(v_bytes, Int32.self)
            watch_oggpack_readinit(v_opb, v_value16, v_value18)
            let v_call: Int32 = watch_oggpack_read(v_opb, 1)
            let v_cmp2: Bool = v_call != 0
            if v_cmp2 {
                v_retval_0 = -135
            } else {
                let v_modes5: Int32 = (v_value4) &+ (8)
                let v_value27: Int32 = load(v_modes5, Int32.self)
                let v_sub: Int32 = v_value27 &- 1
                let v_call6: Int32 = watch_ov_ilog(v_sub)
                v_call7 = watch_oggpack_read(v_opb, v_call6)
                let v_cmp8: Bool = v_call7 == -1
                if v_cmp8 {
                    v_retval_0 = -136
                } else {
                    let v_mode_param: Int32 = (v_value4) &+ (32)
                    let v_arrayidx: Int32 = (v_mode_param) &+ (Int32(truncatingIfNeeded: v_call7) &* 4)
                    let v_value37: Int32 = load(v_arrayidx, Int32.self)
                    let v_tobool: Bool = v_value37 != 0
                    if v_tobool {
                        let v_blocksizes: Int32 = (v_value4)
                        let v_mode_param12: Int32 = (v_value4) &+ (32)
                        let v_arrayidx13: Int32 = (v_mode_param12) &+ (Int32(truncatingIfNeeded: v_call7) &* 4)
                        let v_value44: Int32 = load(v_arrayidx13, Int32.self)
                        let v_blockflag: Int32 = (v_value44)
                        let v_value46: Int32 = load(v_blockflag, Int32.self)
                        let v_arrayidx14: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value46) &* 4)
                        v_value48 = load(v_arrayidx14, Int32.self)
                        v_retval_0 = v_value48
                    } else {
                        v_retval_0 = -136
                    }
                }
            }
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_synthesis(_ v_vb: Int32, _ v_op: Int32) -> Int32 {
    var v_call34: Int32 = 0
    var v_call75: Int32 = 0
    var v_cond: Int32 = 0
    var v_cond12: Int32 = 0
    var v_cond17: Int32 = 0
    var v_cond23: Int32 = 0
    var v_cond6: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value16: Int32 = 0
    var v_value24: Int32 = 0
    var v_value32: Int32 = 0
    var v_value8: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_tobool: Bool = v_vb != 0
            if v_tobool {
                block = 1
                continue
            }
            v_cond = 0
            block = 2
            continue
        case 1: // cond.true
            let v_vd1: Int32 = (v_vb) &+ (64)
            v_value8 = load(v_vd1, Int32.self)
            v_cond = v_value8
            block = 2
            continue
        case 2: // cond.end
            let v_tobool2: Bool = v_cond != 0
            if v_tobool2 {
                block = 3
                continue
            }
            v_cond6 = 0
            block = 4
            continue
        case 3: // cond.true3
            let v_backend_state: Int32 = (v_cond) &+ (104)
            v_value16 = load(v_backend_state, Int32.self)
            v_cond6 = v_value16
            block = 4
            continue
        case 4: // cond.end5
            let v_tobool7: Bool = v_cond != 0
            if v_tobool7 {
                block = 5
                continue
            }
            v_cond12 = 0
            block = 6
            continue
        case 5: // cond.true8
            let v_vi9: Int32 = (v_cond) &+ (4)
            v_value24 = load(v_vi9, Int32.self)
            v_cond12 = v_value24
            block = 6
            continue
        case 6: // cond.end11
            let v_tobool13: Bool = v_cond12 != 0
            if v_tobool13 {
                block = 7
                continue
            }
            v_cond17 = 0
            block = 8
            continue
        case 7: // cond.true14
            let v_codec_setup: Int32 = (v_cond12) &+ (28)
            v_value32 = load(v_codec_setup, Int32.self)
            v_cond17 = v_value32
            block = 8
            continue
        case 8: // cond.end16
            let v_tobool18: Bool = v_vb != 0
            let v_opb20: Int32 = (v_vb) &+ (4)
            v_cond23 = v_tobool18 ? v_opb20 : 0
            let v_tobool24: Bool = v_cond != 0
            let v_tobool25: Bool = v_cond6 != 0
            let v_or_cond: Bool = v_tobool24 ? v_tobool25 : false
            let v_tobool27: Bool = v_cond12 != 0
            let v_or_cond56: Bool = v_or_cond && v_tobool27
            let v_tobool29: Bool = v_cond17 != 0
            let v_or_cond57: Bool = v_or_cond56 ? v_tobool29 : false
            let v_tobool31: Bool = v_cond23 != 0
            let v_or_cond58: Bool = v_or_cond57 ? v_tobool31 : false
            if v_or_cond58 {
                block = 9
                continue
            }
            v_retval_0 = -136
            block = 19
            continue
        case 9: // if.end
            watch__vorbis_block_ripcord(v_vb)
            let v_packet: Int32 = (v_op)
            let v_value53: Int32 = load(v_packet, Int32.self)
            let v_bytes: Int32 = (v_op) &+ (4)
            let v_value55: Int32 = load(v_bytes, Int32.self)
            watch_oggpack_readinit(v_cond23, v_value53, v_value55)
            let v_call: Int32 = watch_oggpack_read(v_cond23, 1)
            let v_cmp: Bool = v_call != 0
            if v_cmp {
                v_retval_0 = -135
                block = 19
                continue
            }
            block = 10
            continue
        case 10: // if.end33
            let v_modebits: Int32 = (v_cond6) &+ (44)
            let v_value64: Int32 = load(v_modebits, Int32.self)
            v_call34 = watch_oggpack_read(v_cond23, v_value64)
            let v_cmp35: Bool = v_call34 == -1
            if v_cmp35 {
                v_retval_0 = -136
                block = 19
                continue
            }
            block = 11
            continue
        case 11: // if.end37
            let v_mode38: Int32 = (v_vb) &+ (40)
            store(v_mode38, Int32(v_call34))
            let v_mode_param: Int32 = (v_cond17) &+ (32)
            let v_arrayidx: Int32 = (v_mode_param) &+ (Int32(truncatingIfNeeded: v_call34) &* 4)
            let v_value73: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool39: Bool = v_value73 != 0
            if v_tobool39 {
                block = 12
                continue
            }
            v_retval_0 = -136
            block = 19
            continue
        case 12: // if.end41
            let v_mode_param42: Int32 = (v_cond17) &+ (32)
            let v_arrayidx43: Int32 = (v_mode_param42) &+ (Int32(truncatingIfNeeded: v_call34) &* 4)
            let v_value79: Int32 = load(v_arrayidx43, Int32.self)
            let v_blockflag: Int32 = (v_value79)
            let v_value81: Int32 = load(v_blockflag, Int32.self)
            let v_W: Int32 = (v_vb) &+ (28)
            store(v_W, Int32(v_value81))
            let v_W44: Int32 = (v_vb) &+ (28)
            let v_value85: Int32 = load(v_W44, Int32.self)
            let v_tobool45: Bool = v_value85 != 0
            if v_tobool45 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // if.then46
            let v_call47: Int32 = watch_oggpack_read(v_cond23, 1)
            let v_lW: Int32 = (v_vb) &+ (24)
            store(v_lW, Int32(v_call47))
            let v_call48: Int32 = watch_oggpack_read(v_cond23, 1)
            let v_nW: Int32 = (v_vb) &+ (32)
            store(v_nW, Int32(v_call48))
            let v_nW49: Int32 = (v_vb) &+ (32)
            let v_value97: Int32 = load(v_nW49, Int32.self)
            let v_cmp50: Bool = v_value97 == -1
            if v_cmp50 {
                v_retval_0 = -136
                block = 19
                continue
            }
            block = 15
            continue
        case 14: // if.else
            let v_lW53: Int32 = (v_vb) &+ (24)
            store(v_lW53, Int32(0))
            let v_nW54: Int32 = (v_vb) &+ (32)
            store(v_nW54, Int32(0))
            block = 15
            continue
        case 15: // if.end55
            let v_granulepos: Int32 = (v_op) &+ (16)
            let v_value107: Int64 = load(v_granulepos, Int64.self)
            let v_granulepos56: Int32 = (v_vb) &+ (48)
            store(v_granulepos56, Int64(v_value107))
            let v_packetno: Int32 = (v_op) &+ (24)
            let v_value111: Int64 = load(v_packetno, Int64.self)
            let v_sequence: Int32 = (v_vb) &+ (56)
            store(v_sequence, Int64(v_value111))
            let v_e_o_s: Int32 = (v_op) &+ (12)
            let v_value115: Int32 = load(v_e_o_s, Int32.self)
            let v_eofflag: Int32 = (v_vb) &+ (44)
            store(v_eofflag, Int32(v_value115))
            let v_blocksizes: Int32 = (v_cond17)
            let v_W57: Int32 = (v_vb) &+ (28)
            let v_value120: Int32 = load(v_W57, Int32.self)
            let v_arrayidx58: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value120) &* 4)
            let v_value122: Int32 = load(v_arrayidx58, Int32.self)
            let v_pcmend: Int32 = (v_vb) &+ (36)
            store(v_pcmend, Int32(v_value122))
            let v_channels: Int32 = (v_cond12) &+ (4)
            let v_value126: Int32 = load(v_channels, Int32.self)
            let v_mul: Int32 = 4 &* v_value126
            let v_call59: Int32 = watch__vorbis_block_alloc(v_vb, v_mul)
            let v_pcm: Int32 = (v_vb)
            store(v_pcm, Int32(v_call59))
            v_i_0 = 0
            block = 16
            continue
        case 16: // for.cond
            let v_channels60: Int32 = (v_cond12) &+ (4)
            let v_value138: Int32 = load(v_channels60, Int32.self)
            let v_cmp61: Bool = v_i_0 < v_value138
            if v_cmp61 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // for.body
            let v_pcmend62: Int32 = (v_vb) &+ (36)
            let v_value143: Int32 = load(v_pcmend62, Int32.self)
            let v_mul63: Int32 = v_value143 &* 4
            let v_call64: Int32 = watch__vorbis_block_alloc(v_vb, v_mul63)
            let v_pcm65: Int32 = (v_vb)
            let v_value147: Int32 = load(v_pcm65, Int32.self)
            let v_arrayidx66: Int32 = (v_value147) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx66, Int32(v_call64))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 16
            continue
        case 18: // for.end
            let v_map_type: Int32 = (v_cond17) &+ (288)
            let v_mode_param67: Int32 = (v_cond17) &+ (32)
            let v_arrayidx68: Int32 = (v_mode_param67) &+ (Int32(truncatingIfNeeded: v_call34) &* 4)
            let v_value154: Int32 = load(v_arrayidx68, Int32.self)
            let v_mapping: Int32 = (v_value154) &+ (12)
            let v_value156: Int32 = load(v_mapping, Int32.self)
            let v_arrayidx69: Int32 = (v_map_type) &+ (Int32(truncatingIfNeeded: v_value156) &* 4)
            let v_value158: Int32 = load(v_arrayidx69, Int32.self)
            let v_arrayidx70: Int32 = (watchTableBase + 25716) &+ (Int32(truncatingIfNeeded: v_value158) &* 4)
            let v_value160: Int32 = load(v_arrayidx70, Int32.self)
            let v_inverse: Int32 = (v_value160) &+ (16)
            let v_value162: Int32 = load(v_inverse, Int32.self)
            let v_map_param: Int32 = (v_cond17) &+ (544)
            let v_mode_param71: Int32 = (v_cond17) &+ (32)
            let v_arrayidx72: Int32 = (v_mode_param71) &+ (Int32(truncatingIfNeeded: v_call34) &* 4)
            let v_value166: Int32 = load(v_arrayidx72, Int32.self)
            let v_mapping73: Int32 = (v_value166) &+ (12)
            let v_value168: Int32 = load(v_mapping73, Int32.self)
            let v_arrayidx74: Int32 = (v_map_param) &+ (Int32(truncatingIfNeeded: v_value168) &* 4)
            let v_value170: Int32 = load(v_arrayidx74, Int32.self)
            v_call75 = unsafeBitCast(Int(truncatingIfNeeded: v_value162), to: (@convention(c) (Int32, Int32) -> Int32).self)(v_vb, v_value170)
            v_retval_0 = v_call75
            block = 19
            continue
        case 19: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_synthesis_halfrate(_ v_vi: Int32, _ v_flag: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value3 = load(v_codec_setup, Int32.self)
    let v_blocksizes: Int32 = (v_value3)
    let v_arrayidx: Int32 = (v_blocksizes)
    let v_value6: Int32 = load(v_arrayidx, Int32.self)
    let v_cmp: Bool = v_value6 <= 64
    let v_tobool: Bool = v_flag != 0
    let v_or_cond: Bool = v_cmp && v_tobool
    if v_or_cond {
        v_retval_0 = -1
    } else {
        let v_tobool1: Bool = v_flag != 0
        let _: Int64 = v_tobool1 ? 1 : 0
        let v_cond: Int32 = v_tobool1 ? 1 : 0
        let v_halfrate_flag: Int32 = (v_value3) &+ (3656)
        store(v_halfrate_flag, Int32(v_cond))
        v_retval_0 = 0
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_synthesis_halfrate_p(_ v_vi: Int32) -> Int32 {
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value2: Int32 = load(v_codec_setup, Int32.self)
    let v_halfrate_flag: Int32 = (v_value2) &+ (3656)
    let v_value4: Int32 = load(v_halfrate_flag, Int32.self)
    return v_value4
}

@_spi(Port) public func watch_vorbis_synthesis_trackonly(_ v_vb: Int32, _ v_op: Int32) -> Int32 {
    var v_call4: Int32 = 0
    var v_opb3: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value5: Int32 = 0
    var v_value9: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vd1: Int32 = (v_vb) &+ (64)
            let v_value3: Int32 = load(v_vd1, Int32.self)
            let v_backend_state: Int32 = (v_value3) &+ (104)
            v_value5 = load(v_backend_state, Int32.self)
            let v_vi2: Int32 = (v_value3) &+ (4)
            let v_value7: Int32 = load(v_vi2, Int32.self)
            let v_codec_setup: Int32 = (v_value7) &+ (28)
            v_value9 = load(v_codec_setup, Int32.self)
            v_opb3 = (v_vb) &+ (4)
            watch__vorbis_block_ripcord(v_vb)
            let v_packet: Int32 = (v_op)
            let v_value14: Int32 = load(v_packet, Int32.self)
            let v_bytes: Int32 = (v_op) &+ (4)
            let v_value16: Int32 = load(v_bytes, Int32.self)
            watch_oggpack_readinit(v_opb3, v_value14, v_value16)
            let v_call: Int32 = watch_oggpack_read(v_opb3, 1)
            let v_cmp: Bool = v_call != 0
            if v_cmp {
                v_retval_0 = -135
                block = 7
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_modebits: Int32 = (v_value5) &+ (44)
            let v_value27: Int32 = load(v_modebits, Int32.self)
            v_call4 = watch_oggpack_read(v_opb3, v_value27)
            let v_cmp5: Bool = v_call4 == -1
            if v_cmp5 {
                v_retval_0 = -136
                block = 7
                continue
            }
            block = 2
            continue
        case 2: // if.end7
            let v_mode8: Int32 = (v_vb) &+ (40)
            store(v_mode8, Int32(v_call4))
            let v_mode_param: Int32 = (v_value9) &+ (32)
            let v_arrayidx: Int32 = (v_mode_param) &+ (Int32(truncatingIfNeeded: v_call4) &* 4)
            let v_value36: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool: Bool = v_value36 != 0
            if v_tobool {
                block = 3
                continue
            }
            v_retval_0 = -136
            block = 7
            continue
        case 3: // if.end10
            let v_mode_param11: Int32 = (v_value9) &+ (32)
            let v_arrayidx12: Int32 = (v_mode_param11) &+ (Int32(truncatingIfNeeded: v_call4) &* 4)
            let v_value42: Int32 = load(v_arrayidx12, Int32.self)
            let v_blockflag: Int32 = (v_value42)
            let v_value44: Int32 = load(v_blockflag, Int32.self)
            let v_W: Int32 = (v_vb) &+ (28)
            store(v_W, Int32(v_value44))
            let v_W13: Int32 = (v_vb) &+ (28)
            let v_value48: Int32 = load(v_W13, Int32.self)
            let v_tobool14: Bool = v_value48 != 0
            if v_tobool14 {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // if.then15
            let v_call16: Int32 = watch_oggpack_read(v_opb3, 1)
            let v_lW: Int32 = (v_vb) &+ (24)
            store(v_lW, Int32(v_call16))
            let v_call17: Int32 = watch_oggpack_read(v_opb3, 1)
            let v_nW: Int32 = (v_vb) &+ (32)
            store(v_nW, Int32(v_call17))
            let v_nW18: Int32 = (v_vb) &+ (32)
            let v_value60: Int32 = load(v_nW18, Int32.self)
            let v_cmp19: Bool = v_value60 == -1
            if v_cmp19 {
                v_retval_0 = -136
                block = 7
                continue
            }
            block = 6
            continue
        case 5: // if.else
            let v_lW22: Int32 = (v_vb) &+ (24)
            store(v_lW22, Int32(0))
            let v_nW23: Int32 = (v_vb) &+ (32)
            store(v_nW23, Int32(0))
            block = 6
            continue
        case 6: // if.end24
            let v_granulepos: Int32 = (v_op) &+ (16)
            let v_value70: Int64 = load(v_granulepos, Int64.self)
            let v_granulepos25: Int32 = (v_vb) &+ (48)
            store(v_granulepos25, Int64(v_value70))
            let v_packetno: Int32 = (v_op) &+ (24)
            let v_value74: Int64 = load(v_packetno, Int64.self)
            let v_sequence: Int32 = (v_vb) &+ (56)
            store(v_sequence, Int64(v_value74))
            let v_e_o_s: Int32 = (v_op) &+ (12)
            let v_value78: Int32 = load(v_e_o_s, Int32.self)
            let v_eofflag: Int32 = (v_vb) &+ (44)
            store(v_eofflag, Int32(v_value78))
            let v_pcmend: Int32 = (v_vb) &+ (36)
            store(v_pcmend, Int32(0))
            let v_pcm: Int32 = (v_vb)
            store(v_pcm, Int32(0))
            v_retval_0 = 0
            block = 7
            continue
        case 7: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

#endif
