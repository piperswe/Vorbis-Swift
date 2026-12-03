// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/psy.c
extension Kernel {
    func port__vi_gpsy_free(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_i, 0, 492, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port__vi_psy_free(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_i, 0, 520, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port__vp_ampmax_decay(_ v_amp: Float, _ v_vd: Int64) throws -> Float {
        let v_vi1: Int64 = try displaced(v_vd, 8)
        let v_value3: Int64 = try load(v_vi1, Int64.self)
        let v_codec_setup: Int64 = try displaced(v_value3, 48)
        let v_value5: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_g_param: Int64 = try displaced(v_value5, 4944)
        let v_blocksizes: Int64 = try displaced(v_value5, 0)
        let v_W: Int64 = try displaced(v_vd, 64)
        let v_value9: Int64 = try load(v_W, Int64.self)
        let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value9), 8)))
        let v_value11: Int64 = try load(v_arrayidx, Int64.self)
        let v_div: Int64 = try signedDivision(v_value11, 2, remainder: false)
        let v_conv: Int32 = Int32(truncatingIfNeeded: v_div)
        let v_conv2: Float = Float(v_conv)
        let v_rate: Int64 = try displaced(v_value3, 8)
        let v_value16: Int64 = try load(v_rate, Int64.self)
        let v_conv3: Float = Float(v_value16)
        let v_div4: Float = v_conv2 / v_conv3
        let v_ampmax_att_per_sec: Int64 = try displaced(v_psy_g_param, 68)
        let v_value20: Float = try load(v_ampmax_att_per_sec, Float.self)
        let v_mul: Float = v_div4 * v_value20
        let v_add: Float = v_amp + v_mul
        let v_cmp: Bool = v_add < Float(bitPattern: 3323739136)
        let v_amp_addr_0: Float = v_cmp ? Float(bitPattern: 3323739136) : v_add
        return v_amp_addr_0
    }

    func port__vp_couple_quantize_normalize(_ v_blobno: Int32, _ v_g: Int64, _ v_p: Int64, _ v_vi: Int64, _ v_mdct: Int64, _ v_iwork: Int64, _ v_nonzero: Int64, _ v_sliding_lowpass: Int32, _ v_ch: Int32) throws -> Void {
        var v_add454: Int32 = 0
        var v_arrayidx111: Int64 = 0
        var v_arrayidx242: Int64 = 0
        var v_arrayidx246: Int64 = 0
        var v_cond: Int32 = 0
        var v_cond97: Int32 = 0
        var v_conv: Float = 0
        var v_conv15: Float = 0
        var v_conv33: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc129: Int32 = 0
        var v_inc186: Int32 = 0
        var v_inc221: Int32 = 0
        var v_inc226: Int32 = 0
        var v_inc228: Int32 = 0
        var v_inc433: Int32 = 0
        var v_inc448: Int32 = 0
        var v_inc451: Int32 = 0
        var v_inc487: Int32 = 0
        var v_inc85: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_k_0: Int32 = 0
        var v_postpoint_0: Float = 0
        var v_step_0: Int32 = 0
        var v_track_0: Int32 = 0
        var v_track_1: Int32 = 0
        var v_track_2: Int32 = 0
        var v_value10: Int32 = 0
        var v_value23: Int32 = 0
        var v_value35: Int32 = 0
        var v_value382: Int32 = 0
        var v_value386: Int32 = 0
        var v_value399: Int64 = 0
        var v_value402: Int64 = 0
        var v_value405: Int64 = 0
        var v_value408: Int64 = 0
        var v_value411: Int64 = 0
        var v_value414: Int64 = 0
        var v_value417: Int64 = 0
        var v_value420: Int64 = 0
        var v_value499: Int32 = 0
        var v_value502: Int32 = 0
        var v_value54: Int64 = 0
        var v_value57: Int64 = 0
        var v_value60: Int64 = 0
        var v_value63: Int64 = 0
        var v_value66: Int64 = 0
        var v_value72: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_n1: Int64 = try displaced(v_p, 0)
                v_value10 = try load(v_n1, Int32.self)
                let v_vi2: Int64 = try displaced(v_p, 8)
                let v_value12: Int64 = try load(v_vi2, Int64.self)
                let v_normal_p: Int64 = try displaced(v_value12, 500)
                let v_value14: Int32 = try load(v_normal_p, Int32.self)
                let v_tobool: Bool = v_value14 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_cond = 16
                block = 2
                continue
            case 1: // cond.true
                let v_vi3: Int64 = try displaced(v_p, 8)
                let v_value21: Int64 = try load(v_vi3, Int64.self)
                let v_normal_partition: Int64 = try displaced(v_value21, 508)
                v_value23 = try load(v_normal_partition, Int32.self)
                v_cond = v_value23
                block = 2
                continue
            case 2: // cond.end
                let v_coupling_pointlimit: Int64 = try displaced(v_g, 132)
                let v_vi4: Int64 = try displaced(v_p, 8)
                let v_value28: Int64 = try load(v_vi4, Int64.self)
                let v_blockflag: Int64 = try displaced(v_value28, 0)
                let v_value30: Int32 = try load(v_blockflag, Int32.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_value30)
                let v_arrayidx: Int64 = try displaced(v_coupling_pointlimit, addOffset(0, scaled(Int64(v_idxprom), 60)))
                let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_blobno)
                let v_arrayidx6: Int64 = try displaced(v_arrayidx, addOffset(0, scaled(Int64(v_idxprom5), 4)))
                v_value35 = try load(v_arrayidx6, Int32.self)
                let v_coupling_prepointamp: Int64 = try displaced(v_g, 252)
                let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_blobno)
                let v_arrayidx8: Int64 = try displaced(v_coupling_prepointamp, addOffset(0, scaled(Int64(v_idxprom7), 4)))
                let v_value39: Int32 = try load(v_arrayidx8, Int32.self)
                let v_idxprom9: Int64 = Int64(truncatingIfNeeded: v_value39)
                let v_arrayidx10: Int64 = try displaced((tableBase + 1472), addOffset(0, scaled(Int64(v_idxprom9), 8)))
                let v_value42: Double = try load(v_arrayidx10, Double.self)
                v_conv = Float(v_value42)
                let v_coupling_postpointamp: Int64 = try displaced(v_g, 312)
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_blobno)
                let v_arrayidx12: Int64 = try displaced(v_coupling_postpointamp, addOffset(0, scaled(Int64(v_idxprom11), 4)))
                let v_value47: Int32 = try load(v_arrayidx12, Int32.self)
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_value47)
                let v_arrayidx14: Int64 = try displaced((tableBase + 1472), addOffset(0, scaled(Int64(v_idxprom13), 8)))
                let v_value50: Double = try load(v_arrayidx14, Double.self)
                v_conv15 = Float(v_value50)
                let v_conv16: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul: Int64 = v_conv16 &* 8
                v_value54 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value54)
                let v_conv17: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul18: Int64 = v_conv17 &* 8
                v_value57 = try allocate(scaled(Int64(v_mul18), 1))
                stack.append(v_value57)
                let v_conv19: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul20: Int64 = v_conv19 &* 8
                v_value60 = try allocate(scaled(Int64(v_mul20), 1))
                stack.append(v_value60)
                let v_conv21: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul22: Int64 = v_conv21 &* 8
                v_value63 = try allocate(scaled(Int64(v_mul22), 1))
                stack.append(v_value63)
                let v_conv23: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul24: Int64 = v_conv23 &* 4
                v_value66 = try allocate(scaled(Int64(v_mul24), 1))
                stack.append(v_value66)
                let v_coupling_steps: Int64 = try displaced(v_vi, 1156)
                let v_value68: Int32 = try load(v_coupling_steps, Int32.self)
                let v_add: Int32 = v_ch &+ v_value68
                let v_conv25: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_mul26: Int64 = v_conv25 &* 4
                v_value72 = try allocate(scaled(Int64(v_mul26), 1))
                stack.append(v_value72)
                let v_cmp: Bool = v_value10 > 1000
                if v_cmp {
                    block = 3
                    continue
                }
                v_postpoint_0 = v_conv15
                block = 4
                continue
            case 3: // if.then
                let v_coupling_postpointamp28: Int64 = try displaced(v_g, 312)
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_blobno)
                let v_arrayidx30: Int64 = try displaced(v_coupling_postpointamp28, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                let v_value80: Int32 = try load(v_arrayidx30, Int32.self)
                let v_idxprom31: Int64 = Int64(truncatingIfNeeded: v_value80)
                let v_arrayidx32: Int64 = try displaced((tableBase + 1552), addOffset(0, scaled(Int64(v_idxprom31), 8)))
                let v_value83: Double = try load(v_arrayidx32, Double.self)
                v_conv33 = Float(v_value83)
                v_postpoint_0 = v_conv33
                block = 4
                continue
            case 4: // if.end
                let v_mul34: Int32 = v_ch &* v_cond
                let v_conv35: Int64 = Int64(truncatingIfNeeded: v_mul34)
                let v_mul36: Int64 = v_conv35 &* 4
                let v_value90 = try allocate(scaled(Int64(v_mul36), 1))
                stack.append(v_value90)
                let v_arrayidx37: Int64 = try displaced(v_value54, 0)
                try store(v_arrayidx37, Int64(v_value90))
                let v_mul38: Int32 = v_ch &* v_cond
                let v_conv39: Int64 = Int64(truncatingIfNeeded: v_mul38)
                let v_mul40: Int64 = v_conv39 &* 4
                let v_value96 = try allocate(scaled(Int64(v_mul40), 1))
                stack.append(v_value96)
                let v_arrayidx41: Int64 = try displaced(v_value57, 0)
                try store(v_arrayidx41, Int64(v_value96))
                let v_mul42: Int32 = v_ch &* v_cond
                let v_conv43: Int64 = Int64(truncatingIfNeeded: v_mul42)
                let v_mul44: Int64 = v_conv43 &* 4
                let v_value102 = try allocate(scaled(Int64(v_mul44), 1))
                stack.append(v_value102)
                let v_arrayidx45: Int64 = try displaced(v_value60, 0)
                try store(v_arrayidx45, Int64(v_value102))
                let v_mul46: Int32 = v_ch &* v_cond
                let v_conv47: Int64 = Int64(truncatingIfNeeded: v_mul46)
                let v_mul48: Int64 = v_conv47 &* 4
                let v_value108 = try allocate(scaled(Int64(v_mul48), 1))
                stack.append(v_value108)
                let v_arrayidx49: Int64 = try displaced(v_value63, 0)
                try store(v_arrayidx49, Int64(v_value108))
                v_i_0 = 1
                block = 5
                continue
            case 5: // for.cond
                let v_cmp50: Bool = v_i_0 < v_ch
                if v_cmp50 {
                    block = 6
                    continue
                }
                v_i_1 = 0
                block = 7
                continue
            case 6: // for.body
                let v_arrayidx52: Int64 = try displaced(v_value54, 0)
                let v_value120: Int64 = try load(v_arrayidx52, Int64.self)
                let v_mul53: Int32 = v_cond &* v_i_0
                let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_mul53)
                let v_arrayidx55: Int64 = try displaced(v_value120, addOffset(0, scaled(Int64(v_idxprom54), 4)))
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx57: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom56), 8)))
                try store(v_arrayidx57, Int64(v_arrayidx55))
                let v_arrayidx58: Int64 = try displaced(v_value57, 0)
                let v_value128: Int64 = try load(v_arrayidx58, Int64.self)
                let v_mul59: Int32 = v_cond &* v_i_0
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_mul59)
                let v_arrayidx61: Int64 = try displaced(v_value128, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                let v_idxprom62: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx63: Int64 = try displaced(v_value57, addOffset(0, scaled(Int64(v_idxprom62), 8)))
                try store(v_arrayidx63, Int64(v_arrayidx61))
                let v_arrayidx64: Int64 = try displaced(v_value60, 0)
                let v_value136: Int64 = try load(v_arrayidx64, Int64.self)
                let v_mul65: Int32 = v_cond &* v_i_0
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_mul65)
                let v_arrayidx67: Int64 = try displaced(v_value136, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx69: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom68), 8)))
                try store(v_arrayidx69, Int64(v_arrayidx67))
                let v_arrayidx70: Int64 = try displaced(v_value63, 0)
                let v_value144: Int64 = try load(v_arrayidx70, Int64.self)
                let v_mul71: Int32 = v_cond &* v_i_0
                let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_mul71)
                let v_arrayidx73: Int64 = try displaced(v_value144, addOffset(0, scaled(Int64(v_idxprom72), 4)))
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx75: Int64 = try displaced(v_value63, addOffset(0, scaled(Int64(v_idxprom74), 8)))
                try store(v_arrayidx75, Int64(v_arrayidx73))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 5
                continue
            case 7: // for.cond76
                let v_coupling_steps77: Int64 = try displaced(v_vi, 1156)
                let v_value156: Int32 = try load(v_coupling_steps77, Int32.self)
                let v_add78: Int32 = v_ch &+ v_value156
                let v_cmp79: Bool = v_i_1 < v_add78
                if v_cmp79 {
                    block = 8
                    continue
                }
                v_i_2 = 0
                block = 9
                continue
            case 8: // for.body81
                let v_idxprom82: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx83: Int64 = try displaced(v_value72, addOffset(0, scaled(Int64(v_idxprom82), 4)))
                try store(v_arrayidx83, Float(Float(bitPattern: 0)))
                v_inc85 = v_i_1 &+ 1
                v_i_1 = v_inc85
                block = 7
                continue
            case 9: // for.cond87
                let v_cmp88: Bool = v_i_2 < v_value10
                if v_cmp88 {
                    block = 10
                    continue
                }
                v_i_3 = 0
                block = 48
                continue
            case 10: // for.body90
                let v_sub: Int32 = v_value10 &- v_i_2
                let v_cmp91: Bool = v_cond > v_sub
                let v_sub94: Int32 = v_value10 &- v_i_2
                v_cond97 = v_cmp91 ? v_sub94 : v_cond
                let v_conv98: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul99: Int64 = 4 &* v_conv98
                try port_llvm_memcpy_p0_p0_i64(v_value66, v_nonzero, v_mul99, false)
                let v_arrayidx100: Int64 = try displaced(v_value63, 0)
                let v_value181: Int64 = try load(v_arrayidx100, Int64.self)
                let v_mul101: Int32 = v_ch &* v_cond
                let v_conv102: Int64 = Int64(truncatingIfNeeded: v_mul101)
                let v_mul103: Int64 = v_conv102 &* 4
                try port_llvm_memset_p0_i64(v_value181, 0, v_mul103, false)
                (v_track_0, v_k_0) = (0, 0)
                block = 11
                continue
            case 11: // for.cond104
                let v_cmp105: Bool = v_k_0 < v_ch
                if v_cmp105 {
                    block = 12
                    continue
                }
                (v_track_1, v_step_0) = (v_track_0, 0)
                block = 25
                continue
            case 12: // for.body107
                let v_idxprom108: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx109: Int64 = try displaced(v_iwork, addOffset(0, scaled(Int64(v_idxprom108), 8)))
                let v_value200: Int64 = try load(v_arrayidx109, Int64.self)
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_i_2)
                v_arrayidx111 = try displaced(v_value200, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                let v_idxprom112: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx113: Int64 = try displaced(v_value66, addOffset(0, scaled(Int64(v_idxprom112), 4)))
                let v_value205: Int32 = try load(v_arrayidx113, Int32.self)
                let v_tobool114: Bool = v_value205 != 0
                if v_tobool114 {
                    v_j_0 = 0
                    block = 13
                    continue
                }
                v_j_2 = 0
                block = 21
                continue
            case 13: // for.cond116
                let v_cmp117: Bool = v_j_0 < v_cond97
                if v_cmp117 {
                    block = 14
                    continue
                }
                block = 15
                continue
            case 14: // for.body119
                let v_idxprom120: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx121: Int64 = try displaced(v_arrayidx111, addOffset(0, scaled(Int64(v_idxprom120), 4)))
                let v_value218: Int32 = try load(v_arrayidx121, Int32.self)
                let v_idxprom122: Int64 = Int64(truncatingIfNeeded: v_value218)
                let v_arrayidx123: Int64 = try displaced((tableBase + 1632), addOffset(0, scaled(Int64(v_idxprom122), 4)))
                let v_value221: Float = try load(v_arrayidx123, Float.self)
                let v_idxprom124: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx125: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom124), 8)))
                let v_value224: Int64 = try load(v_arrayidx125, Int64.self)
                let v_idxprom126: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx127: Int64 = try displaced(v_value224, addOffset(0, scaled(Int64(v_idxprom126), 4)))
                try store(v_arrayidx127, Float(v_value221))
                v_inc129 = v_j_0 &+ 1
                v_j_0 = v_inc129
                block = 13
                continue
            case 15: // for.end130
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx132: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom131), 8)))
                let v_value231: Int64 = try load(v_arrayidx132, Int64.self)
                let v_idxprom133: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx134: Int64 = try displaced(v_value231, addOffset(0, scaled(Int64(v_idxprom133), 4)))
                let v_idxprom135: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx136: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom135), 8)))
                let v_value236: Int64 = try load(v_arrayidx136, Int64.self)
                let v_idxprom137: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx138: Int64 = try displaced(v_value63, addOffset(0, scaled(Int64(v_idxprom137), 8)))
                let v_value239: Int64 = try load(v_arrayidx138, Int64.self)
                try port_flag_lossless(v_value35, v_conv, v_postpoint_0, v_arrayidx134, v_value236, v_value239, v_i_2, v_cond97)
                v_j_1 = 0
                block = 16
                continue
            case 16: // for.cond139
                let v_cmp140: Bool = v_j_1 < v_cond97
                if v_cmp140 {
                    block = 17
                    continue
                }
                block = 20
                continue
            case 17: // for.body142
                let v_idxprom143: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx144: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom143), 8)))
                let v_value253: Int64 = try load(v_arrayidx144, Int64.self)
                let v_add145: Int32 = v_i_2 &+ v_j_1
                let v_idxprom146: Int64 = Int64(truncatingIfNeeded: v_add145)
                let v_arrayidx147: Int64 = try displaced(v_value253, addOffset(0, scaled(Int64(v_idxprom146), 4)))
                let v_value257: Float = try load(v_arrayidx147, Float.self)
                let v_idxprom148: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx149: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom148), 8)))
                let v_value260: Int64 = try load(v_arrayidx149, Int64.self)
                let v_add150: Int32 = v_i_2 &+ v_j_1
                let v_idxprom151: Int64 = Int64(truncatingIfNeeded: v_add150)
                let v_arrayidx152: Int64 = try displaced(v_value260, addOffset(0, scaled(Int64(v_idxprom151), 4)))
                let v_value264: Float = try load(v_arrayidx152, Float.self)
                let v_mul153: Float = v_value257 * v_value264
                let v_idxprom154: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx155: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom154), 8)))
                let v_value268: Int64 = try load(v_arrayidx155, Int64.self)
                let v_idxprom156: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx157: Int64 = try displaced(v_value268, addOffset(0, scaled(Int64(v_idxprom156), 4)))
                try store(v_arrayidx157, Float(v_mul153))
                let v_idxprom158: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx159: Int64 = try displaced(v_value57, addOffset(0, scaled(Int64(v_idxprom158), 8)))
                let v_value274: Int64 = try load(v_arrayidx159, Int64.self)
                let v_idxprom160: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx161: Int64 = try displaced(v_value274, addOffset(0, scaled(Int64(v_idxprom160), 4)))
                try store(v_arrayidx161, Float(v_mul153))
                let v_idxprom162: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx163: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom162), 8)))
                let v_value280: Int64 = try load(v_arrayidx163, Int64.self)
                let v_add164: Int32 = v_i_2 &+ v_j_1
                let v_idxprom165: Int64 = Int64(truncatingIfNeeded: v_add164)
                let v_arrayidx166: Int64 = try displaced(v_value280, addOffset(0, scaled(Int64(v_idxprom165), 4)))
                let v_value284: Float = try load(v_arrayidx166, Float.self)
                let v_cmp167: Bool = v_value284 < Float(bitPattern: 0)
                if v_cmp167 {
                    block = 18
                    continue
                }
                block = 19
                continue
            case 18: // if.then169
                let v_idxprom170: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx171: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom170), 8)))
                let v_value290: Int64 = try load(v_arrayidx171, Int64.self)
                let v_idxprom172: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx173: Int64 = try displaced(v_value290, addOffset(0, scaled(Int64(v_idxprom172), 4)))
                let v_value293: Float = try load(v_arrayidx173, Float.self)
                let v_mul174: Float = v_value293 * Float(bitPattern: 3212836864)
                try store(v_arrayidx173, Float(v_mul174))
                block = 19
                continue
            case 19: // if.end175
                let v_idxprom176: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx177: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom176), 8)))
                let v_value299: Int64 = try load(v_arrayidx177, Int64.self)
                let v_idxprom178: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx179: Int64 = try displaced(v_value299, addOffset(0, scaled(Int64(v_idxprom178), 4)))
                let v_value302: Float = try load(v_arrayidx179, Float.self)
                let v_idxprom180: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx181: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom180), 8)))
                let v_value305: Int64 = try load(v_arrayidx181, Int64.self)
                let v_idxprom182: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx183: Int64 = try displaced(v_value305, addOffset(0, scaled(Int64(v_idxprom182), 4)))
                let v_value308: Float = try load(v_arrayidx183, Float.self)
                let v_mul184: Float = v_value308 * v_value302
                try store(v_arrayidx183, Float(v_mul184))
                v_inc186 = v_j_1 &+ 1
                v_j_1 = v_inc186
                block = 16
                continue
            case 20: // for.end187
                let v_idxprom188: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx189: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom188), 8)))
                let v_value314: Int64 = try load(v_arrayidx189, Int64.self)
                let v_idxprom190: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx191: Int64 = try displaced(v_value57, addOffset(0, scaled(Int64(v_idxprom190), 8)))
                let v_value317: Int64 = try load(v_arrayidx191, Int64.self)
                let v_idxprom192: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx193: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom192), 8)))
                let v_value320: Int64 = try load(v_arrayidx193, Int64.self)
                let v_idxprom194: Int64 = Int64(truncatingIfNeeded: v_track_0)
                let v_arrayidx195: Int64 = try displaced(v_value72, addOffset(0, scaled(Int64(v_idxprom194), 4)))
                let v_value323: Float = try load(v_arrayidx195, Float.self)
                let v_call: Float = try port_noise_normalize(v_p, v_value35, v_value314, v_value317, v_value320, 0, v_value323, v_i_2, v_cond97, v_arrayidx111)
                let v_idxprom196: Int64 = Int64(truncatingIfNeeded: v_track_0)
                let v_arrayidx197: Int64 = try displaced(v_value72, addOffset(0, scaled(Int64(v_idxprom196), 4)))
                try store(v_arrayidx197, Float(v_call))
                block = 24
                continue
            case 21: // for.cond198
                let v_cmp199: Bool = v_j_2 < v_cond97
                if v_cmp199 {
                    block = 22
                    continue
                }
                block = 23
                continue
            case 22: // for.body201
                let v_idxprom202: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx203: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom202), 8)))
                let v_value338: Int64 = try load(v_arrayidx203, Int64.self)
                let v_idxprom204: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx205: Int64 = try displaced(v_value338, addOffset(0, scaled(Int64(v_idxprom204), 4)))
                try store(v_arrayidx205, Float(Float(bitPattern: 786163455)))
                let v_idxprom206: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx207: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom206), 8)))
                let v_value344: Int64 = try load(v_arrayidx207, Int64.self)
                let v_idxprom208: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx209: Int64 = try displaced(v_value344, addOffset(0, scaled(Int64(v_idxprom208), 4)))
                try store(v_arrayidx209, Float(Float(bitPattern: 0)))
                let v_idxprom210: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx211: Int64 = try displaced(v_value57, addOffset(0, scaled(Int64(v_idxprom210), 8)))
                let v_value350: Int64 = try load(v_arrayidx211, Int64.self)
                let v_idxprom212: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx213: Int64 = try displaced(v_value350, addOffset(0, scaled(Int64(v_idxprom212), 4)))
                try store(v_arrayidx213, Float(Float(bitPattern: 0)))
                let v_idxprom214: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx215: Int64 = try displaced(v_value63, addOffset(0, scaled(Int64(v_idxprom214), 8)))
                let v_value356: Int64 = try load(v_arrayidx215, Int64.self)
                let v_idxprom216: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx217: Int64 = try displaced(v_value356, addOffset(0, scaled(Int64(v_idxprom216), 4)))
                try store(v_arrayidx217, Int32(0))
                let v_idxprom218: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx219: Int64 = try displaced(v_arrayidx111, addOffset(0, scaled(Int64(v_idxprom218), 4)))
                try store(v_arrayidx219, Int32(0))
                v_inc221 = v_j_2 &+ 1
                v_j_2 = v_inc221
                block = 21
                continue
            case 23: // for.end222
                let v_idxprom223: Int64 = Int64(truncatingIfNeeded: v_track_0)
                let v_arrayidx224: Int64 = try displaced(v_value72, addOffset(0, scaled(Int64(v_idxprom223), 4)))
                try store(v_arrayidx224, Float(Float(bitPattern: 0)))
                block = 24
                continue
            case 24: // if.end225
                v_inc226 = v_track_0 &+ 1
                v_inc228 = v_k_0 &+ 1
                (v_track_0, v_k_0) = (v_inc226, v_inc228)
                block = 11
                continue
            case 25: // for.cond230
                let v_coupling_steps231: Int64 = try displaced(v_vi, 1156)
                let v_value375: Int32 = try load(v_coupling_steps231, Int32.self)
                let v_cmp232: Bool = v_step_0 < v_value375
                if v_cmp232 {
                    block = 26
                    continue
                }
                block = 47
                continue
            case 26: // for.body234
                let v_coupling_mag: Int64 = try displaced(v_vi, 1160)
                let v_idxprom235: Int64 = Int64(truncatingIfNeeded: v_step_0)
                let v_arrayidx236: Int64 = try displaced(v_coupling_mag, addOffset(0, scaled(Int64(v_idxprom235), 4)))
                v_value382 = try load(v_arrayidx236, Int32.self)
                let v_coupling_ang: Int64 = try displaced(v_vi, 2184)
                let v_idxprom237: Int64 = Int64(truncatingIfNeeded: v_step_0)
                let v_arrayidx238: Int64 = try displaced(v_coupling_ang, addOffset(0, scaled(Int64(v_idxprom237), 4)))
                v_value386 = try load(v_arrayidx238, Int32.self)
                let v_idxprom239: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx240: Int64 = try displaced(v_iwork, addOffset(0, scaled(Int64(v_idxprom239), 8)))
                let v_value389: Int64 = try load(v_arrayidx240, Int64.self)
                let v_idxprom241: Int64 = Int64(truncatingIfNeeded: v_i_2)
                v_arrayidx242 = try displaced(v_value389, addOffset(0, scaled(Int64(v_idxprom241), 4)))
                let v_idxprom243: Int64 = Int64(truncatingIfNeeded: v_value386)
                let v_arrayidx244: Int64 = try displaced(v_iwork, addOffset(0, scaled(Int64(v_idxprom243), 8)))
                let v_value394: Int64 = try load(v_arrayidx244, Int64.self)
                let v_idxprom245: Int64 = Int64(truncatingIfNeeded: v_i_2)
                v_arrayidx246 = try displaced(v_value394, addOffset(0, scaled(Int64(v_idxprom245), 4)))
                let v_idxprom247: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx248: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom247), 8)))
                v_value399 = try load(v_arrayidx248, Int64.self)
                let v_idxprom249: Int64 = Int64(truncatingIfNeeded: v_value386)
                let v_arrayidx250: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom249), 8)))
                v_value402 = try load(v_arrayidx250, Int64.self)
                let v_idxprom251: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx252: Int64 = try displaced(v_value57, addOffset(0, scaled(Int64(v_idxprom251), 8)))
                v_value405 = try load(v_arrayidx252, Int64.self)
                let v_idxprom253: Int64 = Int64(truncatingIfNeeded: v_value386)
                let v_arrayidx254: Int64 = try displaced(v_value57, addOffset(0, scaled(Int64(v_idxprom253), 8)))
                v_value408 = try load(v_arrayidx254, Int64.self)
                let v_idxprom255: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx256: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom255), 8)))
                v_value411 = try load(v_arrayidx256, Int64.self)
                let v_idxprom257: Int64 = Int64(truncatingIfNeeded: v_value386)
                let v_arrayidx258: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom257), 8)))
                v_value414 = try load(v_arrayidx258, Int64.self)
                let v_idxprom259: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx260: Int64 = try displaced(v_value63, addOffset(0, scaled(Int64(v_idxprom259), 8)))
                v_value417 = try load(v_arrayidx260, Int64.self)
                let v_idxprom261: Int64 = Int64(truncatingIfNeeded: v_value386)
                let v_arrayidx262: Int64 = try displaced(v_value63, addOffset(0, scaled(Int64(v_idxprom261), 8)))
                v_value420 = try load(v_arrayidx262, Int64.self)
                let v_idxprom263: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx264: Int64 = try displaced(v_value66, addOffset(0, scaled(Int64(v_idxprom263), 4)))
                let v_value423: Int32 = try load(v_arrayidx264, Int32.self)
                let v_tobool265: Bool = v_value423 != 0
                if v_tobool265 {
                    block = 28
                    continue
                }
                block = 27
                continue
            case 27: // lor.lhs.false
                let v_idxprom266: Int64 = Int64(truncatingIfNeeded: v_value386)
                let v_arrayidx267: Int64 = try displaced(v_value66, addOffset(0, scaled(Int64(v_idxprom266), 4)))
                let v_value430: Int32 = try load(v_arrayidx267, Int32.self)
                let v_tobool268: Bool = v_value430 != 0
                if v_tobool268 {
                    block = 28
                    continue
                }
                v_track_2 = v_track_1
                block = 46
                continue
            case 28: // if.then269
                let v_idxprom270: Int64 = Int64(truncatingIfNeeded: v_value386)
                let v_arrayidx271: Int64 = try displaced(v_value66, addOffset(0, scaled(Int64(v_idxprom270), 4)))
                try store(v_arrayidx271, Int32(1))
                let v_idxprom272: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx273: Int64 = try displaced(v_value66, addOffset(0, scaled(Int64(v_idxprom272), 4)))
                try store(v_arrayidx273, Int32(1))
                v_j_3 = 0
                block = 29
                continue
            case 29: // for.cond274
                let v_cmp275: Bool = v_j_3 < v_cond97
                if v_cmp275 {
                    block = 30
                    continue
                }
                block = 45
                continue
            case 30: // for.body277
                let v_sub278: Int32 = v_sliding_lowpass &- v_i_2
                let v_cmp279: Bool = v_j_3 < v_sub278
                if v_cmp279 {
                    block = 31
                    continue
                }
                block = 44
                continue
            case 31: // if.then281
                let v_idxprom282: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx283: Int64 = try displaced(v_value417, addOffset(0, scaled(Int64(v_idxprom282), 4)))
                let v_value454: Int32 = try load(v_arrayidx283, Int32.self)
                let v_tobool284: Bool = v_value454 != 0
                if v_tobool284 {
                    block = 33
                    continue
                }
                block = 32
                continue
            case 32: // lor.lhs.false285
                let v_idxprom286: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx287: Int64 = try displaced(v_value420, addOffset(0, scaled(Int64(v_idxprom286), 4)))
                let v_value461: Int32 = try load(v_arrayidx287, Int32.self)
                let v_tobool288: Bool = v_value461 != 0
                if v_tobool288 {
                    block = 33
                    continue
                }
                block = 38
                continue
            case 33: // if.then289
                let v_idxprom290: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx291: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom290), 4)))
                let v_value467: Float = try load(v_arrayidx291, Float.self)
                let v_conv292: Double = Double(v_value467)
                let v_value469: Double = try port_llvm_fabs_f64(v_conv292)
                let v_idxprom293: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx294: Int64 = try displaced(v_value402, addOffset(0, scaled(Int64(v_idxprom293), 4)))
                let v_value473: Float = try load(v_arrayidx294, Float.self)
                let v_conv295: Double = Double(v_value473)
                let v_value475: Double = try port_llvm_fabs_f64(v_conv295)
                let v_add296: Double = v_value469 + v_value475
                let v_conv297: Float = Float(v_add296)
                let v_idxprom298: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx299: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom298), 4)))
                try store(v_arrayidx299, Float(v_conv297))
                let v_idxprom300: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx301: Int64 = try displaced(v_value405, addOffset(0, scaled(Int64(v_idxprom300), 4)))
                let v_value483: Float = try load(v_arrayidx301, Float.self)
                let v_idxprom302: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx303: Int64 = try displaced(v_value408, addOffset(0, scaled(Int64(v_idxprom302), 4)))
                let v_value486: Float = try load(v_arrayidx303, Float.self)
                let v_add304: Float = v_value483 + v_value486
                let v_idxprom305: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx306: Int64 = try displaced(v_value405, addOffset(0, scaled(Int64(v_idxprom305), 4)))
                try store(v_arrayidx306, Float(v_add304))
                let v_idxprom307: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx308: Int64 = try displaced(v_value420, addOffset(0, scaled(Int64(v_idxprom307), 4)))
                try store(v_arrayidx308, Int32(1))
                let v_idxprom309: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx310: Int64 = try displaced(v_value417, addOffset(0, scaled(Int64(v_idxprom309), 4)))
                try store(v_arrayidx310, Int32(1))
                let v_idxprom311: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx312: Int64 = try displaced(v_arrayidx242, addOffset(0, scaled(Int64(v_idxprom311), 4)))
                v_value499 = try load(v_arrayidx312, Int32.self)
                let v_idxprom313: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx314: Int64 = try displaced(v_arrayidx246, addOffset(0, scaled(Int64(v_idxprom313), 4)))
                v_value502 = try load(v_arrayidx314, Int32.self)
                let v_value503: Int32 = try port_llvm_abs_i32(v_value499, true)
                let v_value505: Int32 = try port_llvm_abs_i32(v_value502, true)
                let v_cmp315: Bool = v_value503 > v_value505
                if v_cmp315 {
                    block = 34
                    continue
                }
                block = 35
                continue
            case 34: // if.then317
                let v_cmp318: Bool = v_value499 > 0
                let v_sub321: Int32 = v_value499 &- v_value502
                let v_sub323: Int32 = v_value502 &- v_value499
                let v_cond325: Int32 = v_cmp318 ? v_sub321 : v_sub323
                let v_idxprom326: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx327: Int64 = try displaced(v_arrayidx246, addOffset(0, scaled(Int64(v_idxprom326), 4)))
                try store(v_arrayidx327, Int32(v_cond325))
                block = 36
                continue
            case 35: // if.else328
                let v_cmp329: Bool = v_value502 > 0
                let v_sub332: Int32 = v_value499 &- v_value502
                let v_sub334: Int32 = v_value502 &- v_value499
                let v_cond336: Int32 = v_cmp329 ? v_sub332 : v_sub334
                let v_idxprom337: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx338: Int64 = try displaced(v_arrayidx246, addOffset(0, scaled(Int64(v_idxprom337), 4)))
                try store(v_arrayidx338, Int32(v_cond336))
                let v_idxprom339: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx340: Int64 = try displaced(v_arrayidx242, addOffset(0, scaled(Int64(v_idxprom339), 4)))
                try store(v_arrayidx340, Int32(v_value502))
                block = 36
                continue
            case 36: // if.end341
                let v_idxprom342: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx343: Int64 = try displaced(v_arrayidx246, addOffset(0, scaled(Int64(v_idxprom342), 4)))
                let v_value532: Int32 = try load(v_arrayidx343, Int32.self)
                let v_idxprom344: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx345: Int64 = try displaced(v_arrayidx242, addOffset(0, scaled(Int64(v_idxprom344), 4)))
                let v_value535: Int32 = try load(v_arrayidx345, Int32.self)
                let v_value536: Int32 = try port_llvm_abs_i32(v_value535, true)
                let v_mul346: Int32 = v_value536 &* 2
                let v_cmp347: Bool = v_value532 >= v_mul346
                if v_cmp347 {
                    block = 37
                    continue
                }
                block = 44
                continue
            case 37: // if.then349
                let v_idxprom350: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx351: Int64 = try displaced(v_arrayidx246, addOffset(0, scaled(Int64(v_idxprom350), 4)))
                let v_value543: Int32 = try load(v_arrayidx351, Int32.self)
                let v_sub352: Int32 = 0 &- v_value543
                let v_idxprom353: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx354: Int64 = try displaced(v_arrayidx246, addOffset(0, scaled(Int64(v_idxprom353), 4)))
                try store(v_arrayidx354, Int32(v_sub352))
                let v_idxprom355: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx356: Int64 = try displaced(v_arrayidx242, addOffset(0, scaled(Int64(v_idxprom355), 4)))
                let v_value550: Int32 = try load(v_arrayidx356, Int32.self)
                let v_sub357: Int32 = 0 &- v_value550
                let v_idxprom358: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx359: Int64 = try displaced(v_arrayidx242, addOffset(0, scaled(Int64(v_idxprom358), 4)))
                try store(v_arrayidx359, Int32(v_sub357))
                block = 44
                continue
            case 38: // if.else361
                let v_sub362: Int32 = v_value35 &- v_i_2
                let v_cmp363: Bool = v_j_3 < v_sub362
                if v_cmp363 {
                    block = 39
                    continue
                }
                block = 40
                continue
            case 39: // if.then365
                let v_idxprom366: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx367: Int64 = try displaced(v_value402, addOffset(0, scaled(Int64(v_idxprom366), 4)))
                let v_value563: Float = try load(v_arrayidx367, Float.self)
                let v_idxprom368: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx369: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom368), 4)))
                let v_value566: Float = try load(v_arrayidx369, Float.self)
                let v_add370: Float = v_value566 + v_value563
                try store(v_arrayidx369, Float(v_add370))
                let v_idxprom371: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx372: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom371), 4)))
                let v_value571: Float = try load(v_arrayidx372, Float.self)
                let v_conv373: Double = Double(v_value571)
                let v_value573: Double = try port_llvm_fabs_f64(v_conv373)
                let v_conv374: Float = Float(v_value573)
                let v_idxprom375: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx376: Int64 = try displaced(v_value405, addOffset(0, scaled(Int64(v_idxprom375), 4)))
                try store(v_arrayidx376, Float(v_conv374))
                block = 43
                continue
            case 40: // if.else377
                let v_idxprom378: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx379: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom378), 4)))
                let v_value582: Float = try load(v_arrayidx379, Float.self)
                let v_idxprom380: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx381: Int64 = try displaced(v_value402, addOffset(0, scaled(Int64(v_idxprom380), 4)))
                let v_value585: Float = try load(v_arrayidx381, Float.self)
                let v_add382: Float = v_value582 + v_value585
                let v_cmp383: Bool = v_add382 < Float(bitPattern: 0)
                if v_cmp383 {
                    block = 41
                    continue
                }
                block = 42
                continue
            case 41: // if.then385
                let v_idxprom386: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx387: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom386), 4)))
                let v_value593: Float = try load(v_arrayidx387, Float.self)
                let v_conv388: Double = Double(v_value593)
                let v_value595: Double = try port_llvm_fabs_f64(v_conv388)
                let v_idxprom389: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx390: Int64 = try displaced(v_value402, addOffset(0, scaled(Int64(v_idxprom389), 4)))
                let v_value598: Float = try load(v_arrayidx390, Float.self)
                let v_conv391: Double = Double(v_value598)
                let v_value600: Double = try port_llvm_fabs_f64(v_conv391)
                let v_add392: Double = v_value595 + v_value600
                let v_conv393: Float = Float(v_add392)
                let v_idxprom394: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx395: Int64 = try displaced(v_value405, addOffset(0, scaled(Int64(v_idxprom394), 4)))
                try store(v_arrayidx395, Float(v_conv393))
                let v_fneg: Float = -(v_conv393)
                let v_idxprom396: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx397: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom396), 4)))
                try store(v_arrayidx397, Float(v_fneg))
                block = 43
                continue
            case 42: // if.else398
                let v_idxprom399: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx400: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom399), 4)))
                let v_value613: Float = try load(v_arrayidx400, Float.self)
                let v_conv401: Double = Double(v_value613)
                let v_value615: Double = try port_llvm_fabs_f64(v_conv401)
                let v_idxprom402: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx403: Int64 = try displaced(v_value402, addOffset(0, scaled(Int64(v_idxprom402), 4)))
                let v_value618: Float = try load(v_arrayidx403, Float.self)
                let v_conv404: Double = Double(v_value618)
                let v_value620: Double = try port_llvm_fabs_f64(v_conv404)
                let v_add405: Double = v_value615 + v_value620
                let v_conv406: Float = Float(v_add405)
                let v_idxprom407: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx408: Int64 = try displaced(v_value405, addOffset(0, scaled(Int64(v_idxprom407), 4)))
                try store(v_arrayidx408, Float(v_conv406))
                let v_idxprom409: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx410: Int64 = try displaced(v_value399, addOffset(0, scaled(Int64(v_idxprom409), 4)))
                try store(v_arrayidx410, Float(v_conv406))
                block = 43
                continue
            case 43: // if.end412
                let v_idxprom413: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx414: Int64 = try displaced(v_value408, addOffset(0, scaled(Int64(v_idxprom413), 4)))
                try store(v_arrayidx414, Float(Float(bitPattern: 0)))
                let v_idxprom415: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx416: Int64 = try displaced(v_value402, addOffset(0, scaled(Int64(v_idxprom415), 4)))
                try store(v_arrayidx416, Float(Float(bitPattern: 0)))
                let v_idxprom417: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx418: Int64 = try displaced(v_value420, addOffset(0, scaled(Int64(v_idxprom417), 4)))
                try store(v_arrayidx418, Int32(1))
                let v_idxprom419: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx420: Int64 = try displaced(v_arrayidx246, addOffset(0, scaled(Int64(v_idxprom419), 4)))
                try store(v_arrayidx420, Int32(0))
                block = 44
                continue
            case 44: // if.end422
                let v_idxprom423: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx424: Int64 = try displaced(v_value411, addOffset(0, scaled(Int64(v_idxprom423), 4)))
                let v_value645: Float = try load(v_arrayidx424, Float.self)
                let v_idxprom425: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx426: Int64 = try displaced(v_value414, addOffset(0, scaled(Int64(v_idxprom425), 4)))
                let v_value648: Float = try load(v_arrayidx426, Float.self)
                let v_add427: Float = v_value645 + v_value648
                let v_idxprom428: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx429: Int64 = try displaced(v_value414, addOffset(0, scaled(Int64(v_idxprom428), 4)))
                try store(v_arrayidx429, Float(v_add427))
                let v_idxprom430: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx431: Int64 = try displaced(v_value411, addOffset(0, scaled(Int64(v_idxprom430), 4)))
                try store(v_arrayidx431, Float(v_add427))
                v_inc433 = v_j_3 &+ 1
                v_j_3 = v_inc433
                block = 29
                continue
            case 45: // for.end434
                let v_idxprom435: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx436: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom435), 8)))
                let v_value659: Int64 = try load(v_arrayidx436, Int64.self)
                let v_idxprom437: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx438: Int64 = try displaced(v_value57, addOffset(0, scaled(Int64(v_idxprom437), 8)))
                let v_value662: Int64 = try load(v_arrayidx438, Int64.self)
                let v_idxprom439: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx440: Int64 = try displaced(v_value60, addOffset(0, scaled(Int64(v_idxprom439), 8)))
                let v_value665: Int64 = try load(v_arrayidx440, Int64.self)
                let v_idxprom441: Int64 = Int64(truncatingIfNeeded: v_value382)
                let v_arrayidx442: Int64 = try displaced(v_value63, addOffset(0, scaled(Int64(v_idxprom441), 8)))
                let v_value668: Int64 = try load(v_arrayidx442, Int64.self)
                let v_idxprom443: Int64 = Int64(truncatingIfNeeded: v_track_1)
                let v_arrayidx444: Int64 = try displaced(v_value72, addOffset(0, scaled(Int64(v_idxprom443), 4)))
                let v_value671: Float = try load(v_arrayidx444, Float.self)
                let v_call445: Float = try port_noise_normalize(v_p, v_value35, v_value659, v_value662, v_value665, v_value668, v_value671, v_i_2, v_cond97, v_arrayidx242)
                let v_idxprom446: Int64 = Int64(truncatingIfNeeded: v_track_1)
                let v_arrayidx447: Int64 = try displaced(v_value72, addOffset(0, scaled(Int64(v_idxprom446), 4)))
                try store(v_arrayidx447, Float(v_call445))
                v_inc448 = v_track_1 &+ 1
                v_track_2 = v_inc448
                block = 46
                continue
            case 46: // for.inc450
                v_inc451 = v_step_0 &+ 1
                (v_track_1, v_step_0) = (v_track_2, v_inc451)
                block = 25
                continue
            case 47: // for.inc453
                v_add454 = v_i_2 &+ v_cond
                v_i_2 = v_add454
                block = 9
                continue
            case 48: // for.cond456
                let v_coupling_steps457: Int64 = try displaced(v_vi, 1156)
                let v_value684: Int32 = try load(v_coupling_steps457, Int32.self)
                let v_cmp458: Bool = v_i_3 < v_value684
                if v_cmp458 {
                    block = 49
                    continue
                }
                block = 53
                continue
            case 49: // for.body460
                let v_coupling_mag461: Int64 = try displaced(v_vi, 1160)
                let v_idxprom462: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx463: Int64 = try displaced(v_coupling_mag461, addOffset(0, scaled(Int64(v_idxprom462), 4)))
                let v_value692: Int32 = try load(v_arrayidx463, Int32.self)
                let v_idxprom464: Int64 = Int64(truncatingIfNeeded: v_value692)
                let v_arrayidx465: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom464), 4)))
                let v_value695: Int32 = try load(v_arrayidx465, Int32.self)
                let v_tobool466: Bool = v_value695 != 0
                if v_tobool466 {
                    block = 51
                    continue
                }
                block = 50
                continue
            case 50: // lor.lhs.false467
                let v_coupling_ang468: Int64 = try displaced(v_vi, 2184)
                let v_idxprom469: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx470: Int64 = try displaced(v_coupling_ang468, addOffset(0, scaled(Int64(v_idxprom469), 4)))
                let v_value703: Int32 = try load(v_arrayidx470, Int32.self)
                let v_idxprom471: Int64 = Int64(truncatingIfNeeded: v_value703)
                let v_arrayidx472: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom471), 4)))
                let v_value706: Int32 = try load(v_arrayidx472, Int32.self)
                let v_tobool473: Bool = v_value706 != 0
                if v_tobool473 {
                    block = 51
                    continue
                }
                block = 52
                continue
            case 51: // if.then474
                let v_coupling_mag475: Int64 = try displaced(v_vi, 1160)
                let v_idxprom476: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx477: Int64 = try displaced(v_coupling_mag475, addOffset(0, scaled(Int64(v_idxprom476), 4)))
                let v_value712: Int32 = try load(v_arrayidx477, Int32.self)
                let v_idxprom478: Int64 = Int64(truncatingIfNeeded: v_value712)
                let v_arrayidx479: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom478), 4)))
                try store(v_arrayidx479, Int32(1))
                let v_coupling_ang480: Int64 = try displaced(v_vi, 2184)
                let v_idxprom481: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx482: Int64 = try displaced(v_coupling_ang480, addOffset(0, scaled(Int64(v_idxprom481), 4)))
                let v_value719: Int32 = try load(v_arrayidx482, Int32.self)
                let v_idxprom483: Int64 = Int64(truncatingIfNeeded: v_value719)
                let v_arrayidx484: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom483), 4)))
                try store(v_arrayidx484, Int32(1))
                block = 52
                continue
            case 52: // for.inc486
                v_inc487 = v_i_3 &+ 1
                v_i_3 = v_inc487
                block = 48
                continue
            case 53: // for.end488
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__vp_global_free(_ v_look: Int64) throws -> Void {
        let v_tobool: Bool = v_look != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_look, 0, 40, false)
            try port_free(v_look)
        } else {
        }
        return
    }

    func port__vp_global_look(_ v_vi: Int64) throws -> Int64 {
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value2: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_g_param: Int64 = try displaced(v_value2, 4944)
        let v_call: Int64 = try port_calloc(1, 40)
        let v_channels: Int64 = try displaced(v_vi, 4)
        let v_value7: Int32 = try load(v_channels, Int32.self)
        let v_channels1: Int64 = try displaced(v_call, 4)
        try store(v_channels1, Int32(v_value7))
        let v_ampmax: Int64 = try displaced(v_call, 0)
        try store(v_ampmax, Float(Float(bitPattern: 3323739136)))
        let v_gi2: Int64 = try displaced(v_call, 8)
        try store(v_gi2, Int64(v_psy_g_param))
        return v_call
    }

    func port__vp_noisemask(_ v_p: Int64, _ v_logmdct: Int64, _ v_logmask: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc20: Int32 = 0
        var v_inc45: Int32 = 0
        var v_value4: Int32 = 0
        var v_value7: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_n1: Int64 = try displaced(v_p, 0)
        v_value4 = try load(v_n1, Int32.self)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value4)
        let v_mul: Int64 = v_conv &* 4
        v_value7 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value7)
        let v_bark: Int64 = try displaced(v_p, 48)
        let v_value9: Int64 = try load(v_bark, Int64.self)
        try barkNoiseMask(v_value4, v_value9, v_logmdct, v_logmask, Float(bitPattern: 1124859904), -1)
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_value4
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_logmdct, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value23: Float = try load(v_arrayidx, Float.self)
                let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx4: Int64 = try displaced(v_logmask, addOffset(0, scaled(Int64(v_idxprom3), 4)))
                let v_value26: Float = try load(v_arrayidx4, Float.self)
                let v_sub: Float = v_value23 - v_value26
                let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx6: Int64 = try displaced(v_value7, addOffset(0, scaled(Int64(v_idxprom5), 4)))
                try store(v_arrayidx6, Float(v_sub))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        let v_bark7: Int64 = try displaced(v_p, 48)
        let v_value33: Int64 = try load(v_bark7, Int64.self)
        let v_vi: Int64 = try displaced(v_p, 8)
        let v_value35: Int64 = try load(v_vi, Int64.self)
        let v_noisewindowfixed: Int64 = try displaced(v_value35, 128)
        let v_value37: Int32 = try load(v_noisewindowfixed, Int32.self)
        try barkNoiseMask(v_value4, v_value33, v_value7, v_logmask, Float(bitPattern: 0), v_value37)
        v_i_1 = 0
        loop4: while true {
            let v_cmp9: Bool = v_i_1 < v_value4
            if v_cmp9 {
                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx13: Int64 = try displaced(v_logmdct, addOffset(0, scaled(Int64(v_idxprom12), 4)))
                let v_value49: Float = try load(v_arrayidx13, Float.self)
                let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx15: Int64 = try displaced(v_value7, addOffset(0, scaled(Int64(v_idxprom14), 4)))
                let v_value52: Float = try load(v_arrayidx15, Float.self)
                let v_sub16: Float = v_value49 - v_value52
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx18: Int64 = try displaced(v_value7, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                try store(v_arrayidx18, Float(v_sub16))
                v_inc20 = v_i_1 &+ 1
                v_i_1 = v_inc20
                continue loop4
            } else {
                v_i_2 = 0
                break loop4
            }
        }
        loop6: while true {
            let v_cmp23: Bool = v_i_2 < v_value4
            if v_cmp23 {
                let v_idxprom26: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx27: Int64 = try displaced(v_logmask, addOffset(0, scaled(Int64(v_idxprom26), 4)))
                let v_value66: Float = try load(v_arrayidx27, Float.self)
                let v_conv28: Double = Double(v_value66)
                let v_add: Double = v_conv28 + Double(bitPattern: 4602678819172646912)
                let v_conv29: Int32 = truncateInteger(v_add, Int32.self)
                let v_cmp30: Bool = v_conv29 >= 40
                let v_spec_select: Int32 = v_cmp30 ? 39 : v_conv29
                let v_cmp32: Bool = v_spec_select < 0
                let v_dB_1: Int32 = v_cmp32 ? 0 : v_spec_select
                let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx37: Int64 = try displaced(v_value7, addOffset(0, scaled(Int64(v_idxprom36), 4)))
                let v_value76: Float = try load(v_arrayidx37, Float.self)
                let v_vi38: Int64 = try displaced(v_p, 8)
                let v_value78: Int64 = try load(v_vi38, Int64.self)
                let v_noisecompand: Int64 = try displaced(v_value78, 336)
                let v_idxprom39: Int64 = Int64(truncatingIfNeeded: v_dB_1)
                let v_arrayidx40: Int64 = try displaced(v_noisecompand, addOffset(0, scaled(Int64(v_idxprom39), 4)))
                let v_value82: Float = try load(v_arrayidx40, Float.self)
                let v_add41: Float = v_value76 + v_value82
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx43: Int64 = try displaced(v_logmask, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                try store(v_arrayidx43, Float(v_add41))
                v_inc45 = v_i_2 &+ 1
                v_i_2 = v_inc45
                continue loop6
            } else {
                break loop6
            }
        }
        return
    }

    func port__vp_offset_and_mix(_ v_p: Int64, _ v_noise: Int64, _ v_tone: Int64, _ v_offset_select: Int32, _ v_logmask: Int64, _ v_mdct: Int64, _ v_logmdct: Int64) throws -> Void {
        var v_add: Float = 0
        var v_add18: Float = 0
        var v_cond: Float = 0
        var v_conv42: Float = 0
        var v_de_0: Float = 0
        var v_de_1: Float = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_sub: Float = 0
        var v_val_0: Float = 0
        var v_value14: Float = 0
        var v_value16: Float = 0
        var v_value50: Float = 0
        var v_value8: Int32 = 0
        let v_n1: Int64 = try displaced(v_p, 0)
        v_value8 = try load(v_n1, Int32.self)
        let v_vi: Int64 = try displaced(v_p, 8)
        let v_value10: Int64 = try load(v_vi, Int64.self)
        let v_tone_masteratt: Int64 = try displaced(v_value10, 12)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_offset_select)
        let v_arrayidx: Int64 = try displaced(v_tone_masteratt, addOffset(0, scaled(Int64(v_idxprom), 4)))
        v_value14 = try load(v_arrayidx, Float.self)
        let v_m_val: Int64 = try displaced(v_p, 88)
        v_value16 = try load(v_m_val, Float.self)
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_value8
            if v_cmp {
                let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx3: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom2), 4)))
                let v_value29: Float = try load(v_arrayidx3, Float.self)
                let v_noiseoffset: Int64 = try displaced(v_p, 24)
                let v_value31: Int64 = try load(v_noiseoffset, Int64.self)
                let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_offset_select)
                let v_arrayidx5: Int64 = try displaced(v_value31, addOffset(0, scaled(Int64(v_idxprom4), 8)))
                let v_value34: Int64 = try load(v_arrayidx5, Int64.self)
                let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx7: Int64 = try displaced(v_value34, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                let v_value37: Float = try load(v_arrayidx7, Float.self)
                v_add = v_value29 + v_value37
                let v_vi8: Int64 = try displaced(v_p, 8)
                let v_value40: Int64 = try load(v_vi8, Int64.self)
                let v_noisemaxsupp: Int64 = try displaced(v_value40, 108)
                let v_value42: Float = try load(v_noisemaxsupp, Float.self)
                let v_cmp9: Bool = v_add > v_value42
                if v_cmp9 {
                    let v_vi10: Int64 = try displaced(v_p, 8)
                    let v_value48: Int64 = try load(v_vi10, Int64.self)
                    let v_noisemaxsupp11: Int64 = try displaced(v_value48, 108)
                    v_value50 = try load(v_noisemaxsupp11, Float.self)
                    v_val_0 = v_value50
                } else {
                    v_val_0 = v_add
                }
                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx13: Int64 = try displaced(v_tone, addOffset(0, scaled(Int64(v_idxprom12), 4)))
                let v_value55: Float = try load(v_arrayidx13, Float.self)
                let v_add14: Float = v_value55 + v_value14
                let v_cmp15: Bool = v_val_0 < v_add14
                if v_cmp15 {
                    let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx17: Int64 = try displaced(v_tone, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                    let v_value63: Float = try load(v_arrayidx17, Float.self)
                    v_add18 = v_value63 + v_value14
                    v_cond = v_add18
                } else {
                    v_cond = v_val_0
                }
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx20: Int64 = try displaced(v_logmask, addOffset(0, scaled(Int64(v_idxprom19), 4)))
                try store(v_arrayidx20, Float(v_cond))
                let v_cmp21: Bool = v_offset_select == 1
                if v_cmp21 {
                    let v_idxprom23: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx24: Int64 = try displaced(v_logmdct, addOffset(0, scaled(Int64(v_idxprom23), 4)))
                    let v_value75: Float = try load(v_arrayidx24, Float.self)
                    v_sub = v_val_0 - v_value75
                    let v_cmp25: Bool = v_sub > Float(bitPattern: 3247020442)
                    if v_cmp25 {
                        let v_sub27: Float = v_sub - Float(bitPattern: 3247020442)
                        let v_conv: Double = Double(v_sub27)
                        let v_mul: Double = v_conv * Double(bitPattern: 4572414629676717179)
                        let v_conv28: Double = Double(v_value16)
                        let v_mul29: Double = v_mul * v_conv28
                        let v_sub30: Double = Double(bitPattern: 4607182418800017408) - v_mul29
                        let v_conv31: Float = Float(v_sub30)
                        let v_cmp32: Bool = v_conv31 < Float(bitPattern: 0)
                        v_de_0 = v_cmp32 ? Float(bitPattern: 953267991) : v_conv31
                        v_de_1 = v_de_0
                    } else {
                        let v_sub36: Float = v_sub - Float(bitPattern: 3247020442)
                        let v_conv37: Double = Double(v_sub36)
                        let v_mul38: Double = v_conv37 * Double(bitPattern: 4554169646866313825)
                        let v_conv39: Double = Double(v_value16)
                        let v_mul40: Double = v_mul38 * v_conv39
                        let v_sub41: Double = Double(bitPattern: 4607182418800017408) - v_mul40
                        v_conv42 = Float(v_sub41)
                        v_de_1 = v_conv42
                    }
                    let v_idxprom44: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx45: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom44), 4)))
                    let v_value103: Float = try load(v_arrayidx45, Float.self)
                    let v_mul46: Float = v_value103 * v_de_1
                    try store(v_arrayidx45, Float(v_mul46))
                } else {
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port__vp_psy_clear(_ v_p: Int64) throws -> Void {
        noiseMaskPlans.removeValue(forKey: v_p)
        toneMaskPlans.removeValue(forKey: v_p)
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc24: Int32 = 0
        var v_inc37: Int32 = 0
        var v_j_0: Int32 = 0
        let v_tobool: Bool = v_p != 0
        if v_tobool {
            let v_ath: Int64 = try displaced(v_p, 32)
            let v_value7: Int64 = try load(v_ath, Int64.self)
            let v_tobool1: Bool = v_value7 != 0
            if v_tobool1 {
                let v_ath3: Int64 = try displaced(v_p, 32)
                let v_value13: Int64 = try load(v_ath3, Int64.self)
                try port_free(v_value13)
            } else {
            }
            let v_octave: Int64 = try displaced(v_p, 40)
            let v_value18: Int64 = try load(v_octave, Int64.self)
            let v_tobool4: Bool = v_value18 != 0
            if v_tobool4 {
                let v_octave6: Int64 = try displaced(v_p, 40)
                let v_value24: Int64 = try load(v_octave6, Int64.self)
                try port_free(v_value24)
            } else {
            }
            let v_bark: Int64 = try displaced(v_p, 48)
            let v_value28: Int64 = try load(v_bark, Int64.self)
            let v_tobool8: Bool = v_value28 != 0
            if v_tobool8 {
                let v_bark10: Int64 = try displaced(v_p, 48)
                let v_value34: Int64 = try load(v_bark10, Int64.self)
                try port_free(v_value34)
            } else {
            }
            let v_tonecurves: Int64 = try displaced(v_p, 16)
            let v_value38: Int64 = try load(v_tonecurves, Int64.self)
            let v_tobool12: Bool = v_value38 != 0
            if v_tobool12 {
                v_i_0 = 0
                loop8: while true {
                    let v_cmp: Bool = v_i_0 < 17
                    if v_cmp {
                        v_j_0 = 0
                        loop9: while true {
                            let v_cmp15: Bool = v_j_0 < 8
                            if v_cmp15 {
                                let v_tonecurves17: Int64 = try displaced(v_p, 16)
                                let v_value56: Int64 = try load(v_tonecurves17, Int64.self)
                                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx: Int64 = try displaced(v_value56, addOffset(0, scaled(Int64(v_idxprom), 8)))
                                let v_value59: Int64 = try load(v_arrayidx, Int64.self)
                                let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                let v_arrayidx19: Int64 = try displaced(v_value59, addOffset(0, scaled(Int64(v_idxprom18), 8)))
                                let v_value62: Int64 = try load(v_arrayidx19, Int64.self)
                                try port_free(v_value62)
                                v_inc = v_j_0 &+ 1
                                v_j_0 = v_inc
                                continue loop9
                            } else {
                                break loop9
                            }
                        }
                        let v_tonecurves20: Int64 = try displaced(v_p, 16)
                        let v_value66: Int64 = try load(v_tonecurves20, Int64.self)
                        let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx22: Int64 = try displaced(v_value66, addOffset(0, scaled(Int64(v_idxprom21), 8)))
                        let v_value69: Int64 = try load(v_arrayidx22, Int64.self)
                        try port_free(v_value69)
                        v_inc24 = v_i_0 &+ 1
                        v_i_0 = v_inc24
                        continue loop8
                    } else {
                        break loop8
                    }
                }
                let v_tonecurves26: Int64 = try displaced(v_p, 16)
                let v_value73: Int64 = try load(v_tonecurves26, Int64.self)
                try port_free(v_value73)
            } else {
            }
            let v_noiseoffset: Int64 = try displaced(v_p, 24)
            let v_value77: Int64 = try load(v_noiseoffset, Int64.self)
            let v_tobool28: Bool = v_value77 != 0
            if v_tobool28 {
                v_i_1 = 0
                loop14: while true {
                    let v_cmp31: Bool = v_i_1 < 3
                    if v_cmp31 {
                        let v_noiseoffset33: Int64 = try displaced(v_p, 24)
                        let v_value89: Int64 = try load(v_noiseoffset33, Int64.self)
                        let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx35: Int64 = try displaced(v_value89, addOffset(0, scaled(Int64(v_idxprom34), 8)))
                        let v_value92: Int64 = try load(v_arrayidx35, Int64.self)
                        try port_free(v_value92)
                        v_inc37 = v_i_1 &+ 1
                        v_i_1 = v_inc37
                        continue loop14
                    } else {
                        break loop14
                    }
                }
                let v_noiseoffset39: Int64 = try displaced(v_p, 24)
                let v_value96: Int64 = try load(v_noiseoffset39, Int64.self)
                try port_free(v_value96)
            } else {
            }
            try port_llvm_memset_p0_i64(v_p, 0, 96, false)
        } else {
        }
        return
    }

    func port__vp_psy_init(_ v_p: Int64, _ v_vi: Int64, _ v_gi: Int64, _ v_n: Int32, _ v_rate: Int64) throws -> Void {
        var v_add109: Float = 0
        var v_base_0: Float = 0
        var v_conv165: Float = 0
        var v_conv345: Int32 = 0
        var v_conv84: Int32 = 0
        var v_div95: Float = 0
        var v_hi_0: Int64 = 0
        var v_hi_1: Int64 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_i_3: Int64 = 0
        var v_i_4: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc112: Int64 = 0
        var v_inc125: Int64 = 0
        var v_inc211: Int64 = 0
        var v_inc261: Int64 = 0
        var v_inc270: Int64 = 0
        var v_inc299: Int64 = 0
        var v_inc318: Int64 = 0
        var v_inc373: Int64 = 0
        var v_inc376: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_j_2: Int64 = 0
        var v_j_3: Int64 = 0
        var v_j_4: Int64 = 0
        var v_lo_0: Int64 = 0
        var v_lo_1: Int64 = 0
        var v_sub347: Float = 0
        var v_value149: Float = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                try port_llvm_memset_p0_i64(v_p, 0, 96, false)
                let v_eighth_octave_lines: Int64 = try displaced(v_gi, 0)
                let v_value8: Int32 = try load(v_eighth_octave_lines, Int32.self)
                let v_eighth_octave_lines1: Int64 = try displaced(v_p, 72)
                try store(v_eighth_octave_lines1, Int32(v_value8))
                let v_eighth_octave_lines2: Int64 = try displaced(v_gi, 0)
                let v_value12: Int32 = try load(v_eighth_octave_lines2, Int32.self)
                let v_conv: Float = Float(v_value12)
                let v_mul: Float = v_conv * Float(bitPattern: 1090519040)
                let v_conv3: Double = Double(v_mul)
                let v_call: Double = try port_log(v_conv3)
                let v_call4: Double = try port_log(Double(bitPattern: 4611686018427387904))
                let v_div: Double = v_call / v_call4
                let v_value20: Double = try port_llvm_rint_f64(v_div)
                let v_sub: Double = v_value20 - Double(bitPattern: 4607182418800017408)
                let v_conv5: Int64 = truncateInteger(v_sub, Int64.self)
                let v_shiftoc: Int64 = try displaced(v_p, 64)
                try store(v_shiftoc, Int64(v_conv5))
                let v_conv6: Float = Float(v_rate)
                let v_mul7: Float = Float(bitPattern: 1048576000) * v_conv6
                let v_conv8: Double = Double(v_mul7)
                let v_mul9: Double = v_conv8 * Double(bitPattern: 4602678819172646912)
                let v_conv10: Double = Double(v_n)
                let v_div11: Double = v_mul9 / v_conv10
                let v_call12: Double = try port_log(v_div11)
                let v_mul13: Double = v_call12 * Double(bitPattern: 4609176139934466048)
                let v_sub14: Double = v_mul13 - Double(bitPattern: 4618402894159282176)
                let v_shiftoc15: Int64 = try displaced(v_p, 64)
                let v_value36: Int64 = try load(v_shiftoc15, Int64.self)
                let v_add: Int64 = v_value36 &+ 1
                let v_sh_prom: Int32 = Int32(truncatingIfNeeded: v_add)
                let v_shl: Int32 = 1 << v_sh_prom
                let v_conv16: Double = Double(v_shl)
                let v_mul17: Double = v_sub14 * v_conv16
                let v_eighth_octave_lines18: Int64 = try displaced(v_gi, 0)
                let v_value43: Int32 = try load(v_eighth_octave_lines18, Int32.self)
                let v_conv19: Double = Double(v_value43)
                let v_sub20: Double = v_mul17 - v_conv19
                let v_conv21: Int64 = truncateInteger(v_sub20, Int64.self)
                let v_firstoc: Int64 = try displaced(v_p, 56)
                try store(v_firstoc, Int64(v_conv21))
                let v_conv22: Float = Float(v_n)
                let v_add23: Float = v_conv22 + Float(bitPattern: 1048576000)
                let v_conv24: Float = Float(v_rate)
                let v_mul25: Float = v_add23 * v_conv24
                let v_conv26: Double = Double(v_mul25)
                let v_mul27: Double = v_conv26 * Double(bitPattern: 4602678819172646912)
                let v_conv28: Double = Double(v_n)
                let v_div29: Double = v_mul27 / v_conv28
                let v_call30: Double = try port_log(v_div29)
                let v_mul31: Double = v_call30 * Double(bitPattern: 4609176139934466048)
                let v_sub32: Double = v_mul31 - Double(bitPattern: 4618402894159282176)
                let v_shiftoc33: Int64 = try displaced(v_p, 64)
                let v_value61: Int64 = try load(v_shiftoc33, Int64.self)
                let v_add34: Int64 = v_value61 &+ 1
                let v_sh_prom35: Int32 = Int32(truncatingIfNeeded: v_add34)
                let v_shl36: Int32 = 1 << v_sh_prom35
                let v_conv37: Double = Double(v_shl36)
                let v_mul38: Double = v_sub32 * v_conv37
                let v_add39: Double = v_mul38 + Double(bitPattern: 4602678819172646912)
                let v_conv40: Int64 = truncateInteger(v_add39, Int64.self)
                let v_firstoc41: Int64 = try displaced(v_p, 56)
                let v_value70: Int64 = try load(v_firstoc41, Int64.self)
                let v_sub42: Int64 = v_conv40 &- v_value70
                let v_add43: Int64 = v_sub42 &+ 1
                let v_conv44: Int32 = Int32(truncatingIfNeeded: v_add43)
                let v_total_octave_lines: Int64 = try displaced(v_p, 76)
                try store(v_total_octave_lines, Int32(v_conv44))
                let v_conv45: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_mul46: Int64 = v_conv45 &* 4
                let v_call47: Int64 = try port_malloc(v_mul46)
                let v_ath: Int64 = try displaced(v_p, 32)
                try store(v_ath, Int64(v_call47))
                let v_conv48: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_mul49: Int64 = v_conv48 &* 8
                let v_call50: Int64 = try port_malloc(v_mul49)
                let v_octave: Int64 = try displaced(v_p, 40)
                try store(v_octave, Int64(v_call50))
                let v_conv51: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_mul52: Int64 = v_conv51 &* 8
                let v_call53: Int64 = try port_malloc(v_mul52)
                let v_bark: Int64 = try displaced(v_p, 48)
                try store(v_bark, Int64(v_call53))
                let v_vi54: Int64 = try displaced(v_p, 8)
                try store(v_vi54, Int64(v_vi))
                let v_n55: Int64 = try displaced(v_p, 0)
                try store(v_n55, Int32(v_n))
                let v_rate56: Int64 = try displaced(v_p, 80)
                try store(v_rate56, Int64(v_rate))
                let v_m_val: Int64 = try displaced(v_p, 88)
                try store(v_m_val, Float(Float(bitPattern: 1065353216)))
                let v_cmp: Bool = v_rate < 26000
                if v_cmp {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // if.then
                let v_m_val58: Int64 = try displaced(v_p, 88)
                try store(v_m_val58, Float(Float(bitPattern: 0)))
                block = 6
                continue
            case 2: // if.else
                let v_cmp59: Bool = v_rate < 38000
                if v_cmp59 {
                    block = 3
                    continue
                }
                block = 4
                continue
            case 3: // if.then61
                let v_m_val62: Int64 = try displaced(v_p, 88)
                try store(v_m_val62, Float(Float(bitPattern: 1064346583)))
                block = 6
                continue
            case 4: // if.else63
                let v_cmp64: Bool = v_rate > 46000
                if v_cmp64 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // if.then66
                let v_m_val67: Int64 = try displaced(v_p, 88)
                try store(v_m_val67, Float(Float(bitPattern: 1067660083)))
                block = 6
                continue
            case 6: // if.end69
                (v_j_0, v_i_0) = (0, 0)
                block = 7
                continue
            case 7: // for.cond
                let v_cmp70: Bool = v_i_0 < 87
                if v_cmp70 {
                    block = 8
                    continue
                }
                v_j_3 = v_j_0
                block = 13
                continue
            case 8: // for.body
                let v_add72: Int64 = v_i_0 &+ 1
                let v_conv73: Double = Double(v_add72)
                let v_mul74: Double = v_conv73 * Double(bitPattern: 4593671619917905920)
                let v_sub75: Double = v_mul74 - Double(bitPattern: 4611686018427387904)
                let v_add76: Double = v_sub75 + Double(bitPattern: 4618402894159282176)
                let v_mul77: Double = v_add76 * Double(bitPattern: 4604418532719984640)
                let v_call78: Double = try port_exp(v_mul77)
                let v_mul79: Double = v_call78 * Double(bitPattern: 4611686018427387904)
                let v_conv80: Double = Double(v_n)
                let v_mul81: Double = v_mul79 * v_conv80
                let v_conv82: Double = Double(v_rate)
                let v_div83: Double = v_mul81 / v_conv82
                let v_value146: Double = try port_llvm_rint_f64(v_div83)
                v_conv84 = truncateInteger(v_value146, Int32.self)
                let v_arrayidx: Int64 = try displaced((tableBase + 1120), addOffset(0, scaled(Int64(v_i_0), 4)))
                v_value149 = try load(v_arrayidx, Float.self)
                let v_conv85: Int64 = Int64(truncatingIfNeeded: v_conv84)
                let v_cmp86: Bool = v_j_0 < v_conv85
                if v_cmp86 {
                    block = 9
                    continue
                }
                v_j_2 = v_j_0
                block = 12
                continue
            case 9: // if.then88
                let v_add89: Int64 = v_i_0 &+ 1
                let v_arrayidx90: Int64 = try displaced((tableBase + 1120), addOffset(0, scaled(Int64(v_add89), 4)))
                let v_value156: Float = try load(v_arrayidx90, Float.self)
                let v_sub91: Float = v_value156 - v_value149
                let v_conv92: Int64 = Int64(truncatingIfNeeded: v_conv84)
                let v_sub93: Int64 = v_conv92 &- v_j_0
                let v_conv94: Float = Float(v_sub93)
                v_div95 = v_sub91 / v_conv94
                (v_base_0, v_j_1) = (v_value149, v_j_0)
                block = 10
                continue
            case 10: // for.cond96
                let v_conv97: Int64 = Int64(truncatingIfNeeded: v_conv84)
                let v_cmp98: Bool = v_j_1 < v_conv97
                let v_conv100: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_cmp101: Bool = v_j_1 < v_conv100
                let v_value173: Bool = v_cmp98 ? v_cmp101 : false
                if v_value173 {
                    block = 11
                    continue
                }
                v_j_2 = v_j_1
                block = 12
                continue
            case 11: // for.body103
                let v_conv104: Double = Double(v_base_0)
                let v_add105: Double = v_conv104 + Double(bitPattern: 4636737291354636288)
                let v_conv106: Float = Float(v_add105)
                let v_ath107: Int64 = try displaced(v_p, 32)
                let v_value179: Int64 = try load(v_ath107, Int64.self)
                let v_arrayidx108: Int64 = try displaced(v_value179, addOffset(0, scaled(Int64(v_j_1), 4)))
                try store(v_arrayidx108, Float(v_conv106))
                v_add109 = v_base_0 + v_div95
                v_inc = v_j_1 &+ 1
                (v_base_0, v_j_1) = (v_add109, v_inc)
                block = 10
                continue
            case 12: // for.inc111
                v_inc112 = v_i_0 &+ 1
                (v_j_0, v_i_0) = (v_j_2, v_inc112)
                block = 7
                continue
            case 13: // for.cond114
                let v_conv115: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_cmp116: Bool = v_j_3 < v_conv115
                if v_cmp116 {
                    block = 14
                    continue
                }
                (v_hi_0, v_lo_0, v_i_1) = (1, -99, 0)
                block = 15
                continue
            case 14: // for.body118
                let v_ath119: Int64 = try displaced(v_p, 32)
                let v_value192: Int64 = try load(v_ath119, Int64.self)
                let v_sub120: Int64 = v_j_3 &- 1
                let v_arrayidx121: Int64 = try displaced(v_value192, addOffset(0, scaled(Int64(v_sub120), 4)))
                let v_value195: Float = try load(v_arrayidx121, Float.self)
                let v_ath122: Int64 = try displaced(v_p, 32)
                let v_value197: Int64 = try load(v_ath122, Int64.self)
                let v_arrayidx123: Int64 = try displaced(v_value197, addOffset(0, scaled(Int64(v_j_3), 4)))
                try store(v_arrayidx123, Float(v_value195))
                v_inc125 = v_j_3 &+ 1
                v_j_3 = v_inc125
                block = 13
                continue
            case 15: // for.cond127
                let v_conv128: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_cmp129: Bool = v_i_1 < v_conv128
                if v_cmp129 {
                    block = 16
                    continue
                }
                v_i_2 = 0
                block = 26
                continue
            case 16: // for.body131
                let v_mul133: Int32 = 2 &* v_n
                let v_conv134: Int64 = Int64(truncatingIfNeeded: v_mul133)
                let v_div135: Int64 = try signedDivision(v_rate, v_conv134, remainder: false)
                let v_mul136: Int64 = v_div135 &* v_i_1
                let v_conv137: Float = Float(v_mul136)
                let v_mul138: Float = Float(bitPattern: 977403023) * v_conv137
                let v_conv139: Double = Double(v_mul138)
                let v_call140: Double = try port_atan(v_conv139)
                let v_mul141: Double = Double(bitPattern: 4623564262659325952) * v_call140
                let v_mul142: Int32 = 2 &* v_n
                let v_conv143: Int64 = Int64(truncatingIfNeeded: v_mul142)
                let v_div144: Int64 = try signedDivision(v_rate, v_conv143, remainder: false)
                let v_mul145: Int64 = v_div144 &* v_i_1
                let v_mul146: Int32 = 2 &* v_n
                let v_conv147: Int64 = Int64(truncatingIfNeeded: v_mul146)
                let v_div148: Int64 = try signedDivision(v_rate, v_conv147, remainder: false)
                let v_mul149: Int64 = v_div148 &* v_i_1
                let v_mul150: Int64 = v_mul145 &* v_mul149
                let v_conv151: Float = Float(v_mul150)
                let v_mul152: Float = v_conv151 * Float(bitPattern: 849275374)
                let v_conv153: Double = Double(v_mul152)
                let v_call154: Double = try port_atan(v_conv153)
                let v_mul155: Double = Double(bitPattern: 4612226450404147200) * v_call154
                let v_add156: Double = v_mul141 + v_mul155
                let v_mul157: Int32 = 2 &* v_n
                let v_conv158: Int64 = Int64(truncatingIfNeeded: v_mul157)
                let v_div159: Int64 = try signedDivision(v_rate, v_conv158, remainder: false)
                let v_mul160: Int64 = v_div159 &* v_i_1
                let v_conv161: Float = Float(v_mul160)
                let v_mul162: Float = Float(bitPattern: 953267991) * v_conv161
                let v_conv163: Double = Double(v_mul162)
                let v_add164: Double = v_add156 + v_conv163
                v_conv165 = Float(v_add164)
                v_lo_1 = v_lo_0
                block = 17
                continue
            case 17: // for.cond166
                let v_noisewindowlomin: Int64 = try displaced(v_vi, 120)
                let v_value252: Int32 = try load(v_noisewindowlomin, Int32.self)
                let v_conv167: Int64 = Int64(truncatingIfNeeded: v_value252)
                let v_add168: Int64 = v_lo_1 &+ v_conv167
                let v_cmp169: Bool = v_add168 < v_i_1
                if v_cmp169 {
                    block = 18
                    continue
                }
                block = 20
                continue
            case 18: // land.rhs171
                let v_mul172: Int32 = 2 &* v_n
                let v_conv173: Int64 = Int64(truncatingIfNeeded: v_mul172)
                let v_div174: Int64 = try signedDivision(v_rate, v_conv173, remainder: false)
                let v_mul175: Int64 = v_div174 &* v_lo_1
                let v_conv176: Float = Float(v_mul175)
                let v_mul177: Float = Float(bitPattern: 977403023) * v_conv176
                let v_conv178: Double = Double(v_mul177)
                let v_call179: Double = try port_atan(v_conv178)
                let v_mul180: Double = Double(bitPattern: 4623564262659325952) * v_call179
                let v_mul181: Int32 = 2 &* v_n
                let v_conv182: Int64 = Int64(truncatingIfNeeded: v_mul181)
                let v_div183: Int64 = try signedDivision(v_rate, v_conv182, remainder: false)
                let v_mul184: Int64 = v_div183 &* v_lo_1
                let v_mul185: Int32 = 2 &* v_n
                let v_conv186: Int64 = Int64(truncatingIfNeeded: v_mul185)
                let v_div187: Int64 = try signedDivision(v_rate, v_conv186, remainder: false)
                let v_mul188: Int64 = v_div187 &* v_lo_1
                let v_mul189: Int64 = v_mul184 &* v_mul188
                let v_conv190: Float = Float(v_mul189)
                let v_mul191: Float = v_conv190 * Float(bitPattern: 849275374)
                let v_conv192: Double = Double(v_mul191)
                let v_call193: Double = try port_atan(v_conv192)
                let v_mul194: Double = Double(bitPattern: 4612226450404147200) * v_call193
                let v_add195: Double = v_mul180 + v_mul194
                let v_mul196: Int32 = 2 &* v_n
                let v_conv197: Int64 = Int64(truncatingIfNeeded: v_mul196)
                let v_div198: Int64 = try signedDivision(v_rate, v_conv197, remainder: false)
                let v_mul199: Int64 = v_div198 &* v_lo_1
                let v_conv200: Float = Float(v_mul199)
                let v_mul201: Float = Float(bitPattern: 953267991) * v_conv200
                let v_conv202: Double = Double(v_mul201)
                let v_add203: Double = v_add195 + v_conv202
                let v_noisewindowlo: Int64 = try displaced(v_vi, 112)
                let v_value292: Float = try load(v_noisewindowlo, Float.self)
                let v_sub204: Float = v_conv165 - v_value292
                let v_conv205: Double = Double(v_sub204)
                let v_cmp206: Bool = v_add203 < v_conv205
                if v_cmp206 {
                    block = 19
                    continue
                }
                block = 20
                continue
            case 19: // for.inc210
                v_inc211 = v_lo_1 &+ 1
                v_lo_1 = v_inc211
                block = 17
                continue
            case 20: // for.end212
                v_hi_1 = v_hi_0
                block = 21
                continue
            case 21: // for.cond213
                let v_conv214: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_cmp215: Bool = v_hi_1 <= v_conv214
                if v_cmp215 {
                    block = 22
                    continue
                }
                block = 25
                continue
            case 22: // land.rhs217
                let v_noisewindowhimin: Int64 = try displaced(v_vi, 124)
                let v_value307: Int32 = try load(v_noisewindowhimin, Int32.self)
                let v_conv218: Int64 = Int64(truncatingIfNeeded: v_value307)
                let v_add219: Int64 = v_i_1 &+ v_conv218
                let v_cmp220: Bool = v_hi_1 < v_add219
                if v_cmp220 {
                    block = 24
                    continue
                }
                block = 23
                continue
            case 23: // lor.rhs
                let v_mul222: Int32 = 2 &* v_n
                let v_conv223: Int64 = Int64(truncatingIfNeeded: v_mul222)
                let v_div224: Int64 = try signedDivision(v_rate, v_conv223, remainder: false)
                let v_mul225: Int64 = v_div224 &* v_hi_1
                let v_conv226: Float = Float(v_mul225)
                let v_mul227: Float = Float(bitPattern: 977403023) * v_conv226
                let v_conv228: Double = Double(v_mul227)
                let v_call229: Double = try port_atan(v_conv228)
                let v_mul230: Double = Double(bitPattern: 4623564262659325952) * v_call229
                let v_mul231: Int32 = 2 &* v_n
                let v_conv232: Int64 = Int64(truncatingIfNeeded: v_mul231)
                let v_div233: Int64 = try signedDivision(v_rate, v_conv232, remainder: false)
                let v_mul234: Int64 = v_div233 &* v_hi_1
                let v_mul235: Int32 = 2 &* v_n
                let v_conv236: Int64 = Int64(truncatingIfNeeded: v_mul235)
                let v_div237: Int64 = try signedDivision(v_rate, v_conv236, remainder: false)
                let v_mul238: Int64 = v_div237 &* v_hi_1
                let v_mul239: Int64 = v_mul234 &* v_mul238
                let v_conv240: Float = Float(v_mul239)
                let v_mul241: Float = v_conv240 * Float(bitPattern: 849275374)
                let v_conv242: Double = Double(v_mul241)
                let v_call243: Double = try port_atan(v_conv242)
                let v_mul244: Double = Double(bitPattern: 4612226450404147200) * v_call243
                let v_add245: Double = v_mul230 + v_mul244
                let v_mul246: Int32 = 2 &* v_n
                let v_conv247: Int64 = Int64(truncatingIfNeeded: v_mul246)
                let v_div248: Int64 = try signedDivision(v_rate, v_conv247, remainder: false)
                let v_mul249: Int64 = v_div248 &* v_hi_1
                let v_conv250: Float = Float(v_mul249)
                let v_mul251: Float = Float(bitPattern: 953267991) * v_conv250
                let v_conv252: Double = Double(v_mul251)
                let v_add253: Double = v_add245 + v_conv252
                let v_noisewindowhi: Int64 = try displaced(v_vi, 116)
                let v_value346: Float = try load(v_noisewindowhi, Float.self)
                let v_add254: Float = v_conv165 + v_value346
                let v_conv255: Double = Double(v_add254)
                let v_cmp256: Bool = v_add253 < v_conv255
                if v_cmp256 {
                    block = 24
                    continue
                }
                block = 25
                continue
            case 24: // for.inc260
                v_inc261 = v_hi_1 &+ 1
                v_hi_1 = v_inc261
                block = 21
                continue
            case 25: // for.end262
                let v_sub263: Int64 = v_lo_1 &- 1
                let v_shl264: Int64 = v_sub263 << 16
                let v_sub265: Int64 = v_hi_1 &- 1
                let v_add266: Int64 = v_shl264 &+ v_sub265
                let v_bark267: Int64 = try displaced(v_p, 48)
                let v_value357: Int64 = try load(v_bark267, Int64.self)
                let v_arrayidx268: Int64 = try displaced(v_value357, addOffset(0, scaled(Int64(v_i_1), 8)))
                try store(v_arrayidx268, Int64(v_add266))
                v_inc270 = v_i_1 &+ 1
                (v_hi_0, v_lo_0, v_i_1) = (v_hi_1, v_lo_1, v_inc270)
                block = 15
                continue
            case 26: // for.cond272
                let v_conv273: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_cmp274: Bool = v_i_2 < v_conv273
                if v_cmp274 {
                    block = 27
                    continue
                }
                block = 28
                continue
            case 27: // for.body276
                let v_conv277: Float = Float(v_i_2)
                let v_add278: Float = v_conv277 + Float(bitPattern: 1048576000)
                let v_conv279: Double = Double(v_add278)
                let v_mul280: Double = v_conv279 * Double(bitPattern: 4602678819172646912)
                let v_conv281: Double = Double(v_rate)
                let v_mul282: Double = v_mul280 * v_conv281
                let v_conv283: Double = Double(v_n)
                let v_div284: Double = v_mul282 / v_conv283
                let v_call285: Double = try port_log(v_div284)
                let v_mul286: Double = v_call285 * Double(bitPattern: 4609176139934466048)
                let v_sub287: Double = v_mul286 - Double(bitPattern: 4618402894159282176)
                let v_shiftoc288: Int64 = try displaced(v_p, 64)
                let v_value380: Int64 = try load(v_shiftoc288, Int64.self)
                let v_add289: Int64 = v_value380 &+ 1
                let v_sh_prom290: Int32 = Int32(truncatingIfNeeded: v_add289)
                let v_shl291: Int32 = 1 << v_sh_prom290
                let v_conv292: Double = Double(v_shl291)
                let v_mul293: Double = v_sub287 * v_conv292
                let v_add294: Double = v_mul293 + Double(bitPattern: 4602678819172646912)
                let v_conv295: Int64 = truncateInteger(v_add294, Int64.self)
                let v_octave296: Int64 = try displaced(v_p, 40)
                let v_value389: Int64 = try load(v_octave296, Int64.self)
                let v_arrayidx297: Int64 = try displaced(v_value389, addOffset(0, scaled(Int64(v_i_2), 8)))
                try store(v_arrayidx297, Int64(v_conv295))
                v_inc299 = v_i_2 &+ 1
                v_i_2 = v_inc299
                block = 26
                continue
            case 28: // for.end300
                let v_toneatt: Int64 = try displaced(v_vi, 36)
                let v_arraydecay: Int64 = try displaced(v_toneatt, 0)
                let v_conv301: Double = Double(v_rate)
                let v_mul302: Double = v_conv301 * Double(bitPattern: 4602678819172646912)
                let v_conv303: Double = Double(v_n)
                let v_div304: Double = v_mul302 / v_conv303
                let v_conv305: Float = Float(v_div304)
                let v_tone_centerboost: Int64 = try displaced(v_vi, 24)
                let v_value401: Float = try load(v_tone_centerboost, Float.self)
                let v_tone_decay: Int64 = try displaced(v_vi, 28)
                let v_value403: Float = try load(v_tone_decay, Float.self)
                let v_call306: Int64 = try port_setup_tone_curves(v_arraydecay, v_conv305, v_n, v_value401, v_value403)
                let v_tonecurves: Int64 = try displaced(v_p, 16)
                try store(v_tonecurves, Int64(v_call306))
                let v_call307: Int64 = try port_malloc(24)
                let v_noiseoffset: Int64 = try displaced(v_p, 24)
                try store(v_noiseoffset, Int64(v_call307))
                v_i_3 = 0
                block = 29
                continue
            case 29: // for.cond308
                let v_cmp309: Bool = v_i_3 < 3
                if v_cmp309 {
                    block = 30
                    continue
                }
                v_i_4 = 0
                block = 31
                continue
            case 30: // for.body311
                let v_conv312: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_mul313: Int64 = v_conv312 &* 4
                let v_call314: Int64 = try port_malloc(v_mul313)
                let v_noiseoffset315: Int64 = try displaced(v_p, 24)
                let v_value423: Int64 = try load(v_noiseoffset315, Int64.self)
                let v_arrayidx316: Int64 = try displaced(v_value423, addOffset(0, scaled(Int64(v_i_3), 8)))
                try store(v_arrayidx316, Int64(v_call314))
                v_inc318 = v_i_3 &+ 1
                v_i_3 = v_inc318
                block = 29
                continue
            case 31: // for.cond320
                let v_conv321: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_cmp322: Bool = v_i_4 < v_conv321
                if v_cmp322 {
                    block = 32
                    continue
                }
                block = 36
                continue
            case 32: // for.body324
                let v_conv325: Double = Double(v_i_4)
                let v_add326: Double = v_conv325 + Double(bitPattern: 4602678819172646912)
                let v_conv327: Double = Double(v_rate)
                let v_mul328: Double = v_add326 * v_conv327
                let v_conv329: Double = Double(v_n)
                let v_mul330: Double = Double(bitPattern: 4611686018427387904) * v_conv329
                let v_div331: Double = v_mul328 / v_mul330
                let v_call332: Double = try port_log(v_div331)
                let v_mul333: Double = v_call332 * Double(bitPattern: 4609176139934466048)
                let v_sub334: Double = v_mul333 - Double(bitPattern: 4618402894159282176)
                let v_mul335: Double = v_sub334 * Double(bitPattern: 4611686018427387904)
                let v_conv336: Float = Float(v_mul335)
                let v_cmp337: Bool = v_conv336 < Float(bitPattern: 0)
                let v_halfoc_0: Float = v_cmp337 ? Float(bitPattern: 0) : v_conv336
                let v_cmp341: Bool = v_halfoc_0 >= Float(bitPattern: 1098907648)
                let v_halfoc_1: Float = v_cmp341 ? Float(bitPattern: 1098907648) : v_halfoc_0
                v_conv345 = truncateInteger(v_halfoc_1, Int32.self)
                let v_conv346: Float = Float(v_conv345)
                v_sub347 = v_halfoc_1 - v_conv346
                v_j_4 = 0
                block = 33
                continue
            case 33: // for.cond348
                let v_cmp349: Bool = v_j_4 < 3
                if v_cmp349 {
                    block = 34
                    continue
                }
                block = 35
                continue
            case 34: // for.body351
                let v_vi352: Int64 = try displaced(v_p, 8)
                let v_value462: Int64 = try load(v_vi352, Int64.self)
                let v_noiseoff: Int64 = try displaced(v_value462, 132)
                let v_arrayidx353: Int64 = try displaced(v_noiseoff, addOffset(0, scaled(Int64(v_j_4), 68)))
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv345)
                let v_arrayidx354: Int64 = try displaced(v_arrayidx353, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value467: Float = try load(v_arrayidx354, Float.self)
                let v_conv355: Double = Double(v_value467)
                let v_conv356: Double = Double(v_sub347)
                let v_sub357: Double = Double(bitPattern: 4607182418800017408) - v_conv356
                let v_mul358: Double = v_conv355 * v_sub357
                let v_vi359: Int64 = try displaced(v_p, 8)
                let v_value473: Int64 = try load(v_vi359, Int64.self)
                let v_noiseoff360: Int64 = try displaced(v_value473, 132)
                let v_arrayidx361: Int64 = try displaced(v_noiseoff360, addOffset(0, scaled(Int64(v_j_4), 68)))
                let v_add362: Int32 = v_conv345 &+ 1
                let v_idxprom363: Int64 = Int64(truncatingIfNeeded: v_add362)
                let v_arrayidx364: Int64 = try displaced(v_arrayidx361, addOffset(0, scaled(Int64(v_idxprom363), 4)))
                let v_value479: Float = try load(v_arrayidx364, Float.self)
                let v_mul365: Float = v_value479 * v_sub347
                let v_conv366: Double = Double(v_mul365)
                let v_add367: Double = v_mul358 + v_conv366
                let v_conv368: Float = Float(v_add367)
                let v_noiseoffset369: Int64 = try displaced(v_p, 24)
                let v_value485: Int64 = try load(v_noiseoffset369, Int64.self)
                let v_arrayidx370: Int64 = try displaced(v_value485, addOffset(0, scaled(Int64(v_j_4), 8)))
                let v_value487: Int64 = try load(v_arrayidx370, Int64.self)
                let v_arrayidx371: Int64 = try displaced(v_value487, addOffset(0, scaled(Int64(v_i_4), 4)))
                try store(v_arrayidx371, Float(v_conv368))
                v_inc373 = v_j_4 &+ 1
                v_j_4 = v_inc373
                block = 33
                continue
            case 35: // for.inc375
                v_inc376 = v_i_4 &+ 1
                v_i_4 = v_inc376
                block = 31
                continue
            case 36: // for.end377
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__vp_tonemask(_ v_p: Int64, _ v_logfft: Int64, _ v_logmask: Int64, _ v_global_specmax: Float, _ v_local_specmax: Float) throws -> Void {
        var v_add: Float = 0
        var v_att_0: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc19: Int32 = 0
        var v_value11: Int64 = 0
        var v_value43: Float = 0
        var v_value6: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_n1: Int64 = try displaced(v_p, 0)
        v_value6 = try load(v_n1, Int32.self)
        let v_total_octave_lines: Int64 = try displaced(v_p, 76)
        let v_value8: Int32 = try load(v_total_octave_lines, Int32.self)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value8)
        let v_mul: Int64 = 4 &* v_conv
        v_value11 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value11)
        let v_vi: Int64 = try displaced(v_p, 8)
        let v_value13: Int64 = try load(v_vi, Int64.self)
        let v_ath_adjatt: Int64 = try displaced(v_value13, 4)
        let v_value15: Float = try load(v_ath_adjatt, Float.self)
        v_add = v_local_specmax + v_value15
        v_i_0 = 0
        loop1: while true {
            let v_total_octave_lines2: Int64 = try displaced(v_p, 76)
            let v_value24: Int32 = try load(v_total_octave_lines2, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value24
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx, Float(Float(bitPattern: 3323739136)))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        let v_vi4: Int64 = try displaced(v_p, 8)
        let v_value33: Int64 = try load(v_vi4, Int64.self)
        let v_ath_maxatt: Int64 = try displaced(v_value33, 8)
        let v_value35: Float = try load(v_ath_maxatt, Float.self)
        let v_cmp5: Bool = v_add < v_value35
        if v_cmp5 {
            let v_vi7: Int64 = try displaced(v_p, 8)
            let v_value41: Int64 = try load(v_vi7, Int64.self)
            let v_ath_maxatt8: Int64 = try displaced(v_value41, 8)
            v_value43 = try load(v_ath_maxatt8, Float.self)
            v_att_0 = v_value43
        } else {
            v_att_0 = v_add
        }
        v_i_1 = 0
        loop6: while true {
            let v_cmp10: Bool = v_i_1 < v_value6
            if v_cmp10 {
                let v_ath: Int64 = try displaced(v_p, 32)
                let v_value55: Int64 = try load(v_ath, Int64.self)
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx14: Int64 = try displaced(v_value55, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                let v_value58: Float = try load(v_arrayidx14, Float.self)
                let v_add15: Float = v_value58 + v_att_0
                let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx17: Int64 = try displaced(v_logmask, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                try store(v_arrayidx17, Float(v_add15))
                v_inc19 = v_i_1 &+ 1
                v_i_1 = v_inc19
                continue loop6
            } else {
                break loop6
            }
        }
        let v_tonecurves: Int64 = try displaced(v_p, 16)
        let v_value65: Int64 = try load(v_tonecurves, Int64.self)
        try port_seed_loop(v_p, v_value65, v_logfft, v_logmask, v_value11, v_global_specmax)
        try port_max_seeds(v_p, v_value11, v_logmask)
        return
    }

    func port_apsort(_ v_a: Int64, _ v_b: Int64) throws -> Int32 {
        let v_value2: Int64 = try load(v_a, Int64.self)
        let v_value3: Float = try load(v_value2, Float.self)
        let v_value4: Int64 = try load(v_b, Int64.self)
        let v_value5: Float = try load(v_value4, Float.self)
        let v_cmp: Bool = v_value3 < v_value5
        let v_conv: Int32 = v_cmp ? 1 : 0
        let v_cmp1: Bool = v_value3 > v_value5
        let v_conv2: Int32 = v_cmp1 ? 1 : 0
        let v_sub: Int32 = v_conv &- v_conv2
        return v_sub
    }

    func port_attenuate_curve(_ v_c: Int64, _ v_att: Float) throws -> Void {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < 56
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_c, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value13: Float = try load(v_arrayidx, Float.self)
                let v_add: Float = v_value13 + v_att
                try store(v_arrayidx, Float(v_add))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_bark_noise_hybridmp(_ v_n: Int32, _ v_b: Int64, _ v_f: Int64, _ v_noise: Int64, _ v_offset: Float, _ v_fixed: Int32) throws -> Void {
        var v_A_0: Float = 0
        var v_A_1: Float = 0
        var v_A_2: Float = 0
        var v_A_3: Float = 0
        var v_B_0: Float = 0
        var v_B_1: Float = 0
        var v_B_2: Float = 0
        var v_B_3: Float = 0
        var v_D_0: Float = 0
        var v_D_1: Float = 0
        var v_D_2: Float = 0
        var v_D_3: Float = 0
        var v_add124: Float = 0
        var v_add14: Float = 0
        var v_add15: Float = 0
        var v_add17: Float = 0
        var v_add195: Float = 0
        var v_add213: Float = 0
        var v_add224: Int32 = 0
        var v_add288: Float = 0
        var v_add295: Int32 = 0
        var v_add32: Float = 0
        var v_add34: Float = 0
        var v_add354: Float = 0
        var v_add37: Float = 0
        var v_add375: Float = 0
        var v_add39: Float = 0
        var v_add42: Float = 0
        var v_add53: Float = 0
        var v_conv133: Int32 = 0
        var v_conv137: Int32 = 0
        var v_conv60: Int32 = 0
        var v_conv63: Int32 = 0
        var v_div275: Float = 0
        var v_div341: Float = 0
        var v_div362: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_i_6: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc123: Int32 = 0
        var v_inc194: Int32 = 0
        var v_inc212: Int32 = 0
        var v_inc287: Int32 = 0
        var v_inc353: Int32 = 0
        var v_inc374: Int32 = 0
        var v_sub106: Float = 0
        var v_sub109: Float = 0
        var v_sub112: Float = 0
        var v_sub176: Float = 0
        var v_sub179: Float = 0
        var v_sub182: Float = 0
        var v_sub225: Int32 = 0
        var v_sub266: Float = 0
        var v_sub269: Float = 0
        var v_sub272: Float = 0
        var v_sub296: Int32 = 0
        var v_sub332: Float = 0
        var v_sub335: Float = 0
        var v_sub338: Float = 0
        var v_tN_0: Float = 0
        var v_tX_0: Float = 0
        var v_tXX_0: Float = 0
        var v_tXY_0: Float = 0
        var v_tY_0: Float = 0
        var v_value11: Int64 = 0
        var v_value14: Int64 = 0
        var v_value17: Int64 = 0
        var v_value20: Int64 = 0
        var v_value8: Int64 = 0
        var v_x_0: Float = 0
        var v_x_1: Float = 0
        var v_x_2: Float = 0
        var v_x_3: Float = 0
        var v_x_4: Float = 0
        var v_x_5: Float = 0
        var v_x_6: Float = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_n)
        let v_mul: Int64 = v_conv &* 4
        v_value8 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value8)
        let v_conv1: Int64 = Int64(truncatingIfNeeded: v_n)
        let v_mul2: Int64 = v_conv1 &* 4
        v_value11 = try allocate(scaled(Int64(v_mul2), 1))
        stack.append(v_value11)
        let v_conv3: Int64 = Int64(truncatingIfNeeded: v_n)
        let v_mul4: Int64 = v_conv3 &* 4
        v_value14 = try allocate(scaled(Int64(v_mul4), 1))
        stack.append(v_value14)
        let v_conv5: Int64 = Int64(truncatingIfNeeded: v_n)
        let v_mul6: Int64 = v_conv5 &* 4
        v_value17 = try allocate(scaled(Int64(v_mul6), 1))
        stack.append(v_value17)
        let v_conv7: Int64 = Int64(truncatingIfNeeded: v_n)
        let v_mul8: Int64 = v_conv7 &* 4
        v_value20 = try allocate(scaled(Int64(v_mul8), 1))
        stack.append(v_value20)
        let v_arrayidx: Int64 = try displaced(v_f, 0)
        let v_value22: Float = try load(v_arrayidx, Float.self)
        let v_add: Float = v_value22 + v_offset
        let v_cmp: Bool = v_add < Float(bitPattern: 1065353216)
        let v_y_0: Float = v_cmp ? Float(bitPattern: 1065353216) : v_add
        let v_mul10: Float = v_y_0 * v_y_0
        let v_conv11: Double = Double(v_mul10)
        let v_mul12: Double = v_conv11 * Double(bitPattern: 4602678819172646912)
        let v_conv13: Float = Float(v_mul12)
        v_add14 = Float(bitPattern: 0) + v_conv13
        v_add15 = Float(bitPattern: 0) + v_conv13
        let v_mul16: Float = v_conv13 * v_y_0
        v_add17 = Float(bitPattern: 0) + v_mul16
        let v_arrayidx18: Int64 = try displaced(v_value8, 0)
        try store(v_arrayidx18, Float(v_add14))
        let v_arrayidx19: Int64 = try displaced(v_value11, 0)
        try store(v_arrayidx19, Float(v_add15))
        let v_arrayidx20: Int64 = try displaced(v_value14, 0)
        try store(v_arrayidx20, Float(Float(bitPattern: 0)))
        let v_arrayidx21: Int64 = try displaced(v_value17, 0)
        try store(v_arrayidx21, Float(v_add17))
        let v_arrayidx22: Int64 = try displaced(v_value20, 0)
        try store(v_arrayidx22, Float(Float(bitPattern: 0)))
        (v_tN_0, v_tX_0, v_tXX_0, v_tY_0, v_tXY_0, v_i_0, v_x_0) = (v_add14, v_add15, Float(bitPattern: 0), v_add17, Float(bitPattern: 0), 1, Float(bitPattern: 1065353216))
        loop1: while true {
            let v_cmp23: Bool = v_i_0 < v_n
            if v_cmp23 {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx25: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value67: Float = try load(v_arrayidx25, Float.self)
                let v_add26: Float = v_value67 + v_offset
                let v_cmp27: Bool = v_add26 < Float(bitPattern: 1065353216)
                let v_y_1: Float = v_cmp27 ? Float(bitPattern: 1065353216) : v_add26
                let v_mul31: Float = v_y_1 * v_y_1
                v_add32 = v_tN_0 + v_mul31
                let v_mul33: Float = v_mul31 * v_x_0
                v_add34 = v_tX_0 + v_mul33
                let v_mul35: Float = v_mul31 * v_x_0
                let v_mul36: Float = v_mul35 * v_x_0
                v_add37 = v_tXX_0 + v_mul36
                let v_mul38: Float = v_mul31 * v_y_1
                v_add39 = v_tY_0 + v_mul38
                let v_mul40: Float = v_mul31 * v_x_0
                let v_mul41: Float = v_mul40 * v_y_1
                v_add42 = v_tXY_0 + v_mul41
                let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx44: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom43), 4)))
                try store(v_arrayidx44, Float(v_add32))
                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx46: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom45), 4)))
                try store(v_arrayidx46, Float(v_add34))
                let v_idxprom47: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx48: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom47), 4)))
                try store(v_arrayidx48, Float(v_add37))
                let v_idxprom49: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx50: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom49), 4)))
                try store(v_arrayidx50, Float(v_add39))
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx52: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom51), 4)))
                try store(v_arrayidx52, Float(v_add42))
                v_inc = v_i_0 &+ 1
                v_add53 = v_x_0 + Float(bitPattern: 1065353216)
                (v_tN_0, v_tX_0, v_tXX_0, v_tY_0, v_tXY_0, v_i_0, v_x_0) = (v_add32, v_add34, v_add37, v_add39, v_add42, v_inc, v_add53)
                continue loop1
            } else {
                (v_i_1, v_A_0, v_B_0, v_D_0, v_x_1) = (0, Float(bitPattern: 0), Float(bitPattern: 0), Float(bitPattern: 1065353216), Float(bitPattern: 0))
                break loop1
            }
        }
        loop3: while true {
            let v_cmp55: Bool = v_i_1 < v_n
            if v_cmp55 {
                let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx59: Int64 = try displaced(v_b, addOffset(0, scaled(Int64(v_idxprom58), 8)))
                let v_value111: Int64 = try load(v_arrayidx59, Int64.self)
                let v_shr: Int64 = v_value111 >> 16
                v_conv60 = Int32(truncatingIfNeeded: v_shr)
                let v_idxprom61: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx62: Int64 = try displaced(v_b, addOffset(0, scaled(Int64(v_idxprom61), 8)))
                let v_value116: Int64 = try load(v_arrayidx62, Int64.self)
                let v_and: Int64 = v_value116 & 65535
                v_conv63 = Int32(truncatingIfNeeded: v_and)
                let v_cmp64: Bool = v_conv60 >= 0
                let v_sub: Int32 = 0 &- v_conv60
                let v_cmp66: Bool = v_sub >= v_n
                let v_or_cond: Bool = v_cmp64 ? true : v_cmp66
                let v_cmp70: Bool = v_conv63 >= v_n
                let v_or_cond292: Bool = v_or_cond ? true : v_cmp70
                if v_or_cond292 {
                    break loop3
                } else {
                    let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_conv63)
                    let v_arrayidx75: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                    let v_value128: Float = try load(v_arrayidx75, Float.self)
                    let v_sub76: Int32 = 0 &- v_conv60
                    let v_idxprom77: Int64 = Int64(truncatingIfNeeded: v_sub76)
                    let v_arrayidx78: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom77), 4)))
                    let v_value132: Float = try load(v_arrayidx78, Float.self)
                    let v_add79: Float = v_value128 + v_value132
                    let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_conv63)
                    let v_arrayidx81: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                    let v_value136: Float = try load(v_arrayidx81, Float.self)
                    let v_sub82: Int32 = 0 &- v_conv60
                    let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_sub82)
                    let v_arrayidx84: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                    let v_value140: Float = try load(v_arrayidx84, Float.self)
                    let v_sub85: Float = v_value136 - v_value140
                    let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_conv63)
                    let v_arrayidx87: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                    let v_value144: Float = try load(v_arrayidx87, Float.self)
                    let v_sub88: Int32 = 0 &- v_conv60
                    let v_idxprom89: Int64 = Int64(truncatingIfNeeded: v_sub88)
                    let v_arrayidx90: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom89), 4)))
                    let v_value148: Float = try load(v_arrayidx90, Float.self)
                    let v_add91: Float = v_value144 + v_value148
                    let v_idxprom92: Int64 = Int64(truncatingIfNeeded: v_conv63)
                    let v_arrayidx93: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom92), 4)))
                    let v_value152: Float = try load(v_arrayidx93, Float.self)
                    let v_sub94: Int32 = 0 &- v_conv60
                    let v_idxprom95: Int64 = Int64(truncatingIfNeeded: v_sub94)
                    let v_arrayidx96: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom95), 4)))
                    let v_value156: Float = try load(v_arrayidx96, Float.self)
                    let v_add97: Float = v_value152 + v_value156
                    let v_idxprom98: Int64 = Int64(truncatingIfNeeded: v_conv63)
                    let v_arrayidx99: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom98), 4)))
                    let v_value160: Float = try load(v_arrayidx99, Float.self)
                    let v_sub100: Int32 = 0 &- v_conv60
                    let v_idxprom101: Int64 = Int64(truncatingIfNeeded: v_sub100)
                    let v_arrayidx102: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom101), 4)))
                    let v_value164: Float = try load(v_arrayidx102, Float.self)
                    let v_sub103: Float = v_value160 - v_value164
                    let v_mul104: Float = v_add97 * v_add91
                    let v_mul105: Float = v_sub85 * v_sub103
                    v_sub106 = v_mul104 - v_mul105
                    let v_mul107: Float = v_add79 * v_sub103
                    let v_mul108: Float = v_sub85 * v_add97
                    v_sub109 = v_mul107 - v_mul108
                    let v_mul110: Float = v_add79 * v_add91
                    let v_mul111: Float = v_sub85 * v_sub85
                    v_sub112 = v_mul110 - v_mul111
                    let v_mul113: Float = v_x_1 * v_sub109
                    let v_add114: Float = v_sub106 + v_mul113
                    let v_div: Float = v_add114 / v_sub112
                    let v_cmp115: Bool = v_div < Float(bitPattern: 0)
                    let v_R_0: Float = v_cmp115 ? Float(bitPattern: 0) : v_div
                    let v_sub119: Float = v_R_0 - v_offset
                    let v_idxprom120: Int64 = Int64(truncatingIfNeeded: v_i_1)
                    let v_arrayidx121: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom120), 4)))
                    try store(v_arrayidx121, Float(v_sub119))
                    v_inc123 = v_i_1 &+ 1
                    v_add124 = v_x_1 + Float(bitPattern: 1065353216)
                    (v_i_1, v_A_0, v_B_0, v_D_0, v_x_1) = (v_inc123, v_sub106, v_sub109, v_sub112, v_add124)
                    continue loop3
                }
            } else {
                break loop3
            }
        }
        (v_i_2, v_A_1, v_B_1, v_D_1, v_x_2) = (v_i_1, v_A_0, v_B_0, v_D_0, v_x_1)
        loop7: while true {
            let v_cmp127: Bool = v_i_2 < v_n
            if v_cmp127 {
                let v_idxprom130: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx131: Int64 = try displaced(v_b, addOffset(0, scaled(Int64(v_idxprom130), 8)))
                let v_value201: Int64 = try load(v_arrayidx131, Int64.self)
                let v_shr132: Int64 = v_value201 >> 16
                v_conv133 = Int32(truncatingIfNeeded: v_shr132)
                let v_idxprom134: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx135: Int64 = try displaced(v_b, addOffset(0, scaled(Int64(v_idxprom134), 8)))
                let v_value206: Int64 = try load(v_arrayidx135, Int64.self)
                let v_and136: Int64 = v_value206 & 65535
                v_conv137 = Int32(truncatingIfNeeded: v_and136)
                let v_cmp138: Bool = v_conv133 < 0
                let v_cmp141: Bool = v_conv133 >= v_n
                let v_or_cond291: Bool = v_cmp138 || v_cmp141
                let v_cmp145: Bool = v_conv137 >= v_n
                let v_or_cond293: Bool = v_or_cond291 ? true : v_cmp145
                if v_or_cond293 {
                    break loop7
                } else {
                    let v_idxprom149: Int64 = Int64(truncatingIfNeeded: v_conv137)
                    let v_arrayidx150: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom149), 4)))
                    let v_value217: Float = try load(v_arrayidx150, Float.self)
                    let v_idxprom151: Int64 = Int64(truncatingIfNeeded: v_conv133)
                    let v_arrayidx152: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom151), 4)))
                    let v_value220: Float = try load(v_arrayidx152, Float.self)
                    let v_sub153: Float = v_value217 - v_value220
                    let v_idxprom154: Int64 = Int64(truncatingIfNeeded: v_conv137)
                    let v_arrayidx155: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom154), 4)))
                    let v_value224: Float = try load(v_arrayidx155, Float.self)
                    let v_idxprom156: Int64 = Int64(truncatingIfNeeded: v_conv133)
                    let v_arrayidx157: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom156), 4)))
                    let v_value227: Float = try load(v_arrayidx157, Float.self)
                    let v_sub158: Float = v_value224 - v_value227
                    let v_idxprom159: Int64 = Int64(truncatingIfNeeded: v_conv137)
                    let v_arrayidx160: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom159), 4)))
                    let v_value231: Float = try load(v_arrayidx160, Float.self)
                    let v_idxprom161: Int64 = Int64(truncatingIfNeeded: v_conv133)
                    let v_arrayidx162: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom161), 4)))
                    let v_value234: Float = try load(v_arrayidx162, Float.self)
                    let v_sub163: Float = v_value231 - v_value234
                    let v_idxprom164: Int64 = Int64(truncatingIfNeeded: v_conv137)
                    let v_arrayidx165: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom164), 4)))
                    let v_value238: Float = try load(v_arrayidx165, Float.self)
                    let v_idxprom166: Int64 = Int64(truncatingIfNeeded: v_conv133)
                    let v_arrayidx167: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom166), 4)))
                    let v_value241: Float = try load(v_arrayidx167, Float.self)
                    let v_sub168: Float = v_value238 - v_value241
                    let v_idxprom169: Int64 = Int64(truncatingIfNeeded: v_conv137)
                    let v_arrayidx170: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom169), 4)))
                    let v_value245: Float = try load(v_arrayidx170, Float.self)
                    let v_idxprom171: Int64 = Int64(truncatingIfNeeded: v_conv133)
                    let v_arrayidx172: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom171), 4)))
                    let v_value248: Float = try load(v_arrayidx172, Float.self)
                    let v_sub173: Float = v_value245 - v_value248
                    let v_mul174: Float = v_sub168 * v_sub163
                    let v_mul175: Float = v_sub158 * v_sub173
                    v_sub176 = v_mul174 - v_mul175
                    let v_mul177: Float = v_sub153 * v_sub173
                    let v_mul178: Float = v_sub158 * v_sub168
                    v_sub179 = v_mul177 - v_mul178
                    let v_mul180: Float = v_sub153 * v_sub163
                    let v_mul181: Float = v_sub158 * v_sub158
                    v_sub182 = v_mul180 - v_mul181
                    let v_mul183: Float = v_x_2 * v_sub179
                    let v_add184: Float = v_sub176 + v_mul183
                    let v_div185: Float = v_add184 / v_sub182
                    let v_cmp186: Bool = v_div185 < Float(bitPattern: 0)
                    let v_R_1: Float = v_cmp186 ? Float(bitPattern: 0) : v_div185
                    let v_sub190: Float = v_R_1 - v_offset
                    let v_idxprom191: Int64 = Int64(truncatingIfNeeded: v_i_2)
                    let v_arrayidx192: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom191), 4)))
                    try store(v_arrayidx192, Float(v_sub190))
                    v_inc194 = v_i_2 &+ 1
                    v_add195 = v_x_2 + Float(bitPattern: 1065353216)
                    (v_i_2, v_A_1, v_B_1, v_D_1, v_x_2) = (v_inc194, v_sub176, v_sub179, v_sub182, v_add195)
                    continue loop7
                }
            } else {
                break loop7
            }
        }
        (v_i_3, v_x_3) = (v_i_2, v_x_2)
        loop11: while true {
            let v_cmp198: Bool = v_i_3 < v_n
            if v_cmp198 {
                let v_mul201: Float = v_x_3 * v_B_1
                let v_add202: Float = v_A_1 + v_mul201
                let v_div203: Float = v_add202 / v_D_1
                let v_cmp204: Bool = v_div203 < Float(bitPattern: 0)
                let v_R_2: Float = v_cmp204 ? Float(bitPattern: 0) : v_div203
                let v_sub208: Float = v_R_2 - v_offset
                let v_idxprom209: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx210: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom209), 4)))
                try store(v_arrayidx210, Float(v_sub208))
                v_inc212 = v_i_3 &+ 1
                v_add213 = v_x_3 + Float(bitPattern: 1065353216)
                (v_i_3, v_x_3) = (v_inc212, v_add213)
                continue loop11
            } else {
                break loop11
            }
        }
        let v_cmp215: Bool = v_fixed <= 0
        if v_cmp215 {
        } else {
            (v_i_4, v_A_2, v_B_2, v_D_2, v_x_4) = (0, v_A_1, v_B_1, v_D_1, Float(bitPattern: 0))
            loop14: while true {
                let v_cmp220: Bool = v_i_4 < v_n
                if v_cmp220 {
                    let v_div223: Int32 = try signedDivision(v_fixed, 2, remainder: false)
                    v_add224 = v_i_4 &+ v_div223
                    v_sub225 = v_add224 &- v_fixed
                    let v_cmp226: Bool = v_add224 >= v_n
                    let v_cmp230: Bool = v_sub225 >= 0
                    let v_or_cond294: Bool = v_cmp226 ? true : v_cmp230
                    if v_or_cond294 {
                        break loop14
                    } else {
                        let v_idxprom234: Int64 = Int64(truncatingIfNeeded: v_add224)
                        let v_arrayidx235: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom234), 4)))
                        let v_value315: Float = try load(v_arrayidx235, Float.self)
                        let v_sub236: Int32 = 0 &- v_sub225
                        let v_idxprom237: Int64 = Int64(truncatingIfNeeded: v_sub236)
                        let v_arrayidx238: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom237), 4)))
                        let v_value319: Float = try load(v_arrayidx238, Float.self)
                        let v_add239: Float = v_value315 + v_value319
                        let v_idxprom240: Int64 = Int64(truncatingIfNeeded: v_add224)
                        let v_arrayidx241: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom240), 4)))
                        let v_value323: Float = try load(v_arrayidx241, Float.self)
                        let v_sub242: Int32 = 0 &- v_sub225
                        let v_idxprom243: Int64 = Int64(truncatingIfNeeded: v_sub242)
                        let v_arrayidx244: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom243), 4)))
                        let v_value327: Float = try load(v_arrayidx244, Float.self)
                        let v_sub245: Float = v_value323 - v_value327
                        let v_idxprom246: Int64 = Int64(truncatingIfNeeded: v_add224)
                        let v_arrayidx247: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom246), 4)))
                        let v_value331: Float = try load(v_arrayidx247, Float.self)
                        let v_sub248: Int32 = 0 &- v_sub225
                        let v_idxprom249: Int64 = Int64(truncatingIfNeeded: v_sub248)
                        let v_arrayidx250: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom249), 4)))
                        let v_value335: Float = try load(v_arrayidx250, Float.self)
                        let v_add251: Float = v_value331 + v_value335
                        let v_idxprom252: Int64 = Int64(truncatingIfNeeded: v_add224)
                        let v_arrayidx253: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom252), 4)))
                        let v_value339: Float = try load(v_arrayidx253, Float.self)
                        let v_sub254: Int32 = 0 &- v_sub225
                        let v_idxprom255: Int64 = Int64(truncatingIfNeeded: v_sub254)
                        let v_arrayidx256: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom255), 4)))
                        let v_value343: Float = try load(v_arrayidx256, Float.self)
                        let v_add257: Float = v_value339 + v_value343
                        let v_idxprom258: Int64 = Int64(truncatingIfNeeded: v_add224)
                        let v_arrayidx259: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom258), 4)))
                        let v_value347: Float = try load(v_arrayidx259, Float.self)
                        let v_sub260: Int32 = 0 &- v_sub225
                        let v_idxprom261: Int64 = Int64(truncatingIfNeeded: v_sub260)
                        let v_arrayidx262: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom261), 4)))
                        let v_value351: Float = try load(v_arrayidx262, Float.self)
                        let v_sub263: Float = v_value347 - v_value351
                        let v_mul264: Float = v_add257 * v_add251
                        let v_mul265: Float = v_sub245 * v_sub263
                        v_sub266 = v_mul264 - v_mul265
                        let v_mul267: Float = v_add239 * v_sub263
                        let v_mul268: Float = v_sub245 * v_add257
                        v_sub269 = v_mul267 - v_mul268
                        let v_mul270: Float = v_add239 * v_add251
                        let v_mul271: Float = v_sub245 * v_sub245
                        v_sub272 = v_mul270 - v_mul271
                        let v_mul273: Float = v_x_4 * v_sub269
                        let v_add274: Float = v_sub266 + v_mul273
                        v_div275 = v_add274 / v_sub272
                        let v_sub276: Float = v_div275 - v_offset
                        let v_idxprom277: Int64 = Int64(truncatingIfNeeded: v_i_4)
                        let v_arrayidx278: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom277), 4)))
                        let v_value365: Float = try load(v_arrayidx278, Float.self)
                        let v_cmp279: Bool = v_sub276 < v_value365
                        if v_cmp279 {
                            let v_sub282: Float = v_div275 - v_offset
                            let v_idxprom283: Int64 = Int64(truncatingIfNeeded: v_i_4)
                            let v_arrayidx284: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom283), 4)))
                            try store(v_arrayidx284, Float(v_sub282))
                        } else {
                        }
                        v_inc287 = v_i_4 &+ 1
                        v_add288 = v_x_4 + Float(bitPattern: 1065353216)
                        (v_i_4, v_A_2, v_B_2, v_D_2, v_x_4) = (v_inc287, v_sub266, v_sub269, v_sub272, v_add288)
                        continue loop14
                    }
                } else {
                    break loop14
                }
            }
            (v_i_5, v_A_3, v_B_3, v_D_3, v_x_5) = (v_i_4, v_A_2, v_B_2, v_D_2, v_x_4)
            loop20: while true {
                let v_cmp291: Bool = v_i_5 < v_n
                if v_cmp291 {
                    let v_div294: Int32 = try signedDivision(v_fixed, 2, remainder: false)
                    v_add295 = v_i_5 &+ v_div294
                    v_sub296 = v_add295 &- v_fixed
                    let v_cmp297: Bool = v_add295 >= v_n
                    let v_cmp301: Bool = v_sub296 < 0
                    let v_or_cond295: Bool = v_cmp297 ? true : v_cmp301
                    if v_or_cond295 {
                        break loop20
                    } else {
                        let v_idxprom305: Int64 = Int64(truncatingIfNeeded: v_add295)
                        let v_arrayidx306: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom305), 4)))
                        let v_value402: Float = try load(v_arrayidx306, Float.self)
                        let v_idxprom307: Int64 = Int64(truncatingIfNeeded: v_sub296)
                        let v_arrayidx308: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom307), 4)))
                        let v_value405: Float = try load(v_arrayidx308, Float.self)
                        let v_sub309: Float = v_value402 - v_value405
                        let v_idxprom310: Int64 = Int64(truncatingIfNeeded: v_add295)
                        let v_arrayidx311: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom310), 4)))
                        let v_value409: Float = try load(v_arrayidx311, Float.self)
                        let v_idxprom312: Int64 = Int64(truncatingIfNeeded: v_sub296)
                        let v_arrayidx313: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idxprom312), 4)))
                        let v_value412: Float = try load(v_arrayidx313, Float.self)
                        let v_sub314: Float = v_value409 - v_value412
                        let v_idxprom315: Int64 = Int64(truncatingIfNeeded: v_add295)
                        let v_arrayidx316: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom315), 4)))
                        let v_value416: Float = try load(v_arrayidx316, Float.self)
                        let v_idxprom317: Int64 = Int64(truncatingIfNeeded: v_sub296)
                        let v_arrayidx318: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom317), 4)))
                        let v_value419: Float = try load(v_arrayidx318, Float.self)
                        let v_sub319: Float = v_value416 - v_value419
                        let v_idxprom320: Int64 = Int64(truncatingIfNeeded: v_add295)
                        let v_arrayidx321: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom320), 4)))
                        let v_value423: Float = try load(v_arrayidx321, Float.self)
                        let v_idxprom322: Int64 = Int64(truncatingIfNeeded: v_sub296)
                        let v_arrayidx323: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom322), 4)))
                        let v_value426: Float = try load(v_arrayidx323, Float.self)
                        let v_sub324: Float = v_value423 - v_value426
                        let v_idxprom325: Int64 = Int64(truncatingIfNeeded: v_add295)
                        let v_arrayidx326: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom325), 4)))
                        let v_value430: Float = try load(v_arrayidx326, Float.self)
                        let v_idxprom327: Int64 = Int64(truncatingIfNeeded: v_sub296)
                        let v_arrayidx328: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom327), 4)))
                        let v_value433: Float = try load(v_arrayidx328, Float.self)
                        let v_sub329: Float = v_value430 - v_value433
                        let v_mul330: Float = v_sub324 * v_sub319
                        let v_mul331: Float = v_sub314 * v_sub329
                        v_sub332 = v_mul330 - v_mul331
                        let v_mul333: Float = v_sub309 * v_sub329
                        let v_mul334: Float = v_sub314 * v_sub324
                        v_sub335 = v_mul333 - v_mul334
                        let v_mul336: Float = v_sub309 * v_sub319
                        let v_mul337: Float = v_sub314 * v_sub314
                        v_sub338 = v_mul336 - v_mul337
                        let v_mul339: Float = v_x_5 * v_sub335
                        let v_add340: Float = v_sub332 + v_mul339
                        v_div341 = v_add340 / v_sub338
                        let v_sub342: Float = v_div341 - v_offset
                        let v_idxprom343: Int64 = Int64(truncatingIfNeeded: v_i_5)
                        let v_arrayidx344: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom343), 4)))
                        let v_value447: Float = try load(v_arrayidx344, Float.self)
                        let v_cmp345: Bool = v_sub342 < v_value447
                        if v_cmp345 {
                            let v_sub348: Float = v_div341 - v_offset
                            let v_idxprom349: Int64 = Int64(truncatingIfNeeded: v_i_5)
                            let v_arrayidx350: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom349), 4)))
                            try store(v_arrayidx350, Float(v_sub348))
                        } else {
                        }
                        v_inc353 = v_i_5 &+ 1
                        v_add354 = v_x_5 + Float(bitPattern: 1065353216)
                        (v_i_5, v_A_3, v_B_3, v_D_3, v_x_5) = (v_inc353, v_sub332, v_sub335, v_sub338, v_add354)
                        continue loop20
                    }
                } else {
                    break loop20
                }
            }
            (v_i_6, v_x_6) = (v_i_5, v_x_5)
            loop26: while true {
                let v_cmp357: Bool = v_i_6 < v_n
                if v_cmp357 {
                    let v_mul360: Float = v_x_6 * v_B_3
                    let v_add361: Float = v_A_3 + v_mul360
                    v_div362 = v_add361 / v_D_3
                    let v_sub363: Float = v_div362 - v_offset
                    let v_idxprom364: Int64 = Int64(truncatingIfNeeded: v_i_6)
                    let v_arrayidx365: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom364), 4)))
                    let v_value473: Float = try load(v_arrayidx365, Float.self)
                    let v_cmp366: Bool = v_sub363 < v_value473
                    if v_cmp366 {
                        let v_sub369: Float = v_div362 - v_offset
                        let v_idxprom370: Int64 = Int64(truncatingIfNeeded: v_i_6)
                        let v_arrayidx371: Int64 = try displaced(v_noise, addOffset(0, scaled(Int64(v_idxprom370), 4)))
                        try store(v_arrayidx371, Float(v_sub369))
                    } else {
                    }
                    v_inc374 = v_i_6 &+ 1
                    v_add375 = v_x_6 + Float(bitPattern: 1065353216)
                    (v_i_6, v_x_6) = (v_inc374, v_add375)
                    continue loop26
                } else {
                    break loop26
                }
            }
        }
        return
    }

    func port_flag_lossless(_ v_limit: Int32, _ v_prepoint: Float, _ v_postpoint: Float, _ v_mdct: Int64, _ v_floor: Int64, _ v_flag: Int64, _ v_i: Int32, _ v_jn: Int32) throws -> Void {
        var v_inc: Int32 = 0
        var v_j_0: Int32 = 0
        v_j_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_j_0 < v_jn
            if v_cmp {
                let v_sub: Int32 = v_limit &- v_i
                let v_cmp1: Bool = v_j_0 >= v_sub
                let v_postpoint_prepoint: Float = v_cmp1 ? v_postpoint : v_prepoint
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value23: Float = try load(v_arrayidx, Float.self)
                let v_conv: Double = Double(v_value23)
                let v_value25: Double = try port_llvm_fabs_f64(v_conv)
                let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx3: Int64 = try displaced(v_floor, addOffset(0, scaled(Int64(v_idxprom2), 4)))
                let v_value29: Float = try load(v_arrayidx3, Float.self)
                let v_conv4: Double = Double(v_value29)
                let v_div: Double = v_value25 / v_conv4
                let v_conv5: Float = Float(v_div)
                let v_cmp6: Bool = v_conv5 < v_postpoint_prepoint
                if v_cmp6 {
                    let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx9: Int64 = try displaced(v_flag, addOffset(0, scaled(Int64(v_idxprom8), 4)))
                    try store(v_arrayidx9, Int32(0))
                } else {
                    let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx11: Int64 = try displaced(v_flag, addOffset(0, scaled(Int64(v_idxprom10), 4)))
                    try store(v_arrayidx11, Int32(1))
                }
                v_inc = v_j_0 &+ 1
                v_j_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_max_curve(_ v_c: Int64, _ v_c2: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < 56
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value14: Float = try load(v_arrayidx, Float.self)
                let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx2: Int64 = try displaced(v_c, addOffset(0, scaled(Int64(v_idxprom1), 4)))
                let v_value17: Float = try load(v_arrayidx2, Float.self)
                let v_cmp3: Bool = v_value14 > v_value17
                if v_cmp3 {
                    let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx5: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom4), 4)))
                    let v_value23: Float = try load(v_arrayidx5, Float.self)
                    let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx7: Int64 = try displaced(v_c, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                    try store(v_arrayidx7, Float(v_value23))
                } else {
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_max_seeds(_ v_p: Int64, _ v_seed: Int64, _ v_flr: Int64) throws -> Void {
        var v_add37: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc52: Int64 = 0
        var v_inc71: Int64 = 0
        var v_linpos_0: Int64 = 0
        var v_linpos_1: Int64 = 0
        var v_linpos_2: Int64 = 0
        var v_minV_0: Float = 0
        var v_minV_1: Float = 0
        var v_minV_2: Float = 0
        var v_pos_0: Int64 = 0
        var v_pos_1: Int64 = 0
        var v_sub15: Int64 = 0
        var v_sub2: Int64 = 0
        var v_value131: Float = 0
        var v_value37: Float = 0
        var v_value63: Float = 0
        var v_value93: Float = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_total_octave_lines: Int64 = try displaced(v_p, 76)
                let v_value4: Int32 = try load(v_total_octave_lines, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value4)
                let v_eighth_octave_lines: Int64 = try displaced(v_p, 72)
                let v_value7: Int32 = try load(v_eighth_octave_lines, Int32.self)
                try port_seed_chase(v_seed, v_value7, v_conv)
                let v_octave: Int64 = try displaced(v_p, 40)
                let v_value11: Int64 = try load(v_octave, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value11, 0)
                let v_value13: Int64 = try load(v_arrayidx, Int64.self)
                let v_firstoc: Int64 = try displaced(v_p, 56)
                let v_value15: Int64 = try load(v_firstoc, Int64.self)
                let v_sub: Int64 = v_value13 &- v_value15
                let v_shr: Int32 = v_value7 >> 1
                let v_conv1: Int64 = Int64(truncatingIfNeeded: v_shr)
                v_sub2 = v_sub &- v_conv1
                (v_pos_0, v_linpos_0) = (v_sub2, 0)
                block = 1
                continue
            case 1: // while.cond
                let v_add: Int64 = v_linpos_0 &+ 1
                let v_n3: Int64 = try displaced(v_p, 0)
                let v_value30: Int32 = try load(v_n3, Int32.self)
                let v_conv4: Int64 = Int64(truncatingIfNeeded: v_value30)
                let v_cmp: Bool = v_add < v_conv4
                if v_cmp {
                    block = 2
                    continue
                }
                block = 18
                continue
            case 2: // while.body
                let v_arrayidx6: Int64 = try displaced(v_seed, addOffset(0, scaled(Int64(v_pos_0), 4)))
                v_value37 = try load(v_arrayidx6, Float.self)
                let v_octave7: Int64 = try displaced(v_p, 40)
                let v_value39: Int64 = try load(v_octave7, Int64.self)
                let v_arrayidx8: Int64 = try displaced(v_value39, addOffset(0, scaled(Int64(v_linpos_0), 8)))
                let v_value41: Int64 = try load(v_arrayidx8, Int64.self)
                let v_octave9: Int64 = try displaced(v_p, 40)
                let v_value43: Int64 = try load(v_octave9, Int64.self)
                let v_add10: Int64 = v_linpos_0 &+ 1
                let v_arrayidx11: Int64 = try displaced(v_value43, addOffset(0, scaled(Int64(v_add10), 8)))
                let v_value46: Int64 = try load(v_arrayidx11, Int64.self)
                let v_add12: Int64 = v_value41 &+ v_value46
                let v_shr13: Int64 = v_add12 >> 1
                let v_firstoc14: Int64 = try displaced(v_p, 56)
                let v_value50: Int64 = try load(v_firstoc14, Int64.self)
                v_sub15 = v_shr13 &- v_value50
                let v_vi: Int64 = try displaced(v_p, 8)
                let v_value53: Int64 = try load(v_vi, Int64.self)
                let v_tone_abs_limit: Int64 = try displaced(v_value53, 32)
                let v_value55: Float = try load(v_tone_abs_limit, Float.self)
                let v_cmp16: Bool = v_value37 > v_value55
                if v_cmp16 {
                    block = 3
                    continue
                }
                v_minV_0 = v_value37
                block = 4
                continue
            case 3: // if.then
                let v_vi18: Int64 = try displaced(v_p, 8)
                let v_value61: Int64 = try load(v_vi18, Int64.self)
                let v_tone_abs_limit19: Int64 = try displaced(v_value61, 32)
                v_value63 = try load(v_tone_abs_limit19, Float.self)
                v_minV_0 = v_value63
                block = 4
                continue
            case 4: // if.end
                (v_pos_1, v_minV_1) = (v_pos_0, v_minV_0)
                block = 5
                continue
            case 5: // while.cond20
                let v_add21: Int64 = v_pos_1 &+ 1
                let v_cmp22: Bool = v_add21 <= v_sub15
                if v_cmp22 {
                    block = 6
                    continue
                }
                block = 11
                continue
            case 6: // while.body24
                v_inc = v_pos_1 &+ 1
                let v_arrayidx25: Int64 = try displaced(v_seed, addOffset(0, scaled(Int64(v_inc), 4)))
                let v_value78: Float = try load(v_arrayidx25, Float.self)
                let v_cmp26: Bool = v_value78 > Float(bitPattern: 3323739136)
                if v_cmp26 {
                    block = 7
                    continue
                }
                block = 8
                continue
            case 7: // land.lhs.true
                let v_arrayidx28: Int64 = try displaced(v_seed, addOffset(0, scaled(Int64(v_inc), 4)))
                let v_value84: Float = try load(v_arrayidx28, Float.self)
                let v_cmp29: Bool = v_value84 < v_minV_1
                let v_cmp31: Bool = v_minV_1 == Float(bitPattern: 3323739136)
                let v_or_cond: Bool = v_cmp29 || v_cmp31
                if v_or_cond {
                    block = 9
                    continue
                }
                v_minV_2 = v_minV_1
                block = 10
                continue
            case 8: // lor.lhs.false
                let v_cmp31_old: Bool = v_minV_1 == Float(bitPattern: 3323739136)
                if v_cmp31_old {
                    block = 9
                    continue
                }
                v_minV_2 = v_minV_1
                block = 10
                continue
            case 9: // if.then33
                let v_arrayidx34: Int64 = try displaced(v_seed, addOffset(0, scaled(Int64(v_inc), 4)))
                v_value93 = try load(v_arrayidx34, Float.self)
                v_minV_2 = v_value93
                block = 10
                continue
            case 10: // if.end35
                (v_pos_1, v_minV_1) = (v_inc, v_minV_2)
                block = 5
                continue
            case 11: // while.end
                let v_firstoc36: Int64 = try displaced(v_p, 56)
                let v_value97: Int64 = try load(v_firstoc36, Int64.self)
                v_add37 = v_pos_1 &+ v_value97
                v_linpos_1 = v_linpos_0
                block = 12
                continue
            case 12: // for.cond
                let v_n38: Int64 = try displaced(v_p, 0)
                let v_value104: Int32 = try load(v_n38, Int32.self)
                let v_conv39: Int64 = Int64(truncatingIfNeeded: v_value104)
                let v_cmp40: Bool = v_linpos_1 < v_conv39
                if v_cmp40 {
                    block = 13
                    continue
                }
                block = 17
                continue
            case 13: // land.rhs
                let v_octave42: Int64 = try displaced(v_p, 40)
                let v_value110: Int64 = try load(v_octave42, Int64.self)
                let v_arrayidx43: Int64 = try displaced(v_value110, addOffset(0, scaled(Int64(v_linpos_1), 8)))
                let v_value112: Int64 = try load(v_arrayidx43, Int64.self)
                let v_cmp44: Bool = v_value112 <= v_add37
                if v_cmp44 {
                    block = 14
                    continue
                }
                block = 17
                continue
            case 14: // for.body
                let v_arrayidx46: Int64 = try displaced(v_flr, addOffset(0, scaled(Int64(v_linpos_1), 4)))
                let v_value117: Float = try load(v_arrayidx46, Float.self)
                let v_cmp47: Bool = v_value117 < v_minV_1
                if v_cmp47 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then49
                let v_arrayidx50: Int64 = try displaced(v_flr, addOffset(0, scaled(Int64(v_linpos_1), 4)))
                try store(v_arrayidx50, Float(v_minV_1))
                block = 16
                continue
            case 16: // for.inc
                v_inc52 = v_linpos_1 &+ 1
                v_linpos_1 = v_inc52
                block = 12
                continue
            case 17: // for.end
                (v_pos_0, v_linpos_0) = (v_pos_1, v_linpos_1)
                block = 1
                continue
            case 18: // while.end53
                let v_total_octave_lines55: Int64 = try displaced(v_p, 76)
                let v_value127: Int32 = try load(v_total_octave_lines55, Int32.self)
                let v_sub56: Int32 = v_value127 &- 1
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_sub56)
                let v_arrayidx57: Int64 = try displaced(v_seed, addOffset(0, scaled(Int64(v_idxprom), 4)))
                v_value131 = try load(v_arrayidx57, Float.self)
                v_linpos_2 = v_linpos_0
                block = 19
                continue
            case 19: // for.cond58
                let v_n59: Int64 = try displaced(v_p, 0)
                let v_value138: Int32 = try load(v_n59, Int32.self)
                let v_conv60: Int64 = Int64(truncatingIfNeeded: v_value138)
                let v_cmp61: Bool = v_linpos_2 < v_conv60
                if v_cmp61 {
                    block = 20
                    continue
                }
                block = 23
                continue
            case 20: // for.body63
                let v_arrayidx64: Int64 = try displaced(v_flr, addOffset(0, scaled(Int64(v_linpos_2), 4)))
                let v_value145: Float = try load(v_arrayidx64, Float.self)
                let v_cmp65: Bool = v_value145 < v_value131
                if v_cmp65 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // if.then67
                let v_arrayidx68: Int64 = try displaced(v_flr, addOffset(0, scaled(Int64(v_linpos_2), 4)))
                try store(v_arrayidx68, Float(v_value131))
                block = 22
                continue
            case 22: // for.inc70
                v_inc71 = v_linpos_2 &+ 1
                v_linpos_2 = v_inc71
                block = 19
                continue
            case 23: // for.end72
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_min_curve(_ v_c: Int64, _ v_c2: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < 56
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value14: Float = try load(v_arrayidx, Float.self)
                let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx2: Int64 = try displaced(v_c, addOffset(0, scaled(Int64(v_idxprom1), 4)))
                let v_value17: Float = try load(v_arrayidx2, Float.self)
                let v_cmp3: Bool = v_value14 < v_value17
                if v_cmp3 {
                    let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx5: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom4), 4)))
                    let v_value23: Float = try load(v_arrayidx5, Float.self)
                    let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx7: Int64 = try displaced(v_c, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                    try store(v_arrayidx7, Float(v_value23))
                } else {
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_noise_normalize(_ v_p: Int64, _ v_limit: Int32, _ v_r: Int64, _ v_q: Int64, _ v_f: Int64, _ v_flags: Int64, _ v_acc: Float, _ v_i: Int32, _ v_n: Int32, _ v_out: Int64) throws -> Float {
        var v_acc_addr_0: Float = 0
        var v_acc_addr_2: Float = 0
        var v_acc_addr_3: Float = 0
        var v_acc_addr_4: Float = 0
        var v_acc_addr_5: Float = 0
        var v_add: Float = 0
        var v_cond: Int32 = 0
        var v_conv99: Int32 = 0
        var v_count_0: Int32 = 0
        var v_count_2: Int32 = 0
        var v_div: Float = 0
        var v_div43: Float = 0
        var v_inc: Int32 = 0
        var v_inc122: Int32 = 0
        var v_inc52: Int32 = 0
        var v_inc88: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_sub: Int32 = 0
        var v_sub110: Float = 0
        var v_value11: Int64 = 0
        var v_value14: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vi1: Int64 = try displaced(v_p, 8)
                v_value11 = try load(v_vi1, Int64.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_mul: Int64 = v_conv &* 8
                v_value14 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value14)
                let v_normal_p: Int64 = try displaced(v_value11, 500)
                let v_value16: Int32 = try load(v_normal_p, Int32.self)
                let v_tobool: Bool = v_value16 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_cond = v_n
                block = 2
                continue
            case 1: // cond.true
                let v_normal_start: Int64 = try displaced(v_value11, 504)
                let v_value23: Int32 = try load(v_normal_start, Int32.self)
                v_sub = v_value23 &- v_i
                v_cond = v_sub
                block = 2
                continue
            case 2: // cond.end
                let v_cmp: Bool = v_cond > v_n
                v_spec_select = v_cmp ? v_n : v_cond
                v_j_0 = 0
                block = 3
                continue
            case 3: // for.cond
                let v_cmp3: Bool = v_j_0 < v_spec_select
                if v_cmp3 {
                    block = 4
                    continue
                }
                (v_count_0, v_j_1, v_acc_addr_0) = (0, v_j_0, Float(bitPattern: 0))
                block = 10
                continue
            case 4: // for.body
                let v_tobool5: Bool = v_flags != 0
                if v_tobool5 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // lor.lhs.false
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_flags, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value44: Int32 = try load(v_arrayidx, Int32.self)
                let v_tobool6: Bool = v_value44 != 0
                if v_tobool6 {
                    block = 9
                    continue
                }
                block = 6
                continue
            case 6: // if.then7
                let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx9: Int64 = try displaced(v_q, addOffset(0, scaled(Int64(v_idxprom8), 4)))
                let v_value49: Float = try load(v_arrayidx9, Float.self)
                let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx11: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_idxprom10), 4)))
                let v_value52: Float = try load(v_arrayidx11, Float.self)
                v_div = v_value49 / v_value52
                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx13: Int64 = try displaced(v_r, addOffset(0, scaled(Int64(v_idxprom12), 4)))
                let v_value56: Float = try load(v_arrayidx13, Float.self)
                let v_cmp14: Bool = v_value56 < Float(bitPattern: 0)
                if v_cmp14 {
                    block = 7
                    continue
                }
                block = 8
                continue
            case 7: // if.then16
                let v_conv17: Double = Double(v_div)
                let v_call: Double = try port_sqrt(v_conv17)
                let v_value64: Double = try port_llvm_rint_f64(v_call)
                let v_fneg: Double = -(v_value64)
                let v_conv18: Int32 = truncateInteger(v_fneg, Int32.self)
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx20: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom19), 4)))
                try store(v_arrayidx20, Int32(v_conv18))
                block = 9
                continue
            case 8: // if.else
                let v_conv21: Double = Double(v_div)
                let v_call22: Double = try port_sqrt(v_conv21)
                let v_value74: Double = try port_llvm_rint_f64(v_call22)
                let v_conv23: Int32 = truncateInteger(v_value74, Int32.self)
                let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx25: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom24), 4)))
                try store(v_arrayidx25, Int32(v_conv23))
                block = 9
                continue
            case 9: // for.inc
                v_inc = v_j_0 &+ 1
                v_j_0 = v_inc
                block = 3
                continue
            case 10: // for.cond28
                let v_cmp29: Bool = v_j_1 < v_n
                if v_cmp29 {
                    block = 11
                    continue
                }
                block = 21
                continue
            case 11: // for.body31
                let v_tobool32: Bool = v_flags != 0
                if v_tobool32 {
                    block = 12
                    continue
                }
                block = 13
                continue
            case 12: // lor.lhs.false33
                let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx35: Int64 = try displaced(v_flags, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                let v_value98: Int32 = try load(v_arrayidx35, Int32.self)
                let v_tobool36: Bool = v_value98 != 0
                if v_tobool36 {
                    (v_count_2, v_acc_addr_2) = (v_count_0, v_acc_addr_0)
                    block = 20
                    continue
                }
                block = 13
                continue
            case 13: // if.then37
                let v_idxprom39: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx40: Int64 = try displaced(v_q, addOffset(0, scaled(Int64(v_idxprom39), 4)))
                let v_value103: Float = try load(v_arrayidx40, Float.self)
                let v_idxprom41: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx42: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_idxprom41), 4)))
                let v_value106: Float = try load(v_arrayidx42, Float.self)
                v_div43 = v_value103 / v_value106
                let v_cmp44: Bool = v_div43 < Float(bitPattern: 1048576000)
                if v_cmp44 {
                    block = 14
                    continue
                }
                block = 16
                continue
            case 14: // land.lhs.true
                let v_tobool46: Bool = v_flags == 0
                let v_sub48: Int32 = v_limit &- v_i
                let v_cmp49: Bool = v_j_1 >= v_sub48
                let v_or_cond: Bool = v_tobool46 ? true : v_cmp49
                if v_or_cond {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then51
                v_add = v_acc_addr_0 + v_div43
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_add_ptr: Int64 = try displaced(v_q, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                v_inc52 = v_count_0 &+ 1
                let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_count_0)
                let v_arrayidx54: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom53), 8)))
                try store(v_arrayidx54, Int64(v_add_ptr))
                (v_count_2, v_acc_addr_2) = (v_inc52, v_add)
                block = 20
                continue
            case 16: // if.else55
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx57: Int64 = try displaced(v_r, addOffset(0, scaled(Int64(v_idxprom56), 4)))
                let v_value128: Float = try load(v_arrayidx57, Float.self)
                let v_cmp58: Bool = v_value128 < Float(bitPattern: 0)
                if v_cmp58 {
                    block = 17
                    continue
                }
                block = 18
                continue
            case 17: // if.then60
                let v_conv61: Double = Double(v_div43)
                let v_call62: Double = try port_sqrt(v_conv61)
                let v_value135: Double = try port_llvm_rint_f64(v_call62)
                let v_fneg63: Double = -(v_value135)
                let v_conv64: Int32 = truncateInteger(v_fneg63, Int32.self)
                let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx66: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                try store(v_arrayidx66, Int32(v_conv64))
                block = 19
                continue
            case 18: // if.else67
                let v_conv68: Double = Double(v_div43)
                let v_call69: Double = try port_sqrt(v_conv68)
                let v_value145: Double = try port_llvm_rint_f64(v_call69)
                let v_conv70: Int32 = truncateInteger(v_value145, Int32.self)
                let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx72: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom71), 4)))
                try store(v_arrayidx72, Int32(v_conv70))
                block = 19
                continue
            case 19: // if.end73
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx75: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                let v_value153: Int32 = try load(v_arrayidx75, Int32.self)
                let v_idxprom76: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx77: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom76), 4)))
                let v_value156: Int32 = try load(v_arrayidx77, Int32.self)
                let v_mul78: Int32 = v_value153 &* v_value156
                let v_conv79: Float = Float(v_mul78)
                let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx81: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                let v_value161: Float = try load(v_arrayidx81, Float.self)
                let v_mul82: Float = v_conv79 * v_value161
                let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx84: Int64 = try displaced(v_q, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                try store(v_arrayidx84, Float(v_mul82))
                (v_count_2, v_acc_addr_2) = (v_count_0, v_acc_addr_0)
                block = 20
                continue
            case 20: // for.inc87
                v_inc88 = v_j_1 &+ 1
                (v_count_0, v_j_1, v_acc_addr_0) = (v_count_2, v_inc88, v_acc_addr_2)
                block = 10
                continue
            case 21: // for.end89
                let v_tobool90: Bool = v_count_0 != 0
                if v_tobool90 {
                    block = 22
                    continue
                }
                v_acc_addr_5 = v_acc_addr_0
                block = 28
                continue
            case 22: // if.then91
                let v_conv92: Int64 = Int64(truncatingIfNeeded: v_count_0)
                try sortAmplitudePointers(v_value14, v_conv92)
                (v_j_2, v_acc_addr_3) = (0, v_acc_addr_0)
                block = 23
                continue
            case 23: // for.cond93
                let v_cmp94: Bool = v_j_2 < v_count_0
                if v_cmp94 {
                    block = 24
                    continue
                }
                v_acc_addr_5 = v_acc_addr_3
                block = 28
                continue
            case 24: // for.body96
                let v_idxprom97: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx98: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idxprom97), 8)))
                let v_value188: Int64 = try load(v_arrayidx98, Int64.self)
                let v_sub_ptr_lhs_cast: Int64 = Int64(truncatingIfNeeded: v_value188)
                let v_sub_ptr_rhs_cast: Int64 = Int64(truncatingIfNeeded: v_q)
                let v_sub_ptr_sub: Int64 = v_sub_ptr_lhs_cast &- v_sub_ptr_rhs_cast
                let v_sub_ptr_div: Int64 = try signedDivision(v_sub_ptr_sub, 4, remainder: false)
                v_conv99 = Int32(truncatingIfNeeded: v_sub_ptr_div)
                let v_conv100: Double = Double(v_acc_addr_3)
                let v_normal_thresh: Int64 = try displaced(v_value11, 512)
                let v_value196: Double = try load(v_normal_thresh, Double.self)
                let v_cmp101: Bool = v_conv100 >= v_value196
                if v_cmp101 {
                    block = 25
                    continue
                }
                block = 26
                continue
            case 25: // if.then103
                let v_idxprom104: Int64 = Int64(truncatingIfNeeded: v_conv99)
                let v_arrayidx105: Int64 = try displaced(v_r, addOffset(0, scaled(Int64(v_idxprom104), 4)))
                let v_value203: Float = try load(v_arrayidx105, Float.self)
                let v_call106: Float = try port_unitnorm(v_value203)
                let v_conv107: Int32 = truncateInteger(v_call106, Int32.self)
                let v_idxprom108: Int64 = Int64(truncatingIfNeeded: v_conv99)
                let v_arrayidx109: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom108), 4)))
                try store(v_arrayidx109, Int32(v_conv107))
                v_sub110 = v_acc_addr_3 - Float(bitPattern: 1065353216)
                let v_idxprom111: Int64 = Int64(truncatingIfNeeded: v_conv99)
                let v_arrayidx112: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_idxprom111), 4)))
                let v_value213: Float = try load(v_arrayidx112, Float.self)
                let v_idxprom113: Int64 = Int64(truncatingIfNeeded: v_conv99)
                let v_arrayidx114: Int64 = try displaced(v_q, addOffset(0, scaled(Int64(v_idxprom113), 4)))
                try store(v_arrayidx114, Float(v_value213))
                v_acc_addr_4 = v_sub110
                block = 27
                continue
            case 26: // if.else115
                let v_idxprom116: Int64 = Int64(truncatingIfNeeded: v_conv99)
                let v_arrayidx117: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom116), 4)))
                try store(v_arrayidx117, Int32(0))
                let v_idxprom118: Int64 = Int64(truncatingIfNeeded: v_conv99)
                let v_arrayidx119: Int64 = try displaced(v_q, addOffset(0, scaled(Int64(v_idxprom118), 4)))
                try store(v_arrayidx119, Float(Float(bitPattern: 0)))
                v_acc_addr_4 = v_acc_addr_3
                block = 27
                continue
            case 27: // for.inc121
                v_inc122 = v_j_2 &+ 1
                (v_j_2, v_acc_addr_3) = (v_inc122, v_acc_addr_4)
                block = 23
                continue
            case 28: // if.end124
                return v_acc_addr_5
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_seed_chase(_ v_seeds: Int64, _ v_linesper: Int32, _ v_n: Int64) throws -> Void {
        var v_add62: Int64 = 0
        var v_dec: Int64 = 0
        var v_endpos_0: Int64 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc11: Int64 = 0
        var v_inc38: Int64 = 0
        var v_inc41: Int64 = 0
        var v_inc75: Int64 = 0
        var v_inc78: Int64 = 0
        var v_pos_0: Int64 = 0
        var v_pos_1: Int64 = 0
        var v_spec_select: Int64 = 0
        var v_stack_0: Int64 = 0
        var v_stack_1: Int64 = 0
        var v_stack_3: Int64 = 0
        var v_value112: Int64 = 0
        var v_value4: Int64 = 0
        var v_value6: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_mul: Int64 = v_n &* 8
                v_value4 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value4)
                let v_mul1: Int64 = v_n &* 4
                v_value6 = try allocate(scaled(Int64(v_mul1), 1))
                stack.append(v_value6)
                (v_stack_0, v_i_0) = (0, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_i_0 < v_n
                if v_cmp {
                    block = 2
                    continue
                }
                (v_pos_0, v_i_1) = (0, 0)
                block = 12
                continue
            case 2: // for.body
                let v_cmp2: Bool = v_stack_0 < 2
                if v_cmp2 {
                    block = 3
                    continue
                }
                v_stack_1 = v_stack_0
                block = 4
                continue
            case 3: // if.then
                let v_arrayidx: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_stack_0), 8)))
                try store(v_arrayidx, Int64(v_i_0))
                let v_arrayidx3: Int64 = try displaced(v_seeds, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value26: Float = try load(v_arrayidx3, Float.self)
                v_inc = v_stack_0 &+ 1
                let v_arrayidx4: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_stack_0), 4)))
                try store(v_arrayidx4, Float(v_value26))
                v_stack_3 = v_inc
                block = 11
                continue
            case 4: // while.body
                let v_arrayidx5: Int64 = try displaced(v_seeds, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value35: Float = try load(v_arrayidx5, Float.self)
                let v_sub: Int64 = v_stack_1 &- 1
                let v_arrayidx6: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_sub), 4)))
                let v_value38: Float = try load(v_arrayidx6, Float.self)
                let v_cmp7: Bool = v_value35 < v_value38
                if v_cmp7 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // if.then8
                let v_arrayidx9: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_stack_1), 8)))
                try store(v_arrayidx9, Int64(v_i_0))
                let v_arrayidx10: Int64 = try displaced(v_seeds, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value46: Float = try load(v_arrayidx10, Float.self)
                v_inc11 = v_stack_1 &+ 1
                let v_arrayidx12: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_stack_1), 4)))
                try store(v_arrayidx12, Float(v_value46))
                v_stack_3 = v_inc11
                block = 11
                continue
            case 6: // if.else13
                let v_sub14: Int64 = v_stack_1 &- 1
                let v_arrayidx15: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_sub14), 8)))
                let v_value53: Int64 = try load(v_arrayidx15, Int64.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_linesper)
                let v_add: Int64 = v_value53 &+ v_conv
                let v_cmp16: Bool = v_i_0 < v_add
                let v_cmp19: Bool = v_stack_1 > 1
                let v_or_cond: Bool = v_cmp16 && v_cmp19
                if v_or_cond {
                    block = 7
                    continue
                }
                block = 10
                continue
            case 7: // land.lhs.true
                let v_sub21: Int64 = v_stack_1 &- 1
                let v_arrayidx22: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_sub21), 4)))
                let v_value64: Float = try load(v_arrayidx22, Float.self)
                let v_sub23: Int64 = v_stack_1 &- 2
                let v_arrayidx24: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_sub23), 4)))
                let v_value67: Float = try load(v_arrayidx24, Float.self)
                let v_cmp25: Bool = v_value64 <= v_value67
                if v_cmp25 {
                    block = 8
                    continue
                }
                block = 10
                continue
            case 8: // land.lhs.true27
                let v_sub28: Int64 = v_stack_1 &- 2
                let v_arrayidx29: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_sub28), 8)))
                let v_value73: Int64 = try load(v_arrayidx29, Int64.self)
                let v_conv30: Int64 = Int64(truncatingIfNeeded: v_linesper)
                let v_add31: Int64 = v_value73 &+ v_conv30
                let v_cmp32: Bool = v_i_0 < v_add31
                if v_cmp32 {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then34
                v_dec = v_stack_1 &+ -1
                v_stack_1 = v_dec
                block = 4
                continue
            case 10: // if.end35
                let v_arrayidx36: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_stack_1), 8)))
                try store(v_arrayidx36, Int64(v_i_0))
                let v_arrayidx37: Int64 = try displaced(v_seeds, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value82: Float = try load(v_arrayidx37, Float.self)
                v_inc38 = v_stack_1 &+ 1
                let v_arrayidx39: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_stack_1), 4)))
                try store(v_arrayidx39, Float(v_value82))
                v_stack_3 = v_inc38
                block = 11
                continue
            case 11: // for.inc
                v_inc41 = v_i_0 &+ 1
                (v_stack_0, v_i_0) = (v_stack_3, v_inc41)
                block = 1
                continue
            case 12: // for.cond42
                let v_cmp43: Bool = v_i_1 < v_stack_0
                if v_cmp43 {
                    block = 13
                    continue
                }
                block = 21
                continue
            case 13: // for.body45
                let v_sub46: Int64 = v_stack_0 &- 1
                let v_cmp47: Bool = v_i_1 < v_sub46
                if v_cmp47 {
                    block = 14
                    continue
                }
                block = 16
                continue
            case 14: // land.lhs.true49
                let v_add50: Int64 = v_i_1 &+ 1
                let v_arrayidx51: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_add50), 4)))
                let v_value104: Float = try load(v_arrayidx51, Float.self)
                let v_arrayidx52: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value106: Float = try load(v_arrayidx52, Float.self)
                let v_cmp53: Bool = v_value104 > v_value106
                if v_cmp53 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then55
                let v_add56: Int64 = v_i_1 &+ 1
                let v_arrayidx57: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_add56), 8)))
                v_value112 = try load(v_arrayidx57, Int64.self)
                v_endpos_0 = v_value112
                block = 17
                continue
            case 16: // if.else58
                let v_arrayidx59: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_i_1), 8)))
                let v_value116: Int64 = try load(v_arrayidx59, Int64.self)
                let v_conv60: Int64 = Int64(truncatingIfNeeded: v_linesper)
                let v_add61: Int64 = v_value116 &+ v_conv60
                v_add62 = v_add61 &+ 1
                v_endpos_0 = v_add62
                block = 17
                continue
            case 17: // if.end63
                let v_cmp64: Bool = v_endpos_0 > v_n
                v_spec_select = v_cmp64 ? v_n : v_endpos_0
                v_pos_1 = v_pos_0
                block = 18
                continue
            case 18: // for.cond68
                let v_cmp69: Bool = v_pos_1 < v_spec_select
                if v_cmp69 {
                    block = 19
                    continue
                }
                block = 20
                continue
            case 19: // for.body71
                let v_arrayidx72: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value131: Float = try load(v_arrayidx72, Float.self)
                let v_arrayidx73: Int64 = try displaced(v_seeds, addOffset(0, scaled(Int64(v_pos_1), 4)))
                try store(v_arrayidx73, Float(v_value131))
                v_inc75 = v_pos_1 &+ 1
                v_pos_1 = v_inc75
                block = 18
                continue
            case 20: // for.inc77
                v_inc78 = v_i_1 &+ 1
                (v_pos_0, v_i_1) = (v_pos_1, v_inc78)
                block = 12
                continue
            case 21: // for.end79
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_seed_curve(_ v_seed: Int64, _ v_curves: Int64, _ v_amp: Float, _ v_oc: Int32, _ v_n: Int32, _ v_linesper: Int32, _ v_dBoffset: Float) throws -> Void {
        var v_add_ptr: Int64 = 0
        var v_add28: Float = 0
        var v_add37: Int32 = 0
        var v_conv10: Int32 = 0
        var v_conv19: Int32 = 0
        var v_conv21: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_seedptr_0: Int32 = 0
        let v_add: Float = v_amp + v_dBoffset
        let v_conv: Double = Double(v_add)
        let v_sub: Double = v_conv - Double(bitPattern: 4629137466983448576)
        let v_mul: Double = v_sub * Double(bitPattern: 4591870180174331904)
        let v_conv1: Int32 = truncateInteger(v_mul, Int32.self)
        let v_cmp: Bool = v_conv1 < 0
        let v__conv1: Int32 = v_cmp ? 0 : v_conv1
        let v_cmp3: Bool = v__conv1 > 7
        let v_cond8: Int32 = v_cmp3 ? 7 : v__conv1
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_cond8)
        let v_arrayidx: Int64 = try displaced(v_curves, addOffset(0, scaled(Int64(v_idxprom), 8)))
        let v_value18: Int64 = try load(v_arrayidx, Int64.self)
        v_add_ptr = try displaced(v_value18, 8)
        let v_arrayidx9: Int64 = try displaced(v_value18, 4)
        let v_value21: Float = try load(v_arrayidx9, Float.self)
        v_conv10 = truncateInteger(v_value21, Int32.self)
        let v_conv11: Float = Float(v_oc)
        let v_arrayidx12: Int64 = try displaced(v_value18, 0)
        let v_value25: Float = try load(v_arrayidx12, Float.self)
        let v_sub13: Float = v_value25 - Float(bitPattern: 1098907648)
        let v_conv14: Float = Float(v_linesper)
        let v_mul15: Float = v_sub13 * v_conv14
        let v_add16: Float = v_conv11 + v_mul15
        let v_shr: Int32 = v_linesper >> 1
        let v_conv17: Float = Float(v_shr)
        let v_sub18: Float = v_add16 - v_conv17
        v_conv19 = truncateInteger(v_sub18, Int32.self)
        let v_arrayidx20: Int64 = try displaced(v_value18, 0)
        let v_value35: Float = try load(v_arrayidx20, Float.self)
        v_conv21 = truncateInteger(v_value35, Int32.self)
        (v_seedptr_0, v_i_0) = (v_conv19, v_conv21)
        loop1: while true {
            let v_cmp22: Bool = v_i_0 < v_conv10
            if v_cmp22 {
                let v_cmp24: Bool = v_seedptr_0 > 0
                if v_cmp24 {
                    let v_idxprom26: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx27: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom26), 4)))
                    let v_value55: Float = try load(v_arrayidx27, Float.self)
                    v_add28 = v_amp + v_value55
                    let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_seedptr_0)
                    let v_arrayidx30: Int64 = try displaced(v_seed, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                    let v_value59: Float = try load(v_arrayidx30, Float.self)
                    let v_cmp31: Bool = v_value59 < v_add28
                    if v_cmp31 {
                        let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_seedptr_0)
                        let v_arrayidx35: Int64 = try displaced(v_seed, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                        try store(v_arrayidx35, Float(v_add28))
                    } else {
                    }
                } else {
                }
                v_add37 = v_seedptr_0 &+ v_linesper
                let v_cmp38: Bool = v_add37 >= v_n
                if v_cmp38 {
                    break loop1
                } else {
                    v_inc = v_i_0 &+ 1
                    (v_seedptr_0, v_i_0) = (v_add37, v_inc)
                    continue loop1
                }
            } else {
                break loop1
            }
        }
        return
    }

    func port_seed_loop(_ v_p: Int64, _ v_curves: Int64, _ v_f: Int64, _ v_flr: Int64, _ v_seed: Int64, _ v_specmax: Float) throws -> Void {
        var v_conv: Int64 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc35: Int64 = 0
        var v_max_0: Float = 0
        var v_max_1: Float = 0
        var v_sub: Float = 0
        var v_value25: Float = 0
        var v_value29: Int64 = 0
        var v_value56: Float = 0
        let v_vi1: Int64 = try displaced(v_p, 8)
        let v_value7: Int64 = try load(v_vi1, Int64.self)
        let v_n2: Int64 = try displaced(v_p, 0)
        let v_value9: Int32 = try load(v_n2, Int32.self)
        v_conv = Int64(truncatingIfNeeded: v_value9)
        let v_max_curve_dB: Int64 = try displaced(v_value7, 496)
        let v_value12: Float = try load(v_max_curve_dB, Float.self)
        v_sub = v_value12 - v_specmax
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_conv
            if v_cmp {
                let v_arrayidx: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_i_0), 4)))
                v_value25 = try load(v_arrayidx, Float.self)
                let v_octave: Int64 = try displaced(v_p, 40)
                let v_value27: Int64 = try load(v_octave, Int64.self)
                let v_arrayidx4: Int64 = try displaced(v_value27, addOffset(0, scaled(Int64(v_i_0), 8)))
                v_value29 = try load(v_arrayidx4, Int64.self)
                (v_i_1, v_max_0) = (v_i_0, v_value25)
                loop3: while true {
                    let v_add: Int64 = v_i_1 &+ 1
                    let v_cmp5: Bool = v_add < v_conv
                    if v_cmp5 {
                        let v_octave7: Int64 = try displaced(v_p, 40)
                        let v_value43: Int64 = try load(v_octave7, Int64.self)
                        let v_add8: Int64 = v_i_1 &+ 1
                        let v_arrayidx9: Int64 = try displaced(v_value43, addOffset(0, scaled(Int64(v_add8), 8)))
                        let v_value46: Int64 = try load(v_arrayidx9, Int64.self)
                        let v_cmp10: Bool = v_value46 == v_value29
                        if v_cmp10 {
                            v_inc = v_i_1 &+ 1
                            let v_arrayidx12: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_inc), 4)))
                            let v_value51: Float = try load(v_arrayidx12, Float.self)
                            let v_cmp13: Bool = v_value51 > v_max_0
                            if v_cmp13 {
                                let v_arrayidx15: Int64 = try displaced(v_f, addOffset(0, scaled(Int64(v_inc), 4)))
                                v_value56 = try load(v_arrayidx15, Float.self)
                                v_max_1 = v_value56
                            } else {
                                v_max_1 = v_max_0
                            }
                            (v_i_1, v_max_0) = (v_inc, v_max_1)
                            continue loop3
                        } else {
                            break loop3
                        }
                    } else {
                        break loop3
                    }
                }
                let v_add16: Float = v_max_0 + Float(bitPattern: 1086324736)
                let v_arrayidx17: Int64 = try displaced(v_flr, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value61: Float = try load(v_arrayidx17, Float.self)
                let v_cmp18: Bool = v_add16 > v_value61
                if v_cmp18 {
                    let v_shiftoc: Int64 = try displaced(v_p, 64)
                    let v_value66: Int64 = try load(v_shiftoc, Int64.self)
                    let v_shr: Int64 = v_value29 >> v_value66
                    let v_cmp21: Bool = v_shr >= 17
                    let v_spec_select: Int64 = v_cmp21 ? 16 : v_shr
                    let v_cmp25: Bool = v_spec_select < 0
                    let v_oc_1: Int64 = v_cmp25 ? 0 : v_spec_select
                    let v_arrayidx29: Int64 = try displaced(v_curves, addOffset(0, scaled(Int64(v_oc_1), 8)))
                    let v_value73: Int64 = try load(v_arrayidx29, Int64.self)
                    let v_octave30: Int64 = try displaced(v_p, 40)
                    let v_value75: Int64 = try load(v_octave30, Int64.self)
                    let v_arrayidx31: Int64 = try displaced(v_value75, addOffset(0, scaled(Int64(v_i_1), 8)))
                    let v_value77: Int64 = try load(v_arrayidx31, Int64.self)
                    let v_firstoc: Int64 = try displaced(v_p, 56)
                    let v_value79: Int64 = try load(v_firstoc, Int64.self)
                    let v_sub32: Int64 = v_value77 &- v_value79
                    let v_conv33: Int32 = Int32(truncatingIfNeeded: v_sub32)
                    let v_total_octave_lines: Int64 = try displaced(v_p, 76)
                    let v_value83: Int32 = try load(v_total_octave_lines, Int32.self)
                    let v_eighth_octave_lines: Int64 = try displaced(v_p, 72)
                    let v_value85: Int32 = try load(v_eighth_octave_lines, Int32.self)
                    try port_seed_curve(v_seed, v_value73, v_max_0, v_conv33, v_value83, v_value85, v_sub)
                } else {
                }
                v_inc35 = v_i_1 &+ 1
                v_i_0 = v_inc35
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_setup_tone_curves(_ v_curveatt_dB: Int64, _ v_binHz: Float, _ v_n: Int32, _ v_center_boost: Float, _ v_center_decay_rate: Float) throws -> Int64 {
        var v_add355: Int32 = 0
        var v_ath: Int64 = 0
        var v_athc: Int64 = 0
        var v_call: Int64 = 0
        var v_conv483: Int32 = 0
        var v_dec: Int32 = 0
        var v_hi_bin_1: Int32 = 0
        var v_hi_bin373_1: Int32 = 0
        var v_hi_curve_0: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc101: Int32 = 0
        var v_inc104: Int32 = 0
        var v_inc148: Int32 = 0
        var v_inc170: Int32 = 0
        var v_inc173: Int32 = 0
        var v_inc235: Int32 = 0
        var v_inc31: Int32 = 0
        var v_inc317: Int32 = 0
        var v_inc320: Int32 = 0
        var v_inc345: Int32 = 0
        var v_inc348: Int32 = 0
        var v_inc436: Int32 = 0
        var v_inc439: Int32 = 0
        var v_inc464: Int32 = 0
        var v_inc49: Int32 = 0
        var v_inc518: Int32 = 0
        var v_inc536: Int32 = 0
        var v_inc568: Int32 = 0
        var v_inc571: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_10: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_j_4: Int32 = 0
        var v_j_5: Int32 = 0
        var v_j_6: Int32 = 0
        var v_j_7: Int32 = 0
        var v_j_8: Int32 = 0
        var v_j_9: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_l_0: Int32 = 0
        var v_l_1: Int32 = 0
        var v_l_2: Int32 = 0
        var v_l_3: Int32 = 0
        var v_l354_0: Int32 = 0
        var v_l354_1: Int32 = 0
        var v_l354_2: Int32 = 0
        var v_l354_3: Int32 = 0
        var v_lo_curve_1: Int32 = 0
        var v_m_0: Int32 = 0
        var v_min_0: Float = 0
        var v_min_2: Float = 0
        var v_min_3: Float = 0
        var v_mul2: Int32 = 0
        var v_value10: Int64 = 0
        var v_value62: Float = 0
        var v_workc: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_ath = try allocate(scaled(Int64(1), 224))
        stack.append(v_ath)
        v_workc = try allocate(scaled(Int64(1), 30464))
        stack.append(v_workc)
        v_athc = try allocate(scaled(Int64(1), 1792))
        stack.append(v_athc)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_n)
        let v_mul: Int64 = v_conv &* 4
        v_value10 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value10)
        v_call = try port_malloc(136)
        let v_arraydecay: Int64 = try displaced(v_workc, 0)
        try port_llvm_memset_p0_i64(v_arraydecay, 0, 30464, false)
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < 17
            if v_cmp {
                v_mul2 = v_i_0 &* 4
                v_j_0 = 0
                loop3: while true {
                    let v_cmp4: Bool = v_j_0 < 56
                    if v_cmp4 {
                        (v_k_0, v_min_0) = (0, Float(bitPattern: 1148829696))
                        loop4: while true {
                            let v_cmp8: Bool = v_k_0 < 4
                            if v_cmp8 {
                                let v_add: Int32 = v_j_0 &+ v_k_0
                                let v_add11: Int32 = v_add &+ v_mul2
                                let v_cmp12: Bool = v_add11 < 88
                                if v_cmp12 {
                                    let v_add14: Int32 = v_j_0 &+ v_k_0
                                    let v_add15: Int32 = v_add14 &+ v_mul2
                                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add15)
                                    let v_arrayidx: Int64 = try displaced((tableBase + 1120), addOffset(0, scaled(Int64(v_idxprom), 4)))
                                    let v_value54: Float = try load(v_arrayidx, Float.self)
                                    let v_cmp16: Bool = v_min_0 > v_value54
                                    if v_cmp16 {
                                        let v_add19: Int32 = v_j_0 &+ v_k_0
                                        let v_add20: Int32 = v_add19 &+ v_mul2
                                        let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_add20)
                                        let v_arrayidx22: Int64 = try displaced((tableBase + 1120), addOffset(0, scaled(Int64(v_idxprom21), 4)))
                                        v_value62 = try load(v_arrayidx22, Float.self)
                                        v_min_3 = v_value62
                                    } else {
                                        v_min_3 = v_min_0
                                    }
                                } else {
                                    let v_value64: Float = try load((tableBase + 1468), Float.self)
                                    let v_cmp23: Bool = v_min_0 > v_value64
                                    let v_value66: Float = try load((tableBase + 1468), Float.self)
                                    v_min_2 = v_cmp23 ? v_value66 : v_min_0
                                    v_min_3 = v_min_2
                                }
                                v_inc = v_k_0 &+ 1
                                (v_k_0, v_min_0) = (v_inc, v_min_3)
                                continue loop4
                            } else {
                                break loop4
                            }
                        }
                        let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx29: Int64 = try displaced(v_ath, addOffset(0, scaled(Int64(v_idxprom28), 4)))
                        try store(v_arrayidx29, Float(v_min_0))
                        v_inc31 = v_j_0 &+ 1
                        v_j_0 = v_inc31
                        continue loop3
                    } else {
                        v_j_1 = 0
                        break loop3
                    }
                }
                loop11: while true {
                    let v_cmp34: Bool = v_j_1 < 6
                    if v_cmp34 {
                        let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx38: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom37), 1792)))
                        let v_add39: Int32 = v_j_1 &+ 2
                        let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_add39)
                        let v_arrayidx41: Int64 = try displaced(v_arrayidx38, addOffset(0, scaled(Int64(v_idxprom40), 224)))
                        let v_arraydecay42: Int64 = try displaced(v_arrayidx41, 0)
                        let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx44: Int64 = try displaced((tableBase + 2656), addOffset(0, scaled(Int64(v_idxprom43), 1344)))
                        let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx46: Int64 = try displaced(v_arrayidx44, addOffset(0, scaled(Int64(v_idxprom45), 224)))
                        let v_arraydecay47: Int64 = try displaced(v_arrayidx46, 0)
                        try port_llvm_memcpy_p0_p0_i64(v_arraydecay42, v_arraydecay47, 224, false)
                        v_inc49 = v_j_1 &+ 1
                        v_j_1 = v_inc49
                        continue loop11
                    } else {
                        break loop11
                    }
                }
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx52: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom51), 1792)))
                let v_arrayidx53: Int64 = try displaced(v_arrayidx52, 0)
                let v_arraydecay54: Int64 = try displaced(v_arrayidx53, 0)
                let v_idxprom55: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx56: Int64 = try displaced((tableBase + 2656), addOffset(0, scaled(Int64(v_idxprom55), 1344)))
                let v_arrayidx57: Int64 = try displaced(v_arrayidx56, 0)
                let v_arraydecay58: Int64 = try displaced(v_arrayidx57, 0)
                try port_llvm_memcpy_p0_p0_i64(v_arraydecay54, v_arraydecay58, 224, false)
                let v_idxprom59: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx60: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom59), 1792)))
                let v_arrayidx61: Int64 = try displaced(v_arrayidx60, 224)
                let v_arraydecay62: Int64 = try displaced(v_arrayidx61, 0)
                let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx64: Int64 = try displaced((tableBase + 2656), addOffset(0, scaled(Int64(v_idxprom63), 1344)))
                let v_arrayidx65: Int64 = try displaced(v_arrayidx64, 0)
                let v_arraydecay66: Int64 = try displaced(v_arrayidx65, 0)
                try port_llvm_memcpy_p0_p0_i64(v_arraydecay62, v_arraydecay66, 224, false)
                v_j_2 = 0
                loop14: while true {
                    let v_cmp68: Bool = v_j_2 < 8
                    if v_cmp68 {
                        v_k_1 = 0
                        loop15: while true {
                            let v_cmp72: Bool = v_k_1 < 56
                            if v_cmp72 {
                                let v_sub: Int32 = 16 &- v_k_1
                                let v_value127: Int32 = try port_llvm_abs_i32(v_sub, true)
                                let v_conv75: Float = Float(v_value127)
                                let v_mul76: Float = v_conv75 * v_center_decay_rate
                                let v_add77: Float = v_center_boost + v_mul76
                                let v_conv78: Double = Double(v_add77)
                                let v_cmp79: Bool = v_conv78 < Double(bitPattern: 0)
                                let v_cmp81: Bool = v_center_boost > Float(bitPattern: 0)
                                let v_or_cond: Bool = v_cmp79 && v_cmp81
                                let v_adj_0: Float = v_or_cond ? Float(bitPattern: 0) : v_add77
                                let v_conv85: Double = Double(v_adj_0)
                                let v_cmp86: Bool = v_conv85 > Double(bitPattern: 0)
                                let v_cmp89: Bool = v_center_boost < Float(bitPattern: 0)
                                let v_or_cond208: Bool = v_cmp86 && v_cmp89
                                let v_adj_1: Float = v_or_cond208 ? Float(bitPattern: 0) : v_adj_0
                                let v_idxprom93: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx94: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom93), 1792)))
                                let v_idxprom95: Int64 = Int64(truncatingIfNeeded: v_j_2)
                                let v_arrayidx96: Int64 = try displaced(v_arrayidx94, addOffset(0, scaled(Int64(v_idxprom95), 224)))
                                let v_idxprom97: Int64 = Int64(truncatingIfNeeded: v_k_1)
                                let v_arrayidx98: Int64 = try displaced(v_arrayidx96, addOffset(0, scaled(Int64(v_idxprom97), 4)))
                                let v_value148: Float = try load(v_arrayidx98, Float.self)
                                let v_add99: Float = v_value148 + v_adj_1
                                try store(v_arrayidx98, Float(v_add99))
                                v_inc101 = v_k_1 &+ 1
                                v_k_1 = v_inc101
                                continue loop15
                            } else {
                                break loop15
                            }
                        }
                        v_inc104 = v_j_2 &+ 1
                        v_j_2 = v_inc104
                        continue loop14
                    } else {
                        v_j_3 = 0
                        break loop14
                    }
                }
                loop18: while true {
                    let v_cmp107: Bool = v_j_3 < 8
                    if v_cmp107 {
                        let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx111: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom110), 1792)))
                        let v_idxprom112: Int64 = Int64(truncatingIfNeeded: v_j_3)
                        let v_arrayidx113: Int64 = try displaced(v_arrayidx111, addOffset(0, scaled(Int64(v_idxprom112), 224)))
                        let v_arraydecay114: Int64 = try displaced(v_arrayidx113, 0)
                        let v_idxprom115: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx116: Int64 = try displaced(v_curveatt_dB, addOffset(0, scaled(Int64(v_idxprom115), 4)))
                        let v_value166: Float = try load(v_arrayidx116, Float.self)
                        let v_conv117: Double = Double(v_value166)
                        let v_add118: Double = v_conv117 + Double(bitPattern: 4636737291354636288)
                        let v_cmp119: Bool = v_j_3 < 2
                        let v__j_3: Int32 = v_cmp119 ? 2 : v_j_3
                        let v_conv121: Double = Double(v__j_3)
                        let v_mul122: Double = v_conv121 * Double(bitPattern: 4621819117588971520)
                        let v_sub123: Double = v_add118 - v_mul122
                        let v_sub124: Double = v_sub123 - Double(bitPattern: 4629137466983448576)
                        let v_conv125: Float = Float(v_sub124)
                        try port_attenuate_curve(v_arraydecay114, v_conv125)
                        let v_idxprom126: Int64 = Int64(truncatingIfNeeded: v_j_3)
                        let v_arrayidx127: Int64 = try displaced(v_athc, addOffset(0, scaled(Int64(v_idxprom126), 224)))
                        let v_arraydecay128: Int64 = try displaced(v_arrayidx127, 0)
                        let v_arraydecay129: Int64 = try displaced(v_ath, 0)
                        try port_llvm_memcpy_p0_p0_i64(v_arraydecay128, v_arraydecay129, 224, false)
                        let v_idxprom130: Int64 = Int64(truncatingIfNeeded: v_j_3)
                        let v_arrayidx131: Int64 = try displaced(v_athc, addOffset(0, scaled(Int64(v_idxprom130), 224)))
                        let v_arraydecay132: Int64 = try displaced(v_arrayidx131, 0)
                        let v_conv133: Float = Float(v_j_3)
                        let v_mul134: Float = v_conv133 * Float(bitPattern: 1092616192)
                        let v_conv135: Double = Double(v_mul134)
                        let v_sub136: Double = Double(bitPattern: 4636737291354636288) - v_conv135
                        let v_sub137: Double = v_sub136 - Double(bitPattern: 4629137466983448576)
                        let v_conv138: Float = Float(v_sub137)
                        try port_attenuate_curve(v_arraydecay132, v_conv138)
                        let v_idxprom139: Int64 = Int64(truncatingIfNeeded: v_j_3)
                        let v_arrayidx140: Int64 = try displaced(v_athc, addOffset(0, scaled(Int64(v_idxprom139), 224)))
                        let v_arraydecay141: Int64 = try displaced(v_arrayidx140, 0)
                        let v_idxprom142: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx143: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom142), 1792)))
                        let v_idxprom144: Int64 = Int64(truncatingIfNeeded: v_j_3)
                        let v_arrayidx145: Int64 = try displaced(v_arrayidx143, addOffset(0, scaled(Int64(v_idxprom144), 224)))
                        let v_arraydecay146: Int64 = try displaced(v_arrayidx145, 0)
                        try port_max_curve(v_arraydecay141, v_arraydecay146)
                        v_inc148 = v_j_3 &+ 1
                        v_j_3 = v_inc148
                        continue loop18
                    } else {
                        v_j_4 = 1
                        break loop18
                    }
                }
                loop20: while true {
                    let v_cmp151: Bool = v_j_4 < 8
                    if v_cmp151 {
                        let v_idxprom154: Int64 = Int64(truncatingIfNeeded: v_j_4)
                        let v_arrayidx155: Int64 = try displaced(v_athc, addOffset(0, scaled(Int64(v_idxprom154), 224)))
                        let v_arraydecay156: Int64 = try displaced(v_arrayidx155, 0)
                        let v_sub157: Int32 = v_j_4 &- 1
                        let v_idxprom158: Int64 = Int64(truncatingIfNeeded: v_sub157)
                        let v_arrayidx159: Int64 = try displaced(v_athc, addOffset(0, scaled(Int64(v_idxprom158), 224)))
                        let v_arraydecay160: Int64 = try displaced(v_arrayidx159, 0)
                        try port_min_curve(v_arraydecay156, v_arraydecay160)
                        let v_idxprom161: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx162: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom161), 1792)))
                        let v_idxprom163: Int64 = Int64(truncatingIfNeeded: v_j_4)
                        let v_arrayidx164: Int64 = try displaced(v_arrayidx162, addOffset(0, scaled(Int64(v_idxprom163), 224)))
                        let v_arraydecay165: Int64 = try displaced(v_arrayidx164, 0)
                        let v_idxprom166: Int64 = Int64(truncatingIfNeeded: v_j_4)
                        let v_arrayidx167: Int64 = try displaced(v_athc, addOffset(0, scaled(Int64(v_idxprom166), 224)))
                        let v_arraydecay168: Int64 = try displaced(v_arrayidx167, 0)
                        try port_min_curve(v_arraydecay165, v_arraydecay168)
                        v_inc170 = v_j_4 &+ 1
                        v_j_4 = v_inc170
                        continue loop20
                    } else {
                        break loop20
                    }
                }
                v_inc173 = v_i_0 &+ 1
                v_i_0 = v_inc173
                continue loop1
            } else {
                v_i_1 = 0
                break loop1
            }
        }
        loop23: while true {
            let v_cmp176: Bool = v_i_1 < 17
            if v_cmp176 {
                let v_call179: Int64 = try port_malloc(64)
                let v_idxprom180: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx181: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom180), 8)))
                try store(v_arrayidx181, Int64(v_call179))
                let v_conv182: Double = Double(v_i_1)
                let v_mul183: Double = v_conv182 * Double(bitPattern: 4602678819172646912)
                let v_add184: Double = v_mul183 + Double(bitPattern: 4618402894159282176)
                let v_mul185: Double = v_add184 * Double(bitPattern: 4604418532719984640)
                let v_call186: Double = try port_exp(v_mul185)
                let v_conv187: Double = Double(v_binHz)
                let v_div: Double = v_call186 / v_conv187
                let v_value248: Double = try port_llvm_floor_f64(v_div)
                let v_conv188: Int32 = truncateInteger(v_value248, Int32.self)
                let v_conv189: Float = Float(v_conv188)
                let v_mul190: Float = v_conv189 * v_binHz
                let v_add191: Float = v_mul190 + Float(bitPattern: 1065353216)
                let v_conv192: Double = Double(v_add191)
                let v_call193: Double = try port_log(v_conv192)
                let v_mul194: Double = v_call193 * Double(bitPattern: 4609176139934466048)
                let v_sub195: Double = v_mul194 - Double(bitPattern: 4618402894159282176)
                let v_mul196: Double = v_sub195 * Double(bitPattern: 4611686018427387904)
                let v_value260: Double = try port_llvm_ceil_f64(v_mul196)
                let v_conv197: Int32 = truncateInteger(v_value260, Int32.self)
                let v_add198: Int32 = v_conv188 &+ 1
                let v_conv199: Float = Float(v_add198)
                let v_mul200: Float = v_conv199 * v_binHz
                let v_conv201: Double = Double(v_mul200)
                let v_call202: Double = try port_log(v_conv201)
                let v_mul203: Double = v_call202 * Double(bitPattern: 4609176139934466048)
                let v_sub204: Double = v_mul203 - Double(bitPattern: 4618402894159282176)
                let v_mul205: Double = v_sub204 * Double(bitPattern: 4611686018427387904)
                let v_value271: Double = try port_llvm_floor_f64(v_mul205)
                let v_conv206: Int32 = truncateInteger(v_value271, Int32.self)
                let v_cmp207: Bool = v_conv197 > v_i_1
                let v_spec_select: Int32 = v_cmp207 ? v_i_1 : v_conv197
                let v_cmp211: Bool = v_spec_select < 0
                v_lo_curve_1 = v_cmp211 ? 0 : v_spec_select
                let v_cmp215: Bool = v_conv206 >= 17
                v_hi_curve_0 = v_cmp215 ? 16 : v_conv206
                v_m_0 = 0
                loop25: while true {
                    let v_cmp220: Bool = v_m_0 < 8
                    if v_cmp220 {
                        let v_call223: Int64 = try port_malloc(232)
                        let v_idxprom224: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx225: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom224), 8)))
                        let v_value290: Int64 = try load(v_arrayidx225, Int64.self)
                        let v_idxprom226: Int64 = Int64(truncatingIfNeeded: v_m_0)
                        let v_arrayidx227: Int64 = try displaced(v_value290, addOffset(0, scaled(Int64(v_idxprom226), 8)))
                        try store(v_arrayidx227, Int64(v_call223))
                        v_j_5 = 0
                        loop27: while true {
                            let v_cmp229: Bool = v_j_5 < v_n
                            if v_cmp229 {
                                let v_idxprom232: Int64 = Int64(truncatingIfNeeded: v_j_5)
                                let v_arrayidx233: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom232), 4)))
                                try store(v_arrayidx233, Float(Float(bitPattern: 1148829696)))
                                v_inc235 = v_j_5 &+ 1
                                v_j_5 = v_inc235
                                continue loop27
                            } else {
                                v_k_2 = v_lo_curve_1
                                break loop27
                            }
                        }
                        loop29: while true {
                            let v_cmp238: Bool = v_k_2 <= v_hi_curve_0
                            if v_cmp238 {
                                (v_j_6, v_l_0) = (0, 0)
                                loop30: while true {
                                    let v_cmp242: Bool = v_j_6 < 56
                                    if v_cmp242 {
                                        let v_conv245: Double = Double(v_j_6)
                                        let v_mul246: Double = v_conv245 * Double(bitPattern: 4593671619917905920)
                                        let v_conv247: Double = Double(v_k_2)
                                        let v_mul248: Double = v_conv247 * Double(bitPattern: 4602678819172646912)
                                        let v_add249: Double = v_mul246 + v_mul248
                                        let v_sub250: Double = v_add249 - Double(bitPattern: 4611826755915743232)
                                        let v_add251: Double = v_sub250 + Double(bitPattern: 4618402894159282176)
                                        let v_mul252: Double = v_add251 * Double(bitPattern: 4604418532719984640)
                                        let v_call253: Double = try port_exp(v_mul252)
                                        let v_conv254: Double = Double(v_binHz)
                                        let v_div255: Double = v_call253 / v_conv254
                                        let v_conv256: Int32 = truncateInteger(v_div255, Int32.self)
                                        let v_conv257: Double = Double(v_j_6)
                                        let v_mul258: Double = v_conv257 * Double(bitPattern: 4593671619917905920)
                                        let v_conv259: Double = Double(v_k_2)
                                        let v_mul260: Double = v_conv259 * Double(bitPattern: 4602678819172646912)
                                        let v_add261: Double = v_mul258 + v_mul260
                                        let v_sub262: Double = v_add261 - Double(bitPattern: 4611404543450677248)
                                        let v_add263: Double = v_sub262 + Double(bitPattern: 4618402894159282176)
                                        let v_mul264: Double = v_add263 * Double(bitPattern: 4604418532719984640)
                                        let v_call265: Double = try port_exp(v_mul264)
                                        let v_conv266: Double = Double(v_binHz)
                                        let v_div267: Double = v_call265 / v_conv266
                                        let v_add268: Double = v_div267 + Double(bitPattern: 4607182418800017408)
                                        let v_conv269: Int32 = truncateInteger(v_add268, Int32.self)
                                        let v_cmp270: Bool = v_conv256 < 0
                                        let v_spec_select209: Int32 = v_cmp270 ? 0 : v_conv256
                                        let v_cmp274: Bool = v_spec_select209 > v_n
                                        let v_lo_bin_1: Int32 = v_cmp274 ? v_n : v_spec_select209
                                        let v_cmp278: Bool = v_lo_bin_1 < v_l_0
                                        v_l_1 = v_cmp278 ? v_lo_bin_1 : v_l_0
                                        let v_cmp282: Bool = v_conv269 < 0
                                        let v_hi_bin_0: Int32 = v_cmp282 ? 0 : v_conv269
                                        let v_cmp286: Bool = v_hi_bin_0 > v_n
                                        v_hi_bin_1 = v_cmp286 ? v_n : v_hi_bin_0
                                        v_l_2 = v_l_1
                                        loop32: while true {
                                            let v_cmp291: Bool = v_l_2 < v_hi_bin_1
                                            let v_cmp293: Bool = v_l_2 < v_n
                                            let v_spec_select210: Bool = v_cmp291 ? v_cmp293 : false
                                            if v_spec_select210 {
                                                let v_idxprom296: Int64 = Int64(truncatingIfNeeded: v_l_2)
                                                let v_arrayidx297: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom296), 4)))
                                                let v_value368: Float = try load(v_arrayidx297, Float.self)
                                                let v_idxprom298: Int64 = Int64(truncatingIfNeeded: v_k_2)
                                                let v_arrayidx299: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom298), 1792)))
                                                let v_idxprom300: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                                let v_arrayidx301: Int64 = try displaced(v_arrayidx299, addOffset(0, scaled(Int64(v_idxprom300), 224)))
                                                let v_idxprom302: Int64 = Int64(truncatingIfNeeded: v_j_6)
                                                let v_arrayidx303: Int64 = try displaced(v_arrayidx301, addOffset(0, scaled(Int64(v_idxprom302), 4)))
                                                let v_value375: Float = try load(v_arrayidx303, Float.self)
                                                let v_cmp304: Bool = v_value368 > v_value375
                                                if v_cmp304 {
                                                    let v_idxprom307: Int64 = Int64(truncatingIfNeeded: v_k_2)
                                                    let v_arrayidx308: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom307), 1792)))
                                                    let v_idxprom309: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                                    let v_arrayidx310: Int64 = try displaced(v_arrayidx308, addOffset(0, scaled(Int64(v_idxprom309), 224)))
                                                    let v_idxprom311: Int64 = Int64(truncatingIfNeeded: v_j_6)
                                                    let v_arrayidx312: Int64 = try displaced(v_arrayidx310, addOffset(0, scaled(Int64(v_idxprom311), 4)))
                                                    let v_value385: Float = try load(v_arrayidx312, Float.self)
                                                    let v_idxprom313: Int64 = Int64(truncatingIfNeeded: v_l_2)
                                                    let v_arrayidx314: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom313), 4)))
                                                    try store(v_arrayidx314, Float(v_value385))
                                                } else {
                                                }
                                                v_inc317 = v_l_2 &+ 1
                                                v_l_2 = v_inc317
                                                continue loop32
                                            } else {
                                                break loop32
                                            }
                                        }
                                        v_inc320 = v_j_6 &+ 1
                                        (v_j_6, v_l_0) = (v_inc320, v_l_2)
                                        continue loop30
                                    } else {
                                        v_l_3 = v_l_0
                                        break loop30
                                    }
                                }
                                loop37: while true {
                                    let v_cmp323: Bool = v_l_3 < v_n
                                    if v_cmp323 {
                                        let v_idxprom326: Int64 = Int64(truncatingIfNeeded: v_l_3)
                                        let v_arrayidx327: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom326), 4)))
                                        let v_value400: Float = try load(v_arrayidx327, Float.self)
                                        let v_idxprom328: Int64 = Int64(truncatingIfNeeded: v_k_2)
                                        let v_arrayidx329: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom328), 1792)))
                                        let v_idxprom330: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                        let v_arrayidx331: Int64 = try displaced(v_arrayidx329, addOffset(0, scaled(Int64(v_idxprom330), 224)))
                                        let v_arrayidx332: Int64 = try displaced(v_arrayidx331, 220)
                                        let v_value406: Float = try load(v_arrayidx332, Float.self)
                                        let v_cmp333: Bool = v_value400 > v_value406
                                        if v_cmp333 {
                                            let v_idxprom336: Int64 = Int64(truncatingIfNeeded: v_k_2)
                                            let v_arrayidx337: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom336), 1792)))
                                            let v_idxprom338: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                            let v_arrayidx339: Int64 = try displaced(v_arrayidx337, addOffset(0, scaled(Int64(v_idxprom338), 224)))
                                            let v_arrayidx340: Int64 = try displaced(v_arrayidx339, 220)
                                            let v_value415: Float = try load(v_arrayidx340, Float.self)
                                            let v_idxprom341: Int64 = Int64(truncatingIfNeeded: v_l_3)
                                            let v_arrayidx342: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom341), 4)))
                                            try store(v_arrayidx342, Float(v_value415))
                                        } else {
                                        }
                                        v_inc345 = v_l_3 &+ 1
                                        v_l_3 = v_inc345
                                        continue loop37
                                    } else {
                                        break loop37
                                    }
                                }
                                v_inc348 = v_k_2 &+ 1
                                v_k_2 = v_inc348
                                continue loop29
                            } else {
                                break loop29
                            }
                        }
                        let v_add350: Int32 = v_i_1 &+ 1
                        let v_cmp351: Bool = v_add350 < 17
                        if v_cmp351 {
                            v_add355 = v_i_1 &+ 1
                            (v_j_7, v_l354_0) = (0, 0)
                            loop44: while true {
                                let v_cmp357: Bool = v_j_7 < 56
                                if v_cmp357 {
                                    let v_conv361: Double = Double(v_j_7)
                                    let v_mul362: Double = v_conv361 * Double(bitPattern: 4593671619917905920)
                                    let v_conv363: Double = Double(v_i_1)
                                    let v_mul364: Double = v_conv363 * Double(bitPattern: 4602678819172646912)
                                    let v_add365: Double = v_mul362 + v_mul364
                                    let v_sub366: Double = v_add365 - Double(bitPattern: 4611826755915743232)
                                    let v_add367: Double = v_sub366 + Double(bitPattern: 4618402894159282176)
                                    let v_mul368: Double = v_add367 * Double(bitPattern: 4604418532719984640)
                                    let v_call369: Double = try port_exp(v_mul368)
                                    let v_conv370: Double = Double(v_binHz)
                                    let v_div371: Double = v_call369 / v_conv370
                                    let v_conv372: Int32 = truncateInteger(v_div371, Int32.self)
                                    let v_conv374: Double = Double(v_j_7)
                                    let v_mul375: Double = v_conv374 * Double(bitPattern: 4593671619917905920)
                                    let v_conv376: Double = Double(v_i_1)
                                    let v_mul377: Double = v_conv376 * Double(bitPattern: 4602678819172646912)
                                    let v_add378: Double = v_mul375 + v_mul377
                                    let v_sub379: Double = v_add378 - Double(bitPattern: 4611404543450677248)
                                    let v_add380: Double = v_sub379 + Double(bitPattern: 4618402894159282176)
                                    let v_mul381: Double = v_add380 * Double(bitPattern: 4604418532719984640)
                                    let v_call382: Double = try port_exp(v_mul381)
                                    let v_conv383: Double = Double(v_binHz)
                                    let v_div384: Double = v_call382 / v_conv383
                                    let v_add385: Double = v_div384 + Double(bitPattern: 4607182418800017408)
                                    let v_conv386: Int32 = truncateInteger(v_add385, Int32.self)
                                    let v_cmp387: Bool = v_conv372 < 0
                                    let v_spec_select211: Int32 = v_cmp387 ? 0 : v_conv372
                                    let v_cmp391: Bool = v_spec_select211 > v_n
                                    let v_lo_bin360_1: Int32 = v_cmp391 ? v_n : v_spec_select211
                                    let v_cmp395: Bool = v_lo_bin360_1 < v_l354_0
                                    v_l354_1 = v_cmp395 ? v_lo_bin360_1 : v_l354_0
                                    let v_cmp399: Bool = v_conv386 < 0
                                    let v_hi_bin373_0: Int32 = v_cmp399 ? 0 : v_conv386
                                    let v_cmp403: Bool = v_hi_bin373_0 > v_n
                                    v_hi_bin373_1 = v_cmp403 ? v_n : v_hi_bin373_0
                                    v_l354_2 = v_l354_1
                                    loop46: while true {
                                        let v_cmp408: Bool = v_l354_2 < v_hi_bin373_1
                                        let v_cmp411: Bool = v_l354_2 < v_n
                                        let v_spec_select212: Bool = v_cmp408 ? v_cmp411 : false
                                        if v_spec_select212 {
                                            let v_idxprom415: Int64 = Int64(truncatingIfNeeded: v_l354_2)
                                            let v_arrayidx416: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom415), 4)))
                                            let v_value485: Float = try load(v_arrayidx416, Float.self)
                                            let v_idxprom417: Int64 = Int64(truncatingIfNeeded: v_add355)
                                            let v_arrayidx418: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom417), 1792)))
                                            let v_idxprom419: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                            let v_arrayidx420: Int64 = try displaced(v_arrayidx418, addOffset(0, scaled(Int64(v_idxprom419), 224)))
                                            let v_idxprom421: Int64 = Int64(truncatingIfNeeded: v_j_7)
                                            let v_arrayidx422: Int64 = try displaced(v_arrayidx420, addOffset(0, scaled(Int64(v_idxprom421), 4)))
                                            let v_value492: Float = try load(v_arrayidx422, Float.self)
                                            let v_cmp423: Bool = v_value485 > v_value492
                                            if v_cmp423 {
                                                let v_idxprom426: Int64 = Int64(truncatingIfNeeded: v_add355)
                                                let v_arrayidx427: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom426), 1792)))
                                                let v_idxprom428: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                                let v_arrayidx429: Int64 = try displaced(v_arrayidx427, addOffset(0, scaled(Int64(v_idxprom428), 224)))
                                                let v_idxprom430: Int64 = Int64(truncatingIfNeeded: v_j_7)
                                                let v_arrayidx431: Int64 = try displaced(v_arrayidx429, addOffset(0, scaled(Int64(v_idxprom430), 4)))
                                                let v_value502: Float = try load(v_arrayidx431, Float.self)
                                                let v_idxprom432: Int64 = Int64(truncatingIfNeeded: v_l354_2)
                                                let v_arrayidx433: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom432), 4)))
                                                try store(v_arrayidx433, Float(v_value502))
                                            } else {
                                            }
                                            v_inc436 = v_l354_2 &+ 1
                                            v_l354_2 = v_inc436
                                            continue loop46
                                        } else {
                                            break loop46
                                        }
                                    }
                                    v_inc439 = v_j_7 &+ 1
                                    (v_j_7, v_l354_0) = (v_inc439, v_l354_2)
                                    continue loop44
                                } else {
                                    v_l354_3 = v_l354_0
                                    break loop44
                                }
                            }
                            loop51: while true {
                                let v_cmp442: Bool = v_l354_3 < v_n
                                if v_cmp442 {
                                    let v_idxprom445: Int64 = Int64(truncatingIfNeeded: v_l354_3)
                                    let v_arrayidx446: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom445), 4)))
                                    let v_value517: Float = try load(v_arrayidx446, Float.self)
                                    let v_idxprom447: Int64 = Int64(truncatingIfNeeded: v_add355)
                                    let v_arrayidx448: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom447), 1792)))
                                    let v_idxprom449: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                    let v_arrayidx450: Int64 = try displaced(v_arrayidx448, addOffset(0, scaled(Int64(v_idxprom449), 224)))
                                    let v_arrayidx451: Int64 = try displaced(v_arrayidx450, 220)
                                    let v_value523: Float = try load(v_arrayidx451, Float.self)
                                    let v_cmp452: Bool = v_value517 > v_value523
                                    if v_cmp452 {
                                        let v_idxprom455: Int64 = Int64(truncatingIfNeeded: v_add355)
                                        let v_arrayidx456: Int64 = try displaced(v_workc, addOffset(0, scaled(Int64(v_idxprom455), 1792)))
                                        let v_idxprom457: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                        let v_arrayidx458: Int64 = try displaced(v_arrayidx456, addOffset(0, scaled(Int64(v_idxprom457), 224)))
                                        let v_arrayidx459: Int64 = try displaced(v_arrayidx458, 220)
                                        let v_value532: Float = try load(v_arrayidx459, Float.self)
                                        let v_idxprom460: Int64 = Int64(truncatingIfNeeded: v_l354_3)
                                        let v_arrayidx461: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom460), 4)))
                                        try store(v_arrayidx461, Float(v_value532))
                                    } else {
                                    }
                                    v_inc464 = v_l354_3 &+ 1
                                    v_l354_3 = v_inc464
                                    continue loop51
                                } else {
                                    break loop51
                                }
                            }
                        } else {
                        }
                        v_j_8 = 0
                        loop56: while true {
                            let v_cmp468: Bool = v_j_8 < 56
                            if v_cmp468 {
                                let v_conv472: Double = Double(v_j_8)
                                let v_mul473: Double = v_conv472 * Double(bitPattern: 4593671619917905920)
                                let v_conv474: Double = Double(v_i_1)
                                let v_mul475: Double = v_conv474 * Double(bitPattern: 4602678819172646912)
                                let v_add476: Double = v_mul473 + v_mul475
                                let v_sub477: Double = v_add476 - Double(bitPattern: 4611686018427387904)
                                let v_add478: Double = v_sub477 + Double(bitPattern: 4618402894159282176)
                                let v_mul479: Double = v_add478 * Double(bitPattern: 4604418532719984640)
                                let v_call480: Double = try port_exp(v_mul479)
                                let v_conv481: Double = Double(v_binHz)
                                let v_div482: Double = v_call480 / v_conv481
                                v_conv483 = truncateInteger(v_div482, Int32.self)
                                let v_cmp484: Bool = v_conv483 < 0
                                if v_cmp484 {
                                    let v_idxprom487: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                    let v_arrayidx488: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom487), 8)))
                                    let v_value565: Int64 = try load(v_arrayidx488, Int64.self)
                                    let v_idxprom489: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                    let v_arrayidx490: Int64 = try displaced(v_value565, addOffset(0, scaled(Int64(v_idxprom489), 8)))
                                    let v_value568: Int64 = try load(v_arrayidx490, Int64.self)
                                    let v_add491: Int32 = v_j_8 &+ 2
                                    let v_idxprom492: Int64 = Int64(truncatingIfNeeded: v_add491)
                                    let v_arrayidx493: Int64 = try displaced(v_value568, addOffset(0, scaled(Int64(v_idxprom492), 4)))
                                    try store(v_arrayidx493, Float(Float(bitPattern: 3296313344)))
                                } else {
                                    let v_cmp495: Bool = v_conv483 >= v_n
                                    if v_cmp495 {
                                        let v_idxprom498: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                        let v_arrayidx499: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom498), 8)))
                                        let v_value580: Int64 = try load(v_arrayidx499, Int64.self)
                                        let v_idxprom500: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                        let v_arrayidx501: Int64 = try displaced(v_value580, addOffset(0, scaled(Int64(v_idxprom500), 8)))
                                        let v_value583: Int64 = try load(v_arrayidx501, Int64.self)
                                        let v_add502: Int32 = v_j_8 &+ 2
                                        let v_idxprom503: Int64 = Int64(truncatingIfNeeded: v_add502)
                                        let v_arrayidx504: Int64 = try displaced(v_value583, addOffset(0, scaled(Int64(v_idxprom503), 4)))
                                        try store(v_arrayidx504, Float(Float(bitPattern: 3296313344)))
                                    } else {
                                        let v_idxprom506: Int64 = Int64(truncatingIfNeeded: v_conv483)
                                        let v_arrayidx507: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom506), 4)))
                                        let v_value591: Float = try load(v_arrayidx507, Float.self)
                                        let v_idxprom508: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                        let v_arrayidx509: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom508), 8)))
                                        let v_value594: Int64 = try load(v_arrayidx509, Int64.self)
                                        let v_idxprom510: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                        let v_arrayidx511: Int64 = try displaced(v_value594, addOffset(0, scaled(Int64(v_idxprom510), 8)))
                                        let v_value597: Int64 = try load(v_arrayidx511, Int64.self)
                                        let v_add512: Int32 = v_j_8 &+ 2
                                        let v_idxprom513: Int64 = Int64(truncatingIfNeeded: v_add512)
                                        let v_arrayidx514: Int64 = try displaced(v_value597, addOffset(0, scaled(Int64(v_idxprom513), 4)))
                                        try store(v_arrayidx514, Float(v_value591))
                                    }
                                }
                                v_inc518 = v_j_8 &+ 1
                                v_j_8 = v_inc518
                                continue loop56
                            } else {
                                v_j_9 = 0
                                break loop56
                            }
                        }
                        loop63: while true {
                            let v_cmp521: Bool = v_j_9 < 16
                            if v_cmp521 {
                                let v_idxprom524: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx525: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom524), 8)))
                                let v_value613: Int64 = try load(v_arrayidx525, Int64.self)
                                let v_idxprom526: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                let v_arrayidx527: Int64 = try displaced(v_value613, addOffset(0, scaled(Int64(v_idxprom526), 8)))
                                let v_value616: Int64 = try load(v_arrayidx527, Int64.self)
                                let v_add528: Int32 = v_j_9 &+ 2
                                let v_idxprom529: Int64 = Int64(truncatingIfNeeded: v_add528)
                                let v_arrayidx530: Int64 = try displaced(v_value616, addOffset(0, scaled(Int64(v_idxprom529), 4)))
                                let v_value620: Float = try load(v_arrayidx530, Float.self)
                                let v_cmp531: Bool = v_value620 > Float(bitPattern: 3276275712)
                                if v_cmp531 {
                                    break loop63
                                } else {
                                    v_inc536 = v_j_9 &+ 1
                                    v_j_9 = v_inc536
                                    continue loop63
                                }
                            } else {
                                break loop63
                            }
                        }
                        let v_conv538: Float = Float(v_j_9)
                        let v_idxprom539: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx540: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom539), 8)))
                        let v_value627: Int64 = try load(v_arrayidx540, Int64.self)
                        let v_idxprom541: Int64 = Int64(truncatingIfNeeded: v_m_0)
                        let v_arrayidx542: Int64 = try displaced(v_value627, addOffset(0, scaled(Int64(v_idxprom541), 8)))
                        let v_value630: Int64 = try load(v_arrayidx542, Int64.self)
                        let v_arrayidx543: Int64 = try displaced(v_value630, 0)
                        try store(v_arrayidx543, Float(v_conv538))
                        v_j_10 = 55
                        loop67: while true {
                            let v_cmp545: Bool = v_j_10 > 17
                            if v_cmp545 {
                                let v_idxprom548: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx549: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom548), 8)))
                                let v_value643: Int64 = try load(v_arrayidx549, Int64.self)
                                let v_idxprom550: Int64 = Int64(truncatingIfNeeded: v_m_0)
                                let v_arrayidx551: Int64 = try displaced(v_value643, addOffset(0, scaled(Int64(v_idxprom550), 8)))
                                let v_value646: Int64 = try load(v_arrayidx551, Int64.self)
                                let v_add552: Int32 = v_j_10 &+ 2
                                let v_idxprom553: Int64 = Int64(truncatingIfNeeded: v_add552)
                                let v_arrayidx554: Int64 = try displaced(v_value646, addOffset(0, scaled(Int64(v_idxprom553), 4)))
                                let v_value650: Float = try load(v_arrayidx554, Float.self)
                                let v_cmp555: Bool = v_value650 > Float(bitPattern: 3276275712)
                                if v_cmp555 {
                                    break loop67
                                } else {
                                    v_dec = v_j_10 &+ -1
                                    v_j_10 = v_dec
                                    continue loop67
                                }
                            } else {
                                break loop67
                            }
                        }
                        let v_conv561: Float = Float(v_j_10)
                        let v_idxprom562: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx563: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom562), 8)))
                        let v_value657: Int64 = try load(v_arrayidx563, Int64.self)
                        let v_idxprom564: Int64 = Int64(truncatingIfNeeded: v_m_0)
                        let v_arrayidx565: Int64 = try displaced(v_value657, addOffset(0, scaled(Int64(v_idxprom564), 8)))
                        let v_value660: Int64 = try load(v_arrayidx565, Int64.self)
                        let v_arrayidx566: Int64 = try displaced(v_value660, 4)
                        try store(v_arrayidx566, Float(v_conv561))
                        v_inc568 = v_m_0 &+ 1
                        v_m_0 = v_inc568
                        continue loop25
                    } else {
                        break loop25
                    }
                }
                v_inc571 = v_i_1 &+ 1
                v_i_1 = v_inc571
                continue loop23
            } else {
                break loop23
            }
        }
        return v_call
    }

    func port_unitnorm(_ v_x: Float) throws -> Float {
        let v_value1: Int32 = Int32(bitPattern: v_x.bitPattern)
        let v_and: Int32 = v_value1 & -2147483648
        let v_or: Int32 = v_and | 1065353216
        let v_value4: Float = Float(bitPattern: UInt32(bitPattern: v_or))
        return v_value4
    }
}
