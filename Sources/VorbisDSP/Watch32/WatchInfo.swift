// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__v_readstring(_ v_o: Int32, _ v_buf: Int32, _ v_bytes: Int32) -> Void {
    var v_buf_addr_0: Int32 = 0
    var v_bytes_addr_0: Int32 = 0
    var v_dec: Int32 = 0
    var v_incdec_ptr: Int32 = 0
    (v_buf_addr_0, v_bytes_addr_0) = (v_buf, v_bytes)
    loop1: while true {
        v_dec = v_bytes_addr_0 &+ -1
        let v_tobool: Bool = v_bytes_addr_0 != 0
        if v_tobool {
            let v_call: Int32 = watch_oggpack_read(v_o, 8)
            let v_conv: Int8 = Int8(truncatingIfNeeded: v_call)
            v_incdec_ptr = (v_buf_addr_0) &+ (1)
            store(v_buf_addr_0, Int8(v_conv))
            (v_buf_addr_0, v_bytes_addr_0) = (v_incdec_ptr, v_dec)
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch__v_toupper(_ v_c: Int32) -> Int32 {
    let v_cmp: Bool = v_c >= 97
    let v_cmp1: Bool = v_c <= 122
    let v_or_cond: Bool = v_cmp && v_cmp1
    let v_and: Int32 = v_c & -33
    let v_cond: Int32 = v_or_cond ? v_and : v_c
    return v_cond
}

func watch__v_writestring(_ v_o: Int32, _ v_s: Int32, _ v_bytes: Int32) -> Void {
    var v_bytes_addr_0: Int32 = 0
    var v_dec: Int32 = 0
    var v_incdec_ptr: Int32 = 0
    var v_s_addr_0: Int32 = 0
    (v_s_addr_0, v_bytes_addr_0) = (v_s, v_bytes)
    loop1: while true {
        v_dec = v_bytes_addr_0 &+ -1
        let v_tobool: Bool = v_bytes_addr_0 != 0
        if v_tobool {
            v_incdec_ptr = (v_s_addr_0) &+ (1)
            let v_value14: Int8 = load(v_s_addr_0, Int8.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value14)
            watch_oggpack_write(v_o, v_conv, 8)
            (v_s_addr_0, v_bytes_addr_0) = (v_incdec_ptr, v_dec)
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch__vorbis_pack_books(_ v_opb: Int32, _ v_vi: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc23: Int32 = 0
    var v_inc37: Int32 = 0
    var v_inc51: Int32 = 0
    var v_inc66: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value3 = load(v_codec_setup, Int32.self)
            let v_tobool: Bool = v_value3 != 0
            if v_tobool {
                block = 1
                continue
            }
            v_retval_0 = -129
            block = 19
            continue
        case 1: // if.end
            watch_oggpack_write(v_opb, 5, 8)
            watch__v_writestring(v_opb, watchTableBase + 1026, 6)
            let v_books: Int32 = (v_value3) &+ (24)
            let v_value14: Int32 = load(v_books, Int32.self)
            let v_sub: Int32 = v_value14 &- 1
            watch_oggpack_write(v_opb, v_sub, 8)
            v_i_0 = 0
            block = 2
            continue
        case 2: // for.cond
            let v_books1: Int32 = (v_value3) &+ (24)
            let v_value23: Int32 = load(v_books1, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value23
            if v_cmp {
                block = 3
                continue
            }
            block = 5
            continue
        case 3: // for.body
            let v_book_param: Int32 = (v_value3) &+ (1824)
            let v_arrayidx: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value30: Int32 = load(v_arrayidx, Int32.self)
            let v_call: Int32 = watch_vorbis_staticbook_pack(v_value30, v_opb)
            let v_tobool2: Bool = v_call != 0
            if v_tobool2 {
                v_retval_0 = -1
                block = 19
                continue
            }
            block = 4
            continue
        case 4: // for.inc
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 2
            continue
        case 5: // for.end
            watch_oggpack_write(v_opb, 0, 6)
            watch_oggpack_write(v_opb, 0, 16)
            let v_floors: Int32 = (v_value3) &+ (16)
            let v_value39: Int32 = load(v_floors, Int32.self)
            let v_sub5: Int32 = v_value39 &- 1
            watch_oggpack_write(v_opb, v_sub5, 6)
            v_i_1 = 0
            block = 6
            continue
        case 6: // for.cond6
            let v_floors7: Int32 = (v_value3) &+ (16)
            let v_value48: Int32 = load(v_floors7, Int32.self)
            let v_cmp8: Bool = v_i_1 < v_value48
            if v_cmp8 {
                block = 7
                continue
            }
            block = 9
            continue
        case 7: // for.body9
            let v_floor_type: Int32 = (v_value3) &+ (800)
            let v_arrayidx10: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value55: Int32 = load(v_arrayidx10, Int32.self)
            watch_oggpack_write(v_opb, v_value55, 16)
            let v_floor_type11: Int32 = (v_value3) &+ (800)
            let v_arrayidx12: Int32 = (v_floor_type11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value59: Int32 = load(v_arrayidx12, Int32.self)
            let v_arrayidx13: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value59) &* 4)
            let v_value61: Int32 = load(v_arrayidx13, Int32.self)
            let v_pack: Int32 = (v_value61)
            let v_value63: Int32 = load(v_pack, Int32.self)
            let v_tobool14: Bool = v_value63 != 0
            if v_tobool14 {
                block = 8
                continue
            }
            v_retval_0 = -1
            block = 19
            continue
        case 8: // if.then15
            let v_floor_type16: Int32 = (v_value3) &+ (800)
            let v_arrayidx17: Int32 = (v_floor_type16) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value68: Int32 = load(v_arrayidx17, Int32.self)
            let v_arrayidx18: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value68) &* 4)
            let v_value70: Int32 = load(v_arrayidx18, Int32.self)
            let v_pack19: Int32 = (v_value70)
            let v_value72: Int32 = load(v_pack19, Int32.self)
            let v_floor_param: Int32 = (v_value3) &+ (1056)
            let v_arrayidx20: Int32 = (v_floor_param) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value75: Int32 = load(v_arrayidx20, Int32.self)
            unsafeBitCast(Int(truncatingIfNeeded: v_value72), to: (@convention(c) (Int32, Int32) -> Void).self)(v_value75, v_opb)
            v_inc23 = v_i_1 &+ 1
            v_i_1 = v_inc23
            block = 6
            continue
        case 9: // for.end24
            let v_residues: Int32 = (v_value3) &+ (20)
            let v_value79: Int32 = load(v_residues, Int32.self)
            let v_sub25: Int32 = v_value79 &- 1
            watch_oggpack_write(v_opb, v_sub25, 6)
            v_i_2 = 0
            block = 10
            continue
        case 10: // for.cond26
            let v_residues27: Int32 = (v_value3) &+ (20)
            let v_value88: Int32 = load(v_residues27, Int32.self)
            let v_cmp28: Bool = v_i_2 < v_value88
            if v_cmp28 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // for.body29
            let v_residue_type: Int32 = (v_value3) &+ (1312)
            let v_arrayidx30: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value94: Int32 = load(v_arrayidx30, Int32.self)
            watch_oggpack_write(v_opb, v_value94, 16)
            let v_residue_type31: Int32 = (v_value3) &+ (1312)
            let v_arrayidx32: Int32 = (v_residue_type31) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value98: Int32 = load(v_arrayidx32, Int32.self)
            let v_arrayidx33: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value98) &* 4)
            let v_value100: Int32 = load(v_arrayidx33, Int32.self)
            let v_pack34: Int32 = (v_value100)
            let v_value102: Int32 = load(v_pack34, Int32.self)
            let v_residue_param: Int32 = (v_value3) &+ (1568)
            let v_arrayidx35: Int32 = (v_residue_param) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value105: Int32 = load(v_arrayidx35, Int32.self)
            unsafeBitCast(Int(truncatingIfNeeded: v_value102), to: (@convention(c) (Int32, Int32) -> Void).self)(v_value105, v_opb)
            v_inc37 = v_i_2 &+ 1
            v_i_2 = v_inc37
            block = 10
            continue
        case 12: // for.end38
            let v_maps: Int32 = (v_value3) &+ (12)
            let v_value109: Int32 = load(v_maps, Int32.self)
            let v_sub39: Int32 = v_value109 &- 1
            watch_oggpack_write(v_opb, v_sub39, 6)
            v_i_3 = 0
            block = 13
            continue
        case 13: // for.cond40
            let v_maps41: Int32 = (v_value3) &+ (12)
            let v_value118: Int32 = load(v_maps41, Int32.self)
            let v_cmp42: Bool = v_i_3 < v_value118
            if v_cmp42 {
                block = 14
                continue
            }
            block = 15
            continue
        case 14: // for.body43
            let v_map_type: Int32 = (v_value3) &+ (288)
            let v_arrayidx44: Int32 = (v_map_type) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value124: Int32 = load(v_arrayidx44, Int32.self)
            watch_oggpack_write(v_opb, v_value124, 16)
            let v_map_type45: Int32 = (v_value3) &+ (288)
            let v_arrayidx46: Int32 = (v_map_type45) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value128: Int32 = load(v_arrayidx46, Int32.self)
            let v_arrayidx47: Int32 = (watchTableBase + 25716) &+ (Int32(truncatingIfNeeded: v_value128) &* 4)
            let v_value130: Int32 = load(v_arrayidx47, Int32.self)
            let v_pack48: Int32 = (v_value130)
            let v_value132: Int32 = load(v_pack48, Int32.self)
            let v_map_param: Int32 = (v_value3) &+ (544)
            let v_arrayidx49: Int32 = (v_map_param) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value135: Int32 = load(v_arrayidx49, Int32.self)
            unsafeBitCast(Int(truncatingIfNeeded: v_value132), to: (@convention(c) (Int32, Int32, Int32) -> Void).self)(v_vi, v_value135, v_opb)
            v_inc51 = v_i_3 &+ 1
            v_i_3 = v_inc51
            block = 13
            continue
        case 15: // for.end52
            let v_modes: Int32 = (v_value3) &+ (8)
            let v_value139: Int32 = load(v_modes, Int32.self)
            let v_sub53: Int32 = v_value139 &- 1
            watch_oggpack_write(v_opb, v_sub53, 6)
            v_i_4 = 0
            block = 16
            continue
        case 16: // for.cond54
            let v_modes55: Int32 = (v_value3) &+ (8)
            let v_value148: Int32 = load(v_modes55, Int32.self)
            let v_cmp56: Bool = v_i_4 < v_value148
            if v_cmp56 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // for.body57
            let v_mode_param: Int32 = (v_value3) &+ (32)
            let v_arrayidx58: Int32 = (v_mode_param) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value154: Int32 = load(v_arrayidx58, Int32.self)
            let v_blockflag: Int32 = (v_value154)
            let v_value156: Int32 = load(v_blockflag, Int32.self)
            watch_oggpack_write(v_opb, v_value156, 1)
            let v_mode_param59: Int32 = (v_value3) &+ (32)
            let v_arrayidx60: Int32 = (v_mode_param59) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value160: Int32 = load(v_arrayidx60, Int32.self)
            let v_windowtype: Int32 = (v_value160) &+ (4)
            let v_value162: Int32 = load(v_windowtype, Int32.self)
            watch_oggpack_write(v_opb, v_value162, 16)
            let v_mode_param61: Int32 = (v_value3) &+ (32)
            let v_arrayidx62: Int32 = (v_mode_param61) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value166: Int32 = load(v_arrayidx62, Int32.self)
            let v_transformtype: Int32 = (v_value166) &+ (8)
            let v_value168: Int32 = load(v_transformtype, Int32.self)
            watch_oggpack_write(v_opb, v_value168, 16)
            let v_mode_param63: Int32 = (v_value3) &+ (32)
            let v_arrayidx64: Int32 = (v_mode_param63) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value172: Int32 = load(v_arrayidx64, Int32.self)
            let v_mapping: Int32 = (v_value172) &+ (12)
            let v_value174: Int32 = load(v_mapping, Int32.self)
            watch_oggpack_write(v_opb, v_value174, 8)
            v_inc66 = v_i_4 &+ 1
            v_i_4 = v_inc66
            block = 16
            continue
        case 18: // for.end67
            watch_oggpack_write(v_opb, 1, 1)
            v_retval_0 = 0
            block = 19
            continue
        case 19: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__vorbis_pack_comment(_ v_opb: Int32, _ v_vc: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    watch_oggpack_write(v_opb, 3, 8)
    watch__v_writestring(v_opb, watchTableBase + 1026, 6)
    watch_oggpack_write(v_opb, 52, 32)
    watch__v_writestring(v_opb, watchTableBase + 1058, 52)
    let v_comments: Int32 = (v_vc) &+ (8)
    let v_value9: Int32 = load(v_comments, Int32.self)
    watch_oggpack_write(v_opb, v_value9, 32)
    let v_comments1: Int32 = (v_vc) &+ (8)
    let v_value12: Int32 = load(v_comments1, Int32.self)
    let v_tobool: Bool = v_value12 != 0
    if v_tobool {
        v_i_0 = 0
        loop1: while true {
            let v_comments2: Int32 = (v_vc) &+ (8)
            let v_value22: Int32 = load(v_comments2, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value22
            if v_cmp {
                let v_user_comments: Int32 = (v_vc)
                let v_value27: Int32 = load(v_user_comments, Int32.self)
                let v_arrayidx: Int32 = (v_value27) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value29: Int32 = load(v_arrayidx, Int32.self)
                let v_tobool3: Bool = v_value29 != 0
                if v_tobool3 {
                    let v_comment_lengths: Int32 = (v_vc) &+ (4)
                    let v_value35: Int32 = load(v_comment_lengths, Int32.self)
                    let v_arrayidx5: Int32 = (v_value35) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value37: Int32 = load(v_arrayidx5, Int32.self)
                    watch_oggpack_write(v_opb, v_value37, 32)
                    let v_user_comments6: Int32 = (v_vc)
                    let v_value40: Int32 = load(v_user_comments6, Int32.self)
                    let v_arrayidx7: Int32 = (v_value40) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value42: Int32 = load(v_arrayidx7, Int32.self)
                    let v_comment_lengths8: Int32 = (v_vc) &+ (4)
                    let v_value44: Int32 = load(v_comment_lengths8, Int32.self)
                    let v_arrayidx9: Int32 = (v_value44) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value46: Int32 = load(v_arrayidx9, Int32.self)
                    watch__v_writestring(v_opb, v_value42, v_value46)
                } else {
                    watch_oggpack_write(v_opb, 0, 32)
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
    } else {
    }
    watch_oggpack_write(v_opb, 1, 1)
    return 0
}

func watch__vorbis_pack_info(_ v_opb: Int32, _ v_vi: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value3 = load(v_codec_setup, Int32.self)
    let v_tobool: Bool = v_value3 != 0
    if v_tobool {
        let v_blocksizes: Int32 = (v_value3)
        let v_arrayidx: Int32 = (v_blocksizes)
        let v_value11: Int32 = load(v_arrayidx, Int32.self)
        let v_cmp: Bool = v_value11 < 64
        if v_cmp {
            v_retval_0 = -129
        } else {
            let v_blocksizes2: Int32 = (v_value3)
            let v_arrayidx3: Int32 = (v_blocksizes2) &+ (4)
            let v_value17: Int32 = load(v_arrayidx3, Int32.self)
            let v_blocksizes4: Int32 = (v_value3)
            let v_arrayidx5: Int32 = (v_blocksizes4)
            let v_value20: Int32 = load(v_arrayidx5, Int32.self)
            let v_cmp6: Bool = v_value17 < v_value20
            if v_cmp6 {
                v_retval_0 = -129
            } else {
                watch_oggpack_write(v_opb, 1, 8)
                watch__v_writestring(v_opb, watchTableBase + 1026, 6)
                watch_oggpack_write(v_opb, 0, 32)
                let v_channels: Int32 = (v_vi) &+ (4)
                let v_value30: Int32 = load(v_channels, Int32.self)
                watch_oggpack_write(v_opb, v_value30, 8)
                let v_rate: Int32 = (v_vi) &+ (8)
                let v_value33: Int32 = load(v_rate, Int32.self)
                watch_oggpack_write(v_opb, v_value33, 32)
                let v_bitrate_upper: Int32 = (v_vi) &+ (12)
                let v_value36: Int32 = load(v_bitrate_upper, Int32.self)
                watch_oggpack_write(v_opb, v_value36, 32)
                let v_bitrate_nominal: Int32 = (v_vi) &+ (16)
                let v_value39: Int32 = load(v_bitrate_nominal, Int32.self)
                watch_oggpack_write(v_opb, v_value39, 32)
                let v_bitrate_lower: Int32 = (v_vi) &+ (20)
                let v_value42: Int32 = load(v_bitrate_lower, Int32.self)
                watch_oggpack_write(v_opb, v_value42, 32)
                let v_blocksizes7: Int32 = (v_value3)
                let v_arrayidx8: Int32 = (v_blocksizes7)
                let v_value46: Int32 = load(v_arrayidx8, Int32.self)
                let v_sub: Int32 = v_value46 &- 1
                let v_call: Int32 = watch_ov_ilog(v_sub)
                watch_oggpack_write(v_opb, v_call, 4)
                let v_blocksizes9: Int32 = (v_value3)
                let v_arrayidx10: Int32 = (v_blocksizes9) &+ (4)
                let v_value53: Int32 = load(v_arrayidx10, Int32.self)
                let v_sub11: Int32 = v_value53 &- 1
                let v_call12: Int32 = watch_ov_ilog(v_sub11)
                watch_oggpack_write(v_opb, v_call12, 4)
                watch_oggpack_write(v_opb, 1, 1)
                v_retval_0 = 0
            }
        }
    } else {
        v_retval_0 = -129
    }
    return v_retval_0
}

func watch__vorbis_unpack_books(_ v_vi: Int32, _ v_opb: Int32) -> Int32 {
    var v_add10: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc127: Int32 = 0
    var v_inc179: Int32 = 0
    var v_inc23: Int32 = 0
    var v_inc57: Int32 = 0
    var v_inc92: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value3 = load(v_codec_setup, Int32.self)
            let v_call: Int32 = watch_oggpack_read(v_opb, 8)
            let v_add: Int32 = v_call &+ 1
            let v_books: Int32 = (v_value3) &+ (24)
            store(v_books, Int32(v_add))
            let v_books1: Int32 = (v_value3) &+ (24)
            let v_value10: Int32 = load(v_books1, Int32.self)
            let v_cmp: Bool = v_value10 <= 0
            if v_cmp {
                block = 34
                continue
            }
            v_i_0 = 0
            block = 1
            continue
        case 1: // for.cond
            let v_books2: Int32 = (v_value3) &+ (24)
            let v_value20: Int32 = load(v_books2, Int32.self)
            let v_cmp3: Bool = v_i_0 < v_value20
            if v_cmp3 {
                block = 2
                continue
            }
            block = 4
            continue
        case 2: // for.body
            let v_call4: Int32 = watch_vorbis_staticbook_unpack(v_opb)
            let v_book_param: Int32 = (v_value3) &+ (1824)
            let v_arrayidx: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx, Int32(v_call4))
            let v_book_param5: Int32 = (v_value3) &+ (1824)
            let v_arrayidx6: Int32 = (v_book_param5) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value32: Int32 = load(v_arrayidx6, Int32.self)
            let v_tobool: Bool = v_value32 != 0
            if v_tobool {
                block = 3
                continue
            }
            block = 34
            continue
        case 3: // for.inc
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 1
            continue
        case 4: // for.end
            let v_call9: Int32 = watch_oggpack_read(v_opb, 6)
            v_add10 = v_call9 &+ 1
            let v_cmp11: Bool = v_add10 <= 0
            if v_cmp11 {
                block = 34
                continue
            }
            v_i_1 = 0
            block = 5
            continue
        case 5: // for.cond14
            let v_cmp15: Bool = v_i_1 < v_add10
            if v_cmp15 {
                block = 6
                continue
            }
            block = 8
            continue
        case 6: // for.body16
            let v_call17: Int32 = watch_oggpack_read(v_opb, 16)
            let v_cmp18: Bool = v_call17 < 0
            let v_cmp19: Bool = v_call17 >= 1
            let v_or_cond: Bool = v_cmp18 || v_cmp19
            if v_or_cond {
                block = 34
                continue
            }
            block = 7
            continue
        case 7: // for.inc22
            v_inc23 = v_i_1 &+ 1
            v_i_1 = v_inc23
            block = 5
            continue
        case 8: // for.end24
            let v_call25: Int32 = watch_oggpack_read(v_opb, 6)
            let v_add26: Int32 = v_call25 &+ 1
            let v_floors: Int32 = (v_value3) &+ (16)
            store(v_floors, Int32(v_add26))
            let v_floors27: Int32 = (v_value3) &+ (16)
            let v_value59: Int32 = load(v_floors27, Int32.self)
            let v_cmp28: Bool = v_value59 <= 0
            if v_cmp28 {
                block = 34
                continue
            }
            v_i_2 = 0
            block = 9
            continue
        case 9: // for.cond31
            let v_floors32: Int32 = (v_value3) &+ (16)
            let v_value67: Int32 = load(v_floors32, Int32.self)
            let v_cmp33: Bool = v_i_2 < v_value67
            if v_cmp33 {
                block = 10
                continue
            }
            block = 14
            continue
        case 10: // for.body34
            let v_call35: Int32 = watch_oggpack_read(v_opb, 16)
            let v_floor_type: Int32 = (v_value3) &+ (800)
            let v_arrayidx36: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx36, Int32(v_call35))
            let v_floor_type37: Int32 = (v_value3) &+ (800)
            let v_arrayidx38: Int32 = (v_floor_type37) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value78: Int32 = load(v_arrayidx38, Int32.self)
            let v_cmp39: Bool = v_value78 < 0
            if v_cmp39 {
                block = 34
                continue
            }
            block = 11
            continue
        case 11: // lor.lhs.false40
            let v_floor_type41: Int32 = (v_value3) &+ (800)
            let v_arrayidx42: Int32 = (v_floor_type41) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value84: Int32 = load(v_arrayidx42, Int32.self)
            let v_cmp43: Bool = v_value84 >= 2
            if v_cmp43 {
                block = 34
                continue
            }
            block = 12
            continue
        case 12: // if.end45
            let v_floor_type46: Int32 = (v_value3) &+ (800)
            let v_arrayidx47: Int32 = (v_floor_type46) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value90: Int32 = load(v_arrayidx47, Int32.self)
            let v_arrayidx48: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value90) &* 4)
            let v_value92: Int32 = load(v_arrayidx48, Int32.self)
            let v_unpack: Int32 = (v_value92) &+ (4)
            let v_value94: Int32 = load(v_unpack, Int32.self)
            let v_call49: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value94), to: (@convention(c) (Int32, Int32) -> Int32).self)(v_vi, v_opb)
            let v_floor_param: Int32 = (v_value3) &+ (1056)
            let v_arrayidx50: Int32 = (v_floor_param) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx50, Int32(v_call49))
            let v_floor_param51: Int32 = (v_value3) &+ (1056)
            let v_arrayidx52: Int32 = (v_floor_param51) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value101: Int32 = load(v_arrayidx52, Int32.self)
            let v_tobool53: Bool = v_value101 != 0
            if v_tobool53 {
                block = 13
                continue
            }
            block = 34
            continue
        case 13: // for.inc56
            v_inc57 = v_i_2 &+ 1
            v_i_2 = v_inc57
            block = 9
            continue
        case 14: // for.end58
            let v_call59: Int32 = watch_oggpack_read(v_opb, 6)
            let v_add60: Int32 = v_call59 &+ 1
            let v_residues: Int32 = (v_value3) &+ (20)
            store(v_residues, Int32(v_add60))
            let v_residues61: Int32 = (v_value3) &+ (20)
            let v_value110: Int32 = load(v_residues61, Int32.self)
            let v_cmp62: Bool = v_value110 <= 0
            if v_cmp62 {
                block = 34
                continue
            }
            v_i_3 = 0
            block = 15
            continue
        case 15: // for.cond65
            let v_residues66: Int32 = (v_value3) &+ (20)
            let v_value118: Int32 = load(v_residues66, Int32.self)
            let v_cmp67: Bool = v_i_3 < v_value118
            if v_cmp67 {
                block = 16
                continue
            }
            block = 20
            continue
        case 16: // for.body68
            let v_call69: Int32 = watch_oggpack_read(v_opb, 16)
            let v_residue_type: Int32 = (v_value3) &+ (1312)
            let v_arrayidx70: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx70, Int32(v_call69))
            let v_residue_type71: Int32 = (v_value3) &+ (1312)
            let v_arrayidx72: Int32 = (v_residue_type71) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value129: Int32 = load(v_arrayidx72, Int32.self)
            let v_cmp73: Bool = v_value129 < 0
            if v_cmp73 {
                block = 34
                continue
            }
            block = 17
            continue
        case 17: // lor.lhs.false74
            let v_residue_type75: Int32 = (v_value3) &+ (1312)
            let v_arrayidx76: Int32 = (v_residue_type75) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value135: Int32 = load(v_arrayidx76, Int32.self)
            let v_cmp77: Bool = v_value135 >= 3
            if v_cmp77 {
                block = 34
                continue
            }
            block = 18
            continue
        case 18: // if.end79
            let v_residue_type80: Int32 = (v_value3) &+ (1312)
            let v_arrayidx81: Int32 = (v_residue_type80) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value141: Int32 = load(v_arrayidx81, Int32.self)
            let v_arrayidx82: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value141) &* 4)
            let v_value143: Int32 = load(v_arrayidx82, Int32.self)
            let v_unpack83: Int32 = (v_value143) &+ (4)
            let v_value145: Int32 = load(v_unpack83, Int32.self)
            let v_call84: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value145), to: (@convention(c) (Int32, Int32) -> Int32).self)(v_vi, v_opb)
            let v_residue_param: Int32 = (v_value3) &+ (1568)
            let v_arrayidx85: Int32 = (v_residue_param) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx85, Int32(v_call84))
            let v_residue_param86: Int32 = (v_value3) &+ (1568)
            let v_arrayidx87: Int32 = (v_residue_param86) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value152: Int32 = load(v_arrayidx87, Int32.self)
            let v_tobool88: Bool = v_value152 != 0
            if v_tobool88 {
                block = 19
                continue
            }
            block = 34
            continue
        case 19: // for.inc91
            v_inc92 = v_i_3 &+ 1
            v_i_3 = v_inc92
            block = 15
            continue
        case 20: // for.end93
            let v_call94: Int32 = watch_oggpack_read(v_opb, 6)
            let v_add95: Int32 = v_call94 &+ 1
            let v_maps: Int32 = (v_value3) &+ (12)
            store(v_maps, Int32(v_add95))
            let v_maps96: Int32 = (v_value3) &+ (12)
            let v_value161: Int32 = load(v_maps96, Int32.self)
            let v_cmp97: Bool = v_value161 <= 0
            if v_cmp97 {
                block = 34
                continue
            }
            v_i_4 = 0
            block = 21
            continue
        case 21: // for.cond100
            let v_maps101: Int32 = (v_value3) &+ (12)
            let v_value169: Int32 = load(v_maps101, Int32.self)
            let v_cmp102: Bool = v_i_4 < v_value169
            if v_cmp102 {
                block = 22
                continue
            }
            block = 26
            continue
        case 22: // for.body103
            let v_call104: Int32 = watch_oggpack_read(v_opb, 16)
            let v_map_type: Int32 = (v_value3) &+ (288)
            let v_arrayidx105: Int32 = (v_map_type) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx105, Int32(v_call104))
            let v_map_type106: Int32 = (v_value3) &+ (288)
            let v_arrayidx107: Int32 = (v_map_type106) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value180: Int32 = load(v_arrayidx107, Int32.self)
            let v_cmp108: Bool = v_value180 < 0
            if v_cmp108 {
                block = 34
                continue
            }
            block = 23
            continue
        case 23: // lor.lhs.false109
            let v_map_type110: Int32 = (v_value3) &+ (288)
            let v_arrayidx111: Int32 = (v_map_type110) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value186: Int32 = load(v_arrayidx111, Int32.self)
            let v_cmp112: Bool = v_value186 >= 1
            if v_cmp112 {
                block = 34
                continue
            }
            block = 24
            continue
        case 24: // if.end114
            let v_map_type115: Int32 = (v_value3) &+ (288)
            let v_arrayidx116: Int32 = (v_map_type115) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value192: Int32 = load(v_arrayidx116, Int32.self)
            let v_arrayidx117: Int32 = (watchTableBase + 25716) &+ (Int32(truncatingIfNeeded: v_value192) &* 4)
            let v_value194: Int32 = load(v_arrayidx117, Int32.self)
            let v_unpack118: Int32 = (v_value194) &+ (4)
            let v_value196: Int32 = load(v_unpack118, Int32.self)
            let v_call119: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value196), to: (@convention(c) (Int32, Int32) -> Int32).self)(v_vi, v_opb)
            let v_map_param: Int32 = (v_value3) &+ (544)
            let v_arrayidx120: Int32 = (v_map_param) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx120, Int32(v_call119))
            let v_map_param121: Int32 = (v_value3) &+ (544)
            let v_arrayidx122: Int32 = (v_map_param121) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value203: Int32 = load(v_arrayidx122, Int32.self)
            let v_tobool123: Bool = v_value203 != 0
            if v_tobool123 {
                block = 25
                continue
            }
            block = 34
            continue
        case 25: // for.inc126
            v_inc127 = v_i_4 &+ 1
            v_i_4 = v_inc127
            block = 21
            continue
        case 26: // for.end128
            let v_call129: Int32 = watch_oggpack_read(v_opb, 6)
            let v_add130: Int32 = v_call129 &+ 1
            let v_modes: Int32 = (v_value3) &+ (8)
            store(v_modes, Int32(v_add130))
            let v_modes131: Int32 = (v_value3) &+ (8)
            let v_value212: Int32 = load(v_modes131, Int32.self)
            let v_cmp132: Bool = v_value212 <= 0
            if v_cmp132 {
                block = 34
                continue
            }
            v_i_5 = 0
            block = 27
            continue
        case 27: // for.cond135
            let v_modes136: Int32 = (v_value3) &+ (8)
            let v_value220: Int32 = load(v_modes136, Int32.self)
            let v_cmp137: Bool = v_i_5 < v_value220
            if v_cmp137 {
                block = 28
                continue
            }
            block = 33
            continue
        case 28: // for.body138
            let v_call139: Int32 = watch_calloc(1, 16)
            let v_mode_param: Int32 = (v_value3) &+ (32)
            let v_arrayidx140: Int32 = (v_mode_param) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            store(v_arrayidx140, Int32(v_call139))
            let v_call141: Int32 = watch_oggpack_read(v_opb, 1)
            let v_mode_param142: Int32 = (v_value3) &+ (32)
            let v_arrayidx143: Int32 = (v_mode_param142) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value233: Int32 = load(v_arrayidx143, Int32.self)
            let v_blockflag: Int32 = (v_value233)
            store(v_blockflag, Int32(v_call141))
            let v_call144: Int32 = watch_oggpack_read(v_opb, 16)
            let v_mode_param145: Int32 = (v_value3) &+ (32)
            let v_arrayidx146: Int32 = (v_mode_param145) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value239: Int32 = load(v_arrayidx146, Int32.self)
            let v_windowtype: Int32 = (v_value239) &+ (4)
            store(v_windowtype, Int32(v_call144))
            let v_call147: Int32 = watch_oggpack_read(v_opb, 16)
            let v_mode_param148: Int32 = (v_value3) &+ (32)
            let v_arrayidx149: Int32 = (v_mode_param148) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value245: Int32 = load(v_arrayidx149, Int32.self)
            let v_transformtype: Int32 = (v_value245) &+ (8)
            store(v_transformtype, Int32(v_call147))
            let v_call150: Int32 = watch_oggpack_read(v_opb, 8)
            let v_mode_param151: Int32 = (v_value3) &+ (32)
            let v_arrayidx152: Int32 = (v_mode_param151) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value251: Int32 = load(v_arrayidx152, Int32.self)
            let v_mapping: Int32 = (v_value251) &+ (12)
            store(v_mapping, Int32(v_call150))
            let v_mode_param153: Int32 = (v_value3) &+ (32)
            let v_arrayidx154: Int32 = (v_mode_param153) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value256: Int32 = load(v_arrayidx154, Int32.self)
            let v_windowtype155: Int32 = (v_value256) &+ (4)
            let v_value258: Int32 = load(v_windowtype155, Int32.self)
            let v_cmp156: Bool = v_value258 >= 1
            if v_cmp156 {
                block = 34
                continue
            }
            block = 29
            continue
        case 29: // if.end158
            let v_mode_param159: Int32 = (v_value3) &+ (32)
            let v_arrayidx160: Int32 = (v_mode_param159) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value264: Int32 = load(v_arrayidx160, Int32.self)
            let v_transformtype161: Int32 = (v_value264) &+ (8)
            let v_value266: Int32 = load(v_transformtype161, Int32.self)
            let v_cmp162: Bool = v_value266 >= 1
            if v_cmp162 {
                block = 34
                continue
            }
            block = 30
            continue
        case 30: // if.end164
            let v_mode_param165: Int32 = (v_value3) &+ (32)
            let v_arrayidx166: Int32 = (v_mode_param165) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value272: Int32 = load(v_arrayidx166, Int32.self)
            let v_mapping167: Int32 = (v_value272) &+ (12)
            let v_value274: Int32 = load(v_mapping167, Int32.self)
            let v_maps168: Int32 = (v_value3) &+ (12)
            let v_value276: Int32 = load(v_maps168, Int32.self)
            let v_cmp169: Bool = v_value274 >= v_value276
            if v_cmp169 {
                block = 34
                continue
            }
            block = 31
            continue
        case 31: // if.end171
            let v_mode_param172: Int32 = (v_value3) &+ (32)
            let v_arrayidx173: Int32 = (v_mode_param172) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value282: Int32 = load(v_arrayidx173, Int32.self)
            let v_mapping174: Int32 = (v_value282) &+ (12)
            let v_value284: Int32 = load(v_mapping174, Int32.self)
            let v_cmp175: Bool = v_value284 < 0
            if v_cmp175 {
                block = 34
                continue
            }
            block = 32
            continue
        case 32: // for.inc178
            v_inc179 = v_i_5 &+ 1
            v_i_5 = v_inc179
            block = 27
            continue
        case 33: // for.end180
            let v_call181: Int32 = watch_oggpack_read(v_opb, 1)
            let v_cmp182: Bool = v_call181 != 1
            if v_cmp182 {
                block = 34
                continue
            }
            v_retval_0 = 0
            block = 35
            continue
        case 34: // err_out
            watch_vorbis_info_clear(v_vi)
            v_retval_0 = -133
            block = 35
            continue
        case 35: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__vorbis_unpack_comment(_ v_vc: Int32, _ v_opb: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call24: Int32 = 0
    var v_call6: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_call = watch_oggpack_read(v_opb, 32)
            let v_cmp: Bool = v_call < 0
            if v_cmp {
                block = 10
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_storage: Int32 = (v_opb) &+ (16)
            let v_value10: Int32 = load(v_storage, Int32.self)
            let v_sub: Int32 = v_value10 &- 8
            let v_cmp1: Bool = v_call > v_sub
            if v_cmp1 {
                block = 10
                continue
            }
            block = 2
            continue
        case 2: // if.end3
            let v_add: Int32 = v_call &+ 1
            let v_call4: Int32 = watch_calloc(v_add, 1)
            let v_vendor: Int32 = (v_vc) &+ (12)
            store(v_vendor, Int32(v_call4))
            let v_vendor5: Int32 = (v_vc) &+ (12)
            let v_value21: Int32 = load(v_vendor5, Int32.self)
            watch__v_readstring(v_opb, v_value21, v_call)
            v_call6 = watch_oggpack_read(v_opb, 32)
            let v_cmp7: Bool = v_call6 < 0
            if v_cmp7 {
                block = 10
                continue
            }
            block = 3
            continue
        case 3: // if.end9
            let v_storage10: Int32 = (v_opb) &+ (16)
            let v_value29: Int32 = load(v_storage10, Int32.self)
            let v_call11: Int32 = watch_oggpack_bytes(v_opb)
            let v_sub12: Int32 = v_value29 &- v_call11
            let v_shr: Int32 = v_sub12 >> 2
            let v_cmp13: Bool = v_call6 > v_shr
            if v_cmp13 {
                block = 10
                continue
            }
            block = 4
            continue
        case 4: // if.end15
            let v_comments: Int32 = (v_vc) &+ (8)
            store(v_comments, Int32(v_call6))
            let v_comments16: Int32 = (v_vc) &+ (8)
            let v_value40: Int32 = load(v_comments16, Int32.self)
            let v_add17: Int32 = v_value40 &+ 1
            let v_call18: Int32 = watch_calloc(v_add17, 4)
            let v_user_comments: Int32 = (v_vc)
            store(v_user_comments, Int32(v_call18))
            let v_comments19: Int32 = (v_vc) &+ (8)
            let v_value46: Int32 = load(v_comments19, Int32.self)
            let v_add20: Int32 = v_value46 &+ 1
            let v_call21: Int32 = watch_calloc(v_add20, 4)
            let v_comment_lengths: Int32 = (v_vc) &+ (4)
            store(v_comment_lengths, Int32(v_call21))
            v_i_0 = 0
            block = 5
            continue
        case 5: // for.cond
            let v_comments22: Int32 = (v_vc) &+ (8)
            let v_value57: Int32 = load(v_comments22, Int32.self)
            let v_cmp23: Bool = v_i_0 < v_value57
            if v_cmp23 {
                block = 6
                continue
            }
            block = 9
            continue
        case 6: // for.body
            v_call24 = watch_oggpack_read(v_opb, 32)
            let v_cmp25: Bool = v_call24 < 0
            if v_cmp25 {
                block = 10
                continue
            }
            block = 7
            continue
        case 7: // if.end27
            let v_storage28: Int32 = (v_opb) &+ (16)
            let v_value67: Int32 = load(v_storage28, Int32.self)
            let v_call29: Int32 = watch_oggpack_bytes(v_opb)
            let v_sub30: Int32 = v_value67 &- v_call29
            let v_cmp31: Bool = v_call24 > v_sub30
            if v_cmp31 {
                block = 10
                continue
            }
            block = 8
            continue
        case 8: // if.end33
            let v_comment_lengths34: Int32 = (v_vc) &+ (4)
            let v_value73: Int32 = load(v_comment_lengths34, Int32.self)
            let v_arrayidx: Int32 = (v_value73) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx, Int32(v_call24))
            let v_add35: Int32 = v_call24 &+ 1
            let v_call36: Int32 = watch_calloc(v_add35, 1)
            let v_user_comments37: Int32 = (v_vc)
            let v_value79: Int32 = load(v_user_comments37, Int32.self)
            let v_arrayidx38: Int32 = (v_value79) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx38, Int32(v_call36))
            let v_user_comments39: Int32 = (v_vc)
            let v_value83: Int32 = load(v_user_comments39, Int32.self)
            let v_arrayidx40: Int32 = (v_value83) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value85: Int32 = load(v_arrayidx40, Int32.self)
            watch__v_readstring(v_opb, v_value85, v_call24)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 5
            continue
        case 9: // for.end
            let v_call41: Int32 = watch_oggpack_read(v_opb, 1)
            let v_cmp42: Bool = v_call41 != 1
            if v_cmp42 {
                block = 10
                continue
            }
            v_retval_0 = 0
            block = 11
            continue
        case 10: // err_out
            watch_vorbis_comment_clear(v_vc)
            v_retval_0 = -133
            block = 11
            continue
        case 11: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__vorbis_unpack_info(_ v_vi: Int32, _ v_opb: Int32) -> Int32 {
    var v_call13: Int32 = 0
    var v_call9: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value3 = load(v_codec_setup, Int32.self)
            let v_tobool: Bool = v_value3 != 0
            if v_tobool {
                block = 1
                continue
            }
            v_retval_0 = -129
            block = 11
            continue
        case 1: // if.end
            let v_call: Int32 = watch_oggpack_read(v_opb, 32)
            let v_version: Int32 = (v_vi)
            store(v_version, Int32(v_call))
            let v_version1: Int32 = (v_vi)
            let v_value14: Int32 = load(v_version1, Int32.self)
            let v_cmp: Bool = v_value14 != 0
            if v_cmp {
                v_retval_0 = -134
                block = 11
                continue
            }
            block = 2
            continue
        case 2: // if.end3
            let v_call4: Int32 = watch_oggpack_read(v_opb, 8)
            let v_channels: Int32 = (v_vi) &+ (4)
            store(v_channels, Int32(v_call4))
            let v_call5: Int32 = watch_oggpack_read(v_opb, 32)
            let v_rate: Int32 = (v_vi) &+ (8)
            store(v_rate, Int32(v_call5))
            let v_call6: Int32 = watch_oggpack_read(v_opb, 32)
            let v_bitrate_upper: Int32 = (v_vi) &+ (12)
            store(v_bitrate_upper, Int32(v_call6))
            let v_call7: Int32 = watch_oggpack_read(v_opb, 32)
            let v_bitrate_nominal: Int32 = (v_vi) &+ (16)
            store(v_bitrate_nominal, Int32(v_call7))
            let v_call8: Int32 = watch_oggpack_read(v_opb, 32)
            let v_bitrate_lower: Int32 = (v_vi) &+ (20)
            store(v_bitrate_lower, Int32(v_call8))
            v_call9 = watch_oggpack_read(v_opb, 4)
            let v_cmp10: Bool = v_call9 < 0
            if v_cmp10 {
                block = 10
                continue
            }
            block = 3
            continue
        case 3: // if.end12
            let v_shl: Int32 = 1 << v_call9
            let v_blocksizes: Int32 = (v_value3)
            let v_arrayidx: Int32 = (v_blocksizes)
            store(v_arrayidx, Int32(v_shl))
            v_call13 = watch_oggpack_read(v_opb, 4)
            let v_cmp14: Bool = v_call13 < 0
            if v_cmp14 {
                block = 10
                continue
            }
            block = 4
            continue
        case 4: // if.end16
            let v_shl17: Int32 = 1 << v_call13
            let v_blocksizes18: Int32 = (v_value3)
            let v_arrayidx19: Int32 = (v_blocksizes18) &+ (4)
            store(v_arrayidx19, Int32(v_shl17))
            let v_rate20: Int32 = (v_vi) &+ (8)
            let v_value51: Int32 = load(v_rate20, Int32.self)
            let v_cmp21: Bool = v_value51 < 1
            if v_cmp21 {
                block = 10
                continue
            }
            block = 5
            continue
        case 5: // if.end23
            let v_channels24: Int32 = (v_vi) &+ (4)
            let v_value56: Int32 = load(v_channels24, Int32.self)
            let v_cmp25: Bool = v_value56 < 1
            if v_cmp25 {
                block = 10
                continue
            }
            block = 6
            continue
        case 6: // if.end27
            let v_blocksizes28: Int32 = (v_value3)
            let v_arrayidx29: Int32 = (v_blocksizes28)
            let v_value62: Int32 = load(v_arrayidx29, Int32.self)
            let v_cmp30: Bool = v_value62 < 64
            if v_cmp30 {
                block = 10
                continue
            }
            block = 7
            continue
        case 7: // if.end32
            let v_blocksizes33: Int32 = (v_value3)
            let v_arrayidx34: Int32 = (v_blocksizes33) &+ (4)
            let v_value68: Int32 = load(v_arrayidx34, Int32.self)
            let v_blocksizes35: Int32 = (v_value3)
            let v_arrayidx36: Int32 = (v_blocksizes35)
            let v_value71: Int32 = load(v_arrayidx36, Int32.self)
            let v_cmp37: Bool = v_value68 < v_value71
            if v_cmp37 {
                block = 10
                continue
            }
            block = 8
            continue
        case 8: // if.end39
            let v_blocksizes40: Int32 = (v_value3)
            let v_arrayidx41: Int32 = (v_blocksizes40) &+ (4)
            let v_value77: Int32 = load(v_arrayidx41, Int32.self)
            let v_cmp42: Bool = v_value77 > 8192
            if v_cmp42 {
                block = 10
                continue
            }
            block = 9
            continue
        case 9: // if.end44
            let v_call45: Int32 = watch_oggpack_read(v_opb, 1)
            let v_cmp46: Bool = v_call45 != 1
            if v_cmp46 {
                block = 10
                continue
            }
            v_retval_0 = 0
            block = 11
            continue
        case 10: // err_out
            watch_vorbis_info_clear(v_vi)
            v_retval_0 = -133
            block = 11
            continue
        case 11: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_tagcompare(_ v_s1: Int32, _ v_s2: Int32, _ v_n: Int32) -> Int32 {
    var v_c_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    v_c_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_c_0 < v_n
        if v_cmp {
            let v_arrayidx: Int32 = (v_s1) &+ (Int32(truncatingIfNeeded: v_c_0) &* 1)
            let v_value14: Int8 = load(v_arrayidx, Int8.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value14)
            let v_call: Int32 = watch__v_toupper(v_conv)
            let v_arrayidx1: Int32 = (v_s2) &+ (Int32(truncatingIfNeeded: v_c_0) &* 1)
            let v_value19: Int8 = load(v_arrayidx1, Int8.self)
            let v_conv2: Int32 = Int32(truncatingIfNeeded: v_value19)
            let v_call3: Int32 = watch__v_toupper(v_conv2)
            let v_cmp4: Bool = v_call != v_call3
            if v_cmp4 {
                v_retval_0 = 1
                break loop1
            } else {
                v_inc = v_c_0 &+ 1
                v_c_0 = v_inc
                continue loop1
            }
        } else {
            v_retval_0 = 0
            break loop1
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_analysis_headerout(_ v_v: Int32, _ v_vc: Int32, _ v_op: Int32, _ v_op_comm: Int32, _ v_op_code: Int32) -> Int32 {
    var v_b_0: Int32 = 0
    var v_opb: Int32 = 0
    var v_ret_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_opb = Int32(truncatingIfNeeded: stack.allocate(20 * Int(1)))
            let v_vi1: Int32 = (v_v) &+ (4)
            v_value7 = load(v_vi1, Int32.self)
            let v_backend_state: Int32 = (v_v) &+ (104)
            v_value9 = load(v_backend_state, Int32.self)
            let v_tobool: Bool = v_value9 != 0
            if v_tobool {
                block = 1
                continue
            }
            (v_ret_0, v_b_0) = (-129, 0)
            block = 13
            continue
        case 1: // lor.lhs.false
            let v_channels: Int32 = (v_value7) &+ (4)
            let v_value16: Int32 = load(v_channels, Int32.self)
            let v_cmp: Bool = v_value16 <= 0
            if v_cmp {
                (v_ret_0, v_b_0) = (-129, 0)
                block = 13
                continue
            }
            block = 2
            continue
        case 2: // lor.lhs.false2
            let v_channels3: Int32 = (v_value7) &+ (4)
            let v_value21: Int32 = load(v_channels3, Int32.self)
            let v_cmp4: Bool = v_value21 > 256
            if v_cmp4 {
                (v_ret_0, v_b_0) = (-129, 0)
                block = 13
                continue
            }
            block = 3
            continue
        case 3: // if.end
            watch_oggpack_writeinit(v_opb)
            let v_call: Int32 = watch__vorbis_pack_info(v_opb, v_value7)
            let v_tobool5: Bool = v_call != 0
            if v_tobool5 {
                (v_ret_0, v_b_0) = (-130, v_value9)
                block = 13
                continue
            }
            block = 4
            continue
        case 4: // if.end7
            let v_header: Int32 = (v_value9) &+ (64)
            let v_value33: Int32 = load(v_header, Int32.self)
            let v_tobool8: Bool = v_value33 != 0
            if v_tobool8 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // if.then9
            let v_header10: Int32 = (v_value9) &+ (64)
            let v_value39: Int32 = load(v_header10, Int32.self)
            watch_free(v_value39)
            block = 6
            continue
        case 6: // if.end11
            let v_call12: Int32 = watch_oggpack_bytes(v_opb)
            let v_call13: Int32 = watch_malloc(v_call12)
            let v_header14: Int32 = (v_value9) &+ (64)
            store(v_header14, Int32(v_call13))
            let v_header15: Int32 = (v_value9) &+ (64)
            let v_value50: Int32 = load(v_header15, Int32.self)
            let v_buffer: Int32 = (v_opb) &+ (8)
            let v_value52: Int32 = load(v_buffer, Int32.self)
            let v_call16: Int32 = watch_oggpack_bytes(v_opb)
            watch_llvm_memcpy_p0_p0_i32(v_value50, v_value52, v_call16, false)
            let v_header17: Int32 = (v_value9) &+ (64)
            let v_value57: Int32 = load(v_header17, Int32.self)
            let v_packet: Int32 = (v_op)
            store(v_packet, Int32(v_value57))
            let v_call18: Int32 = watch_oggpack_bytes(v_opb)
            let v_bytes: Int32 = (v_op) &+ (4)
            store(v_bytes, Int32(v_call18))
            let v_b_o_s: Int32 = (v_op) &+ (8)
            store(v_b_o_s, Int32(1))
            let v_e_o_s: Int32 = (v_op) &+ (12)
            store(v_e_o_s, Int32(0))
            let v_granulepos: Int32 = (v_op) &+ (16)
            store(v_granulepos, Int64(0))
            let v_packetno: Int32 = (v_op) &+ (24)
            store(v_packetno, Int64(0))
            watch_oggpack_reset(v_opb)
            let v_call19: Int32 = watch__vorbis_pack_comment(v_opb, v_vc)
            let v_tobool20: Bool = v_call19 != 0
            if v_tobool20 {
                (v_ret_0, v_b_0) = (-130, v_value9)
                block = 13
                continue
            }
            block = 7
            continue
        case 7: // if.end22
            let v_header1: Int32 = (v_value9) &+ (68)
            let v_value79: Int32 = load(v_header1, Int32.self)
            let v_tobool23: Bool = v_value79 != 0
            if v_tobool23 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // if.then24
            let v_header125: Int32 = (v_value9) &+ (68)
            let v_value85: Int32 = load(v_header125, Int32.self)
            watch_free(v_value85)
            block = 9
            continue
        case 9: // if.end26
            let v_call27: Int32 = watch_oggpack_bytes(v_opb)
            let v_call28: Int32 = watch_malloc(v_call27)
            let v_header129: Int32 = (v_value9) &+ (68)
            store(v_header129, Int32(v_call28))
            let v_header130: Int32 = (v_value9) &+ (68)
            let v_value93: Int32 = load(v_header130, Int32.self)
            let v_buffer31: Int32 = (v_opb) &+ (8)
            let v_value95: Int32 = load(v_buffer31, Int32.self)
            let v_call32: Int32 = watch_oggpack_bytes(v_opb)
            watch_llvm_memcpy_p0_p0_i32(v_value93, v_value95, v_call32, false)
            let v_header133: Int32 = (v_value9) &+ (68)
            let v_value99: Int32 = load(v_header133, Int32.self)
            let v_packet34: Int32 = (v_op_comm)
            store(v_packet34, Int32(v_value99))
            let v_call35: Int32 = watch_oggpack_bytes(v_opb)
            let v_bytes36: Int32 = (v_op_comm) &+ (4)
            store(v_bytes36, Int32(v_call35))
            let v_b_o_s37: Int32 = (v_op_comm) &+ (8)
            store(v_b_o_s37, Int32(0))
            let v_e_o_s38: Int32 = (v_op_comm) &+ (12)
            store(v_e_o_s38, Int32(0))
            let v_granulepos39: Int32 = (v_op_comm) &+ (16)
            store(v_granulepos39, Int64(0))
            let v_packetno40: Int32 = (v_op_comm) &+ (24)
            store(v_packetno40, Int64(1))
            watch_oggpack_reset(v_opb)
            let v_call41: Int32 = watch__vorbis_pack_books(v_opb, v_value7)
            let v_tobool42: Bool = v_call41 != 0
            if v_tobool42 {
                (v_ret_0, v_b_0) = (-130, v_value9)
                block = 13
                continue
            }
            block = 10
            continue
        case 10: // if.end44
            let v_header2: Int32 = (v_value9) &+ (72)
            let v_value120: Int32 = load(v_header2, Int32.self)
            let v_tobool45: Bool = v_value120 != 0
            if v_tobool45 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // if.then46
            let v_header247: Int32 = (v_value9) &+ (72)
            let v_value126: Int32 = load(v_header247, Int32.self)
            watch_free(v_value126)
            block = 12
            continue
        case 12: // if.end48
            let v_call49: Int32 = watch_oggpack_bytes(v_opb)
            let v_call50: Int32 = watch_malloc(v_call49)
            let v_header251: Int32 = (v_value9) &+ (72)
            store(v_header251, Int32(v_call50))
            let v_header252: Int32 = (v_value9) &+ (72)
            let v_value134: Int32 = load(v_header252, Int32.self)
            let v_buffer53: Int32 = (v_opb) &+ (8)
            let v_value136: Int32 = load(v_buffer53, Int32.self)
            let v_call54: Int32 = watch_oggpack_bytes(v_opb)
            watch_llvm_memcpy_p0_p0_i32(v_value134, v_value136, v_call54, false)
            let v_header255: Int32 = (v_value9) &+ (72)
            let v_value140: Int32 = load(v_header255, Int32.self)
            let v_packet56: Int32 = (v_op_code)
            store(v_packet56, Int32(v_value140))
            let v_call57: Int32 = watch_oggpack_bytes(v_opb)
            let v_bytes58: Int32 = (v_op_code) &+ (4)
            store(v_bytes58, Int32(v_call57))
            let v_b_o_s59: Int32 = (v_op_code) &+ (8)
            store(v_b_o_s59, Int32(0))
            let v_e_o_s60: Int32 = (v_op_code) &+ (12)
            store(v_e_o_s60, Int32(0))
            let v_granulepos61: Int32 = (v_op_code) &+ (16)
            store(v_granulepos61, Int64(0))
            let v_packetno62: Int32 = (v_op_code) &+ (24)
            store(v_packetno62, Int64(2))
            watch_oggpack_writeclear(v_opb)
            v_retval_0 = 0
            block = 23
            continue
        case 13: // err_out
            watch_llvm_memset_p0_i32(v_op, 0, 32, false)
            watch_llvm_memset_p0_i32(v_op_comm, 0, 32, false)
            watch_llvm_memset_p0_i32(v_op_code, 0, 32, false)
            let v_tobool63: Bool = v_b_0 != 0
            if v_tobool63 {
                block = 14
                continue
            }
            v_retval_0 = v_ret_0
            block = 23
            continue
        case 14: // if.then64
            let v_channels65: Int32 = (v_value7) &+ (4)
            let v_value168: Int32 = load(v_channels65, Int32.self)
            let v_cmp66: Bool = v_value168 > 0
            if v_cmp66 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then67
            watch_oggpack_writeclear(v_opb)
            block = 16
            continue
        case 16: // if.end68
            let v_header69: Int32 = (v_b_0) &+ (64)
            let v_value176: Int32 = load(v_header69, Int32.self)
            let v_tobool70: Bool = v_value176 != 0
            if v_tobool70 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // if.then71
            let v_header72: Int32 = (v_b_0) &+ (64)
            let v_value182: Int32 = load(v_header72, Int32.self)
            watch_free(v_value182)
            block = 18
            continue
        case 18: // if.end73
            let v_header174: Int32 = (v_b_0) &+ (68)
            let v_value186: Int32 = load(v_header174, Int32.self)
            let v_tobool75: Bool = v_value186 != 0
            if v_tobool75 {
                block = 19
                continue
            }
            block = 20
            continue
        case 19: // if.then76
            let v_header177: Int32 = (v_b_0) &+ (68)
            let v_value192: Int32 = load(v_header177, Int32.self)
            watch_free(v_value192)
            block = 20
            continue
        case 20: // if.end78
            let v_header279: Int32 = (v_b_0) &+ (72)
            let v_value196: Int32 = load(v_header279, Int32.self)
            let v_tobool80: Bool = v_value196 != 0
            if v_tobool80 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // if.then81
            let v_header282: Int32 = (v_b_0) &+ (72)
            let v_value202: Int32 = load(v_header282, Int32.self)
            watch_free(v_value202)
            block = 22
            continue
        case 22: // if.end83
            let v_header84: Int32 = (v_b_0) &+ (64)
            store(v_header84, Int32(0))
            let v_header185: Int32 = (v_b_0) &+ (68)
            store(v_header185, Int32(0))
            let v_header286: Int32 = (v_b_0) &+ (72)
            store(v_header286, Int32(0))
            v_retval_0 = v_ret_0
            block = 23
            continue
        case 23: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_comment_add(_ v_vc: Int32, _ v_comment: Int32) -> Void {
    let v_user_comments: Int32 = (v_vc)
    let v_value3: Int32 = load(v_user_comments, Int32.self)
    let v_comments: Int32 = (v_vc) &+ (8)
    let v_value5: Int32 = load(v_comments, Int32.self)
    let v_add: Int32 = v_value5 &+ 2
    let v_mul: Int32 = v_add &* 4
    let v_call: Int32 = watch_realloc(v_value3, v_mul)
    let v_user_comments1: Int32 = (v_vc)
    store(v_user_comments1, Int32(v_call))
    let v_comment_lengths: Int32 = (v_vc) &+ (4)
    let v_value13: Int32 = load(v_comment_lengths, Int32.self)
    let v_comments2: Int32 = (v_vc) &+ (8)
    let v_value15: Int32 = load(v_comments2, Int32.self)
    let v_add3: Int32 = v_value15 &+ 2
    let v_mul4: Int32 = v_add3 &* 4
    let v_call5: Int32 = watch_realloc(v_value13, v_mul4)
    let v_comment_lengths6: Int32 = (v_vc) &+ (4)
    store(v_comment_lengths6, Int32(v_call5))
    let v_call7: Int32 = watch_strlen(v_comment)
    let v_comment_lengths8: Int32 = (v_vc) &+ (4)
    let v_value24: Int32 = load(v_comment_lengths8, Int32.self)
    let v_comments9: Int32 = (v_vc) &+ (8)
    let v_value26: Int32 = load(v_comments9, Int32.self)
    let v_arrayidx: Int32 = (v_value24) &+ (Int32(truncatingIfNeeded: v_value26) &* 4)
    store(v_arrayidx, Int32(v_call7))
    let v_comment_lengths10: Int32 = (v_vc) &+ (4)
    let v_value30: Int32 = load(v_comment_lengths10, Int32.self)
    let v_comments11: Int32 = (v_vc) &+ (8)
    let v_value32: Int32 = load(v_comments11, Int32.self)
    let v_arrayidx12: Int32 = (v_value30) &+ (Int32(truncatingIfNeeded: v_value32) &* 4)
    let v_value34: Int32 = load(v_arrayidx12, Int32.self)
    let v_add13: Int32 = v_value34 &+ 1
    let v_call14: Int32 = watch_malloc(v_add13)
    let v_user_comments15: Int32 = (v_vc)
    let v_value39: Int32 = load(v_user_comments15, Int32.self)
    let v_comments16: Int32 = (v_vc) &+ (8)
    let v_value41: Int32 = load(v_comments16, Int32.self)
    let v_arrayidx17: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_value41) &* 4)
    store(v_arrayidx17, Int32(v_call14))
    let v_user_comments18: Int32 = (v_vc)
    let v_value45: Int32 = load(v_user_comments18, Int32.self)
    let v_comments19: Int32 = (v_vc) &+ (8)
    let v_value47: Int32 = load(v_comments19, Int32.self)
    let v_arrayidx20: Int32 = (v_value45) &+ (Int32(truncatingIfNeeded: v_value47) &* 4)
    let v_value49: Int32 = load(v_arrayidx20, Int32.self)
    _ = watch_strcpy(v_value49, v_comment)
    let v_comments22: Int32 = (v_vc) &+ (8)
    let v_value53: Int32 = load(v_comments22, Int32.self)
    let v_inc: Int32 = v_value53 &+ 1
    store(v_comments22, Int32(v_inc))
    let v_user_comments23: Int32 = (v_vc)
    let v_value57: Int32 = load(v_user_comments23, Int32.self)
    let v_comments24: Int32 = (v_vc) &+ (8)
    let v_value59: Int32 = load(v_comments24, Int32.self)
    let v_arrayidx25: Int32 = (v_value57) &+ (Int32(truncatingIfNeeded: v_value59) &* 4)
    store(v_arrayidx25, Int32(0))
    return
}

@_spi(Port) public func watch_vorbis_comment_add_tag(_ v_vc: Int32, _ v_tag: Int32, _ v_contents: Int32) -> Void {
    let v_call: Int32 = watch_strlen(v_tag)
    let v_call1: Int32 = watch_strlen(v_contents)
    let v_add: Int32 = v_call &+ v_call1
    let v_add2: Int32 = v_add &+ 2
    let v_call3: Int32 = watch_malloc(v_add2)
    _ = watch_strcpy(v_call3, v_tag)
    _ = watch_strcat(v_call3, watchTableBase + 1024)
    _ = watch_strcat(v_call3, v_contents)
    watch_vorbis_comment_add(v_vc, v_call3)
    watch_free(v_call3)
    return
}

@_spi(Port) public func watch_vorbis_comment_clear(_ v_vc: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    let v_tobool: Bool = v_vc != 0
    if v_tobool {
        let v_user_comments: Int32 = (v_vc)
        let v_value7: Int32 = load(v_user_comments, Int32.self)
        let v_tobool1: Bool = v_value7 != 0
        if v_tobool1 {
            v_i_0 = 0
            loop2: while true {
                let v_comments: Int32 = (v_vc) &+ (8)
                let v_value16: Int32 = load(v_comments, Int32.self)
                let v_cmp: Bool = v_i_0 < v_value16
                if v_cmp {
                    let v_user_comments3: Int32 = (v_vc)
                    let v_value22: Int32 = load(v_user_comments3, Int32.self)
                    let v_arrayidx: Int32 = (v_value22) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value24: Int32 = load(v_arrayidx, Int32.self)
                    let v_tobool4: Bool = v_value24 != 0
                    if v_tobool4 {
                        let v_user_comments6: Int32 = (v_vc)
                        let v_value29: Int32 = load(v_user_comments6, Int32.self)
                        let v_arrayidx7: Int32 = (v_value29) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                        let v_value31: Int32 = load(v_arrayidx7, Int32.self)
                        watch_free(v_value31)
                    } else {
                    }
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop2
                } else {
                    break loop2
                }
            }
            let v_user_comments8: Int32 = (v_vc)
            let v_value37: Int32 = load(v_user_comments8, Int32.self)
            watch_free(v_value37)
        } else {
        }
        let v_comment_lengths: Int32 = (v_vc) &+ (4)
        let v_value41: Int32 = load(v_comment_lengths, Int32.self)
        let v_tobool10: Bool = v_value41 != 0
        if v_tobool10 {
            let v_comment_lengths12: Int32 = (v_vc) &+ (4)
            let v_value47: Int32 = load(v_comment_lengths12, Int32.self)
            watch_free(v_value47)
        } else {
        }
        let v_vendor: Int32 = (v_vc) &+ (12)
        let v_value51: Int32 = load(v_vendor, Int32.self)
        let v_tobool14: Bool = v_value51 != 0
        if v_tobool14 {
            let v_vendor16: Int32 = (v_vc) &+ (12)
            let v_value57: Int32 = load(v_vendor16, Int32.self)
            watch_free(v_value57)
        } else {
        }
        watch_llvm_memset_p0_i32(v_vc, 0, 16, false)
    } else {
    }
    return
}

@_spi(Port) public func watch_vorbis_comment_init(_ v_vc: Int32) -> Void {
    watch_llvm_memset_p0_i32(v_vc, 0, 16, false)
    return
}

@_spi(Port) public func watch_vorbis_comment_query(_ v_vc: Int32, _ v_tag: Int32, _ v_count: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_add_ptr: Int32 = 0
    var v_call2: Int32 = 0
    var v_found_0: Int32 = 0
    var v_found_1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc11: Int32 = 0
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_call: Int32 = watch_strlen(v_tag)
            v_add = v_call &+ 1
            let v_add1: Int32 = v_add &+ 1
            v_call2 = watch_malloc(v_add1)
            _ = watch_strcpy(v_call2, v_tag)
            _ = watch_strcat(v_call2, watchTableBase + 1024)
            (v_found_0, v_i_0) = (0, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_comments: Int32 = (v_vc) &+ (8)
            let v_value22: Int32 = load(v_comments, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value22
            if v_cmp {
                block = 2
                continue
            }
            block = 7
            continue
        case 2: // for.body
            let v_user_comments: Int32 = (v_vc)
            let v_value28: Int32 = load(v_user_comments, Int32.self)
            let v_arrayidx: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value30: Int32 = load(v_arrayidx, Int32.self)
            let v_call5: Int32 = watch_tagcompare(v_value30, v_call2, v_add)
            let v_tobool: Bool = v_call5 != 0
            if v_tobool {
                v_found_1 = v_found_0
                block = 6
                continue
            }
            block = 3
            continue
        case 3: // if.then
            let v_cmp6: Bool = v_count == v_found_0
            if v_cmp6 {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // if.then7
            watch_free(v_call2)
            let v_user_comments8: Int32 = (v_vc)
            let v_value43: Int32 = load(v_user_comments8, Int32.self)
            let v_arrayidx9: Int32 = (v_value43) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value45: Int32 = load(v_arrayidx9, Int32.self)
            v_add_ptr = (v_value45) &+ (Int32(truncatingIfNeeded: v_add) &* 1)
            v_retval_0 = v_add_ptr
            block = 8
            continue
        case 5: // if.else
            v_inc = v_found_0 &+ 1
            v_found_1 = v_inc
            block = 6
            continue
        case 6: // for.inc
            v_inc11 = v_i_0 &+ 1
            (v_found_0, v_i_0) = (v_found_1, v_inc11)
            block = 1
            continue
        case 7: // for.end
            watch_free(v_call2)
            v_retval_0 = 0
            block = 8
            continue
        case 8: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_comment_query_count(_ v_vc: Int32, _ v_tag: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_call2: Int32 = 0
    var v_count_0: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc6: Int32 = 0
    var v_spec_select: Int32 = 0
    let v_call: Int32 = watch_strlen(v_tag)
    v_add = v_call &+ 1
    let v_add1: Int32 = v_add &+ 1
    v_call2 = watch_malloc(v_add1)
    _ = watch_strcpy(v_call2, v_tag)
    _ = watch_strcat(v_call2, watchTableBase + 1024)
    (v_count_0, v_i_0) = (0, 0)
    loop1: while true {
        let v_comments: Int32 = (v_vc) &+ (8)
        let v_value21: Int32 = load(v_comments, Int32.self)
        let v_cmp: Bool = v_i_0 < v_value21
        if v_cmp {
            let v_user_comments: Int32 = (v_vc)
            let v_value26: Int32 = load(v_user_comments, Int32.self)
            let v_arrayidx: Int32 = (v_value26) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value28: Int32 = load(v_arrayidx, Int32.self)
            let v_call5: Int32 = watch_tagcompare(v_value28, v_call2, v_add)
            let v_tobool: Bool = v_call5 != 0
            let v_inc: Int32 = v_count_0 &+ 1
            v_spec_select = v_tobool ? v_count_0 : v_inc
            v_inc6 = v_i_0 &+ 1
            (v_count_0, v_i_0) = (v_spec_select, v_inc6)
            continue loop1
        } else {
            break loop1
        }
    }
    watch_free(v_call2)
    return v_count_0
}

@_spi(Port) public func watch_vorbis_commentheader_out(_ v_vc: Int32, _ v_op: Int32) -> Int32 {
    var v_opb: Int32 = 0
    var v_retval_0: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_opb = Int32(truncatingIfNeeded: stack.allocate(20 * Int(1)))
    watch_oggpack_writeinit(v_opb)
    let v_call: Int32 = watch__vorbis_pack_comment(v_opb, v_vc)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        watch_oggpack_writeclear(v_opb)
        v_retval_0 = -130
    } else {
        let v_call1: Int32 = watch_oggpack_bytes(v_opb)
        let v_call2: Int32 = watch_malloc(v_call1)
        let v_packet: Int32 = (v_op)
        store(v_packet, Int32(v_call2))
        let v_packet3: Int32 = (v_op)
        let v_value23: Int32 = load(v_packet3, Int32.self)
        let v_buffer: Int32 = (v_opb) &+ (8)
        let v_value25: Int32 = load(v_buffer, Int32.self)
        let v_call4: Int32 = watch_oggpack_bytes(v_opb)
        watch_llvm_memcpy_p0_p0_i32(v_value23, v_value25, v_call4, false)
        let v_call5: Int32 = watch_oggpack_bytes(v_opb)
        let v_bytes: Int32 = (v_op) &+ (4)
        store(v_bytes, Int32(v_call5))
        let v_b_o_s: Int32 = (v_op) &+ (8)
        store(v_b_o_s, Int32(0))
        let v_e_o_s: Int32 = (v_op) &+ (12)
        store(v_e_o_s, Int32(0))
        let v_granulepos: Int32 = (v_op) &+ (16)
        store(v_granulepos, Int64(0))
        let v_packetno: Int32 = (v_op) &+ (24)
        store(v_packetno, Int64(1))
        watch_oggpack_writeclear(v_opb)
        v_retval_0 = 0
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_granule_time(_ v_v: Int32, _ v_granulepos: Int64) -> Double {
    var v_div: Double = 0
    var v_div12: Double = 0
    var v_retval_0: Double = 0
    let v_cmp: Bool = v_granulepos == -1
    if v_cmp {
        v_retval_0 = Double(bitPattern: 13830554455654793216)
    } else {
        let v_cmp1: Bool = v_granulepos >= 0
        if v_cmp1 {
            let v_conv: Double = Double(v_granulepos)
            let v_vi: Int32 = (v_v) &+ (4)
            let v_value13: Int32 = load(v_vi, Int32.self)
            let v_rate: Int32 = (v_value13) &+ (8)
            let v_value15: Int32 = load(v_rate, Int32.self)
            let v_conv3: Double = Double(v_value15)
            v_div = v_conv / v_conv3
            v_retval_0 = v_div
        } else {
            let v_shl: Int64 = 4294967295 << 31
            let v_or: Int64 = v_shl | 34359738367
            let v_conv4: Double = Double(v_granulepos)
            let v_add: Double = v_conv4 + Double(bitPattern: 4611686018427387904)
            let v_conv5: Double = Double(v_or)
            let v_add6: Double = v_add + v_conv5
            let v_conv7: Double = Double(v_or)
            let v_add8: Double = v_add6 + v_conv7
            let v_vi9: Int32 = (v_v) &+ (4)
            let v_value28: Int32 = load(v_vi9, Int32.self)
            let v_rate10: Int32 = (v_value28) &+ (8)
            let v_value30: Int32 = load(v_rate10, Int32.self)
            let v_conv11: Double = Double(v_value30)
            v_div12 = v_add8 / v_conv11
            v_retval_0 = v_div12
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_info_blocksize(_ v_vi: Int32, _ v_zo: Int32) -> Int32 {
    var v_cond: Int32 = 0
    var v_value11: Int32 = 0
    var v_value3: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value3 = load(v_codec_setup, Int32.self)
    let v_tobool: Bool = v_value3 != 0
    if v_tobool {
        let v_blocksizes: Int32 = (v_value3)
        let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_zo) &* 4)
        v_value11 = load(v_arrayidx, Int32.self)
        v_cond = v_value11
    } else {
        v_cond = -1
    }
    return v_cond
}

@_spi(Port) public func watch_vorbis_info_clear(_ v_vi: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc17: Int32 = 0
    var v_inc32: Int32 = 0
    var v_inc47: Int32 = 0
    var v_inc63: Int32 = 0
    var v_inc75: Int32 = 0
    var v_value2: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value2 = load(v_codec_setup, Int32.self)
    let v_tobool: Bool = v_value2 != 0
    if v_tobool {
        v_i_0 = 0
        loop1: while true {
            let v_modes: Int32 = (v_value2) &+ (8)
            let v_value12: Int32 = load(v_modes, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value12
            if v_cmp {
                let v_mode_param: Int32 = (v_value2) &+ (32)
                let v_arrayidx: Int32 = (v_mode_param) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value19: Int32 = load(v_arrayidx, Int32.self)
                let v_tobool1: Bool = v_value19 != 0
                if v_tobool1 {
                    let v_mode_param3: Int32 = (v_value2) &+ (32)
                    let v_arrayidx4: Int32 = (v_mode_param3) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value25: Int32 = load(v_arrayidx4, Int32.self)
                    watch_free(v_value25)
                } else {
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                v_i_1 = 0
                break loop1
            }
        }
        loop5: while true {
            let v_maps: Int32 = (v_value2) &+ (12)
            let v_value34: Int32 = load(v_maps, Int32.self)
            let v_cmp6: Bool = v_i_1 < v_value34
            if v_cmp6 {
                let v_map_param: Int32 = (v_value2) &+ (544)
                let v_arrayidx8: Int32 = (v_map_param) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                let v_value41: Int32 = load(v_arrayidx8, Int32.self)
                let v_tobool9: Bool = v_value41 != 0
                if v_tobool9 {
                    let v_map_type: Int32 = (v_value2) &+ (288)
                    let v_arrayidx11: Int32 = (v_map_type) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value47: Int32 = load(v_arrayidx11, Int32.self)
                    let v_arrayidx12: Int32 = (watchTableBase + 25716) &+ (Int32(truncatingIfNeeded: v_value47) &* 4)
                    let v_value49: Int32 = load(v_arrayidx12, Int32.self)
                    let v_free_info: Int32 = (v_value49) &+ (8)
                    let v_value51: Int32 = load(v_free_info, Int32.self)
                    let v_map_param13: Int32 = (v_value2) &+ (544)
                    let v_arrayidx14: Int32 = (v_map_param13) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value54: Int32 = load(v_arrayidx14, Int32.self)
                    unsafeBitCast(Int(truncatingIfNeeded: v_value51), to: (@convention(c) (Int32) -> Void).self)(v_value54)
                } else {
                }
                v_inc17 = v_i_1 &+ 1
                v_i_1 = v_inc17
                continue loop5
            } else {
                v_i_2 = 0
                break loop5
            }
        }
        loop9: while true {
            let v_floors: Int32 = (v_value2) &+ (16)
            let v_value62: Int32 = load(v_floors, Int32.self)
            let v_cmp20: Bool = v_i_2 < v_value62
            if v_cmp20 {
                let v_floor_param: Int32 = (v_value2) &+ (1056)
                let v_arrayidx22: Int32 = (v_floor_param) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                let v_value69: Int32 = load(v_arrayidx22, Int32.self)
                let v_tobool23: Bool = v_value69 != 0
                if v_tobool23 {
                    let v_floor_type: Int32 = (v_value2) &+ (800)
                    let v_arrayidx25: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                    let v_value75: Int32 = load(v_arrayidx25, Int32.self)
                    let v_arrayidx26: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value75) &* 4)
                    let v_value77: Int32 = load(v_arrayidx26, Int32.self)
                    let v_free_info27: Int32 = (v_value77) &+ (12)
                    let v_value79: Int32 = load(v_free_info27, Int32.self)
                    let v_floor_param28: Int32 = (v_value2) &+ (1056)
                    let v_arrayidx29: Int32 = (v_floor_param28) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                    let v_value82: Int32 = load(v_arrayidx29, Int32.self)
                    unsafeBitCast(Int(truncatingIfNeeded: v_value79), to: (@convention(c) (Int32) -> Void).self)(v_value82)
                } else {
                }
                v_inc32 = v_i_2 &+ 1
                v_i_2 = v_inc32
                continue loop9
            } else {
                v_i_3 = 0
                break loop9
            }
        }
        loop13: while true {
            let v_residues: Int32 = (v_value2) &+ (20)
            let v_value90: Int32 = load(v_residues, Int32.self)
            let v_cmp35: Bool = v_i_3 < v_value90
            if v_cmp35 {
                let v_residue_param: Int32 = (v_value2) &+ (1568)
                let v_arrayidx37: Int32 = (v_residue_param) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                let v_value97: Int32 = load(v_arrayidx37, Int32.self)
                let v_tobool38: Bool = v_value97 != 0
                if v_tobool38 {
                    let v_residue_type: Int32 = (v_value2) &+ (1312)
                    let v_arrayidx40: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                    let v_value103: Int32 = load(v_arrayidx40, Int32.self)
                    let v_arrayidx41: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value103) &* 4)
                    let v_value105: Int32 = load(v_arrayidx41, Int32.self)
                    let v_free_info42: Int32 = (v_value105) &+ (12)
                    let v_value107: Int32 = load(v_free_info42, Int32.self)
                    let v_residue_param43: Int32 = (v_value2) &+ (1568)
                    let v_arrayidx44: Int32 = (v_residue_param43) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                    let v_value110: Int32 = load(v_arrayidx44, Int32.self)
                    unsafeBitCast(Int(truncatingIfNeeded: v_value107), to: (@convention(c) (Int32) -> Void).self)(v_value110)
                } else {
                }
                v_inc47 = v_i_3 &+ 1
                v_i_3 = v_inc47
                continue loop13
            } else {
                v_i_4 = 0
                break loop13
            }
        }
        loop17: while true {
            let v_books: Int32 = (v_value2) &+ (24)
            let v_value118: Int32 = load(v_books, Int32.self)
            let v_cmp50: Bool = v_i_4 < v_value118
            if v_cmp50 {
                let v_book_param: Int32 = (v_value2) &+ (1824)
                let v_arrayidx52: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
                let v_value125: Int32 = load(v_arrayidx52, Int32.self)
                let v_tobool53: Bool = v_value125 != 0
                if v_tobool53 {
                    let v_book_param55: Int32 = (v_value2) &+ (1824)
                    let v_arrayidx56: Int32 = (v_book_param55) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
                    let v_value132: Int32 = load(v_arrayidx56, Int32.self)
                    watch_vorbis_staticbook_destroy(v_value132)
                } else {
                }
                let v_fullbooks: Int32 = (v_value2) &+ (2848)
                let v_value137: Int32 = load(v_fullbooks, Int32.self)
                let v_tobool58: Bool = v_value137 != 0
                if v_tobool58 {
                    let v_fullbooks60: Int32 = (v_value2) &+ (2848)
                    let v_value142: Int32 = load(v_fullbooks60, Int32.self)
                    let v_add_ptr: Int32 = (v_value142) &+ (Int32(truncatingIfNeeded: v_i_4) &* 56)
                    watch_vorbis_book_clear(v_add_ptr)
                } else {
                }
                v_inc63 = v_i_4 &+ 1
                v_i_4 = v_inc63
                continue loop17
            } else {
                break loop17
            }
        }
        let v_fullbooks65: Int32 = (v_value2) &+ (2848)
        let v_value149: Int32 = load(v_fullbooks65, Int32.self)
        let v_tobool66: Bool = v_value149 != 0
        if v_tobool66 {
            let v_fullbooks68: Int32 = (v_value2) &+ (2848)
            let v_value155: Int32 = load(v_fullbooks68, Int32.self)
            watch_free(v_value155)
        } else {
        }
        v_i_5 = 0
        loop26: while true {
            let v_psys: Int32 = (v_value2) &+ (28)
            let v_value164: Int32 = load(v_psys, Int32.self)
            let v_cmp71: Bool = v_i_5 < v_value164
            if v_cmp71 {
                let v_psy_param: Int32 = (v_value2) &+ (2852)
                let v_arrayidx73: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
                let v_value170: Int32 = load(v_arrayidx73, Int32.self)
                watch__vi_psy_free(v_value170)
                v_inc75 = v_i_5 &+ 1
                v_i_5 = v_inc75
                continue loop26
            } else {
                break loop26
            }
        }
        watch_free(v_value2)
    } else {
    }
    watch_llvm_memset_p0_i32(v_vi, 0, 32, false)
    return
}

@_spi(Port) public func watch_vorbis_info_init(_ v_vi: Int32) -> Void {
    watch_llvm_memset_p0_i32(v_vi, 0, 32, false)
    let v_call: Int32 = watch_calloc(1, 3664)
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    store(v_codec_setup, Int32(v_call))
    return
}

@_spi(Port) public func watch_vorbis_synthesis_headerin(_ v_vi: Int32, _ v_vc: Int32, _ v_op: Int32) -> Int32 {
    var v_buffer: Int32 = 0
    var v_call: Int32 = 0
    var v_call11: Int32 = 0
    var v_call20: Int32 = 0
    var v_call35: Int32 = 0
    var v_opb: Int32 = 0
    var v_retval_0: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_opb = Int32(truncatingIfNeeded: stack.allocate(20 * Int(1)))
    v_buffer = Int32(truncatingIfNeeded: stack.allocate(6 * Int(1)))
    let v_tobool: Bool = v_op != 0
    if v_tobool {
        let v_packet: Int32 = (v_op)
        let v_value11: Int32 = load(v_packet, Int32.self)
        let v_bytes: Int32 = (v_op) &+ (4)
        let v_value13: Int32 = load(v_bytes, Int32.self)
        watch_oggpack_readinit(v_opb, v_value11, v_value13)
        v_call = watch_oggpack_read(v_opb, 8)
        let v_arraydecay: Int32 = (v_buffer)
        watch_llvm_memset_p0_i32(v_arraydecay, 0, 6, false)
        let v_arraydecay1: Int32 = (v_buffer)
        watch__v_readstring(v_opb, v_arraydecay1, 6)
        let v_arraydecay2: Int32 = (v_buffer)
        let v_call3: Int32 = watch_memcmp(v_arraydecay2, watchTableBase + 1026, 6)
        let v_tobool4: Bool = v_call3 != 0
        if v_tobool4 {
            v_retval_0 = -132
        } else {
            switch v_call {
            case 1:
                let v_b_o_s: Int32 = (v_op) &+ (8)
                let v_value35: Int32 = load(v_b_o_s, Int32.self)
                let v_tobool6: Bool = v_value35 != 0
                if v_tobool6 {
                    let v_rate: Int32 = (v_vi) &+ (8)
                    let v_value40: Int32 = load(v_rate, Int32.self)
                    let v_cmp: Bool = v_value40 != 0
                    if v_cmp {
                        v_retval_0 = -133
                    } else {
                        v_call11 = watch__vorbis_unpack_info(v_vi, v_opb)
                        v_retval_0 = v_call11
                    }
                } else {
                    v_retval_0 = -133
                }
            case 3:
                let v_rate13: Int32 = (v_vi) &+ (8)
                let v_value48: Int32 = load(v_rate13, Int32.self)
                let v_cmp14: Bool = v_value48 == 0
                if v_cmp14 {
                    v_retval_0 = -133
                } else {
                    let v_vendor: Int32 = (v_vc) &+ (12)
                    let v_value53: Int32 = load(v_vendor, Int32.self)
                    let v_cmp17: Bool = v_value53 != 0
                    if v_cmp17 {
                        v_retval_0 = -133
                    } else {
                        v_call20 = watch__vorbis_unpack_comment(v_vc, v_opb)
                        v_retval_0 = v_call20
                    }
                }
            case 5:
                let v_rate22: Int32 = (v_vi) &+ (8)
                let v_value61: Int32 = load(v_rate22, Int32.self)
                let v_cmp23: Bool = v_value61 == 0
                if v_cmp23 {
                    v_retval_0 = -133
                } else {
                    let v_vendor24: Int32 = (v_vc) &+ (12)
                    let v_value66: Int32 = load(v_vendor24, Int32.self)
                    let v_cmp25: Bool = v_value66 == 0
                    if v_cmp25 {
                        v_retval_0 = -133
                    } else {
                        let v_codec_setup: Int32 = (v_vi) &+ (28)
                        let v_value71: Int32 = load(v_codec_setup, Int32.self)
                        let v_cmp28: Bool = v_value71 == 0
                        if v_cmp28 {
                            v_retval_0 = -129
                        } else {
                            let v_codec_setup31: Int32 = (v_vi) &+ (28)
                            let v_value76: Int32 = load(v_codec_setup31, Int32.self)
                            let v_books: Int32 = (v_value76) &+ (24)
                            let v_value78: Int32 = load(v_books, Int32.self)
                            let v_cmp32: Bool = v_value78 > 0
                            if v_cmp32 {
                                v_retval_0 = -133
                            } else {
                                v_call35 = watch__vorbis_unpack_books(v_vi, v_opb)
                                v_retval_0 = v_call35
                            }
                        }
                    }
                }
            default:
                v_retval_0 = -133
            }
        }
    } else {
        v_retval_0 = -133
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_synthesis_idheader(_ v_op: Int32) -> Int32 {
    var v__: Int32 = 0
    var v_buffer: Int32 = 0
    var v_opb: Int32 = 0
    var v_retval_0: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_opb = Int32(truncatingIfNeeded: stack.allocate(20 * Int(1)))
    v_buffer = Int32(truncatingIfNeeded: stack.allocate(6 * Int(1)))
    let v_tobool: Bool = v_op != 0
    if v_tobool {
        let v_packet: Int32 = (v_op)
        let v_value9: Int32 = load(v_packet, Int32.self)
        let v_bytes: Int32 = (v_op) &+ (4)
        let v_value11: Int32 = load(v_bytes, Int32.self)
        watch_oggpack_readinit(v_opb, v_value9, v_value11)
        let v_b_o_s: Int32 = (v_op) &+ (8)
        let v_value15: Int32 = load(v_b_o_s, Int32.self)
        let v_tobool1: Bool = v_value15 != 0
        if v_tobool1 {
            let v_call: Int32 = watch_oggpack_read(v_opb, 8)
            let v_cmp: Bool = v_call != 1
            if v_cmp {
                v_retval_0 = 0
            } else {
                let v_arraydecay: Int32 = (v_buffer)
                watch_llvm_memset_p0_i32(v_arraydecay, 0, 6, false)
                let v_arraydecay5: Int32 = (v_buffer)
                watch__v_readstring(v_opb, v_arraydecay5, 6)
                let v_arraydecay6: Int32 = (v_buffer)
                let v_call7: Int32 = watch_memcmp(v_arraydecay6, watchTableBase + 1026, 6)
                let v_tobool8: Bool = v_call7 != 0
                v__ = v_tobool8 ? 0 : 1
                v_retval_0 = v__
            }
        } else {
            v_retval_0 = 0
        }
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_version_string() -> Int32 {
    return watchTableBase + 1033
}

#endif
