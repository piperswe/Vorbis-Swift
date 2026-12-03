// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/info.c
extension Kernel {
    func port__v_readstring(_ v_o: Int64, _ v_buf: Int64, _ v_bytes: Int32) throws -> Void {
        var v_buf_addr_0: Int64 = 0
        var v_bytes_addr_0: Int32 = 0
        var v_dec: Int32 = 0
        var v_incdec_ptr: Int64 = 0
        (v_buf_addr_0, v_bytes_addr_0) = (v_buf, v_bytes)
        loop1: while true {
            v_dec = v_bytes_addr_0 &+ -1
            let v_tobool: Bool = v_bytes_addr_0 != 0
            if v_tobool {
                let v_call: Int64 = try port_oggpack_read(v_o, 8)
                let v_conv: Int8 = Int8(truncatingIfNeeded: v_call)
                v_incdec_ptr = try displaced(v_buf_addr_0, 1)
                try store(v_buf_addr_0, Int8(v_conv))
                (v_buf_addr_0, v_bytes_addr_0) = (v_incdec_ptr, v_dec)
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port__v_toupper(_ v_c: Int32) throws -> Int32 {
        let v_cmp: Bool = v_c >= 97
        let v_cmp1: Bool = v_c <= 122
        let v_or_cond: Bool = v_cmp && v_cmp1
        let v_and: Int32 = v_c & -33
        let v_cond: Int32 = v_or_cond ? v_and : v_c
        return v_cond
    }

    func port__v_writestring(_ v_o: Int64, _ v_s: Int64, _ v_bytes: Int32) throws -> Void {
        var v_bytes_addr_0: Int32 = 0
        var v_dec: Int32 = 0
        var v_incdec_ptr: Int64 = 0
        var v_s_addr_0: Int64 = 0
        (v_s_addr_0, v_bytes_addr_0) = (v_s, v_bytes)
        loop1: while true {
            v_dec = v_bytes_addr_0 &+ -1
            let v_tobool: Bool = v_bytes_addr_0 != 0
            if v_tobool {
                v_incdec_ptr = try displaced(v_s_addr_0, 1)
                let v_value14: Int8 = try load(v_s_addr_0, Int8.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value14)
                try port_oggpack_write(v_o, v_conv, 8)
                (v_s_addr_0, v_bytes_addr_0) = (v_incdec_ptr, v_dec)
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port__vorbis_pack_books(_ v_opb: Int64, _ v_vi: Int64) throws -> Int32 {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc100: Int32 = 0
        var v_inc33: Int32 = 0
        var v_inc54: Int32 = 0
        var v_inc75: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value3: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value3 = try load(v_codec_setup, Int64.self)
                let v_tobool: Bool = v_value3 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_retval_0 = -129
                block = 19
                continue
            case 1: // if.end
                try port_oggpack_write(v_opb, 5, 8)
                try port__v_writestring(v_opb, (tableBase + 1026), 6)
                let v_books: Int64 = try displaced(v_value3, 32)
                let v_value14: Int32 = try load(v_books, Int32.self)
                let v_sub: Int32 = v_value14 &- 1
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_sub)
                try port_oggpack_write(v_opb, v_conv, 8)
                v_i_0 = 0
                block = 2
                continue
            case 2: // for.cond
                let v_books1: Int64 = try displaced(v_value3, 32)
                let v_value24: Int32 = try load(v_books1, Int32.self)
                let v_cmp: Bool = v_i_0 < v_value24
                if v_cmp {
                    block = 3
                    continue
                }
                block = 5
                continue
            case 3: // for.body
                let v_book_param: Int64 = try displaced(v_value3, 2856)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value32: Int64 = try load(v_arrayidx, Int64.self)
                let v_call: Int32 = try port_vorbis_staticbook_pack(v_value32, v_opb)
                let v_tobool3: Bool = v_call != 0
                if v_tobool3 {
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
                try port_oggpack_write(v_opb, 0, 6)
                try port_oggpack_write(v_opb, 0, 16)
                let v_floors: Int64 = try displaced(v_value3, 24)
                let v_value41: Int32 = try load(v_floors, Int32.self)
                let v_sub6: Int32 = v_value41 &- 1
                let v_conv7: Int64 = Int64(truncatingIfNeeded: v_sub6)
                try port_oggpack_write(v_opb, v_conv7, 6)
                v_i_1 = 0
                block = 6
                continue
            case 6: // for.cond8
                let v_floors9: Int64 = try displaced(v_value3, 24)
                let v_value51: Int32 = try load(v_floors9, Int32.self)
                let v_cmp10: Bool = v_i_1 < v_value51
                if v_cmp10 {
                    block = 7
                    continue
                }
                block = 9
                continue
            case 7: // for.body12
                let v_floor_type: Int64 = try displaced(v_value3, 1320)
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx14: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                let v_value59: Int32 = try load(v_arrayidx14, Int32.self)
                let v_conv15: Int64 = Int64(truncatingIfNeeded: v_value59)
                try port_oggpack_write(v_opb, v_conv15, 16)
                let v_floor_type16: Int64 = try displaced(v_value3, 1320)
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx18: Int64 = try displaced(v_floor_type16, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                let v_value65: Int32 = try load(v_arrayidx18, Int32.self)
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_value65)
                let v_arrayidx20: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom19), 8)))
                let v_value68: Int64 = try load(v_arrayidx20, Int64.self)
                let v_pack: Int64 = try displaced(v_value68, 0)
                let v_value70: Int64 = try load(v_pack, Int64.self)
                let v_tobool21: Bool = v_value70 != 0
                if v_tobool21 {
                    block = 8
                    continue
                }
                v_retval_0 = -1
                block = 19
                continue
            case 8: // if.then22
                let v_floor_type23: Int64 = try displaced(v_value3, 1320)
                let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx25: Int64 = try displaced(v_floor_type23, addOffset(0, scaled(Int64(v_idxprom24), 4)))
                let v_value76: Int32 = try load(v_arrayidx25, Int32.self)
                let v_idxprom26: Int64 = Int64(truncatingIfNeeded: v_value76)
                let v_arrayidx27: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom26), 8)))
                let v_value79: Int64 = try load(v_arrayidx27, Int64.self)
                let v_pack28: Int64 = try displaced(v_value79, 0)
                let v_value81: Int64 = try load(v_pack28, Int64.self)
                let v_floor_param: Int64 = try displaced(v_value3, 1576)
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx30: Int64 = try displaced(v_floor_param, addOffset(0, scaled(Int64(v_idxprom29), 8)))
                let v_value85: Int64 = try load(v_arrayidx30, Int64.self)
                try dispatch_Int64_Int64_Void(v_value81, v_value85, v_opb)
                v_inc33 = v_i_1 &+ 1
                v_i_1 = v_inc33
                block = 6
                continue
            case 9: // for.end34
                let v_residues: Int64 = try displaced(v_value3, 28)
                let v_value89: Int32 = try load(v_residues, Int32.self)
                let v_sub35: Int32 = v_value89 &- 1
                let v_conv36: Int64 = Int64(truncatingIfNeeded: v_sub35)
                try port_oggpack_write(v_opb, v_conv36, 6)
                v_i_2 = 0
                block = 10
                continue
            case 10: // for.cond37
                let v_residues38: Int64 = try displaced(v_value3, 28)
                let v_value99: Int32 = try load(v_residues38, Int32.self)
                let v_cmp39: Bool = v_i_2 < v_value99
                if v_cmp39 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // for.body41
                let v_residue_type: Int64 = try displaced(v_value3, 2088)
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx43: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                let v_value106: Int32 = try load(v_arrayidx43, Int32.self)
                let v_conv44: Int64 = Int64(truncatingIfNeeded: v_value106)
                try port_oggpack_write(v_opb, v_conv44, 16)
                let v_residue_type45: Int64 = try displaced(v_value3, 2088)
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx47: Int64 = try displaced(v_residue_type45, addOffset(0, scaled(Int64(v_idxprom46), 4)))
                let v_value112: Int32 = try load(v_arrayidx47, Int32.self)
                let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_value112)
                let v_arrayidx49: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom48), 8)))
                let v_value115: Int64 = try load(v_arrayidx49, Int64.self)
                let v_pack50: Int64 = try displaced(v_value115, 0)
                let v_value117: Int64 = try load(v_pack50, Int64.self)
                let v_residue_param: Int64 = try displaced(v_value3, 2344)
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx52: Int64 = try displaced(v_residue_param, addOffset(0, scaled(Int64(v_idxprom51), 8)))
                let v_value121: Int64 = try load(v_arrayidx52, Int64.self)
                try dispatch_Int64_Int64_Void(v_value117, v_value121, v_opb)
                v_inc54 = v_i_2 &+ 1
                v_i_2 = v_inc54
                block = 10
                continue
            case 12: // for.end55
                let v_maps: Int64 = try displaced(v_value3, 20)
                let v_value125: Int32 = try load(v_maps, Int32.self)
                let v_sub56: Int32 = v_value125 &- 1
                let v_conv57: Int64 = Int64(truncatingIfNeeded: v_sub56)
                try port_oggpack_write(v_opb, v_conv57, 6)
                v_i_3 = 0
                block = 13
                continue
            case 13: // for.cond58
                let v_maps59: Int64 = try displaced(v_value3, 20)
                let v_value135: Int32 = try load(v_maps59, Int32.self)
                let v_cmp60: Bool = v_i_3 < v_value135
                if v_cmp60 {
                    block = 14
                    continue
                }
                block = 15
                continue
            case 14: // for.body62
                let v_map_type: Int64 = try displaced(v_value3, 552)
                let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx64: Int64 = try displaced(v_map_type, addOffset(0, scaled(Int64(v_idxprom63), 4)))
                let v_value142: Int32 = try load(v_arrayidx64, Int32.self)
                let v_conv65: Int64 = Int64(truncatingIfNeeded: v_value142)
                try port_oggpack_write(v_opb, v_conv65, 16)
                let v_map_type66: Int64 = try displaced(v_value3, 552)
                let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx68: Int64 = try displaced(v_map_type66, addOffset(0, scaled(Int64(v_idxprom67), 4)))
                let v_value148: Int32 = try load(v_arrayidx68, Int32.self)
                let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_value148)
                let v_arrayidx70: Int64 = try displaced((tableBase + 25944), addOffset(0, scaled(Int64(v_idxprom69), 8)))
                let v_value151: Int64 = try load(v_arrayidx70, Int64.self)
                let v_pack71: Int64 = try displaced(v_value151, 0)
                let v_value153: Int64 = try load(v_pack71, Int64.self)
                let v_map_param: Int64 = try displaced(v_value3, 808)
                let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx73: Int64 = try displaced(v_map_param, addOffset(0, scaled(Int64(v_idxprom72), 8)))
                let v_value157: Int64 = try load(v_arrayidx73, Int64.self)
                try dispatch_Int64_Int64_Int64_Void(v_value153, v_vi, v_value157, v_opb)
                v_inc75 = v_i_3 &+ 1
                v_i_3 = v_inc75
                block = 13
                continue
            case 15: // for.end76
                let v_modes: Int64 = try displaced(v_value3, 16)
                let v_value161: Int32 = try load(v_modes, Int32.self)
                let v_sub77: Int32 = v_value161 &- 1
                let v_conv78: Int64 = Int64(truncatingIfNeeded: v_sub77)
                try port_oggpack_write(v_opb, v_conv78, 6)
                v_i_4 = 0
                block = 16
                continue
            case 16: // for.cond79
                let v_modes80: Int64 = try displaced(v_value3, 16)
                let v_value171: Int32 = try load(v_modes80, Int32.self)
                let v_cmp81: Bool = v_i_4 < v_value171
                if v_cmp81 {
                    block = 17
                    continue
                }
                block = 18
                continue
            case 17: // for.body83
                let v_mode_param: Int64 = try displaced(v_value3, 40)
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx85: Int64 = try displaced(v_mode_param, addOffset(0, scaled(Int64(v_idxprom84), 8)))
                let v_value178: Int64 = try load(v_arrayidx85, Int64.self)
                let v_blockflag: Int64 = try displaced(v_value178, 0)
                let v_value180: Int32 = try load(v_blockflag, Int32.self)
                let v_conv86: Int64 = Int64(truncatingIfNeeded: v_value180)
                try port_oggpack_write(v_opb, v_conv86, 1)
                let v_mode_param87: Int64 = try displaced(v_value3, 40)
                let v_idxprom88: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx89: Int64 = try displaced(v_mode_param87, addOffset(0, scaled(Int64(v_idxprom88), 8)))
                let v_value186: Int64 = try load(v_arrayidx89, Int64.self)
                let v_windowtype: Int64 = try displaced(v_value186, 4)
                let v_value188: Int32 = try load(v_windowtype, Int32.self)
                let v_conv90: Int64 = Int64(truncatingIfNeeded: v_value188)
                try port_oggpack_write(v_opb, v_conv90, 16)
                let v_mode_param91: Int64 = try displaced(v_value3, 40)
                let v_idxprom92: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx93: Int64 = try displaced(v_mode_param91, addOffset(0, scaled(Int64(v_idxprom92), 8)))
                let v_value194: Int64 = try load(v_arrayidx93, Int64.self)
                let v_transformtype: Int64 = try displaced(v_value194, 8)
                let v_value196: Int32 = try load(v_transformtype, Int32.self)
                let v_conv94: Int64 = Int64(truncatingIfNeeded: v_value196)
                try port_oggpack_write(v_opb, v_conv94, 16)
                let v_mode_param95: Int64 = try displaced(v_value3, 40)
                let v_idxprom96: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx97: Int64 = try displaced(v_mode_param95, addOffset(0, scaled(Int64(v_idxprom96), 8)))
                let v_value202: Int64 = try load(v_arrayidx97, Int64.self)
                let v_mapping: Int64 = try displaced(v_value202, 12)
                let v_value204: Int32 = try load(v_mapping, Int32.self)
                let v_conv98: Int64 = Int64(truncatingIfNeeded: v_value204)
                try port_oggpack_write(v_opb, v_conv98, 8)
                v_inc100 = v_i_4 &+ 1
                v_i_4 = v_inc100
                block = 16
                continue
            case 18: // for.end101
                try port_oggpack_write(v_opb, 1, 1)
                v_retval_0 = 0
                block = 19
                continue
            case 19: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__vorbis_pack_comment(_ v_opb: Int64, _ v_vc: Int64) throws -> Int32 {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        try port_oggpack_write(v_opb, 3, 8)
        try port__v_writestring(v_opb, (tableBase + 1026), 6)
        let v_conv: Int64 = Int64(truncatingIfNeeded: 52)
        try port_oggpack_write(v_opb, v_conv, 32)
        try port__v_writestring(v_opb, (tableBase + 1058), 52)
        let v_comments: Int64 = try displaced(v_vc, 16)
        let v_value10: Int32 = try load(v_comments, Int32.self)
        let v_conv1: Int64 = Int64(truncatingIfNeeded: v_value10)
        try port_oggpack_write(v_opb, v_conv1, 32)
        let v_comments2: Int64 = try displaced(v_vc, 16)
        let v_value14: Int32 = try load(v_comments2, Int32.self)
        let v_tobool: Bool = v_value14 != 0
        if v_tobool {
            v_i_0 = 0
            loop1: while true {
                let v_comments3: Int64 = try displaced(v_vc, 16)
                let v_value24: Int32 = try load(v_comments3, Int32.self)
                let v_cmp: Bool = v_i_0 < v_value24
                if v_cmp {
                    let v_user_comments: Int64 = try displaced(v_vc, 0)
                    let v_value29: Int64 = try load(v_user_comments, Int64.self)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx: Int64 = try displaced(v_value29, addOffset(0, scaled(Int64(v_idxprom), 8)))
                    let v_value32: Int64 = try load(v_arrayidx, Int64.self)
                    let v_tobool5: Bool = v_value32 != 0
                    if v_tobool5 {
                        let v_comment_lengths: Int64 = try displaced(v_vc, 8)
                        let v_value38: Int64 = try load(v_comment_lengths, Int64.self)
                        let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx8: Int64 = try displaced(v_value38, addOffset(0, scaled(Int64(v_idxprom7), 4)))
                        let v_value41: Int32 = try load(v_arrayidx8, Int32.self)
                        let v_conv9: Int64 = Int64(truncatingIfNeeded: v_value41)
                        try port_oggpack_write(v_opb, v_conv9, 32)
                        let v_user_comments10: Int64 = try displaced(v_vc, 0)
                        let v_value45: Int64 = try load(v_user_comments10, Int64.self)
                        let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx12: Int64 = try displaced(v_value45, addOffset(0, scaled(Int64(v_idxprom11), 8)))
                        let v_value48: Int64 = try load(v_arrayidx12, Int64.self)
                        let v_comment_lengths13: Int64 = try displaced(v_vc, 8)
                        let v_value50: Int64 = try load(v_comment_lengths13, Int64.self)
                        let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx15: Int64 = try displaced(v_value50, addOffset(0, scaled(Int64(v_idxprom14), 4)))
                        let v_value53: Int32 = try load(v_arrayidx15, Int32.self)
                        try port__v_writestring(v_opb, v_value48, v_value53)
                    } else {
                        try port_oggpack_write(v_opb, 0, 32)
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
        try port_oggpack_write(v_opb, 1, 1)
        return 0
    }

    func port__vorbis_pack_info(_ v_opb: Int64, _ v_vi: Int64) throws -> Int32 {
        var v_retval_0: Int32 = 0
        var v_value3: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value3 = try load(v_codec_setup, Int64.self)
        let v_tobool: Bool = v_value3 != 0
        if v_tobool {
            let v_blocksizes: Int64 = try displaced(v_value3, 0)
            let v_arrayidx: Int64 = try displaced(v_blocksizes, 0)
            let v_value11: Int64 = try load(v_arrayidx, Int64.self)
            let v_cmp: Bool = v_value11 < 64
            if v_cmp {
                v_retval_0 = -129
            } else {
                let v_blocksizes2: Int64 = try displaced(v_value3, 0)
                let v_arrayidx3: Int64 = try displaced(v_blocksizes2, 8)
                let v_value17: Int64 = try load(v_arrayidx3, Int64.self)
                let v_blocksizes4: Int64 = try displaced(v_value3, 0)
                let v_arrayidx5: Int64 = try displaced(v_blocksizes4, 0)
                let v_value20: Int64 = try load(v_arrayidx5, Int64.self)
                let v_cmp6: Bool = v_value17 < v_value20
                if v_cmp6 {
                    v_retval_0 = -129
                } else {
                    try port_oggpack_write(v_opb, 1, 8)
                    try port__v_writestring(v_opb, (tableBase + 1026), 6)
                    try port_oggpack_write(v_opb, 0, 32)
                    let v_channels: Int64 = try displaced(v_vi, 4)
                    let v_value30: Int32 = try load(v_channels, Int32.self)
                    let v_conv: Int64 = Int64(truncatingIfNeeded: v_value30)
                    try port_oggpack_write(v_opb, v_conv, 8)
                    let v_rate: Int64 = try displaced(v_vi, 8)
                    let v_value34: Int64 = try load(v_rate, Int64.self)
                    try port_oggpack_write(v_opb, v_value34, 32)
                    let v_bitrate_upper: Int64 = try displaced(v_vi, 16)
                    let v_value37: Int64 = try load(v_bitrate_upper, Int64.self)
                    try port_oggpack_write(v_opb, v_value37, 32)
                    let v_bitrate_nominal: Int64 = try displaced(v_vi, 24)
                    let v_value40: Int64 = try load(v_bitrate_nominal, Int64.self)
                    try port_oggpack_write(v_opb, v_value40, 32)
                    let v_bitrate_lower: Int64 = try displaced(v_vi, 32)
                    let v_value43: Int64 = try load(v_bitrate_lower, Int64.self)
                    try port_oggpack_write(v_opb, v_value43, 32)
                    let v_blocksizes7: Int64 = try displaced(v_value3, 0)
                    let v_arrayidx8: Int64 = try displaced(v_blocksizes7, 0)
                    let v_value47: Int64 = try load(v_arrayidx8, Int64.self)
                    let v_sub: Int64 = v_value47 &- 1
                    let v_conv9: Int32 = Int32(truncatingIfNeeded: v_sub)
                    let v_call: Int32 = try port_ov_ilog(v_conv9)
                    let v_conv10: Int64 = Int64(truncatingIfNeeded: v_call)
                    try port_oggpack_write(v_opb, v_conv10, 4)
                    let v_blocksizes11: Int64 = try displaced(v_value3, 0)
                    let v_arrayidx12: Int64 = try displaced(v_blocksizes11, 8)
                    let v_value56: Int64 = try load(v_arrayidx12, Int64.self)
                    let v_sub13: Int64 = v_value56 &- 1
                    let v_conv14: Int32 = Int32(truncatingIfNeeded: v_sub13)
                    let v_call15: Int32 = try port_ov_ilog(v_conv14)
                    let v_conv16: Int64 = Int64(truncatingIfNeeded: v_call15)
                    try port_oggpack_write(v_opb, v_conv16, 4)
                    try port_oggpack_write(v_opb, 1, 1)
                    v_retval_0 = 0
                }
            }
        } else {
            v_retval_0 = -129
        }
        return v_retval_0
    }

    func port__vorbis_unpack_books(_ v_vi: Int64, _ v_opb: Int64) throws -> Int32 {
        var v_conv14: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc127: Int32 = 0
        var v_inc175: Int32 = 0
        var v_inc247: Int32 = 0
        var v_inc32: Int32 = 0
        var v_inc79: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value3: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value3 = try load(v_codec_setup, Int64.self)
                let v_call: Int64 = try port_oggpack_read(v_opb, 8)
                let v_add: Int64 = v_call &+ 1
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_add)
                let v_books: Int64 = try displaced(v_value3, 32)
                try store(v_books, Int32(v_conv))
                let v_books1: Int64 = try displaced(v_value3, 32)
                let v_value11: Int32 = try load(v_books1, Int32.self)
                let v_cmp: Bool = v_value11 <= 0
                if v_cmp {
                    block = 34
                    continue
                }
                v_i_0 = 0
                block = 1
                continue
            case 1: // for.cond
                let v_books3: Int64 = try displaced(v_value3, 32)
                let v_value21: Int32 = try load(v_books3, Int32.self)
                let v_cmp4: Bool = v_i_0 < v_value21
                if v_cmp4 {
                    block = 2
                    continue
                }
                block = 4
                continue
            case 2: // for.body
                let v_call6: Int64 = try port_vorbis_staticbook_unpack(v_opb)
                let v_book_param: Int64 = try displaced(v_value3, 2856)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                try store(v_arrayidx, Int64(v_call6))
                let v_book_param7: Int64 = try displaced(v_value3, 2856)
                let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx9: Int64 = try displaced(v_book_param7, addOffset(0, scaled(Int64(v_idxprom8), 8)))
                let v_value35: Int64 = try load(v_arrayidx9, Int64.self)
                let v_tobool: Bool = v_value35 != 0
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
                let v_call12: Int64 = try port_oggpack_read(v_opb, 6)
                let v_add13: Int64 = v_call12 &+ 1
                v_conv14 = Int32(truncatingIfNeeded: v_add13)
                let v_cmp15: Bool = v_conv14 <= 0
                if v_cmp15 {
                    block = 34
                    continue
                }
                v_i_1 = 0
                block = 5
                continue
            case 5: // for.cond19
                let v_cmp20: Bool = v_i_1 < v_conv14
                if v_cmp20 {
                    block = 6
                    continue
                }
                block = 8
                continue
            case 6: // for.body22
                let v_call23: Int64 = try port_oggpack_read(v_opb, 16)
                let v_conv24: Int32 = Int32(truncatingIfNeeded: v_call23)
                let v_cmp25: Bool = v_conv24 < 0
                let v_cmp27: Bool = v_conv24 >= 1
                let v_or_cond: Bool = v_cmp25 || v_cmp27
                if v_or_cond {
                    block = 34
                    continue
                }
                block = 7
                continue
            case 7: // for.inc31
                v_inc32 = v_i_1 &+ 1
                v_i_1 = v_inc32
                block = 5
                continue
            case 8: // for.end33
                let v_call34: Int64 = try port_oggpack_read(v_opb, 6)
                let v_add35: Int64 = v_call34 &+ 1
                let v_conv36: Int32 = Int32(truncatingIfNeeded: v_add35)
                let v_floors: Int64 = try displaced(v_value3, 24)
                try store(v_floors, Int32(v_conv36))
                let v_floors37: Int64 = try displaced(v_value3, 24)
                let v_value65: Int32 = try load(v_floors37, Int32.self)
                let v_cmp38: Bool = v_value65 <= 0
                if v_cmp38 {
                    block = 34
                    continue
                }
                v_i_2 = 0
                block = 9
                continue
            case 9: // for.cond42
                let v_floors43: Int64 = try displaced(v_value3, 24)
                let v_value73: Int32 = try load(v_floors43, Int32.self)
                let v_cmp44: Bool = v_i_2 < v_value73
                if v_cmp44 {
                    block = 10
                    continue
                }
                block = 14
                continue
            case 10: // for.body46
                let v_call47: Int64 = try port_oggpack_read(v_opb, 16)
                let v_conv48: Int32 = Int32(truncatingIfNeeded: v_call47)
                let v_floor_type: Int64 = try displaced(v_value3, 1320)
                let v_idxprom49: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx50: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom49), 4)))
                try store(v_arrayidx50, Int32(v_conv48))
                let v_floor_type51: Int64 = try displaced(v_value3, 1320)
                let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx53: Int64 = try displaced(v_floor_type51, addOffset(0, scaled(Int64(v_idxprom52), 4)))
                let v_value87: Int32 = try load(v_arrayidx53, Int32.self)
                let v_cmp54: Bool = v_value87 < 0
                if v_cmp54 {
                    block = 34
                    continue
                }
                block = 11
                continue
            case 11: // lor.lhs.false56
                let v_floor_type57: Int64 = try displaced(v_value3, 1320)
                let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx59: Int64 = try displaced(v_floor_type57, addOffset(0, scaled(Int64(v_idxprom58), 4)))
                let v_value94: Int32 = try load(v_arrayidx59, Int32.self)
                let v_cmp60: Bool = v_value94 >= 2
                if v_cmp60 {
                    block = 34
                    continue
                }
                block = 12
                continue
            case 12: // if.end63
                let v_floor_type64: Int64 = try displaced(v_value3, 1320)
                let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx66: Int64 = try displaced(v_floor_type64, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                let v_value101: Int32 = try load(v_arrayidx66, Int32.self)
                let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_value101)
                let v_arrayidx68: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom67), 8)))
                let v_value104: Int64 = try load(v_arrayidx68, Int64.self)
                let v_unpack: Int64 = try displaced(v_value104, 8)
                let v_value106: Int64 = try load(v_unpack, Int64.self)
                let v_call69: Int64 = try dispatch_Int64_Int64_Int64(v_value106, v_vi, v_opb)
                let v_floor_param: Int64 = try displaced(v_value3, 1576)
                let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx71: Int64 = try displaced(v_floor_param, addOffset(0, scaled(Int64(v_idxprom70), 8)))
                try store(v_arrayidx71, Int64(v_call69))
                let v_floor_param72: Int64 = try displaced(v_value3, 1576)
                let v_idxprom73: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx74: Int64 = try displaced(v_floor_param72, addOffset(0, scaled(Int64(v_idxprom73), 8)))
                let v_value115: Int64 = try load(v_arrayidx74, Int64.self)
                let v_tobool75: Bool = v_value115 != 0
                if v_tobool75 {
                    block = 13
                    continue
                }
                block = 34
                continue
            case 13: // for.inc78
                v_inc79 = v_i_2 &+ 1
                v_i_2 = v_inc79
                block = 9
                continue
            case 14: // for.end80
                let v_call81: Int64 = try port_oggpack_read(v_opb, 6)
                let v_add82: Int64 = v_call81 &+ 1
                let v_conv83: Int32 = Int32(truncatingIfNeeded: v_add82)
                let v_residues: Int64 = try displaced(v_value3, 28)
                try store(v_residues, Int32(v_conv83))
                let v_residues84: Int64 = try displaced(v_value3, 28)
                let v_value125: Int32 = try load(v_residues84, Int32.self)
                let v_cmp85: Bool = v_value125 <= 0
                if v_cmp85 {
                    block = 34
                    continue
                }
                v_i_3 = 0
                block = 15
                continue
            case 15: // for.cond89
                let v_residues90: Int64 = try displaced(v_value3, 28)
                let v_value133: Int32 = try load(v_residues90, Int32.self)
                let v_cmp91: Bool = v_i_3 < v_value133
                if v_cmp91 {
                    block = 16
                    continue
                }
                block = 20
                continue
            case 16: // for.body93
                let v_call94: Int64 = try port_oggpack_read(v_opb, 16)
                let v_conv95: Int32 = Int32(truncatingIfNeeded: v_call94)
                let v_residue_type: Int64 = try displaced(v_value3, 2088)
                let v_idxprom96: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx97: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom96), 4)))
                try store(v_arrayidx97, Int32(v_conv95))
                let v_residue_type98: Int64 = try displaced(v_value3, 2088)
                let v_idxprom99: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx100: Int64 = try displaced(v_residue_type98, addOffset(0, scaled(Int64(v_idxprom99), 4)))
                let v_value147: Int32 = try load(v_arrayidx100, Int32.self)
                let v_cmp101: Bool = v_value147 < 0
                if v_cmp101 {
                    block = 34
                    continue
                }
                block = 17
                continue
            case 17: // lor.lhs.false103
                let v_residue_type104: Int64 = try displaced(v_value3, 2088)
                let v_idxprom105: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx106: Int64 = try displaced(v_residue_type104, addOffset(0, scaled(Int64(v_idxprom105), 4)))
                let v_value154: Int32 = try load(v_arrayidx106, Int32.self)
                let v_cmp107: Bool = v_value154 >= 3
                if v_cmp107 {
                    block = 34
                    continue
                }
                block = 18
                continue
            case 18: // if.end110
                let v_residue_type111: Int64 = try displaced(v_value3, 2088)
                let v_idxprom112: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx113: Int64 = try displaced(v_residue_type111, addOffset(0, scaled(Int64(v_idxprom112), 4)))
                let v_value161: Int32 = try load(v_arrayidx113, Int32.self)
                let v_idxprom114: Int64 = Int64(truncatingIfNeeded: v_value161)
                let v_arrayidx115: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom114), 8)))
                let v_value164: Int64 = try load(v_arrayidx115, Int64.self)
                let v_unpack116: Int64 = try displaced(v_value164, 8)
                let v_value166: Int64 = try load(v_unpack116, Int64.self)
                let v_call117: Int64 = try dispatch_Int64_Int64_Int64(v_value166, v_vi, v_opb)
                let v_residue_param: Int64 = try displaced(v_value3, 2344)
                let v_idxprom118: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx119: Int64 = try displaced(v_residue_param, addOffset(0, scaled(Int64(v_idxprom118), 8)))
                try store(v_arrayidx119, Int64(v_call117))
                let v_residue_param120: Int64 = try displaced(v_value3, 2344)
                let v_idxprom121: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx122: Int64 = try displaced(v_residue_param120, addOffset(0, scaled(Int64(v_idxprom121), 8)))
                let v_value175: Int64 = try load(v_arrayidx122, Int64.self)
                let v_tobool123: Bool = v_value175 != 0
                if v_tobool123 {
                    block = 19
                    continue
                }
                block = 34
                continue
            case 19: // for.inc126
                v_inc127 = v_i_3 &+ 1
                v_i_3 = v_inc127
                block = 15
                continue
            case 20: // for.end128
                let v_call129: Int64 = try port_oggpack_read(v_opb, 6)
                let v_add130: Int64 = v_call129 &+ 1
                let v_conv131: Int32 = Int32(truncatingIfNeeded: v_add130)
                let v_maps: Int64 = try displaced(v_value3, 20)
                try store(v_maps, Int32(v_conv131))
                let v_maps132: Int64 = try displaced(v_value3, 20)
                let v_value185: Int32 = try load(v_maps132, Int32.self)
                let v_cmp133: Bool = v_value185 <= 0
                if v_cmp133 {
                    block = 34
                    continue
                }
                v_i_4 = 0
                block = 21
                continue
            case 21: // for.cond137
                let v_maps138: Int64 = try displaced(v_value3, 20)
                let v_value193: Int32 = try load(v_maps138, Int32.self)
                let v_cmp139: Bool = v_i_4 < v_value193
                if v_cmp139 {
                    block = 22
                    continue
                }
                block = 26
                continue
            case 22: // for.body141
                let v_call142: Int64 = try port_oggpack_read(v_opb, 16)
                let v_conv143: Int32 = Int32(truncatingIfNeeded: v_call142)
                let v_map_type: Int64 = try displaced(v_value3, 552)
                let v_idxprom144: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx145: Int64 = try displaced(v_map_type, addOffset(0, scaled(Int64(v_idxprom144), 4)))
                try store(v_arrayidx145, Int32(v_conv143))
                let v_map_type146: Int64 = try displaced(v_value3, 552)
                let v_idxprom147: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx148: Int64 = try displaced(v_map_type146, addOffset(0, scaled(Int64(v_idxprom147), 4)))
                let v_value207: Int32 = try load(v_arrayidx148, Int32.self)
                let v_cmp149: Bool = v_value207 < 0
                if v_cmp149 {
                    block = 34
                    continue
                }
                block = 23
                continue
            case 23: // lor.lhs.false151
                let v_map_type152: Int64 = try displaced(v_value3, 552)
                let v_idxprom153: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx154: Int64 = try displaced(v_map_type152, addOffset(0, scaled(Int64(v_idxprom153), 4)))
                let v_value214: Int32 = try load(v_arrayidx154, Int32.self)
                let v_cmp155: Bool = v_value214 >= 1
                if v_cmp155 {
                    block = 34
                    continue
                }
                block = 24
                continue
            case 24: // if.end158
                let v_map_type159: Int64 = try displaced(v_value3, 552)
                let v_idxprom160: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx161: Int64 = try displaced(v_map_type159, addOffset(0, scaled(Int64(v_idxprom160), 4)))
                let v_value221: Int32 = try load(v_arrayidx161, Int32.self)
                let v_idxprom162: Int64 = Int64(truncatingIfNeeded: v_value221)
                let v_arrayidx163: Int64 = try displaced((tableBase + 25944), addOffset(0, scaled(Int64(v_idxprom162), 8)))
                let v_value224: Int64 = try load(v_arrayidx163, Int64.self)
                let v_unpack164: Int64 = try displaced(v_value224, 8)
                let v_value226: Int64 = try load(v_unpack164, Int64.self)
                let v_call165: Int64 = try dispatch_Int64_Int64_Int64(v_value226, v_vi, v_opb)
                let v_map_param: Int64 = try displaced(v_value3, 808)
                let v_idxprom166: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx167: Int64 = try displaced(v_map_param, addOffset(0, scaled(Int64(v_idxprom166), 8)))
                try store(v_arrayidx167, Int64(v_call165))
                let v_map_param168: Int64 = try displaced(v_value3, 808)
                let v_idxprom169: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx170: Int64 = try displaced(v_map_param168, addOffset(0, scaled(Int64(v_idxprom169), 8)))
                let v_value235: Int64 = try load(v_arrayidx170, Int64.self)
                let v_tobool171: Bool = v_value235 != 0
                if v_tobool171 {
                    block = 25
                    continue
                }
                block = 34
                continue
            case 25: // for.inc174
                v_inc175 = v_i_4 &+ 1
                v_i_4 = v_inc175
                block = 21
                continue
            case 26: // for.end176
                let v_call177: Int64 = try port_oggpack_read(v_opb, 6)
                let v_add178: Int64 = v_call177 &+ 1
                let v_conv179: Int32 = Int32(truncatingIfNeeded: v_add178)
                let v_modes: Int64 = try displaced(v_value3, 16)
                try store(v_modes, Int32(v_conv179))
                let v_modes180: Int64 = try displaced(v_value3, 16)
                let v_value245: Int32 = try load(v_modes180, Int32.self)
                let v_cmp181: Bool = v_value245 <= 0
                if v_cmp181 {
                    block = 34
                    continue
                }
                v_i_5 = 0
                block = 27
                continue
            case 27: // for.cond185
                let v_modes186: Int64 = try displaced(v_value3, 16)
                let v_value253: Int32 = try load(v_modes186, Int32.self)
                let v_cmp187: Bool = v_i_5 < v_value253
                if v_cmp187 {
                    block = 28
                    continue
                }
                block = 33
                continue
            case 28: // for.body189
                let v_call190: Int64 = try port_calloc(1, 16)
                let v_mode_param: Int64 = try displaced(v_value3, 40)
                let v_idxprom191: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx192: Int64 = try displaced(v_mode_param, addOffset(0, scaled(Int64(v_idxprom191), 8)))
                try store(v_arrayidx192, Int64(v_call190))
                let v_call193: Int64 = try port_oggpack_read(v_opb, 1)
                let v_conv194: Int32 = Int32(truncatingIfNeeded: v_call193)
                let v_mode_param195: Int64 = try displaced(v_value3, 40)
                let v_idxprom196: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx197: Int64 = try displaced(v_mode_param195, addOffset(0, scaled(Int64(v_idxprom196), 8)))
                let v_value269: Int64 = try load(v_arrayidx197, Int64.self)
                let v_blockflag: Int64 = try displaced(v_value269, 0)
                try store(v_blockflag, Int32(v_conv194))
                let v_call198: Int64 = try port_oggpack_read(v_opb, 16)
                let v_conv199: Int32 = Int32(truncatingIfNeeded: v_call198)
                let v_mode_param200: Int64 = try displaced(v_value3, 40)
                let v_idxprom201: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx202: Int64 = try displaced(v_mode_param200, addOffset(0, scaled(Int64(v_idxprom201), 8)))
                let v_value277: Int64 = try load(v_arrayidx202, Int64.self)
                let v_windowtype: Int64 = try displaced(v_value277, 4)
                try store(v_windowtype, Int32(v_conv199))
                let v_call203: Int64 = try port_oggpack_read(v_opb, 16)
                let v_conv204: Int32 = Int32(truncatingIfNeeded: v_call203)
                let v_mode_param205: Int64 = try displaced(v_value3, 40)
                let v_idxprom206: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx207: Int64 = try displaced(v_mode_param205, addOffset(0, scaled(Int64(v_idxprom206), 8)))
                let v_value285: Int64 = try load(v_arrayidx207, Int64.self)
                let v_transformtype: Int64 = try displaced(v_value285, 8)
                try store(v_transformtype, Int32(v_conv204))
                let v_call208: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv209: Int32 = Int32(truncatingIfNeeded: v_call208)
                let v_mode_param210: Int64 = try displaced(v_value3, 40)
                let v_idxprom211: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx212: Int64 = try displaced(v_mode_param210, addOffset(0, scaled(Int64(v_idxprom211), 8)))
                let v_value293: Int64 = try load(v_arrayidx212, Int64.self)
                let v_mapping: Int64 = try displaced(v_value293, 12)
                try store(v_mapping, Int32(v_conv209))
                let v_mode_param213: Int64 = try displaced(v_value3, 40)
                let v_idxprom214: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx215: Int64 = try displaced(v_mode_param213, addOffset(0, scaled(Int64(v_idxprom214), 8)))
                let v_value299: Int64 = try load(v_arrayidx215, Int64.self)
                let v_windowtype216: Int64 = try displaced(v_value299, 4)
                let v_value301: Int32 = try load(v_windowtype216, Int32.self)
                let v_cmp217: Bool = v_value301 >= 1
                if v_cmp217 {
                    block = 34
                    continue
                }
                block = 29
                continue
            case 29: // if.end220
                let v_mode_param221: Int64 = try displaced(v_value3, 40)
                let v_idxprom222: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx223: Int64 = try displaced(v_mode_param221, addOffset(0, scaled(Int64(v_idxprom222), 8)))
                let v_value308: Int64 = try load(v_arrayidx223, Int64.self)
                let v_transformtype224: Int64 = try displaced(v_value308, 8)
                let v_value310: Int32 = try load(v_transformtype224, Int32.self)
                let v_cmp225: Bool = v_value310 >= 1
                if v_cmp225 {
                    block = 34
                    continue
                }
                block = 30
                continue
            case 30: // if.end228
                let v_mode_param229: Int64 = try displaced(v_value3, 40)
                let v_idxprom230: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx231: Int64 = try displaced(v_mode_param229, addOffset(0, scaled(Int64(v_idxprom230), 8)))
                let v_value317: Int64 = try load(v_arrayidx231, Int64.self)
                let v_mapping232: Int64 = try displaced(v_value317, 12)
                let v_value319: Int32 = try load(v_mapping232, Int32.self)
                let v_maps233: Int64 = try displaced(v_value3, 20)
                let v_value321: Int32 = try load(v_maps233, Int32.self)
                let v_cmp234: Bool = v_value319 >= v_value321
                if v_cmp234 {
                    block = 34
                    continue
                }
                block = 31
                continue
            case 31: // if.end237
                let v_mode_param238: Int64 = try displaced(v_value3, 40)
                let v_idxprom239: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx240: Int64 = try displaced(v_mode_param238, addOffset(0, scaled(Int64(v_idxprom239), 8)))
                let v_value328: Int64 = try load(v_arrayidx240, Int64.self)
                let v_mapping241: Int64 = try displaced(v_value328, 12)
                let v_value330: Int32 = try load(v_mapping241, Int32.self)
                let v_cmp242: Bool = v_value330 < 0
                if v_cmp242 {
                    block = 34
                    continue
                }
                block = 32
                continue
            case 32: // for.inc246
                v_inc247 = v_i_5 &+ 1
                v_i_5 = v_inc247
                block = 27
                continue
            case 33: // for.end248
                let v_call249: Int64 = try port_oggpack_read(v_opb, 1)
                let v_cmp250: Bool = v_call249 != 1
                if v_cmp250 {
                    block = 34
                    continue
                }
                v_retval_0 = 0
                block = 35
                continue
            case 34: // err_out
                try port_vorbis_info_clear(v_vi)
                v_retval_0 = -133
                block = 35
                continue
            case 35: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__vorbis_unpack_comment(_ v_vc: Int64, _ v_opb: Int64) throws -> Int32 {
        var v_conv: Int32 = 0
        var v_conv11: Int32 = 0
        var v_conv36: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_call: Int64 = try port_oggpack_read(v_opb, 32)
                v_conv = Int32(truncatingIfNeeded: v_call)
                let v_cmp: Bool = v_conv < 0
                if v_cmp {
                    block = 10
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_conv2: Int64 = Int64(truncatingIfNeeded: v_conv)
                let v_storage: Int64 = try displaced(v_opb, 32)
                let v_value12: Int64 = try load(v_storage, Int64.self)
                let v_sub: Int64 = v_value12 &- 8
                let v_cmp3: Bool = v_conv2 > v_sub
                if v_cmp3 {
                    block = 10
                    continue
                }
                block = 2
                continue
            case 2: // if.end6
                let v_add: Int32 = v_conv &+ 1
                let v_conv7: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_call8: Int64 = try port_calloc(v_conv7, 1)
                let v_vendor: Int64 = try displaced(v_vc, 24)
                try store(v_vendor, Int64(v_call8))
                let v_vendor9: Int64 = try displaced(v_vc, 24)
                let v_value24: Int64 = try load(v_vendor9, Int64.self)
                try port__v_readstring(v_opb, v_value24, v_conv)
                let v_call10: Int64 = try port_oggpack_read(v_opb, 32)
                v_conv11 = Int32(truncatingIfNeeded: v_call10)
                let v_cmp12: Bool = v_conv11 < 0
                if v_cmp12 {
                    block = 10
                    continue
                }
                block = 3
                continue
            case 3: // if.end15
                let v_conv16: Int64 = Int64(truncatingIfNeeded: v_conv11)
                let v_storage17: Int64 = try displaced(v_opb, 32)
                let v_value34: Int64 = try load(v_storage17, Int64.self)
                let v_call18: Int64 = try port_oggpack_bytes(v_opb)
                let v_sub19: Int64 = v_value34 &- v_call18
                let v_shr: Int64 = v_sub19 >> 2
                let v_cmp20: Bool = v_conv16 > v_shr
                if v_cmp20 {
                    block = 10
                    continue
                }
                block = 4
                continue
            case 4: // if.end23
                let v_comments: Int64 = try displaced(v_vc, 16)
                try store(v_comments, Int32(v_conv11))
                let v_comments24: Int64 = try displaced(v_vc, 16)
                let v_value45: Int32 = try load(v_comments24, Int32.self)
                let v_add25: Int32 = v_value45 &+ 1
                let v_conv26: Int64 = Int64(truncatingIfNeeded: v_add25)
                let v_call27: Int64 = try port_calloc(v_conv26, 8)
                let v_user_comments: Int64 = try displaced(v_vc, 0)
                try store(v_user_comments, Int64(v_call27))
                let v_comments28: Int64 = try displaced(v_vc, 16)
                let v_value52: Int32 = try load(v_comments28, Int32.self)
                let v_add29: Int32 = v_value52 &+ 1
                let v_conv30: Int64 = Int64(truncatingIfNeeded: v_add29)
                let v_call31: Int64 = try port_calloc(v_conv30, 4)
                let v_comment_lengths: Int64 = try displaced(v_vc, 8)
                try store(v_comment_lengths, Int64(v_call31))
                v_i_0 = 0
                block = 5
                continue
            case 5: // for.cond
                let v_comments32: Int64 = try displaced(v_vc, 16)
                let v_value64: Int32 = try load(v_comments32, Int32.self)
                let v_cmp33: Bool = v_i_0 < v_value64
                if v_cmp33 {
                    block = 6
                    continue
                }
                block = 9
                continue
            case 6: // for.body
                let v_call35: Int64 = try port_oggpack_read(v_opb, 32)
                v_conv36 = Int32(truncatingIfNeeded: v_call35)
                let v_cmp37: Bool = v_conv36 < 0
                if v_cmp37 {
                    block = 10
                    continue
                }
                block = 7
                continue
            case 7: // if.end40
                let v_conv41: Int64 = Int64(truncatingIfNeeded: v_conv36)
                let v_storage42: Int64 = try displaced(v_opb, 32)
                let v_value76: Int64 = try load(v_storage42, Int64.self)
                let v_call43: Int64 = try port_oggpack_bytes(v_opb)
                let v_sub44: Int64 = v_value76 &- v_call43
                let v_cmp45: Bool = v_conv41 > v_sub44
                if v_cmp45 {
                    block = 10
                    continue
                }
                block = 8
                continue
            case 8: // if.end48
                let v_comment_lengths49: Int64 = try displaced(v_vc, 8)
                let v_value82: Int64 = try load(v_comment_lengths49, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_value82, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx, Int32(v_conv36))
                let v_add50: Int32 = v_conv36 &+ 1
                let v_conv51: Int64 = Int64(truncatingIfNeeded: v_add50)
                let v_call52: Int64 = try port_calloc(v_conv51, 1)
                let v_user_comments53: Int64 = try displaced(v_vc, 0)
                let v_value90: Int64 = try load(v_user_comments53, Int64.self)
                let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx55: Int64 = try displaced(v_value90, addOffset(0, scaled(Int64(v_idxprom54), 8)))
                try store(v_arrayidx55, Int64(v_call52))
                let v_user_comments56: Int64 = try displaced(v_vc, 0)
                let v_value95: Int64 = try load(v_user_comments56, Int64.self)
                let v_idxprom57: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx58: Int64 = try displaced(v_value95, addOffset(0, scaled(Int64(v_idxprom57), 8)))
                let v_value98: Int64 = try load(v_arrayidx58, Int64.self)
                try port__v_readstring(v_opb, v_value98, v_conv36)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 5
                continue
            case 9: // for.end
                let v_call59: Int64 = try port_oggpack_read(v_opb, 1)
                let v_cmp60: Bool = v_call59 != 1
                if v_cmp60 {
                    block = 10
                    continue
                }
                v_retval_0 = 0
                block = 11
                continue
            case 10: // err_out
                try port_vorbis_comment_clear(v_vc)
                v_retval_0 = -133
                block = 11
                continue
            case 11: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__vorbis_unpack_info(_ v_vi: Int64, _ v_opb: Int64) throws -> Int32 {
        var v_conv18: Int32 = 0
        var v_conv25: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value3: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value3 = try load(v_codec_setup, Int64.self)
                let v_tobool: Bool = v_value3 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_retval_0 = -129
                block = 11
                continue
            case 1: // if.end
                let v_call: Int64 = try port_oggpack_read(v_opb, 32)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_call)
                let v_version: Int64 = try displaced(v_vi, 0)
                try store(v_version, Int32(v_conv))
                let v_version1: Int64 = try displaced(v_vi, 0)
                let v_value15: Int32 = try load(v_version1, Int32.self)
                let v_cmp: Bool = v_value15 != 0
                if v_cmp {
                    v_retval_0 = -134
                    block = 11
                    continue
                }
                block = 2
                continue
            case 2: // if.end4
                let v_call5: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv6: Int32 = Int32(truncatingIfNeeded: v_call5)
                let v_channels: Int64 = try displaced(v_vi, 4)
                try store(v_channels, Int32(v_conv6))
                let v_call7: Int64 = try port_oggpack_read(v_opb, 32)
                let v_rate: Int64 = try displaced(v_vi, 8)
                try store(v_rate, Int64(v_call7))
                let v_call8: Int64 = try port_oggpack_read(v_opb, 32)
                let v_conv9: Int32 = Int32(truncatingIfNeeded: v_call8)
                let v_conv10: Int64 = Int64(truncatingIfNeeded: v_conv9)
                let v_bitrate_upper: Int64 = try displaced(v_vi, 16)
                try store(v_bitrate_upper, Int64(v_conv10))
                let v_call11: Int64 = try port_oggpack_read(v_opb, 32)
                let v_conv12: Int32 = Int32(truncatingIfNeeded: v_call11)
                let v_conv13: Int64 = Int64(truncatingIfNeeded: v_conv12)
                let v_bitrate_nominal: Int64 = try displaced(v_vi, 24)
                try store(v_bitrate_nominal, Int64(v_conv13))
                let v_call14: Int64 = try port_oggpack_read(v_opb, 32)
                let v_conv15: Int32 = Int32(truncatingIfNeeded: v_call14)
                let v_conv16: Int64 = Int64(truncatingIfNeeded: v_conv15)
                let v_bitrate_lower: Int64 = try displaced(v_vi, 32)
                try store(v_bitrate_lower, Int64(v_conv16))
                let v_call17: Int64 = try port_oggpack_read(v_opb, 4)
                v_conv18 = Int32(truncatingIfNeeded: v_call17)
                let v_cmp19: Bool = v_conv18 < 0
                if v_cmp19 {
                    block = 10
                    continue
                }
                block = 3
                continue
            case 3: // if.end22
                let v_shl: Int32 = 1 << v_conv18
                let v_conv23: Int64 = Int64(truncatingIfNeeded: v_shl)
                let v_blocksizes: Int64 = try displaced(v_value3, 0)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, 0)
                try store(v_arrayidx, Int64(v_conv23))
                let v_call24: Int64 = try port_oggpack_read(v_opb, 4)
                v_conv25 = Int32(truncatingIfNeeded: v_call24)
                let v_cmp26: Bool = v_conv25 < 0
                if v_cmp26 {
                    block = 10
                    continue
                }
                block = 4
                continue
            case 4: // if.end29
                let v_shl30: Int32 = 1 << v_conv25
                let v_conv31: Int64 = Int64(truncatingIfNeeded: v_shl30)
                let v_blocksizes32: Int64 = try displaced(v_value3, 0)
                let v_arrayidx33: Int64 = try displaced(v_blocksizes32, 8)
                try store(v_arrayidx33, Int64(v_conv31))
                let v_rate34: Int64 = try displaced(v_vi, 8)
                let v_value63: Int64 = try load(v_rate34, Int64.self)
                let v_cmp35: Bool = v_value63 < 1
                if v_cmp35 {
                    block = 10
                    continue
                }
                block = 5
                continue
            case 5: // if.end38
                let v_channels39: Int64 = try displaced(v_vi, 4)
                let v_value68: Int32 = try load(v_channels39, Int32.self)
                let v_cmp40: Bool = v_value68 < 1
                if v_cmp40 {
                    block = 10
                    continue
                }
                block = 6
                continue
            case 6: // if.end43
                let v_blocksizes44: Int64 = try displaced(v_value3, 0)
                let v_arrayidx45: Int64 = try displaced(v_blocksizes44, 0)
                let v_value74: Int64 = try load(v_arrayidx45, Int64.self)
                let v_cmp46: Bool = v_value74 < 64
                if v_cmp46 {
                    block = 10
                    continue
                }
                block = 7
                continue
            case 7: // if.end49
                let v_blocksizes50: Int64 = try displaced(v_value3, 0)
                let v_arrayidx51: Int64 = try displaced(v_blocksizes50, 8)
                let v_value80: Int64 = try load(v_arrayidx51, Int64.self)
                let v_blocksizes52: Int64 = try displaced(v_value3, 0)
                let v_arrayidx53: Int64 = try displaced(v_blocksizes52, 0)
                let v_value83: Int64 = try load(v_arrayidx53, Int64.self)
                let v_cmp54: Bool = v_value80 < v_value83
                if v_cmp54 {
                    block = 10
                    continue
                }
                block = 8
                continue
            case 8: // if.end57
                let v_blocksizes58: Int64 = try displaced(v_value3, 0)
                let v_arrayidx59: Int64 = try displaced(v_blocksizes58, 8)
                let v_value89: Int64 = try load(v_arrayidx59, Int64.self)
                let v_cmp60: Bool = v_value89 > 8192
                if v_cmp60 {
                    block = 10
                    continue
                }
                block = 9
                continue
            case 9: // if.end63
                let v_call64: Int64 = try port_oggpack_read(v_opb, 1)
                let v_cmp65: Bool = v_call64 != 1
                if v_cmp65 {
                    block = 10
                    continue
                }
                v_retval_0 = 0
                block = 11
                continue
            case 10: // err_out
                try port_vorbis_info_clear(v_vi)
                v_retval_0 = -133
                block = 11
                continue
            case 11: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_tagcompare(_ v_s1: Int64, _ v_s2: Int64, _ v_n: Int32) throws -> Int32 {
        var v_c_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int32 = 0
        v_c_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_c_0 < v_n
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_c_0)
                let v_arrayidx: Int64 = try displaced(v_s1, addOffset(0, scaled(Int64(v_idxprom), 1)))
                let v_value15: Int8 = try load(v_arrayidx, Int8.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value15)
                let v_call: Int32 = try port__v_toupper(v_conv)
                let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_c_0)
                let v_arrayidx2: Int64 = try displaced(v_s2, addOffset(0, scaled(Int64(v_idxprom1), 1)))
                let v_value21: Int8 = try load(v_arrayidx2, Int8.self)
                let v_conv3: Int32 = Int32(truncatingIfNeeded: v_value21)
                let v_call4: Int32 = try port__v_toupper(v_conv3)
                let v_cmp5: Bool = v_call != v_call4
                if v_cmp5 {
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

    @_spi(Port) public func port_vorbis_analysis_headerout(_ v_v: Int64, _ v_vc: Int64, _ v_op: Int64, _ v_op_comm: Int64, _ v_op_code: Int64) throws -> Int32 {
        var v_b_0: Int64 = 0
        var v_opb: Int64 = 0
        var v_ret_0: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value7: Int64 = 0
        var v_value9: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_opb = try allocate(scaled(Int64(1), 40))
                stack.append(v_opb)
                let v_vi1: Int64 = try displaced(v_v, 8)
                v_value7 = try load(v_vi1, Int64.self)
                let v_backend_state: Int64 = try displaced(v_v, 136)
                v_value9 = try load(v_backend_state, Int64.self)
                let v_tobool: Bool = v_value9 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                (v_ret_0, v_b_0) = (-129, 0)
                block = 13
                continue
            case 1: // lor.lhs.false
                let v_channels: Int64 = try displaced(v_value7, 4)
                let v_value16: Int32 = try load(v_channels, Int32.self)
                let v_cmp: Bool = v_value16 <= 0
                if v_cmp {
                    (v_ret_0, v_b_0) = (-129, 0)
                    block = 13
                    continue
                }
                block = 2
                continue
            case 2: // lor.lhs.false2
                let v_channels3: Int64 = try displaced(v_value7, 4)
                let v_value21: Int32 = try load(v_channels3, Int32.self)
                let v_cmp4: Bool = v_value21 > 256
                if v_cmp4 {
                    (v_ret_0, v_b_0) = (-129, 0)
                    block = 13
                    continue
                }
                block = 3
                continue
            case 3: // if.end
                try port_oggpack_writeinit(v_opb)
                let v_call: Int32 = try port__vorbis_pack_info(v_opb, v_value7)
                let v_tobool5: Bool = v_call != 0
                if v_tobool5 {
                    (v_ret_0, v_b_0) = (-130, v_value9)
                    block = 13
                    continue
                }
                block = 4
                continue
            case 4: // if.end7
                let v_header: Int64 = try displaced(v_value9, 120)
                let v_value33: Int64 = try load(v_header, Int64.self)
                let v_tobool8: Bool = v_value33 != 0
                if v_tobool8 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // if.then9
                let v_header10: Int64 = try displaced(v_value9, 120)
                let v_value39: Int64 = try load(v_header10, Int64.self)
                try port_free(v_value39)
                block = 6
                continue
            case 6: // if.end11
                let v_call12: Int64 = try port_oggpack_bytes(v_opb)
                let v_call13: Int64 = try port_malloc(v_call12)
                let v_header14: Int64 = try displaced(v_value9, 120)
                try store(v_header14, Int64(v_call13))
                let v_header15: Int64 = try displaced(v_value9, 120)
                let v_value50: Int64 = try load(v_header15, Int64.self)
                let v_value52: Int64 = try port_oggpack_get_buffer(v_opb)
                let v_call16: Int64 = try port_oggpack_bytes(v_opb)
                try port_llvm_memcpy_p0_p0_i64(v_value50, v_value52, v_call16, false)
                let v_header17: Int64 = try displaced(v_value9, 120)
                let v_value57: Int64 = try load(v_header17, Int64.self)
                let v_packet: Int64 = try displaced(v_op, 0)
                try store(v_packet, Int64(v_value57))
                let v_call18: Int64 = try port_oggpack_bytes(v_opb)
                let v_bytes: Int64 = try displaced(v_op, 8)
                try store(v_bytes, Int64(v_call18))
                let v_b_o_s: Int64 = try displaced(v_op, 16)
                try store(v_b_o_s, Int64(1))
                let v_e_o_s: Int64 = try displaced(v_op, 24)
                try store(v_e_o_s, Int64(0))
                let v_granulepos: Int64 = try displaced(v_op, 32)
                try store(v_granulepos, Int64(0))
                let v_packetno: Int64 = try displaced(v_op, 40)
                try store(v_packetno, Int64(0))
                try port_oggpack_reset(v_opb)
                let v_call19: Int32 = try port__vorbis_pack_comment(v_opb, v_vc)
                let v_tobool20: Bool = v_call19 != 0
                if v_tobool20 {
                    (v_ret_0, v_b_0) = (-130, v_value9)
                    block = 13
                    continue
                }
                block = 7
                continue
            case 7: // if.end22
                let v_header1: Int64 = try displaced(v_value9, 128)
                let v_value79: Int64 = try load(v_header1, Int64.self)
                let v_tobool23: Bool = v_value79 != 0
                if v_tobool23 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // if.then24
                let v_header125: Int64 = try displaced(v_value9, 128)
                let v_value85: Int64 = try load(v_header125, Int64.self)
                try port_free(v_value85)
                block = 9
                continue
            case 9: // if.end26
                let v_call27: Int64 = try port_oggpack_bytes(v_opb)
                let v_call28: Int64 = try port_malloc(v_call27)
                let v_header129: Int64 = try displaced(v_value9, 128)
                try store(v_header129, Int64(v_call28))
                let v_header130: Int64 = try displaced(v_value9, 128)
                let v_value93: Int64 = try load(v_header130, Int64.self)
                let v_value95: Int64 = try port_oggpack_get_buffer(v_opb)
                let v_call32: Int64 = try port_oggpack_bytes(v_opb)
                try port_llvm_memcpy_p0_p0_i64(v_value93, v_value95, v_call32, false)
                let v_header133: Int64 = try displaced(v_value9, 128)
                let v_value99: Int64 = try load(v_header133, Int64.self)
                let v_packet34: Int64 = try displaced(v_op_comm, 0)
                try store(v_packet34, Int64(v_value99))
                let v_call35: Int64 = try port_oggpack_bytes(v_opb)
                let v_bytes36: Int64 = try displaced(v_op_comm, 8)
                try store(v_bytes36, Int64(v_call35))
                let v_b_o_s37: Int64 = try displaced(v_op_comm, 16)
                try store(v_b_o_s37, Int64(0))
                let v_e_o_s38: Int64 = try displaced(v_op_comm, 24)
                try store(v_e_o_s38, Int64(0))
                let v_granulepos39: Int64 = try displaced(v_op_comm, 32)
                try store(v_granulepos39, Int64(0))
                let v_packetno40: Int64 = try displaced(v_op_comm, 40)
                try store(v_packetno40, Int64(1))
                try port_oggpack_reset(v_opb)
                let v_call41: Int32 = try port__vorbis_pack_books(v_opb, v_value7)
                let v_tobool42: Bool = v_call41 != 0
                if v_tobool42 {
                    (v_ret_0, v_b_0) = (-130, v_value9)
                    block = 13
                    continue
                }
                block = 10
                continue
            case 10: // if.end44
                let v_header2: Int64 = try displaced(v_value9, 136)
                let v_value120: Int64 = try load(v_header2, Int64.self)
                let v_tobool45: Bool = v_value120 != 0
                if v_tobool45 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // if.then46
                let v_header247: Int64 = try displaced(v_value9, 136)
                let v_value126: Int64 = try load(v_header247, Int64.self)
                try port_free(v_value126)
                block = 12
                continue
            case 12: // if.end48
                let v_call49: Int64 = try port_oggpack_bytes(v_opb)
                let v_call50: Int64 = try port_malloc(v_call49)
                let v_header251: Int64 = try displaced(v_value9, 136)
                try store(v_header251, Int64(v_call50))
                let v_header252: Int64 = try displaced(v_value9, 136)
                let v_value134: Int64 = try load(v_header252, Int64.self)
                let v_value136: Int64 = try port_oggpack_get_buffer(v_opb)
                let v_call54: Int64 = try port_oggpack_bytes(v_opb)
                try port_llvm_memcpy_p0_p0_i64(v_value134, v_value136, v_call54, false)
                let v_header255: Int64 = try displaced(v_value9, 136)
                let v_value140: Int64 = try load(v_header255, Int64.self)
                let v_packet56: Int64 = try displaced(v_op_code, 0)
                try store(v_packet56, Int64(v_value140))
                let v_call57: Int64 = try port_oggpack_bytes(v_opb)
                let v_bytes58: Int64 = try displaced(v_op_code, 8)
                try store(v_bytes58, Int64(v_call57))
                let v_b_o_s59: Int64 = try displaced(v_op_code, 16)
                try store(v_b_o_s59, Int64(0))
                let v_e_o_s60: Int64 = try displaced(v_op_code, 24)
                try store(v_e_o_s60, Int64(0))
                let v_granulepos61: Int64 = try displaced(v_op_code, 32)
                try store(v_granulepos61, Int64(0))
                let v_packetno62: Int64 = try displaced(v_op_code, 40)
                try store(v_packetno62, Int64(2))
                try port_oggpack_writeclear(v_opb)
                v_retval_0 = 0
                block = 23
                continue
            case 13: // err_out
                try port_llvm_memset_p0_i64(v_op, 0, 48, false)
                try port_llvm_memset_p0_i64(v_op_comm, 0, 48, false)
                try port_llvm_memset_p0_i64(v_op_code, 0, 48, false)
                let v_tobool63: Bool = v_b_0 != 0
                if v_tobool63 {
                    block = 14
                    continue
                }
                v_retval_0 = v_ret_0
                block = 23
                continue
            case 14: // if.then64
                let v_channels65: Int64 = try displaced(v_value7, 4)
                let v_value168: Int32 = try load(v_channels65, Int32.self)
                let v_cmp66: Bool = v_value168 > 0
                if v_cmp66 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then67
                try port_oggpack_writeclear(v_opb)
                block = 16
                continue
            case 16: // if.end68
                let v_header69: Int64 = try displaced(v_b_0, 120)
                let v_value176: Int64 = try load(v_header69, Int64.self)
                let v_tobool70: Bool = v_value176 != 0
                if v_tobool70 {
                    block = 17
                    continue
                }
                block = 18
                continue
            case 17: // if.then71
                let v_header72: Int64 = try displaced(v_b_0, 120)
                let v_value182: Int64 = try load(v_header72, Int64.self)
                try port_free(v_value182)
                block = 18
                continue
            case 18: // if.end73
                let v_header174: Int64 = try displaced(v_b_0, 128)
                let v_value186: Int64 = try load(v_header174, Int64.self)
                let v_tobool75: Bool = v_value186 != 0
                if v_tobool75 {
                    block = 19
                    continue
                }
                block = 20
                continue
            case 19: // if.then76
                let v_header177: Int64 = try displaced(v_b_0, 128)
                let v_value192: Int64 = try load(v_header177, Int64.self)
                try port_free(v_value192)
                block = 20
                continue
            case 20: // if.end78
                let v_header279: Int64 = try displaced(v_b_0, 136)
                let v_value196: Int64 = try load(v_header279, Int64.self)
                let v_tobool80: Bool = v_value196 != 0
                if v_tobool80 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // if.then81
                let v_header282: Int64 = try displaced(v_b_0, 136)
                let v_value202: Int64 = try load(v_header282, Int64.self)
                try port_free(v_value202)
                block = 22
                continue
            case 22: // if.end83
                let v_header84: Int64 = try displaced(v_b_0, 120)
                try store(v_header84, Int64(0))
                let v_header185: Int64 = try displaced(v_b_0, 128)
                try store(v_header185, Int64(0))
                let v_header286: Int64 = try displaced(v_b_0, 136)
                try store(v_header286, Int64(0))
                v_retval_0 = v_ret_0
                block = 23
                continue
            case 23: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_comment_add(_ v_vc: Int64, _ v_comment: Int64) throws -> Void {
        let v_user_comments: Int64 = try displaced(v_vc, 0)
        let v_value3: Int64 = try load(v_user_comments, Int64.self)
        let v_comments: Int64 = try displaced(v_vc, 16)
        let v_value5: Int32 = try load(v_comments, Int32.self)
        let v_add: Int32 = v_value5 &+ 2
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_add)
        let v_mul: Int64 = v_conv &* 8
        let v_call: Int64 = try port_realloc(v_value3, v_mul)
        let v_user_comments1: Int64 = try displaced(v_vc, 0)
        try store(v_user_comments1, Int64(v_call))
        let v_comment_lengths: Int64 = try displaced(v_vc, 8)
        let v_value14: Int64 = try load(v_comment_lengths, Int64.self)
        let v_comments2: Int64 = try displaced(v_vc, 16)
        let v_value16: Int32 = try load(v_comments2, Int32.self)
        let v_add3: Int32 = v_value16 &+ 2
        let v_conv4: Int64 = Int64(truncatingIfNeeded: v_add3)
        let v_mul5: Int64 = v_conv4 &* 4
        let v_call6: Int64 = try port_realloc(v_value14, v_mul5)
        let v_comment_lengths7: Int64 = try displaced(v_vc, 8)
        try store(v_comment_lengths7, Int64(v_call6))
        let v_call8: Int64 = try port_strlen(v_comment)
        let v_conv9: Int32 = Int32(truncatingIfNeeded: v_call8)
        let v_comment_lengths10: Int64 = try displaced(v_vc, 8)
        let v_value27: Int64 = try load(v_comment_lengths10, Int64.self)
        let v_comments11: Int64 = try displaced(v_vc, 16)
        let v_value29: Int32 = try load(v_comments11, Int32.self)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_value29)
        let v_arrayidx: Int64 = try displaced(v_value27, addOffset(0, scaled(Int64(v_idxprom), 4)))
        try store(v_arrayidx, Int32(v_conv9))
        let v_comment_lengths12: Int64 = try displaced(v_vc, 8)
        let v_value34: Int64 = try load(v_comment_lengths12, Int64.self)
        let v_comments13: Int64 = try displaced(v_vc, 16)
        let v_value36: Int32 = try load(v_comments13, Int32.self)
        let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_value36)
        let v_arrayidx15: Int64 = try displaced(v_value34, addOffset(0, scaled(Int64(v_idxprom14), 4)))
        let v_value39: Int32 = try load(v_arrayidx15, Int32.self)
        let v_add16: Int32 = v_value39 &+ 1
        let v_conv17: Int64 = Int64(truncatingIfNeeded: v_add16)
        let v_call18: Int64 = try port_malloc(v_conv17)
        let v_user_comments19: Int64 = try displaced(v_vc, 0)
        let v_value45: Int64 = try load(v_user_comments19, Int64.self)
        let v_comments20: Int64 = try displaced(v_vc, 16)
        let v_value47: Int32 = try load(v_comments20, Int32.self)
        let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_value47)
        let v_arrayidx22: Int64 = try displaced(v_value45, addOffset(0, scaled(Int64(v_idxprom21), 8)))
        try store(v_arrayidx22, Int64(v_call18))
        let v_user_comments23: Int64 = try displaced(v_vc, 0)
        let v_value52: Int64 = try load(v_user_comments23, Int64.self)
        let v_comments24: Int64 = try displaced(v_vc, 16)
        let v_value54: Int32 = try load(v_comments24, Int32.self)
        let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_value54)
        let v_arrayidx26: Int64 = try displaced(v_value52, addOffset(0, scaled(Int64(v_idxprom25), 8)))
        let v_value57: Int64 = try load(v_arrayidx26, Int64.self)
        _ = try port_strcpy(v_value57, v_comment)
        let v_comments28: Int64 = try displaced(v_vc, 16)
        let v_value61: Int32 = try load(v_comments28, Int32.self)
        let v_inc: Int32 = v_value61 &+ 1
        try store(v_comments28, Int32(v_inc))
        let v_user_comments29: Int64 = try displaced(v_vc, 0)
        let v_value65: Int64 = try load(v_user_comments29, Int64.self)
        let v_comments30: Int64 = try displaced(v_vc, 16)
        let v_value67: Int32 = try load(v_comments30, Int32.self)
        let v_idxprom31: Int64 = Int64(truncatingIfNeeded: v_value67)
        let v_arrayidx32: Int64 = try displaced(v_value65, addOffset(0, scaled(Int64(v_idxprom31), 8)))
        try store(v_arrayidx32, Int64(0))
        return
    }

    @_spi(Port) public func port_vorbis_comment_add_tag(_ v_vc: Int64, _ v_tag: Int64, _ v_contents: Int64) throws -> Void {
        let v_call: Int64 = try port_strlen(v_tag)
        let v_call1: Int64 = try port_strlen(v_contents)
        let v_add: Int64 = v_call &+ v_call1
        let v_add2: Int64 = v_add &+ 2
        let v_call3: Int64 = try port_malloc(v_add2)
        _ = try port_strcpy(v_call3, v_tag)
        _ = try port_strcat(v_call3, (tableBase + 1024))
        _ = try port_strcat(v_call3, v_contents)
        try port_vorbis_comment_add(v_vc, v_call3)
        try port_free(v_call3)
        return
    }

    @_spi(Port) public func port_vorbis_comment_clear(_ v_vc: Int64) throws -> Void {
        var v_i_0: Int64 = 0
        var v_inc: Int64 = 0
        let v_tobool: Bool = v_vc != 0
        if v_tobool {
            let v_user_comments: Int64 = try displaced(v_vc, 0)
            let v_value7: Int64 = try load(v_user_comments, Int64.self)
            let v_tobool1: Bool = v_value7 != 0
            if v_tobool1 {
                v_i_0 = 0
                loop2: while true {
                    let v_comments: Int64 = try displaced(v_vc, 16)
                    let v_value16: Int32 = try load(v_comments, Int32.self)
                    let v_conv: Int64 = Int64(truncatingIfNeeded: v_value16)
                    let v_cmp: Bool = v_i_0 < v_conv
                    if v_cmp {
                        let v_user_comments4: Int64 = try displaced(v_vc, 0)
                        let v_value23: Int64 = try load(v_user_comments4, Int64.self)
                        let v_arrayidx: Int64 = try displaced(v_value23, addOffset(0, scaled(Int64(v_i_0), 8)))
                        let v_value25: Int64 = try load(v_arrayidx, Int64.self)
                        let v_tobool5: Bool = v_value25 != 0
                        if v_tobool5 {
                            let v_user_comments7: Int64 = try displaced(v_vc, 0)
                            let v_value30: Int64 = try load(v_user_comments7, Int64.self)
                            let v_arrayidx8: Int64 = try displaced(v_value30, addOffset(0, scaled(Int64(v_i_0), 8)))
                            let v_value32: Int64 = try load(v_arrayidx8, Int64.self)
                            try port_free(v_value32)
                        } else {
                        }
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop2
                    } else {
                        break loop2
                    }
                }
                let v_user_comments9: Int64 = try displaced(v_vc, 0)
                let v_value38: Int64 = try load(v_user_comments9, Int64.self)
                try port_free(v_value38)
            } else {
            }
            let v_comment_lengths: Int64 = try displaced(v_vc, 8)
            let v_value42: Int64 = try load(v_comment_lengths, Int64.self)
            let v_tobool11: Bool = v_value42 != 0
            if v_tobool11 {
                let v_comment_lengths13: Int64 = try displaced(v_vc, 8)
                let v_value48: Int64 = try load(v_comment_lengths13, Int64.self)
                try port_free(v_value48)
            } else {
            }
            let v_vendor: Int64 = try displaced(v_vc, 24)
            let v_value52: Int64 = try load(v_vendor, Int64.self)
            let v_tobool15: Bool = v_value52 != 0
            if v_tobool15 {
                let v_vendor17: Int64 = try displaced(v_vc, 24)
                let v_value58: Int64 = try load(v_vendor17, Int64.self)
                try port_free(v_value58)
            } else {
            }
            try port_llvm_memset_p0_i64(v_vc, 0, 32, false)
        } else {
        }
        return
    }

    @_spi(Port) public func port_vorbis_comment_init(_ v_vc: Int64) throws -> Void {
        try port_llvm_memset_p0_i64(v_vc, 0, 32, false)
        return
    }

    @_spi(Port) public func port_vorbis_comment_query(_ v_vc: Int64, _ v_tag: Int64, _ v_count: Int32) throws -> Int64 {
        var v_add_ptr: Int64 = 0
        var v_call3: Int64 = 0
        var v_conv: Int32 = 0
        var v_found_0: Int32 = 0
        var v_found_1: Int32 = 0
        var v_i_0: Int64 = 0
        var v_inc: Int32 = 0
        var v_inc15: Int64 = 0
        var v_retval_0: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_call: Int64 = try port_strlen(v_tag)
                let v_add: Int64 = v_call &+ 1
                v_conv = Int32(truncatingIfNeeded: v_add)
                let v_add1: Int32 = v_conv &+ 1
                let v_conv2: Int64 = Int64(truncatingIfNeeded: v_add1)
                v_call3 = try port_malloc(v_conv2)
                _ = try port_strcpy(v_call3, v_tag)
                _ = try port_strcat(v_call3, (tableBase + 1024))
                (v_found_0, v_i_0) = (0, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_comments: Int64 = try displaced(v_vc, 16)
                let v_value24: Int32 = try load(v_comments, Int32.self)
                let v_conv6: Int64 = Int64(truncatingIfNeeded: v_value24)
                let v_cmp: Bool = v_i_0 < v_conv6
                if v_cmp {
                    block = 2
                    continue
                }
                block = 7
                continue
            case 2: // for.body
                let v_user_comments: Int64 = try displaced(v_vc, 0)
                let v_value31: Int64 = try load(v_user_comments, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value31, addOffset(0, scaled(Int64(v_i_0), 8)))
                let v_value33: Int64 = try load(v_arrayidx, Int64.self)
                let v_call8: Int32 = try port_tagcompare(v_value33, v_call3, v_conv)
                let v_tobool: Bool = v_call8 != 0
                if v_tobool {
                    v_found_1 = v_found_0
                    block = 6
                    continue
                }
                block = 3
                continue
            case 3: // if.then
                let v_cmp9: Bool = v_count == v_found_0
                if v_cmp9 {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // if.then11
                try port_free(v_call3)
                let v_user_comments12: Int64 = try displaced(v_vc, 0)
                let v_value46: Int64 = try load(v_user_comments12, Int64.self)
                let v_arrayidx13: Int64 = try displaced(v_value46, addOffset(0, scaled(Int64(v_i_0), 8)))
                let v_value48: Int64 = try load(v_arrayidx13, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_conv)
                v_add_ptr = try displaced(v_value48, addOffset(0, scaled(Int64(v_idx_ext), 1)))
                v_retval_0 = v_add_ptr
                block = 8
                continue
            case 5: // if.else
                v_inc = v_found_0 &+ 1
                v_found_1 = v_inc
                block = 6
                continue
            case 6: // for.inc
                v_inc15 = v_i_0 &+ 1
                (v_found_0, v_i_0) = (v_found_1, v_inc15)
                block = 1
                continue
            case 7: // for.end
                try port_free(v_call3)
                v_retval_0 = 0
                block = 8
                continue
            case 8: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_comment_query_count(_ v_vc: Int64, _ v_tag: Int64) throws -> Int32 {
        var v_call3: Int64 = 0
        var v_conv: Int32 = 0
        var v_count_0: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc8: Int32 = 0
        var v_spec_select: Int32 = 0
        let v_call: Int64 = try port_strlen(v_tag)
        let v_add: Int64 = v_call &+ 1
        v_conv = Int32(truncatingIfNeeded: v_add)
        let v_add1: Int32 = v_conv &+ 1
        let v_conv2: Int64 = Int64(truncatingIfNeeded: v_add1)
        v_call3 = try port_malloc(v_conv2)
        _ = try port_strcpy(v_call3, v_tag)
        _ = try port_strcat(v_call3, (tableBase + 1024))
        (v_count_0, v_i_0) = (0, 0)
        loop1: while true {
            let v_comments: Int64 = try displaced(v_vc, 16)
            let v_value23: Int32 = try load(v_comments, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value23
            if v_cmp {
                let v_user_comments: Int64 = try displaced(v_vc, 0)
                let v_value28: Int64 = try load(v_user_comments, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_value28, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value31: Int64 = try load(v_arrayidx, Int64.self)
                let v_call7: Int32 = try port_tagcompare(v_value31, v_call3, v_conv)
                let v_tobool: Bool = v_call7 != 0
                let v_inc: Int32 = v_count_0 &+ 1
                v_spec_select = v_tobool ? v_count_0 : v_inc
                v_inc8 = v_i_0 &+ 1
                (v_count_0, v_i_0) = (v_spec_select, v_inc8)
                continue loop1
            } else {
                break loop1
            }
        }
        try port_free(v_call3)
        return v_count_0
    }

    @_spi(Port) public func port_vorbis_commentheader_out(_ v_vc: Int64, _ v_op: Int64) throws -> Int32 {
        var v_opb: Int64 = 0
        var v_retval_0: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_opb = try allocate(scaled(Int64(1), 40))
        stack.append(v_opb)
        try port_oggpack_writeinit(v_opb)
        let v_call: Int32 = try port__vorbis_pack_comment(v_opb, v_vc)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            try port_oggpack_writeclear(v_opb)
            v_retval_0 = -130
        } else {
            let v_call1: Int64 = try port_oggpack_bytes(v_opb)
            let v_call2: Int64 = try port_malloc(v_call1)
            let v_packet: Int64 = try displaced(v_op, 0)
            try store(v_packet, Int64(v_call2))
            let v_packet3: Int64 = try displaced(v_op, 0)
            let v_value23: Int64 = try load(v_packet3, Int64.self)
            let v_value25: Int64 = try port_oggpack_get_buffer(v_opb)
            let v_call4: Int64 = try port_oggpack_bytes(v_opb)
            try port_llvm_memcpy_p0_p0_i64(v_value23, v_value25, v_call4, false)
            let v_call5: Int64 = try port_oggpack_bytes(v_opb)
            let v_bytes: Int64 = try displaced(v_op, 8)
            try store(v_bytes, Int64(v_call5))
            let v_b_o_s: Int64 = try displaced(v_op, 16)
            try store(v_b_o_s, Int64(0))
            let v_e_o_s: Int64 = try displaced(v_op, 24)
            try store(v_e_o_s, Int64(0))
            let v_granulepos: Int64 = try displaced(v_op, 32)
            try store(v_granulepos, Int64(0))
            let v_packetno: Int64 = try displaced(v_op, 40)
            try store(v_packetno, Int64(1))
            try port_oggpack_writeclear(v_opb)
            v_retval_0 = 0
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_granule_time(_ v_v: Int64, _ v_granulepos: Int64) throws -> Double {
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
                let v_vi: Int64 = try displaced(v_v, 8)
                let v_value13: Int64 = try load(v_vi, Int64.self)
                let v_rate: Int64 = try displaced(v_value13, 8)
                let v_value15: Int64 = try load(v_rate, Int64.self)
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
                let v_vi9: Int64 = try displaced(v_v, 8)
                let v_value28: Int64 = try load(v_vi9, Int64.self)
                let v_rate10: Int64 = try displaced(v_value28, 8)
                let v_value30: Int64 = try load(v_rate10, Int64.self)
                let v_conv11: Double = Double(v_value30)
                v_div12 = v_add8 / v_conv11
                v_retval_0 = v_div12
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_info_blocksize(_ v_vi: Int64, _ v_zo: Int32) throws -> Int32 {
        var v_cond: Int64 = 0
        var v_value12: Int64 = 0
        var v_value3: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value3 = try load(v_codec_setup, Int64.self)
        let v_tobool: Bool = v_value3 != 0
        if v_tobool {
            let v_blocksizes: Int64 = try displaced(v_value3, 0)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_zo)
            let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_idxprom), 8)))
            v_value12 = try load(v_arrayidx, Int64.self)
            v_cond = v_value12
        } else {
            v_cond = -1
        }
        let v_conv: Int32 = Int32(truncatingIfNeeded: v_cond)
        return v_conv
    }

    @_spi(Port) public func port_vorbis_info_clear(_ v_vi: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc22: Int32 = 0
        var v_inc41: Int32 = 0
        var v_inc60: Int32 = 0
        var v_inc78: Int32 = 0
        var v_inc91: Int32 = 0
        var v_value2: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value2 = try load(v_codec_setup, Int64.self)
        let v_tobool: Bool = v_value2 != 0
        if v_tobool {
            v_i_0 = 0
            loop1: while true {
                let v_modes: Int64 = try displaced(v_value2, 16)
                let v_value12: Int32 = try load(v_modes, Int32.self)
                let v_cmp: Bool = v_i_0 < v_value12
                if v_cmp {
                    let v_mode_param: Int64 = try displaced(v_value2, 40)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx: Int64 = try displaced(v_mode_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                    let v_value20: Int64 = try load(v_arrayidx, Int64.self)
                    let v_tobool1: Bool = v_value20 != 0
                    if v_tobool1 {
                        let v_mode_param3: Int64 = try displaced(v_value2, 40)
                        let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx5: Int64 = try displaced(v_mode_param3, addOffset(0, scaled(Int64(v_idxprom4), 8)))
                        let v_value27: Int64 = try load(v_arrayidx5, Int64.self)
                        try port_free(v_value27)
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
                let v_maps: Int64 = try displaced(v_value2, 20)
                let v_value36: Int32 = try load(v_maps, Int32.self)
                let v_cmp7: Bool = v_i_1 < v_value36
                if v_cmp7 {
                    let v_map_param: Int64 = try displaced(v_value2, 808)
                    let v_idxprom9: Int64 = Int64(truncatingIfNeeded: v_i_1)
                    let v_arrayidx10: Int64 = try displaced(v_map_param, addOffset(0, scaled(Int64(v_idxprom9), 8)))
                    let v_value44: Int64 = try load(v_arrayidx10, Int64.self)
                    let v_tobool11: Bool = v_value44 != 0
                    if v_tobool11 {
                        let v_map_type: Int64 = try displaced(v_value2, 552)
                        let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx14: Int64 = try displaced(v_map_type, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                        let v_value51: Int32 = try load(v_arrayidx14, Int32.self)
                        let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_value51)
                        let v_arrayidx16: Int64 = try displaced((tableBase + 25944), addOffset(0, scaled(Int64(v_idxprom15), 8)))
                        let v_value54: Int64 = try load(v_arrayidx16, Int64.self)
                        let v_free_info: Int64 = try displaced(v_value54, 16)
                        let v_value56: Int64 = try load(v_free_info, Int64.self)
                        let v_map_param17: Int64 = try displaced(v_value2, 808)
                        let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx19: Int64 = try displaced(v_map_param17, addOffset(0, scaled(Int64(v_idxprom18), 8)))
                        let v_value60: Int64 = try load(v_arrayidx19, Int64.self)
                        try dispatch_Int64_Void(v_value56, v_value60)
                    } else {
                    }
                    v_inc22 = v_i_1 &+ 1
                    v_i_1 = v_inc22
                    continue loop5
                } else {
                    v_i_2 = 0
                    break loop5
                }
            }
            loop9: while true {
                let v_floors: Int64 = try displaced(v_value2, 24)
                let v_value68: Int32 = try load(v_floors, Int32.self)
                let v_cmp25: Bool = v_i_2 < v_value68
                if v_cmp25 {
                    let v_floor_param: Int64 = try displaced(v_value2, 1576)
                    let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_i_2)
                    let v_arrayidx28: Int64 = try displaced(v_floor_param, addOffset(0, scaled(Int64(v_idxprom27), 8)))
                    let v_value76: Int64 = try load(v_arrayidx28, Int64.self)
                    let v_tobool29: Bool = v_value76 != 0
                    if v_tobool29 {
                        let v_floor_type: Int64 = try displaced(v_value2, 1320)
                        let v_idxprom31: Int64 = Int64(truncatingIfNeeded: v_i_2)
                        let v_arrayidx32: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom31), 4)))
                        let v_value83: Int32 = try load(v_arrayidx32, Int32.self)
                        let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_value83)
                        let v_arrayidx34: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom33), 8)))
                        let v_value86: Int64 = try load(v_arrayidx34, Int64.self)
                        let v_free_info35: Int64 = try displaced(v_value86, 24)
                        let v_value88: Int64 = try load(v_free_info35, Int64.self)
                        let v_floor_param36: Int64 = try displaced(v_value2, 1576)
                        let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_i_2)
                        let v_arrayidx38: Int64 = try displaced(v_floor_param36, addOffset(0, scaled(Int64(v_idxprom37), 8)))
                        let v_value92: Int64 = try load(v_arrayidx38, Int64.self)
                        try dispatch_Int64_Void(v_value88, v_value92)
                    } else {
                    }
                    v_inc41 = v_i_2 &+ 1
                    v_i_2 = v_inc41
                    continue loop9
                } else {
                    v_i_3 = 0
                    break loop9
                }
            }
            loop13: while true {
                let v_residues: Int64 = try displaced(v_value2, 28)
                let v_value100: Int32 = try load(v_residues, Int32.self)
                let v_cmp44: Bool = v_i_3 < v_value100
                if v_cmp44 {
                    let v_residue_param: Int64 = try displaced(v_value2, 2344)
                    let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_i_3)
                    let v_arrayidx47: Int64 = try displaced(v_residue_param, addOffset(0, scaled(Int64(v_idxprom46), 8)))
                    let v_value108: Int64 = try load(v_arrayidx47, Int64.self)
                    let v_tobool48: Bool = v_value108 != 0
                    if v_tobool48 {
                        let v_residue_type: Int64 = try displaced(v_value2, 2088)
                        let v_idxprom50: Int64 = Int64(truncatingIfNeeded: v_i_3)
                        let v_arrayidx51: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom50), 4)))
                        let v_value115: Int32 = try load(v_arrayidx51, Int32.self)
                        let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_value115)
                        let v_arrayidx53: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom52), 8)))
                        let v_value118: Int64 = try load(v_arrayidx53, Int64.self)
                        let v_free_info54: Int64 = try displaced(v_value118, 24)
                        let v_value120: Int64 = try load(v_free_info54, Int64.self)
                        let v_residue_param55: Int64 = try displaced(v_value2, 2344)
                        let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_i_3)
                        let v_arrayidx57: Int64 = try displaced(v_residue_param55, addOffset(0, scaled(Int64(v_idxprom56), 8)))
                        let v_value124: Int64 = try load(v_arrayidx57, Int64.self)
                        try dispatch_Int64_Void(v_value120, v_value124)
                    } else {
                    }
                    v_inc60 = v_i_3 &+ 1
                    v_i_3 = v_inc60
                    continue loop13
                } else {
                    v_i_4 = 0
                    break loop13
                }
            }
            loop17: while true {
                let v_books: Int64 = try displaced(v_value2, 32)
                let v_value132: Int32 = try load(v_books, Int32.self)
                let v_cmp63: Bool = v_i_4 < v_value132
                if v_cmp63 {
                    let v_book_param: Int64 = try displaced(v_value2, 2856)
                    let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_i_4)
                    let v_arrayidx66: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom65), 8)))
                    let v_value140: Int64 = try load(v_arrayidx66, Int64.self)
                    let v_tobool67: Bool = v_value140 != 0
                    if v_tobool67 {
                        let v_book_param69: Int64 = try displaced(v_value2, 2856)
                        let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_i_4)
                        let v_arrayidx71: Int64 = try displaced(v_book_param69, addOffset(0, scaled(Int64(v_idxprom70), 8)))
                        let v_value148: Int64 = try load(v_arrayidx71, Int64.self)
                        try port_vorbis_staticbook_destroy(v_value148)
                    } else {
                    }
                    let v_fullbooks: Int64 = try displaced(v_value2, 4904)
                    let v_value153: Int64 = try load(v_fullbooks, Int64.self)
                    let v_tobool73: Bool = v_value153 != 0
                    if v_tobool73 {
                        let v_fullbooks75: Int64 = try displaced(v_value2, 4904)
                        let v_value158: Int64 = try load(v_fullbooks75, Int64.self)
                        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_4)
                        let v_add_ptr: Int64 = try displaced(v_value158, addOffset(0, scaled(Int64(v_idx_ext), 96)))
                        try port_vorbis_book_clear(v_add_ptr)
                    } else {
                    }
                    v_inc78 = v_i_4 &+ 1
                    v_i_4 = v_inc78
                    continue loop17
                } else {
                    break loop17
                }
            }
            let v_fullbooks80: Int64 = try displaced(v_value2, 4904)
            let v_value166: Int64 = try load(v_fullbooks80, Int64.self)
            let v_tobool81: Bool = v_value166 != 0
            if v_tobool81 {
                let v_fullbooks83: Int64 = try displaced(v_value2, 4904)
                let v_value172: Int64 = try load(v_fullbooks83, Int64.self)
                try port_free(v_value172)
            } else {
            }
            v_i_5 = 0
            loop26: while true {
                let v_psys: Int64 = try displaced(v_value2, 36)
                let v_value181: Int32 = try load(v_psys, Int32.self)
                let v_cmp86: Bool = v_i_5 < v_value181
                if v_cmp86 {
                    let v_psy_param: Int64 = try displaced(v_value2, 4912)
                    let v_idxprom88: Int64 = Int64(truncatingIfNeeded: v_i_5)
                    let v_arrayidx89: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom88), 8)))
                    let v_value188: Int64 = try load(v_arrayidx89, Int64.self)
                    try port__vi_psy_free(v_value188)
                    v_inc91 = v_i_5 &+ 1
                    v_i_5 = v_inc91
                    continue loop26
                } else {
                    break loop26
                }
            }
            try port_free(v_value2)
        } else {
        }
        try port_llvm_memset_p0_i64(v_vi, 0, 56, false)
        return
    }

    @_spi(Port) public func port_vorbis_info_init(_ v_vi: Int64) throws -> Void {
        try port_llvm_memset_p0_i64(v_vi, 0, 56, false)
        let v_call: Int64 = try port_calloc(1, 5784)
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        try store(v_codec_setup, Int64(v_call))
        return
    }

    func parseHeader(_ v_vi: Int64, _ v_vc: Int64, _ v_op: Int64) throws -> Int32 {
        var v_buffer: Int64 = 0
        var v_call13: Int32 = 0
        var v_call24: Int32 = 0
        var v_call43: Int32 = 0
        var v_conv1: Int32 = 0
        var v_opb: Int64 = 0
        var v_retval_0: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_opb = try allocate(scaled(Int64(1), 40))
        stack.append(v_opb)
        v_buffer = try allocate(scaled(Int64(1), 6))
        stack.append(v_buffer)
        let v_tobool: Bool = v_op != 0
        if v_tobool {
            let v_packet: Int64 = try displaced(v_op, 0)
            let v_value11: Int64 = try load(v_packet, Int64.self)
            let v_bytes: Int64 = try displaced(v_op, 8)
            let v_value13: Int64 = try load(v_bytes, Int64.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value13)
            try port_oggpack_readinit(v_opb, v_value11, v_conv)
            let v_call: Int64 = try port_oggpack_read(v_opb, 8)
            v_conv1 = Int32(truncatingIfNeeded: v_call)
            let v_arraydecay: Int64 = try displaced(v_buffer, 0)
            try port_llvm_memset_p0_i64(v_arraydecay, 0, 6, false)
            let v_arraydecay2: Int64 = try displaced(v_buffer, 0)
            try port__v_readstring(v_opb, v_arraydecay2, 6)
            let v_arraydecay3: Int64 = try displaced(v_buffer, 0)
            let v_call4: Int32 = try port_memcmp(v_arraydecay3, (tableBase + 1026), 6)
            let v_tobool5: Bool = v_call4 != 0
            if v_tobool5 {
                v_retval_0 = -132
            } else {
                switch v_conv1 {
                case 1:
                    let v_b_o_s: Int64 = try displaced(v_op, 16)
                    let v_value37: Int64 = try load(v_b_o_s, Int64.self)
                    let v_tobool7: Bool = v_value37 != 0
                    if v_tobool7 {
                        let v_rate: Int64 = try displaced(v_vi, 8)
                        let v_value42: Int64 = try load(v_rate, Int64.self)
                        let v_cmp: Bool = v_value42 != 0
                        if v_cmp {
                            v_retval_0 = -133
                        } else {
                            v_call13 = try port__vorbis_unpack_info(v_vi, v_opb)
                            v_retval_0 = v_call13
                        }
                    } else {
                        v_retval_0 = -133
                    }
                case 3:
                    let v_rate15: Int64 = try displaced(v_vi, 8)
                    let v_value50: Int64 = try load(v_rate15, Int64.self)
                    let v_cmp16: Bool = v_value50 == 0
                    if v_cmp16 {
                        v_retval_0 = -133
                    } else {
                        let v_vendor: Int64 = try displaced(v_vc, 24)
                        let v_value55: Int64 = try load(v_vendor, Int64.self)
                        let v_cmp20: Bool = v_value55 != 0
                        if v_cmp20 {
                            v_retval_0 = -133
                        } else {
                            v_call24 = try port__vorbis_unpack_comment(v_vc, v_opb)
                            v_retval_0 = v_call24
                        }
                    }
                case 5:
                    let v_rate26: Int64 = try displaced(v_vi, 8)
                    let v_value63: Int64 = try load(v_rate26, Int64.self)
                    let v_cmp27: Bool = v_value63 == 0
                    if v_cmp27 {
                        v_retval_0 = -133
                    } else {
                        let v_vendor29: Int64 = try displaced(v_vc, 24)
                        let v_value68: Int64 = try load(v_vendor29, Int64.self)
                        let v_cmp30: Bool = v_value68 == 0
                        if v_cmp30 {
                            v_retval_0 = -133
                        } else {
                            let v_codec_setup: Int64 = try displaced(v_vi, 48)
                            let v_value73: Int64 = try load(v_codec_setup, Int64.self)
                            let v_cmp34: Bool = v_value73 == 0
                            if v_cmp34 {
                                v_retval_0 = -129
                            } else {
                                let v_codec_setup38: Int64 = try displaced(v_vi, 48)
                                let v_value78: Int64 = try load(v_codec_setup38, Int64.self)
                                let v_books: Int64 = try displaced(v_value78, 32)
                                let v_value80: Int32 = try load(v_books, Int32.self)
                                let v_cmp39: Bool = v_value80 > 0
                                if v_cmp39 {
                                    v_retval_0 = -133
                                } else {
                                    v_call43 = try port__vorbis_unpack_books(v_vi, v_opb)
                                    v_retval_0 = v_call43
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

    @_spi(Port) public func port_vorbis_synthesis_idheader(_ v_op: Int64) throws -> Int32 {
        var v__: Int32 = 0
        var v_buffer: Int64 = 0
        var v_opb: Int64 = 0
        var v_retval_0: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_opb = try allocate(scaled(Int64(1), 40))
        stack.append(v_opb)
        v_buffer = try allocate(scaled(Int64(1), 6))
        stack.append(v_buffer)
        let v_tobool: Bool = v_op != 0
        if v_tobool {
            let v_packet: Int64 = try displaced(v_op, 0)
            let v_value9: Int64 = try load(v_packet, Int64.self)
            let v_bytes: Int64 = try displaced(v_op, 8)
            let v_value11: Int64 = try load(v_bytes, Int64.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value11)
            try port_oggpack_readinit(v_opb, v_value9, v_conv)
            let v_b_o_s: Int64 = try displaced(v_op, 16)
            let v_value16: Int64 = try load(v_b_o_s, Int64.self)
            let v_tobool1: Bool = v_value16 != 0
            if v_tobool1 {
                let v_call: Int64 = try port_oggpack_read(v_opb, 8)
                let v_cmp: Bool = v_call != 1
                if v_cmp {
                    v_retval_0 = 0
                } else {
                    let v_arraydecay: Int64 = try displaced(v_buffer, 0)
                    try port_llvm_memset_p0_i64(v_arraydecay, 0, 6, false)
                    let v_arraydecay6: Int64 = try displaced(v_buffer, 0)
                    try port__v_readstring(v_opb, v_arraydecay6, 6)
                    let v_arraydecay7: Int64 = try displaced(v_buffer, 0)
                    let v_call8: Int32 = try port_memcmp(v_arraydecay7, (tableBase + 1026), 6)
                    let v_tobool9: Bool = v_call8 != 0
                    v__ = v_tobool9 ? 0 : 1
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

    @_spi(Port) public func port_vorbis_version_string() throws -> Int64 {
        return (tableBase + 1033)
    }
}
