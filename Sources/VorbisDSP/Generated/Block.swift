// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/block.c
extension Kernel {
    func port__preextrapolate_helper(_ v_v: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_inc: Int64 = 0
        var v_inc56: Int64 = 0
        var v_inc59: Int32 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_value3: Int64 = 0
        var v_value8: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_conv: Int64 = Int64(truncatingIfNeeded: 16)
        let v_mul: Int64 = v_conv &* 4
        v_value3 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value3)
        let v_pcm_current: Int64 = try displaced(v_v, 36)
        let v_value5: Int32 = try load(v_pcm_current, Int32.self)
        let v_conv1: Int64 = Int64(truncatingIfNeeded: v_value5)
        let v_mul2: Int64 = v_conv1 &* 4
        v_value8 = try allocate(scaled(Int64(v_mul2), 1))
        stack.append(v_value8)
        let v_preextrapolate: Int64 = try displaced(v_v, 44)
        try store(v_preextrapolate, Int32(1))
        let v_pcm_current3: Int64 = try displaced(v_v, 36)
        let v_value12: Int32 = try load(v_pcm_current3, Int32.self)
        let v_conv4: Int64 = Int64(truncatingIfNeeded: v_value12)
        let v_centerW: Int64 = try displaced(v_v, 80)
        let v_value15: Int64 = try load(v_centerW, Int64.self)
        let v_sub: Int64 = v_conv4 &- v_value15
        let v_mul5: Int32 = 16 &* 2
        let v_conv6: Int64 = Int64(truncatingIfNeeded: v_mul5)
        let v_cmp: Bool = v_sub > v_conv6
        if v_cmp {
            v_i_0 = 0
            loop1: while true {
                let v_vi: Int64 = try displaced(v_v, 8)
                let v_value28: Int64 = try load(v_vi, Int64.self)
                let v_channels: Int64 = try displaced(v_value28, 4)
                let v_value30: Int32 = try load(v_channels, Int32.self)
                let v_cmp8: Bool = v_i_0 < v_value30
                if v_cmp8 {
                    v_j_0 = 0
                    loop2: while true {
                        let v_pcm_current11: Int64 = try displaced(v_v, 36)
                        let v_value38: Int32 = try load(v_pcm_current11, Int32.self)
                        let v_conv12: Int64 = Int64(truncatingIfNeeded: v_value38)
                        let v_cmp13: Bool = v_j_0 < v_conv12
                        if v_cmp13 {
                            let v_pcm: Int64 = try displaced(v_v, 16)
                            let v_value44: Int64 = try load(v_pcm, Int64.self)
                            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                            let v_arrayidx: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom), 8)))
                            let v_value47: Int64 = try load(v_arrayidx, Int64.self)
                            let v_pcm_current16: Int64 = try displaced(v_v, 36)
                            let v_value49: Int32 = try load(v_pcm_current16, Int32.self)
                            let v_conv17: Int64 = Int64(truncatingIfNeeded: v_value49)
                            let v_sub18: Int64 = v_conv17 &- v_j_0
                            let v_sub19: Int64 = v_sub18 &- 1
                            let v_arrayidx20: Int64 = try displaced(v_value47, addOffset(0, scaled(Int64(v_sub19), 4)))
                            let v_value54: Float = try load(v_arrayidx20, Float.self)
                            let v_arrayidx21: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_j_0), 4)))
                            try store(v_arrayidx21, Float(v_value54))
                            v_inc = v_j_0 &+ 1
                            v_j_0 = v_inc
                            continue loop2
                        } else {
                            break loop2
                        }
                    }
                    let v_pcm_current22: Int64 = try displaced(v_v, 36)
                    let v_value59: Int32 = try load(v_pcm_current22, Int32.self)
                    let v_conv23: Int64 = Int64(truncatingIfNeeded: v_value59)
                    let v_centerW24: Int64 = try displaced(v_v, 80)
                    let v_value62: Int64 = try load(v_centerW24, Int64.self)
                    let v_sub25: Int64 = v_conv23 &- v_value62
                    let v_conv26: Int32 = Int32(truncatingIfNeeded: v_sub25)
                    _ = try port_vorbis_lpc_from_data(v_value8, v_value3, v_conv26, 16)
                    let v_pcm_current27: Int64 = try displaced(v_v, 36)
                    let v_value68: Int32 = try load(v_pcm_current27, Int32.self)
                    let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value68)
                    let v_add_ptr: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                    let v_centerW28: Int64 = try displaced(v_v, 80)
                    let v_value72: Int64 = try load(v_centerW28, Int64.self)
                    let v_idx_neg: Int64 = 0 &- v_value72
                    let v_add_ptr29: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idx_neg), 4)))
                    let v_idx_ext30: Int64 = Int64(truncatingIfNeeded: 16)
                    let v_idx_neg31: Int64 = 0 &- v_idx_ext30
                    let v_add_ptr32: Int64 = try displaced(v_add_ptr29, addOffset(0, scaled(Int64(v_idx_neg31), 4)))
                    let v_pcm_current33: Int64 = try displaced(v_v, 36)
                    let v_value79: Int32 = try load(v_pcm_current33, Int32.self)
                    let v_idx_ext34: Int64 = Int64(truncatingIfNeeded: v_value79)
                    let v_add_ptr35: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idx_ext34), 4)))
                    let v_centerW36: Int64 = try displaced(v_v, 80)
                    let v_value83: Int64 = try load(v_centerW36, Int64.self)
                    let v_idx_neg37: Int64 = 0 &- v_value83
                    let v_add_ptr38: Int64 = try displaced(v_add_ptr35, addOffset(0, scaled(Int64(v_idx_neg37), 4)))
                    let v_centerW39: Int64 = try displaced(v_v, 80)
                    let v_value87: Int64 = try load(v_centerW39, Int64.self)
                    try port_vorbis_lpc_predict(v_value3, v_add_ptr32, 16, v_add_ptr38, v_value87)
                    v_j_1 = 0
                    loop5: while true {
                        let v_pcm_current41: Int64 = try displaced(v_v, 36)
                        let v_value96: Int32 = try load(v_pcm_current41, Int32.self)
                        let v_conv42: Int64 = Int64(truncatingIfNeeded: v_value96)
                        let v_cmp43: Bool = v_j_1 < v_conv42
                        if v_cmp43 {
                            let v_arrayidx46: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_j_1), 4)))
                            let v_value101: Float = try load(v_arrayidx46, Float.self)
                            let v_pcm47: Int64 = try displaced(v_v, 16)
                            let v_value103: Int64 = try load(v_pcm47, Int64.self)
                            let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_i_0)
                            let v_arrayidx49: Int64 = try displaced(v_value103, addOffset(0, scaled(Int64(v_idxprom48), 8)))
                            let v_value106: Int64 = try load(v_arrayidx49, Int64.self)
                            let v_pcm_current50: Int64 = try displaced(v_v, 36)
                            let v_value108: Int32 = try load(v_pcm_current50, Int32.self)
                            let v_conv51: Int64 = Int64(truncatingIfNeeded: v_value108)
                            let v_sub52: Int64 = v_conv51 &- v_j_1
                            let v_sub53: Int64 = v_sub52 &- 1
                            let v_arrayidx54: Int64 = try displaced(v_value106, addOffset(0, scaled(Int64(v_sub53), 4)))
                            try store(v_arrayidx54, Float(v_value101))
                            v_inc56 = v_j_1 &+ 1
                            v_j_1 = v_inc56
                            continue loop5
                        } else {
                            break loop5
                        }
                    }
                    v_inc59 = v_i_0 &+ 1
                    v_i_0 = v_inc59
                    continue loop1
                } else {
                    break loop1
                }
            }
        } else {
        }
        return
    }

    func port__vds_shared_init(_ v_v: Int64, _ v_vi: Int64, _ v_encp: Int32) throws -> Int32 {
        var v_call: Int64 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_i145_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc132: Int32 = 0
        var v_inc158: Int32 = 0
        var v_inc185: Int32 = 0
        var v_inc204: Int32 = 0
        var v_inc225: Int32 = 0
        var v_inc94: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value4: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value4 = try load(v_codec_setup, Int64.self)
                let v_cmp: Bool = v_value4 == 0
                if v_cmp {
                    v_retval_0 = 1
                    block = 33
                    continue
                }
                block = 1
                continue
            case 1: // lor.lhs.false
                let v_modes: Int64 = try displaced(v_value4, 16)
                let v_value11: Int32 = try load(v_modes, Int32.self)
                let v_cmp1: Bool = v_value11 <= 0
                if v_cmp1 {
                    v_retval_0 = 1
                    block = 33
                    continue
                }
                block = 2
                continue
            case 2: // lor.lhs.false2
                let v_blocksizes: Int64 = try displaced(v_value4, 0)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, 0)
                let v_value17: Int64 = try load(v_arrayidx, Int64.self)
                let v_cmp3: Bool = v_value17 < 64
                if v_cmp3 {
                    v_retval_0 = 1
                    block = 33
                    continue
                }
                block = 3
                continue
            case 3: // lor.lhs.false4
                let v_blocksizes5: Int64 = try displaced(v_value4, 0)
                let v_arrayidx6: Int64 = try displaced(v_blocksizes5, 8)
                let v_value23: Int64 = try load(v_arrayidx6, Int64.self)
                let v_blocksizes7: Int64 = try displaced(v_value4, 0)
                let v_arrayidx8: Int64 = try displaced(v_blocksizes7, 0)
                let v_value26: Int64 = try load(v_arrayidx8, Int64.self)
                let v_cmp9: Bool = v_value23 < v_value26
                if v_cmp9 {
                    v_retval_0 = 1
                    block = 33
                    continue
                }
                block = 4
                continue
            case 4: // if.end
                let v_halfrate_flag: Int64 = try displaced(v_value4, 5776)
                let v_value31: Int32 = try load(v_halfrate_flag, Int32.self)
                try port_llvm_memset_p0_i64(v_v, 0, 144, false)
                v_call = try port_calloc(1, 232)
                let v_backend_state: Int64 = try displaced(v_v, 136)
                try store(v_backend_state, Int64(v_call))
                let v_vi10: Int64 = try displaced(v_v, 8)
                try store(v_vi10, Int64(v_vi))
                let v_modes11: Int64 = try displaced(v_value4, 16)
                let v_value41: Int32 = try load(v_modes11, Int32.self)
                let v_sub: Int32 = v_value41 &- 1
                let v_call12: Int32 = try port_ov_ilog(v_sub)
                let v_modebits: Int64 = try displaced(v_call, 80)
                try store(v_modebits, Int32(v_call12))
                let v_call13: Int64 = try port_calloc(1, 8)
                let v_transform: Int64 = try displaced(v_call, 16)
                let v_arrayidx14: Int64 = try displaced(v_transform, 0)
                try store(v_arrayidx14, Int64(v_call13))
                let v_call15: Int64 = try port_calloc(1, 8)
                let v_transform16: Int64 = try displaced(v_call, 16)
                let v_arrayidx17: Int64 = try displaced(v_transform16, 8)
                try store(v_arrayidx17, Int64(v_call15))
                let v_call18: Int64 = try port_calloc(1, 32)
                let v_transform19: Int64 = try displaced(v_call, 16)
                let v_arrayidx20: Int64 = try displaced(v_transform19, 0)
                let v_value58: Int64 = try load(v_arrayidx20, Int64.self)
                let v_arrayidx21: Int64 = try displaced(v_value58, 0)
                try store(v_arrayidx21, Int64(v_call18))
                let v_call22: Int64 = try port_calloc(1, 32)
                let v_transform23: Int64 = try displaced(v_call, 16)
                let v_arrayidx24: Int64 = try displaced(v_transform23, 8)
                let v_value64: Int64 = try load(v_arrayidx24, Int64.self)
                let v_arrayidx25: Int64 = try displaced(v_value64, 0)
                try store(v_arrayidx25, Int64(v_call22))
                let v_transform26: Int64 = try displaced(v_call, 16)
                let v_arrayidx27: Int64 = try displaced(v_transform26, 0)
                let v_value69: Int64 = try load(v_arrayidx27, Int64.self)
                let v_arrayidx28: Int64 = try displaced(v_value69, 0)
                let v_value71: Int64 = try load(v_arrayidx28, Int64.self)
                let v_blocksizes29: Int64 = try displaced(v_value4, 0)
                let v_arrayidx30: Int64 = try displaced(v_blocksizes29, 0)
                let v_value74: Int64 = try load(v_arrayidx30, Int64.self)
                let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value31))
                let v_shr: Int64 = v_value74 >> v_sh_prom
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_shr)
                try port_mdct_init(v_value71, v_conv)
                let v_transform31: Int64 = try displaced(v_call, 16)
                let v_arrayidx32: Int64 = try displaced(v_transform31, 8)
                let v_value82: Int64 = try load(v_arrayidx32, Int64.self)
                let v_arrayidx33: Int64 = try displaced(v_value82, 0)
                let v_value84: Int64 = try load(v_arrayidx33, Int64.self)
                let v_blocksizes34: Int64 = try displaced(v_value4, 0)
                let v_arrayidx35: Int64 = try displaced(v_blocksizes34, 8)
                let v_value87: Int64 = try load(v_arrayidx35, Int64.self)
                let v_sh_prom36: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value31))
                let v_shr37: Int64 = v_value87 >> v_sh_prom36
                let v_conv38: Int32 = Int32(truncatingIfNeeded: v_shr37)
                try port_mdct_init(v_value84, v_conv38)
                let v_blocksizes39: Int64 = try displaced(v_value4, 0)
                let v_arrayidx40: Int64 = try displaced(v_blocksizes39, 0)
                let v_value94: Int64 = try load(v_arrayidx40, Int64.self)
                let v_conv41: Int32 = Int32(truncatingIfNeeded: v_value94)
                let v_call42: Int32 = try port_ov_ilog(v_conv41)
                let v_sub43: Int32 = v_call42 &- 7
                let v_window: Int64 = try displaced(v_call, 8)
                let v_arrayidx44: Int64 = try displaced(v_window, 0)
                try store(v_arrayidx44, Int32(v_sub43))
                let v_blocksizes45: Int64 = try displaced(v_value4, 0)
                let v_arrayidx46: Int64 = try displaced(v_blocksizes45, 8)
                let v_value103: Int64 = try load(v_arrayidx46, Int64.self)
                let v_conv47: Int32 = Int32(truncatingIfNeeded: v_value103)
                let v_call48: Int32 = try port_ov_ilog(v_conv47)
                let v_sub49: Int32 = v_call48 &- 7
                let v_window50: Int64 = try displaced(v_call, 8)
                let v_arrayidx51: Int64 = try displaced(v_window50, 4)
                try store(v_arrayidx51, Int32(v_sub49))
                let v_tobool: Bool = v_encp != 0
                if v_tobool {
                    block = 5
                    continue
                }
                block = 13
                continue
            case 5: // if.then52
                let v_fft_look: Int64 = try displaced(v_call, 32)
                let v_arrayidx53: Int64 = try displaced(v_fft_look, 0)
                let v_blocksizes54: Int64 = try displaced(v_value4, 0)
                let v_arrayidx55: Int64 = try displaced(v_blocksizes54, 0)
                let v_value118: Int64 = try load(v_arrayidx55, Int64.self)
                let v_conv56: Int32 = Int32(truncatingIfNeeded: v_value118)
                try port_drft_init(v_arrayidx53, v_conv56)
                let v_fft_look57: Int64 = try displaced(v_call, 32)
                let v_arrayidx58: Int64 = try displaced(v_fft_look57, 24)
                let v_blocksizes59: Int64 = try displaced(v_value4, 0)
                let v_arrayidx60: Int64 = try displaced(v_blocksizes59, 8)
                let v_value126: Int64 = try load(v_arrayidx60, Int64.self)
                let v_conv61: Int32 = Int32(truncatingIfNeeded: v_value126)
                try port_drft_init(v_arrayidx58, v_conv61)
                let v_fullbooks: Int64 = try displaced(v_value4, 4904)
                let v_value130: Int64 = try load(v_fullbooks, Int64.self)
                let v_tobool62: Bool = v_value130 != 0
                if v_tobool62 {
                    block = 9
                    continue
                }
                block = 6
                continue
            case 6: // if.then63
                let v_books: Int64 = try displaced(v_value4, 32)
                let v_value136: Int32 = try load(v_books, Int32.self)
                let v_conv64: Int64 = Int64(truncatingIfNeeded: v_value136)
                let v_call65: Int64 = try port_calloc(v_conv64, 96)
                let v_fullbooks66: Int64 = try displaced(v_value4, 4904)
                try store(v_fullbooks66, Int64(v_call65))
                v_i_0 = 0
                block = 7
                continue
            case 7: // for.cond
                let v_books67: Int64 = try displaced(v_value4, 32)
                let v_value147: Int32 = try load(v_books67, Int32.self)
                let v_cmp68: Bool = v_i_0 < v_value147
                if v_cmp68 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // for.body
                let v_fullbooks70: Int64 = try displaced(v_value4, 4904)
                let v_value151: Int64 = try load(v_fullbooks70, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_add_ptr: Int64 = try displaced(v_value151, addOffset(0, scaled(Int64(v_idx_ext), 96)))
                let v_book_param: Int64 = try displaced(v_value4, 2856)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx71: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value157: Int64 = try load(v_arrayidx71, Int64.self)
                _ = try port_vorbis_book_init_encode(v_add_ptr, v_value157)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 7
                continue
            case 9: // if.end73
                let v_psys: Int64 = try displaced(v_value4, 36)
                let v_value162: Int32 = try load(v_psys, Int32.self)
                let v_conv74: Int64 = Int64(truncatingIfNeeded: v_value162)
                let v_call75: Int64 = try port_calloc(v_conv74, 96)
                let v_psy: Int64 = try displaced(v_call, 104)
                try store(v_psy, Int64(v_call75))
                v_i_1 = 0
                block = 10
                continue
            case 10: // for.cond76
                let v_psys77: Int64 = try displaced(v_value4, 36)
                let v_value173: Int32 = try load(v_psys77, Int32.self)
                let v_cmp78: Bool = v_i_1 < v_value173
                if v_cmp78 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // for.body80
                let v_psy81: Int64 = try displaced(v_call, 104)
                let v_value178: Int64 = try load(v_psy81, Int64.self)
                let v_idx_ext82: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_add_ptr83: Int64 = try displaced(v_value178, addOffset(0, scaled(Int64(v_idx_ext82), 96)))
                let v_psy_param: Int64 = try displaced(v_value4, 4912)
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx85: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom84), 8)))
                let v_value184: Int64 = try load(v_arrayidx85, Int64.self)
                let v_psy_g_param: Int64 = try displaced(v_value4, 4944)
                let v_blocksizes86: Int64 = try displaced(v_value4, 0)
                let v_psy_param87: Int64 = try displaced(v_value4, 4912)
                let v_idxprom88: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx89: Int64 = try displaced(v_psy_param87, addOffset(0, scaled(Int64(v_idxprom88), 8)))
                let v_value190: Int64 = try load(v_arrayidx89, Int64.self)
                let v_blockflag: Int64 = try displaced(v_value190, 0)
                let v_value192: Int32 = try load(v_blockflag, Int32.self)
                let v_idxprom90: Int64 = Int64(truncatingIfNeeded: v_value192)
                let v_arrayidx91: Int64 = try displaced(v_blocksizes86, addOffset(0, scaled(Int64(v_idxprom90), 8)))
                let v_value195: Int64 = try load(v_arrayidx91, Int64.self)
                let v_div: Int64 = try signedDivision(v_value195, 2, remainder: false)
                let v_conv92: Int32 = Int32(truncatingIfNeeded: v_div)
                let v_rate: Int64 = try displaced(v_vi, 8)
                let v_value199: Int64 = try load(v_rate, Int64.self)
                try port__vp_psy_init(v_add_ptr83, v_value184, v_psy_g_param, v_conv92, v_value199)
                v_inc94 = v_i_1 &+ 1
                v_i_1 = v_inc94
                block = 10
                continue
            case 12: // for.end95
                let v_analysisp: Int64 = try displaced(v_v, 0)
                try store(v_analysisp, Int32(1))
                block = 19
                continue
            case 13: // if.else
                let v_fullbooks96: Int64 = try displaced(v_value4, 4904)
                let v_value208: Int64 = try load(v_fullbooks96, Int64.self)
                let v_tobool97: Bool = v_value208 != 0
                if v_tobool97 {
                    block = 19
                    continue
                }
                block = 14
                continue
            case 14: // if.then98
                let v_books99: Int64 = try displaced(v_value4, 32)
                let v_value213: Int32 = try load(v_books99, Int32.self)
                let v_conv100: Int64 = Int64(truncatingIfNeeded: v_value213)
                let v_call101: Int64 = try port_calloc(v_conv100, 96)
                let v_fullbooks102: Int64 = try displaced(v_value4, 4904)
                try store(v_fullbooks102, Int64(v_call101))
                v_i_2 = 0
                block = 15
                continue
            case 15: // for.cond103
                let v_books104: Int64 = try displaced(v_value4, 32)
                let v_value224: Int32 = try load(v_books104, Int32.self)
                let v_cmp105: Bool = v_i_2 < v_value224
                if v_cmp105 {
                    block = 16
                    continue
                }
                block = 19
                continue
            case 16: // for.body107
                let v_book_param108: Int64 = try displaced(v_value4, 2856)
                let v_idxprom109: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx110: Int64 = try displaced(v_book_param108, addOffset(0, scaled(Int64(v_idxprom109), 8)))
                let v_value231: Int64 = try load(v_arrayidx110, Int64.self)
                let v_cmp111: Bool = v_value231 == 0
                if v_cmp111 {
                    block = 27
                    continue
                }
                block = 17
                continue
            case 17: // if.end114
                let v_fullbooks115: Int64 = try displaced(v_value4, 4904)
                let v_value237: Int64 = try load(v_fullbooks115, Int64.self)
                let v_idx_ext116: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_add_ptr117: Int64 = try displaced(v_value237, addOffset(0, scaled(Int64(v_idx_ext116), 96)))
                let v_book_param118: Int64 = try displaced(v_value4, 2856)
                let v_idxprom119: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx120: Int64 = try displaced(v_book_param118, addOffset(0, scaled(Int64(v_idxprom119), 8)))
                let v_value243: Int64 = try load(v_arrayidx120, Int64.self)
                let v_call121: Int32 = try port_vorbis_book_init_decode(v_add_ptr117, v_value243)
                let v_tobool122: Bool = v_call121 != 0
                if v_tobool122 {
                    block = 27
                    continue
                }
                block = 18
                continue
            case 18: // if.end124
                let v_book_param125: Int64 = try displaced(v_value4, 2856)
                let v_idxprom126: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx127: Int64 = try displaced(v_book_param125, addOffset(0, scaled(Int64(v_idxprom126), 8)))
                let v_value251: Int64 = try load(v_arrayidx127, Int64.self)
                try port_vorbis_staticbook_destroy(v_value251)
                let v_book_param128: Int64 = try displaced(v_value4, 2856)
                let v_idxprom129: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx130: Int64 = try displaced(v_book_param128, addOffset(0, scaled(Int64(v_idxprom129), 8)))
                try store(v_arrayidx130, Int64(0))
                v_inc132 = v_i_2 &+ 1
                v_i_2 = v_inc132
                block = 15
                continue
            case 19: // if.end135
                let v_blocksizes136: Int64 = try displaced(v_value4, 0)
                let v_arrayidx137: Int64 = try displaced(v_blocksizes136, 8)
                let v_value261: Int64 = try load(v_arrayidx137, Int64.self)
                let v_conv138: Int32 = Int32(truncatingIfNeeded: v_value261)
                let v_pcm_storage: Int64 = try displaced(v_v, 32)
                try store(v_pcm_storage, Int32(v_conv138))
                let v_channels: Int64 = try displaced(v_vi, 4)
                let v_value266: Int32 = try load(v_channels, Int32.self)
                let v_conv139: Int64 = Int64(truncatingIfNeeded: v_value266)
                let v_mul: Int64 = v_conv139 &* 8
                let v_call140: Int64 = try port_malloc(v_mul)
                let v_pcm: Int64 = try displaced(v_v, 16)
                try store(v_pcm, Int64(v_call140))
                let v_channels141: Int64 = try displaced(v_vi, 4)
                let v_value274: Int32 = try load(v_channels141, Int32.self)
                let v_conv142: Int64 = Int64(truncatingIfNeeded: v_value274)
                let v_mul143: Int64 = v_conv142 &* 8
                let v_call144: Int64 = try port_malloc(v_mul143)
                let v_pcmret: Int64 = try displaced(v_v, 24)
                try store(v_pcmret, Int64(v_call144))
                v_i145_0 = 0
                block = 20
                continue
            case 20: // for.cond146
                let v_channels147: Int64 = try displaced(v_vi, 4)
                let v_value286: Int32 = try load(v_channels147, Int32.self)
                let v_cmp148: Bool = v_i145_0 < v_value286
                if v_cmp148 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // for.body150
                let v_pcm_storage151: Int64 = try displaced(v_v, 32)
                let v_value291: Int32 = try load(v_pcm_storage151, Int32.self)
                let v_conv152: Int64 = Int64(truncatingIfNeeded: v_value291)
                let v_call153: Int64 = try port_calloc(v_conv152, 4)
                let v_pcm154: Int64 = try displaced(v_v, 16)
                let v_value295: Int64 = try load(v_pcm154, Int64.self)
                let v_idxprom155: Int64 = Int64(truncatingIfNeeded: v_i145_0)
                let v_arrayidx156: Int64 = try displaced(v_value295, addOffset(0, scaled(Int64(v_idxprom155), 8)))
                try store(v_arrayidx156, Int64(v_call153))
                v_inc158 = v_i145_0 &+ 1
                v_i145_0 = v_inc158
                block = 20
                continue
            case 22: // for.end159
                let v_lW: Int64 = try displaced(v_v, 56)
                try store(v_lW, Int64(0))
                let v_W: Int64 = try displaced(v_v, 64)
                try store(v_W, Int64(0))
                let v_blocksizes160: Int64 = try displaced(v_value4, 0)
                let v_arrayidx161: Int64 = try displaced(v_blocksizes160, 8)
                let v_value306: Int64 = try load(v_arrayidx161, Int64.self)
                let v_div162: Int64 = try signedDivision(v_value306, 2, remainder: false)
                let v_centerW: Int64 = try displaced(v_v, 80)
                try store(v_centerW, Int64(v_div162))
                let v_centerW163: Int64 = try displaced(v_v, 80)
                let v_value311: Int64 = try load(v_centerW163, Int64.self)
                let v_conv164: Int32 = Int32(truncatingIfNeeded: v_value311)
                let v_pcm_current: Int64 = try displaced(v_v, 36)
                try store(v_pcm_current, Int32(v_conv164))
                let v_floors: Int64 = try displaced(v_value4, 24)
                let v_value316: Int32 = try load(v_floors, Int32.self)
                let v_conv165: Int64 = Int64(truncatingIfNeeded: v_value316)
                let v_call166: Int64 = try port_calloc(v_conv165, 8)
                let v_flr: Int64 = try displaced(v_call, 88)
                try store(v_flr, Int64(v_call166))
                let v_residues: Int64 = try displaced(v_value4, 28)
                let v_value322: Int32 = try load(v_residues, Int32.self)
                let v_conv167: Int64 = Int64(truncatingIfNeeded: v_value322)
                let v_call168: Int64 = try port_calloc(v_conv167, 8)
                let v_residue: Int64 = try displaced(v_call, 96)
                try store(v_residue, Int64(v_call168))
                v_i_3 = 0
                block = 23
                continue
            case 23: // for.cond169
                let v_floors170: Int64 = try displaced(v_value4, 24)
                let v_value333: Int32 = try load(v_floors170, Int32.self)
                let v_cmp171: Bool = v_i_3 < v_value333
                if v_cmp171 {
                    block = 24
                    continue
                }
                v_i_4 = 0
                block = 25
                continue
            case 24: // for.body173
                let v_floor_type: Int64 = try displaced(v_value4, 1320)
                let v_idxprom174: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx175: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom174), 4)))
                let v_value340: Int32 = try load(v_arrayidx175, Int32.self)
                let v_idxprom176: Int64 = Int64(truncatingIfNeeded: v_value340)
                let v_arrayidx177: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom176), 8)))
                let v_value343: Int64 = try load(v_arrayidx177, Int64.self)
                let v_look: Int64 = try displaced(v_value343, 16)
                let v_value345: Int64 = try load(v_look, Int64.self)
                let v_floor_param: Int64 = try displaced(v_value4, 1576)
                let v_idxprom178: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx179: Int64 = try displaced(v_floor_param, addOffset(0, scaled(Int64(v_idxprom178), 8)))
                let v_value349: Int64 = try load(v_arrayidx179, Int64.self)
                let v_call180: Int64 = try dispatch_Int64_Int64_Int64(v_value345, v_v, v_value349)
                let v_flr181: Int64 = try displaced(v_call, 88)
                let v_value352: Int64 = try load(v_flr181, Int64.self)
                let v_idxprom182: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx183: Int64 = try displaced(v_value352, addOffset(0, scaled(Int64(v_idxprom182), 8)))
                try store(v_arrayidx183, Int64(v_call180))
                v_inc185 = v_i_3 &+ 1
                v_i_3 = v_inc185
                block = 23
                continue
            case 25: // for.cond187
                let v_residues188: Int64 = try displaced(v_value4, 28)
                let v_value361: Int32 = try load(v_residues188, Int32.self)
                let v_cmp189: Bool = v_i_4 < v_value361
                if v_cmp189 {
                    block = 26
                    continue
                }
                v_retval_0 = 0
                block = 33
                continue
            case 26: // for.body191
                let v_residue_type: Int64 = try displaced(v_value4, 2088)
                let v_idxprom192: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx193: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom192), 4)))
                let v_value367: Int32 = try load(v_arrayidx193, Int32.self)
                let v_idxprom194: Int64 = Int64(truncatingIfNeeded: v_value367)
                let v_arrayidx195: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom194), 8)))
                let v_value370: Int64 = try load(v_arrayidx195, Int64.self)
                let v_look196: Int64 = try displaced(v_value370, 16)
                let v_value372: Int64 = try load(v_look196, Int64.self)
                let v_residue_param: Int64 = try displaced(v_value4, 2344)
                let v_idxprom197: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx198: Int64 = try displaced(v_residue_param, addOffset(0, scaled(Int64(v_idxprom197), 8)))
                let v_value376: Int64 = try load(v_arrayidx198, Int64.self)
                let v_call199: Int64 = try dispatch_Int64_Int64_Int64(v_value372, v_v, v_value376)
                let v_residue200: Int64 = try displaced(v_call, 96)
                let v_value379: Int64 = try load(v_residue200, Int64.self)
                let v_idxprom201: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx202: Int64 = try displaced(v_value379, addOffset(0, scaled(Int64(v_idxprom201), 8)))
                try store(v_arrayidx202, Int64(v_call199))
                v_inc204 = v_i_4 &+ 1
                v_i_4 = v_inc204
                block = 25
                continue
            case 27: // abort_books
                v_i_5 = 0
                block = 28
                continue
            case 28: // for.cond206
                let v_books207: Int64 = try displaced(v_value4, 32)
                let v_value390: Int32 = try load(v_books207, Int32.self)
                let v_cmp208: Bool = v_i_5 < v_value390
                if v_cmp208 {
                    block = 29
                    continue
                }
                block = 32
                continue
            case 29: // for.body210
                let v_book_param211: Int64 = try displaced(v_value4, 2856)
                let v_idxprom212: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx213: Int64 = try displaced(v_book_param211, addOffset(0, scaled(Int64(v_idxprom212), 8)))
                let v_value398: Int64 = try load(v_arrayidx213, Int64.self)
                let v_cmp214: Bool = v_value398 != 0
                if v_cmp214 {
                    block = 30
                    continue
                }
                block = 31
                continue
            case 30: // if.then216
                let v_book_param217: Int64 = try displaced(v_value4, 2856)
                let v_idxprom218: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx219: Int64 = try displaced(v_book_param217, addOffset(0, scaled(Int64(v_idxprom218), 8)))
                let v_value405: Int64 = try load(v_arrayidx219, Int64.self)
                try port_vorbis_staticbook_destroy(v_value405)
                let v_book_param220: Int64 = try displaced(v_value4, 2856)
                let v_idxprom221: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx222: Int64 = try displaced(v_book_param220, addOffset(0, scaled(Int64(v_idxprom221), 8)))
                try store(v_arrayidx222, Int64(0))
                block = 31
                continue
            case 31: // for.inc224
                v_inc225 = v_i_5 &+ 1
                v_i_5 = v_inc225
                block = 28
                continue
            case 32: // for.end226
                try port_vorbis_dsp_clear(v_v)
                v_retval_0 = -1
                block = 33
                continue
            case 33: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__vorbis_block_alloc(_ v_vb: Int64, _ v_bytes: Int64) throws -> Int64 {
        var v_and: Int64 = 0
        let v_add: Int64 = v_bytes &+ 7
        v_and = v_add & -8
        let v_localtop: Int64 = try displaced(v_vb, 120)
        let v_value5: Int64 = try load(v_localtop, Int64.self)
        let v_add1: Int64 = v_and &+ v_value5
        let v_localalloc: Int64 = try displaced(v_vb, 128)
        let v_value8: Int64 = try load(v_localalloc, Int64.self)
        let v_cmp: Bool = v_add1 > v_value8
        if v_cmp {
            let v_localstore: Int64 = try displaced(v_vb, 112)
            let v_value15: Int64 = try load(v_localstore, Int64.self)
            let v_tobool: Bool = v_value15 != 0
            if v_tobool {
                let v_call: Int64 = try port_malloc(16)
                let v_localtop3: Int64 = try displaced(v_vb, 120)
                let v_value23: Int64 = try load(v_localtop3, Int64.self)
                let v_totaluse: Int64 = try displaced(v_vb, 136)
                let v_value25: Int64 = try load(v_totaluse, Int64.self)
                let v_add4: Int64 = v_value25 &+ v_value23
                try store(v_totaluse, Int64(v_add4))
                let v_reap: Int64 = try displaced(v_vb, 144)
                let v_value29: Int64 = try load(v_reap, Int64.self)
                let v_next: Int64 = try displaced(v_call, 8)
                try store(v_next, Int64(v_value29))
                let v_localstore5: Int64 = try displaced(v_vb, 112)
                let v_value33: Int64 = try load(v_localstore5, Int64.self)
                let v_ptr: Int64 = try displaced(v_call, 0)
                try store(v_ptr, Int64(v_value33))
                let v_reap6: Int64 = try displaced(v_vb, 144)
                try store(v_reap6, Int64(v_call))
            } else {
            }
            let v_localalloc7: Int64 = try displaced(v_vb, 128)
            try store(v_localalloc7, Int64(v_and))
            let v_localalloc8: Int64 = try displaced(v_vb, 128)
            let v_value42: Int64 = try load(v_localalloc8, Int64.self)
            let v_call9: Int64 = try port_malloc(v_value42)
            let v_localstore10: Int64 = try displaced(v_vb, 112)
            try store(v_localstore10, Int64(v_call9))
            let v_localtop11: Int64 = try displaced(v_vb, 120)
            try store(v_localtop11, Int64(0))
        } else {
        }
        let v_localstore13: Int64 = try displaced(v_vb, 112)
        let v_value50: Int64 = try load(v_localstore13, Int64.self)
        let v_localtop14: Int64 = try displaced(v_vb, 120)
        let v_value52: Int64 = try load(v_localtop14, Int64.self)
        let v_add_ptr: Int64 = try displaced(v_value50, addOffset(0, scaled(Int64(v_value52), 1)))
        let v_localtop15: Int64 = try displaced(v_vb, 120)
        let v_value55: Int64 = try load(v_localtop15, Int64.self)
        let v_add16: Int64 = v_value55 &+ v_and
        try store(v_localtop15, Int64(v_add16))
        return v_add_ptr
    }

    func port__vorbis_block_ripcord(_ v_vb: Int64) throws -> Void {
        var v_reap_0: Int64 = 0
        var v_value2: Int64 = 0
        var v_value8: Int64 = 0
        let v_reap1: Int64 = try displaced(v_vb, 144)
        v_value2 = try load(v_reap1, Int64.self)
        v_reap_0 = v_value2
        loop1: while true {
            let v_tobool: Bool = v_reap_0 != 0
            if v_tobool {
                let v_next2: Int64 = try displaced(v_reap_0, 8)
                v_value8 = try load(v_next2, Int64.self)
                let v_ptr: Int64 = try displaced(v_reap_0, 0)
                let v_value14: Int64 = try load(v_ptr, Int64.self)
                try port_free(v_value14)
                try port_llvm_memset_p0_i64(v_reap_0, 0, 16, false)
                try port_free(v_reap_0)
                v_reap_0 = v_value8
                continue loop1
            } else {
                break loop1
            }
        }
        let v_totaluse: Int64 = try displaced(v_vb, 136)
        let v_value22: Int64 = try load(v_totaluse, Int64.self)
        let v_tobool3: Bool = v_value22 != 0
        if v_tobool3 {
            let v_localstore: Int64 = try displaced(v_vb, 112)
            let v_value28: Int64 = try load(v_localstore, Int64.self)
            let v_totaluse4: Int64 = try displaced(v_vb, 136)
            let v_value30: Int64 = try load(v_totaluse4, Int64.self)
            let v_localalloc: Int64 = try displaced(v_vb, 128)
            let v_value32: Int64 = try load(v_localalloc, Int64.self)
            let v_add: Int64 = v_value30 &+ v_value32
            let v_call: Int64 = try port_realloc(v_value28, v_add)
            let v_localstore5: Int64 = try displaced(v_vb, 112)
            try store(v_localstore5, Int64(v_call))
            let v_totaluse6: Int64 = try displaced(v_vb, 136)
            let v_value39: Int64 = try load(v_totaluse6, Int64.self)
            let v_localalloc7: Int64 = try displaced(v_vb, 128)
            let v_value41: Int64 = try load(v_localalloc7, Int64.self)
            let v_add8: Int64 = v_value41 &+ v_value39
            try store(v_localalloc7, Int64(v_add8))
            let v_totaluse9: Int64 = try displaced(v_vb, 136)
            try store(v_totaluse9, Int64(0))
        } else {
        }
        let v_localtop: Int64 = try displaced(v_vb, 120)
        try store(v_localtop, Int64(0))
        let v_reap10: Int64 = try displaced(v_vb, 144)
        try store(v_reap10, Int64(0))
        return
    }

    @_spi(Port) public func port_vorbis_analysis_blockout(_ v_v: Int64, _ v_vb: Int64) throws -> Int32 {
        var v_add30: Int64 = 0
        var v_call: Int64 = 0
        var v_conv132: Int32 = 0
        var v_conv135: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc115: Int32 = 0
        var v_inc158: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_sub: Int64 = 0
        var v_value20: Int64 = 0
        var v_value3: Int64 = 0
        var v_value5: Int64 = 0
        var v_value7: Int64 = 0
        var v_value9: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vi1: Int64 = try displaced(v_v, 8)
                v_value3 = try load(v_vi1, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value3, 48)
                v_value5 = try load(v_codec_setup, Int64.self)
                let v_backend_state: Int64 = try displaced(v_v, 136)
                v_value7 = try load(v_backend_state, Int64.self)
                let v_psy_g_look: Int64 = try displaced(v_value7, 112)
                v_value9 = try load(v_psy_g_look, Int64.self)
                let v_centerW: Int64 = try displaced(v_v, 80)
                let v_value11: Int64 = try load(v_centerW, Int64.self)
                let v_blocksizes: Int64 = try displaced(v_value5, 0)
                let v_W: Int64 = try displaced(v_v, 64)
                let v_value14: Int64 = try load(v_W, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value14), 8)))
                let v_value16: Int64 = try load(v_arrayidx, Int64.self)
                let v_div: Int64 = try signedDivision(v_value16, 2, remainder: false)
                v_sub = v_value11 &- v_div
                let v_internal: Int64 = try displaced(v_vb, 184)
                v_value20 = try load(v_internal, Int64.self)
                let v_preextrapolate: Int64 = try displaced(v_v, 44)
                let v_value22: Int32 = try load(v_preextrapolate, Int32.self)
                let v_tobool: Bool = v_value22 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_retval_0 = 0
                block = 36
                continue
            case 1: // if.end
                let v_eofflag: Int64 = try displaced(v_v, 48)
                let v_value29: Int32 = try load(v_eofflag, Int32.self)
                let v_cmp: Bool = v_value29 == -1
                if v_cmp {
                    v_retval_0 = 0
                    block = 36
                    continue
                }
                block = 2
                continue
            case 2: // if.end3
                v_call = try port__ve_envelope_search(v_v)
                let v_cmp4: Bool = v_call == -1
                if v_cmp4 {
                    block = 3
                    continue
                }
                block = 5
                continue
            case 3: // if.then5
                let v_eofflag6: Int64 = try displaced(v_v, 48)
                let v_value40: Int32 = try load(v_eofflag6, Int32.self)
                let v_cmp7: Bool = v_value40 == 0
                if v_cmp7 {
                    v_retval_0 = 0
                    block = 36
                    continue
                }
                block = 4
                continue
            case 4: // if.end9
                let v_nW: Int64 = try displaced(v_v, 72)
                try store(v_nW, Int64(0))
                block = 8
                continue
            case 5: // if.else
                let v_blocksizes10: Int64 = try displaced(v_value5, 0)
                let v_arrayidx11: Int64 = try displaced(v_blocksizes10, 0)
                let v_value50: Int64 = try load(v_arrayidx11, Int64.self)
                let v_blocksizes12: Int64 = try displaced(v_value5, 0)
                let v_arrayidx13: Int64 = try displaced(v_blocksizes12, 8)
                let v_value53: Int64 = try load(v_arrayidx13, Int64.self)
                let v_cmp14: Bool = v_value50 == v_value53
                if v_cmp14 {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // if.then15
                let v_nW16: Int64 = try displaced(v_v, 72)
                try store(v_nW16, Int64(0))
                block = 8
                continue
            case 7: // if.else17
                let v_nW18: Int64 = try displaced(v_v, 72)
                try store(v_nW18, Int64(v_call))
                block = 8
                continue
            case 8: // if.end20
                let v_centerW21: Int64 = try displaced(v_v, 80)
                let v_value65: Int64 = try load(v_centerW21, Int64.self)
                let v_blocksizes22: Int64 = try displaced(v_value5, 0)
                let v_W23: Int64 = try displaced(v_v, 64)
                let v_value68: Int64 = try load(v_W23, Int64.self)
                let v_arrayidx24: Int64 = try displaced(v_blocksizes22, addOffset(0, scaled(Int64(v_value68), 8)))
                let v_value70: Int64 = try load(v_arrayidx24, Int64.self)
                let v_div25: Int64 = try signedDivision(v_value70, 4, remainder: false)
                let v_add: Int64 = v_value65 &+ v_div25
                let v_blocksizes26: Int64 = try displaced(v_value5, 0)
                let v_nW27: Int64 = try displaced(v_v, 72)
                let v_value75: Int64 = try load(v_nW27, Int64.self)
                let v_arrayidx28: Int64 = try displaced(v_blocksizes26, addOffset(0, scaled(Int64(v_value75), 8)))
                let v_value77: Int64 = try load(v_arrayidx28, Int64.self)
                let v_div29: Int64 = try signedDivision(v_value77, 4, remainder: false)
                v_add30 = v_add &+ v_div29
                let v_blocksizes31: Int64 = try displaced(v_value5, 0)
                let v_nW32: Int64 = try displaced(v_v, 72)
                let v_value82: Int64 = try load(v_nW32, Int64.self)
                let v_arrayidx33: Int64 = try displaced(v_blocksizes31, addOffset(0, scaled(Int64(v_value82), 8)))
                let v_value84: Int64 = try load(v_arrayidx33, Int64.self)
                let v_div34: Int64 = try signedDivision(v_value84, 2, remainder: false)
                let v_add35: Int64 = v_add30 &+ v_div34
                let v_pcm_current: Int64 = try displaced(v_v, 36)
                let v_value88: Int32 = try load(v_pcm_current, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value88)
                let v_cmp36: Bool = v_conv < v_add35
                if v_cmp36 {
                    v_retval_0 = 0
                    block = 36
                    continue
                }
                block = 9
                continue
            case 9: // if.end39
                try port__vorbis_block_ripcord(v_vb)
                let v_lW: Int64 = try displaced(v_v, 56)
                let v_value96: Int64 = try load(v_lW, Int64.self)
                let v_lW40: Int64 = try displaced(v_vb, 48)
                try store(v_lW40, Int64(v_value96))
                let v_W41: Int64 = try displaced(v_v, 64)
                let v_value100: Int64 = try load(v_W41, Int64.self)
                let v_W42: Int64 = try displaced(v_vb, 56)
                try store(v_W42, Int64(v_value100))
                let v_nW43: Int64 = try displaced(v_v, 72)
                let v_value104: Int64 = try load(v_nW43, Int64.self)
                let v_nW44: Int64 = try displaced(v_vb, 64)
                try store(v_nW44, Int64(v_value104))
                let v_W45: Int64 = try displaced(v_v, 64)
                let v_value108: Int64 = try load(v_W45, Int64.self)
                let v_tobool46: Bool = v_value108 != 0
                if v_tobool46 {
                    block = 10
                    continue
                }
                block = 14
                continue
            case 10: // if.then47
                let v_lW48: Int64 = try displaced(v_v, 56)
                let v_value114: Int64 = try load(v_lW48, Int64.self)
                let v_tobool49: Bool = v_value114 != 0
                if v_tobool49 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // lor.lhs.false
                let v_nW50: Int64 = try displaced(v_v, 72)
                let v_value120: Int64 = try load(v_nW50, Int64.self)
                let v_tobool51: Bool = v_value120 != 0
                if v_tobool51 {
                    block = 13
                    continue
                }
                block = 12
                continue
            case 12: // if.then52
                let v_blocktype: Int64 = try displaced(v_value20, 12)
                try store(v_blocktype, Int32(0))
                block = 17
                continue
            case 13: // if.else53
                let v_blocktype54: Int64 = try displaced(v_value20, 12)
                try store(v_blocktype54, Int32(1))
                block = 17
                continue
            case 14: // if.else56
                let v_call57: Int32 = try port__ve_envelope_mark(v_v)
                let v_tobool58: Bool = v_call57 != 0
                if v_tobool58 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then59
                let v_blocktype60: Int64 = try displaced(v_value20, 12)
                try store(v_blocktype60, Int32(0))
                block = 17
                continue
            case 16: // if.else61
                let v_blocktype62: Int64 = try displaced(v_value20, 12)
                try store(v_blocktype62, Int32(1))
                block = 17
                continue
            case 17: // if.end64
                let v_vd: Int64 = try displaced(v_vb, 104)
                try store(v_vd, Int64(v_v))
                let v_sequence: Int64 = try displaced(v_v, 96)
                let v_value146: Int64 = try load(v_sequence, Int64.self)
                let v_inc: Int64 = v_value146 &+ 1
                try store(v_sequence, Int64(v_inc))
                let v_sequence65: Int64 = try displaced(v_vb, 96)
                try store(v_sequence65, Int64(v_value146))
                let v_granulepos: Int64 = try displaced(v_v, 88)
                let v_value152: Int64 = try load(v_granulepos, Int64.self)
                let v_granulepos66: Int64 = try displaced(v_vb, 88)
                try store(v_granulepos66, Int64(v_value152))
                let v_blocksizes67: Int64 = try displaced(v_value5, 0)
                let v_W68: Int64 = try displaced(v_v, 64)
                let v_value157: Int64 = try load(v_W68, Int64.self)
                let v_arrayidx69: Int64 = try displaced(v_blocksizes67, addOffset(0, scaled(Int64(v_value157), 8)))
                let v_value159: Int64 = try load(v_arrayidx69, Int64.self)
                let v_conv70: Int32 = Int32(truncatingIfNeeded: v_value159)
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                try store(v_pcmend, Int32(v_conv70))
                let v_ampmax: Int64 = try displaced(v_value20, 8)
                let v_value164: Float = try load(v_ampmax, Float.self)
                let v_ampmax71: Int64 = try displaced(v_value9, 0)
                let v_value166: Float = try load(v_ampmax71, Float.self)
                let v_cmp72: Bool = v_value164 > v_value166
                if v_cmp72 {
                    block = 18
                    continue
                }
                block = 19
                continue
            case 18: // if.then74
                let v_ampmax75: Int64 = try displaced(v_value20, 8)
                let v_value172: Float = try load(v_ampmax75, Float.self)
                let v_ampmax76: Int64 = try displaced(v_value9, 0)
                try store(v_ampmax76, Float(v_value172))
                block = 19
                continue
            case 19: // if.end77
                let v_ampmax78: Int64 = try displaced(v_value9, 0)
                let v_value177: Float = try load(v_ampmax78, Float.self)
                let v_call79: Float = try port__vp_ampmax_decay(v_value177, v_v)
                let v_ampmax80: Int64 = try displaced(v_value9, 0)
                try store(v_ampmax80, Float(v_call79))
                let v_ampmax81: Int64 = try displaced(v_value9, 0)
                let v_value183: Float = try load(v_ampmax81, Float.self)
                let v_ampmax82: Int64 = try displaced(v_value20, 8)
                try store(v_ampmax82, Float(v_value183))
                let v_channels: Int64 = try displaced(v_value3, 4)
                let v_value187: Int32 = try load(v_channels, Int32.self)
                let v_conv83: Int64 = Int64(truncatingIfNeeded: v_value187)
                let v_mul: Int64 = 8 &* v_conv83
                let v_call84: Int64 = try port__vorbis_block_alloc(v_vb, v_mul)
                let v_pcm: Int64 = try displaced(v_vb, 0)
                try store(v_pcm, Int64(v_call84))
                let v_channels85: Int64 = try displaced(v_value3, 4)
                let v_value195: Int32 = try load(v_channels85, Int32.self)
                let v_conv86: Int64 = Int64(truncatingIfNeeded: v_value195)
                let v_mul87: Int64 = 8 &* v_conv86
                let v_call88: Int64 = try port__vorbis_block_alloc(v_vb, v_mul87)
                let v_pcmdelay: Int64 = try displaced(v_value20, 0)
                try store(v_pcmdelay, Int64(v_call88))
                v_i_0 = 0
                block = 20
                continue
            case 20: // for.cond
                let v_channels89: Int64 = try displaced(v_value3, 4)
                let v_value207: Int32 = try load(v_channels89, Int32.self)
                let v_cmp90: Bool = v_i_0 < v_value207
                if v_cmp90 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // for.body
                let v_pcmend92: Int64 = try displaced(v_vb, 72)
                let v_value212: Int32 = try load(v_pcmend92, Int32.self)
                let v_conv93: Int64 = Int64(truncatingIfNeeded: v_value212)
                let v_add94: Int64 = v_conv93 &+ v_sub
                let v_mul95: Int64 = v_add94 &* 4
                let v_call96: Int64 = try port__vorbis_block_alloc(v_vb, v_mul95)
                let v_pcmdelay97: Int64 = try displaced(v_value20, 0)
                let v_value218: Int64 = try load(v_pcmdelay97, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx98: Int64 = try displaced(v_value218, addOffset(0, scaled(Int64(v_idxprom), 8)))
                try store(v_arrayidx98, Int64(v_call96))
                let v_pcmdelay99: Int64 = try displaced(v_value20, 0)
                let v_value223: Int64 = try load(v_pcmdelay99, Int64.self)
                let v_idxprom100: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx101: Int64 = try displaced(v_value223, addOffset(0, scaled(Int64(v_idxprom100), 8)))
                let v_value226: Int64 = try load(v_arrayidx101, Int64.self)
                let v_pcm102: Int64 = try displaced(v_v, 16)
                let v_value228: Int64 = try load(v_pcm102, Int64.self)
                let v_idxprom103: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx104: Int64 = try displaced(v_value228, addOffset(0, scaled(Int64(v_idxprom103), 8)))
                let v_value231: Int64 = try load(v_arrayidx104, Int64.self)
                let v_pcmend105: Int64 = try displaced(v_vb, 72)
                let v_value233: Int32 = try load(v_pcmend105, Int32.self)
                let v_conv106: Int64 = Int64(truncatingIfNeeded: v_value233)
                let v_add107: Int64 = v_conv106 &+ v_sub
                let v_mul108: Int64 = v_add107 &* 4
                try port_llvm_memcpy_p0_p0_i64(v_value226, v_value231, v_mul108, false)
                let v_pcmdelay109: Int64 = try displaced(v_value20, 0)
                let v_value240: Int64 = try load(v_pcmdelay109, Int64.self)
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx111: Int64 = try displaced(v_value240, addOffset(0, scaled(Int64(v_idxprom110), 8)))
                let v_value243: Int64 = try load(v_arrayidx111, Int64.self)
                let v_add_ptr: Int64 = try displaced(v_value243, addOffset(0, scaled(Int64(v_sub), 4)))
                let v_pcm112: Int64 = try displaced(v_vb, 0)
                let v_value246: Int64 = try load(v_pcm112, Int64.self)
                let v_idxprom113: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx114: Int64 = try displaced(v_value246, addOffset(0, scaled(Int64(v_idxprom113), 8)))
                try store(v_arrayidx114, Int64(v_add_ptr))
                v_inc115 = v_i_0 &+ 1
                v_i_0 = v_inc115
                block = 20
                continue
            case 22: // for.end
                let v_eofflag116: Int64 = try displaced(v_v, 48)
                let v_value252: Int32 = try load(v_eofflag116, Int32.self)
                let v_tobool117: Bool = v_value252 != 0
                if v_tobool117 {
                    block = 23
                    continue
                }
                block = 25
                continue
            case 23: // if.then118
                let v_centerW119: Int64 = try displaced(v_v, 80)
                let v_value258: Int64 = try load(v_centerW119, Int64.self)
                let v_eofflag120: Int64 = try displaced(v_v, 48)
                let v_value260: Int32 = try load(v_eofflag120, Int32.self)
                let v_conv121: Int64 = Int64(truncatingIfNeeded: v_value260)
                let v_cmp122: Bool = v_value258 >= v_conv121
                if v_cmp122 {
                    block = 24
                    continue
                }
                block = 25
                continue
            case 24: // if.then124
                let v_eofflag125: Int64 = try displaced(v_v, 48)
                try store(v_eofflag125, Int32(-1))
                let v_eofflag126: Int64 = try displaced(v_vb, 80)
                try store(v_eofflag126, Int32(1))
                v_retval_0 = 1
                block = 36
                continue
            case 25: // if.end128
                let v_blocksizes129: Int64 = try displaced(v_value5, 0)
                let v_arrayidx130: Int64 = try displaced(v_blocksizes129, 8)
                let v_value272: Int64 = try load(v_arrayidx130, Int64.self)
                let v_div131: Int64 = try signedDivision(v_value272, 2, remainder: false)
                v_conv132 = Int32(truncatingIfNeeded: v_div131)
                let v_conv133: Int64 = Int64(truncatingIfNeeded: v_conv132)
                let v_sub134: Int64 = v_add30 &- v_conv133
                v_conv135 = Int32(truncatingIfNeeded: v_sub134)
                let v_cmp136: Bool = v_conv135 > 0
                if v_cmp136 {
                    block = 26
                    continue
                }
                v_retval_0 = 1
                block = 36
                continue
            case 26: // if.then138
                let v_ve: Int64 = try displaced(v_value7, 0)
                let v_value282: Int64 = try load(v_ve, Int64.self)
                let v_conv139: Int64 = Int64(truncatingIfNeeded: v_conv135)
                try port__ve_envelope_shift(v_value282, v_conv139)
                let v_pcm_current140: Int64 = try displaced(v_v, 36)
                let v_value287: Int32 = try load(v_pcm_current140, Int32.self)
                let v_sub141: Int32 = v_value287 &- v_conv135
                try store(v_pcm_current140, Int32(v_sub141))
                v_i_1 = 0
                block = 27
                continue
            case 27: // for.cond142
                let v_channels143: Int64 = try displaced(v_value3, 4)
                let v_value296: Int32 = try load(v_channels143, Int32.self)
                let v_cmp144: Bool = v_i_1 < v_value296
                if v_cmp144 {
                    block = 28
                    continue
                }
                block = 29
                continue
            case 28: // for.body146
                let v_pcm147: Int64 = try displaced(v_v, 16)
                let v_value301: Int64 = try load(v_pcm147, Int64.self)
                let v_idxprom148: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx149: Int64 = try displaced(v_value301, addOffset(0, scaled(Int64(v_idxprom148), 8)))
                let v_value304: Int64 = try load(v_arrayidx149, Int64.self)
                let v_pcm150: Int64 = try displaced(v_v, 16)
                let v_value306: Int64 = try load(v_pcm150, Int64.self)
                let v_idxprom151: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx152: Int64 = try displaced(v_value306, addOffset(0, scaled(Int64(v_idxprom151), 8)))
                let v_value309: Int64 = try load(v_arrayidx152, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_conv135)
                let v_add_ptr153: Int64 = try displaced(v_value309, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_pcm_current154: Int64 = try displaced(v_v, 36)
                let v_value313: Int32 = try load(v_pcm_current154, Int32.self)
                let v_conv155: Int64 = Int64(truncatingIfNeeded: v_value313)
                let v_mul156: Int64 = v_conv155 &* 4
                try port_llvm_memmove_p0_p0_i64(v_value304, v_add_ptr153, v_mul156, false)
                v_inc158 = v_i_1 &+ 1
                v_i_1 = v_inc158
                block = 27
                continue
            case 29: // for.end159
                let v_W160: Int64 = try displaced(v_v, 64)
                let v_value320: Int64 = try load(v_W160, Int64.self)
                let v_lW161: Int64 = try displaced(v_v, 56)
                try store(v_lW161, Int64(v_value320))
                let v_nW162: Int64 = try displaced(v_v, 72)
                let v_value324: Int64 = try load(v_nW162, Int64.self)
                let v_W163: Int64 = try displaced(v_v, 64)
                try store(v_W163, Int64(v_value324))
                let v_conv164: Int64 = Int64(truncatingIfNeeded: v_conv132)
                let v_centerW165: Int64 = try displaced(v_v, 80)
                try store(v_centerW165, Int64(v_conv164))
                let v_eofflag166: Int64 = try displaced(v_v, 48)
                let v_value331: Int32 = try load(v_eofflag166, Int32.self)
                let v_tobool167: Bool = v_value331 != 0
                if v_tobool167 {
                    block = 30
                    continue
                }
                block = 35
                continue
            case 30: // if.then168
                let v_eofflag169: Int64 = try displaced(v_v, 48)
                let v_value337: Int32 = try load(v_eofflag169, Int32.self)
                let v_sub170: Int32 = v_value337 &- v_conv135
                try store(v_eofflag169, Int32(v_sub170))
                let v_eofflag171: Int64 = try displaced(v_v, 48)
                let v_value341: Int32 = try load(v_eofflag171, Int32.self)
                let v_cmp172: Bool = v_value341 <= 0
                if v_cmp172 {
                    block = 31
                    continue
                }
                block = 32
                continue
            case 31: // if.then174
                let v_eofflag175: Int64 = try displaced(v_v, 48)
                try store(v_eofflag175, Int32(-1))
                block = 32
                continue
            case 32: // if.end176
                let v_centerW177: Int64 = try displaced(v_v, 80)
                let v_value350: Int64 = try load(v_centerW177, Int64.self)
                let v_eofflag178: Int64 = try displaced(v_v, 48)
                let v_value352: Int32 = try load(v_eofflag178, Int32.self)
                let v_conv179: Int64 = Int64(truncatingIfNeeded: v_value352)
                let v_cmp180: Bool = v_value350 >= v_conv179
                if v_cmp180 {
                    block = 33
                    continue
                }
                block = 34
                continue
            case 33: // if.then182
                let v_conv183: Int64 = Int64(truncatingIfNeeded: v_conv135)
                let v_centerW184: Int64 = try displaced(v_v, 80)
                let v_value360: Int64 = try load(v_centerW184, Int64.self)
                let v_eofflag185: Int64 = try displaced(v_v, 48)
                let v_value362: Int32 = try load(v_eofflag185, Int32.self)
                let v_conv186: Int64 = Int64(truncatingIfNeeded: v_value362)
                let v_sub187: Int64 = v_value360 &- v_conv186
                let v_sub188: Int64 = v_conv183 &- v_sub187
                let v_granulepos189: Int64 = try displaced(v_v, 88)
                let v_value367: Int64 = try load(v_granulepos189, Int64.self)
                let v_add190: Int64 = v_value367 &+ v_sub188
                try store(v_granulepos189, Int64(v_add190))
                v_retval_0 = 1
                block = 36
                continue
            case 34: // if.else191
                let v_conv192: Int64 = Int64(truncatingIfNeeded: v_conv135)
                let v_granulepos193: Int64 = try displaced(v_v, 88)
                let v_value373: Int64 = try load(v_granulepos193, Int64.self)
                let v_add194: Int64 = v_value373 &+ v_conv192
                try store(v_granulepos193, Int64(v_add194))
                v_retval_0 = 1
                block = 36
                continue
            case 35: // if.else196
                let v_conv197: Int64 = Int64(truncatingIfNeeded: v_conv135)
                let v_granulepos198: Int64 = try displaced(v_v, 88)
                let v_value379: Int64 = try load(v_granulepos198, Int64.self)
                let v_add199: Int64 = v_value379 &+ v_conv197
                try store(v_granulepos198, Int64(v_add199))
                v_retval_0 = 1
                block = 36
                continue
            case 36: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_analysis_buffer(_ v_v: Int64, _ v_vals: Int32) throws -> Int64 {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc38: Int32 = 0
        var v_value3: Int64 = 0
        var v_value5: Int64 = 0
        let v_vi1: Int64 = try displaced(v_v, 8)
        v_value3 = try load(v_vi1, Int64.self)
        let v_backend_state: Int64 = try displaced(v_v, 136)
        v_value5 = try load(v_backend_state, Int64.self)
        let v_header: Int64 = try displaced(v_value5, 120)
        let v_value7: Int64 = try load(v_header, Int64.self)
        let v_tobool: Bool = v_value7 != 0
        if v_tobool {
            let v_header2: Int64 = try displaced(v_value5, 120)
            let v_value14: Int64 = try load(v_header2, Int64.self)
            try port_free(v_value14)
        } else {
        }
        let v_header3: Int64 = try displaced(v_value5, 120)
        try store(v_header3, Int64(0))
        let v_header1: Int64 = try displaced(v_value5, 128)
        let v_value21: Int64 = try load(v_header1, Int64.self)
        let v_tobool4: Bool = v_value21 != 0
        if v_tobool4 {
            let v_header16: Int64 = try displaced(v_value5, 128)
            let v_value27: Int64 = try load(v_header16, Int64.self)
            try port_free(v_value27)
        } else {
        }
        let v_header18: Int64 = try displaced(v_value5, 128)
        try store(v_header18, Int64(0))
        let v_header29: Int64 = try displaced(v_value5, 136)
        let v_value33: Int64 = try load(v_header29, Int64.self)
        let v_tobool10: Bool = v_value33 != 0
        if v_tobool10 {
            let v_header212: Int64 = try displaced(v_value5, 136)
            let v_value39: Int64 = try load(v_header212, Int64.self)
            try port_free(v_value39)
        } else {
        }
        let v_header214: Int64 = try displaced(v_value5, 136)
        try store(v_header214, Int64(0))
        let v_pcm_current: Int64 = try displaced(v_v, 36)
        let v_value45: Int32 = try load(v_pcm_current, Int32.self)
        let v_add: Int32 = v_value45 &+ v_vals
        let v_pcm_storage: Int64 = try displaced(v_v, 32)
        let v_value48: Int32 = try load(v_pcm_storage, Int32.self)
        let v_cmp: Bool = v_add >= v_value48
        if v_cmp {
            let v_pcm_current16: Int64 = try displaced(v_v, 36)
            let v_value54: Int32 = try load(v_pcm_current16, Int32.self)
            let v_mul: Int32 = v_vals &* 2
            let v_add17: Int32 = v_value54 &+ v_mul
            let v_pcm_storage18: Int64 = try displaced(v_v, 32)
            try store(v_pcm_storage18, Int32(v_add17))
            v_i_0 = 0
            loop8: while true {
                let v_channels: Int64 = try displaced(v_value3, 4)
                let v_value65: Int32 = try load(v_channels, Int32.self)
                let v_cmp19: Bool = v_i_0 < v_value65
                if v_cmp19 {
                    let v_pcm: Int64 = try displaced(v_v, 16)
                    let v_value69: Int64 = try load(v_pcm, Int64.self)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx: Int64 = try displaced(v_value69, addOffset(0, scaled(Int64(v_idxprom), 8)))
                    let v_value72: Int64 = try load(v_arrayidx, Int64.self)
                    let v_pcm_storage20: Int64 = try displaced(v_v, 32)
                    let v_value74: Int32 = try load(v_pcm_storage20, Int32.self)
                    let v_conv: Int64 = Int64(truncatingIfNeeded: v_value74)
                    let v_mul21: Int64 = v_conv &* 4
                    let v_call: Int64 = try port_realloc(v_value72, v_mul21)
                    let v_pcm22: Int64 = try displaced(v_v, 16)
                    let v_value80: Int64 = try load(v_pcm22, Int64.self)
                    let v_idxprom23: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx24: Int64 = try displaced(v_value80, addOffset(0, scaled(Int64(v_idxprom23), 8)))
                    try store(v_arrayidx24, Int64(v_call))
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop8
                } else {
                    break loop8
                }
            }
        } else {
        }
        v_i_1 = 0
        loop11: while true {
            let v_channels27: Int64 = try displaced(v_value3, 4)
            let v_value91: Int32 = try load(v_channels27, Int32.self)
            let v_cmp28: Bool = v_i_1 < v_value91
            if v_cmp28 {
                let v_pcm31: Int64 = try displaced(v_v, 16)
                let v_value96: Int64 = try load(v_pcm31, Int64.self)
                let v_idxprom32: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx33: Int64 = try displaced(v_value96, addOffset(0, scaled(Int64(v_idxprom32), 8)))
                let v_value99: Int64 = try load(v_arrayidx33, Int64.self)
                let v_pcm_current34: Int64 = try displaced(v_v, 36)
                let v_value101: Int32 = try load(v_pcm_current34, Int32.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value101)
                let v_add_ptr: Int64 = try displaced(v_value99, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_pcmret: Int64 = try displaced(v_v, 24)
                let v_value105: Int64 = try load(v_pcmret, Int64.self)
                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx36: Int64 = try displaced(v_value105, addOffset(0, scaled(Int64(v_idxprom35), 8)))
                try store(v_arrayidx36, Int64(v_add_ptr))
                v_inc38 = v_i_1 &+ 1
                v_i_1 = v_inc38
                continue loop11
            } else {
                break loop11
            }
        }
        let v_pcmret40: Int64 = try displaced(v_v, 24)
        let v_value111: Int64 = try load(v_pcmret40, Int64.self)
        return v_value111
    }

    @_spi(Port) public func port_vorbis_analysis_init(_ v_v: Int64, _ v_vi: Int64) throws -> Int32 {
        var v_retval_0: Int32 = 0
        let v_call: Int32 = try port__vds_shared_init(v_v, v_vi, 1)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            v_retval_0 = 1
        } else {
            let v_backend_state: Int64 = try displaced(v_v, 136)
            let v_value10: Int64 = try load(v_backend_state, Int64.self)
            let v_call1: Int64 = try port__vp_global_look(v_vi)
            let v_psy_g_look: Int64 = try displaced(v_value10, 112)
            try store(v_psy_g_look, Int64(v_call1))
            let v_call2: Int64 = try port_calloc(1, 280)
            let v_ve: Int64 = try displaced(v_value10, 0)
            try store(v_ve, Int64(v_call2))
            let v_ve3: Int64 = try displaced(v_value10, 0)
            let v_value20: Int64 = try load(v_ve3, Int64.self)
            try port__ve_envelope_init(v_value20, v_vi)
            let v_bms: Int64 = try displaced(v_value10, 144)
            try port_vorbis_bitrate_init(v_vi, v_bms)
            let v_sequence: Int64 = try displaced(v_v, 96)
            try store(v_sequence, Int64(3))
            v_retval_0 = 0
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_analysis_wrote(_ v_v: Int64, _ v_vals: Int32) throws -> Int32 {
        var v_conv19: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_n_0: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_value13: Int64 = 0
        var v_value3: Int64 = 0
        var v_value5: Int64 = 0
        var v_value74: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_vi1: Int64 = try displaced(v_v, 8)
        v_value3 = try load(v_vi1, Int64.self)
        let v_codec_setup: Int64 = try displaced(v_value3, 48)
        v_value5 = try load(v_codec_setup, Int64.self)
        let v_cmp: Bool = v_vals <= 0
        if v_cmp {
            let v_conv: Int64 = Int64(truncatingIfNeeded: 32)
            let v_mul: Int64 = v_conv &* 4
            v_value13 = try allocate(scaled(Int64(v_mul), 1))
            stack.append(v_value13)
            let v_preextrapolate: Int64 = try displaced(v_v, 44)
            let v_value15: Int32 = try load(v_preextrapolate, Int32.self)
            let v_tobool: Bool = v_value15 != 0
            if v_tobool {
            } else {
                try port__preextrapolate_helper(v_v)
            }
            let v_blocksizes: Int64 = try displaced(v_value5, 0)
            let v_arrayidx: Int64 = try displaced(v_blocksizes, 8)
            let v_value25: Int64 = try load(v_arrayidx, Int64.self)
            let v_mul3: Int64 = v_value25 &* 3
            let v_conv4: Int32 = Int32(truncatingIfNeeded: v_mul3)
            _ = try port_vorbis_analysis_buffer(v_v, v_conv4)
            let v_pcm_current: Int64 = try displaced(v_v, 36)
            let v_value31: Int32 = try load(v_pcm_current, Int32.self)
            let v_eofflag: Int64 = try displaced(v_v, 48)
            try store(v_eofflag, Int32(v_value31))
            let v_blocksizes5: Int64 = try displaced(v_value5, 0)
            let v_arrayidx6: Int64 = try displaced(v_blocksizes5, 8)
            let v_value36: Int64 = try load(v_arrayidx6, Int64.self)
            let v_mul7: Int64 = v_value36 &* 3
            let v_pcm_current8: Int64 = try displaced(v_v, 36)
            let v_value39: Int32 = try load(v_pcm_current8, Int32.self)
            let v_conv9: Int64 = Int64(truncatingIfNeeded: v_value39)
            let v_add: Int64 = v_conv9 &+ v_mul7
            let v_conv10: Int32 = Int32(truncatingIfNeeded: v_add)
            try store(v_pcm_current8, Int32(v_conv10))
            v_i_0 = 0
            loop4: while true {
                let v_channels: Int64 = try displaced(v_value3, 4)
                let v_value50: Int32 = try load(v_channels, Int32.self)
                let v_cmp11: Bool = v_i_0 < v_value50
                if v_cmp11 {
                    let v_eofflag13: Int64 = try displaced(v_v, 48)
                    let v_value56: Int32 = try load(v_eofflag13, Int32.self)
                    let v_mul14: Int32 = 32 &* 2
                    let v_cmp15: Bool = v_value56 > v_mul14
                    if v_cmp15 {
                        let v_eofflag18: Int64 = try displaced(v_v, 48)
                        let v_value63: Int32 = try load(v_eofflag18, Int32.self)
                        v_conv19 = Int64(truncatingIfNeeded: v_value63)
                        let v_blocksizes20: Int64 = try displaced(v_value5, 0)
                        let v_arrayidx21: Int64 = try displaced(v_blocksizes20, 8)
                        let v_value67: Int64 = try load(v_arrayidx21, Int64.self)
                        let v_cmp22: Bool = v_conv19 > v_value67
                        if v_cmp22 {
                            let v_blocksizes25: Int64 = try displaced(v_value5, 0)
                            let v_arrayidx26: Int64 = try displaced(v_blocksizes25, 8)
                            v_value74 = try load(v_arrayidx26, Int64.self)
                            v_n_0 = v_value74
                        } else {
                            v_n_0 = v_conv19
                        }
                        let v_pcm: Int64 = try displaced(v_v, 16)
                        let v_value78: Int64 = try load(v_pcm, Int64.self)
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx28: Int64 = try displaced(v_value78, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        let v_value81: Int64 = try load(v_arrayidx28, Int64.self)
                        let v_eofflag29: Int64 = try displaced(v_v, 48)
                        let v_value83: Int32 = try load(v_eofflag29, Int32.self)
                        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value83)
                        let v_add_ptr: Int64 = try displaced(v_value81, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                        let v_idx_neg: Int64 = 0 &- v_n_0
                        let v_add_ptr30: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idx_neg), 4)))
                        let v_conv31: Int32 = Int32(truncatingIfNeeded: v_n_0)
                        _ = try port_vorbis_lpc_from_data(v_add_ptr30, v_value13, v_conv31, 32)
                        let v_pcm33: Int64 = try displaced(v_v, 16)
                        let v_value92: Int64 = try load(v_pcm33, Int64.self)
                        let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx35: Int64 = try displaced(v_value92, addOffset(0, scaled(Int64(v_idxprom34), 8)))
                        let v_value95: Int64 = try load(v_arrayidx35, Int64.self)
                        let v_eofflag36: Int64 = try displaced(v_v, 48)
                        let v_value97: Int32 = try load(v_eofflag36, Int32.self)
                        let v_idx_ext37: Int64 = Int64(truncatingIfNeeded: v_value97)
                        let v_add_ptr38: Int64 = try displaced(v_value95, addOffset(0, scaled(Int64(v_idx_ext37), 4)))
                        let v_idx_ext39: Int64 = Int64(truncatingIfNeeded: 32)
                        let v_idx_neg40: Int64 = 0 &- v_idx_ext39
                        let v_add_ptr41: Int64 = try displaced(v_add_ptr38, addOffset(0, scaled(Int64(v_idx_neg40), 4)))
                        let v_pcm42: Int64 = try displaced(v_v, 16)
                        let v_value104: Int64 = try load(v_pcm42, Int64.self)
                        let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx44: Int64 = try displaced(v_value104, addOffset(0, scaled(Int64(v_idxprom43), 8)))
                        let v_value107: Int64 = try load(v_arrayidx44, Int64.self)
                        let v_eofflag45: Int64 = try displaced(v_v, 48)
                        let v_value109: Int32 = try load(v_eofflag45, Int32.self)
                        let v_idx_ext46: Int64 = Int64(truncatingIfNeeded: v_value109)
                        let v_add_ptr47: Int64 = try displaced(v_value107, addOffset(0, scaled(Int64(v_idx_ext46), 4)))
                        let v_pcm_current48: Int64 = try displaced(v_v, 36)
                        let v_value113: Int32 = try load(v_pcm_current48, Int32.self)
                        let v_eofflag49: Int64 = try displaced(v_v, 48)
                        let v_value115: Int32 = try load(v_eofflag49, Int32.self)
                        let v_sub: Int32 = v_value113 &- v_value115
                        let v_conv50: Int64 = Int64(truncatingIfNeeded: v_sub)
                        try port_vorbis_lpc_predict(v_value13, v_add_ptr41, 32, v_add_ptr47, v_conv50)
                    } else {
                        let v_pcm51: Int64 = try displaced(v_v, 16)
                        let v_value122: Int64 = try load(v_pcm51, Int64.self)
                        let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx53: Int64 = try displaced(v_value122, addOffset(0, scaled(Int64(v_idxprom52), 8)))
                        let v_value125: Int64 = try load(v_arrayidx53, Int64.self)
                        let v_eofflag54: Int64 = try displaced(v_v, 48)
                        let v_value127: Int32 = try load(v_eofflag54, Int32.self)
                        let v_idx_ext55: Int64 = Int64(truncatingIfNeeded: v_value127)
                        let v_add_ptr56: Int64 = try displaced(v_value125, addOffset(0, scaled(Int64(v_idx_ext55), 4)))
                        let v_pcm_current57: Int64 = try displaced(v_v, 36)
                        let v_value131: Int32 = try load(v_pcm_current57, Int32.self)
                        let v_eofflag58: Int64 = try displaced(v_v, 48)
                        let v_value133: Int32 = try load(v_eofflag58, Int32.self)
                        let v_sub59: Int32 = v_value131 &- v_value133
                        let v_conv60: Int64 = Int64(truncatingIfNeeded: v_sub59)
                        let v_mul61: Int64 = v_conv60 &* 4
                        try port_llvm_memset_p0_i64(v_add_ptr56, 0, v_mul61, false)
                    }
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop4
                } else {
                    v_retval_0 = 0
                    break loop4
                }
            }
        } else {
            let v_pcm_current64: Int64 = try displaced(v_v, 36)
            let v_value142: Int32 = try load(v_pcm_current64, Int32.self)
            let v_add65: Int32 = v_value142 &+ v_vals
            let v_pcm_storage: Int64 = try displaced(v_v, 32)
            let v_value145: Int32 = try load(v_pcm_storage, Int32.self)
            let v_cmp66: Bool = v_add65 > v_value145
            if v_cmp66 {
                v_retval_0 = -131
            } else {
                let v_pcm_current70: Int64 = try displaced(v_v, 36)
                let v_value150: Int32 = try load(v_pcm_current70, Int32.self)
                let v_add71: Int32 = v_value150 &+ v_vals
                try store(v_pcm_current70, Int32(v_add71))
                let v_preextrapolate72: Int64 = try displaced(v_v, 44)
                let v_value154: Int32 = try load(v_preextrapolate72, Int32.self)
                let v_tobool73: Bool = v_value154 != 0
                if v_tobool73 {
                    v_retval_0 = 0
                } else {
                    let v_pcm_current74: Int64 = try displaced(v_v, 36)
                    let v_value159: Int32 = try load(v_pcm_current74, Int32.self)
                    let v_conv75: Int64 = Int64(truncatingIfNeeded: v_value159)
                    let v_centerW: Int64 = try displaced(v_v, 80)
                    let v_value162: Int64 = try load(v_centerW, Int64.self)
                    let v_sub76: Int64 = v_conv75 &- v_value162
                    let v_blocksizes77: Int64 = try displaced(v_value5, 0)
                    let v_arrayidx78: Int64 = try displaced(v_blocksizes77, 8)
                    let v_value166: Int64 = try load(v_arrayidx78, Int64.self)
                    let v_cmp79: Bool = v_sub76 > v_value166
                    if v_cmp79 {
                        try port__preextrapolate_helper(v_v)
                        v_retval_0 = 0
                    } else {
                        v_retval_0 = 0
                    }
                }
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_block_clear(_ v_vb: Int64) throws -> Int32 {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_value2: Int64 = 0
        let v_internal: Int64 = try displaced(v_vb, 184)
        v_value2 = try load(v_internal, Int64.self)
        try port__vorbis_block_ripcord(v_vb)
        let v_localstore: Int64 = try displaced(v_vb, 112)
        let v_value6: Int64 = try load(v_localstore, Int64.self)
        let v_tobool: Bool = v_value6 != 0
        if v_tobool {
            let v_localstore1: Int64 = try displaced(v_vb, 112)
            let v_value13: Int64 = try load(v_localstore1, Int64.self)
            try port_free(v_value13)
        } else {
        }
        let v_tobool2: Bool = v_value2 != 0
        if v_tobool2 {
            v_i_0 = 0
            loop3: while true {
                let v_cmp: Bool = v_i_0 < 15
                if v_cmp {
                    let v_packetblob: Int64 = try displaced(v_value2, 16)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx: Int64 = try displaced(v_packetblob, addOffset(0, scaled(Int64(v_idxprom), 8)))
                    let v_value31: Int64 = try load(v_arrayidx, Int64.self)
                    try port_oggpack_writeclear(v_value31)
                    let v_cmp4: Bool = v_i_0 != 7
                    if v_cmp4 {
                        let v_packetblob6: Int64 = try displaced(v_value2, 16)
                        let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx8: Int64 = try displaced(v_packetblob6, addOffset(0, scaled(Int64(v_idxprom7), 8)))
                        let v_value40: Int64 = try load(v_arrayidx8, Int64.self)
                        try port_free(v_value40)
                    } else {
                    }
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop3
                } else {
                    break loop3
                }
            }
            try port_free(v_value2)
        } else {
        }
        try port_llvm_memset_p0_i64(v_vb, 0, 192, false)
        return 0
    }

    @_spi(Port) public func port_vorbis_block_init(_ v_v: Int64, _ v_vb: Int64) throws -> Int32 {
        var v_call: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        try port_llvm_memset_p0_i64(v_vb, 0, 192, false)
        let v_vd: Int64 = try displaced(v_vb, 104)
        try store(v_vd, Int64(v_v))
        let v_localalloc: Int64 = try displaced(v_vb, 128)
        try store(v_localalloc, Int64(0))
        let v_localstore: Int64 = try displaced(v_vb, 112)
        try store(v_localstore, Int64(0))
        let v_analysisp: Int64 = try displaced(v_v, 0)
        let v_value11: Int32 = try load(v_analysisp, Int32.self)
        let v_tobool: Bool = v_value11 != 0
        if v_tobool {
            v_call = try port_calloc(1, 136)
            let v_internal: Int64 = try displaced(v_vb, 184)
            try store(v_internal, Int64(v_call))
            let v_ampmax: Int64 = try displaced(v_call, 8)
            try store(v_ampmax, Float(Float(bitPattern: 3323739136)))
            v_i_0 = 0
            loop2: while true {
                let v_cmp: Bool = v_i_0 < 15
                if v_cmp {
                    let v_cmp1: Bool = v_i_0 == 7
                    if v_cmp1 {
                        let v_opb: Int64 = try displaced(v_vb, 8)
                        let v_packetblob: Int64 = try displaced(v_call, 16)
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx: Int64 = try displaced(v_packetblob, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        try store(v_arrayidx, Int64(v_opb))
                    } else {
                        let v_call3: Int64 = try port_calloc(1, 40)
                        let v_packetblob4: Int64 = try displaced(v_call, 16)
                        let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx6: Int64 = try displaced(v_packetblob4, addOffset(0, scaled(Int64(v_idxprom5), 8)))
                        try store(v_arrayidx6, Int64(v_call3))
                    }
                    let v_packetblob7: Int64 = try displaced(v_call, 16)
                    let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx9: Int64 = try displaced(v_packetblob7, addOffset(0, scaled(Int64(v_idxprom8), 8)))
                    let v_value50: Int64 = try load(v_arrayidx9, Int64.self)
                    try port_oggpack_writeinit(v_value50)
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop2
                } else {
                    break loop2
                }
            }
        } else {
        }
        return 0
    }

    @_spi(Port) public func port_vorbis_dsp_clear(_ v_v: Int64) throws -> Void {
        var v_cond: Int64 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc106: Int32 = 0
        var v_inc62: Int32 = 0
        var v_inc76: Int32 = 0
        var v_value13: Int64 = 0
        var v_value17: Int64 = 0
        var v_value7: Int64 = 0
        let v_tobool: Bool = v_v != 0
        if v_tobool {
            let v_vi1: Int64 = try displaced(v_v, 8)
            v_value7 = try load(v_vi1, Int64.self)
            let v_tobool2: Bool = v_value7 != 0
            if v_tobool2 {
                let v_codec_setup: Int64 = try displaced(v_value7, 48)
                v_value13 = try load(v_codec_setup, Int64.self)
                v_cond = v_value13
            } else {
                v_cond = 0
            }
            let v_backend_state: Int64 = try displaced(v_v, 136)
            v_value17 = try load(v_backend_state, Int64.self)
            let v_tobool3: Bool = v_value17 != 0
            if v_tobool3 {
                let v_ve: Int64 = try displaced(v_value17, 0)
                let v_value23: Int64 = try load(v_ve, Int64.self)
                let v_tobool5: Bool = v_value23 != 0
                if v_tobool5 {
                    let v_ve7: Int64 = try displaced(v_value17, 0)
                    let v_value29: Int64 = try load(v_ve7, Int64.self)
                    try port__ve_envelope_clear(v_value29)
                    let v_ve8: Int64 = try displaced(v_value17, 0)
                    let v_value33: Int64 = try load(v_ve8, Int64.self)
                    try port_free(v_value33)
                } else {
                }
                let v_transform: Int64 = try displaced(v_value17, 16)
                let v_arrayidx: Int64 = try displaced(v_transform, 0)
                let v_value39: Int64 = try load(v_arrayidx, Int64.self)
                let v_tobool9: Bool = v_value39 != 0
                if v_tobool9 {
                    let v_transform11: Int64 = try displaced(v_value17, 16)
                    let v_arrayidx12: Int64 = try displaced(v_transform11, 0)
                    let v_value46: Int64 = try load(v_arrayidx12, Int64.self)
                    let v_arrayidx13: Int64 = try displaced(v_value46, 0)
                    let v_value48: Int64 = try load(v_arrayidx13, Int64.self)
                    try port_mdct_clear(v_value48)
                    let v_transform14: Int64 = try displaced(v_value17, 16)
                    let v_arrayidx15: Int64 = try displaced(v_transform14, 0)
                    let v_value53: Int64 = try load(v_arrayidx15, Int64.self)
                    let v_arrayidx16: Int64 = try displaced(v_value53, 0)
                    let v_value55: Int64 = try load(v_arrayidx16, Int64.self)
                    try port_free(v_value55)
                    let v_transform17: Int64 = try displaced(v_value17, 16)
                    let v_arrayidx18: Int64 = try displaced(v_transform17, 0)
                    let v_value59: Int64 = try load(v_arrayidx18, Int64.self)
                    try port_free(v_value59)
                } else {
                }
                let v_transform20: Int64 = try displaced(v_value17, 16)
                let v_arrayidx21: Int64 = try displaced(v_transform20, 8)
                let v_value64: Int64 = try load(v_arrayidx21, Int64.self)
                let v_tobool22: Bool = v_value64 != 0
                if v_tobool22 {
                    let v_transform24: Int64 = try displaced(v_value17, 16)
                    let v_arrayidx25: Int64 = try displaced(v_transform24, 8)
                    let v_value71: Int64 = try load(v_arrayidx25, Int64.self)
                    let v_arrayidx26: Int64 = try displaced(v_value71, 0)
                    let v_value73: Int64 = try load(v_arrayidx26, Int64.self)
                    try port_mdct_clear(v_value73)
                    let v_transform27: Int64 = try displaced(v_value17, 16)
                    let v_arrayidx28: Int64 = try displaced(v_transform27, 8)
                    let v_value77: Int64 = try load(v_arrayidx28, Int64.self)
                    let v_arrayidx29: Int64 = try displaced(v_value77, 0)
                    let v_value79: Int64 = try load(v_arrayidx29, Int64.self)
                    try port_free(v_value79)
                    let v_transform30: Int64 = try displaced(v_value17, 16)
                    let v_arrayidx31: Int64 = try displaced(v_transform30, 8)
                    let v_value83: Int64 = try load(v_arrayidx31, Int64.self)
                    try port_free(v_value83)
                } else {
                }
                let v_flr: Int64 = try displaced(v_value17, 88)
                let v_value87: Int64 = try load(v_flr, Int64.self)
                let v_tobool33: Bool = v_value87 != 0
                if v_tobool33 {
                    let v_tobool35: Bool = v_cond != 0
                    if v_tobool35 {
                        v_i_0 = 0
                        loop12: while true {
                            let v_floors: Int64 = try displaced(v_cond, 24)
                            let v_value100: Int32 = try load(v_floors, Int32.self)
                            let v_cmp: Bool = v_i_0 < v_value100
                            if v_cmp {
                                let v_floor_type: Int64 = try displaced(v_cond, 1320)
                                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx37: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom), 4)))
                                let v_value106: Int32 = try load(v_arrayidx37, Int32.self)
                                let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_value106)
                                let v_arrayidx39: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom38), 8)))
                                let v_value109: Int64 = try load(v_arrayidx39, Int64.self)
                                let v_free_look: Int64 = try displaced(v_value109, 32)
                                let v_value111: Int64 = try load(v_free_look, Int64.self)
                                let v_flr40: Int64 = try displaced(v_value17, 88)
                                let v_value113: Int64 = try load(v_flr40, Int64.self)
                                let v_idxprom41: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx42: Int64 = try displaced(v_value113, addOffset(0, scaled(Int64(v_idxprom41), 8)))
                                let v_value116: Int64 = try load(v_arrayidx42, Int64.self)
                                try dispatch_Int64_Void(v_value111, v_value116)
                                v_inc = v_i_0 &+ 1
                                v_i_0 = v_inc
                                continue loop12
                            } else {
                                break loop12
                            }
                        }
                    } else {
                    }
                    let v_flr44: Int64 = try displaced(v_value17, 88)
                    let v_value120: Int64 = try load(v_flr44, Int64.self)
                    try port_free(v_value120)
                } else {
                }
                let v_residue: Int64 = try displaced(v_value17, 96)
                let v_value124: Int64 = try load(v_residue, Int64.self)
                let v_tobool46: Bool = v_value124 != 0
                if v_tobool46 {
                    let v_tobool48: Bool = v_cond != 0
                    if v_tobool48 {
                        v_i_1 = 0
                        loop17: while true {
                            let v_residues: Int64 = try displaced(v_cond, 28)
                            let v_value137: Int32 = try load(v_residues, Int32.self)
                            let v_cmp51: Bool = v_i_1 < v_value137
                            if v_cmp51 {
                                let v_residue_type: Int64 = try displaced(v_cond, 2088)
                                let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx54: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom53), 4)))
                                let v_value143: Int32 = try load(v_arrayidx54, Int32.self)
                                let v_idxprom55: Int64 = Int64(truncatingIfNeeded: v_value143)
                                let v_arrayidx56: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom55), 8)))
                                let v_value146: Int64 = try load(v_arrayidx56, Int64.self)
                                let v_free_look57: Int64 = try displaced(v_value146, 32)
                                let v_value148: Int64 = try load(v_free_look57, Int64.self)
                                let v_residue58: Int64 = try displaced(v_value17, 96)
                                let v_value150: Int64 = try load(v_residue58, Int64.self)
                                let v_idxprom59: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx60: Int64 = try displaced(v_value150, addOffset(0, scaled(Int64(v_idxprom59), 8)))
                                let v_value153: Int64 = try load(v_arrayidx60, Int64.self)
                                try dispatch_Int64_Void(v_value148, v_value153)
                                v_inc62 = v_i_1 &+ 1
                                v_i_1 = v_inc62
                                continue loop17
                            } else {
                                break loop17
                            }
                        }
                    } else {
                    }
                    let v_residue65: Int64 = try displaced(v_value17, 96)
                    let v_value157: Int64 = try load(v_residue65, Int64.self)
                    try port_free(v_value157)
                } else {
                }
                let v_psy: Int64 = try displaced(v_value17, 104)
                let v_value161: Int64 = try load(v_psy, Int64.self)
                let v_tobool67: Bool = v_value161 != 0
                if v_tobool67 {
                    let v_tobool69: Bool = v_cond != 0
                    if v_tobool69 {
                        v_i_2 = 0
                        loop22: while true {
                            let v_psys: Int64 = try displaced(v_cond, 36)
                            let v_value174: Int32 = try load(v_psys, Int32.self)
                            let v_cmp72: Bool = v_i_2 < v_value174
                            if v_cmp72 {
                                let v_psy74: Int64 = try displaced(v_value17, 104)
                                let v_value178: Int64 = try load(v_psy74, Int64.self)
                                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_2)
                                let v_add_ptr: Int64 = try displaced(v_value178, addOffset(0, scaled(Int64(v_idx_ext), 96)))
                                try port__vp_psy_clear(v_add_ptr)
                                v_inc76 = v_i_2 &+ 1
                                v_i_2 = v_inc76
                                continue loop22
                            } else {
                                break loop22
                            }
                        }
                    } else {
                    }
                    let v_psy79: Int64 = try displaced(v_value17, 104)
                    let v_value185: Int64 = try load(v_psy79, Int64.self)
                    try port_free(v_value185)
                } else {
                }
                let v_psy_g_look: Int64 = try displaced(v_value17, 112)
                let v_value189: Int64 = try load(v_psy_g_look, Int64.self)
                let v_tobool81: Bool = v_value189 != 0
                if v_tobool81 {
                    let v_psy_g_look83: Int64 = try displaced(v_value17, 112)
                    let v_value195: Int64 = try load(v_psy_g_look83, Int64.self)
                    try port__vp_global_free(v_value195)
                } else {
                }
                let v_bms: Int64 = try displaced(v_value17, 144)
                try port_vorbis_bitrate_clear(v_bms)
                let v_fft_look: Int64 = try displaced(v_value17, 32)
                let v_arrayidx85: Int64 = try displaced(v_fft_look, 0)
                try port_drft_clear(v_arrayidx85)
                let v_fft_look86: Int64 = try displaced(v_value17, 32)
                let v_arrayidx87: Int64 = try displaced(v_fft_look86, 24)
                try port_drft_clear(v_arrayidx87)
            } else {
            }
            let v_pcm: Int64 = try displaced(v_v, 16)
            let v_value211: Int64 = try load(v_pcm, Int64.self)
            let v_tobool89: Bool = v_value211 != 0
            if v_tobool89 {
                let v_tobool91: Bool = v_value7 != 0
                if v_tobool91 {
                    v_i_3 = 0
                    loop30: while true {
                        let v_channels: Int64 = try displaced(v_value7, 4)
                        let v_value224: Int32 = try load(v_channels, Int32.self)
                        let v_cmp94: Bool = v_i_3 < v_value224
                        if v_cmp94 {
                            let v_pcm96: Int64 = try displaced(v_v, 16)
                            let v_value229: Int64 = try load(v_pcm96, Int64.self)
                            let v_idxprom97: Int64 = Int64(truncatingIfNeeded: v_i_3)
                            let v_arrayidx98: Int64 = try displaced(v_value229, addOffset(0, scaled(Int64(v_idxprom97), 8)))
                            let v_value232: Int64 = try load(v_arrayidx98, Int64.self)
                            let v_tobool99: Bool = v_value232 != 0
                            if v_tobool99 {
                                let v_pcm101: Int64 = try displaced(v_v, 16)
                                let v_value237: Int64 = try load(v_pcm101, Int64.self)
                                let v_idxprom102: Int64 = Int64(truncatingIfNeeded: v_i_3)
                                let v_arrayidx103: Int64 = try displaced(v_value237, addOffset(0, scaled(Int64(v_idxprom102), 8)))
                                let v_value240: Int64 = try load(v_arrayidx103, Int64.self)
                                try port_free(v_value240)
                            } else {
                            }
                            v_inc106 = v_i_3 &+ 1
                            v_i_3 = v_inc106
                            continue loop30
                        } else {
                            break loop30
                        }
                    }
                } else {
                }
                let v_pcm109: Int64 = try displaced(v_v, 16)
                let v_value245: Int64 = try load(v_pcm109, Int64.self)
                try port_free(v_value245)
                let v_pcmret: Int64 = try displaced(v_v, 24)
                let v_value248: Int64 = try load(v_pcmret, Int64.self)
                let v_tobool110: Bool = v_value248 != 0
                if v_tobool110 {
                    let v_pcmret112: Int64 = try displaced(v_v, 24)
                    let v_value253: Int64 = try load(v_pcmret112, Int64.self)
                    try port_free(v_value253)
                } else {
                }
            } else {
            }
            let v_tobool115: Bool = v_value17 != 0
            if v_tobool115 {
                let v_header: Int64 = try displaced(v_value17, 120)
                let v_value261: Int64 = try load(v_header, Int64.self)
                let v_tobool117: Bool = v_value261 != 0
                if v_tobool117 {
                    let v_header119: Int64 = try displaced(v_value17, 120)
                    let v_value267: Int64 = try load(v_header119, Int64.self)
                    try port_free(v_value267)
                } else {
                }
                let v_header1: Int64 = try displaced(v_value17, 128)
                let v_value271: Int64 = try load(v_header1, Int64.self)
                let v_tobool121: Bool = v_value271 != 0
                if v_tobool121 {
                    let v_header1123: Int64 = try displaced(v_value17, 128)
                    let v_value277: Int64 = try load(v_header1123, Int64.self)
                    try port_free(v_value277)
                } else {
                }
                let v_header2: Int64 = try displaced(v_value17, 136)
                let v_value281: Int64 = try load(v_header2, Int64.self)
                let v_tobool125: Bool = v_value281 != 0
                if v_tobool125 {
                    let v_header2127: Int64 = try displaced(v_value17, 136)
                    let v_value287: Int64 = try load(v_header2127, Int64.self)
                    try port_free(v_value287)
                } else {
                }
                try port_free(v_value17)
            } else {
            }
            try port_llvm_memset_p0_i64(v_v, 0, 144, false)
        } else {
        }
        return
    }

    @_spi(Port) public func port_vorbis_synthesis_blockin(_ v_v: Int64, _ v_vb: Int64) throws -> Int32 {
        if try advanceSteadySynthesis(v_v, block: v_vb) { return 0 }
        var v__conv31: Int32 = 0
        var v_add_ptr: Int64 = 0
        var v_add_ptr134: Int64 = 0
        var v_add_ptr145: Int64 = 0
        var v_add_ptr193: Int64 = 0
        var v_add_ptr227: Int64 = 0
        var v_add_ptr233: Int64 = 0
        var v_add_ptr92: Int64 = 0
        var v_call: Int64 = 0
        var v_call128: Int64 = 0
        var v_call187: Int64 = 0
        var v_call81: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv25: Int32 = 0
        var v_conv31: Int32 = 0
        var v_conv31_: Int32 = 0
        var v_conv334: Int64 = 0
        var v_conv407: Int64 = 0
        var v_extra_1: Int64 = 0
        var v_extra386_0: Int64 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc117: Int32 = 0
        var v_inc166: Int32 = 0
        var v_inc180: Int32 = 0
        var v_inc218: Int32 = 0
        var v_inc243: Int32 = 0
        var v_inc246: Int32 = 0
        var v_j_0: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_spec_select: Int64 = 0
        var v_sub389: Int64 = 0
        var v_value158: Int64 = 0
        var v_value211: Int64 = 0
        var v_value3: Int64 = 0
        var v_value330: Int64 = 0
        var v_value5: Int64 = 0
        var v_value7: Int64 = 0
        var v_value9: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vi1: Int64 = try displaced(v_v, 8)
                v_value3 = try load(v_vi1, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value3, 48)
                v_value5 = try load(v_codec_setup, Int64.self)
                let v_backend_state: Int64 = try displaced(v_v, 136)
                v_value7 = try load(v_backend_state, Int64.self)
                let v_halfrate_flag: Int64 = try displaced(v_value5, 5776)
                v_value9 = try load(v_halfrate_flag, Int32.self)
                let v_tobool: Bool = v_vb != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_retval_0 = -131
                block = 59
                continue
            case 1: // if.end
                let v_pcm_current: Int64 = try displaced(v_v, 36)
                let v_value16: Int32 = try load(v_pcm_current, Int32.self)
                let v_pcm_returned: Int64 = try displaced(v_v, 40)
                let v_value18: Int32 = try load(v_pcm_returned, Int32.self)
                let v_cmp: Bool = v_value16 > v_value18
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // land.lhs.true
                let v_pcm_returned2: Int64 = try displaced(v_v, 40)
                let v_value24: Int32 = try load(v_pcm_returned2, Int32.self)
                let v_cmp3: Bool = v_value24 != -1
                if v_cmp3 {
                    v_retval_0 = -131
                    block = 59
                    continue
                }
                block = 3
                continue
            case 3: // if.end5
                let v_W: Int64 = try displaced(v_v, 64)
                let v_value28: Int64 = try load(v_W, Int64.self)
                let v_lW: Int64 = try displaced(v_v, 56)
                try store(v_lW, Int64(v_value28))
                let v_W6: Int64 = try displaced(v_vb, 56)
                let v_value32: Int64 = try load(v_W6, Int64.self)
                let v_W7: Int64 = try displaced(v_v, 64)
                try store(v_W7, Int64(v_value32))
                let v_nW: Int64 = try displaced(v_v, 72)
                try store(v_nW, Int64(-1))
                let v_sequence: Int64 = try displaced(v_v, 96)
                let v_value38: Int64 = try load(v_sequence, Int64.self)
                let v_cmp8: Bool = v_value38 == -1
                if v_cmp8 {
                    block = 5
                    continue
                }
                block = 4
                continue
            case 4: // lor.lhs.false
                let v_sequence9: Int64 = try displaced(v_v, 96)
                let v_value44: Int64 = try load(v_sequence9, Int64.self)
                let v_add: Int64 = v_value44 &+ 1
                let v_sequence10: Int64 = try displaced(v_vb, 96)
                let v_value47: Int64 = try load(v_sequence10, Int64.self)
                let v_cmp11: Bool = v_add != v_value47
                if v_cmp11 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // if.then12
                let v_granulepos: Int64 = try displaced(v_v, 88)
                try store(v_granulepos, Int64(-1))
                let v_sample_count: Int64 = try displaced(v_value7, 224)
                try store(v_sample_count, Int64(-1))
                block = 6
                continue
            case 6: // if.end13
                let v_sequence14: Int64 = try displaced(v_vb, 96)
                let v_value57: Int64 = try load(v_sequence14, Int64.self)
                let v_sequence15: Int64 = try displaced(v_v, 96)
                try store(v_sequence15, Int64(v_value57))
                let v_pcm: Int64 = try displaced(v_vb, 0)
                let v_value61: Int64 = try load(v_pcm, Int64.self)
                let v_tobool16: Bool = v_value61 != 0
                if v_tobool16 {
                    block = 7
                    continue
                }
                block = 36
                continue
            case 7: // if.then17
                let v_blocksizes: Int64 = try displaced(v_value5, 0)
                let v_W18: Int64 = try displaced(v_v, 64)
                let v_value68: Int64 = try load(v_W18, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value68), 8)))
                let v_value70: Int64 = try load(v_arrayidx, Int64.self)
                let v_add19: Int32 = v_value9 &+ 1
                let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_add19))
                let v_shr: Int64 = v_value70 >> v_sh_prom
                v_conv = Int32(truncatingIfNeeded: v_shr)
                let v_blocksizes20: Int64 = try displaced(v_value5, 0)
                let v_arrayidx21: Int64 = try displaced(v_blocksizes20, 0)
                let v_value77: Int64 = try load(v_arrayidx21, Int64.self)
                let v_add22: Int32 = v_value9 &+ 1
                let v_sh_prom23: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_add22))
                let v_shr24: Int64 = v_value77 >> v_sh_prom23
                v_conv25 = Int32(truncatingIfNeeded: v_shr24)
                let v_blocksizes26: Int64 = try displaced(v_value5, 0)
                let v_arrayidx27: Int64 = try displaced(v_blocksizes26, 8)
                let v_value84: Int64 = try load(v_arrayidx27, Int64.self)
                let v_add28: Int32 = v_value9 &+ 1
                let v_sh_prom29: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_add28))
                let v_shr30: Int64 = v_value84 >> v_sh_prom29
                v_conv31 = Int32(truncatingIfNeeded: v_shr30)
                let v_glue_bits: Int64 = try displaced(v_vb, 152)
                let v_value90: Int64 = try load(v_glue_bits, Int64.self)
                let v_glue_bits32: Int64 = try displaced(v_v, 104)
                let v_value92: Int64 = try load(v_glue_bits32, Int64.self)
                let v_add33: Int64 = v_value92 &+ v_value90
                try store(v_glue_bits32, Int64(v_add33))
                let v_time_bits: Int64 = try displaced(v_vb, 160)
                let v_value96: Int64 = try load(v_time_bits, Int64.self)
                let v_time_bits34: Int64 = try displaced(v_v, 112)
                let v_value98: Int64 = try load(v_time_bits34, Int64.self)
                let v_add35: Int64 = v_value98 &+ v_value96
                try store(v_time_bits34, Int64(v_add35))
                let v_floor_bits: Int64 = try displaced(v_vb, 168)
                let v_value102: Int64 = try load(v_floor_bits, Int64.self)
                let v_floor_bits36: Int64 = try displaced(v_v, 120)
                let v_value104: Int64 = try load(v_floor_bits36, Int64.self)
                let v_add37: Int64 = v_value104 &+ v_value102
                try store(v_floor_bits36, Int64(v_add37))
                let v_res_bits: Int64 = try displaced(v_vb, 176)
                let v_value108: Int64 = try load(v_res_bits, Int64.self)
                let v_res_bits38: Int64 = try displaced(v_v, 128)
                let v_value110: Int64 = try load(v_res_bits38, Int64.self)
                let v_add39: Int64 = v_value110 &+ v_value108
                try store(v_res_bits38, Int64(v_add39))
                let v_centerW: Int64 = try displaced(v_v, 80)
                let v_value114: Int64 = try load(v_centerW, Int64.self)
                let v_tobool40: Bool = v_value114 != 0
                v__conv31 = v_tobool40 ? 0 : v_conv31
                v_conv31_ = v_tobool40 ? v_conv31 : 0
                v_j_0 = 0
                block = 8
                continue
            case 8: // for.cond
                try overlapSynthesis(v_v, v_vb, v_value7, v_value9, v__conv31, v_conv31_, v_conv, v_conv25, v_conv31)
                block = 30
                continue
            case 9: // for.body
                let v_lW45: Int64 = try displaced(v_v, 56)
                let v_value130: Int64 = try load(v_lW45, Int64.self)
                let v_tobool46: Bool = v_value130 != 0
                if v_tobool46 {
                    block = 10
                    continue
                }
                block = 17
                continue
            case 10: // if.then47
                let v_W48: Int64 = try displaced(v_v, 64)
                let v_value136: Int64 = try load(v_W48, Int64.self)
                let v_tobool49: Bool = v_value136 != 0
                if v_tobool49 {
                    block = 11
                    continue
                }
                block = 14
                continue
            case 11: // if.then50
                let v_window: Int64 = try displaced(v_value7, 8)
                let v_arrayidx51: Int64 = try displaced(v_window, 4)
                let v_value143: Int32 = try load(v_arrayidx51, Int32.self)
                let v_sub: Int32 = v_value143 &- v_value9
                v_call = try port__vorbis_window_get(v_sub)
                let v_pcm53: Int64 = try displaced(v_v, 16)
                let v_value148: Int64 = try load(v_pcm53, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx54: Int64 = try displaced(v_value148, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value151: Int64 = try load(v_arrayidx54, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v__conv31)
                v_add_ptr = try displaced(v_value151, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_pcm55: Int64 = try displaced(v_vb, 0)
                let v_value155: Int64 = try load(v_pcm55, Int64.self)
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx57: Int64 = try displaced(v_value155, addOffset(0, scaled(Int64(v_idxprom56), 8)))
                v_value158 = try load(v_arrayidx57, Int64.self)
                v_i_0 = 0
                block = 12
                continue
            case 12: // for.cond58
                let v_cmp59: Bool = v_i_0 < v_conv31
                if v_cmp59 {
                    block = 13
                    continue
                }
                block = 26
                continue
            case 13: // for.body61
                let v_idxprom62: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx63: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom62), 4)))
                let v_value169: Float = try load(v_arrayidx63, Float.self)
                let v_sub64: Int32 = v_conv31 &- v_i_0
                let v_sub65: Int32 = v_sub64 &- 1
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_sub65)
                let v_arrayidx67: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                let v_value174: Float = try load(v_arrayidx67, Float.self)
                let v_mul: Float = v_value169 * v_value174
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx69: Int64 = try displaced(v_value158, addOffset(0, scaled(Int64(v_idxprom68), 4)))
                let v_value178: Float = try load(v_arrayidx69, Float.self)
                let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx71: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom70), 4)))
                let v_value181: Float = try load(v_arrayidx71, Float.self)
                let v_mul72: Float = v_value178 * v_value181
                let v_add73: Float = v_mul + v_mul72
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx75: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                try store(v_arrayidx75, Float(v_add73))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 12
                continue
            case 14: // if.else76
                let v_window78: Int64 = try displaced(v_value7, 8)
                let v_arrayidx79: Int64 = try displaced(v_window78, 0)
                let v_value190: Int32 = try load(v_arrayidx79, Int32.self)
                let v_sub80: Int32 = v_value190 &- v_value9
                v_call81 = try port__vorbis_window_get(v_sub80)
                let v_pcm83: Int64 = try displaced(v_v, 16)
                let v_value194: Int64 = try load(v_pcm83, Int64.self)
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx85: Int64 = try displaced(v_value194, addOffset(0, scaled(Int64(v_idxprom84), 8)))
                let v_value197: Int64 = try load(v_arrayidx85, Int64.self)
                let v_idx_ext86: Int64 = Int64(truncatingIfNeeded: v__conv31)
                let v_add_ptr87: Int64 = try displaced(v_value197, addOffset(0, scaled(Int64(v_idx_ext86), 4)))
                let v_div: Int32 = try signedDivision(v_conv31, 2, remainder: false)
                let v_idx_ext88: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_add_ptr89: Int64 = try displaced(v_add_ptr87, addOffset(0, scaled(Int64(v_idx_ext88), 4)))
                let v_div90: Int32 = try signedDivision(v_conv25, 2, remainder: false)
                let v_idx_ext91: Int64 = Int64(truncatingIfNeeded: v_div90)
                let v_idx_neg: Int64 = 0 &- v_idx_ext91
                v_add_ptr92 = try displaced(v_add_ptr89, addOffset(0, scaled(Int64(v_idx_neg), 4)))
                let v_pcm94: Int64 = try displaced(v_vb, 0)
                let v_value208: Int64 = try load(v_pcm94, Int64.self)
                let v_idxprom95: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx96: Int64 = try displaced(v_value208, addOffset(0, scaled(Int64(v_idxprom95), 8)))
                v_value211 = try load(v_arrayidx96, Int64.self)
                v_i_1 = 0
                block = 15
                continue
            case 15: // for.cond97
                let v_cmp98: Bool = v_i_1 < v_conv25
                if v_cmp98 {
                    block = 16
                    continue
                }
                block = 26
                continue
            case 16: // for.body100
                let v_idxprom101: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx102: Int64 = try displaced(v_add_ptr92, addOffset(0, scaled(Int64(v_idxprom101), 4)))
                let v_value221: Float = try load(v_arrayidx102, Float.self)
                let v_sub103: Int32 = v_conv25 &- v_i_1
                let v_sub104: Int32 = v_sub103 &- 1
                let v_idxprom105: Int64 = Int64(truncatingIfNeeded: v_sub104)
                let v_arrayidx106: Int64 = try displaced(v_call81, addOffset(0, scaled(Int64(v_idxprom105), 4)))
                let v_value226: Float = try load(v_arrayidx106, Float.self)
                let v_mul107: Float = v_value221 * v_value226
                let v_idxprom108: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx109: Int64 = try displaced(v_value211, addOffset(0, scaled(Int64(v_idxprom108), 4)))
                let v_value230: Float = try load(v_arrayidx109, Float.self)
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx111: Int64 = try displaced(v_call81, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                let v_value233: Float = try load(v_arrayidx111, Float.self)
                let v_mul112: Float = v_value230 * v_value233
                let v_add113: Float = v_mul107 + v_mul112
                let v_idxprom114: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx115: Int64 = try displaced(v_add_ptr92, addOffset(0, scaled(Int64(v_idxprom114), 4)))
                try store(v_arrayidx115, Float(v_add113))
                v_inc117 = v_i_1 &+ 1
                v_i_1 = v_inc117
                block = 15
                continue
            case 17: // if.else120
                let v_W121: Int64 = try displaced(v_v, 64)
                let v_value241: Int64 = try load(v_W121, Int64.self)
                let v_tobool122: Bool = v_value241 != 0
                if v_tobool122 {
                    block = 18
                    continue
                }
                block = 23
                continue
            case 18: // if.then123
                let v_window125: Int64 = try displaced(v_value7, 8)
                let v_arrayidx126: Int64 = try displaced(v_window125, 0)
                let v_value248: Int32 = try load(v_arrayidx126, Int32.self)
                let v_sub127: Int32 = v_value248 &- v_value9
                v_call128 = try port__vorbis_window_get(v_sub127)
                let v_pcm130: Int64 = try displaced(v_v, 16)
                let v_value252: Int64 = try load(v_pcm130, Int64.self)
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx132: Int64 = try displaced(v_value252, addOffset(0, scaled(Int64(v_idxprom131), 8)))
                let v_value255: Int64 = try load(v_arrayidx132, Int64.self)
                let v_idx_ext133: Int64 = Int64(truncatingIfNeeded: v__conv31)
                v_add_ptr134 = try displaced(v_value255, addOffset(0, scaled(Int64(v_idx_ext133), 4)))
                let v_pcm136: Int64 = try displaced(v_vb, 0)
                let v_value259: Int64 = try load(v_pcm136, Int64.self)
                let v_idxprom137: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx138: Int64 = try displaced(v_value259, addOffset(0, scaled(Int64(v_idxprom137), 8)))
                let v_value262: Int64 = try load(v_arrayidx138, Int64.self)
                let v_div139: Int32 = try signedDivision(v_conv31, 2, remainder: false)
                let v_idx_ext140: Int64 = Int64(truncatingIfNeeded: v_div139)
                let v_add_ptr141: Int64 = try displaced(v_value262, addOffset(0, scaled(Int64(v_idx_ext140), 4)))
                let v_div142: Int32 = try signedDivision(v_conv25, 2, remainder: false)
                let v_idx_ext143: Int64 = Int64(truncatingIfNeeded: v_div142)
                let v_idx_neg144: Int64 = 0 &- v_idx_ext143
                v_add_ptr145 = try displaced(v_add_ptr141, addOffset(0, scaled(Int64(v_idx_neg144), 4)))
                v_i_2 = 0
                block = 19
                continue
            case 19: // for.cond146
                let v_cmp147: Bool = v_i_2 < v_conv25
                if v_cmp147 {
                    block = 20
                    continue
                }
                v_i_3 = v_i_2
                block = 21
                continue
            case 20: // for.body149
                let v_idxprom150: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx151: Int64 = try displaced(v_add_ptr134, addOffset(0, scaled(Int64(v_idxprom150), 4)))
                let v_value280: Float = try load(v_arrayidx151, Float.self)
                let v_sub152: Int32 = v_conv25 &- v_i_2
                let v_sub153: Int32 = v_sub152 &- 1
                let v_idxprom154: Int64 = Int64(truncatingIfNeeded: v_sub153)
                let v_arrayidx155: Int64 = try displaced(v_call128, addOffset(0, scaled(Int64(v_idxprom154), 4)))
                let v_value285: Float = try load(v_arrayidx155, Float.self)
                let v_mul156: Float = v_value280 * v_value285
                let v_idxprom157: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx158: Int64 = try displaced(v_add_ptr145, addOffset(0, scaled(Int64(v_idxprom157), 4)))
                let v_value289: Float = try load(v_arrayidx158, Float.self)
                let v_idxprom159: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx160: Int64 = try displaced(v_call128, addOffset(0, scaled(Int64(v_idxprom159), 4)))
                let v_value292: Float = try load(v_arrayidx160, Float.self)
                let v_mul161: Float = v_value289 * v_value292
                let v_add162: Float = v_mul156 + v_mul161
                let v_idxprom163: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx164: Int64 = try displaced(v_add_ptr134, addOffset(0, scaled(Int64(v_idxprom163), 4)))
                try store(v_arrayidx164, Float(v_add162))
                v_inc166 = v_i_2 &+ 1
                v_i_2 = v_inc166
                block = 19
                continue
            case 21: // for.cond168
                let v_div169: Int32 = try signedDivision(v_conv31, 2, remainder: false)
                let v_div170: Int32 = try signedDivision(v_conv25, 2, remainder: false)
                let v_add171: Int32 = v_div169 &+ v_div170
                let v_cmp172: Bool = v_i_3 < v_add171
                if v_cmp172 {
                    block = 22
                    continue
                }
                block = 26
                continue
            case 22: // for.body174
                let v_idxprom175: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx176: Int64 = try displaced(v_add_ptr145, addOffset(0, scaled(Int64(v_idxprom175), 4)))
                let v_value309: Float = try load(v_arrayidx176, Float.self)
                let v_idxprom177: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx178: Int64 = try displaced(v_add_ptr134, addOffset(0, scaled(Int64(v_idxprom177), 4)))
                try store(v_arrayidx178, Float(v_value309))
                v_inc180 = v_i_3 &+ 1
                v_i_3 = v_inc180
                block = 21
                continue
            case 23: // if.else182
                let v_window184: Int64 = try displaced(v_value7, 8)
                let v_arrayidx185: Int64 = try displaced(v_window184, 0)
                let v_value316: Int32 = try load(v_arrayidx185, Int32.self)
                let v_sub186: Int32 = v_value316 &- v_value9
                v_call187 = try port__vorbis_window_get(v_sub186)
                let v_pcm189: Int64 = try displaced(v_v, 16)
                let v_value320: Int64 = try load(v_pcm189, Int64.self)
                let v_idxprom190: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx191: Int64 = try displaced(v_value320, addOffset(0, scaled(Int64(v_idxprom190), 8)))
                let v_value323: Int64 = try load(v_arrayidx191, Int64.self)
                let v_idx_ext192: Int64 = Int64(truncatingIfNeeded: v__conv31)
                v_add_ptr193 = try displaced(v_value323, addOffset(0, scaled(Int64(v_idx_ext192), 4)))
                let v_pcm195: Int64 = try displaced(v_vb, 0)
                let v_value327: Int64 = try load(v_pcm195, Int64.self)
                let v_idxprom196: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx197: Int64 = try displaced(v_value327, addOffset(0, scaled(Int64(v_idxprom196), 8)))
                v_value330 = try load(v_arrayidx197, Int64.self)
                v_i_4 = 0
                block = 24
                continue
            case 24: // for.cond198
                let v_cmp199: Bool = v_i_4 < v_conv25
                if v_cmp199 {
                    block = 25
                    continue
                }
                block = 26
                continue
            case 25: // for.body201
                let v_idxprom202: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx203: Int64 = try displaced(v_add_ptr193, addOffset(0, scaled(Int64(v_idxprom202), 4)))
                let v_value340: Float = try load(v_arrayidx203, Float.self)
                let v_sub204: Int32 = v_conv25 &- v_i_4
                let v_sub205: Int32 = v_sub204 &- 1
                let v_idxprom206: Int64 = Int64(truncatingIfNeeded: v_sub205)
                let v_arrayidx207: Int64 = try displaced(v_call187, addOffset(0, scaled(Int64(v_idxprom206), 4)))
                let v_value345: Float = try load(v_arrayidx207, Float.self)
                let v_mul208: Float = v_value340 * v_value345
                let v_idxprom209: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx210: Int64 = try displaced(v_value330, addOffset(0, scaled(Int64(v_idxprom209), 4)))
                let v_value349: Float = try load(v_arrayidx210, Float.self)
                let v_idxprom211: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx212: Int64 = try displaced(v_call187, addOffset(0, scaled(Int64(v_idxprom211), 4)))
                let v_value352: Float = try load(v_arrayidx212, Float.self)
                let v_mul213: Float = v_value349 * v_value352
                let v_add214: Float = v_mul208 + v_mul213
                let v_idxprom215: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx216: Int64 = try displaced(v_add_ptr193, addOffset(0, scaled(Int64(v_idxprom215), 4)))
                try store(v_arrayidx216, Float(v_add214))
                v_inc218 = v_i_4 &+ 1
                v_i_4 = v_inc218
                block = 24
                continue
            case 26: // if.end221
                let v_pcm223: Int64 = try displaced(v_v, 16)
                let v_value360: Int64 = try load(v_pcm223, Int64.self)
                let v_idxprom224: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx225: Int64 = try displaced(v_value360, addOffset(0, scaled(Int64(v_idxprom224), 8)))
                let v_value363: Int64 = try load(v_arrayidx225, Int64.self)
                let v_idx_ext226: Int64 = Int64(truncatingIfNeeded: v_conv31_)
                v_add_ptr227 = try displaced(v_value363, addOffset(0, scaled(Int64(v_idx_ext226), 4)))
                let v_pcm229: Int64 = try displaced(v_vb, 0)
                let v_value367: Int64 = try load(v_pcm229, Int64.self)
                let v_idxprom230: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx231: Int64 = try displaced(v_value367, addOffset(0, scaled(Int64(v_idxprom230), 8)))
                let v_value370: Int64 = try load(v_arrayidx231, Int64.self)
                let v_idx_ext232: Int64 = Int64(truncatingIfNeeded: v_conv)
                v_add_ptr233 = try displaced(v_value370, addOffset(0, scaled(Int64(v_idx_ext232), 4)))
                v_i_5 = 0
                block = 27
                continue
            case 27: // for.cond234
                let v_cmp235: Bool = v_i_5 < v_conv
                if v_cmp235 {
                    block = 28
                    continue
                }
                block = 29
                continue
            case 28: // for.body237
                let v_idxprom238: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx239: Int64 = try displaced(v_add_ptr233, addOffset(0, scaled(Int64(v_idxprom238), 4)))
                let v_value382: Float = try load(v_arrayidx239, Float.self)
                let v_idxprom240: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx241: Int64 = try displaced(v_add_ptr227, addOffset(0, scaled(Int64(v_idxprom240), 4)))
                try store(v_arrayidx241, Float(v_value382))
                v_inc243 = v_i_5 &+ 1
                v_i_5 = v_inc243
                block = 27
                continue
            case 29: // for.inc245
                v_inc246 = v_j_0 &+ 1
                v_j_0 = v_inc246
                block = 8
                continue
            case 30: // for.end247
                let v_centerW248: Int64 = try displaced(v_v, 80)
                let v_value389: Int64 = try load(v_centerW248, Int64.self)
                let v_tobool249: Bool = v_value389 != 0
                if v_tobool249 {
                    block = 31
                    continue
                }
                block = 32
                continue
            case 31: // if.then250
                let v_centerW251: Int64 = try displaced(v_v, 80)
                try store(v_centerW251, Int64(0))
                block = 33
                continue
            case 32: // if.else252
                let v_conv253: Int64 = Int64(truncatingIfNeeded: v_conv31)
                let v_centerW254: Int64 = try displaced(v_v, 80)
                try store(v_centerW254, Int64(v_conv253))
                block = 33
                continue
            case 33: // if.end255
                let v_pcm_returned256: Int64 = try displaced(v_v, 40)
                let v_value403: Int32 = try load(v_pcm_returned256, Int32.self)
                let v_cmp257: Bool = v_value403 == -1
                if v_cmp257 {
                    block = 34
                    continue
                }
                block = 35
                continue
            case 34: // if.then259
                let v_pcm_returned260: Int64 = try displaced(v_v, 40)
                try store(v_pcm_returned260, Int32(v_conv31_))
                let v_pcm_current261: Int64 = try displaced(v_v, 36)
                try store(v_pcm_current261, Int32(v_conv31_))
                block = 36
                continue
            case 35: // if.else262
                let v_pcm_returned263: Int64 = try displaced(v_v, 40)
                try store(v_pcm_returned263, Int32(v__conv31))
                let v_conv264: Int64 = Int64(truncatingIfNeeded: v__conv31)
                let v_blocksizes265: Int64 = try displaced(v_value5, 0)
                let v_lW266: Int64 = try displaced(v_v, 56)
                let v_value418: Int64 = try load(v_lW266, Int64.self)
                let v_arrayidx267: Int64 = try displaced(v_blocksizes265, addOffset(0, scaled(Int64(v_value418), 8)))
                let v_value420: Int64 = try load(v_arrayidx267, Int64.self)
                let v_div268: Int64 = try signedDivision(v_value420, 4, remainder: false)
                let v_blocksizes269: Int64 = try displaced(v_value5, 0)
                let v_W270: Int64 = try displaced(v_v, 64)
                let v_value424: Int64 = try load(v_W270, Int64.self)
                let v_arrayidx271: Int64 = try displaced(v_blocksizes269, addOffset(0, scaled(Int64(v_value424), 8)))
                let v_value426: Int64 = try load(v_arrayidx271, Int64.self)
                let v_div272: Int64 = try signedDivision(v_value426, 4, remainder: false)
                let v_add273: Int64 = v_div268 &+ v_div272
                let v_sh_prom274: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value9))
                let v_shr275: Int64 = v_add273 >> v_sh_prom274
                let v_add276: Int64 = v_conv264 &+ v_shr275
                let v_conv277: Int32 = Int32(truncatingIfNeeded: v_add276)
                let v_pcm_current278: Int64 = try displaced(v_v, 36)
                try store(v_pcm_current278, Int32(v_conv277))
                block = 36
                continue
            case 36: // if.end280
                let v_sample_count281: Int64 = try displaced(v_value7, 224)
                let v_value437: Int64 = try load(v_sample_count281, Int64.self)
                let v_cmp282: Bool = v_value437 == -1
                if v_cmp282 {
                    block = 37
                    continue
                }
                block = 38
                continue
            case 37: // if.then284
                let v_sample_count285: Int64 = try displaced(v_value7, 224)
                try store(v_sample_count285, Int64(0))
                block = 39
                continue
            case 38: // if.else286
                let v_blocksizes287: Int64 = try displaced(v_value5, 0)
                let v_lW288: Int64 = try displaced(v_v, 56)
                let v_value448: Int64 = try load(v_lW288, Int64.self)
                let v_arrayidx289: Int64 = try displaced(v_blocksizes287, addOffset(0, scaled(Int64(v_value448), 8)))
                let v_value450: Int64 = try load(v_arrayidx289, Int64.self)
                let v_div290: Int64 = try signedDivision(v_value450, 4, remainder: false)
                let v_blocksizes291: Int64 = try displaced(v_value5, 0)
                let v_W292: Int64 = try displaced(v_v, 64)
                let v_value454: Int64 = try load(v_W292, Int64.self)
                let v_arrayidx293: Int64 = try displaced(v_blocksizes291, addOffset(0, scaled(Int64(v_value454), 8)))
                let v_value456: Int64 = try load(v_arrayidx293, Int64.self)
                let v_div294: Int64 = try signedDivision(v_value456, 4, remainder: false)
                let v_add295: Int64 = v_div290 &+ v_div294
                let v_sample_count296: Int64 = try displaced(v_value7, 224)
                let v_value460: Int64 = try load(v_sample_count296, Int64.self)
                let v_add297: Int64 = v_value460 &+ v_add295
                try store(v_sample_count296, Int64(v_add297))
                block = 39
                continue
            case 39: // if.end298
                let v_granulepos299: Int64 = try displaced(v_v, 88)
                let v_value465: Int64 = try load(v_granulepos299, Int64.self)
                let v_cmp300: Bool = v_value465 == -1
                if v_cmp300 {
                    block = 40
                    continue
                }
                block = 48
                continue
            case 40: // if.then302
                let v_granulepos303: Int64 = try displaced(v_vb, 88)
                let v_value471: Int64 = try load(v_granulepos303, Int64.self)
                let v_cmp304: Bool = v_value471 != -1
                if v_cmp304 {
                    block = 41
                    continue
                }
                block = 57
                continue
            case 41: // if.then306
                let v_granulepos307: Int64 = try displaced(v_vb, 88)
                let v_value477: Int64 = try load(v_granulepos307, Int64.self)
                let v_granulepos308: Int64 = try displaced(v_v, 88)
                try store(v_granulepos308, Int64(v_value477))
                let v_sample_count309: Int64 = try displaced(v_value7, 224)
                let v_value481: Int64 = try load(v_sample_count309, Int64.self)
                let v_granulepos310: Int64 = try displaced(v_v, 88)
                let v_value483: Int64 = try load(v_granulepos310, Int64.self)
                let v_cmp311: Bool = v_value481 > v_value483
                if v_cmp311 {
                    block = 42
                    continue
                }
                block = 57
                continue
            case 42: // if.then313
                let v_sample_count314: Int64 = try displaced(v_value7, 224)
                let v_value488: Int64 = try load(v_sample_count314, Int64.self)
                let v_granulepos315: Int64 = try displaced(v_vb, 88)
                let v_value490: Int64 = try load(v_granulepos315, Int64.self)
                let v_sub316: Int64 = v_value488 &- v_value490
                let v_cmp317: Bool = v_sub316 < 0
                v_spec_select = v_cmp317 ? 0 : v_sub316
                let v_eofflag: Int64 = try displaced(v_vb, 80)
                let v_value495: Int32 = try load(v_eofflag, Int32.self)
                let v_tobool321: Bool = v_value495 != 0
                if v_tobool321 {
                    block = 43
                    continue
                }
                block = 46
                continue
            case 43: // if.then322
                let v_pcm_current323: Int64 = try displaced(v_v, 36)
                let v_value501: Int32 = try load(v_pcm_current323, Int32.self)
                let v_pcm_returned324: Int64 = try displaced(v_v, 40)
                let v_value503: Int32 = try load(v_pcm_returned324, Int32.self)
                let v_sub325: Int32 = v_value501 &- v_value503
                let v_shl: Int32 = v_sub325 << v_value9
                let v_conv326: Int64 = Int64(truncatingIfNeeded: v_shl)
                let v_cmp327: Bool = v_spec_select > v_conv326
                if v_cmp327 {
                    block = 44
                    continue
                }
                v_extra_1 = v_spec_select
                block = 45
                continue
            case 44: // if.then329
                let v_pcm_current330: Int64 = try displaced(v_v, 36)
                let v_value512: Int32 = try load(v_pcm_current330, Int32.self)
                let v_pcm_returned331: Int64 = try displaced(v_v, 40)
                let v_value514: Int32 = try load(v_pcm_returned331, Int32.self)
                let v_sub332: Int32 = v_value512 &- v_value514
                let v_shl333: Int32 = v_sub332 << v_value9
                v_conv334 = Int64(truncatingIfNeeded: v_shl333)
                v_extra_1 = v_conv334
                block = 45
                continue
            case 45: // if.end335
                let v_sh_prom336: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value9))
                let v_shr337: Int64 = v_extra_1 >> v_sh_prom336
                let v_pcm_current338: Int64 = try displaced(v_v, 36)
                let v_value523: Int32 = try load(v_pcm_current338, Int32.self)
                let v_conv339: Int64 = Int64(truncatingIfNeeded: v_value523)
                let v_sub340: Int64 = v_conv339 &- v_shr337
                let v_conv341: Int32 = Int32(truncatingIfNeeded: v_sub340)
                try store(v_pcm_current338, Int32(v_conv341))
                block = 57
                continue
            case 46: // if.else342
                let v_sh_prom343: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value9))
                let v_shr344: Int64 = v_spec_select >> v_sh_prom343
                let v_pcm_returned345: Int64 = try displaced(v_v, 40)
                let v_value532: Int32 = try load(v_pcm_returned345, Int32.self)
                let v_conv346: Int64 = Int64(truncatingIfNeeded: v_value532)
                let v_add347: Int64 = v_conv346 &+ v_shr344
                let v_conv348: Int32 = Int32(truncatingIfNeeded: v_add347)
                try store(v_pcm_returned345, Int32(v_conv348))
                let v_pcm_returned349: Int64 = try displaced(v_v, 40)
                let v_value538: Int32 = try load(v_pcm_returned349, Int32.self)
                let v_pcm_current350: Int64 = try displaced(v_v, 36)
                let v_value540: Int32 = try load(v_pcm_current350, Int32.self)
                let v_cmp351: Bool = v_value538 > v_value540
                if v_cmp351 {
                    block = 47
                    continue
                }
                block = 57
                continue
            case 47: // if.then353
                let v_pcm_current354: Int64 = try displaced(v_v, 36)
                let v_value545: Int32 = try load(v_pcm_current354, Int32.self)
                let v_pcm_returned355: Int64 = try displaced(v_v, 40)
                try store(v_pcm_returned355, Int32(v_value545))
                block = 57
                continue
            case 48: // if.else360
                let v_blocksizes361: Int64 = try displaced(v_value5, 0)
                let v_lW362: Int64 = try displaced(v_v, 56)
                let v_value551: Int64 = try load(v_lW362, Int64.self)
                let v_arrayidx363: Int64 = try displaced(v_blocksizes361, addOffset(0, scaled(Int64(v_value551), 8)))
                let v_value553: Int64 = try load(v_arrayidx363, Int64.self)
                let v_div364: Int64 = try signedDivision(v_value553, 4, remainder: false)
                let v_blocksizes365: Int64 = try displaced(v_value5, 0)
                let v_W366: Int64 = try displaced(v_v, 64)
                let v_value557: Int64 = try load(v_W366, Int64.self)
                let v_arrayidx367: Int64 = try displaced(v_blocksizes365, addOffset(0, scaled(Int64(v_value557), 8)))
                let v_value559: Int64 = try load(v_arrayidx367, Int64.self)
                let v_div368: Int64 = try signedDivision(v_value559, 4, remainder: false)
                let v_add369: Int64 = v_div364 &+ v_div368
                let v_granulepos370: Int64 = try displaced(v_v, 88)
                let v_value563: Int64 = try load(v_granulepos370, Int64.self)
                let v_add371: Int64 = v_value563 &+ v_add369
                try store(v_granulepos370, Int64(v_add371))
                let v_granulepos372: Int64 = try displaced(v_vb, 88)
                let v_value567: Int64 = try load(v_granulepos372, Int64.self)
                let v_cmp373: Bool = v_value567 != -1
                if v_cmp373 {
                    block = 49
                    continue
                }
                block = 57
                continue
            case 49: // land.lhs.true375
                let v_granulepos376: Int64 = try displaced(v_v, 88)
                let v_value572: Int64 = try load(v_granulepos376, Int64.self)
                let v_granulepos377: Int64 = try displaced(v_vb, 88)
                let v_value574: Int64 = try load(v_granulepos377, Int64.self)
                let v_cmp378: Bool = v_value572 != v_value574
                if v_cmp378 {
                    block = 50
                    continue
                }
                block = 57
                continue
            case 50: // if.then380
                let v_granulepos381: Int64 = try displaced(v_v, 88)
                let v_value579: Int64 = try load(v_granulepos381, Int64.self)
                let v_granulepos382: Int64 = try displaced(v_vb, 88)
                let v_value581: Int64 = try load(v_granulepos382, Int64.self)
                let v_cmp383: Bool = v_value579 > v_value581
                if v_cmp383 {
                    block = 51
                    continue
                }
                block = 56
                continue
            case 51: // if.then385
                let v_granulepos387: Int64 = try displaced(v_v, 88)
                let v_value587: Int64 = try load(v_granulepos387, Int64.self)
                let v_granulepos388: Int64 = try displaced(v_vb, 88)
                let v_value589: Int64 = try load(v_granulepos388, Int64.self)
                v_sub389 = v_value587 &- v_value589
                let v_tobool390: Bool = v_sub389 != 0
                if v_tobool390 {
                    block = 52
                    continue
                }
                block = 56
                continue
            case 52: // if.then391
                let v_eofflag392: Int64 = try displaced(v_vb, 80)
                let v_value595: Int32 = try load(v_eofflag392, Int32.self)
                let v_tobool393: Bool = v_value595 != 0
                if v_tobool393 {
                    block = 53
                    continue
                }
                block = 56
                continue
            case 53: // if.then394
                let v_pcm_current395: Int64 = try displaced(v_v, 36)
                let v_value600: Int32 = try load(v_pcm_current395, Int32.self)
                let v_pcm_returned396: Int64 = try displaced(v_v, 40)
                let v_value602: Int32 = try load(v_pcm_returned396, Int32.self)
                let v_sub397: Int32 = v_value600 &- v_value602
                let v_shl398: Int32 = v_sub397 << v_value9
                let v_conv399: Int64 = Int64(truncatingIfNeeded: v_shl398)
                let v_cmp400: Bool = v_sub389 > v_conv399
                if v_cmp400 {
                    block = 54
                    continue
                }
                v_extra386_0 = v_sub389
                block = 55
                continue
            case 54: // if.then402
                let v_pcm_current403: Int64 = try displaced(v_v, 36)
                let v_value611: Int32 = try load(v_pcm_current403, Int32.self)
                let v_pcm_returned404: Int64 = try displaced(v_v, 40)
                let v_value613: Int32 = try load(v_pcm_returned404, Int32.self)
                let v_sub405: Int32 = v_value611 &- v_value613
                let v_shl406: Int32 = v_sub405 << v_value9
                v_conv407 = Int64(truncatingIfNeeded: v_shl406)
                v_extra386_0 = v_conv407
                block = 55
                continue
            case 55: // if.end408
                let v_cmp409: Bool = v_extra386_0 < 0
                let v_spec_select207: Int64 = v_cmp409 ? 0 : v_extra386_0
                let v_sh_prom413: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value9))
                let v_shr414: Int64 = v_spec_select207 >> v_sh_prom413
                let v_pcm_current415: Int64 = try displaced(v_v, 36)
                let v_value624: Int32 = try load(v_pcm_current415, Int32.self)
                let v_conv416: Int64 = Int64(truncatingIfNeeded: v_value624)
                let v_sub417: Int64 = v_conv416 &- v_shr414
                let v_conv418: Int32 = Int32(truncatingIfNeeded: v_sub417)
                try store(v_pcm_current415, Int32(v_conv418))
                block = 56
                continue
            case 56: // if.end421
                let v_granulepos422: Int64 = try displaced(v_vb, 88)
                let v_value631: Int64 = try load(v_granulepos422, Int64.self)
                let v_granulepos423: Int64 = try displaced(v_v, 88)
                try store(v_granulepos423, Int64(v_value631))
                block = 57
                continue
            case 57: // if.end425
                let v_eofflag426: Int64 = try displaced(v_vb, 80)
                let v_value636: Int32 = try load(v_eofflag426, Int32.self)
                let v_tobool427: Bool = v_value636 != 0
                if v_tobool427 {
                    block = 58
                    continue
                }
                v_retval_0 = 0
                block = 59
                continue
            case 58: // if.then428
                let v_eofflag429: Int64 = try displaced(v_v, 48)
                try store(v_eofflag429, Int32(1))
                v_retval_0 = 0
                block = 59
                continue
            case 59: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_synthesis_init(_ v_v: Int64, _ v_vi: Int64) throws -> Int32 {
        var v_retval_0: Int32 = 0
        let v_call: Int32 = try port__vds_shared_init(v_v, v_vi, 0)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            try port_vorbis_dsp_clear(v_v)
            v_retval_0 = 1
        } else {
            _ = try port_vorbis_synthesis_restart(v_v)
            v_retval_0 = 0
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_synthesis_lapout(_ v_v: Int64, _ v_pcm: Int64) throws -> Int32 {
        var v_add_ptr: Int64 = 0
        var v_add_ptr104: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv13: Int32 = 0
        var v_conv7: Int32 = 0
        var v_dec: Int32 = 0
        var v_dec115: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i129_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc118: Int32 = 0
        var v_inc144: Int32 = 0
        var v_inc38: Int32 = 0
        var v_inc74: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_sub105: Int32 = 0
        var v_sub150: Int32 = 0
        var v_sub62: Int32 = 0
        var v_value115: Int64 = 0
        var v_value175: Int64 = 0
        var v_value3: Int64 = 0
        var v_value58: Int64 = 0
        let v_vi1: Int64 = try displaced(v_v, 8)
        v_value3 = try load(v_vi1, Int64.self)
        let v_codec_setup: Int64 = try displaced(v_value3, 48)
        let v_value5: Int64 = try load(v_codec_setup, Int64.self)
        let v_halfrate_flag: Int64 = try displaced(v_value5, 5776)
        let v_value7: Int32 = try load(v_halfrate_flag, Int32.self)
        let v_blocksizes: Int64 = try displaced(v_value5, 0)
        let v_W: Int64 = try displaced(v_v, 64)
        let v_value10: Int64 = try load(v_W, Int64.self)
        let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value10), 8)))
        let v_value12: Int64 = try load(v_arrayidx, Int64.self)
        let v_add: Int32 = v_value7 &+ 1
        let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_add))
        let v_shr: Int64 = v_value12 >> v_sh_prom
        v_conv = Int32(truncatingIfNeeded: v_shr)
        let v_blocksizes2: Int64 = try displaced(v_value5, 0)
        let v_arrayidx3: Int64 = try displaced(v_blocksizes2, 0)
        let v_value19: Int64 = try load(v_arrayidx3, Int64.self)
        let v_add4: Int32 = v_value7 &+ 1
        let v_sh_prom5: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_add4))
        let v_shr6: Int64 = v_value19 >> v_sh_prom5
        v_conv7 = Int32(truncatingIfNeeded: v_shr6)
        let v_blocksizes8: Int64 = try displaced(v_value5, 0)
        let v_arrayidx9: Int64 = try displaced(v_blocksizes8, 8)
        let v_value26: Int64 = try load(v_arrayidx9, Int64.self)
        let v_add10: Int32 = v_value7 &+ 1
        let v_sh_prom11: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_add10))
        let v_shr12: Int64 = v_value26 >> v_sh_prom11
        v_conv13 = Int32(truncatingIfNeeded: v_shr12)
        let v_pcm_returned: Int64 = try displaced(v_v, 40)
        let v_value32: Int32 = try load(v_pcm_returned, Int32.self)
        let v_cmp: Bool = v_value32 < 0
        if v_cmp {
            v_retval_0 = 0
        } else {
            let v_centerW: Int64 = try displaced(v_v, 80)
            let v_value39: Int64 = try load(v_centerW, Int64.self)
            let v_conv15: Int64 = Int64(truncatingIfNeeded: v_conv13)
            let v_cmp16: Bool = v_value39 == v_conv15
            if v_cmp16 {
                v_j_0 = 0
                loop2: while true {
                    let v_channels: Int64 = try displaced(v_value3, 4)
                    let v_value49: Int32 = try load(v_channels, Int32.self)
                    let v_cmp19: Bool = v_j_0 < v_value49
                    if v_cmp19 {
                        let v_pcm21: Int64 = try displaced(v_v, 16)
                        let v_value55: Int64 = try load(v_pcm21, Int64.self)
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx22: Int64 = try displaced(v_value55, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        v_value58 = try load(v_arrayidx22, Int64.self)
                        v_i_0 = 0
                        loop4: while true {
                            let v_cmp24: Bool = v_i_0 < v_conv13
                            if v_cmp24 {
                                let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx28: Int64 = try displaced(v_value58, addOffset(0, scaled(Int64(v_idxprom27), 4)))
                                let v_value68: Float = try load(v_arrayidx28, Float.self)
                                let v_add29: Int32 = v_i_0 &+ v_conv13
                                let v_idxprom30: Int64 = Int64(truncatingIfNeeded: v_add29)
                                let v_arrayidx31: Int64 = try displaced(v_value58, addOffset(0, scaled(Int64(v_idxprom30), 4)))
                                let v_value72: Float = try load(v_arrayidx31, Float.self)
                                let v_idxprom32: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx33: Int64 = try displaced(v_value58, addOffset(0, scaled(Int64(v_idxprom32), 4)))
                                try store(v_arrayidx33, Float(v_value72))
                                let v_add34: Int32 = v_i_0 &+ v_conv13
                                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_add34)
                                let v_arrayidx36: Int64 = try displaced(v_value58, addOffset(0, scaled(Int64(v_idxprom35), 4)))
                                try store(v_arrayidx36, Float(v_value68))
                                v_inc = v_i_0 &+ 1
                                v_i_0 = v_inc
                                continue loop4
                            } else {
                                break loop4
                            }
                        }
                        v_inc38 = v_j_0 &+ 1
                        v_j_0 = v_inc38
                        continue loop2
                    } else {
                        break loop2
                    }
                }
                let v_pcm_current: Int64 = try displaced(v_v, 36)
                let v_value83: Int32 = try load(v_pcm_current, Int32.self)
                let v_sub: Int32 = v_value83 &- v_conv13
                try store(v_pcm_current, Int32(v_sub))
                let v_pcm_returned40: Int64 = try displaced(v_v, 40)
                let v_value87: Int32 = try load(v_pcm_returned40, Int32.self)
                let v_sub41: Int32 = v_value87 &- v_conv13
                try store(v_pcm_returned40, Int32(v_sub41))
                let v_centerW42: Int64 = try displaced(v_v, 80)
                try store(v_centerW42, Int64(0))
            } else {
            }
            let v_lW: Int64 = try displaced(v_v, 56)
            let v_value94: Int64 = try load(v_lW, Int64.self)
            let v_W44: Int64 = try displaced(v_v, 64)
            let v_value96: Int64 = try load(v_W44, Int64.self)
            let v_xor: Int64 = v_value94 ^ v_value96
            let v_cmp45: Bool = v_xor == 1
            if v_cmp45 {
                v_j_1 = 0
                loop9: while true {
                    let v_channels49: Int64 = try displaced(v_value3, 4)
                    let v_value106: Int32 = try load(v_channels49, Int32.self)
                    let v_cmp50: Bool = v_j_1 < v_value106
                    if v_cmp50 {
                        let v_pcm53: Int64 = try displaced(v_v, 16)
                        let v_value112: Int64 = try load(v_pcm53, Int64.self)
                        let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx55: Int64 = try displaced(v_value112, addOffset(0, scaled(Int64(v_idxprom54), 8)))
                        v_value115 = try load(v_arrayidx55, Int64.self)
                        let v_pcm56: Int64 = try displaced(v_v, 16)
                        let v_value117: Int64 = try load(v_pcm56, Int64.self)
                        let v_idxprom57: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx58: Int64 = try displaced(v_value117, addOffset(0, scaled(Int64(v_idxprom57), 8)))
                        let v_value120: Int64 = try load(v_arrayidx58, Int64.self)
                        let v_sub59: Int32 = v_conv13 &- v_conv7
                        let v_div: Int32 = try signedDivision(v_sub59, 2, remainder: false)
                        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_div)
                        v_add_ptr = try displaced(v_value120, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                        let v_add60: Int32 = v_conv13 &+ v_conv7
                        let v_div61: Int32 = try signedDivision(v_add60, 2, remainder: false)
                        v_sub62 = v_div61 &- 1
                        v_i_1 = v_sub62
                        loop11: while true {
                            let v_cmp64: Bool = v_i_1 >= 0
                            if v_cmp64 {
                                let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx68: Int64 = try displaced(v_value115, addOffset(0, scaled(Int64(v_idxprom67), 4)))
                                let v_value137: Float = try load(v_arrayidx68, Float.self)
                                let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx70: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom69), 4)))
                                try store(v_arrayidx70, Float(v_value137))
                                v_dec = v_i_1 &+ -1
                                v_i_1 = v_dec
                                continue loop11
                            } else {
                                break loop11
                            }
                        }
                        v_inc74 = v_j_1 &+ 1
                        v_j_1 = v_inc74
                        continue loop9
                    } else {
                        break loop9
                    }
                }
                let v_sub76: Int32 = v_conv13 &- v_conv7
                let v_div77: Int32 = try signedDivision(v_sub76, 2, remainder: false)
                let v_pcm_returned78: Int64 = try displaced(v_v, 40)
                let v_value146: Int32 = try load(v_pcm_returned78, Int32.self)
                let v_add79: Int32 = v_value146 &+ v_div77
                try store(v_pcm_returned78, Int32(v_add79))
                let v_sub80: Int32 = v_conv13 &- v_conv7
                let v_div81: Int32 = try signedDivision(v_sub80, 2, remainder: false)
                let v_pcm_current82: Int64 = try displaced(v_v, 36)
                let v_value152: Int32 = try load(v_pcm_current82, Int32.self)
                let v_add83: Int32 = v_value152 &+ v_div81
                try store(v_pcm_current82, Int32(v_add83))
            } else {
                let v_lW84: Int64 = try displaced(v_v, 56)
                let v_value158: Int64 = try load(v_lW84, Int64.self)
                let v_cmp85: Bool = v_value158 == 0
                if v_cmp85 {
                    v_j_2 = 0
                    loop16: while true {
                        let v_channels89: Int64 = try displaced(v_value3, 4)
                        let v_value166: Int32 = try load(v_channels89, Int32.self)
                        let v_cmp90: Bool = v_j_2 < v_value166
                        if v_cmp90 {
                            let v_pcm94: Int64 = try displaced(v_v, 16)
                            let v_value172: Int64 = try load(v_pcm94, Int64.self)
                            let v_idxprom95: Int64 = Int64(truncatingIfNeeded: v_j_2)
                            let v_arrayidx96: Int64 = try displaced(v_value172, addOffset(0, scaled(Int64(v_idxprom95), 8)))
                            v_value175 = try load(v_arrayidx96, Int64.self)
                            let v_pcm98: Int64 = try displaced(v_v, 16)
                            let v_value177: Int64 = try load(v_pcm98, Int64.self)
                            let v_idxprom99: Int64 = Int64(truncatingIfNeeded: v_j_2)
                            let v_arrayidx100: Int64 = try displaced(v_value177, addOffset(0, scaled(Int64(v_idxprom99), 8)))
                            let v_value180: Int64 = try load(v_arrayidx100, Int64.self)
                            let v_idx_ext101: Int64 = Int64(truncatingIfNeeded: v_conv13)
                            let v_add_ptr102: Int64 = try displaced(v_value180, addOffset(0, scaled(Int64(v_idx_ext101), 4)))
                            let v_idx_ext103: Int64 = Int64(truncatingIfNeeded: v_conv7)
                            let v_idx_neg: Int64 = 0 &- v_idx_ext103
                            v_add_ptr104 = try displaced(v_add_ptr102, addOffset(0, scaled(Int64(v_idx_neg), 4)))
                            v_sub105 = v_conv7 &- 1
                            v_i_2 = v_sub105
                            loop18: while true {
                                let v_cmp107: Bool = v_i_2 >= 0
                                if v_cmp107 {
                                    let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_i_2)
                                    let v_arrayidx111: Int64 = try displaced(v_value175, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                                    let v_value196: Float = try load(v_arrayidx111, Float.self)
                                    let v_idxprom112: Int64 = Int64(truncatingIfNeeded: v_i_2)
                                    let v_arrayidx113: Int64 = try displaced(v_add_ptr104, addOffset(0, scaled(Int64(v_idxprom112), 4)))
                                    try store(v_arrayidx113, Float(v_value196))
                                    v_dec115 = v_i_2 &+ -1
                                    v_i_2 = v_dec115
                                    continue loop18
                                } else {
                                    break loop18
                                }
                            }
                            v_inc118 = v_j_2 &+ 1
                            v_j_2 = v_inc118
                            continue loop16
                        } else {
                            break loop16
                        }
                    }
                    let v_sub120: Int32 = v_conv13 &- v_conv7
                    let v_pcm_returned121: Int64 = try displaced(v_v, 40)
                    let v_value204: Int32 = try load(v_pcm_returned121, Int32.self)
                    let v_add122: Int32 = v_value204 &+ v_sub120
                    try store(v_pcm_returned121, Int32(v_add122))
                    let v_sub123: Int32 = v_conv13 &- v_conv7
                    let v_pcm_current124: Int64 = try displaced(v_v, 36)
                    let v_value209: Int32 = try load(v_pcm_current124, Int32.self)
                    let v_add125: Int32 = v_value209 &+ v_sub123
                    try store(v_pcm_current124, Int32(v_add125))
                } else {
                }
            }
            let v_tobool: Bool = v_pcm != 0
            if v_tobool {
                v_i129_0 = 0
                loop23: while true {
                    let v_channels131: Int64 = try displaced(v_value3, 4)
                    let v_value221: Int32 = try load(v_channels131, Int32.self)
                    let v_cmp132: Bool = v_i129_0 < v_value221
                    if v_cmp132 {
                        let v_pcm135: Int64 = try displaced(v_v, 16)
                        let v_value226: Int64 = try load(v_pcm135, Int64.self)
                        let v_idxprom136: Int64 = Int64(truncatingIfNeeded: v_i129_0)
                        let v_arrayidx137: Int64 = try displaced(v_value226, addOffset(0, scaled(Int64(v_idxprom136), 8)))
                        let v_value229: Int64 = try load(v_arrayidx137, Int64.self)
                        let v_pcm_returned138: Int64 = try displaced(v_v, 40)
                        let v_value231: Int32 = try load(v_pcm_returned138, Int32.self)
                        let v_idx_ext139: Int64 = Int64(truncatingIfNeeded: v_value231)
                        let v_add_ptr140: Int64 = try displaced(v_value229, addOffset(0, scaled(Int64(v_idx_ext139), 4)))
                        let v_pcmret: Int64 = try displaced(v_v, 24)
                        let v_value235: Int64 = try load(v_pcmret, Int64.self)
                        let v_idxprom141: Int64 = Int64(truncatingIfNeeded: v_i129_0)
                        let v_arrayidx142: Int64 = try displaced(v_value235, addOffset(0, scaled(Int64(v_idxprom141), 8)))
                        try store(v_arrayidx142, Int64(v_add_ptr140))
                        v_inc144 = v_i129_0 &+ 1
                        v_i129_0 = v_inc144
                        continue loop23
                    } else {
                        break loop23
                    }
                }
                let v_pcmret146: Int64 = try displaced(v_v, 24)
                let v_value241: Int64 = try load(v_pcmret146, Int64.self)
                try store(v_pcm, Int64(v_value241))
            } else {
            }
            let v_add148: Int32 = v_conv13 &+ v_conv
            let v_pcm_returned149: Int64 = try displaced(v_v, 40)
            let v_value246: Int32 = try load(v_pcm_returned149, Int32.self)
            v_sub150 = v_add148 &- v_value246
            v_retval_0 = v_sub150
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_synthesis_pcmout(_ v_v: Int64, _ v_pcm: Int64) throws -> Int32 {
        if v_pcm == 0, v_v >> 32 != 1 { return try pendingSynthesisSamples(v_v) }
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_sub: Int32 = 0
        var v_value3: Int64 = 0
        let v_vi1: Int64 = try displaced(v_v, 8)
        v_value3 = try load(v_vi1, Int64.self)
        let v_pcm_returned: Int64 = try displaced(v_v, 40)
        let v_value5: Int32 = try load(v_pcm_returned, Int32.self)
        let v_cmp: Bool = v_value5 > -1
        if v_cmp {
            let v_pcm_returned2: Int64 = try displaced(v_v, 40)
            let v_value12: Int32 = try load(v_pcm_returned2, Int32.self)
            let v_pcm_current: Int64 = try displaced(v_v, 36)
            let v_value14: Int32 = try load(v_pcm_current, Int32.self)
            let v_cmp3: Bool = v_value12 < v_value14
            if v_cmp3 {
                let v_tobool: Bool = v_pcm != 0
                if v_tobool {
                    v_i_0 = 0
                    loop3: while true {
                        let v_channels: Int64 = try displaced(v_value3, 4)
                        let v_value26: Int32 = try load(v_channels, Int32.self)
                        let v_cmp5: Bool = v_i_0 < v_value26
                        if v_cmp5 {
                            let v_pcm6: Int64 = try displaced(v_v, 16)
                            let v_value31: Int64 = try load(v_pcm6, Int64.self)
                            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                            let v_arrayidx: Int64 = try displaced(v_value31, addOffset(0, scaled(Int64(v_idxprom), 8)))
                            let v_value34: Int64 = try load(v_arrayidx, Int64.self)
                            let v_pcm_returned7: Int64 = try displaced(v_v, 40)
                            let v_value36: Int32 = try load(v_pcm_returned7, Int32.self)
                            let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value36)
                            let v_add_ptr: Int64 = try displaced(v_value34, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                            let v_pcmret: Int64 = try displaced(v_v, 24)
                            let v_value40: Int64 = try load(v_pcmret, Int64.self)
                            let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_i_0)
                            let v_arrayidx9: Int64 = try displaced(v_value40, addOffset(0, scaled(Int64(v_idxprom8), 8)))
                            try store(v_arrayidx9, Int64(v_add_ptr))
                            v_inc = v_i_0 &+ 1
                            v_i_0 = v_inc
                            continue loop3
                        } else {
                            break loop3
                        }
                    }
                    let v_pcmret10: Int64 = try displaced(v_v, 24)
                    let v_value46: Int64 = try load(v_pcmret10, Int64.self)
                    try store(v_pcm, Int64(v_value46))
                } else {
                }
                let v_pcm_current11: Int64 = try displaced(v_v, 36)
                let v_value50: Int32 = try load(v_pcm_current11, Int32.self)
                let v_pcm_returned12: Int64 = try displaced(v_v, 40)
                let v_value52: Int32 = try load(v_pcm_returned12, Int32.self)
                v_sub = v_value50 &- v_value52
                v_retval_0 = v_sub
            } else {
                v_retval_0 = 0
            }
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_synthesis_read(_ v_v: Int64, _ v_n: Int32) throws -> Int32 {
        if v_v >> 32 != 1 { return try consumeSynthesisSamples(v_v, count: v_n) }
        var v_retval_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_tobool: Bool = v_n != 0
                if v_tobool {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // land.lhs.true
                let v_pcm_returned: Int64 = try displaced(v_v, 40)
                let v_value8: Int32 = try load(v_pcm_returned, Int32.self)
                let v_add: Int32 = v_value8 &+ v_n
                let v_pcm_current: Int64 = try displaced(v_v, 36)
                let v_value11: Int32 = try load(v_pcm_current, Int32.self)
                let v_cmp: Bool = v_add > v_value11
                if v_cmp {
                    v_retval_0 = -131
                    block = 3
                    continue
                }
                block = 2
                continue
            case 2: // if.end
                let v_pcm_returned1: Int64 = try displaced(v_v, 40)
                let v_value16: Int32 = try load(v_pcm_returned1, Int32.self)
                let v_add2: Int32 = v_value16 &+ v_n
                try store(v_pcm_returned1, Int32(v_add2))
                v_retval_0 = 0
                block = 3
                continue
            case 3: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_synthesis_restart(_ v_v: Int64) throws -> Int32 {
        var v_retval_0: Int32 = 0
        var v_value13: Int64 = 0
        var v_value2: Int64 = 0
        let v_vi1: Int64 = try displaced(v_v, 8)
        v_value2 = try load(v_vi1, Int64.self)
        let v_backend_state: Int64 = try displaced(v_v, 136)
        let v_value4: Int64 = try load(v_backend_state, Int64.self)
        let v_tobool: Bool = v_value4 != 0
        let v_tobool2: Bool = v_value2 != 0
        let v_or_cond: Bool = v_tobool ? v_tobool2 : false
        if v_or_cond {
            let v_codec_setup: Int64 = try displaced(v_value2, 48)
            v_value13 = try load(v_codec_setup, Int64.self)
            let v_tobool5: Bool = v_value13 != 0
            if v_tobool5 {
                let v_halfrate_flag: Int64 = try displaced(v_value13, 5776)
                let v_value18: Int32 = try load(v_halfrate_flag, Int32.self)
                let v_blocksizes: Int64 = try displaced(v_value13, 0)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, 8)
                let v_value21: Int64 = try load(v_arrayidx, Int64.self)
                let v_add: Int32 = v_value18 &+ 1
                let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_add))
                let v_shr: Int64 = v_value21 >> v_sh_prom
                let v_centerW: Int64 = try displaced(v_v, 80)
                try store(v_centerW, Int64(v_shr))
                let v_centerW8: Int64 = try displaced(v_v, 80)
                let v_value28: Int64 = try load(v_centerW8, Int64.self)
                let v_sh_prom9: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value18))
                let v_shr10: Int64 = v_value28 >> v_sh_prom9
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_shr10)
                let v_pcm_current: Int64 = try displaced(v_v, 36)
                try store(v_pcm_current, Int32(v_conv))
                let v_pcm_returned: Int64 = try displaced(v_v, 40)
                try store(v_pcm_returned, Int32(-1))
                let v_granulepos: Int64 = try displaced(v_v, 88)
                try store(v_granulepos, Int64(-1))
                let v_sequence: Int64 = try displaced(v_v, 96)
                try store(v_sequence, Int64(-1))
                let v_eofflag: Int64 = try displaced(v_v, 48)
                try store(v_eofflag, Int32(0))
                let v_backend_state11: Int64 = try displaced(v_v, 136)
                let v_value43: Int64 = try load(v_backend_state11, Int64.self)
                let v_sample_count: Int64 = try displaced(v_value43, 224)
                try store(v_sample_count, Int64(-1))
                v_retval_0 = 0
            } else {
                v_retval_0 = -1
            }
        } else {
            v_retval_0 = -1
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_window(_ v_v: Int64, _ v_W: Int32) throws -> Int64 {
        var v_call: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_value7: Int32 = 0
        var v_value9: Int64 = 0
        let v_vi1: Int64 = try displaced(v_v, 8)
        let v_value3: Int64 = try load(v_vi1, Int64.self)
        let v_codec_setup: Int64 = try displaced(v_value3, 48)
        let v_value5: Int64 = try load(v_codec_setup, Int64.self)
        let v_halfrate_flag: Int64 = try displaced(v_value5, 5776)
        v_value7 = try load(v_halfrate_flag, Int32.self)
        let v_backend_state: Int64 = try displaced(v_v, 136)
        v_value9 = try load(v_backend_state, Int64.self)
        let v_window: Int64 = try displaced(v_value9, 8)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_W)
        let v_arrayidx: Int64 = try displaced(v_window, addOffset(0, scaled(Int64(v_idxprom), 4)))
        let v_value13: Int32 = try load(v_arrayidx, Int32.self)
        let v_sub: Int32 = v_value13 &- 1
        let v_cmp: Bool = v_sub < 0
        if v_cmp {
            v_retval_0 = 0
        } else {
            let v_window2: Int64 = try displaced(v_value9, 8)
            let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_W)
            let v_arrayidx4: Int64 = try displaced(v_window2, addOffset(0, scaled(Int64(v_idxprom3), 4)))
            let v_value23: Int32 = try load(v_arrayidx4, Int32.self)
            let v_sub5: Int32 = v_value23 &- v_value7
            v_call = try port__vorbis_window_get(v_sub5)
            v_retval_0 = v_call
        }
        return v_retval_0
    }
}
