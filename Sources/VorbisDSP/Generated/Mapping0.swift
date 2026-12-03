// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/mapping0.c
extension Kernel {
    func port_mapping0_forward(_ v_vb: Int64) throws -> Int32 {
        var v_add_ptr139: Int64 = 0
        var v_add_ptr22: Int64 = 0
        var v_add97: Int32 = 0
        var v_call: Int64 = 0
        var v_call10: Int64 = 0
        var v_call119: Int64 = 0
        var v_call123: Int64 = 0
        var v_call14: Int64 = 0
        var v_call365: Int64 = 0
        var v_ch_in_bundle_0: Int32 = 0
        var v_ch_in_bundle_1: Int32 = 0
        var v_ch_in_bundle_2: Int32 = 0
        var v_ch_in_bundle_3: Int32 = 0
        var v_cond274: Int32 = 0
        var v_conv19: Int32 = 0
        var v_conv43: Float = 0
        var v_global_ampmax_0: Float = 0
        var v_global_ampmax_1: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc160: Int32 = 0
        var v_inc232: Int32 = 0
        var v_inc259: Int32 = 0
        var v_inc263: Int32 = 0
        var v_inc316: Int32 = 0
        var v_inc352: Int32 = 0
        var v_inc357: Int32 = 0
        var v_inc379: Int32 = 0
        var v_inc384: Int32 = 0
        var v_inc396: Int32 = 0
        var v_inc399: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_scale: Int64 = 0
        var v_temp: Int64 = 0
        var v_value12: Int64 = 0
        var v_value14: Int64 = 0
        var v_value16: Int32 = 0
        var v_value21: Int64 = 0
        var v_value225: Float = 0
        var v_value250: Int32 = 0
        var v_value253: Int64 = 0
        var v_value258: Int64 = 0
        var v_value39: Float = 0
        var v_value44: Int64 = 0
        var v_value454: Int64 = 0
        var v_value459: Int64 = 0
        var v_value479: Int64 = 0
        var v_value53: Int64 = 0
        var v_value563: Int32 = 0
        var v_value6: Int64 = 0
        var v_value8: Int64 = 0
        var v_value88: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_scale = try allocate(scaled(Int64(1), 4))
                stack.append(v_scale)
                v_temp = try allocate(scaled(Int64(1), 4))
                stack.append(v_temp)
                let v_vd1: Int64 = try displaced(v_vb, 104)
                let v_value4: Int64 = try load(v_vd1, Int64.self)
                let v_vi2: Int64 = try displaced(v_value4, 8)
                v_value6 = try load(v_vi2, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value6, 48)
                v_value8 = try load(v_codec_setup, Int64.self)
                let v_vd3: Int64 = try displaced(v_vb, 104)
                let v_value10: Int64 = try load(v_vd3, Int64.self)
                let v_backend_state: Int64 = try displaced(v_value10, 136)
                v_value12 = try load(v_backend_state, Int64.self)
                let v_internal: Int64 = try displaced(v_vb, 184)
                v_value14 = try load(v_internal, Int64.self)
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                v_value16 = try load(v_pcmend, Int32.self)
                let v_channels: Int64 = try displaced(v_value6, 4)
                let v_value18: Int32 = try load(v_channels, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value18)
                let v_mul: Int64 = 4 &* v_conv
                v_value21 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value21)
                let v_channels4: Int64 = try displaced(v_value6, 4)
                let v_value23: Int32 = try load(v_channels4, Int32.self)
                let v_conv5: Int64 = Int64(truncatingIfNeeded: v_value23)
                let v_mul6: Int64 = v_conv5 &* 8
                v_call = try port__vorbis_block_alloc(v_vb, v_mul6)
                let v_channels7: Int64 = try displaced(v_value6, 4)
                let v_value29: Int32 = try load(v_channels7, Int32.self)
                let v_conv8: Int64 = Int64(truncatingIfNeeded: v_value29)
                let v_mul9: Int64 = v_conv8 &* 8
                v_call10 = try port__vorbis_block_alloc(v_vb, v_mul9)
                let v_channels11: Int64 = try displaced(v_value6, 4)
                let v_value34: Int32 = try load(v_channels11, Int32.self)
                let v_conv12: Int64 = Int64(truncatingIfNeeded: v_value34)
                let v_mul13: Int64 = v_conv12 &* 8
                v_call14 = try port__vorbis_block_alloc(v_vb, v_mul13)
                let v_ampmax: Int64 = try displaced(v_value14, 8)
                v_value39 = try load(v_ampmax, Float.self)
                let v_channels15: Int64 = try displaced(v_value6, 4)
                let v_value41: Int32 = try load(v_channels15, Int32.self)
                let v_conv16: Int64 = Int64(truncatingIfNeeded: v_value41)
                let v_mul17: Int64 = 4 &* v_conv16
                v_value44 = try allocate(scaled(Int64(v_mul17), 1))
                stack.append(v_value44)
                let v_blocktype18: Int64 = try displaced(v_value14, 12)
                let v_value46: Int32 = try load(v_blocktype18, Int32.self)
                let v_W: Int64 = try displaced(v_vb, 56)
                let v_value48: Int64 = try load(v_W, Int64.self)
                v_conv19 = Int32(truncatingIfNeeded: v_value48)
                let v_map_param: Int64 = try displaced(v_value8, 808)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv19)
                let v_arrayidx: Int64 = try displaced(v_map_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                v_value53 = try load(v_arrayidx, Int64.self)
                let v_psy: Int64 = try displaced(v_value12, 104)
                let v_value55: Int64 = try load(v_psy, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value46)
                let v_add_ptr: Int64 = try displaced(v_value55, addOffset(0, scaled(Int64(v_idx_ext), 96)))
                let v_W20: Int64 = try displaced(v_vb, 56)
                let v_value59: Int64 = try load(v_W20, Int64.self)
                let v_tobool: Bool = v_value59 != 0
                let _: Int64 = v_tobool ? 1 : 0
                let v_cond: Int32 = v_tobool ? 2 : 0
                let v_idx_ext21: Int64 = Int64(truncatingIfNeeded: v_cond)
                v_add_ptr22 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idx_ext21), 96)))
                let v_mode: Int64 = try displaced(v_vb, 76)
                try store(v_mode, Int32(v_conv19))
                (v_global_ampmax_0, v_i_0) = (v_value39, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_channels23: Int64 = try displaced(v_value6, 4)
                let v_value76: Int32 = try load(v_channels23, Int32.self)
                let v_cmp: Bool = v_i_0 < v_value76
                if v_cmp {
                    block = 2
                    continue
                }
                block = 12
                continue
            case 2: // for.body
                let v_conv25: Float = Float(v_value16)
                let v_div: Float = Float(bitPattern: 1082130432) / v_conv25
                try store(v_scale, Float(v_div))
                let v_pcm26: Int64 = try displaced(v_vb, 0)
                let v_value85: Int64 = try load(v_pcm26, Int64.self)
                let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx28: Int64 = try displaced(v_value85, addOffset(0, scaled(Int64(v_idxprom27), 8)))
                v_value88 = try load(v_arrayidx28, Int64.self)
                let v_div29: Int32 = try signedDivision(v_value16, 2, remainder: false)
                let v_conv30: Int64 = Int64(truncatingIfNeeded: v_div29)
                let v_mul31: Int64 = v_conv30 &* 4
                let v_call32: Int64 = try port__vorbis_block_alloc(v_vb, v_mul31)
                let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx34: Int64 = try displaced(v_call10, addOffset(0, scaled(Int64(v_idxprom33), 8)))
                try store(v_arrayidx34, Int64(v_call32))
                let v_div35: Int32 = try signedDivision(v_value16, 2, remainder: false)
                let v_conv36: Int64 = Int64(truncatingIfNeeded: v_div35)
                let v_mul37: Int64 = v_conv36 &* 4
                let v_call38: Int64 = try port__vorbis_block_alloc(v_vb, v_mul37)
                let v_idxprom39: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx40: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom39), 8)))
                try store(v_arrayidx40, Int64(v_call38))
                let v_call41: Float = try port_todB_19(v_scale)
                let v_conv42: Double = Double(v_call41)
                let v_add: Double = v_conv42 + Double(bitPattern: 4599886587403677204)
                v_conv43 = Float(v_add)
                let v_window: Int64 = try displaced(v_value12, 8)
                let v_arraydecay: Int64 = try displaced(v_window, 0)
                let v_blocksizes: Int64 = try displaced(v_value8, 0)
                let v_arraydecay44: Int64 = try displaced(v_blocksizes, 0)
                let v_lW: Int64 = try displaced(v_vb, 48)
                let v_value113: Int64 = try load(v_lW, Int64.self)
                let v_conv45: Int32 = Int32(truncatingIfNeeded: v_value113)
                let v_W46: Int64 = try displaced(v_vb, 56)
                let v_value116: Int64 = try load(v_W46, Int64.self)
                let v_conv47: Int32 = Int32(truncatingIfNeeded: v_value116)
                let v_nW: Int64 = try displaced(v_vb, 64)
                let v_value119: Int64 = try load(v_nW, Int64.self)
                let v_conv48: Int32 = Int32(truncatingIfNeeded: v_value119)
                try port__vorbis_apply_window(v_value88, v_arraydecay, v_arraydecay44, v_conv45, v_conv47, v_conv48)
                let v_transform: Int64 = try displaced(v_value12, 16)
                let v_W49: Int64 = try displaced(v_vb, 56)
                let v_value125: Int64 = try load(v_W49, Int64.self)
                let v_arrayidx50: Int64 = try displaced(v_transform, addOffset(0, scaled(Int64(v_value125), 8)))
                let v_value127: Int64 = try load(v_arrayidx50, Int64.self)
                let v_arrayidx51: Int64 = try displaced(v_value127, 0)
                let v_value129: Int64 = try load(v_arrayidx51, Int64.self)
                let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx53: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom52), 8)))
                let v_value132: Int64 = try load(v_arrayidx53, Int64.self)
                try port_mdct_forward(v_value129, v_value88, v_value132)
                let v_fft_look: Int64 = try displaced(v_value12, 32)
                let v_W54: Int64 = try displaced(v_vb, 56)
                let v_value137: Int64 = try load(v_W54, Int64.self)
                let v_arrayidx55: Int64 = try displaced(v_fft_look, addOffset(0, scaled(Int64(v_value137), 24)))
                try port_drft_forward(v_arrayidx55, v_value88)
                let v_call56: Float = try port_todB_19(v_value88)
                let v_add57: Float = v_conv43 + v_call56
                let v_conv58: Double = Double(v_add57)
                let v_add59: Double = v_conv58 + Double(bitPattern: 4599886587403677204)
                let v_conv60: Float = Float(v_add59)
                let v_arrayidx61: Int64 = try displaced(v_value88, 0)
                try store(v_arrayidx61, Float(v_conv60))
                let v_arrayidx62: Int64 = try displaced(v_value88, 0)
                let v_value149: Float = try load(v_arrayidx62, Float.self)
                let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx64: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom63), 4)))
                try store(v_arrayidx64, Float(v_value149))
                v_j_0 = 1
                block = 3
                continue
            case 3: // for.cond65
                let v_sub: Int32 = v_value16 &- 1
                let v_cmp66: Bool = v_j_0 < v_sub
                if v_cmp66 {
                    block = 4
                    continue
                }
                block = 7
                continue
            case 4: // for.body68
                let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx70: Int64 = try displaced(v_value88, addOffset(0, scaled(Int64(v_idxprom69), 4)))
                let v_value165: Float = try load(v_arrayidx70, Float.self)
                let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx72: Int64 = try displaced(v_value88, addOffset(0, scaled(Int64(v_idxprom71), 4)))
                let v_value168: Float = try load(v_arrayidx72, Float.self)
                let v_mul73: Float = v_value165 * v_value168
                let v_add74: Int32 = v_j_0 &+ 1
                let v_idxprom75: Int64 = Int64(truncatingIfNeeded: v_add74)
                let v_arrayidx76: Int64 = try displaced(v_value88, addOffset(0, scaled(Int64(v_idxprom75), 4)))
                let v_value173: Float = try load(v_arrayidx76, Float.self)
                let v_add77: Int32 = v_j_0 &+ 1
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_add77)
                let v_arrayidx79: Int64 = try displaced(v_value88, addOffset(0, scaled(Int64(v_idxprom78), 4)))
                let v_value177: Float = try load(v_arrayidx79, Float.self)
                let v_mul80: Float = v_value173 * v_value177
                let v_add81: Float = v_mul73 + v_mul80
                try store(v_temp, Float(v_add81))
                let v_call82: Float = try port_todB_19(v_temp)
                let v_mul83: Float = Float(bitPattern: 1056964608) * v_call82
                let v_add84: Float = v_conv43 + v_mul83
                let v_conv85: Double = Double(v_add84)
                let v_add86: Double = v_conv85 + Double(bitPattern: 4599886587403677204)
                let v_conv87: Float = Float(v_add86)
                let v_add88: Int32 = v_j_0 &+ 1
                let v_shr: Int32 = v_add88 >> 1
                let v_idxprom89: Int64 = Int64(truncatingIfNeeded: v_shr)
                let v_arrayidx90: Int64 = try displaced(v_value88, addOffset(0, scaled(Int64(v_idxprom89), 4)))
                try store(v_arrayidx90, Float(v_conv87))
                try store(v_temp, Float(v_conv87))
                let v_value193: Float = try load(v_temp, Float.self)
                let v_idxprom91: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx92: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom91), 4)))
                let v_value196: Float = try load(v_arrayidx92, Float.self)
                let v_cmp93: Bool = v_value193 > v_value196
                if v_cmp93 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // if.then
                let v_value200: Float = try load(v_temp, Float.self)
                let v_idxprom95: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx96: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom95), 4)))
                try store(v_arrayidx96, Float(v_value200))
                block = 6
                continue
            case 6: // for.inc
                v_add97 = v_j_0 &+ 2
                v_j_0 = v_add97
                block = 3
                continue
            case 7: // for.end
                let v_idxprom98: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx99: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom98), 4)))
                let v_value208: Float = try load(v_arrayidx99, Float.self)
                let v_cmp100: Bool = v_value208 > Float(bitPattern: 0)
                if v_cmp100 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // if.then102
                let v_idxprom103: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx104: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom103), 4)))
                try store(v_arrayidx104, Float(Float(bitPattern: 0)))
                block = 9
                continue
            case 9: // if.end105
                let v_idxprom106: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx107: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom106), 4)))
                let v_value219: Float = try load(v_arrayidx107, Float.self)
                let v_cmp108: Bool = v_value219 > v_global_ampmax_0
                if v_cmp108 {
                    block = 10
                    continue
                }
                v_global_ampmax_1 = v_global_ampmax_0
                block = 11
                continue
            case 10: // if.then110
                let v_idxprom111: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx112: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom111), 4)))
                v_value225 = try load(v_arrayidx112, Float.self)
                v_global_ampmax_1 = v_value225
                block = 11
                continue
            case 11: // for.inc114
                v_inc = v_i_0 &+ 1
                (v_global_ampmax_0, v_i_0) = (v_global_ampmax_1, v_inc)
                block = 1
                continue
            case 12: // for.end115
                let v_div116: Int32 = try signedDivision(v_value16, 2, remainder: false)
                let v_conv117: Int64 = Int64(truncatingIfNeeded: v_div116)
                let v_mul118: Int64 = v_conv117 &* 4
                v_call119 = try port__vorbis_block_alloc(v_vb, v_mul118)
                let v_div120: Int32 = try signedDivision(v_value16, 2, remainder: false)
                let v_conv121: Int64 = Int64(truncatingIfNeeded: v_div120)
                let v_mul122: Int64 = v_conv121 &* 4
                v_call123 = try port__vorbis_block_alloc(v_vb, v_mul122)
                v_i_1 = 0
                block = 13
                continue
            case 13: // for.cond124
                let v_channels125: Int64 = try displaced(v_value6, 4)
                let v_value242: Int32 = try load(v_channels125, Int32.self)
                let v_cmp126: Bool = v_i_1 < v_value242
                if v_cmp126 {
                    block = 14
                    continue
                }
                block = 26
                continue
            case 14: // for.body128
                let v_chmuxlist: Int64 = try displaced(v_value53, 4)
                let v_idxprom129: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx130: Int64 = try displaced(v_chmuxlist, addOffset(0, scaled(Int64(v_idxprom129), 4)))
                v_value250 = try load(v_arrayidx130, Int32.self)
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx132: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom131), 8)))
                v_value253 = try load(v_arrayidx132, Int64.self)
                let v_pcm134: Int64 = try displaced(v_vb, 0)
                let v_value255: Int64 = try load(v_pcm134, Int64.self)
                let v_idxprom135: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx136: Int64 = try displaced(v_value255, addOffset(0, scaled(Int64(v_idxprom135), 8)))
                v_value258 = try load(v_arrayidx136, Int64.self)
                let v_div137: Int32 = try signedDivision(v_value16, 2, remainder: false)
                let v_idx_ext138: Int64 = Int64(truncatingIfNeeded: v_div137)
                v_add_ptr139 = try displaced(v_value258, addOffset(0, scaled(Int64(v_idx_ext138), 4)))
                let v_mode140: Int64 = try displaced(v_vb, 76)
                try store(v_mode140, Int32(v_conv19))
                let v_call141: Int64 = try port__vorbis_block_alloc(v_vb, 120)
                let v_idxprom142: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx143: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom142), 8)))
                try store(v_arrayidx143, Int64(v_call141))
                let v_idxprom144: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx145: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom144), 8)))
                let v_value270: Int64 = try load(v_arrayidx145, Int64.self)
                try port_llvm_memset_p0_i64(v_value270, 0, 120, false)
                v_j_1 = 0
                block = 15
                continue
            case 15: // for.cond146
                let v_div147: Int32 = try signedDivision(v_value16, 2, remainder: false)
                let v_cmp148: Bool = v_j_1 < v_div147
                if v_cmp148 {
                    block = 16
                    continue
                }
                block = 17
                continue
            case 16: // for.body150
                let v_idx_ext151: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_add_ptr152: Int64 = try displaced(v_value253, addOffset(0, scaled(Int64(v_idx_ext151), 4)))
                let v_call153: Float = try port_todB_19(v_add_ptr152)
                let v_conv154: Double = Double(v_call153)
                let v_add155: Double = v_conv154 + Double(bitPattern: 4599886587403677204)
                let v_conv156: Float = Float(v_add155)
                let v_idxprom157: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx158: Int64 = try displaced(v_add_ptr139, addOffset(0, scaled(Int64(v_idxprom157), 4)))
                try store(v_arrayidx158, Float(v_conv156))
                v_inc160 = v_j_1 &+ 1
                v_j_1 = v_inc160
                block = 15
                continue
            case 17: // for.end161
                try port__vp_noisemask(v_add_ptr22, v_add_ptr139, v_call119)
                let v_idxprom162: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx163: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom162), 4)))
                let v_value296: Float = try load(v_arrayidx163, Float.self)
                try port__vp_tonemask(v_add_ptr22, v_value258, v_call123, v_global_ampmax_0, v_value296)
                try port__vp_offset_and_mix(v_add_ptr22, v_call119, v_call123, 1, v_value258, v_value253, v_add_ptr139)
                let v_floor_type: Int64 = try displaced(v_value8, 1320)
                let v_floorsubmap: Int64 = try displaced(v_value53, 1028)
                let v_idxprom164: Int64 = Int64(truncatingIfNeeded: v_value250)
                let v_arrayidx165: Int64 = try displaced(v_floorsubmap, addOffset(0, scaled(Int64(v_idxprom164), 4)))
                let v_value305: Int32 = try load(v_arrayidx165, Int32.self)
                let v_idxprom166: Int64 = Int64(truncatingIfNeeded: v_value305)
                let v_arrayidx167: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom166), 4)))
                let v_value308: Int32 = try load(v_arrayidx167, Int32.self)
                let v_cmp168: Bool = v_value308 != 1
                if v_cmp168 {
                    v_retval_0 = -1
                    block = 49
                    continue
                }
                block = 18
                continue
            case 18: // if.end171
                let v_flr: Int64 = try displaced(v_value12, 88)
                let v_value314: Int64 = try load(v_flr, Int64.self)
                let v_floorsubmap172: Int64 = try displaced(v_value53, 1028)
                let v_idxprom173: Int64 = Int64(truncatingIfNeeded: v_value250)
                let v_arrayidx174: Int64 = try displaced(v_floorsubmap172, addOffset(0, scaled(Int64(v_idxprom173), 4)))
                let v_value318: Int32 = try load(v_arrayidx174, Int32.self)
                let v_idxprom175: Int64 = Int64(truncatingIfNeeded: v_value318)
                let v_arrayidx176: Int64 = try displaced(v_value314, addOffset(0, scaled(Int64(v_idxprom175), 8)))
                let v_value321: Int64 = try load(v_arrayidx176, Int64.self)
                let v_call177: Int64 = try port_floor1_fit(v_vb, v_value321, v_add_ptr139, v_value258)
                let v_idxprom178: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx179: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom178), 8)))
                let v_value326: Int64 = try load(v_arrayidx179, Int64.self)
                let v_arrayidx180: Int64 = try displaced(v_value326, 56)
                try store(v_arrayidx180, Int64(v_call177))
                let v_call181: Int32 = try port_vorbis_bitrate_managed(v_vb)
                let v_tobool182: Bool = v_call181 != 0
                if v_tobool182 {
                    block = 19
                    continue
                }
                block = 25
                continue
            case 19: // land.lhs.true
                let v_idxprom183: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx184: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom183), 8)))
                let v_value336: Int64 = try load(v_arrayidx184, Int64.self)
                let v_arrayidx185: Int64 = try displaced(v_value336, 56)
                let v_value338: Int64 = try load(v_arrayidx185, Int64.self)
                let v_tobool186: Bool = v_value338 != 0
                if v_tobool186 {
                    block = 20
                    continue
                }
                block = 25
                continue
            case 20: // if.then187
                try port__vp_offset_and_mix(v_add_ptr22, v_call119, v_call123, 2, v_value258, v_value253, v_add_ptr139)
                let v_flr188: Int64 = try displaced(v_value12, 88)
                let v_value344: Int64 = try load(v_flr188, Int64.self)
                let v_floorsubmap189: Int64 = try displaced(v_value53, 1028)
                let v_idxprom190: Int64 = Int64(truncatingIfNeeded: v_value250)
                let v_arrayidx191: Int64 = try displaced(v_floorsubmap189, addOffset(0, scaled(Int64(v_idxprom190), 4)))
                let v_value348: Int32 = try load(v_arrayidx191, Int32.self)
                let v_idxprom192: Int64 = Int64(truncatingIfNeeded: v_value348)
                let v_arrayidx193: Int64 = try displaced(v_value344, addOffset(0, scaled(Int64(v_idxprom192), 8)))
                let v_value351: Int64 = try load(v_arrayidx193, Int64.self)
                let v_call194: Int64 = try port_floor1_fit(v_vb, v_value351, v_add_ptr139, v_value258)
                let v_idxprom195: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx196: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom195), 8)))
                let v_value355: Int64 = try load(v_arrayidx196, Int64.self)
                let v_arrayidx197: Int64 = try displaced(v_value355, 112)
                try store(v_arrayidx197, Int64(v_call194))
                try port__vp_offset_and_mix(v_add_ptr22, v_call119, v_call123, 0, v_value258, v_value253, v_add_ptr139)
                let v_flr198: Int64 = try displaced(v_value12, 88)
                let v_value360: Int64 = try load(v_flr198, Int64.self)
                let v_floorsubmap199: Int64 = try displaced(v_value53, 1028)
                let v_idxprom200: Int64 = Int64(truncatingIfNeeded: v_value250)
                let v_arrayidx201: Int64 = try displaced(v_floorsubmap199, addOffset(0, scaled(Int64(v_idxprom200), 4)))
                let v_value364: Int32 = try load(v_arrayidx201, Int32.self)
                let v_idxprom202: Int64 = Int64(truncatingIfNeeded: v_value364)
                let v_arrayidx203: Int64 = try displaced(v_value360, addOffset(0, scaled(Int64(v_idxprom202), 8)))
                let v_value367: Int64 = try load(v_arrayidx203, Int64.self)
                let v_call204: Int64 = try port_floor1_fit(v_vb, v_value367, v_add_ptr139, v_value258)
                let v_idxprom205: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx206: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom205), 8)))
                let v_value371: Int64 = try load(v_arrayidx206, Int64.self)
                let v_arrayidx207: Int64 = try displaced(v_value371, 0)
                try store(v_arrayidx207, Int64(v_call204))
                v_k_0 = 1
                block = 21
                continue
            case 21: // for.cond208
                let v_cmp209: Bool = v_k_0 < 7
                if v_cmp209 {
                    block = 22
                    continue
                }
                v_k_1 = 8
                block = 23
                continue
            case 22: // for.body211
                let v_flr212: Int64 = try displaced(v_value12, 88)
                let v_value383: Int64 = try load(v_flr212, Int64.self)
                let v_floorsubmap213: Int64 = try displaced(v_value53, 1028)
                let v_idxprom214: Int64 = Int64(truncatingIfNeeded: v_value250)
                let v_arrayidx215: Int64 = try displaced(v_floorsubmap213, addOffset(0, scaled(Int64(v_idxprom214), 4)))
                let v_value387: Int32 = try load(v_arrayidx215, Int32.self)
                let v_idxprom216: Int64 = Int64(truncatingIfNeeded: v_value387)
                let v_arrayidx217: Int64 = try displaced(v_value383, addOffset(0, scaled(Int64(v_idxprom216), 8)))
                let v_value390: Int64 = try load(v_arrayidx217, Int64.self)
                let v_idxprom218: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx219: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom218), 8)))
                let v_value393: Int64 = try load(v_arrayidx219, Int64.self)
                let v_arrayidx220: Int64 = try displaced(v_value393, 0)
                let v_value395: Int64 = try load(v_arrayidx220, Int64.self)
                let v_idxprom221: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx222: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom221), 8)))
                let v_value398: Int64 = try load(v_arrayidx222, Int64.self)
                let v_arrayidx223: Int64 = try displaced(v_value398, 56)
                let v_value400: Int64 = try load(v_arrayidx223, Int64.self)
                let v_mul224: Int32 = v_k_0 &* 65536
                let v_div225: Int32 = try signedDivision(v_mul224, 7, remainder: false)
                let v_call226: Int64 = try port_floor1_interpolate_fit(v_vb, v_value390, v_value395, v_value400, v_div225)
                let v_idxprom227: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx228: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom227), 8)))
                let v_value407: Int64 = try load(v_arrayidx228, Int64.self)
                let v_idxprom229: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx230: Int64 = try displaced(v_value407, addOffset(0, scaled(Int64(v_idxprom229), 8)))
                try store(v_arrayidx230, Int64(v_call226))
                v_inc232 = v_k_0 &+ 1
                v_k_0 = v_inc232
                block = 21
                continue
            case 23: // for.cond234
                let v_cmp235: Bool = v_k_1 < 14
                if v_cmp235 {
                    block = 24
                    continue
                }
                block = 25
                continue
            case 24: // for.body237
                let v_flr238: Int64 = try displaced(v_value12, 88)
                let v_value418: Int64 = try load(v_flr238, Int64.self)
                let v_floorsubmap239: Int64 = try displaced(v_value53, 1028)
                let v_idxprom240: Int64 = Int64(truncatingIfNeeded: v_value250)
                let v_arrayidx241: Int64 = try displaced(v_floorsubmap239, addOffset(0, scaled(Int64(v_idxprom240), 4)))
                let v_value422: Int32 = try load(v_arrayidx241, Int32.self)
                let v_idxprom242: Int64 = Int64(truncatingIfNeeded: v_value422)
                let v_arrayidx243: Int64 = try displaced(v_value418, addOffset(0, scaled(Int64(v_idxprom242), 8)))
                let v_value425: Int64 = try load(v_arrayidx243, Int64.self)
                let v_idxprom244: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx245: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom244), 8)))
                let v_value428: Int64 = try load(v_arrayidx245, Int64.self)
                let v_arrayidx246: Int64 = try displaced(v_value428, 56)
                let v_value430: Int64 = try load(v_arrayidx246, Int64.self)
                let v_idxprom247: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx248: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom247), 8)))
                let v_value433: Int64 = try load(v_arrayidx248, Int64.self)
                let v_arrayidx249: Int64 = try displaced(v_value433, 112)
                let v_value435: Int64 = try load(v_arrayidx249, Int64.self)
                let v_sub250: Int32 = v_k_1 &- 7
                let v_mul251: Int32 = v_sub250 &* 65536
                let v_div252: Int32 = try signedDivision(v_mul251, 7, remainder: false)
                let v_call253: Int64 = try port_floor1_interpolate_fit(v_vb, v_value425, v_value430, v_value435, v_div252)
                let v_idxprom254: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx255: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom254), 8)))
                let v_value442: Int64 = try load(v_arrayidx255, Int64.self)
                let v_idxprom256: Int64 = Int64(truncatingIfNeeded: v_k_1)
                let v_arrayidx257: Int64 = try displaced(v_value442, addOffset(0, scaled(Int64(v_idxprom256), 8)))
                try store(v_arrayidx257, Int64(v_call253))
                v_inc259 = v_k_1 &+ 1
                v_k_1 = v_inc259
                block = 23
                continue
            case 25: // for.inc262
                v_inc263 = v_i_1 &+ 1
                v_i_1 = v_inc263
                block = 13
                continue
            case 26: // for.end264
                let v_ampmax265: Int64 = try displaced(v_value14, 8)
                try store(v_ampmax265, Float(v_global_ampmax_0))
                let v_channels266: Int64 = try displaced(v_value6, 4)
                let v_value451: Int32 = try load(v_channels266, Int32.self)
                let v_conv267: Int64 = Int64(truncatingIfNeeded: v_value451)
                let v_mul268: Int64 = 8 &* v_conv267
                v_value454 = try allocate(scaled(Int64(v_mul268), 1))
                stack.append(v_value454)
                let v_channels269: Int64 = try displaced(v_value6, 4)
                let v_value456: Int32 = try load(v_channels269, Int32.self)
                let v_conv270: Int64 = Int64(truncatingIfNeeded: v_value456)
                let v_mul271: Int64 = 4 &* v_conv270
                v_value459 = try allocate(scaled(Int64(v_mul271), 1))
                stack.append(v_value459)
                let v_call272: Int32 = try port_vorbis_bitrate_managed(v_vb)
                let v_tobool273: Bool = v_call272 != 0
                let _: Int64 = v_tobool273 ? 1 : 0
                v_cond274 = v_tobool273 ? 0 : 7
                v_k_2 = v_cond274
                block = 27
                continue
            case 27: // for.cond275
                let v_call276: Int32 = try port_vorbis_bitrate_managed(v_vb)
                let v_tobool277: Bool = v_call276 != 0
                let _: Int64 = v_tobool277 ? 1 : 0
                let v_cond278: Int32 = v_tobool277 ? 14 : 7
                let v_cmp279: Bool = v_k_2 <= v_cond278
                if v_cmp279 {
                    block = 28
                    continue
                }
                v_retval_0 = 0
                block = 49
                continue
            case 28: // for.body281
                let v_packetblob: Int64 = try displaced(v_value14, 16)
                let v_idxprom282: Int64 = Int64(truncatingIfNeeded: v_k_2)
                let v_arrayidx283: Int64 = try displaced(v_packetblob, addOffset(0, scaled(Int64(v_idxprom282), 8)))
                v_value479 = try load(v_arrayidx283, Int64.self)
                try port_oggpack_write(v_value479, 0, 1)
                let v_conv284: Int64 = Int64(truncatingIfNeeded: v_conv19)
                let v_modebits: Int64 = try displaced(v_value12, 80)
                let v_value484: Int32 = try load(v_modebits, Int32.self)
                try port_oggpack_write(v_value479, v_conv284, v_value484)
                let v_W285: Int64 = try displaced(v_vb, 56)
                let v_value487: Int64 = try load(v_W285, Int64.self)
                let v_tobool286: Bool = v_value487 != 0
                if v_tobool286 {
                    block = 29
                    continue
                }
                block = 30
                continue
            case 29: // if.then287
                let v_lW288: Int64 = try displaced(v_vb, 48)
                let v_value493: Int64 = try load(v_lW288, Int64.self)
                try port_oggpack_write(v_value479, v_value493, 1)
                let v_nW289: Int64 = try displaced(v_vb, 64)
                let v_value496: Int64 = try load(v_nW289, Int64.self)
                try port_oggpack_write(v_value479, v_value496, 1)
                block = 30
                continue
            case 30: // if.end290
                v_i_2 = 0
                block = 31
                continue
            case 31: // for.cond291
                let v_channels292: Int64 = try displaced(v_value6, 4)
                let v_value505: Int32 = try load(v_channels292, Int32.self)
                let v_cmp293: Bool = v_i_2 < v_value505
                if v_cmp293 {
                    block = 32
                    continue
                }
                block = 33
                continue
            case 32: // for.body295
                let v_chmuxlist297: Int64 = try displaced(v_value53, 4)
                let v_idxprom298: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx299: Int64 = try displaced(v_chmuxlist297, addOffset(0, scaled(Int64(v_idxprom298), 4)))
                let v_value512: Int32 = try load(v_arrayidx299, Int32.self)
                let v_idxprom300: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx301: Int64 = try displaced(v_call10, addOffset(0, scaled(Int64(v_idxprom300), 8)))
                let v_value515: Int64 = try load(v_arrayidx301, Int64.self)
                let v_flr302: Int64 = try displaced(v_value12, 88)
                let v_value517: Int64 = try load(v_flr302, Int64.self)
                let v_floorsubmap303: Int64 = try displaced(v_value53, 1028)
                let v_idxprom304: Int64 = Int64(truncatingIfNeeded: v_value512)
                let v_arrayidx305: Int64 = try displaced(v_floorsubmap303, addOffset(0, scaled(Int64(v_idxprom304), 4)))
                let v_value521: Int32 = try load(v_arrayidx305, Int32.self)
                let v_idxprom306: Int64 = Int64(truncatingIfNeeded: v_value521)
                let v_arrayidx307: Int64 = try displaced(v_value517, addOffset(0, scaled(Int64(v_idxprom306), 8)))
                let v_value524: Int64 = try load(v_arrayidx307, Int64.self)
                let v_idxprom308: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx309: Int64 = try displaced(v_call14, addOffset(0, scaled(Int64(v_idxprom308), 8)))
                let v_value527: Int64 = try load(v_arrayidx309, Int64.self)
                let v_idxprom310: Int64 = Int64(truncatingIfNeeded: v_k_2)
                let v_arrayidx311: Int64 = try displaced(v_value527, addOffset(0, scaled(Int64(v_idxprom310), 8)))
                let v_value530: Int64 = try load(v_arrayidx311, Int64.self)
                let v_call312: Int32 = try port_floor1_encode(v_value479, v_vb, v_value524, v_value530, v_value515)
                let v_idxprom313: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx314: Int64 = try displaced(v_value21, addOffset(0, scaled(Int64(v_idxprom313), 4)))
                try store(v_arrayidx314, Int32(v_call312))
                v_inc316 = v_i_2 &+ 1
                v_i_2 = v_inc316
                block = 31
                continue
            case 33: // for.end317
                let v_psy_g_param: Int64 = try displaced(v_value8, 4944)
                let v_psy_g_param318: Int64 = try displaced(v_value8, 4944)
                let v_sliding_lowpass: Int64 = try displaced(v_psy_g_param318, 372)
                let v_W319: Int64 = try displaced(v_vb, 56)
                let v_value541: Int64 = try load(v_W319, Int64.self)
                let v_arrayidx320: Int64 = try displaced(v_sliding_lowpass, addOffset(0, scaled(Int64(v_value541), 60)))
                let v_idxprom321: Int64 = Int64(truncatingIfNeeded: v_k_2)
                let v_arrayidx322: Int64 = try displaced(v_arrayidx320, addOffset(0, scaled(Int64(v_idxprom321), 4)))
                let v_value545: Int32 = try load(v_arrayidx322, Int32.self)
                let v_channels323: Int64 = try displaced(v_value6, 4)
                let v_value547: Int32 = try load(v_channels323, Int32.self)
                try port__vp_couple_quantize_normalize(v_k_2, v_psy_g_param, v_add_ptr22, v_value53, v_call, v_call10, v_value21, v_value545, v_value547)
                v_i_3 = 0
                block = 34
                continue
            case 34: // for.cond324
                let v_submaps: Int64 = try displaced(v_value53, 0)
                let v_value556: Int32 = try load(v_submaps, Int32.self)
                let v_cmp325: Bool = v_i_3 < v_value556
                if v_cmp325 {
                    block = 35
                    continue
                }
                block = 48
                continue
            case 35: // for.body327
                let v_residuesubmap: Int64 = try displaced(v_value53, 1092)
                let v_idxprom328: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx329: Int64 = try displaced(v_residuesubmap, addOffset(0, scaled(Int64(v_idxprom328), 4)))
                v_value563 = try load(v_arrayidx329, Int32.self)
                (v_j_2, v_ch_in_bundle_0) = (0, 0)
                block = 36
                continue
            case 36: // for.cond330
                let v_channels331: Int64 = try displaced(v_value6, 4)
                let v_value572: Int32 = try load(v_channels331, Int32.self)
                let v_cmp332: Bool = v_j_2 < v_value572
                if v_cmp332 {
                    block = 37
                    continue
                }
                block = 42
                continue
            case 37: // for.body334
                let v_chmuxlist335: Int64 = try displaced(v_value53, 4)
                let v_idxprom336: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx337: Int64 = try displaced(v_chmuxlist335, addOffset(0, scaled(Int64(v_idxprom336), 4)))
                let v_value580: Int32 = try load(v_arrayidx337, Int32.self)
                let v_cmp338: Bool = v_value580 == v_i_3
                if v_cmp338 {
                    block = 38
                    continue
                }
                v_ch_in_bundle_1 = v_ch_in_bundle_0
                block = 41
                continue
            case 38: // if.then340
                let v_idxprom341: Int64 = Int64(truncatingIfNeeded: v_ch_in_bundle_0)
                let v_arrayidx342: Int64 = try displaced(v_value459, addOffset(0, scaled(Int64(v_idxprom341), 4)))
                try store(v_arrayidx342, Int32(0))
                let v_idxprom343: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx344: Int64 = try displaced(v_value21, addOffset(0, scaled(Int64(v_idxprom343), 4)))
                let v_value589: Int32 = try load(v_arrayidx344, Int32.self)
                let v_tobool345: Bool = v_value589 != 0
                if v_tobool345 {
                    block = 39
                    continue
                }
                block = 40
                continue
            case 39: // if.then346
                let v_idxprom347: Int64 = Int64(truncatingIfNeeded: v_ch_in_bundle_0)
                let v_arrayidx348: Int64 = try displaced(v_value459, addOffset(0, scaled(Int64(v_idxprom347), 4)))
                try store(v_arrayidx348, Int32(1))
                block = 40
                continue
            case 40: // if.end349
                let v_idxprom350: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx351: Int64 = try displaced(v_call10, addOffset(0, scaled(Int64(v_idxprom350), 8)))
                let v_value600: Int64 = try load(v_arrayidx351, Int64.self)
                v_inc352 = v_ch_in_bundle_0 &+ 1
                let v_idxprom353: Int64 = Int64(truncatingIfNeeded: v_ch_in_bundle_0)
                let v_arrayidx354: Int64 = try displaced(v_value454, addOffset(0, scaled(Int64(v_idxprom353), 8)))
                try store(v_arrayidx354, Int64(v_value600))
                v_ch_in_bundle_1 = v_inc352
                block = 41
                continue
            case 41: // for.inc356
                v_inc357 = v_j_2 &+ 1
                (v_j_2, v_ch_in_bundle_0) = (v_inc357, v_ch_in_bundle_1)
                block = 36
                continue
            case 42: // for.end358
                let v_residue_type: Int64 = try displaced(v_value8, 2088)
                let v_idxprom359: Int64 = Int64(truncatingIfNeeded: v_value563)
                let v_arrayidx360: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom359), 4)))
                let v_value610: Int32 = try load(v_arrayidx360, Int32.self)
                let v_idxprom361: Int64 = Int64(truncatingIfNeeded: v_value610)
                let v_arrayidx362: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom361), 8)))
                let v_value613: Int64 = try load(v_arrayidx362, Int64.self)
                let v_class: Int64 = try displaced(v_value613, 40)
                let v_value615: Int64 = try load(v_class, Int64.self)
                let v_residue: Int64 = try displaced(v_value12, 96)
                let v_value617: Int64 = try load(v_residue, Int64.self)
                let v_idxprom363: Int64 = Int64(truncatingIfNeeded: v_value563)
                let v_arrayidx364: Int64 = try displaced(v_value617, addOffset(0, scaled(Int64(v_idxprom363), 8)))
                let v_value620: Int64 = try load(v_arrayidx364, Int64.self)
                v_call365 = try dispatch_Int64_Int64_Int64_Int64_Int32_Int64(v_value615, v_vb, v_value620, v_value454, v_value459, v_ch_in_bundle_0)
                (v_j_3, v_ch_in_bundle_2) = (0, 0)
                block = 43
                continue
            case 43: // for.cond366
                let v_channels367: Int64 = try displaced(v_value6, 4)
                let v_value630: Int32 = try load(v_channels367, Int32.self)
                let v_cmp368: Bool = v_j_3 < v_value630
                if v_cmp368 {
                    block = 44
                    continue
                }
                block = 47
                continue
            case 44: // for.body370
                let v_chmuxlist371: Int64 = try displaced(v_value53, 4)
                let v_idxprom372: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx373: Int64 = try displaced(v_chmuxlist371, addOffset(0, scaled(Int64(v_idxprom372), 4)))
                let v_value637: Int32 = try load(v_arrayidx373, Int32.self)
                let v_cmp374: Bool = v_value637 == v_i_3
                if v_cmp374 {
                    block = 45
                    continue
                }
                v_ch_in_bundle_3 = v_ch_in_bundle_2
                block = 46
                continue
            case 45: // if.then376
                let v_idxprom377: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx378: Int64 = try displaced(v_call10, addOffset(0, scaled(Int64(v_idxprom377), 8)))
                let v_value643: Int64 = try load(v_arrayidx378, Int64.self)
                v_inc379 = v_ch_in_bundle_2 &+ 1
                let v_idxprom380: Int64 = Int64(truncatingIfNeeded: v_ch_in_bundle_2)
                let v_arrayidx381: Int64 = try displaced(v_value454, addOffset(0, scaled(Int64(v_idxprom380), 8)))
                try store(v_arrayidx381, Int64(v_value643))
                v_ch_in_bundle_3 = v_inc379
                block = 46
                continue
            case 46: // for.inc383
                v_inc384 = v_j_3 &+ 1
                (v_j_3, v_ch_in_bundle_2) = (v_inc384, v_ch_in_bundle_3)
                block = 43
                continue
            case 47: // for.end385
                let v_residue_type386: Int64 = try displaced(v_value8, 2088)
                let v_idxprom387: Int64 = Int64(truncatingIfNeeded: v_value563)
                let v_arrayidx388: Int64 = try displaced(v_residue_type386, addOffset(0, scaled(Int64(v_idxprom387), 4)))
                let v_value653: Int32 = try load(v_arrayidx388, Int32.self)
                let v_idxprom389: Int64 = Int64(truncatingIfNeeded: v_value653)
                let v_arrayidx390: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom389), 8)))
                let v_value656: Int64 = try load(v_arrayidx390, Int64.self)
                let v_forward: Int64 = try displaced(v_value656, 48)
                let v_value658: Int64 = try load(v_forward, Int64.self)
                let v_residue391: Int64 = try displaced(v_value12, 96)
                let v_value660: Int64 = try load(v_residue391, Int64.self)
                let v_idxprom392: Int64 = Int64(truncatingIfNeeded: v_value563)
                let v_arrayidx393: Int64 = try displaced(v_value660, addOffset(0, scaled(Int64(v_idxprom392), 8)))
                let v_value663: Int64 = try load(v_arrayidx393, Int64.self)
                _ = try dispatch_Int64_Int64_Int64_Int64_Int64_Int32_Int64_Int32_Int32(v_value658, v_value479, v_vb, v_value663, v_value454, v_value459, v_ch_in_bundle_2, v_call365, v_i_3)
                v_inc396 = v_i_3 &+ 1
                v_i_3 = v_inc396
                block = 34
                continue
            case 48: // for.inc398
                v_inc399 = v_k_2 &+ 1
                v_k_2 = v_inc399
                block = 27
                continue
            case 49: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_mapping0_free_info(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_i, 0, 3208, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port_mapping0_inverse(_ v_vb: Int64, _ v_l: Int64) throws -> Int32 {
        var v_ch_in_bundle_0: Int32 = 0
        var v_ch_in_bundle_1: Int32 = 0
        var v_conv3: Int64 = 0
        var v_dec: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc101: Int32 = 0
        var v_inc116: Int32 = 0
        var v_inc180: Int32 = 0
        var v_inc215: Int32 = 0
        var v_inc230: Int32 = 0
        var v_inc66: Int32 = 0
        var v_inc96: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_sub: Int32 = 0
        var v_value23: Int64 = 0
        var v_value248: Int64 = 0
        var v_value257: Int64 = 0
        var v_value270: Float = 0
        var v_value273: Float = 0
        var v_value28: Int64 = 0
        var v_value33: Int64 = 0
        var v_value38: Int64 = 0
        var v_value5: Int64 = 0
        var v_value7: Int64 = 0
        var v_value9: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vd1: Int64 = try displaced(v_vb, 104)
                let v_value3: Int64 = try load(v_vd1, Int64.self)
                let v_vi2: Int64 = try displaced(v_value3, 8)
                v_value5 = try load(v_vi2, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value5, 48)
                v_value7 = try load(v_codec_setup, Int64.self)
                let v_backend_state: Int64 = try displaced(v_value3, 136)
                v_value9 = try load(v_backend_state, Int64.self)
                let v_blocksizes: Int64 = try displaced(v_value7, 0)
                let v_W: Int64 = try displaced(v_vb, 56)
                let v_value12: Int64 = try load(v_W, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value12), 8)))
                let v_value14: Int64 = try load(v_arrayidx, Int64.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value14)
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                try store(v_pcmend, Int32(v_conv))
                v_conv3 = Int64(truncatingIfNeeded: v_conv)
                let v_channels: Int64 = try displaced(v_value5, 4)
                let v_value20: Int32 = try load(v_channels, Int32.self)
                let v_conv4: Int64 = Int64(truncatingIfNeeded: v_value20)
                let v_mul: Int64 = 8 &* v_conv4
                v_value23 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value23)
                let v_channels5: Int64 = try displaced(v_value5, 4)
                let v_value25: Int32 = try load(v_channels5, Int32.self)
                let v_conv6: Int64 = Int64(truncatingIfNeeded: v_value25)
                let v_mul7: Int64 = 4 &* v_conv6
                v_value28 = try allocate(scaled(Int64(v_mul7), 1))
                stack.append(v_value28)
                let v_channels8: Int64 = try displaced(v_value5, 4)
                let v_value30: Int32 = try load(v_channels8, Int32.self)
                let v_conv9: Int64 = Int64(truncatingIfNeeded: v_value30)
                let v_mul10: Int64 = 4 &* v_conv9
                v_value33 = try allocate(scaled(Int64(v_mul10), 1))
                stack.append(v_value33)
                let v_channels11: Int64 = try displaced(v_value5, 4)
                let v_value35: Int32 = try load(v_channels11, Int32.self)
                let v_conv12: Int64 = Int64(truncatingIfNeeded: v_value35)
                let v_mul13: Int64 = 8 &* v_conv12
                v_value38 = try allocate(scaled(Int64(v_mul13), 1))
                stack.append(v_value38)
                v_i_0 = 0
                block = 1
                continue
            case 1: // for.cond
                let v_channels14: Int64 = try displaced(v_value5, 4)
                let v_value46: Int32 = try load(v_channels14, Int32.self)
                let v_cmp: Bool = v_i_0 < v_value46
                if v_cmp {
                    block = 2
                    continue
                }
                v_i_1 = 0
                block = 6
                continue
            case 2: // for.body
                let v_chmuxlist: Int64 = try displaced(v_l, 4)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx16: Int64 = try displaced(v_chmuxlist, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value54: Int32 = try load(v_arrayidx16, Int32.self)
                let v_floor_type: Int64 = try displaced(v_value7, 1320)
                let v_floorsubmap: Int64 = try displaced(v_l, 1028)
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_value54)
                let v_arrayidx18: Int64 = try displaced(v_floorsubmap, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                let v_value59: Int32 = try load(v_arrayidx18, Int32.self)
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_value59)
                let v_arrayidx20: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom19), 4)))
                let v_value62: Int32 = try load(v_arrayidx20, Int32.self)
                let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_value62)
                let v_arrayidx22: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom21), 8)))
                let v_value65: Int64 = try load(v_arrayidx22, Int64.self)
                let v_inverse1: Int64 = try displaced(v_value65, 40)
                let v_value67: Int64 = try load(v_inverse1, Int64.self)
                let v_flr: Int64 = try displaced(v_value9, 88)
                let v_value69: Int64 = try load(v_flr, Int64.self)
                let v_floorsubmap23: Int64 = try displaced(v_l, 1028)
                let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_value54)
                let v_arrayidx25: Int64 = try displaced(v_floorsubmap23, addOffset(0, scaled(Int64(v_idxprom24), 4)))
                let v_value73: Int32 = try load(v_arrayidx25, Int32.self)
                let v_idxprom26: Int64 = Int64(truncatingIfNeeded: v_value73)
                let v_arrayidx27: Int64 = try displaced(v_value69, addOffset(0, scaled(Int64(v_idxprom26), 8)))
                let v_value76: Int64 = try load(v_arrayidx27, Int64.self)
                let v_call: Int64 = try dispatch_Int64_Int64_Int64(v_value67, v_vb, v_value76)
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx29: Int64 = try displaced(v_value38, addOffset(0, scaled(Int64(v_idxprom28), 8)))
                try store(v_arrayidx29, Int64(v_call))
                let v_idxprom30: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx31: Int64 = try displaced(v_value38, addOffset(0, scaled(Int64(v_idxprom30), 8)))
                let v_value83: Int64 = try load(v_arrayidx31, Int64.self)
                let v_tobool: Bool = v_value83 != 0
                if v_tobool {
                    block = 3
                    continue
                }
                block = 4
                continue
            case 3: // if.then
                let v_idxprom32: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx33: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_idxprom32), 4)))
                try store(v_arrayidx33, Int32(1))
                block = 5
                continue
            case 4: // if.else
                let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx35: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                try store(v_arrayidx35, Int32(0))
                block = 5
                continue
            case 5: // if.end
                let v_pcm: Int64 = try displaced(v_vb, 0)
                let v_value97: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx37: Int64 = try displaced(v_value97, addOffset(0, scaled(Int64(v_idxprom36), 8)))
                let v_value100: Int64 = try load(v_arrayidx37, Int64.self)
                let v_mul38: Int64 = 4 &* v_conv3
                let v_div: Int64 = try Int64(bitPattern: signedDivision(UInt64(bitPattern: v_mul38), UInt64(bitPattern: 2), remainder: false))
                try port_llvm_memset_p0_i64(v_value100, 0, v_div, false)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 6: // for.cond39
                let v_coupling_steps: Int64 = try displaced(v_l, 1156)
                let v_value110: Int32 = try load(v_coupling_steps, Int32.self)
                let v_cmp40: Bool = v_i_1 < v_value110
                if v_cmp40 {
                    block = 7
                    continue
                }
                v_i_2 = 0
                block = 11
                continue
            case 7: // for.body42
                let v_coupling_mag: Int64 = try displaced(v_l, 1160)
                let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx44: Int64 = try displaced(v_coupling_mag, addOffset(0, scaled(Int64(v_idxprom43), 4)))
                let v_value118: Int32 = try load(v_arrayidx44, Int32.self)
                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_value118)
                let v_arrayidx46: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_idxprom45), 4)))
                let v_value121: Int32 = try load(v_arrayidx46, Int32.self)
                let v_tobool47: Bool = v_value121 != 0
                if v_tobool47 {
                    block = 9
                    continue
                }
                block = 8
                continue
            case 8: // lor.lhs.false
                let v_coupling_ang: Int64 = try displaced(v_l, 2184)
                let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx49: Int64 = try displaced(v_coupling_ang, addOffset(0, scaled(Int64(v_idxprom48), 4)))
                let v_value129: Int32 = try load(v_arrayidx49, Int32.self)
                let v_idxprom50: Int64 = Int64(truncatingIfNeeded: v_value129)
                let v_arrayidx51: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_idxprom50), 4)))
                let v_value132: Int32 = try load(v_arrayidx51, Int32.self)
                let v_tobool52: Bool = v_value132 != 0
                if v_tobool52 {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then53
                let v_coupling_mag54: Int64 = try displaced(v_l, 1160)
                let v_idxprom55: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx56: Int64 = try displaced(v_coupling_mag54, addOffset(0, scaled(Int64(v_idxprom55), 4)))
                let v_value138: Int32 = try load(v_arrayidx56, Int32.self)
                let v_idxprom57: Int64 = Int64(truncatingIfNeeded: v_value138)
                let v_arrayidx58: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_idxprom57), 4)))
                try store(v_arrayidx58, Int32(1))
                let v_coupling_ang59: Int64 = try displaced(v_l, 2184)
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx61: Int64 = try displaced(v_coupling_ang59, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                let v_value145: Int32 = try load(v_arrayidx61, Int32.self)
                let v_idxprom62: Int64 = Int64(truncatingIfNeeded: v_value145)
                let v_arrayidx63: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_idxprom62), 4)))
                try store(v_arrayidx63, Int32(1))
                block = 10
                continue
            case 10: // for.inc65
                v_inc66 = v_i_1 &+ 1
                v_i_1 = v_inc66
                block = 6
                continue
            case 11: // for.cond68
                let v_submaps: Int64 = try displaced(v_l, 0)
                let v_value155: Int32 = try load(v_submaps, Int32.self)
                let v_cmp69: Bool = v_i_2 < v_value155
                if v_cmp69 {
                    (v_ch_in_bundle_0, v_j_0) = (0, 0)
                    block = 12
                    continue
                }
                block = 20
                continue
            case 12: // for.cond72
                let v_channels73: Int64 = try displaced(v_value5, 4)
                let v_value166: Int32 = try load(v_channels73, Int32.self)
                let v_cmp74: Bool = v_j_0 < v_value166
                if v_cmp74 {
                    block = 13
                    continue
                }
                block = 19
                continue
            case 13: // for.body76
                let v_chmuxlist77: Int64 = try displaced(v_l, 4)
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx79: Int64 = try displaced(v_chmuxlist77, addOffset(0, scaled(Int64(v_idxprom78), 4)))
                let v_value173: Int32 = try load(v_arrayidx79, Int32.self)
                let v_cmp80: Bool = v_value173 == v_i_2
                if v_cmp80 {
                    block = 14
                    continue
                }
                v_ch_in_bundle_1 = v_ch_in_bundle_0
                block = 18
                continue
            case 14: // if.then82
                let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx84: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                let v_value179: Int32 = try load(v_arrayidx84, Int32.self)
                let v_tobool85: Bool = v_value179 != 0
                if v_tobool85 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then86
                let v_idxprom87: Int64 = Int64(truncatingIfNeeded: v_ch_in_bundle_0)
                let v_arrayidx88: Int64 = try displaced(v_value28, addOffset(0, scaled(Int64(v_idxprom87), 4)))
                try store(v_arrayidx88, Int32(1))
                block = 17
                continue
            case 16: // if.else89
                let v_idxprom90: Int64 = Int64(truncatingIfNeeded: v_ch_in_bundle_0)
                let v_arrayidx91: Int64 = try displaced(v_value28, addOffset(0, scaled(Int64(v_idxprom90), 4)))
                try store(v_arrayidx91, Int32(0))
                block = 17
                continue
            case 17: // if.end92
                let v_pcm93: Int64 = try displaced(v_vb, 0)
                let v_value194: Int64 = try load(v_pcm93, Int64.self)
                let v_idxprom94: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx95: Int64 = try displaced(v_value194, addOffset(0, scaled(Int64(v_idxprom94), 8)))
                let v_value197: Int64 = try load(v_arrayidx95, Int64.self)
                v_inc96 = v_ch_in_bundle_0 &+ 1
                let v_idxprom97: Int64 = Int64(truncatingIfNeeded: v_ch_in_bundle_0)
                let v_arrayidx98: Int64 = try displaced(v_value23, addOffset(0, scaled(Int64(v_idxprom97), 8)))
                try store(v_arrayidx98, Int64(v_value197))
                v_ch_in_bundle_1 = v_inc96
                block = 18
                continue
            case 18: // for.inc100
                v_inc101 = v_j_0 &+ 1
                (v_ch_in_bundle_0, v_j_0) = (v_ch_in_bundle_1, v_inc101)
                block = 12
                continue
            case 19: // for.end102
                let v_residue_type: Int64 = try displaced(v_value7, 2088)
                let v_residuesubmap: Int64 = try displaced(v_l, 1092)
                let v_idxprom103: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx104: Int64 = try displaced(v_residuesubmap, addOffset(0, scaled(Int64(v_idxprom103), 4)))
                let v_value208: Int32 = try load(v_arrayidx104, Int32.self)
                let v_idxprom105: Int64 = Int64(truncatingIfNeeded: v_value208)
                let v_arrayidx106: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom105), 4)))
                let v_value211: Int32 = try load(v_arrayidx106, Int32.self)
                let v_idxprom107: Int64 = Int64(truncatingIfNeeded: v_value211)
                let v_arrayidx108: Int64 = try displaced((tableBase + 25632), addOffset(0, scaled(Int64(v_idxprom107), 8)))
                let v_value214: Int64 = try load(v_arrayidx108, Int64.self)
                let v_inverse: Int64 = try displaced(v_value214, 56)
                let v_value216: Int64 = try load(v_inverse, Int64.self)
                let v_residue: Int64 = try displaced(v_value9, 96)
                let v_value218: Int64 = try load(v_residue, Int64.self)
                let v_residuesubmap109: Int64 = try displaced(v_l, 1092)
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx111: Int64 = try displaced(v_residuesubmap109, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                let v_value222: Int32 = try load(v_arrayidx111, Int32.self)
                let v_idxprom112: Int64 = Int64(truncatingIfNeeded: v_value222)
                let v_arrayidx113: Int64 = try displaced(v_value218, addOffset(0, scaled(Int64(v_idxprom112), 8)))
                let v_value225: Int64 = try load(v_arrayidx113, Int64.self)
                _ = try dispatch_Int64_Int64_Int64_Int64_Int32_Int32(v_value216, v_vb, v_value225, v_value23, v_value28, v_ch_in_bundle_0)
                v_inc116 = v_i_2 &+ 1
                v_i_2 = v_inc116
                block = 11
                continue
            case 20: // for.end117
                let v_coupling_steps118: Int64 = try displaced(v_l, 1156)
                let v_value229: Int32 = try load(v_coupling_steps118, Int32.self)
                v_sub = v_value229 &- 1
                v_i_3 = v_sub
                block = 21
                continue
            case 21: // for.cond119
                let v_cmp120: Bool = v_i_3 >= 0
                if v_cmp120 {
                    block = 22
                    continue
                }
                v_i_4 = 0
                block = 33
                continue
            case 22: // for.body122
                let v_pcm123: Int64 = try displaced(v_vb, 0)
                let v_value241: Int64 = try load(v_pcm123, Int64.self)
                let v_coupling_mag124: Int64 = try displaced(v_l, 1160)
                let v_idxprom125: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx126: Int64 = try displaced(v_coupling_mag124, addOffset(0, scaled(Int64(v_idxprom125), 4)))
                let v_value245: Int32 = try load(v_arrayidx126, Int32.self)
                let v_idxprom127: Int64 = Int64(truncatingIfNeeded: v_value245)
                let v_arrayidx128: Int64 = try displaced(v_value241, addOffset(0, scaled(Int64(v_idxprom127), 8)))
                v_value248 = try load(v_arrayidx128, Int64.self)
                let v_pcm129: Int64 = try displaced(v_vb, 0)
                let v_value250: Int64 = try load(v_pcm129, Int64.self)
                let v_coupling_ang130: Int64 = try displaced(v_l, 2184)
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx132: Int64 = try displaced(v_coupling_ang130, addOffset(0, scaled(Int64(v_idxprom131), 4)))
                let v_value254: Int32 = try load(v_arrayidx132, Int32.self)
                let v_idxprom133: Int64 = Int64(truncatingIfNeeded: v_value254)
                let v_arrayidx134: Int64 = try displaced(v_value250, addOffset(0, scaled(Int64(v_idxprom133), 8)))
                v_value257 = try load(v_arrayidx134, Int64.self)
                v_j_1 = 0
                block = 23
                continue
            case 23: // for.cond135
                let v_conv136: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_div137: Int64 = try signedDivision(v_conv3, 2, remainder: false)
                let v_cmp138: Bool = v_conv136 < v_div137
                if v_cmp138 {
                    block = 24
                    continue
                }
                block = 32
                continue
            case 24: // for.body140
                let v_idxprom141: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx142: Int64 = try displaced(v_value248, addOffset(0, scaled(Int64(v_idxprom141), 4)))
                v_value270 = try load(v_arrayidx142, Float.self)
                let v_idxprom143: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx144: Int64 = try displaced(v_value257, addOffset(0, scaled(Int64(v_idxprom143), 4)))
                v_value273 = try load(v_arrayidx144, Float.self)
                let v_cmp145: Bool = v_value270 > Float(bitPattern: 0)
                if v_cmp145 {
                    block = 25
                    continue
                }
                block = 28
                continue
            case 25: // if.then147
                let v_cmp148: Bool = v_value273 > Float(bitPattern: 0)
                if v_cmp148 {
                    block = 26
                    continue
                }
                block = 27
                continue
            case 26: // if.then150
                let v_idxprom151: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx152: Int64 = try displaced(v_value248, addOffset(0, scaled(Int64(v_idxprom151), 4)))
                try store(v_arrayidx152, Float(v_value270))
                let v_sub153: Float = v_value270 - v_value273
                let v_idxprom154: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx155: Int64 = try displaced(v_value257, addOffset(0, scaled(Int64(v_idxprom154), 4)))
                try store(v_arrayidx155, Float(v_sub153))
                block = 31
                continue
            case 27: // if.else156
                let v_idxprom157: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx158: Int64 = try displaced(v_value257, addOffset(0, scaled(Int64(v_idxprom157), 4)))
                try store(v_arrayidx158, Float(v_value270))
                let v_add: Float = v_value270 + v_value273
                let v_idxprom159: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx160: Int64 = try displaced(v_value248, addOffset(0, scaled(Int64(v_idxprom159), 4)))
                try store(v_arrayidx160, Float(v_add))
                block = 31
                continue
            case 28: // if.else162
                let v_cmp163: Bool = v_value273 > Float(bitPattern: 0)
                if v_cmp163 {
                    block = 29
                    continue
                }
                block = 30
                continue
            case 29: // if.then165
                let v_idxprom166: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx167: Int64 = try displaced(v_value248, addOffset(0, scaled(Int64(v_idxprom166), 4)))
                try store(v_arrayidx167, Float(v_value270))
                let v_add168: Float = v_value270 + v_value273
                let v_idxprom169: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx170: Int64 = try displaced(v_value257, addOffset(0, scaled(Int64(v_idxprom169), 4)))
                try store(v_arrayidx170, Float(v_add168))
                block = 31
                continue
            case 30: // if.else171
                let v_idxprom172: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx173: Int64 = try displaced(v_value257, addOffset(0, scaled(Int64(v_idxprom172), 4)))
                try store(v_arrayidx173, Float(v_value270))
                let v_sub174: Float = v_value270 - v_value273
                let v_idxprom175: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx176: Int64 = try displaced(v_value248, addOffset(0, scaled(Int64(v_idxprom175), 4)))
                try store(v_arrayidx176, Float(v_sub174))
                block = 31
                continue
            case 31: // for.inc179
                v_inc180 = v_j_1 &+ 1
                v_j_1 = v_inc180
                block = 23
                continue
            case 32: // for.inc182
                v_dec = v_i_3 &+ -1
                v_i_3 = v_dec
                block = 21
                continue
            case 33: // for.cond184
                let v_channels185: Int64 = try displaced(v_value5, 4)
                let v_value324: Int32 = try load(v_channels185, Int32.self)
                let v_cmp186: Bool = v_i_4 < v_value324
                if v_cmp186 {
                    block = 34
                    continue
                }
                v_i_5 = 0
                block = 35
                continue
            case 34: // for.body188
                let v_pcm190: Int64 = try displaced(v_vb, 0)
                let v_value329: Int64 = try load(v_pcm190, Int64.self)
                let v_idxprom191: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx192: Int64 = try displaced(v_value329, addOffset(0, scaled(Int64(v_idxprom191), 8)))
                let v_value332: Int64 = try load(v_arrayidx192, Int64.self)
                let v_chmuxlist194: Int64 = try displaced(v_l, 4)
                let v_idxprom195: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx196: Int64 = try displaced(v_chmuxlist194, addOffset(0, scaled(Int64(v_idxprom195), 4)))
                let v_value336: Int32 = try load(v_arrayidx196, Int32.self)
                let v_floor_type197: Int64 = try displaced(v_value7, 1320)
                let v_floorsubmap198: Int64 = try displaced(v_l, 1028)
                let v_idxprom199: Int64 = Int64(truncatingIfNeeded: v_value336)
                let v_arrayidx200: Int64 = try displaced(v_floorsubmap198, addOffset(0, scaled(Int64(v_idxprom199), 4)))
                let v_value341: Int32 = try load(v_arrayidx200, Int32.self)
                let v_idxprom201: Int64 = Int64(truncatingIfNeeded: v_value341)
                let v_arrayidx202: Int64 = try displaced(v_floor_type197, addOffset(0, scaled(Int64(v_idxprom201), 4)))
                let v_value344: Int32 = try load(v_arrayidx202, Int32.self)
                let v_idxprom203: Int64 = Int64(truncatingIfNeeded: v_value344)
                let v_arrayidx204: Int64 = try displaced((tableBase + 25616), addOffset(0, scaled(Int64(v_idxprom203), 8)))
                let v_value347: Int64 = try load(v_arrayidx204, Int64.self)
                let v_inverse2: Int64 = try displaced(v_value347, 48)
                let v_value349: Int64 = try load(v_inverse2, Int64.self)
                let v_flr205: Int64 = try displaced(v_value9, 88)
                let v_value351: Int64 = try load(v_flr205, Int64.self)
                let v_floorsubmap206: Int64 = try displaced(v_l, 1028)
                let v_idxprom207: Int64 = Int64(truncatingIfNeeded: v_value336)
                let v_arrayidx208: Int64 = try displaced(v_floorsubmap206, addOffset(0, scaled(Int64(v_idxprom207), 4)))
                let v_value355: Int32 = try load(v_arrayidx208, Int32.self)
                let v_idxprom209: Int64 = Int64(truncatingIfNeeded: v_value355)
                let v_arrayidx210: Int64 = try displaced(v_value351, addOffset(0, scaled(Int64(v_idxprom209), 8)))
                let v_value358: Int64 = try load(v_arrayidx210, Int64.self)
                let v_idxprom211: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx212: Int64 = try displaced(v_value38, addOffset(0, scaled(Int64(v_idxprom211), 8)))
                let v_value361: Int64 = try load(v_arrayidx212, Int64.self)
                _ = try dispatch_Int64_Int64_Int64_Int64_Int32(v_value349, v_vb, v_value358, v_value361, v_value332)
                v_inc215 = v_i_4 &+ 1
                v_i_4 = v_inc215
                block = 33
                continue
            case 35: // for.cond217
                let v_channels218: Int64 = try displaced(v_value5, 4)
                let v_value368: Int32 = try load(v_channels218, Int32.self)
                let v_cmp219: Bool = v_i_5 < v_value368
                if v_cmp219 {
                    block = 36
                    continue
                }
                block = 37
                continue
            case 36: // for.body221
                let v_pcm223: Int64 = try displaced(v_vb, 0)
                let v_value373: Int64 = try load(v_pcm223, Int64.self)
                let v_idxprom224: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx225: Int64 = try displaced(v_value373, addOffset(0, scaled(Int64(v_idxprom224), 8)))
                let v_value376: Int64 = try load(v_arrayidx225, Int64.self)
                let v_transform: Int64 = try displaced(v_value9, 16)
                let v_W226: Int64 = try displaced(v_vb, 56)
                let v_value379: Int64 = try load(v_W226, Int64.self)
                let v_arrayidx227: Int64 = try displaced(v_transform, addOffset(0, scaled(Int64(v_value379), 8)))
                let v_value381: Int64 = try load(v_arrayidx227, Int64.self)
                let v_arrayidx228: Int64 = try displaced(v_value381, 0)
                let v_value383: Int64 = try load(v_arrayidx228, Int64.self)
                try port_mdct_backward(v_value383, v_value376, v_value376)
                v_inc230 = v_i_5 &+ 1
                v_i_5 = v_inc230
                block = 35
                continue
            case 37: // for.end231
                return 0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_mapping0_pack(_ v_vi: Int64, _ v_vm: Int64, _ v_opb: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc34: Int32 = 0
        var v_inc49: Int32 = 0
        let v_submaps: Int64 = try displaced(v_vm, 0)
        let v_value4: Int32 = try load(v_submaps, Int32.self)
        let v_cmp: Bool = v_value4 > 1
        if v_cmp {
            try port_oggpack_write(v_opb, 1, 1)
            let v_submaps1: Int64 = try displaced(v_vm, 0)
            let v_value13: Int32 = try load(v_submaps1, Int32.self)
            let v_sub: Int32 = v_value13 &- 1
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_sub)
            try port_oggpack_write(v_opb, v_conv, 4)
        } else {
            try port_oggpack_write(v_opb, 0, 1)
        }
        let v_coupling_steps: Int64 = try displaced(v_vm, 1156)
        let v_value22: Int32 = try load(v_coupling_steps, Int32.self)
        let v_cmp2: Bool = v_value22 > 0
        if v_cmp2 {
            try port_oggpack_write(v_opb, 1, 1)
            let v_coupling_steps5: Int64 = try displaced(v_vm, 1156)
            let v_value29: Int32 = try load(v_coupling_steps5, Int32.self)
            let v_sub6: Int32 = v_value29 &- 1
            let v_conv7: Int64 = Int64(truncatingIfNeeded: v_sub6)
            try port_oggpack_write(v_opb, v_conv7, 8)
            v_i_0 = 0
            loop5: while true {
                let v_coupling_steps8: Int64 = try displaced(v_vm, 1156)
                let v_value39: Int32 = try load(v_coupling_steps8, Int32.self)
                let v_cmp9: Bool = v_i_0 < v_value39
                if v_cmp9 {
                    let v_coupling_mag: Int64 = try displaced(v_vm, 1160)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx: Int64 = try displaced(v_coupling_mag, addOffset(0, scaled(Int64(v_idxprom), 4)))
                    let v_value46: Int32 = try load(v_arrayidx, Int32.self)
                    let v_conv11: Int64 = Int64(truncatingIfNeeded: v_value46)
                    let v_channels: Int64 = try displaced(v_vi, 4)
                    let v_value49: Int32 = try load(v_channels, Int32.self)
                    let v_sub12: Int32 = v_value49 &- 1
                    let v_call: Int32 = try port_ov_ilog(v_sub12)
                    try port_oggpack_write(v_opb, v_conv11, v_call)
                    let v_coupling_ang: Int64 = try displaced(v_vm, 2184)
                    let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx14: Int64 = try displaced(v_coupling_ang, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                    let v_value57: Int32 = try load(v_arrayidx14, Int32.self)
                    let v_conv15: Int64 = Int64(truncatingIfNeeded: v_value57)
                    let v_channels16: Int64 = try displaced(v_vi, 4)
                    let v_value60: Int32 = try load(v_channels16, Int32.self)
                    let v_sub17: Int32 = v_value60 &- 1
                    let v_call18: Int32 = try port_ov_ilog(v_sub17)
                    try port_oggpack_write(v_opb, v_conv15, v_call18)
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop5
                } else {
                    break loop5
                }
            }
        } else {
            try port_oggpack_write(v_opb, 0, 1)
        }
        try port_oggpack_write(v_opb, 0, 2)
        let v_submaps21: Int64 = try displaced(v_vm, 0)
        let v_value69: Int32 = try load(v_submaps21, Int32.self)
        let v_cmp22: Bool = v_value69 > 1
        if v_cmp22 {
            v_i_1 = 0
            loop9: while true {
                let v_channels26: Int64 = try displaced(v_vi, 4)
                let v_value78: Int32 = try load(v_channels26, Int32.self)
                let v_cmp27: Bool = v_i_1 < v_value78
                if v_cmp27 {
                    let v_chmuxlist: Int64 = try displaced(v_vm, 4)
                    let v_idxprom30: Int64 = Int64(truncatingIfNeeded: v_i_1)
                    let v_arrayidx31: Int64 = try displaced(v_chmuxlist, addOffset(0, scaled(Int64(v_idxprom30), 4)))
                    let v_value84: Int32 = try load(v_arrayidx31, Int32.self)
                    let v_conv32: Int64 = Int64(truncatingIfNeeded: v_value84)
                    try port_oggpack_write(v_opb, v_conv32, 4)
                    v_inc34 = v_i_1 &+ 1
                    v_i_1 = v_inc34
                    continue loop9
                } else {
                    break loop9
                }
            }
        } else {
        }
        v_i_2 = 0
        loop12: while true {
            let v_submaps38: Int64 = try displaced(v_vm, 0)
            let v_value94: Int32 = try load(v_submaps38, Int32.self)
            let v_cmp39: Bool = v_i_2 < v_value94
            if v_cmp39 {
                try port_oggpack_write(v_opb, 0, 8)
                let v_floorsubmap: Int64 = try displaced(v_vm, 1028)
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx43: Int64 = try displaced(v_floorsubmap, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                let v_value102: Int32 = try load(v_arrayidx43, Int32.self)
                let v_conv44: Int64 = Int64(truncatingIfNeeded: v_value102)
                try port_oggpack_write(v_opb, v_conv44, 8)
                let v_residuesubmap: Int64 = try displaced(v_vm, 1092)
                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx46: Int64 = try displaced(v_residuesubmap, addOffset(0, scaled(Int64(v_idxprom45), 4)))
                let v_value108: Int32 = try load(v_arrayidx46, Int32.self)
                let v_conv47: Int64 = Int64(truncatingIfNeeded: v_value108)
                try port_oggpack_write(v_opb, v_conv47, 8)
                v_inc49 = v_i_2 &+ 1
                v_i_2 = v_inc49
                continue loop12
            } else {
                break loop12
            }
        }
        return
    }

    func port_mapping0_unpack(_ v_vi: Int64, _ v_opb: Int64) throws -> Int64 {
        var v_call: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv17: Int32 = 0
        var v_conv38: Int32 = 0
        var v_conv43: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc141: Int32 = 0
        var v_inc97: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_value5: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_call = try port_calloc(1, 3208)
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value5 = try load(v_codec_setup, Int64.self)
                let v_channels: Int64 = try displaced(v_vi, 4)
                let v_value7: Int32 = try load(v_channels, Int32.self)
                let v_cmp: Bool = v_value7 <= 0
                if v_cmp {
                    block = 26
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_call1: Int64 = try port_oggpack_read(v_opb, 1)
                v_conv = Int32(truncatingIfNeeded: v_call1)
                let v_cmp2: Bool = v_conv < 0
                if v_cmp2 {
                    block = 26
                    continue
                }
                block = 2
                continue
            case 2: // if.end5
                let v_tobool: Bool = v_conv != 0
                if v_tobool {
                    block = 3
                    continue
                }
                block = 4
                continue
            case 3: // if.then6
                let v_call7: Int64 = try port_oggpack_read(v_opb, 4)
                let v_add: Int64 = v_call7 &+ 1
                let v_conv8: Int32 = Int32(truncatingIfNeeded: v_add)
                let v_submaps: Int64 = try displaced(v_call, 0)
                try store(v_submaps, Int32(v_conv8))
                let v_submaps9: Int64 = try displaced(v_call, 0)
                let v_value29: Int32 = try load(v_submaps9, Int32.self)
                let v_cmp10: Bool = v_value29 <= 0
                if v_cmp10 {
                    block = 26
                    continue
                }
                block = 5
                continue
            case 4: // if.else
                let v_submaps14: Int64 = try displaced(v_call, 0)
                try store(v_submaps14, Int32(1))
                block = 5
                continue
            case 5: // if.end15
                let v_call16: Int64 = try port_oggpack_read(v_opb, 1)
                v_conv17 = Int32(truncatingIfNeeded: v_call16)
                let v_cmp18: Bool = v_conv17 < 0
                if v_cmp18 {
                    block = 26
                    continue
                }
                block = 6
                continue
            case 6: // if.end21
                let v_tobool22: Bool = v_conv17 != 0
                if v_tobool22 {
                    block = 7
                    continue
                }
                block = 13
                continue
            case 7: // if.then23
                let v_call24: Int64 = try port_oggpack_read(v_opb, 8)
                let v_add25: Int64 = v_call24 &+ 1
                let v_conv26: Int32 = Int32(truncatingIfNeeded: v_add25)
                let v_coupling_steps: Int64 = try displaced(v_call, 1156)
                try store(v_coupling_steps, Int32(v_conv26))
                let v_coupling_steps27: Int64 = try displaced(v_call, 1156)
                let v_value51: Int32 = try load(v_coupling_steps27, Int32.self)
                let v_cmp28: Bool = v_value51 <= 0
                if v_cmp28 {
                    block = 26
                    continue
                }
                v_i_0 = 0
                block = 8
                continue
            case 8: // for.cond
                let v_coupling_steps32: Int64 = try displaced(v_call, 1156)
                let v_value59: Int32 = try load(v_coupling_steps32, Int32.self)
                let v_cmp33: Bool = v_i_0 < v_value59
                if v_cmp33 {
                    block = 9
                    continue
                }
                block = 13
                continue
            case 9: // for.body
                let v_channels35: Int64 = try displaced(v_vi, 4)
                let v_value64: Int32 = try load(v_channels35, Int32.self)
                let v_sub: Int32 = v_value64 &- 1
                let v_call36: Int32 = try port_ov_ilog(v_sub)
                let v_call37: Int64 = try port_oggpack_read(v_opb, v_call36)
                v_conv38 = Int32(truncatingIfNeeded: v_call37)
                let v_coupling_mag: Int64 = try displaced(v_call, 1160)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_coupling_mag, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx, Int32(v_conv38))
                let v_channels39: Int64 = try displaced(v_vi, 4)
                let v_value75: Int32 = try load(v_channels39, Int32.self)
                let v_sub40: Int32 = v_value75 &- 1
                let v_call41: Int32 = try port_ov_ilog(v_sub40)
                let v_call42: Int64 = try port_oggpack_read(v_opb, v_call41)
                v_conv43 = Int32(truncatingIfNeeded: v_call42)
                let v_coupling_ang: Int64 = try displaced(v_call, 2184)
                let v_idxprom44: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx45: Int64 = try displaced(v_coupling_ang, addOffset(0, scaled(Int64(v_idxprom44), 4)))
                try store(v_arrayidx45, Int32(v_conv43))
                let v_cmp46: Bool = v_conv38 < 0
                let v_cmp48: Bool = v_conv43 < 0
                let v_or_cond: Bool = v_cmp46 ? true : v_cmp48
                let v_cmp51: Bool = v_conv38 == v_conv43
                let v_or_cond62: Bool = v_or_cond ? true : v_cmp51
                if v_or_cond62 {
                    block = 26
                    continue
                }
                block = 10
                continue
            case 10: // lor.lhs.false53
                let v_channels54: Int64 = try displaced(v_vi, 4)
                let v_value92: Int32 = try load(v_channels54, Int32.self)
                let v_cmp55: Bool = v_conv38 >= v_value92
                if v_cmp55 {
                    block = 26
                    continue
                }
                block = 11
                continue
            case 11: // lor.lhs.false57
                let v_channels58: Int64 = try displaced(v_vi, 4)
                let v_value97: Int32 = try load(v_channels58, Int32.self)
                let v_cmp59: Bool = v_conv43 >= v_value97
                if v_cmp59 {
                    block = 26
                    continue
                }
                block = 12
                continue
            case 12: // for.inc
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 8
                continue
            case 13: // if.end63
                let v_call64: Int64 = try port_oggpack_read(v_opb, 2)
                let v_cmp65: Bool = v_call64 != 0
                if v_cmp65 {
                    block = 26
                    continue
                }
                block = 14
                continue
            case 14: // if.end68
                let v_submaps69: Int64 = try displaced(v_call, 0)
                let v_value106: Int32 = try load(v_submaps69, Int32.self)
                let v_cmp70: Bool = v_value106 > 1
                if v_cmp70 {
                    v_i_1 = 0
                    block = 15
                    continue
                }
                block = 19
                continue
            case 15: // for.cond73
                let v_channels74: Int64 = try displaced(v_vi, 4)
                let v_value115: Int32 = try load(v_channels74, Int32.self)
                let v_cmp75: Bool = v_i_1 < v_value115
                if v_cmp75 {
                    block = 16
                    continue
                }
                block = 19
                continue
            case 16: // for.body77
                let v_call78: Int64 = try port_oggpack_read(v_opb, 4)
                let v_conv79: Int32 = Int32(truncatingIfNeeded: v_call78)
                let v_chmuxlist: Int64 = try displaced(v_call, 4)
                let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx81: Int64 = try displaced(v_chmuxlist, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                try store(v_arrayidx81, Int32(v_conv79))
                let v_chmuxlist82: Int64 = try displaced(v_call, 4)
                let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx84: Int64 = try displaced(v_chmuxlist82, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                let v_value128: Int32 = try load(v_arrayidx84, Int32.self)
                let v_submaps85: Int64 = try displaced(v_call, 0)
                let v_value130: Int32 = try load(v_submaps85, Int32.self)
                let v_cmp86: Bool = v_value128 >= v_value130
                if v_cmp86 {
                    block = 26
                    continue
                }
                block = 17
                continue
            case 17: // lor.lhs.false88
                let v_chmuxlist89: Int64 = try displaced(v_call, 4)
                let v_idxprom90: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx91: Int64 = try displaced(v_chmuxlist89, addOffset(0, scaled(Int64(v_idxprom90), 4)))
                let v_value137: Int32 = try load(v_arrayidx91, Int32.self)
                let v_cmp92: Bool = v_value137 < 0
                if v_cmp92 {
                    block = 26
                    continue
                }
                block = 18
                continue
            case 18: // for.inc96
                v_inc97 = v_i_1 &+ 1
                v_i_1 = v_inc97
                block = 15
                continue
            case 19: // if.end99
                v_i_2 = 0
                block = 20
                continue
            case 20: // for.cond100
                let v_submaps101: Int64 = try displaced(v_call, 0)
                let v_value147: Int32 = try load(v_submaps101, Int32.self)
                let v_cmp102: Bool = v_i_2 < v_value147
                if v_cmp102 {
                    block = 21
                    continue
                }
                v_retval_0 = v_call
                block = 27
                continue
            case 21: // for.body104
                _ = try port_oggpack_read(v_opb, 8)
                let v_call106: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv107: Int32 = Int32(truncatingIfNeeded: v_call106)
                let v_floorsubmap: Int64 = try displaced(v_call, 1028)
                let v_idxprom108: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx109: Int64 = try displaced(v_floorsubmap, addOffset(0, scaled(Int64(v_idxprom108), 4)))
                try store(v_arrayidx109, Int32(v_conv107))
                let v_floorsubmap110: Int64 = try displaced(v_call, 1028)
                let v_idxprom111: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx112: Int64 = try displaced(v_floorsubmap110, addOffset(0, scaled(Int64(v_idxprom111), 4)))
                let v_value162: Int32 = try load(v_arrayidx112, Int32.self)
                let v_floors: Int64 = try displaced(v_value5, 24)
                let v_value164: Int32 = try load(v_floors, Int32.self)
                let v_cmp113: Bool = v_value162 >= v_value164
                if v_cmp113 {
                    block = 26
                    continue
                }
                block = 22
                continue
            case 22: // lor.lhs.false115
                let v_floorsubmap116: Int64 = try displaced(v_call, 1028)
                let v_idxprom117: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx118: Int64 = try displaced(v_floorsubmap116, addOffset(0, scaled(Int64(v_idxprom117), 4)))
                let v_value171: Int32 = try load(v_arrayidx118, Int32.self)
                let v_cmp119: Bool = v_value171 < 0
                if v_cmp119 {
                    block = 26
                    continue
                }
                block = 23
                continue
            case 23: // if.end122
                let v_call123: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv124: Int32 = Int32(truncatingIfNeeded: v_call123)
                let v_residuesubmap: Int64 = try displaced(v_call, 1092)
                let v_idxprom125: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx126: Int64 = try displaced(v_residuesubmap, addOffset(0, scaled(Int64(v_idxprom125), 4)))
                try store(v_arrayidx126, Int32(v_conv124))
                let v_residuesubmap127: Int64 = try displaced(v_call, 1092)
                let v_idxprom128: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx129: Int64 = try displaced(v_residuesubmap127, addOffset(0, scaled(Int64(v_idxprom128), 4)))
                let v_value184: Int32 = try load(v_arrayidx129, Int32.self)
                let v_residues: Int64 = try displaced(v_value5, 28)
                let v_value186: Int32 = try load(v_residues, Int32.self)
                let v_cmp130: Bool = v_value184 >= v_value186
                if v_cmp130 {
                    block = 26
                    continue
                }
                block = 24
                continue
            case 24: // lor.lhs.false132
                let v_residuesubmap133: Int64 = try displaced(v_call, 1092)
                let v_idxprom134: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx135: Int64 = try displaced(v_residuesubmap133, addOffset(0, scaled(Int64(v_idxprom134), 4)))
                let v_value193: Int32 = try load(v_arrayidx135, Int32.self)
                let v_cmp136: Bool = v_value193 < 0
                if v_cmp136 {
                    block = 26
                    continue
                }
                block = 25
                continue
            case 25: // for.inc140
                v_inc141 = v_i_2 &+ 1
                v_i_2 = v_inc141
                block = 20
                continue
            case 26: // err_out
                try port_mapping0_free_info(v_call)
                v_retval_0 = 0
                block = 27
                continue
            case 27: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }
}
