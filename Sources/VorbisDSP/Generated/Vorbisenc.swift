// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/vorbisenc.c
extension Kernel {
    func port_book_dup_or_new(_ v_ci: Int64, _ v_book: Int64) throws -> Int32 {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value23: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_i_0 = 0
                block = 1
                continue
            case 1: // for.cond
                let v_books: Int64 = try displaced(v_ci, 32)
                let v_value9: Int32 = try load(v_books, Int32.self)
                let v_cmp: Bool = v_i_0 < v_value9
                if v_cmp {
                    block = 2
                    continue
                }
                block = 4
                continue
            case 2: // for.body
                let v_book_param: Int64 = try displaced(v_ci, 2856)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value17: Int64 = try load(v_arrayidx, Int64.self)
                let v_cmp1: Bool = v_value17 == v_book
                if v_cmp1 {
                    v_retval_0 = v_i_0
                    block = 5
                    continue
                }
                block = 3
                continue
            case 3: // for.inc
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 4: // for.end
                let v_books2: Int64 = try displaced(v_ci, 32)
                v_value23 = try load(v_books2, Int32.self)
                let v_inc3: Int32 = v_value23 &+ 1
                try store(v_books2, Int32(v_inc3))
                v_retval_0 = v_value23
                block = 5
                continue
            case 5: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_get_setup_template(_ v_ch: Int64, _ v_srate: Int64, _ v_req: Double, _ v_q_or_bitrate: Int32, _ v_base_setting: Int64) throws -> Int64 {
        var v_cond: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc42: Int32 = 0
        var v_inc57: Int32 = 0
        var v_inc83: Int32 = 0
        var v_j_0: Int32 = 0
        var v_req_addr_0: Double = 0
        var v_retval_0: Int64 = 0
        var v_value151: Int64 = 0
        var v_value63: Int32 = 0
        var v_value72: Int64 = 0
        var v_value79: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_tobool: Bool = v_q_or_bitrate != 0
                let v_conv: Double = Double(v_ch)
                let v_div: Double = v_req / v_conv
                v_req_addr_0 = v_tobool ? v_div : v_req
                v_i_0 = 0
                block = 1
                continue
            case 1: // while.cond
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value21: Int64 = try load(v_arrayidx, Int64.self)
                let v_tobool1: Bool = v_value21 != 0
                if v_tobool1 {
                    block = 2
                    continue
                }
                v_retval_0 = 0
                block = 22
                continue
            case 2: // while.body
                let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx3: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom2), 8)))
                let v_value28: Int64 = try load(v_arrayidx3, Int64.self)
                let v_coupling_restriction: Int64 = try displaced(v_value28, 24)
                let v_value30: Int32 = try load(v_coupling_restriction, Int32.self)
                let v_cmp: Bool = v_value30 == -1
                if v_cmp {
                    block = 4
                    continue
                }
                block = 3
                continue
            case 3: // lor.lhs.false
                let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx6: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom5), 8)))
                let v_value37: Int64 = try load(v_arrayidx6, Int64.self)
                let v_coupling_restriction7: Int64 = try displaced(v_value37, 24)
                let v_value39: Int32 = try load(v_coupling_restriction7, Int32.self)
                let v_conv8: Int64 = Int64(truncatingIfNeeded: v_value39)
                let v_cmp9: Bool = v_conv8 == v_ch
                if v_cmp9 {
                    block = 4
                    continue
                }
                block = 21
                continue
            case 4: // if.then11
                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx13: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom12), 8)))
                let v_value45: Int64 = try load(v_arrayidx13, Int64.self)
                let v_samplerate_min_restriction: Int64 = try displaced(v_value45, 32)
                let v_value47: Int64 = try load(v_samplerate_min_restriction, Int64.self)
                let v_cmp14: Bool = v_srate >= v_value47
                if v_cmp14 {
                    block = 5
                    continue
                }
                block = 21
                continue
            case 5: // land.lhs.true
                let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx17: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom16), 8)))
                let v_value53: Int64 = try load(v_arrayidx17, Int64.self)
                let v_samplerate_max_restriction: Int64 = try displaced(v_value53, 40)
                let v_value55: Int64 = try load(v_samplerate_max_restriction, Int64.self)
                let v_cmp18: Bool = v_srate <= v_value55
                if v_cmp18 {
                    block = 6
                    continue
                }
                block = 21
                continue
            case 6: // if.then20
                let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx22: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom21), 8)))
                let v_value61: Int64 = try load(v_arrayidx22, Int64.self)
                let v_mappings23: Int64 = try displaced(v_value61, 0)
                v_value63 = try load(v_mappings23, Int32.self)
                let v_tobool24: Bool = v_q_or_bitrate != 0
                if v_tobool24 {
                    block = 7
                    continue
                }
                block = 8
                continue
            case 7: // cond.true
                let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx26: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom25), 8)))
                let v_value70: Int64 = try load(v_arrayidx26, Int64.self)
                let v_rate_mapping: Int64 = try displaced(v_value70, 8)
                v_value72 = try load(v_rate_mapping, Int64.self)
                v_cond = v_value72
                block = 9
                continue
            case 8: // cond.false
                let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx28: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom27), 8)))
                let v_value77: Int64 = try load(v_arrayidx28, Int64.self)
                let v_quality_mapping: Int64 = try displaced(v_value77, 16)
                v_value79 = try load(v_quality_mapping, Int64.self)
                v_cond = v_value79
                block = 9
                continue
            case 9: // cond.end
                let v_arrayidx29: Int64 = try displaced(v_cond, 0)
                let v_value83: Double = try load(v_arrayidx29, Double.self)
                let v_cmp30: Bool = v_req_addr_0 < v_value83
                if v_cmp30 {
                    block = 10
                    continue
                }
                block = 11
                continue
            case 10: // if.then32
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 11: // if.end33
                let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx35: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom34), 8)))
                let v_value90: Int64 = try load(v_arrayidx35, Int64.self)
                let v_mappings36: Int64 = try displaced(v_value90, 0)
                let v_value92: Int32 = try load(v_mappings36, Int32.self)
                let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_value92)
                let v_arrayidx38: Int64 = try displaced(v_cond, addOffset(0, scaled(Int64(v_idxprom37), 8)))
                let v_value95: Double = try load(v_arrayidx38, Double.self)
                let v_cmp39: Bool = v_req_addr_0 > v_value95
                if v_cmp39 {
                    block = 12
                    continue
                }
                v_j_0 = 0
                block = 13
                continue
            case 12: // if.then41
                v_inc42 = v_i_0 &+ 1
                v_i_0 = v_inc42
                block = 1
                continue
            case 13: // for.cond
                let v_cmp44: Bool = v_j_0 < v_value63
                if v_cmp44 {
                    block = 14
                    continue
                }
                block = 17
                continue
            case 14: // for.body
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx47: Int64 = try displaced(v_cond, addOffset(0, scaled(Int64(v_idxprom46), 8)))
                let v_value109: Double = try load(v_arrayidx47, Double.self)
                let v_cmp48: Bool = v_req_addr_0 >= v_value109
                if v_cmp48 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // land.lhs.true50
                let v_add: Int32 = v_j_0 &+ 1
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx52: Int64 = try displaced(v_cond, addOffset(0, scaled(Int64(v_idxprom51), 8)))
                let v_value116: Double = try load(v_arrayidx52, Double.self)
                let v_cmp53: Bool = v_req_addr_0 < v_value116
                if v_cmp53 {
                    block = 17
                    continue
                }
                block = 16
                continue
            case 16: // for.inc
                v_inc57 = v_j_0 &+ 1
                v_j_0 = v_inc57
                block = 13
                continue
            case 17: // for.end
                let v_cmp58: Bool = v_j_0 == v_value63
                if v_cmp58 {
                    block = 18
                    continue
                }
                block = 19
                continue
            case 18: // if.then60
                let v_conv61: Double = Double(v_j_0)
                let v_sub: Double = v_conv61 - Double(bitPattern: 4562254508917369340)
                try store(v_base_setting, Double(v_sub))
                block = 20
                continue
            case 19: // if.else
                let v_idxprom62: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx63: Int64 = try displaced(v_cond, addOffset(0, scaled(Int64(v_idxprom62), 8)))
                let v_value131: Double = try load(v_arrayidx63, Double.self)
                let v_conv64: Float = Float(v_value131)
                let v_add65: Int32 = v_j_0 &+ 1
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_add65)
                let v_arrayidx67: Int64 = try displaced(v_cond, addOffset(0, scaled(Int64(v_idxprom66), 8)))
                let v_value136: Double = try load(v_arrayidx67, Double.self)
                let v_conv68: Float = Float(v_value136)
                let v_conv69: Double = Double(v_conv64)
                let v_sub70: Double = v_req_addr_0 - v_conv69
                let v_sub71: Float = v_conv68 - v_conv64
                let v_conv72: Double = Double(v_sub71)
                let v_div73: Double = v_sub70 / v_conv72
                let v_conv74: Float = Float(v_div73)
                let v_conv75: Float = Float(v_j_0)
                let v_add76: Float = v_conv75 + v_conv74
                let v_conv77: Double = Double(v_add76)
                try store(v_base_setting, Double(v_conv77))
                block = 20
                continue
            case 20: // if.end78
                let v_idxprom79: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx80: Int64 = try displaced((tableBase + 26512), addOffset(0, scaled(Int64(v_idxprom79), 8)))
                v_value151 = try load(v_arrayidx80, Int64.self)
                v_retval_0 = v_value151
                block = 22
                continue
            case 21: // if.end82
                v_inc83 = v_i_0 &+ 1
                v_i_0 = v_inc83
                block = 1
                continue
            case 22: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_setting_to_approx_bitrate(_ v_vi: Int64) throws -> Double {
        var v_conv: Int32 = 0
        var v_mul12: Double = 0
        var v_retval_0: Double = 0
        var v_sub: Double = 0
        var v_value14: Int32 = 0
        var v_value16: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value2: Int64 = try load(v_codec_setup, Int64.self)
        let v_hi1: Int64 = try displaced(v_value2, 5488)
        let v_setup2: Int64 = try displaced(v_hi1, 8)
        let v_value5: Int64 = try load(v_setup2, Int64.self)
        let v_base_setting: Int64 = try displaced(v_hi1, 16)
        let v_value7: Double = try load(v_base_setting, Double.self)
        v_conv = truncateInteger(v_value7, Int32.self)
        let v_base_setting3: Int64 = try displaced(v_hi1, 16)
        let v_value10: Double = try load(v_base_setting3, Double.self)
        let v_conv4: Double = Double(v_conv)
        v_sub = v_value10 - v_conv4
        let v_channels: Int64 = try displaced(v_vi, 4)
        v_value14 = try load(v_channels, Int32.self)
        let v_rate_mapping: Int64 = try displaced(v_value5, 8)
        v_value16 = try load(v_rate_mapping, Int64.self)
        let v_cmp: Bool = v_value16 == 0
        if v_cmp {
            v_retval_0 = Double(bitPattern: 13830554455654793216)
        } else {
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx: Int64 = try displaced(v_value16, addOffset(0, scaled(Int64(v_idxprom), 8)))
            let v_value24: Double = try load(v_arrayidx, Double.self)
            let v_sub6: Double = Double(bitPattern: 4607182418800017408) - v_sub
            let v_mul: Double = v_value24 * v_sub6
            let v_add: Int32 = v_conv &+ 1
            let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_add)
            let v_arrayidx8: Int64 = try displaced(v_value16, addOffset(0, scaled(Int64(v_idxprom7), 8)))
            let v_value30: Double = try load(v_arrayidx8, Double.self)
            let v_mul9: Double = v_value30 * v_sub
            let v_add10: Double = v_mul + v_mul9
            let v_conv11: Double = Double(v_value14)
            v_mul12 = v_add10 * v_conv11
            v_retval_0 = v_mul12
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_encode_ath_setup(_ v_vi: Int64, _ v_block: Int32) throws -> Void {
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value3: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_param: Int64 = try displaced(v_value3, 4912)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
        let v_value7: Int64 = try load(v_arrayidx, Int64.self)
        let v_hi: Int64 = try displaced(v_value3, 5488)
        let v_ath_floating_dB: Int64 = try displaced(v_hi, 128)
        let v_value10: Double = try load(v_ath_floating_dB, Double.self)
        let v_conv: Float = Float(v_value10)
        let v_ath_adjatt: Int64 = try displaced(v_value7, 4)
        try store(v_ath_adjatt, Float(v_conv))
        let v_hi1: Int64 = try displaced(v_value3, 5488)
        let v_ath_absolute_dB: Int64 = try displaced(v_hi1, 136)
        let v_value16: Double = try load(v_ath_absolute_dB, Double.self)
        let v_conv2: Float = Float(v_value16)
        let v_ath_maxatt: Int64 = try displaced(v_value7, 8)
        try store(v_ath_maxatt, Float(v_conv2))
        return
    }

    @_spi(Port) public func port_vorbis_encode_blocksize_setup(_ v_vi: Int64, _ v_s: Double, _ v_shortb: Int64, _ v_longb: Int64) throws -> Void {
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value5: Int64 = try load(v_codec_setup, Int64.self)
        let v_conv: Int32 = truncateInteger(v_s, Int32.self)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx: Int64 = try displaced(v_shortb, addOffset(0, scaled(Int64(v_idxprom), 4)))
        let v_value9: Int32 = try load(v_arrayidx, Int32.self)
        let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx2: Int64 = try displaced(v_longb, addOffset(0, scaled(Int64(v_idxprom1), 4)))
        let v_value12: Int32 = try load(v_arrayidx2, Int32.self)
        let v_conv3: Int64 = Int64(truncatingIfNeeded: v_value9)
        let v_blocksizes: Int64 = try displaced(v_value5, 0)
        let v_arrayidx4: Int64 = try displaced(v_blocksizes, 0)
        try store(v_arrayidx4, Int64(v_conv3))
        let v_conv5: Int64 = Int64(truncatingIfNeeded: v_value12)
        let v_blocksizes6: Int64 = try displaced(v_value5, 0)
        let v_arrayidx7: Int64 = try displaced(v_blocksizes6, 8)
        try store(v_arrayidx7, Int64(v_conv5))
        return
    }

    @_spi(Port) public func port_vorbis_encode_compand_setup(_ v_vi: Int64, _ v_s: Double, _ v_block: Int32, _ v_in: Int64, _ v_x: Int64) throws -> Void {
        var v_ds_0: Double = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_is_0: Int32 = 0
        var v_value13: Int64 = 0
        let v_conv: Int32 = truncateInteger(v_s, Int32.self)
        let v_conv1: Double = Double(v_conv)
        let v_sub: Double = v_s - v_conv1
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value9: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_param: Int64 = try displaced(v_value9, 4912)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
        v_value13 = try load(v_arrayidx, Int64.self)
        let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx3: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idxprom2), 8)))
        let v_value16: Double = try load(v_arrayidx3, Double.self)
        let v_sub4: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul: Double = v_value16 * v_sub4
        let v_add: Int32 = v_conv &+ 1
        let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_add)
        let v_arrayidx6: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idxprom5), 8)))
        let v_value22: Double = try load(v_arrayidx6, Double.self)
        let v_mul7: Double = v_value22 * v_sub
        let v_add8: Double = v_mul + v_mul7
        let v_conv9: Int32 = truncateInteger(v_add8, Int32.self)
        let v_conv10: Double = Double(v_conv9)
        let v_sub11: Double = v_add8 - v_conv10
        let v_cmp: Bool = v_sub11 == Double(bitPattern: 0)
        let v_cmp13: Bool = v_conv9 > 0
        let v_or_cond: Bool = v_cmp && v_cmp13
        let v_dec: Int32 = v_conv9 &+ -1
        v_ds_0 = v_or_cond ? Double(bitPattern: 4607182418800017408) : v_sub11
        v_is_0 = v_or_cond ? v_dec : v_conv9
        v_i_0 = 0
        loop1: while true {
            let v_cmp15: Bool = v_i_0 < 40
            if v_cmp15 {
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_is_0)
                let v_arrayidx18: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom17), 160)))
                let v_data: Int64 = try displaced(v_arrayidx18, 0)
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx20: Int64 = try displaced(v_data, addOffset(0, scaled(Int64(v_idxprom19), 4)))
                let v_value48: Int32 = try load(v_arrayidx20, Int32.self)
                let v_conv21: Double = Double(v_value48)
                let v_sub22: Double = Double(bitPattern: 4607182418800017408) - v_ds_0
                let v_mul23: Double = v_conv21 * v_sub22
                let v_add24: Int32 = v_is_0 &+ 1
                let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_add24)
                let v_arrayidx26: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom25), 160)))
                let v_data27: Int64 = try displaced(v_arrayidx26, 0)
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx29: Int64 = try displaced(v_data27, addOffset(0, scaled(Int64(v_idxprom28), 4)))
                let v_value58: Int32 = try load(v_arrayidx29, Int32.self)
                let v_conv30: Double = Double(v_value58)
                let v_mul31: Double = v_conv30 * v_ds_0
                let v_add32: Double = v_mul23 + v_mul31
                let v_conv33: Float = Float(v_add32)
                let v_noisecompand: Int64 = try displaced(v_value13, 336)
                let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx35: Int64 = try displaced(v_noisecompand, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                try store(v_arrayidx35, Float(v_conv33))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    @_spi(Port) public func port_vorbis_encode_ctl(_ v_vi: Int64, _ v_number: Int32, _ v_arg: Int64) throws -> Int32 {
        var v_call205: Int64 = 0
        var v_cond: Int32 = 0
        var v_hi1: Int64 = 0
        var v_new_base: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_value356: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_new_base = try allocate(scaled(Int64(1), 8))
                stack.append(v_new_base)
                let v_tobool: Bool = v_vi != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_retval_0 = -131
                block = 50
                continue
            case 1: // if.then
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                let v_value10: Int64 = try load(v_codec_setup, Int64.self)
                v_hi1 = try displaced(v_value10, 5488)
                let v_and: Int32 = v_number & 15
                let v_tobool2: Bool = v_and != 0
                if v_tobool2 {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // land.lhs.true
                let v_set_in_stone: Int64 = try displaced(v_hi1, 0)
                let v_value18: Int32 = try load(v_set_in_stone, Int32.self)
                let v_tobool3: Bool = v_value18 != 0
                if v_tobool3 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 3
                continue
            case 3: // if.end
                switch v_number {
                case 16:
                    block = 4
                    continue
                case 17:
                    block = 5
                    continue
                case 18:
                    block = 8
                    continue
                case 19:
                    block = 11
                    continue
                case 20:
                    block = 16
                    continue
                case 21:
                    block = 18
                    continue
                case 32:
                    block = 34
                    continue
                case 33:
                    block = 35
                    continue
                case 48:
                    block = 40
                    continue
                case 49:
                    block = 41
                    continue
                case 64:
                    block = 45
                    continue
                case 65:
                    block = 46
                    continue
                default:
                    v_retval_0 = -130
                    block = 50
                    continue
                }
            case 4: // sw.bb
                let v_managed: Int64 = try displaced(v_hi1, 36)
                let v_value35: Int32 = try load(v_managed, Int32.self)
                let v_management_active: Int64 = try displaced(v_arg, 0)
                try store(v_management_active, Int32(v_value35))
                let v_bitrate_reservoir: Int64 = try displaced(v_hi1, 72)
                let v_value39: Int64 = try load(v_bitrate_reservoir, Int64.self)
                let v_conv: Double = Double(v_value39)
                let v_rate: Int64 = try displaced(v_vi, 8)
                let v_value42: Int64 = try load(v_rate, Int64.self)
                let v_conv5: Double = Double(v_value42)
                let v_div: Double = v_conv / v_conv5
                let v_bitrate_av_window: Int64 = try displaced(v_arg, 48)
                try store(v_bitrate_av_window, Double(v_div))
                let v_bitrate_hard_window: Int64 = try displaced(v_arg, 24)
                try store(v_bitrate_hard_window, Double(v_div))
                let v_bitrate_av_window_center: Int64 = try displaced(v_arg, 56)
                try store(v_bitrate_av_window_center, Double(Double(bitPattern: 4607182418800017408)))
                let v_bitrate_min: Int64 = try displaced(v_hi1, 40)
                let v_value52: Int64 = try load(v_bitrate_min, Int64.self)
                let v_bitrate_hard_min: Int64 = try displaced(v_arg, 8)
                try store(v_bitrate_hard_min, Int64(v_value52))
                let v_bitrate_max: Int64 = try displaced(v_hi1, 64)
                let v_value56: Int64 = try load(v_bitrate_max, Int64.self)
                let v_bitrate_hard_max: Int64 = try displaced(v_arg, 16)
                try store(v_bitrate_hard_max, Int64(v_value56))
                let v_bitrate_av: Int64 = try displaced(v_hi1, 48)
                let v_value60: Int64 = try load(v_bitrate_av, Int64.self)
                let v_bitrate_av_lo: Int64 = try displaced(v_arg, 32)
                try store(v_bitrate_av_lo, Int64(v_value60))
                let v_bitrate_av6: Int64 = try displaced(v_hi1, 48)
                let v_value64: Int64 = try load(v_bitrate_av6, Int64.self)
                let v_bitrate_av_hi: Int64 = try displaced(v_arg, 40)
                try store(v_bitrate_av_hi, Int64(v_value64))
                v_retval_0 = 0
                block = 50
                continue
            case 5: // sw.bb7
                let v_cmp: Bool = v_arg == 0
                if v_cmp {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // if.then10
                let v_managed11: Int64 = try displaced(v_hi1, 36)
                try store(v_managed11, Int32(0))
                v_retval_0 = 0
                block = 50
                continue
            case 7: // if.else
                let v_management_active12: Int64 = try displaced(v_arg, 0)
                let v_value76: Int32 = try load(v_management_active12, Int32.self)
                let v_managed13: Int64 = try displaced(v_hi1, 36)
                try store(v_managed13, Int32(v_value76))
                _ = try port_vorbis_encode_ctl(v_vi, 18, v_arg)
                _ = try port_vorbis_encode_ctl(v_vi, 19, v_arg)
                v_retval_0 = 0
                block = 50
                continue
            case 8: // sw.bb16
                let v_cmp18: Bool = v_arg == 0
                if v_cmp18 {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then20
                let v_bitrate_av21: Int64 = try displaced(v_hi1, 48)
                try store(v_bitrate_av21, Int64(0))
                v_retval_0 = 0
                block = 50
                continue
            case 10: // if.else22
                let v_bitrate_av_lo23: Int64 = try displaced(v_arg, 32)
                let v_value91: Int64 = try load(v_bitrate_av_lo23, Int64.self)
                let v_bitrate_av_hi24: Int64 = try displaced(v_arg, 40)
                let v_value93: Int64 = try load(v_bitrate_av_hi24, Int64.self)
                let v_add: Int64 = v_value91 &+ v_value93
                let v_conv25: Double = Double(v_add)
                let v_mul: Double = v_conv25 * Double(bitPattern: 4602678819172646912)
                let v_conv26: Int64 = truncateInteger(v_mul, Int64.self)
                let v_bitrate_av27: Int64 = try displaced(v_hi1, 48)
                try store(v_bitrate_av27, Int64(v_conv26))
                v_retval_0 = 0
                block = 50
                continue
            case 11: // sw.bb29
                let v_cmp31: Bool = v_arg == 0
                if v_cmp31 {
                    block = 12
                    continue
                }
                block = 13
                continue
            case 12: // if.then33
                let v_bitrate_min34: Int64 = try displaced(v_hi1, 40)
                try store(v_bitrate_min34, Int64(0))
                let v_bitrate_max35: Int64 = try displaced(v_hi1, 64)
                try store(v_bitrate_max35, Int64(0))
                block = 14
                continue
            case 13: // if.else36
                let v_bitrate_hard_min37: Int64 = try displaced(v_arg, 8)
                let v_value112: Int64 = try load(v_bitrate_hard_min37, Int64.self)
                let v_bitrate_min38: Int64 = try displaced(v_hi1, 40)
                try store(v_bitrate_min38, Int64(v_value112))
                let v_bitrate_hard_max39: Int64 = try displaced(v_arg, 16)
                let v_value116: Int64 = try load(v_bitrate_hard_max39, Int64.self)
                let v_bitrate_max40: Int64 = try displaced(v_hi1, 64)
                try store(v_bitrate_max40, Int64(v_value116))
                let v_bitrate_hard_window41: Int64 = try displaced(v_arg, 24)
                let v_value120: Double = try load(v_bitrate_hard_window41, Double.self)
                let v_bitrate_max42: Int64 = try displaced(v_hi1, 64)
                let v_value122: Int64 = try load(v_bitrate_max42, Int64.self)
                let v_bitrate_min43: Int64 = try displaced(v_hi1, 40)
                let v_value124: Int64 = try load(v_bitrate_min43, Int64.self)
                let v_add44: Int64 = v_value122 &+ v_value124
                let v_conv45: Double = Double(v_add44)
                let v_mul46: Double = v_value120 * v_conv45
                let v_mul47: Double = v_mul46 * Double(bitPattern: 4602678819172646912)
                let v_conv48: Int64 = truncateInteger(v_mul47, Int64.self)
                let v_bitrate_reservoir49: Int64 = try displaced(v_hi1, 72)
                try store(v_bitrate_reservoir49, Int64(v_conv48))
                block = 14
                continue
            case 14: // if.end50
                let v_bitrate_reservoir51: Int64 = try displaced(v_hi1, 72)
                let v_value134: Int64 = try load(v_bitrate_reservoir51, Int64.self)
                let v_conv52: Double = Double(v_value134)
                let v_cmp53: Bool = v_conv52 < Double(bitPattern: 4638707616191610880)
                if v_cmp53 {
                    block = 15
                    continue
                }
                v_retval_0 = 0
                block = 50
                continue
            case 15: // if.then55
                let v_bitrate_reservoir56: Int64 = try displaced(v_hi1, 72)
                try store(v_bitrate_reservoir56, Int64(128))
                v_retval_0 = 0
                block = 50
                continue
            case 16: // sw.bb58
                let v_cmp60: Bool = v_arg == 0
                if v_cmp60 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 17
                continue
            case 17: // if.end63
                let v_managed64: Int64 = try displaced(v_hi1, 36)
                let v_value146: Int32 = try load(v_managed64, Int32.self)
                let v_management_active65: Int64 = try displaced(v_arg, 0)
                try store(v_management_active65, Int32(v_value146))
                let v_bitrate_min66: Int64 = try displaced(v_hi1, 40)
                let v_value150: Int64 = try load(v_bitrate_min66, Int64.self)
                let v_div67: Int64 = try signedDivision(v_value150, 1000, remainder: false)
                let v_bitrate_limit_min_kbps: Int64 = try displaced(v_arg, 8)
                try store(v_bitrate_limit_min_kbps, Int64(v_div67))
                let v_bitrate_max68: Int64 = try displaced(v_hi1, 64)
                let v_value155: Int64 = try load(v_bitrate_max68, Int64.self)
                let v_div69: Int64 = try signedDivision(v_value155, 1000, remainder: false)
                let v_bitrate_limit_max_kbps: Int64 = try displaced(v_arg, 16)
                try store(v_bitrate_limit_max_kbps, Int64(v_div69))
                let v_bitrate_av70: Int64 = try displaced(v_hi1, 48)
                let v_value160: Int64 = try load(v_bitrate_av70, Int64.self)
                let v_div71: Int64 = try signedDivision(v_value160, 1000, remainder: false)
                let v_bitrate_average_kbps: Int64 = try displaced(v_arg, 40)
                try store(v_bitrate_average_kbps, Int64(v_div71))
                let v_bitrate_av_damp: Int64 = try displaced(v_hi1, 56)
                let v_value165: Double = try load(v_bitrate_av_damp, Double.self)
                let v_bitrate_average_damping: Int64 = try displaced(v_arg, 48)
                try store(v_bitrate_average_damping, Double(v_value165))
                let v_bitrate_reservoir72: Int64 = try displaced(v_hi1, 72)
                let v_value169: Int64 = try load(v_bitrate_reservoir72, Int64.self)
                let v_bitrate_limit_reservoir_bits: Int64 = try displaced(v_arg, 24)
                try store(v_bitrate_limit_reservoir_bits, Int64(v_value169))
                let v_bitrate_reservoir_bias: Int64 = try displaced(v_hi1, 80)
                let v_value173: Double = try load(v_bitrate_reservoir_bias, Double.self)
                let v_bitrate_limit_reservoir_bias: Int64 = try displaced(v_arg, 32)
                try store(v_bitrate_limit_reservoir_bias, Double(v_value173))
                v_retval_0 = 0
                block = 50
                continue
            case 18: // sw.bb73
                let v_cmp75: Bool = v_arg == 0
                if v_cmp75 {
                    block = 19
                    continue
                }
                block = 20
                continue
            case 19: // if.then77
                let v_managed78: Int64 = try displaced(v_hi1, 36)
                try store(v_managed78, Int32(0))
                v_retval_0 = 0
                block = 50
                continue
            case 20: // if.else79
                let v_bitrate_limit_min_kbps80: Int64 = try displaced(v_arg, 8)
                let v_value185: Int64 = try load(v_bitrate_limit_min_kbps80, Int64.self)
                let v_cmp81: Bool = v_value185 > 0
                if v_cmp81 {
                    block = 21
                    continue
                }
                block = 23
                continue
            case 21: // land.lhs.true83
                let v_bitrate_average_kbps84: Int64 = try displaced(v_arg, 40)
                let v_value191: Int64 = try load(v_bitrate_average_kbps84, Int64.self)
                let v_cmp85: Bool = v_value191 > 0
                if v_cmp85 {
                    block = 22
                    continue
                }
                block = 23
                continue
            case 22: // land.lhs.true87
                let v_bitrate_limit_min_kbps88: Int64 = try displaced(v_arg, 8)
                let v_value196: Int64 = try load(v_bitrate_limit_min_kbps88, Int64.self)
                let v_bitrate_average_kbps89: Int64 = try displaced(v_arg, 40)
                let v_value198: Int64 = try load(v_bitrate_average_kbps89, Int64.self)
                let v_cmp90: Bool = v_value196 > v_value198
                if v_cmp90 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 23
                continue
            case 23: // if.end93
                let v_bitrate_limit_max_kbps94: Int64 = try displaced(v_arg, 16)
                let v_value202: Int64 = try load(v_bitrate_limit_max_kbps94, Int64.self)
                let v_cmp95: Bool = v_value202 > 0
                if v_cmp95 {
                    block = 24
                    continue
                }
                block = 26
                continue
            case 24: // land.lhs.true97
                let v_bitrate_average_kbps98: Int64 = try displaced(v_arg, 40)
                let v_value208: Int64 = try load(v_bitrate_average_kbps98, Int64.self)
                let v_cmp99: Bool = v_value208 > 0
                if v_cmp99 {
                    block = 25
                    continue
                }
                block = 26
                continue
            case 25: // land.lhs.true101
                let v_bitrate_limit_max_kbps102: Int64 = try displaced(v_arg, 16)
                let v_value213: Int64 = try load(v_bitrate_limit_max_kbps102, Int64.self)
                let v_bitrate_average_kbps103: Int64 = try displaced(v_arg, 40)
                let v_value215: Int64 = try load(v_bitrate_average_kbps103, Int64.self)
                let v_cmp104: Bool = v_value213 < v_value215
                if v_cmp104 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 26
                continue
            case 26: // if.end107
                let v_bitrate_limit_min_kbps108: Int64 = try displaced(v_arg, 8)
                let v_value219: Int64 = try load(v_bitrate_limit_min_kbps108, Int64.self)
                let v_cmp109: Bool = v_value219 > 0
                if v_cmp109 {
                    block = 27
                    continue
                }
                block = 29
                continue
            case 27: // land.lhs.true111
                let v_bitrate_limit_max_kbps112: Int64 = try displaced(v_arg, 16)
                let v_value225: Int64 = try load(v_bitrate_limit_max_kbps112, Int64.self)
                let v_cmp113: Bool = v_value225 > 0
                if v_cmp113 {
                    block = 28
                    continue
                }
                block = 29
                continue
            case 28: // land.lhs.true115
                let v_bitrate_limit_min_kbps116: Int64 = try displaced(v_arg, 8)
                let v_value230: Int64 = try load(v_bitrate_limit_min_kbps116, Int64.self)
                let v_bitrate_limit_max_kbps117: Int64 = try displaced(v_arg, 16)
                let v_value232: Int64 = try load(v_bitrate_limit_max_kbps117, Int64.self)
                let v_cmp118: Bool = v_value230 > v_value232
                if v_cmp118 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 29
                continue
            case 29: // if.end121
                let v_bitrate_average_damping122: Int64 = try displaced(v_arg, 48)
                let v_value236: Double = try load(v_bitrate_average_damping122, Double.self)
                let v_cmp123: Bool = v_value236 <= Double(bitPattern: 0)
                if v_cmp123 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 30
                continue
            case 30: // if.end126
                let v_bitrate_limit_reservoir_bits127: Int64 = try displaced(v_arg, 24)
                let v_value241: Int64 = try load(v_bitrate_limit_reservoir_bits127, Int64.self)
                let v_cmp128: Bool = v_value241 < 0
                if v_cmp128 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 31
                continue
            case 31: // if.end131
                let v_bitrate_limit_reservoir_bias132: Int64 = try displaced(v_arg, 32)
                let v_value246: Double = try load(v_bitrate_limit_reservoir_bias132, Double.self)
                let v_cmp133: Bool = v_value246 < Double(bitPattern: 0)
                if v_cmp133 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 32
                continue
            case 32: // if.end136
                let v_bitrate_limit_reservoir_bias137: Int64 = try displaced(v_arg, 32)
                let v_value251: Double = try load(v_bitrate_limit_reservoir_bias137, Double.self)
                let v_cmp138: Bool = v_value251 > Double(bitPattern: 4607182418800017408)
                if v_cmp138 {
                    v_retval_0 = -131
                    block = 50
                    continue
                }
                block = 33
                continue
            case 33: // if.end141
                let v_management_active142: Int64 = try displaced(v_arg, 0)
                let v_value256: Int32 = try load(v_management_active142, Int32.self)
                let v_managed143: Int64 = try displaced(v_hi1, 36)
                try store(v_managed143, Int32(v_value256))
                let v_bitrate_limit_min_kbps144: Int64 = try displaced(v_arg, 8)
                let v_value260: Int64 = try load(v_bitrate_limit_min_kbps144, Int64.self)
                let v_mul145: Int64 = v_value260 &* 1000
                let v_bitrate_min146: Int64 = try displaced(v_hi1, 40)
                try store(v_bitrate_min146, Int64(v_mul145))
                let v_bitrate_limit_max_kbps147: Int64 = try displaced(v_arg, 16)
                let v_value265: Int64 = try load(v_bitrate_limit_max_kbps147, Int64.self)
                let v_mul148: Int64 = v_value265 &* 1000
                let v_bitrate_max149: Int64 = try displaced(v_hi1, 64)
                try store(v_bitrate_max149, Int64(v_mul148))
                let v_bitrate_average_kbps150: Int64 = try displaced(v_arg, 40)
                let v_value270: Int64 = try load(v_bitrate_average_kbps150, Int64.self)
                let v_mul151: Int64 = v_value270 &* 1000
                let v_bitrate_av152: Int64 = try displaced(v_hi1, 48)
                try store(v_bitrate_av152, Int64(v_mul151))
                let v_bitrate_average_damping153: Int64 = try displaced(v_arg, 48)
                let v_value275: Double = try load(v_bitrate_average_damping153, Double.self)
                let v_bitrate_av_damp154: Int64 = try displaced(v_hi1, 56)
                try store(v_bitrate_av_damp154, Double(v_value275))
                let v_bitrate_limit_reservoir_bits155: Int64 = try displaced(v_arg, 24)
                let v_value279: Int64 = try load(v_bitrate_limit_reservoir_bits155, Int64.self)
                let v_bitrate_reservoir156: Int64 = try displaced(v_hi1, 72)
                try store(v_bitrate_reservoir156, Int64(v_value279))
                let v_bitrate_limit_reservoir_bias157: Int64 = try displaced(v_arg, 32)
                let v_value283: Double = try load(v_bitrate_limit_reservoir_bias157, Double.self)
                let v_bitrate_reservoir_bias158: Int64 = try displaced(v_hi1, 80)
                try store(v_bitrate_reservoir_bias158, Double(v_value283))
                v_retval_0 = 0
                block = 50
                continue
            case 34: // sw.bb160
                let v_lowpass_kHz: Int64 = try displaced(v_hi1, 112)
                let v_value288: Double = try load(v_lowpass_kHz, Double.self)
                try store(v_arg, Double(v_value288))
                v_retval_0 = 0
                block = 50
                continue
            case 35: // sw.bb161
                let v_value291: Double = try load(v_arg, Double.self)
                let v_lowpass_kHz163: Int64 = try displaced(v_hi1, 112)
                try store(v_lowpass_kHz163, Double(v_value291))
                let v_lowpass_kHz164: Int64 = try displaced(v_hi1, 112)
                let v_value295: Double = try load(v_lowpass_kHz164, Double.self)
                let v_cmp165: Bool = v_value295 < Double(bitPattern: 4611686018427387904)
                if v_cmp165 {
                    block = 36
                    continue
                }
                block = 37
                continue
            case 36: // if.then167
                let v_lowpass_kHz168: Int64 = try displaced(v_hi1, 112)
                try store(v_lowpass_kHz168, Double(Double(bitPattern: 4611686018427387904)))
                block = 37
                continue
            case 37: // if.end169
                let v_lowpass_kHz170: Int64 = try displaced(v_hi1, 112)
                let v_value304: Double = try load(v_lowpass_kHz170, Double.self)
                let v_cmp171: Bool = v_value304 > Double(bitPattern: 4636666922610458624)
                if v_cmp171 {
                    block = 38
                    continue
                }
                block = 39
                continue
            case 38: // if.then173
                let v_lowpass_kHz174: Int64 = try displaced(v_hi1, 112)
                try store(v_lowpass_kHz174, Double(Double(bitPattern: 4636666922610458624)))
                block = 39
                continue
            case 39: // if.end175
                let v_lowpass_altered: Int64 = try displaced(v_hi1, 120)
                try store(v_lowpass_altered, Int32(1))
                v_retval_0 = 0
                block = 50
                continue
            case 40: // sw.bb176
                let v_impulse_noisetune: Int64 = try displaced(v_hi1, 24)
                let v_value316: Double = try load(v_impulse_noisetune, Double.self)
                try store(v_arg, Double(v_value316))
                v_retval_0 = 0
                block = 50
                continue
            case 41: // sw.bb178
                let v_value319: Double = try load(v_arg, Double.self)
                let v_impulse_noisetune180: Int64 = try displaced(v_hi1, 24)
                try store(v_impulse_noisetune180, Double(v_value319))
                let v_impulse_noisetune181: Int64 = try displaced(v_hi1, 24)
                let v_value323: Double = try load(v_impulse_noisetune181, Double.self)
                let v_cmp182: Bool = v_value323 > Double(bitPattern: 0)
                if v_cmp182 {
                    block = 42
                    continue
                }
                block = 43
                continue
            case 42: // if.then184
                let v_impulse_noisetune185: Int64 = try displaced(v_hi1, 24)
                try store(v_impulse_noisetune185, Double(Double(bitPattern: 0)))
                block = 43
                continue
            case 43: // if.end186
                let v_impulse_noisetune187: Int64 = try displaced(v_hi1, 24)
                let v_value332: Double = try load(v_impulse_noisetune187, Double.self)
                let v_cmp188: Bool = v_value332 < Double(bitPattern: 13848005904210853888)
                if v_cmp188 {
                    block = 44
                    continue
                }
                v_retval_0 = 0
                block = 50
                continue
            case 44: // if.then190
                let v_impulse_noisetune191: Int64 = try displaced(v_hi1, 24)
                try store(v_impulse_noisetune191, Double(Double(bitPattern: 13848005904210853888)))
                v_retval_0 = 0
                block = 50
                continue
            case 45: // sw.bb193
                let v_coupling_p: Int64 = try displaced(v_hi1, 96)
                let v_value340: Int32 = try load(v_coupling_p, Int32.self)
                try store(v_arg, Int32(v_value340))
                v_retval_0 = 0
                block = 50
                continue
            case 46: // sw.bb194
                try store(v_new_base, Double(Double(bitPattern: 0)))
                let v_value344: Int32 = try load(v_arg, Int32.self)
                let v_cmp196: Bool = v_value344 != 0
                let v_conv197: Int32 = v_cmp196 ? 1 : 0
                let v_coupling_p198: Int64 = try displaced(v_hi1, 96)
                try store(v_coupling_p198, Int32(v_conv197))
                let v_coupling_p199: Int64 = try displaced(v_hi1, 96)
                let v_value350: Int32 = try load(v_coupling_p199, Int32.self)
                let v_tobool200: Bool = v_value350 != 0
                if v_tobool200 {
                    block = 47
                    continue
                }
                v_cond = -1
                block = 48
                continue
            case 47: // cond.true
                let v_channels: Int64 = try displaced(v_vi, 4)
                v_value356 = try load(v_channels, Int32.self)
                v_cond = v_value356
                block = 48
                continue
            case 48: // cond.end
                let v_conv201: Int64 = Int64(truncatingIfNeeded: v_cond)
                let v_rate202: Int64 = try displaced(v_vi, 8)
                let v_value361: Int64 = try load(v_rate202, Int64.self)
                let v_req: Int64 = try displaced(v_hi1, 32)
                let v_value363: Float = try load(v_req, Float.self)
                let v_conv203: Double = Double(v_value363)
                let v_managed204: Int64 = try displaced(v_hi1, 36)
                let v_value366: Int32 = try load(v_managed204, Int32.self)
                v_call205 = try port_get_setup_template(v_conv201, v_value361, v_conv203, v_value366, v_new_base)
                let v_tobool206: Bool = v_call205 != 0
                if v_tobool206 {
                    block = 49
                    continue
                }
                v_retval_0 = -130
                block = 50
                continue
            case 49: // if.end208
                let v_setup: Int64 = try displaced(v_hi1, 8)
                try store(v_setup, Int64(v_call205))
                let v_value374: Double = try load(v_new_base, Double.self)
                let v_base_setting: Int64 = try displaced(v_hi1, 16)
                try store(v_base_setting, Double(v_value374))
                let v_channels209: Int64 = try displaced(v_vi, 4)
                let v_value378: Int32 = try load(v_channels209, Int32.self)
                let v_conv210: Int64 = Int64(truncatingIfNeeded: v_value378)
                let v_rate211: Int64 = try displaced(v_vi, 8)
                let v_value381: Int64 = try load(v_rate211, Int64.self)
                try port_vorbis_encode_setup_setting(v_vi, v_conv210, v_value381)
                v_retval_0 = 0
                block = 50
                continue
            case 50: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_encode_floor_setup(_ v_vi: Int64, _ v_s: Int32, _ v_books: Int64, _ v_in: Int64, _ v_x: Int64) throws -> Void {
        var v_call: Int64 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc56: Int32 = 0
        var v_inc59: Int32 = 0
        var v_inc75: Int32 = 0
        var v_k_0: Int32 = 0
        var v_maxbook_0: Int32 = 0
        var v_maxbook_1: Int32 = 0
        var v_maxbook_2: Int32 = 0
        var v_maxbook_3: Int32 = 0
        var v_maxclass_0: Int32 = 0
        var v_maxclass_1: Int32 = 0
        var v_value103: Int32 = 0
        var v_value17: Int32 = 0
        var v_value40: Int32 = 0
        var v_value63: Int32 = 0
        var v_value8: Int64 = 0
        v_call = try port_calloc(1, 1120)
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value8 = try load(v_codec_setup, Int64.self)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_s)
        let v_arrayidx: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idxprom), 4)))
        let v_value11: Int32 = try load(v_arrayidx, Int32.self)
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value11)
        let v_add_ptr: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idx_ext), 1120)))
        try port_llvm_memcpy_p0_p0_i64(v_call, v_add_ptr, 1120, false)
        let v_partitions1: Int64 = try displaced(v_call, 0)
        v_value17 = try load(v_partitions1, Int32.self)
        (v_i_0, v_maxclass_0) = (0, -1)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_value17
            if v_cmp {
                let v_partitionclass: Int64 = try displaced(v_call, 4)
                let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx3: Int64 = try displaced(v_partitionclass, addOffset(0, scaled(Int64(v_idxprom2), 4)))
                let v_value33: Int32 = try load(v_arrayidx3, Int32.self)
                let v_cmp4: Bool = v_value33 > v_maxclass_0
                if v_cmp4 {
                    let v_partitionclass5: Int64 = try displaced(v_call, 4)
                    let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx7: Int64 = try displaced(v_partitionclass5, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                    v_value40 = try load(v_arrayidx7, Int32.self)
                    v_maxclass_1 = v_value40
                } else {
                    v_maxclass_1 = v_maxclass_0
                }
                v_inc = v_i_0 &+ 1
                (v_i_0, v_maxclass_0) = (v_inc, v_maxclass_1)
                continue loop1
            } else {
                (v_i_1, v_maxbook_0) = (0, -1)
                break loop1
            }
        }
        loop5: while true {
            let v_cmp9: Bool = v_i_1 <= v_maxclass_0
            if v_cmp9 {
                let v_class_book: Int64 = try displaced(v_call, 256)
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx12: Int64 = try displaced(v_class_book, addOffset(0, scaled(Int64(v_idxprom11), 4)))
                let v_value55: Int32 = try load(v_arrayidx12, Int32.self)
                let v_cmp13: Bool = v_value55 > v_maxbook_0
                if v_cmp13 {
                    let v_class_book15: Int64 = try displaced(v_call, 256)
                    let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_1)
                    let v_arrayidx17: Int64 = try displaced(v_class_book15, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                    v_value63 = try load(v_arrayidx17, Int32.self)
                    v_maxbook_1 = v_value63
                } else {
                    v_maxbook_1 = v_maxbook_0
                }
                let v_books19: Int64 = try displaced(v_value8, 32)
                let v_value67: Int32 = try load(v_books19, Int32.self)
                let v_class_book20: Int64 = try displaced(v_call, 256)
                let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx22: Int64 = try displaced(v_class_book20, addOffset(0, scaled(Int64(v_idxprom21), 4)))
                let v_value71: Int32 = try load(v_arrayidx22, Int32.self)
                let v_add: Int32 = v_value71 &+ v_value67
                try store(v_arrayidx22, Int32(v_add))
                (v_k_0, v_maxbook_2) = (0, v_maxbook_1)
                loop9: while true {
                    let v_class_subs: Int64 = try displaced(v_call, 192)
                    let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_i_1)
                    let v_arrayidx25: Int64 = try displaced(v_class_subs, addOffset(0, scaled(Int64(v_idxprom24), 4)))
                    let v_value83: Int32 = try load(v_arrayidx25, Int32.self)
                    let v_shl: Int32 = 1 << v_value83
                    let v_cmp26: Bool = v_k_0 < v_shl
                    if v_cmp26 {
                        let v_class_subbook: Int64 = try displaced(v_call, 320)
                        let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx29: Int64 = try displaced(v_class_subbook, addOffset(0, scaled(Int64(v_idxprom28), 32)))
                        let v_idxprom30: Int64 = Int64(truncatingIfNeeded: v_k_0)
                        let v_arrayidx31: Int64 = try displaced(v_arrayidx29, addOffset(0, scaled(Int64(v_idxprom30), 4)))
                        let v_value93: Int32 = try load(v_arrayidx31, Int32.self)
                        let v_cmp32: Bool = v_value93 > v_maxbook_2
                        if v_cmp32 {
                            let v_class_subbook34: Int64 = try displaced(v_call, 320)
                            let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_i_1)
                            let v_arrayidx36: Int64 = try displaced(v_class_subbook34, addOffset(0, scaled(Int64(v_idxprom35), 32)))
                            let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_k_0)
                            let v_arrayidx38: Int64 = try displaced(v_arrayidx36, addOffset(0, scaled(Int64(v_idxprom37), 4)))
                            v_value103 = try load(v_arrayidx38, Int32.self)
                            v_maxbook_3 = v_value103
                        } else {
                            v_maxbook_3 = v_maxbook_2
                        }
                        let v_class_subbook40: Int64 = try displaced(v_call, 320)
                        let v_idxprom41: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx42: Int64 = try displaced(v_class_subbook40, addOffset(0, scaled(Int64(v_idxprom41), 32)))
                        let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_k_0)
                        let v_arrayidx44: Int64 = try displaced(v_arrayidx42, addOffset(0, scaled(Int64(v_idxprom43), 4)))
                        let v_value110: Int32 = try load(v_arrayidx44, Int32.self)
                        let v_cmp45: Bool = v_value110 >= 0
                        if v_cmp45 {
                            let v_books47: Int64 = try displaced(v_value8, 32)
                            let v_value115: Int32 = try load(v_books47, Int32.self)
                            let v_class_subbook48: Int64 = try displaced(v_call, 320)
                            let v_idxprom49: Int64 = Int64(truncatingIfNeeded: v_i_1)
                            let v_arrayidx50: Int64 = try displaced(v_class_subbook48, addOffset(0, scaled(Int64(v_idxprom49), 32)))
                            let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_k_0)
                            let v_arrayidx52: Int64 = try displaced(v_arrayidx50, addOffset(0, scaled(Int64(v_idxprom51), 4)))
                            let v_value121: Int32 = try load(v_arrayidx52, Int32.self)
                            let v_add53: Int32 = v_value121 &+ v_value115
                            try store(v_arrayidx52, Int32(v_add53))
                        } else {
                        }
                        v_inc56 = v_k_0 &+ 1
                        (v_k_0, v_maxbook_2) = (v_inc56, v_maxbook_3)
                        continue loop9
                    } else {
                        break loop9
                    }
                }
                v_inc59 = v_i_1 &+ 1
                (v_i_1, v_maxbook_0) = (v_inc59, v_maxbook_2)
                continue loop5
            } else {
                v_i_2 = 0
                break loop5
            }
        }
        loop16: while true {
            let v_cmp62: Bool = v_i_2 <= v_maxbook_0
            if v_cmp62 {
                let v_idxprom64: Int64 = Int64(truncatingIfNeeded: v_s)
                let v_arrayidx65: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idxprom64), 4)))
                let v_value135: Int32 = try load(v_arrayidx65, Int32.self)
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_value135)
                let v_arrayidx67: Int64 = try displaced(v_books, addOffset(0, scaled(Int64(v_idxprom66), 8)))
                let v_value138: Int64 = try load(v_arrayidx67, Int64.self)
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx69: Int64 = try displaced(v_value138, addOffset(0, scaled(Int64(v_idxprom68), 8)))
                let v_value141: Int64 = try load(v_arrayidx69, Int64.self)
                let v_book_param: Int64 = try displaced(v_value8, 2856)
                let v_books70: Int64 = try displaced(v_value8, 32)
                let v_value144: Int32 = try load(v_books70, Int32.self)
                let v_inc71: Int32 = v_value144 &+ 1
                try store(v_books70, Int32(v_inc71))
                let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_value144)
                let v_arrayidx73: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom72), 8)))
                try store(v_arrayidx73, Int64(v_value141))
                v_inc75 = v_i_2 &+ 1
                v_i_2 = v_inc75
                continue loop16
            } else {
                break loop16
            }
        }
        let v_floor_type: Int64 = try displaced(v_value8, 1320)
        let v_floors: Int64 = try displaced(v_value8, 24)
        let v_value153: Int32 = try load(v_floors, Int32.self)
        let v_idxprom77: Int64 = Int64(truncatingIfNeeded: v_value153)
        let v_arrayidx78: Int64 = try displaced(v_floor_type, addOffset(0, scaled(Int64(v_idxprom77), 4)))
        try store(v_arrayidx78, Int32(1))
        let v_floor_param: Int64 = try displaced(v_value8, 1576)
        let v_floors79: Int64 = try displaced(v_value8, 24)
        let v_value159: Int32 = try load(v_floors79, Int32.self)
        let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_value159)
        let v_arrayidx81: Int64 = try displaced(v_floor_param, addOffset(0, scaled(Int64(v_idxprom80), 8)))
        try store(v_arrayidx81, Int64(v_call))
        let v_floors82: Int64 = try displaced(v_value8, 24)
        let v_value164: Int32 = try load(v_floors82, Int32.self)
        let v_inc83: Int32 = v_value164 &+ 1
        try store(v_floors82, Int32(v_inc83))
        return
    }

    @_spi(Port) public func port_vorbis_encode_global_psych_setup(_ v_vi: Int64, _ v_s: Double, _ v_in: Int64, _ v_x: Int64) throws -> Void {
        var v_ds_0: Double = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_is_0: Int32 = 0
        var v_psy_g_param: Int64 = 0
        var v_value8: Int64 = 0
        let v_conv: Int32 = truncateInteger(v_s, Int32.self)
        let v_conv1: Double = Double(v_conv)
        let v_sub: Double = v_s - v_conv1
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value8 = try load(v_codec_setup, Int64.self)
        v_psy_g_param = try displaced(v_value8, 4944)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idxprom), 8)))
        let v_value12: Double = try load(v_arrayidx, Double.self)
        let v_conv2: Int32 = truncateInteger(v_value12, Int32.self)
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_conv2)
        let v_add_ptr: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idx_ext), 492)))
        try port_llvm_memcpy_p0_p0_i64(v_psy_g_param, v_add_ptr, 492, false)
        let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx4: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idxprom3), 8)))
        let v_value20: Double = try load(v_arrayidx4, Double.self)
        let v_sub5: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul: Double = v_value20 * v_sub5
        let v_add: Int32 = v_conv &+ 1
        let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_add)
        let v_arrayidx7: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idxprom6), 8)))
        let v_value26: Double = try load(v_arrayidx7, Double.self)
        let v_mul8: Double = v_value26 * v_sub
        let v_add9: Double = v_mul + v_mul8
        let v_conv10: Int32 = truncateInteger(v_add9, Int32.self)
        let v_conv11: Double = Double(v_conv10)
        let v_sub12: Double = v_add9 - v_conv11
        let v_cmp: Bool = v_sub12 == Double(bitPattern: 0)
        let v_cmp14: Bool = v_conv10 > 0
        let v_or_cond: Bool = v_cmp && v_cmp14
        let v_dec: Int32 = v_conv10 &+ -1
        v_ds_0 = v_or_cond ? Double(bitPattern: 4607182418800017408) : v_sub12
        v_is_0 = v_or_cond ? v_dec : v_conv10
        v_i_0 = 0
        loop1: while true {
            let v_cmp16: Bool = v_i_0 < 4
            if v_cmp16 {
                let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_is_0)
                let v_arrayidx19: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom18), 492)))
                let v_preecho_thresh: Int64 = try displaced(v_arrayidx19, 4)
                let v_idxprom20: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx21: Int64 = try displaced(v_preecho_thresh, addOffset(0, scaled(Int64(v_idxprom20), 4)))
                let v_value52: Float = try load(v_arrayidx21, Float.self)
                let v_conv22: Double = Double(v_value52)
                let v_sub23: Double = Double(bitPattern: 4607182418800017408) - v_ds_0
                let v_mul24: Double = v_conv22 * v_sub23
                let v_add25: Int32 = v_is_0 &+ 1
                let v_idxprom26: Int64 = Int64(truncatingIfNeeded: v_add25)
                let v_arrayidx27: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom26), 492)))
                let v_preecho_thresh28: Int64 = try displaced(v_arrayidx27, 4)
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx30: Int64 = try displaced(v_preecho_thresh28, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                let v_value62: Float = try load(v_arrayidx30, Float.self)
                let v_conv31: Double = Double(v_value62)
                let v_mul32: Double = v_conv31 * v_ds_0
                let v_add33: Double = v_mul24 + v_mul32
                let v_conv34: Float = Float(v_add33)
                let v_preecho_thresh35: Int64 = try displaced(v_psy_g_param, 4)
                let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx37: Int64 = try displaced(v_preecho_thresh35, addOffset(0, scaled(Int64(v_idxprom36), 4)))
                try store(v_arrayidx37, Float(v_conv34))
                let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_is_0)
                let v_arrayidx39: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom38), 492)))
                let v_postecho_thresh: Int64 = try displaced(v_arrayidx39, 32)
                let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx41: Int64 = try displaced(v_postecho_thresh, addOffset(0, scaled(Int64(v_idxprom40), 4)))
                let v_value76: Float = try load(v_arrayidx41, Float.self)
                let v_conv42: Double = Double(v_value76)
                let v_sub43: Double = Double(bitPattern: 4607182418800017408) - v_ds_0
                let v_mul44: Double = v_conv42 * v_sub43
                let v_add45: Int32 = v_is_0 &+ 1
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_add45)
                let v_arrayidx47: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom46), 492)))
                let v_postecho_thresh48: Int64 = try displaced(v_arrayidx47, 32)
                let v_idxprom49: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx50: Int64 = try displaced(v_postecho_thresh48, addOffset(0, scaled(Int64(v_idxprom49), 4)))
                let v_value86: Float = try load(v_arrayidx50, Float.self)
                let v_conv51: Double = Double(v_value86)
                let v_mul52: Double = v_conv51 * v_ds_0
                let v_add53: Double = v_mul44 + v_mul52
                let v_conv54: Float = Float(v_add53)
                let v_postecho_thresh55: Int64 = try displaced(v_psy_g_param, 32)
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx57: Int64 = try displaced(v_postecho_thresh55, addOffset(0, scaled(Int64(v_idxprom56), 4)))
                try store(v_arrayidx57, Float(v_conv54))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        let v_hi: Int64 = try displaced(v_value8, 5488)
        let v_amplitude_track_dBpersec: Int64 = try displaced(v_hi, 144)
        let v_value98: Double = try load(v_amplitude_track_dBpersec, Double.self)
        let v_conv58: Float = Float(v_value98)
        let v_ampmax_att_per_sec: Int64 = try displaced(v_psy_g_param, 68)
        try store(v_ampmax_att_per_sec, Float(v_conv58))
        return
    }

    @_spi(Port) public func port_vorbis_encode_global_stereo(_ v_vi: Int64, _ v_hi: Int64, _ v_p: Int64) throws -> Void {
        var v_conv1: Int32 = 0
        var v_conv115: Float = 0
        var v_conv170: Float = 0
        var v_conv3: Double = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc153: Int32 = 0
        var v_inc204: Int32 = 0
        var v_inc226: Int32 = 0
        var v_psy_g_param: Int64 = 0
        var v_value11: Int64 = 0
        let v_stereo_point_setting: Int64 = try displaced(v_hi, 104)
        let v_value4: Double = try load(v_stereo_point_setting, Double.self)
        let v_conv: Float = Float(v_value4)
        v_conv1 = truncateInteger(v_conv, Int32.self)
        let v_conv2: Float = Float(v_conv1)
        let v_sub: Float = v_conv - v_conv2
        v_conv3 = Double(v_sub)
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value11 = try load(v_codec_setup, Int64.self)
        v_psy_g_param = try displaced(v_value11, 4944)
        let v_tobool: Bool = v_p != 0
        if v_tobool {
            let v_coupling_prepointamp: Int64 = try displaced(v_psy_g_param, 252)
            let v_arraydecay: Int64 = try displaced(v_coupling_prepointamp, 0)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv1)
            let v_arrayidx: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom), 240)))
            let v_pre: Int64 = try displaced(v_arrayidx, 0)
            let v_arraydecay4: Int64 = try displaced(v_pre, 0)
            try port_llvm_memcpy_p0_p0_i64(v_arraydecay, v_arraydecay4, 60, false)
            let v_coupling_postpointamp: Int64 = try displaced(v_psy_g_param, 312)
            let v_arraydecay5: Int64 = try displaced(v_coupling_postpointamp, 0)
            let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_conv1)
            let v_arrayidx7: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom6), 240)))
            let v_post: Int64 = try displaced(v_arrayidx7, 60)
            let v_arraydecay8: Int64 = try displaced(v_post, 0)
            try port_llvm_memcpy_p0_p0_i64(v_arraydecay5, v_arraydecay8, 60, false)
            let v_managed: Int64 = try displaced(v_hi, 36)
            let v_value34: Int32 = try load(v_managed, Int32.self)
            let v_tobool9: Bool = v_value34 != 0
            if v_tobool9 {
                v_i_0 = 0
                loop2: while true {
                    let v_cmp: Bool = v_i_0 < 15
                    if v_cmp {
                        let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_conv1)
                        let v_arrayidx13: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom12), 240)))
                        let v_kHz14: Int64 = try displaced(v_arrayidx13, 120)
                        let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx16: Int64 = try displaced(v_kHz14, addOffset(0, scaled(Int64(v_idxprom15), 4)))
                        let v_value50: Float = try load(v_arrayidx16, Float.self)
                        let v_conv17: Double = Double(v_value50)
                        let v_sub18: Double = Double(bitPattern: 4607182418800017408) - v_conv3
                        let v_mul: Double = v_conv17 * v_sub18
                        let v_add: Int32 = v_conv1 &+ 1
                        let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_add)
                        let v_arrayidx20: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom19), 240)))
                        let v_kHz21: Int64 = try displaced(v_arrayidx20, 120)
                        let v_idxprom22: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx23: Int64 = try displaced(v_kHz21, addOffset(0, scaled(Int64(v_idxprom22), 4)))
                        let v_value60: Float = try load(v_arrayidx23, Float.self)
                        let v_conv24: Double = Double(v_value60)
                        let v_mul25: Double = v_conv24 * v_conv3
                        let v_add26: Double = v_mul + v_mul25
                        let v_conv27: Float = Float(v_add26)
                        let v_conv28: Double = Double(v_conv27)
                        let v_mul29: Double = v_conv28 * Double(bitPattern: 4652007308841189376)
                        let v_rate: Int64 = try displaced(v_vi, 8)
                        let v_value68: Int64 = try load(v_rate, Int64.self)
                        let v_conv30: Double = Double(v_value68)
                        let v_div: Double = v_mul29 / v_conv30
                        let v_blocksizes: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx31: Int64 = try displaced(v_blocksizes, 0)
                        let v_value73: Int64 = try load(v_arrayidx31, Int64.self)
                        let v_conv32: Double = Double(v_value73)
                        let v_mul33: Double = v_div * v_conv32
                        let v_conv34: Int32 = truncateInteger(v_mul33, Int32.self)
                        let v_coupling_pointlimit: Int64 = try displaced(v_psy_g_param, 132)
                        let v_arrayidx35: Int64 = try displaced(v_coupling_pointlimit, 0)
                        let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx37: Int64 = try displaced(v_arrayidx35, addOffset(0, scaled(Int64(v_idxprom36), 4)))
                        try store(v_arrayidx37, Int32(v_conv34))
                        let v_conv38: Double = Double(v_conv27)
                        let v_mul39: Double = v_conv38 * Double(bitPattern: 4652007308841189376)
                        let v_rate40: Int64 = try displaced(v_vi, 8)
                        let v_value85: Int64 = try load(v_rate40, Int64.self)
                        let v_conv41: Double = Double(v_value85)
                        let v_div42: Double = v_mul39 / v_conv41
                        let v_blocksizes43: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx44: Int64 = try displaced(v_blocksizes43, 8)
                        let v_value90: Int64 = try load(v_arrayidx44, Int64.self)
                        let v_conv45: Double = Double(v_value90)
                        let v_mul46: Double = v_div42 * v_conv45
                        let v_conv47: Int32 = truncateInteger(v_mul46, Int32.self)
                        let v_coupling_pointlimit48: Int64 = try displaced(v_psy_g_param, 132)
                        let v_arrayidx49: Int64 = try displaced(v_coupling_pointlimit48, 60)
                        let v_idxprom50: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx51: Int64 = try displaced(v_arrayidx49, addOffset(0, scaled(Int64(v_idxprom50), 4)))
                        try store(v_arrayidx51, Int32(v_conv47))
                        let v_conv52: Int32 = truncateInteger(v_conv27, Int32.self)
                        let v_coupling_pkHz: Int64 = try displaced(v_psy_g_param, 72)
                        let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx54: Int64 = try displaced(v_coupling_pkHz, addOffset(0, scaled(Int64(v_idxprom53), 4)))
                        try store(v_arrayidx54, Int32(v_conv52))
                        let v_idxprom55: Int64 = Int64(truncatingIfNeeded: v_conv1)
                        let v_arrayidx56: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom55), 240)))
                        let v_lowpasskHz: Int64 = try displaced(v_arrayidx56, 180)
                        let v_idxprom57: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx58: Int64 = try displaced(v_lowpasskHz, addOffset(0, scaled(Int64(v_idxprom57), 4)))
                        let v_value109: Float = try load(v_arrayidx58, Float.self)
                        let v_conv59: Double = Double(v_value109)
                        let v_sub60: Double = Double(bitPattern: 4607182418800017408) - v_conv3
                        let v_mul61: Double = v_conv59 * v_sub60
                        let v_add62: Int32 = v_conv1 &+ 1
                        let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_add62)
                        let v_arrayidx64: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom63), 240)))
                        let v_lowpasskHz65: Int64 = try displaced(v_arrayidx64, 180)
                        let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx67: Int64 = try displaced(v_lowpasskHz65, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                        let v_value119: Float = try load(v_arrayidx67, Float.self)
                        let v_conv68: Double = Double(v_value119)
                        let v_mul69: Double = v_conv68 * v_conv3
                        let v_add70: Double = v_mul61 + v_mul69
                        let v_conv71: Float = Float(v_add70)
                        let v_conv72: Double = Double(v_conv71)
                        let v_mul73: Double = v_conv72 * Double(bitPattern: 4652007308841189376)
                        let v_rate74: Int64 = try displaced(v_vi, 8)
                        let v_value127: Int64 = try load(v_rate74, Int64.self)
                        let v_conv75: Double = Double(v_value127)
                        let v_div76: Double = v_mul73 / v_conv75
                        let v_blocksizes77: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx78: Int64 = try displaced(v_blocksizes77, 0)
                        let v_value132: Int64 = try load(v_arrayidx78, Int64.self)
                        let v_conv79: Double = Double(v_value132)
                        let v_mul80: Double = v_div76 * v_conv79
                        let v_conv81: Int32 = truncateInteger(v_mul80, Int32.self)
                        let v_sliding_lowpass: Int64 = try displaced(v_psy_g_param, 372)
                        let v_arrayidx82: Int64 = try displaced(v_sliding_lowpass, 0)
                        let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx84: Int64 = try displaced(v_arrayidx82, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                        try store(v_arrayidx84, Int32(v_conv81))
                        let v_conv85: Double = Double(v_conv71)
                        let v_mul86: Double = v_conv85 * Double(bitPattern: 4652007308841189376)
                        let v_rate87: Int64 = try displaced(v_vi, 8)
                        let v_value144: Int64 = try load(v_rate87, Int64.self)
                        let v_conv88: Double = Double(v_value144)
                        let v_div89: Double = v_mul86 / v_conv88
                        let v_blocksizes90: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx91: Int64 = try displaced(v_blocksizes90, 8)
                        let v_value149: Int64 = try load(v_arrayidx91, Int64.self)
                        let v_conv92: Double = Double(v_value149)
                        let v_mul93: Double = v_div89 * v_conv92
                        let v_conv94: Int32 = truncateInteger(v_mul93, Int32.self)
                        let v_sliding_lowpass95: Int64 = try displaced(v_psy_g_param, 372)
                        let v_arrayidx96: Int64 = try displaced(v_sliding_lowpass95, 60)
                        let v_idxprom97: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx98: Int64 = try displaced(v_arrayidx96, addOffset(0, scaled(Int64(v_idxprom97), 4)))
                        try store(v_arrayidx98, Int32(v_conv94))
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop2
                    } else {
                        break loop2
                    }
                }
            } else {
                let v_idxprom100: Int64 = Int64(truncatingIfNeeded: v_conv1)
                let v_arrayidx101: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom100), 240)))
                let v_kHz102: Int64 = try displaced(v_arrayidx101, 120)
                let v_arrayidx103: Int64 = try displaced(v_kHz102, 28)
                let v_value163: Float = try load(v_arrayidx103, Float.self)
                let v_conv104: Double = Double(v_value163)
                let v_sub105: Double = Double(bitPattern: 4607182418800017408) - v_conv3
                let v_mul106: Double = v_conv104 * v_sub105
                let v_add107: Int32 = v_conv1 &+ 1
                let v_idxprom108: Int64 = Int64(truncatingIfNeeded: v_add107)
                let v_arrayidx109: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom108), 240)))
                let v_kHz110: Int64 = try displaced(v_arrayidx109, 120)
                let v_arrayidx111: Int64 = try displaced(v_kHz110, 28)
                let v_value172: Float = try load(v_arrayidx111, Float.self)
                let v_conv112: Double = Double(v_value172)
                let v_mul113: Double = v_conv112 * v_conv3
                let v_add114: Double = v_mul106 + v_mul113
                v_conv115 = Float(v_add114)
                v_i_1 = 0
                loop5: while true {
                    let v_cmp117: Bool = v_i_1 < 15
                    if v_cmp117 {
                        let v_conv120: Double = Double(v_conv115)
                        let v_mul121: Double = v_conv120 * Double(bitPattern: 4652007308841189376)
                        let v_rate122: Int64 = try displaced(v_vi, 8)
                        let v_value188: Int64 = try load(v_rate122, Int64.self)
                        let v_conv123: Double = Double(v_value188)
                        let v_div124: Double = v_mul121 / v_conv123
                        let v_blocksizes125: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx126: Int64 = try displaced(v_blocksizes125, 0)
                        let v_value193: Int64 = try load(v_arrayidx126, Int64.self)
                        let v_conv127: Double = Double(v_value193)
                        let v_mul128: Double = v_div124 * v_conv127
                        let v_conv129: Int32 = truncateInteger(v_mul128, Int32.self)
                        let v_coupling_pointlimit130: Int64 = try displaced(v_psy_g_param, 132)
                        let v_arrayidx131: Int64 = try displaced(v_coupling_pointlimit130, 0)
                        let v_idxprom132: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx133: Int64 = try displaced(v_arrayidx131, addOffset(0, scaled(Int64(v_idxprom132), 4)))
                        try store(v_arrayidx133, Int32(v_conv129))
                        let v_conv134: Double = Double(v_conv115)
                        let v_mul135: Double = v_conv134 * Double(bitPattern: 4652007308841189376)
                        let v_rate136: Int64 = try displaced(v_vi, 8)
                        let v_value205: Int64 = try load(v_rate136, Int64.self)
                        let v_conv137: Double = Double(v_value205)
                        let v_div138: Double = v_mul135 / v_conv137
                        let v_blocksizes139: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx140: Int64 = try displaced(v_blocksizes139, 8)
                        let v_value210: Int64 = try load(v_arrayidx140, Int64.self)
                        let v_conv141: Double = Double(v_value210)
                        let v_mul142: Double = v_div138 * v_conv141
                        let v_conv143: Int32 = truncateInteger(v_mul142, Int32.self)
                        let v_coupling_pointlimit144: Int64 = try displaced(v_psy_g_param, 132)
                        let v_arrayidx145: Int64 = try displaced(v_coupling_pointlimit144, 60)
                        let v_idxprom146: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx147: Int64 = try displaced(v_arrayidx145, addOffset(0, scaled(Int64(v_idxprom146), 4)))
                        try store(v_arrayidx147, Int32(v_conv143))
                        let v_conv148: Int32 = truncateInteger(v_conv115, Int32.self)
                        let v_coupling_pkHz149: Int64 = try displaced(v_psy_g_param, 72)
                        let v_idxprom150: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx151: Int64 = try displaced(v_coupling_pkHz149, addOffset(0, scaled(Int64(v_idxprom150), 4)))
                        try store(v_arrayidx151, Int32(v_conv148))
                        v_inc153 = v_i_1 &+ 1
                        v_i_1 = v_inc153
                        continue loop5
                    } else {
                        break loop5
                    }
                }
                let v_idxprom155: Int64 = Int64(truncatingIfNeeded: v_conv1)
                let v_arrayidx156: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom155), 240)))
                let v_lowpasskHz157: Int64 = try displaced(v_arrayidx156, 180)
                let v_arrayidx158: Int64 = try displaced(v_lowpasskHz157, 28)
                let v_value229: Float = try load(v_arrayidx158, Float.self)
                let v_conv159: Double = Double(v_value229)
                let v_sub160: Double = Double(bitPattern: 4607182418800017408) - v_conv3
                let v_mul161: Double = v_conv159 * v_sub160
                let v_add162: Int32 = v_conv1 &+ 1
                let v_idxprom163: Int64 = Int64(truncatingIfNeeded: v_add162)
                let v_arrayidx164: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom163), 240)))
                let v_lowpasskHz165: Int64 = try displaced(v_arrayidx164, 180)
                let v_arrayidx166: Int64 = try displaced(v_lowpasskHz165, 28)
                let v_value238: Float = try load(v_arrayidx166, Float.self)
                let v_conv167: Double = Double(v_value238)
                let v_mul168: Double = v_conv167 * v_conv3
                let v_add169: Double = v_mul161 + v_mul168
                v_conv170 = Float(v_add169)
                v_i_2 = 0
                loop8: while true {
                    let v_cmp172: Bool = v_i_2 < 15
                    if v_cmp172 {
                        let v_conv175: Double = Double(v_conv170)
                        let v_mul176: Double = v_conv175 * Double(bitPattern: 4652007308841189376)
                        let v_rate177: Int64 = try displaced(v_vi, 8)
                        let v_value253: Int64 = try load(v_rate177, Int64.self)
                        let v_conv178: Double = Double(v_value253)
                        let v_div179: Double = v_mul176 / v_conv178
                        let v_blocksizes180: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx181: Int64 = try displaced(v_blocksizes180, 0)
                        let v_value258: Int64 = try load(v_arrayidx181, Int64.self)
                        let v_conv182: Double = Double(v_value258)
                        let v_mul183: Double = v_div179 * v_conv182
                        let v_conv184: Int32 = truncateInteger(v_mul183, Int32.self)
                        let v_sliding_lowpass185: Int64 = try displaced(v_psy_g_param, 372)
                        let v_arrayidx186: Int64 = try displaced(v_sliding_lowpass185, 0)
                        let v_idxprom187: Int64 = Int64(truncatingIfNeeded: v_i_2)
                        let v_arrayidx188: Int64 = try displaced(v_arrayidx186, addOffset(0, scaled(Int64(v_idxprom187), 4)))
                        try store(v_arrayidx188, Int32(v_conv184))
                        let v_conv189: Double = Double(v_conv170)
                        let v_mul190: Double = v_conv189 * Double(bitPattern: 4652007308841189376)
                        let v_rate191: Int64 = try displaced(v_vi, 8)
                        let v_value270: Int64 = try load(v_rate191, Int64.self)
                        let v_conv192: Double = Double(v_value270)
                        let v_div193: Double = v_mul190 / v_conv192
                        let v_blocksizes194: Int64 = try displaced(v_value11, 0)
                        let v_arrayidx195: Int64 = try displaced(v_blocksizes194, 8)
                        let v_value275: Int64 = try load(v_arrayidx195, Int64.self)
                        let v_conv196: Double = Double(v_value275)
                        let v_mul197: Double = v_div193 * v_conv196
                        let v_conv198: Int32 = truncateInteger(v_mul197, Int32.self)
                        let v_sliding_lowpass199: Int64 = try displaced(v_psy_g_param, 372)
                        let v_arrayidx200: Int64 = try displaced(v_sliding_lowpass199, 60)
                        let v_idxprom201: Int64 = Int64(truncatingIfNeeded: v_i_2)
                        let v_arrayidx202: Int64 = try displaced(v_arrayidx200, addOffset(0, scaled(Int64(v_idxprom201), 4)))
                        try store(v_arrayidx202, Int32(v_conv198))
                        v_inc204 = v_i_2 &+ 1
                        v_i_2 = v_inc204
                        continue loop8
                    } else {
                        break loop8
                    }
                }
            }
        } else {
            v_i_3 = 0
            loop10: while true {
                let v_cmp208: Bool = v_i_3 < 15
                if v_cmp208 {
                    let v_blocksizes211: Int64 = try displaced(v_value11, 0)
                    let v_arrayidx212: Int64 = try displaced(v_blocksizes211, 0)
                    let v_value292: Int64 = try load(v_arrayidx212, Int64.self)
                    let v_conv213: Int32 = Int32(truncatingIfNeeded: v_value292)
                    let v_sliding_lowpass214: Int64 = try displaced(v_psy_g_param, 372)
                    let v_arrayidx215: Int64 = try displaced(v_sliding_lowpass214, 0)
                    let v_idxprom216: Int64 = Int64(truncatingIfNeeded: v_i_3)
                    let v_arrayidx217: Int64 = try displaced(v_arrayidx215, addOffset(0, scaled(Int64(v_idxprom216), 4)))
                    try store(v_arrayidx217, Int32(v_conv213))
                    let v_blocksizes218: Int64 = try displaced(v_value11, 0)
                    let v_arrayidx219: Int64 = try displaced(v_blocksizes218, 8)
                    let v_value301: Int64 = try load(v_arrayidx219, Int64.self)
                    let v_conv220: Int32 = Int32(truncatingIfNeeded: v_value301)
                    let v_sliding_lowpass221: Int64 = try displaced(v_psy_g_param, 372)
                    let v_arrayidx222: Int64 = try displaced(v_sliding_lowpass221, 60)
                    let v_idxprom223: Int64 = Int64(truncatingIfNeeded: v_i_3)
                    let v_arrayidx224: Int64 = try displaced(v_arrayidx222, addOffset(0, scaled(Int64(v_idxprom223), 4)))
                    try store(v_arrayidx224, Int32(v_conv220))
                    v_inc226 = v_i_3 &+ 1
                    v_i_3 = v_inc226
                    continue loop10
                } else {
                    break loop10
                }
            }
        }
        return
    }

    @_spi(Port) public func port_vorbis_encode_init(_ v_vi: Int64, _ v_channels: Int64, _ v_rate: Int64, _ v_max_bitrate: Int64, _ v_nominal_bitrate: Int64, _ v_min_bitrate: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call1: Int32 = 0
        var v_retval_0: Int32 = 0
        v_call = try port_vorbis_encode_setup_managed(v_vi, v_channels, v_rate, v_max_bitrate, v_nominal_bitrate, v_min_bitrate)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            try port_vorbis_info_clear(v_vi)
            v_retval_0 = v_call
        } else {
            v_call1 = try port_vorbis_encode_setup_init(v_vi)
            let v_tobool2: Bool = v_call1 != 0
            if v_tobool2 {
                try port_vorbis_info_clear(v_vi)
                v_retval_0 = v_call1
            } else {
                v_retval_0 = v_call1
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_encode_init_vbr(_ v_vi: Int64, _ v_channels: Int64, _ v_rate: Int64, _ v_base_quality: Float) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call1: Int32 = 0
        var v_retval_0: Int32 = 0
        v_call = try port_vorbis_encode_setup_vbr(v_vi, v_channels, v_rate, v_base_quality)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            try port_vorbis_info_clear(v_vi)
            v_retval_0 = v_call
        } else {
            v_call1 = try port_vorbis_encode_setup_init(v_vi)
            let v_tobool2: Bool = v_call1 != 0
            if v_tobool2 {
                try port_vorbis_info_clear(v_vi)
                v_retval_0 = v_call1
            } else {
                v_retval_0 = v_call1
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_encode_map_n_res_setup(_ v_vi: Int64, _ v_s: Double, _ v_maps: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc57: Int32 = 0
        var v_j_0: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_value13: Int64 = 0
        var v_value4: Int64 = 0
        var v_value9: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value4 = try load(v_codec_setup, Int64.self)
        let v_conv: Int32 = truncateInteger(v_s, Int32.self)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx: Int64 = try displaced(v_maps, addOffset(0, scaled(Int64(v_idxprom), 16)))
        let v_map1: Int64 = try displaced(v_arrayidx, 0)
        v_value9 = try load(v_map1, Int64.self)
        let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx3: Int64 = try displaced(v_maps, addOffset(0, scaled(Int64(v_idxprom2), 16)))
        let v_res4: Int64 = try displaced(v_arrayidx3, 8)
        v_value13 = try load(v_res4, Int64.self)
        let v_blocksizes: Int64 = try displaced(v_value4, 0)
        let v_arrayidx5: Int64 = try displaced(v_blocksizes, 0)
        let v_value16: Int64 = try load(v_arrayidx5, Int64.self)
        let v_blocksizes6: Int64 = try displaced(v_value4, 0)
        let v_arrayidx7: Int64 = try displaced(v_blocksizes6, 8)
        let v_value19: Int64 = try load(v_arrayidx7, Int64.self)
        let v_cmp: Bool = v_value16 == v_value19
        v_spec_select = v_cmp ? 1 : 2
        v_i_0 = 0
        loop1: while true {
            let v_cmp9: Bool = v_i_0 < v_spec_select
            if v_cmp9 {
                let v_call: Int64 = try port_calloc(1, 3208)
                let v_map_param: Int64 = try displaced(v_value4, 808)
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx12: Int64 = try displaced(v_map_param, addOffset(0, scaled(Int64(v_idxprom11), 8)))
                try store(v_arrayidx12, Int64(v_call))
                let v_call13: Int64 = try port_calloc(1, 16)
                let v_mode_param: Int64 = try displaced(v_value4, 40)
                let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx15: Int64 = try displaced(v_mode_param, addOffset(0, scaled(Int64(v_idxprom14), 8)))
                try store(v_arrayidx15, Int64(v_call13))
                let v_mode_param16: Int64 = try displaced(v_value4, 40)
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx18: Int64 = try displaced(v_mode_param16, addOffset(0, scaled(Int64(v_idxprom17), 8)))
                let v_value46: Int64 = try load(v_arrayidx18, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_add_ptr: Int64 = try displaced((tableBase + 26480), addOffset(0, scaled(Int64(v_idx_ext), 16)))
                try port_llvm_memcpy_p0_p0_i64(v_value46, v_add_ptr, 16, false)
                let v_modes19: Int64 = try displaced(v_value4, 16)
                let v_value52: Int32 = try load(v_modes19, Int32.self)
                let v_cmp20: Bool = v_i_0 >= v_value52
                if v_cmp20 {
                    let v_add: Int32 = v_i_0 &+ 1
                    let v_modes23: Int64 = try displaced(v_value4, 16)
                    try store(v_modes23, Int32(v_add))
                } else {
                }
                let v_map_type: Int64 = try displaced(v_value4, 552)
                let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx26: Int64 = try displaced(v_map_type, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                try store(v_arrayidx26, Int32(0))
                let v_map_param27: Int64 = try displaced(v_value4, 808)
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx29: Int64 = try displaced(v_map_param27, addOffset(0, scaled(Int64(v_idxprom28), 8)))
                let v_value68: Int64 = try load(v_arrayidx29, Int64.self)
                let v_idx_ext30: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_add_ptr31: Int64 = try displaced(v_value9, addOffset(0, scaled(Int64(v_idx_ext30), 3208)))
                try port_llvm_memcpy_p0_p0_i64(v_value68, v_add_ptr31, 3208, false)
                let v_maps32: Int64 = try displaced(v_value4, 20)
                let v_value73: Int32 = try load(v_maps32, Int32.self)
                let v_cmp33: Bool = v_i_0 >= v_value73
                if v_cmp33 {
                    let v_add36: Int32 = v_i_0 &+ 1
                    let v_maps37: Int64 = try displaced(v_value4, 20)
                    try store(v_maps37, Int32(v_add36))
                } else {
                }
                v_j_0 = 0
                loop7: while true {
                    let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx41: Int64 = try displaced(v_value9, addOffset(0, scaled(Int64(v_idxprom40), 3208)))
                    let v_submaps: Int64 = try displaced(v_arrayidx41, 0)
                    let v_value90: Int32 = try load(v_submaps, Int32.self)
                    let v_cmp42: Bool = v_j_0 < v_value90
                    if v_cmp42 {
                        let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx46: Int64 = try displaced(v_value9, addOffset(0, scaled(Int64(v_idxprom45), 3208)))
                        let v_residuesubmap: Int64 = try displaced(v_arrayidx46, 1092)
                        let v_idxprom47: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx48: Int64 = try displaced(v_residuesubmap, addOffset(0, scaled(Int64(v_idxprom47), 4)))
                        let v_value98: Int32 = try load(v_arrayidx48, Int32.self)
                        let v_idxprom49: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx50: Int64 = try displaced(v_value9, addOffset(0, scaled(Int64(v_idxprom49), 3208)))
                        let v_residuesubmap51: Int64 = try displaced(v_arrayidx50, 1092)
                        let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx53: Int64 = try displaced(v_residuesubmap51, addOffset(0, scaled(Int64(v_idxprom52), 4)))
                        let v_value104: Int32 = try load(v_arrayidx53, Int32.self)
                        let v_idx_ext54: Int64 = Int64(truncatingIfNeeded: v_value104)
                        let v_add_ptr55: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_idx_ext54), 56)))
                        try port_vorbis_encode_residue_setup(v_vi, v_value98, v_i_0, v_add_ptr55)
                        v_inc = v_j_0 &+ 1
                        v_j_0 = v_inc
                        continue loop7
                    } else {
                        break loop7
                    }
                }
                v_inc57 = v_i_0 &+ 1
                v_i_0 = v_inc57
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    @_spi(Port) public func port_vorbis_encode_noisebias_setup(_ v_vi: Int64, _ v_s: Double, _ v_block: Int32, _ v_suppress: Int64, _ v_in: Int64, _ v_guard: Int64, _ v_userbias: Double) throws -> Void {
        var v_add59: Float = 0
        var v_conv: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc49: Int32 = 0
        var v_inc85: Int32 = 0
        var v_inc88: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_sub: Double = 0
        var v_value15: Int64 = 0
        v_conv = truncateInteger(v_s, Int32.self)
        let v_conv1: Double = Double(v_conv)
        v_sub = v_s - v_conv1
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value11: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_param: Int64 = try displaced(v_value11, 4912)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
        v_value15 = try load(v_arrayidx, Int64.self)
        let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx3: Int64 = try displaced(v_suppress, addOffset(0, scaled(Int64(v_idxprom2), 4)))
        let v_value18: Int32 = try load(v_arrayidx3, Int32.self)
        let v_conv4: Double = Double(v_value18)
        let v_sub5: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul: Double = v_conv4 * v_sub5
        let v_add: Int32 = v_conv &+ 1
        let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_add)
        let v_arrayidx7: Int64 = try displaced(v_suppress, addOffset(0, scaled(Int64(v_idxprom6), 4)))
        let v_value25: Int32 = try load(v_arrayidx7, Int32.self)
        let v_conv8: Double = Double(v_value25)
        let v_mul9: Double = v_conv8 * v_sub
        let v_add10: Double = v_mul + v_mul9
        let v_conv11: Float = Float(v_add10)
        let v_noisemaxsupp: Int64 = try displaced(v_value15, 108)
        try store(v_noisemaxsupp, Float(v_conv11))
        let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx13: Int64 = try displaced(v_guard, addOffset(0, scaled(Int64(v_idxprom12), 12)))
        let v_lo: Int64 = try displaced(v_arrayidx13, 0)
        let v_value35: Int32 = try load(v_lo, Int32.self)
        let v_noisewindowlomin: Int64 = try displaced(v_value15, 120)
        try store(v_noisewindowlomin, Int32(v_value35))
        let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx15: Int64 = try displaced(v_guard, addOffset(0, scaled(Int64(v_idxprom14), 12)))
        let v_hi: Int64 = try displaced(v_arrayidx15, 4)
        let v_value41: Int32 = try load(v_hi, Int32.self)
        let v_noisewindowhimin: Int64 = try displaced(v_value15, 124)
        try store(v_noisewindowhimin, Int32(v_value41))
        let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx17: Int64 = try displaced(v_guard, addOffset(0, scaled(Int64(v_idxprom16), 12)))
        let v_fixed: Int64 = try displaced(v_arrayidx17, 8)
        let v_value47: Int32 = try load(v_fixed, Int32.self)
        let v_noisewindowfixed: Int64 = try displaced(v_value15, 128)
        try store(v_noisewindowfixed, Int32(v_value47))
        v_j_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_j_0 < 3
            if v_cmp {
                v_i_0 = 0
                loop2: while true {
                    let v_cmp20: Bool = v_i_0 < 17
                    if v_cmp20 {
                        let v_idxprom23: Int64 = Int64(truncatingIfNeeded: v_conv)
                        let v_arrayidx24: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom23), 204)))
                        let v_data: Int64 = try displaced(v_arrayidx24, 0)
                        let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx26: Int64 = try displaced(v_data, addOffset(0, scaled(Int64(v_idxprom25), 68)))
                        let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx28: Int64 = try displaced(v_arrayidx26, addOffset(0, scaled(Int64(v_idxprom27), 4)))
                        let v_value72: Int32 = try load(v_arrayidx28, Int32.self)
                        let v_conv29: Double = Double(v_value72)
                        let v_sub30: Double = Double(bitPattern: 4607182418800017408) - v_sub
                        let v_mul31: Double = v_conv29 * v_sub30
                        let v_add32: Int32 = v_conv &+ 1
                        let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_add32)
                        let v_arrayidx34: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom33), 204)))
                        let v_data35: Int64 = try displaced(v_arrayidx34, 0)
                        let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx37: Int64 = try displaced(v_data35, addOffset(0, scaled(Int64(v_idxprom36), 68)))
                        let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx39: Int64 = try displaced(v_arrayidx37, addOffset(0, scaled(Int64(v_idxprom38), 4)))
                        let v_value84: Int32 = try load(v_arrayidx39, Int32.self)
                        let v_conv40: Double = Double(v_value84)
                        let v_mul41: Double = v_conv40 * v_sub
                        let v_add42: Double = v_mul31 + v_mul41
                        let v_conv43: Float = Float(v_add42)
                        let v_noiseoff: Int64 = try displaced(v_value15, 132)
                        let v_idxprom44: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx45: Int64 = try displaced(v_noiseoff, addOffset(0, scaled(Int64(v_idxprom44), 68)))
                        let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx47: Int64 = try displaced(v_arrayidx45, addOffset(0, scaled(Int64(v_idxprom46), 4)))
                        try store(v_arrayidx47, Float(v_conv43))
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop2
                    } else {
                        break loop2
                    }
                }
                v_inc49 = v_j_0 &+ 1
                v_j_0 = v_inc49
                continue loop1
            } else {
                v_j_1 = 0
                break loop1
            }
        }
        loop5: while true {
            let v_cmp52: Bool = v_j_1 < 3
            if v_cmp52 {
                let v_noiseoff55: Int64 = try displaced(v_value15, 132)
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx57: Int64 = try displaced(v_noiseoff55, addOffset(0, scaled(Int64(v_idxprom56), 68)))
                let v_arrayidx58: Int64 = try displaced(v_arrayidx57, 0)
                let v_value108: Float = try load(v_arrayidx58, Float.self)
                v_add59 = v_value108 + Float(bitPattern: 1086324736)
                v_i_1 = 0
                loop7: while true {
                    let v_cmp61: Bool = v_i_1 < 17
                    if v_cmp61 {
                        let v_noiseoff64: Int64 = try displaced(v_value15, 132)
                        let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx66: Int64 = try displaced(v_noiseoff64, addOffset(0, scaled(Int64(v_idxprom65), 68)))
                        let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx68: Int64 = try displaced(v_arrayidx66, addOffset(0, scaled(Int64(v_idxprom67), 4)))
                        let v_value123: Float = try load(v_arrayidx68, Float.self)
                        let v_conv69: Double = Double(v_value123)
                        let v_add70: Double = v_conv69 + v_userbias
                        let v_conv71: Float = Float(v_add70)
                        try store(v_arrayidx68, Float(v_conv71))
                        let v_noiseoff72: Int64 = try displaced(v_value15, 132)
                        let v_idxprom73: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx74: Int64 = try displaced(v_noiseoff72, addOffset(0, scaled(Int64(v_idxprom73), 68)))
                        let v_idxprom75: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx76: Int64 = try displaced(v_arrayidx74, addOffset(0, scaled(Int64(v_idxprom75), 4)))
                        let v_value133: Float = try load(v_arrayidx76, Float.self)
                        let v_cmp77: Bool = v_value133 < v_add59
                        if v_cmp77 {
                            let v_noiseoff79: Int64 = try displaced(v_value15, 132)
                            let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_j_1)
                            let v_arrayidx81: Int64 = try displaced(v_noiseoff79, addOffset(0, scaled(Int64(v_idxprom80), 68)))
                            let v_idxprom82: Int64 = Int64(truncatingIfNeeded: v_i_1)
                            let v_arrayidx83: Int64 = try displaced(v_arrayidx81, addOffset(0, scaled(Int64(v_idxprom82), 4)))
                            try store(v_arrayidx83, Float(v_add59))
                        } else {
                        }
                        v_inc85 = v_i_1 &+ 1
                        v_i_1 = v_inc85
                        continue loop7
                    } else {
                        break loop7
                    }
                }
                v_inc88 = v_j_1 &+ 1
                v_j_1 = v_inc88
                continue loop5
            } else {
                break loop5
            }
        }
        return
    }

    @_spi(Port) public func port_vorbis_encode_peak_setup(_ v_vi: Int64, _ v_s: Double, _ v_block: Int32, _ v_suppress: Int64) throws -> Void {
        let v_conv: Int32 = truncateInteger(v_s, Int32.self)
        let v_conv1: Double = Double(v_conv)
        let v_sub: Double = v_s - v_conv1
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value8: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_param: Int64 = try displaced(v_value8, 4912)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
        let v_value12: Int64 = try load(v_arrayidx, Int64.self)
        let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx3: Int64 = try displaced(v_suppress, addOffset(0, scaled(Int64(v_idxprom2), 4)))
        let v_value15: Int32 = try load(v_arrayidx3, Int32.self)
        let v_conv4: Double = Double(v_value15)
        let v_sub5: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul: Double = v_conv4 * v_sub5
        let v_add: Int32 = v_conv &+ 1
        let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_add)
        let v_arrayidx7: Int64 = try displaced(v_suppress, addOffset(0, scaled(Int64(v_idxprom6), 4)))
        let v_value22: Int32 = try load(v_arrayidx7, Int32.self)
        let v_conv8: Double = Double(v_value22)
        let v_mul9: Double = v_conv8 * v_sub
        let v_add10: Double = v_mul + v_mul9
        let v_conv11: Float = Float(v_add10)
        let v_tone_abs_limit: Int64 = try displaced(v_value12, 32)
        try store(v_tone_abs_limit, Float(v_conv11))
        return
    }

    @_spi(Port) public func port_vorbis_encode_psyset_setup(_ v_vi: Int64, _ v_s: Double, _ v_nn_start: Int64, _ v_nn_partition: Int64, _ v_nn_thresh: Int64, _ v_block: Int32) throws -> Void {
        var v_call: Int64 = 0
        var v_conv: Int32 = 0
        var v_hi1: Int64 = 0
        var v_p_0: Int64 = 0
        var v_value11: Int64 = 0
        var v_value7: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value7 = try load(v_codec_setup, Int64.self)
        let v_psy_param: Int64 = try displaced(v_value7, 4912)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
        v_value11 = try load(v_arrayidx, Int64.self)
        v_hi1 = try displaced(v_value7, 5488)
        v_conv = truncateInteger(v_s, Int32.self)
        let v_psys: Int64 = try displaced(v_value7, 36)
        let v_value15: Int32 = try load(v_psys, Int32.self)
        let v_cmp: Bool = v_block >= v_value15
        if v_cmp {
            let v_add: Int32 = v_block &+ 1
            let v_psys3: Int64 = try displaced(v_value7, 36)
            try store(v_psys3, Int32(v_add))
        } else {
        }
        let v_tobool: Bool = v_value11 != 0
        if v_tobool {
            v_p_0 = v_value11
        } else {
            v_call = try port_calloc(1, 520)
            let v_psy_param5: Int64 = try displaced(v_value7, 4912)
            let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_block)
            let v_arrayidx7: Int64 = try displaced(v_psy_param5, addOffset(0, scaled(Int64(v_idxprom6), 8)))
            try store(v_arrayidx7, Int64(v_call))
            v_p_0 = v_call
        }
        try port_llvm_memcpy_p0_p0_i64(v_p_0, (tableBase + 25952), 520, false)
        let v_shr: Int32 = v_block >> 1
        let v_blockflag: Int64 = try displaced(v_p_0, 0)
        try store(v_blockflag, Int32(v_shr))
        let v_noise_normalize_p: Int64 = try displaced(v_hi1, 92)
        let v_value43: Int32 = try load(v_noise_normalize_p, Int32.self)
        let v_tobool9: Bool = v_value43 != 0
        if v_tobool9 {
            let v_normal_p: Int64 = try displaced(v_p_0, 500)
            try store(v_normal_p, Int32(1))
            let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx12: Int64 = try displaced(v_nn_start, addOffset(0, scaled(Int64(v_idxprom11), 4)))
            let v_value52: Int32 = try load(v_arrayidx12, Int32.self)
            let v_normal_start: Int64 = try displaced(v_p_0, 504)
            try store(v_normal_start, Int32(v_value52))
            let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx14: Int64 = try displaced(v_nn_partition, addOffset(0, scaled(Int64(v_idxprom13), 4)))
            let v_value57: Int32 = try load(v_arrayidx14, Int32.self)
            let v_normal_partition: Int64 = try displaced(v_p_0, 508)
            try store(v_normal_partition, Int32(v_value57))
            let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx16: Int64 = try displaced(v_nn_thresh, addOffset(0, scaled(Int64(v_idxprom15), 8)))
            let v_value62: Double = try load(v_arrayidx16, Double.self)
            let v_normal_thresh: Int64 = try displaced(v_p_0, 512)
            try store(v_normal_thresh, Double(v_value62))
        } else {
        }
        return
    }

    @_spi(Port) public func port_vorbis_encode_residue_setup(_ v_vi: Int64, _ v_number: Int32, _ v_block: Int32, _ v_res: Int64) throws -> Void {
        var v_booklist_0: Int32 = 0
        var v_booklist_1: Int32 = 0
        var v_booklist_2: Int32 = 0
        var v_booklist_3: Int32 = 0
        var v_booklist_4: Int32 = 0
        var v_booklist_5: Int32 = 0
        var v_call: Int64 = 0
        var v_ch_0: Int32 = 0
        var v_ch_1: Int32 = 0
        var v_ch_2: Int32 = 0
        var v_ch_4: Int32 = 0
        var v_div: Double = 0
        var v_freq_0: Double = 0
        var v_freq_1: Double = 0
        var v_freq_2: Double = 0
        var v_freq_3: Double = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc127: Int32 = 0
        var v_inc141: Int32 = 0
        var v_inc144: Int32 = 0
        var v_inc21: Int32 = 0
        var v_inc219: Int32 = 0
        var v_inc223: Int32 = 0
        var v_inc226: Int32 = 0
        var v_inc51: Int32 = 0
        var v_inc65: Int32 = 0
        var v_inc68: Int32 = 0
        var v_inc91: Int32 = 0
        var v_inc94: Int32 = 0
        var v_j_0: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_k_3: Int32 = 0
        var v_k185_0: Int32 = 0
        var v_mul166: Double = 0
        var v_mul172: Double = 0
        var v_shr: Int64 = 0
        var v_spec_select144: Int32 = 0
        var v_value345: Int64 = 0
        var v_value5: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value5 = try load(v_codec_setup, Int64.self)
        v_call = try port_malloc(2848)
        let v_residue_param: Int64 = try displaced(v_value5, 2344)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_number)
        let v_arrayidx: Int64 = try displaced(v_residue_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
        try store(v_arrayidx, Int64(v_call))
        let v_res1: Int64 = try displaced(v_res, 16)
        let v_value13: Int64 = try load(v_res1, Int64.self)
        try port_llvm_memcpy_p0_p0_i64(v_call, v_value13, 2848, false)
        let v_residues: Int64 = try displaced(v_value5, 28)
        let v_value17: Int32 = try load(v_residues, Int32.self)
        let v_cmp: Bool = v_value17 <= v_number
        if v_cmp {
            let v_add: Int32 = v_number &+ 1
            let v_residues2: Int64 = try displaced(v_value5, 28)
            try store(v_residues2, Int32(v_add))
        } else {
        }
        let v_grouping: Int64 = try displaced(v_res, 8)
        let v_value28: Int32 = try load(v_grouping, Int32.self)
        let v_grouping3: Int64 = try displaced(v_call, 16)
        try store(v_grouping3, Int32(v_value28))
        let v_res_type: Int64 = try displaced(v_res, 0)
        let v_value32: Int32 = try load(v_res_type, Int32.self)
        let v_residue_type: Int64 = try displaced(v_value5, 2088)
        let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_number)
        let v_arrayidx5: Int64 = try displaced(v_residue_type, addOffset(0, scaled(Int64(v_idxprom4), 4)))
        try store(v_arrayidx5, Int32(v_value32))
        let v_hi: Int64 = try displaced(v_value5, 5488)
        let v_managed: Int64 = try displaced(v_hi, 36)
        let v_value39: Int32 = try load(v_managed, Int32.self)
        let v_tobool: Bool = v_value39 != 0
        if v_tobool {
            v_i_0 = 0
            loop3: while true {
                let v_partitions: Int64 = try displaced(v_call, 20)
                let v_value48: Int32 = try load(v_partitions, Int32.self)
                let v_cmp7: Bool = v_i_0 < v_value48
                if v_cmp7 {
                    v_k_0 = 0
                    loop4: while true {
                        let v_cmp9: Bool = v_k_0 < 4
                        if v_cmp9 {
                            let v_books_base_managed: Int64 = try displaced(v_res, 48)
                            let v_value60: Int64 = try load(v_books_base_managed, Int64.self)
                            let v_books: Int64 = try displaced(v_value60, 0)
                            let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_i_0)
                            let v_arrayidx12: Int64 = try displaced(v_books, addOffset(0, scaled(Int64(v_idxprom11), 32)))
                            let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_k_0)
                            let v_arrayidx14: Int64 = try displaced(v_arrayidx12, addOffset(0, scaled(Int64(v_idxprom13), 8)))
                            let v_value66: Int64 = try load(v_arrayidx14, Int64.self)
                            let v_tobool15: Bool = v_value66 != 0
                            if v_tobool15 {
                                let v_shl: Int32 = 1 << v_k_0
                                let v_secondstages: Int64 = try displaced(v_call, 32)
                                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx18: Int64 = try displaced(v_secondstages, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                                let v_value74: Int32 = try load(v_arrayidx18, Int32.self)
                                let v_or: Int32 = v_value74 | v_shl
                                try store(v_arrayidx18, Int32(v_or))
                            } else {
                            }
                            v_inc = v_k_0 &+ 1
                            v_k_0 = v_inc
                            continue loop4
                        } else {
                            break loop4
                        }
                    }
                    v_inc21 = v_i_0 &+ 1
                    v_i_0 = v_inc21
                    continue loop3
                } else {
                    break loop3
                }
            }
            let v_book_aux_managed: Int64 = try displaced(v_res, 32)
            let v_value81: Int64 = try load(v_book_aux_managed, Int64.self)
            let v_call23: Int32 = try port_book_dup_or_new(v_value5, v_value81)
            let v_groupbook: Int64 = try displaced(v_call, 28)
            try store(v_groupbook, Int32(v_call23))
            let v_book_aux_managed24: Int64 = try displaced(v_res, 32)
            let v_value87: Int64 = try load(v_book_aux_managed24, Int64.self)
            let v_book_param: Int64 = try displaced(v_value5, 2856)
            let v_groupbook25: Int64 = try displaced(v_call, 28)
            let v_value90: Int32 = try load(v_groupbook25, Int32.self)
            let v_idxprom26: Int64 = Int64(truncatingIfNeeded: v_value90)
            let v_arrayidx27: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom26), 8)))
            try store(v_arrayidx27, Int64(v_value87))
            (v_booklist_0, v_i_1) = (0, 0)
            loop10: while true {
                let v_partitions29: Int64 = try displaced(v_call, 20)
                let v_value102: Int32 = try load(v_partitions29, Int32.self)
                let v_cmp30: Bool = v_i_1 < v_value102
                if v_cmp30 {
                    (v_k_1, v_booklist_1) = (0, v_booklist_0)
                    loop11: while true {
                        let v_cmp33: Bool = v_k_1 < 4
                        if v_cmp33 {
                            let v_books_base_managed35: Int64 = try displaced(v_res, 48)
                            let v_value115: Int64 = try load(v_books_base_managed35, Int64.self)
                            let v_books36: Int64 = try displaced(v_value115, 0)
                            let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_i_1)
                            let v_arrayidx38: Int64 = try displaced(v_books36, addOffset(0, scaled(Int64(v_idxprom37), 32)))
                            let v_idxprom39: Int64 = Int64(truncatingIfNeeded: v_k_1)
                            let v_arrayidx40: Int64 = try displaced(v_arrayidx38, addOffset(0, scaled(Int64(v_idxprom39), 8)))
                            let v_value121: Int64 = try load(v_arrayidx40, Int64.self)
                            let v_tobool41: Bool = v_value121 != 0
                            if v_tobool41 {
                                let v_books_base_managed43: Int64 = try displaced(v_res, 48)
                                let v_value126: Int64 = try load(v_books_base_managed43, Int64.self)
                                let v_books44: Int64 = try displaced(v_value126, 0)
                                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx46: Int64 = try displaced(v_books44, addOffset(0, scaled(Int64(v_idxprom45), 32)))
                                let v_idxprom47: Int64 = Int64(truncatingIfNeeded: v_k_1)
                                let v_arrayidx48: Int64 = try displaced(v_arrayidx46, addOffset(0, scaled(Int64(v_idxprom47), 8)))
                                let v_value132: Int64 = try load(v_arrayidx48, Int64.self)
                                let v_call49: Int32 = try port_book_dup_or_new(v_value5, v_value132)
                                let v_booklist50: Int64 = try displaced(v_call, 288)
                                v_inc51 = v_booklist_1 &+ 1
                                let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_booklist_1)
                                let v_arrayidx53: Int64 = try displaced(v_booklist50, addOffset(0, scaled(Int64(v_idxprom52), 4)))
                                try store(v_arrayidx53, Int32(v_call49))
                                let v_books_base_managed54: Int64 = try displaced(v_res, 48)
                                let v_value140: Int64 = try load(v_books_base_managed54, Int64.self)
                                let v_books55: Int64 = try displaced(v_value140, 0)
                                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                let v_arrayidx57: Int64 = try displaced(v_books55, addOffset(0, scaled(Int64(v_idxprom56), 32)))
                                let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_k_1)
                                let v_arrayidx59: Int64 = try displaced(v_arrayidx57, addOffset(0, scaled(Int64(v_idxprom58), 8)))
                                let v_value146: Int64 = try load(v_arrayidx59, Int64.self)
                                let v_book_param60: Int64 = try displaced(v_value5, 2856)
                                let v_idxprom61: Int64 = Int64(truncatingIfNeeded: v_call49)
                                let v_arrayidx62: Int64 = try displaced(v_book_param60, addOffset(0, scaled(Int64(v_idxprom61), 8)))
                                try store(v_arrayidx62, Int64(v_value146))
                                v_booklist_2 = v_inc51
                            } else {
                                v_booklist_2 = v_booklist_1
                            }
                            v_inc65 = v_k_1 &+ 1
                            (v_k_1, v_booklist_1) = (v_inc65, v_booklist_2)
                            continue loop11
                        } else {
                            break loop11
                        }
                    }
                    v_inc68 = v_i_1 &+ 1
                    (v_booklist_0, v_i_1) = (v_booklist_1, v_inc68)
                    continue loop10
                } else {
                    break loop10
                }
            }
        } else {
            v_i_2 = 0
            loop16: while true {
                let v_partitions71: Int64 = try displaced(v_call, 20)
                let v_value158: Int32 = try load(v_partitions71, Int32.self)
                let v_cmp72: Bool = v_i_2 < v_value158
                if v_cmp72 {
                    v_k_2 = 0
                    loop17: while true {
                        let v_cmp75: Bool = v_k_2 < 4
                        if v_cmp75 {
                            let v_books_base: Int64 = try displaced(v_res, 40)
                            let v_value170: Int64 = try load(v_books_base, Int64.self)
                            let v_books77: Int64 = try displaced(v_value170, 0)
                            let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_i_2)
                            let v_arrayidx79: Int64 = try displaced(v_books77, addOffset(0, scaled(Int64(v_idxprom78), 32)))
                            let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_k_2)
                            let v_arrayidx81: Int64 = try displaced(v_arrayidx79, addOffset(0, scaled(Int64(v_idxprom80), 8)))
                            let v_value176: Int64 = try load(v_arrayidx81, Int64.self)
                            let v_tobool82: Bool = v_value176 != 0
                            if v_tobool82 {
                                let v_shl84: Int32 = 1 << v_k_2
                                let v_secondstages85: Int64 = try displaced(v_call, 32)
                                let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_i_2)
                                let v_arrayidx87: Int64 = try displaced(v_secondstages85, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                                let v_value184: Int32 = try load(v_arrayidx87, Int32.self)
                                let v_or88: Int32 = v_value184 | v_shl84
                                try store(v_arrayidx87, Int32(v_or88))
                            } else {
                            }
                            v_inc91 = v_k_2 &+ 1
                            v_k_2 = v_inc91
                            continue loop17
                        } else {
                            break loop17
                        }
                    }
                    v_inc94 = v_i_2 &+ 1
                    v_i_2 = v_inc94
                    continue loop16
                } else {
                    break loop16
                }
            }
            let v_book_aux: Int64 = try displaced(v_res, 24)
            let v_value191: Int64 = try load(v_book_aux, Int64.self)
            let v_call96: Int32 = try port_book_dup_or_new(v_value5, v_value191)
            let v_groupbook97: Int64 = try displaced(v_call, 28)
            try store(v_groupbook97, Int32(v_call96))
            let v_book_aux98: Int64 = try displaced(v_res, 24)
            let v_value196: Int64 = try load(v_book_aux98, Int64.self)
            let v_book_param99: Int64 = try displaced(v_value5, 2856)
            let v_groupbook100: Int64 = try displaced(v_call, 28)
            let v_value199: Int32 = try load(v_groupbook100, Int32.self)
            let v_idxprom101: Int64 = Int64(truncatingIfNeeded: v_value199)
            let v_arrayidx102: Int64 = try displaced(v_book_param99, addOffset(0, scaled(Int64(v_idxprom101), 8)))
            try store(v_arrayidx102, Int64(v_value196))
            (v_booklist_3, v_i_3) = (0, 0)
            loop23: while true {
                let v_partitions104: Int64 = try displaced(v_call, 20)
                let v_value211: Int32 = try load(v_partitions104, Int32.self)
                let v_cmp105: Bool = v_i_3 < v_value211
                if v_cmp105 {
                    (v_k_3, v_booklist_4) = (0, v_booklist_3)
                    loop24: while true {
                        let v_cmp108: Bool = v_k_3 < 4
                        if v_cmp108 {
                            let v_books_base110: Int64 = try displaced(v_res, 40)
                            let v_value223: Int64 = try load(v_books_base110, Int64.self)
                            let v_books111: Int64 = try displaced(v_value223, 0)
                            let v_idxprom112: Int64 = Int64(truncatingIfNeeded: v_i_3)
                            let v_arrayidx113: Int64 = try displaced(v_books111, addOffset(0, scaled(Int64(v_idxprom112), 32)))
                            let v_idxprom114: Int64 = Int64(truncatingIfNeeded: v_k_3)
                            let v_arrayidx115: Int64 = try displaced(v_arrayidx113, addOffset(0, scaled(Int64(v_idxprom114), 8)))
                            let v_value229: Int64 = try load(v_arrayidx115, Int64.self)
                            let v_tobool116: Bool = v_value229 != 0
                            if v_tobool116 {
                                let v_books_base119: Int64 = try displaced(v_res, 40)
                                let v_value234: Int64 = try load(v_books_base119, Int64.self)
                                let v_books120: Int64 = try displaced(v_value234, 0)
                                let v_idxprom121: Int64 = Int64(truncatingIfNeeded: v_i_3)
                                let v_arrayidx122: Int64 = try displaced(v_books120, addOffset(0, scaled(Int64(v_idxprom121), 32)))
                                let v_idxprom123: Int64 = Int64(truncatingIfNeeded: v_k_3)
                                let v_arrayidx124: Int64 = try displaced(v_arrayidx122, addOffset(0, scaled(Int64(v_idxprom123), 8)))
                                let v_value240: Int64 = try load(v_arrayidx124, Int64.self)
                                let v_call125: Int32 = try port_book_dup_or_new(v_value5, v_value240)
                                let v_booklist126: Int64 = try displaced(v_call, 288)
                                v_inc127 = v_booklist_4 &+ 1
                                let v_idxprom128: Int64 = Int64(truncatingIfNeeded: v_booklist_4)
                                let v_arrayidx129: Int64 = try displaced(v_booklist126, addOffset(0, scaled(Int64(v_idxprom128), 4)))
                                try store(v_arrayidx129, Int32(v_call125))
                                let v_books_base130: Int64 = try displaced(v_res, 40)
                                let v_value248: Int64 = try load(v_books_base130, Int64.self)
                                let v_books131: Int64 = try displaced(v_value248, 0)
                                let v_idxprom132: Int64 = Int64(truncatingIfNeeded: v_i_3)
                                let v_arrayidx133: Int64 = try displaced(v_books131, addOffset(0, scaled(Int64(v_idxprom132), 32)))
                                let v_idxprom134: Int64 = Int64(truncatingIfNeeded: v_k_3)
                                let v_arrayidx135: Int64 = try displaced(v_arrayidx133, addOffset(0, scaled(Int64(v_idxprom134), 8)))
                                let v_value254: Int64 = try load(v_arrayidx135, Int64.self)
                                let v_book_param136: Int64 = try displaced(v_value5, 2856)
                                let v_idxprom137: Int64 = Int64(truncatingIfNeeded: v_call125)
                                let v_arrayidx138: Int64 = try displaced(v_book_param136, addOffset(0, scaled(Int64(v_idxprom137), 8)))
                                try store(v_arrayidx138, Int64(v_value254))
                                v_booklist_5 = v_inc127
                            } else {
                                v_booklist_5 = v_booklist_4
                            }
                            v_inc141 = v_k_3 &+ 1
                            (v_k_3, v_booklist_4) = (v_inc141, v_booklist_5)
                            continue loop24
                        } else {
                            break loop24
                        }
                    }
                    v_inc144 = v_i_3 &+ 1
                    (v_booklist_3, v_i_3) = (v_booklist_4, v_inc144)
                    continue loop23
                } else {
                    break loop23
                }
            }
        }
        let v_hi147: Int64 = try displaced(v_value5, 5488)
        let v_lowpass_kHz: Int64 = try displaced(v_hi147, 112)
        let v_value264: Double = try load(v_lowpass_kHz, Double.self)
        let v_mul: Double = v_value264 * Double(bitPattern: 4652007308841189376)
        let v_floor_param: Int64 = try displaced(v_value5, 1576)
        let v_idxprom148: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx149: Int64 = try displaced(v_floor_param, addOffset(0, scaled(Int64(v_idxprom148), 8)))
        let v_value269: Int64 = try load(v_arrayidx149, Int64.self)
        let v_rate: Int64 = try displaced(v_vi, 8)
        let v_value271: Int64 = try load(v_rate, Int64.self)
        let v_conv: Double = Double(v_value271)
        v_div = v_conv / Double(bitPattern: 4611686018427387904)
        let v_blocksizes: Int64 = try displaced(v_value5, 0)
        let v_idxprom150: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx151: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_idxprom150), 8)))
        let v_value277: Int64 = try load(v_arrayidx151, Int64.self)
        v_shr = v_value277 >> 1
        let v_cmp152: Bool = v_mul > v_div
        v_freq_0 = v_cmp152 ? v_div : v_mul
        let v_div156: Double = v_freq_0 / v_div
        let v_conv157: Double = Double(v_shr)
        let v_mul158: Double = v_div156 * v_conv157
        let v_conv159: Int32 = truncateInteger(v_mul158, Int32.self)
        let v_n: Int64 = try displaced(v_value269, 1116)
        try store(v_n, Int32(v_conv159))
        let v_limit_type: Int64 = try displaced(v_res, 4)
        let v_value288: Int32 = try load(v_limit_type, Int32.self)
        switch v_value288 {
        case 1:
            let v_hi160: Int64 = try displaced(v_value5, 5488)
            let v_managed161: Int64 = try displaced(v_hi160, 36)
            let v_value295: Int32 = try load(v_managed161, Int32.self)
            let v_tobool162: Bool = v_value295 != 0
            if v_tobool162 {
                let v_psy_g_param: Int64 = try displaced(v_value5, 4944)
                let v_coupling_pkHz: Int64 = try displaced(v_psy_g_param, 72)
                let v_arrayidx164: Int64 = try displaced(v_coupling_pkHz, 56)
                let v_value303: Int32 = try load(v_arrayidx164, Int32.self)
                let v_conv165: Double = Double(v_value303)
                v_mul166 = v_conv165 * Double(bitPattern: 4652007308841189376)
                v_freq_1 = v_mul166
            } else {
                let v_psy_g_param168: Int64 = try displaced(v_value5, 4944)
                let v_coupling_pkHz169: Int64 = try displaced(v_psy_g_param168, 72)
                let v_arrayidx170: Int64 = try displaced(v_coupling_pkHz169, 28)
                let v_value311: Int32 = try load(v_arrayidx170, Int32.self)
                let v_conv171: Double = Double(v_value311)
                v_mul172 = v_conv171 * Double(bitPattern: 4652007308841189376)
                v_freq_1 = v_mul172
            }
            let v_cmp174: Bool = v_freq_1 > v_div
            v_freq_2 = v_cmp174 ? v_div : v_freq_1
            v_freq_3 = v_freq_2
        case 2:
            v_freq_3 = Double(bitPattern: 4643000109586448384)
        default:
            v_freq_3 = v_freq_0
        }
        let v_residue_type179: Int64 = try displaced(v_value5, 2088)
        let v_idxprom180: Int64 = Int64(truncatingIfNeeded: v_number)
        let v_arrayidx181: Int64 = try displaced(v_residue_type179, addOffset(0, scaled(Int64(v_idxprom180), 4)))
        let v_value324: Int32 = try load(v_arrayidx181, Int32.self)
        let v_cmp182: Bool = v_value324 == 2
        if v_cmp182 {
            (v_ch_0, v_i_4) = (0, 0)
            loop36: while true {
                let v_maps: Int64 = try displaced(v_value5, 20)
                let v_value335: Int32 = try load(v_maps, Int32.self)
                let v_cmp187: Bool = v_i_4 < v_value335
                let v_cmp189: Bool = v_ch_0 == 0
                let v_spec_select: Bool = v_cmp187 ? v_cmp189 : false
                if v_spec_select {
                    let v_map_param: Int64 = try displaced(v_value5, 808)
                    let v_idxprom192: Int64 = Int64(truncatingIfNeeded: v_i_4)
                    let v_arrayidx193: Int64 = try displaced(v_map_param, addOffset(0, scaled(Int64(v_idxprom192), 8)))
                    v_value345 = try load(v_arrayidx193, Int64.self)
                    (v_j_0, v_ch_1) = (0, v_ch_0)
                    loop38: while true {
                        let v_submaps: Int64 = try displaced(v_value345, 0)
                        let v_value353: Int32 = try load(v_submaps, Int32.self)
                        let v_cmp195: Bool = v_j_0 < v_value353
                        let v_cmp198: Bool = v_ch_1 == 0
                        let v_spec_select143: Bool = v_cmp195 ? v_cmp198 : false
                        if v_spec_select143 {
                            let v_residuesubmap: Int64 = try displaced(v_value345, 1092)
                            let v_idxprom202: Int64 = Int64(truncatingIfNeeded: v_j_0)
                            let v_arrayidx203: Int64 = try displaced(v_residuesubmap, addOffset(0, scaled(Int64(v_idxprom202), 4)))
                            let v_value362: Int32 = try load(v_arrayidx203, Int32.self)
                            let v_cmp204: Bool = v_value362 == v_number
                            if v_cmp204 {
                                (v_k185_0, v_ch_2) = (0, v_ch_1)
                                loop40: while true {
                                    let v_channels: Int64 = try displaced(v_vi, 4)
                                    let v_value372: Int32 = try load(v_channels, Int32.self)
                                    let v_cmp208: Bool = v_k185_0 < v_value372
                                    if v_cmp208 {
                                        let v_chmuxlist: Int64 = try displaced(v_value345, 4)
                                        let v_idxprom211: Int64 = Int64(truncatingIfNeeded: v_k185_0)
                                        let v_arrayidx212: Int64 = try displaced(v_chmuxlist, addOffset(0, scaled(Int64(v_idxprom211), 4)))
                                        let v_value378: Int32 = try load(v_arrayidx212, Int32.self)
                                        let v_cmp213: Bool = v_value378 == v_j_0
                                        let v_inc216: Int32 = v_ch_2 &+ 1
                                        v_spec_select144 = v_cmp213 ? v_inc216 : v_ch_2
                                        v_inc219 = v_k185_0 &+ 1
                                        (v_k185_0, v_ch_2) = (v_inc219, v_spec_select144)
                                        continue loop40
                                    } else {
                                        v_ch_4 = v_ch_2
                                        break loop40
                                    }
                                }
                            } else {
                                v_ch_4 = v_ch_1
                            }
                            v_inc223 = v_j_0 &+ 1
                            (v_j_0, v_ch_1) = (v_inc223, v_ch_4)
                            continue loop38
                        } else {
                            break loop38
                        }
                    }
                    v_inc226 = v_i_4 &+ 1
                    (v_ch_0, v_i_4) = (v_ch_1, v_inc226)
                    continue loop36
                } else {
                    break loop36
                }
            }
            let v_div228: Double = v_freq_3 / v_div
            let v_conv229: Double = Double(v_shr)
            let v_mul230: Double = v_div228 * v_conv229
            let v_conv231: Double = Double(v_ch_0)
            let v_mul232: Double = v_mul230 * v_conv231
            let v_grouping233: Int64 = try displaced(v_call, 16)
            let v_value390: Int32 = try load(v_grouping233, Int32.self)
            let v_conv234: Double = Double(v_value390)
            let v_div235: Double = v_mul232 / v_conv234
            let v_add236: Double = v_div235 + Double(bitPattern: 4606281698874543309)
            let v_conv237: Int32 = truncateInteger(v_add236, Int32.self)
            let v_grouping238: Int64 = try displaced(v_call, 16)
            let v_value396: Int32 = try load(v_grouping238, Int32.self)
            let v_mul239: Int32 = v_conv237 &* v_value396
            let v_conv240: Int64 = Int64(truncatingIfNeeded: v_mul239)
            let v_end: Int64 = try displaced(v_call, 8)
            try store(v_end, Int64(v_conv240))
            let v_end241: Int64 = try displaced(v_call, 8)
            let v_value402: Int64 = try load(v_end241, Int64.self)
            let v_conv242: Int64 = Int64(truncatingIfNeeded: v_ch_0)
            let v_mul243: Int64 = v_shr &* v_conv242
            let v_cmp244: Bool = v_value402 > v_mul243
            if v_cmp244 {
                let v_conv247: Int64 = Int64(truncatingIfNeeded: v_ch_0)
                let v_mul248: Int64 = v_shr &* v_conv247
                let v_grouping249: Int64 = try displaced(v_call, 16)
                let v_value412: Int32 = try load(v_grouping249, Int32.self)
                let v_conv250: Int64 = Int64(truncatingIfNeeded: v_value412)
                let v_div251: Int64 = try signedDivision(v_mul248, v_conv250, remainder: false)
                let v_grouping252: Int64 = try displaced(v_call, 16)
                let v_value416: Int32 = try load(v_grouping252, Int32.self)
                let v_conv253: Int64 = Int64(truncatingIfNeeded: v_value416)
                let v_mul254: Int64 = v_div251 &* v_conv253
                let v_end255: Int64 = try displaced(v_call, 8)
                try store(v_end255, Int64(v_mul254))
            } else {
            }
        } else {
            let v_div258: Double = v_freq_3 / v_div
            let v_conv259: Double = Double(v_shr)
            let v_mul260: Double = v_div258 * v_conv259
            let v_grouping261: Int64 = try displaced(v_call, 16)
            let v_value426: Int32 = try load(v_grouping261, Int32.self)
            let v_conv262: Double = Double(v_value426)
            let v_div263: Double = v_mul260 / v_conv262
            let v_add264: Double = v_div263 + Double(bitPattern: 4606281698874543309)
            let v_conv265: Int32 = truncateInteger(v_add264, Int32.self)
            let v_grouping266: Int64 = try displaced(v_call, 16)
            let v_value432: Int32 = try load(v_grouping266, Int32.self)
            let v_mul267: Int32 = v_conv265 &* v_value432
            let v_conv268: Int64 = Int64(truncatingIfNeeded: v_mul267)
            let v_end269: Int64 = try displaced(v_call, 8)
            try store(v_end269, Int64(v_conv268))
            let v_end270: Int64 = try displaced(v_call, 8)
            let v_value438: Int64 = try load(v_end270, Int64.self)
            let v_cmp271: Bool = v_value438 > v_shr
            if v_cmp271 {
                let v_grouping274: Int64 = try displaced(v_call, 16)
                let v_value443: Int32 = try load(v_grouping274, Int32.self)
                let v_conv275: Int64 = Int64(truncatingIfNeeded: v_value443)
                let v_div276: Int64 = try signedDivision(v_shr, v_conv275, remainder: false)
                let v_grouping277: Int64 = try displaced(v_call, 16)
                let v_value447: Int32 = try load(v_grouping277, Int32.self)
                let v_conv278: Int64 = Int64(truncatingIfNeeded: v_value447)
                let v_mul279: Int64 = v_div276 &* v_conv278
                let v_end280: Int64 = try displaced(v_call, 8)
                try store(v_end280, Int64(v_mul279))
            } else {
            }
        }
        let v_end283: Int64 = try displaced(v_call, 8)
        let v_value454: Int64 = try load(v_end283, Int64.self)
        let v_cmp284: Bool = v_value454 == 0
        if v_cmp284 {
            let v_grouping287: Int64 = try displaced(v_call, 16)
            let v_value460: Int32 = try load(v_grouping287, Int32.self)
            let v_conv288: Int64 = Int64(truncatingIfNeeded: v_value460)
            let v_end289: Int64 = try displaced(v_call, 8)
            try store(v_end289, Int64(v_conv288))
        } else {
        }
        return
    }

    @_spi(Port) public func port_vorbis_encode_setup_init(_ v_vi: Int64) throws -> Int32 {
        var v_cond: Double = 0
        var v_hi1: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_spec_select167: Int32 = 0
        var v_value2: Int64 = 0
        var v_value302: Double = 0
        var v_value304: Int64 = 0
        var v_value306: Int64 = 0
        var v_value308: Int64 = 0
        var v_value314: Double = 0
        var v_value60: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value2 = try load(v_codec_setup, Int64.self)
        v_hi1 = try displaced(v_value2, 5488)
        let v_cmp: Bool = v_value2 == 0
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_channels: Int64 = try displaced(v_vi, 4)
            let v_value10: Int32 = try load(v_channels, Int32.self)
            let v_cmp2: Bool = v_value10 < 1
            if v_cmp2 {
                v_retval_0 = -131
            } else {
                let v_channels3: Int64 = try displaced(v_vi, 4)
                let v_value15: Int32 = try load(v_channels3, Int32.self)
                let v_cmp4: Bool = v_value15 > 255
                if v_cmp4 {
                    v_retval_0 = -131
                } else {
                    let v_impulse_block_p: Int64 = try displaced(v_hi1, 88)
                    let v_value20: Int32 = try load(v_impulse_block_p, Int32.self)
                    let v_tobool: Bool = v_value20 != 0
                    v_spec_select = v_tobool ? 0 : 1
                    let v_ath_floating_dB: Int64 = try displaced(v_hi1, 128)
                    let v_value24: Double = try load(v_ath_floating_dB, Double.self)
                    let v_cmp9: Bool = v_value24 > Double(bitPattern: 13858701953325858816)
                    if v_cmp9 {
                        let v_ath_floating_dB11: Int64 = try displaced(v_hi1, 128)
                        try store(v_ath_floating_dB11, Double(Double(bitPattern: 13858701953325858816)))
                    } else {
                    }
                    let v_ath_floating_dB13: Int64 = try displaced(v_hi1, 128)
                    let v_value33: Double = try load(v_ath_floating_dB13, Double.self)
                    let v_cmp14: Bool = v_value33 < Double(bitPattern: 13864612927836782592)
                    if v_cmp14 {
                        let v_ath_floating_dB16: Int64 = try displaced(v_hi1, 128)
                        try store(v_ath_floating_dB16, Double(Double(bitPattern: 13864612927836782592)))
                    } else {
                    }
                    let v_amplitude_track_dBpersec: Int64 = try displaced(v_hi1, 144)
                    let v_value42: Double = try load(v_amplitude_track_dBpersec, Double.self)
                    let v_cmp18: Bool = v_value42 > Double(bitPattern: 0)
                    if v_cmp18 {
                        let v_amplitude_track_dBpersec20: Int64 = try displaced(v_hi1, 144)
                        try store(v_amplitude_track_dBpersec20, Double(Double(bitPattern: 0)))
                    } else {
                    }
                    let v_amplitude_track_dBpersec22: Int64 = try displaced(v_hi1, 144)
                    let v_value51: Double = try load(v_amplitude_track_dBpersec22, Double.self)
                    let v_cmp23: Bool = v_value51 < Double(bitPattern: 13904980329019473920)
                    if v_cmp23 {
                        let v_amplitude_track_dBpersec25: Int64 = try displaced(v_hi1, 144)
                        try store(v_amplitude_track_dBpersec25, Double(Double(bitPattern: 13904980329019473920)))
                    } else {
                    }
                    let v_setup27: Int64 = try displaced(v_hi1, 8)
                    v_value60 = try load(v_setup27, Int64.self)
                    let v_cmp28: Bool = v_value60 == 0
                    if v_cmp28 {
                        v_retval_0 = -131
                    } else {
                        let v_set_in_stone: Int64 = try displaced(v_hi1, 0)
                        try store(v_set_in_stone, Int32(1))
                        let v_base_setting: Int64 = try displaced(v_hi1, 16)
                        let v_value67: Double = try load(v_base_setting, Double.self)
                        let v_blocksize_short: Int64 = try displaced(v_value60, 48)
                        let v_value69: Int64 = try load(v_blocksize_short, Int64.self)
                        let v_blocksize_long: Int64 = try displaced(v_value60, 56)
                        let v_value71: Int64 = try load(v_blocksize_long, Int64.self)
                        try port_vorbis_encode_blocksize_setup(v_vi, v_value67, v_value69, v_value71)
                        let v_blocksizes: Int64 = try displaced(v_value2, 0)
                        let v_arrayidx: Int64 = try displaced(v_blocksizes, 0)
                        let v_value76: Int64 = try load(v_arrayidx, Int64.self)
                        let v_blocksizes31: Int64 = try displaced(v_value2, 0)
                        let v_arrayidx32: Int64 = try displaced(v_blocksizes31, 8)
                        let v_value79: Int64 = try load(v_arrayidx32, Int64.self)
                        let v_cmp33: Bool = v_value76 == v_value79
                        v_spec_select167 = v_cmp33 ? 1 : 0
                        v_i_0 = 0
                        loop13: while true {
                            let v_floor_mappings: Int64 = try displaced(v_value60, 288)
                            let v_value88: Int32 = try load(v_floor_mappings, Int32.self)
                            let v_cmp36: Bool = v_i_0 < v_value88
                            if v_cmp36 {
                                let v_base_setting37: Int64 = try displaced(v_hi1, 16)
                                let v_value93: Double = try load(v_base_setting37, Double.self)
                                let v_conv: Int32 = truncateInteger(v_value93, Int32.self)
                                let v_floor_books: Int64 = try displaced(v_value60, 272)
                                let v_value96: Int64 = try load(v_floor_books, Int64.self)
                                let v_floor_params: Int64 = try displaced(v_value60, 280)
                                let v_value98: Int64 = try load(v_floor_params, Int64.self)
                                let v_floor_mapping_list: Int64 = try displaced(v_value60, 296)
                                let v_value100: Int64 = try load(v_floor_mapping_list, Int64.self)
                                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                let v_arrayidx38: Int64 = try displaced(v_value100, addOffset(0, scaled(Int64(v_idxprom), 8)))
                                let v_value103: Int64 = try load(v_arrayidx38, Int64.self)
                                try port_vorbis_encode_floor_setup(v_vi, v_conv, v_value96, v_value98, v_value103)
                                v_inc = v_i_0 &+ 1
                                v_i_0 = v_inc
                                continue loop13
                            } else {
                                break loop13
                            }
                        }
                        let v_trigger_setting: Int64 = try displaced(v_hi1, 152)
                        let v_value108: Double = try load(v_trigger_setting, Double.self)
                        let v_global_params: Int64 = try displaced(v_value60, 248)
                        let v_value110: Int64 = try load(v_global_params, Int64.self)
                        let v_global_mapping: Int64 = try displaced(v_value60, 256)
                        let v_value112: Int64 = try load(v_global_mapping, Int64.self)
                        try port_vorbis_encode_global_psych_setup(v_vi, v_value108, v_value110, v_value112)
                        let v_stereo_modes: Int64 = try displaced(v_value60, 264)
                        let v_value116: Int64 = try load(v_stereo_modes, Int64.self)
                        try port_vorbis_encode_global_stereo(v_vi, v_hi1, v_value116)
                        let v_base_setting39: Int64 = try displaced(v_hi1, 16)
                        let v_value120: Double = try load(v_base_setting39, Double.self)
                        let v_psy_noise_normal_start: Int64 = try displaced(v_value60, 184)
                        let v_arrayidx40: Int64 = try displaced(v_psy_noise_normal_start, 0)
                        let v_value123: Int64 = try load(v_arrayidx40, Int64.self)
                        let v_psy_noise_normal_partition: Int64 = try displaced(v_value60, 200)
                        let v_arrayidx41: Int64 = try displaced(v_psy_noise_normal_partition, 0)
                        let v_value126: Int64 = try load(v_arrayidx41, Int64.self)
                        let v_psy_noise_normal_thresh: Int64 = try displaced(v_value60, 216)
                        let v_value128: Int64 = try load(v_psy_noise_normal_thresh, Int64.self)
                        try port_vorbis_encode_psyset_setup(v_vi, v_value120, v_value123, v_value126, v_value128, 0)
                        let v_base_setting42: Int64 = try displaced(v_hi1, 16)
                        let v_value132: Double = try load(v_base_setting42, Double.self)
                        let v_psy_noise_normal_start43: Int64 = try displaced(v_value60, 184)
                        let v_arrayidx44: Int64 = try displaced(v_psy_noise_normal_start43, 0)
                        let v_value135: Int64 = try load(v_arrayidx44, Int64.self)
                        let v_psy_noise_normal_partition45: Int64 = try displaced(v_value60, 200)
                        let v_arrayidx46: Int64 = try displaced(v_psy_noise_normal_partition45, 0)
                        let v_value138: Int64 = try load(v_arrayidx46, Int64.self)
                        let v_psy_noise_normal_thresh47: Int64 = try displaced(v_value60, 216)
                        let v_value140: Int64 = try load(v_psy_noise_normal_thresh47, Int64.self)
                        try port_vorbis_encode_psyset_setup(v_vi, v_value132, v_value135, v_value138, v_value140, 1)
                        let v_tobool48: Bool = v_spec_select167 != 0
                        if v_tobool48 {
                        } else {
                            let v_base_setting50: Int64 = try displaced(v_hi1, 16)
                            let v_value147: Double = try load(v_base_setting50, Double.self)
                            let v_psy_noise_normal_start51: Int64 = try displaced(v_value60, 184)
                            let v_arrayidx52: Int64 = try displaced(v_psy_noise_normal_start51, 8)
                            let v_value150: Int64 = try load(v_arrayidx52, Int64.self)
                            let v_psy_noise_normal_partition53: Int64 = try displaced(v_value60, 200)
                            let v_arrayidx54: Int64 = try displaced(v_psy_noise_normal_partition53, 8)
                            let v_value153: Int64 = try load(v_arrayidx54, Int64.self)
                            let v_psy_noise_normal_thresh55: Int64 = try displaced(v_value60, 216)
                            let v_value155: Int64 = try load(v_psy_noise_normal_thresh55, Int64.self)
                            try port_vorbis_encode_psyset_setup(v_vi, v_value147, v_value150, v_value153, v_value155, 2)
                            let v_base_setting56: Int64 = try displaced(v_hi1, 16)
                            let v_value158: Double = try load(v_base_setting56, Double.self)
                            let v_psy_noise_normal_start57: Int64 = try displaced(v_value60, 184)
                            let v_arrayidx58: Int64 = try displaced(v_psy_noise_normal_start57, 8)
                            let v_value161: Int64 = try load(v_arrayidx58, Int64.self)
                            let v_psy_noise_normal_partition59: Int64 = try displaced(v_value60, 200)
                            let v_arrayidx60: Int64 = try displaced(v_psy_noise_normal_partition59, 8)
                            let v_value164: Int64 = try load(v_arrayidx60, Int64.self)
                            let v_psy_noise_normal_thresh61: Int64 = try displaced(v_value60, 216)
                            let v_value166: Int64 = try load(v_psy_noise_normal_thresh61, Int64.self)
                            try port_vorbis_encode_psyset_setup(v_vi, v_value158, v_value161, v_value164, v_value166, 3)
                        }
                        let v_block: Int64 = try displaced(v_hi1, 160)
                        let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                        let v_arrayidx64: Int64 = try displaced(v_block, addOffset(0, scaled(Int64(v_idxprom63), 32)))
                        let v_tone_mask_setting: Int64 = try displaced(v_arrayidx64, 0)
                        let v_value173: Double = try load(v_tone_mask_setting, Double.self)
                        let v_psy_tone_masteratt: Int64 = try displaced(v_value60, 64)
                        let v_value175: Int64 = try load(v_psy_tone_masteratt, Int64.self)
                        let v_psy_tone_0dB: Int64 = try displaced(v_value60, 72)
                        let v_value177: Int64 = try load(v_psy_tone_0dB, Int64.self)
                        let v_psy_tone_adj_impulse: Int64 = try displaced(v_value60, 88)
                        let v_value179: Int64 = try load(v_psy_tone_adj_impulse, Int64.self)
                        try port_vorbis_encode_tonemask_setup(v_vi, v_value173, 0, v_value175, v_value177, v_value179)
                        let v_block65: Int64 = try displaced(v_hi1, 160)
                        let v_arrayidx66: Int64 = try displaced(v_block65, 32)
                        let v_tone_mask_setting67: Int64 = try displaced(v_arrayidx66, 0)
                        let v_value185: Double = try load(v_tone_mask_setting67, Double.self)
                        let v_psy_tone_masteratt68: Int64 = try displaced(v_value60, 64)
                        let v_value187: Int64 = try load(v_psy_tone_masteratt68, Int64.self)
                        let v_psy_tone_0dB69: Int64 = try displaced(v_value60, 72)
                        let v_value189: Int64 = try load(v_psy_tone_0dB69, Int64.self)
                        let v_psy_tone_adj_other: Int64 = try displaced(v_value60, 104)
                        let v_value191: Int64 = try load(v_psy_tone_adj_other, Int64.self)
                        try port_vorbis_encode_tonemask_setup(v_vi, v_value185, 1, v_value187, v_value189, v_value191)
                        let v_tobool70: Bool = v_spec_select167 != 0
                        if v_tobool70 {
                        } else {
                            let v_block72: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx73: Int64 = try displaced(v_block72, 64)
                            let v_tone_mask_setting74: Int64 = try displaced(v_arrayidx73, 0)
                            let v_value200: Double = try load(v_tone_mask_setting74, Double.self)
                            let v_psy_tone_masteratt75: Int64 = try displaced(v_value60, 64)
                            let v_value202: Int64 = try load(v_psy_tone_masteratt75, Int64.self)
                            let v_psy_tone_0dB76: Int64 = try displaced(v_value60, 72)
                            let v_value204: Int64 = try load(v_psy_tone_0dB76, Int64.self)
                            let v_psy_tone_adj_other77: Int64 = try displaced(v_value60, 104)
                            let v_value206: Int64 = try load(v_psy_tone_adj_other77, Int64.self)
                            try port_vorbis_encode_tonemask_setup(v_vi, v_value200, 2, v_value202, v_value204, v_value206)
                            let v_block78: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx79: Int64 = try displaced(v_block78, 96)
                            let v_tone_mask_setting80: Int64 = try displaced(v_arrayidx79, 0)
                            let v_value211: Double = try load(v_tone_mask_setting80, Double.self)
                            let v_psy_tone_masteratt81: Int64 = try displaced(v_value60, 64)
                            let v_value213: Int64 = try load(v_psy_tone_masteratt81, Int64.self)
                            let v_psy_tone_0dB82: Int64 = try displaced(v_value60, 72)
                            let v_value215: Int64 = try load(v_psy_tone_0dB82, Int64.self)
                            let v_psy_tone_adj_long: Int64 = try displaced(v_value60, 96)
                            let v_value217: Int64 = try load(v_psy_tone_adj_long, Int64.self)
                            try port_vorbis_encode_tonemask_setup(v_vi, v_value211, 3, v_value213, v_value215, v_value217)
                        }
                        let v_block84: Int64 = try displaced(v_hi1, 160)
                        let v_idxprom85: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                        let v_arrayidx86: Int64 = try displaced(v_block84, addOffset(0, scaled(Int64(v_idxprom85), 32)))
                        let v_noise_compand_setting: Int64 = try displaced(v_arrayidx86, 24)
                        let v_value224: Double = try load(v_noise_compand_setting, Double.self)
                        let v_psy_noise_compand: Int64 = try displaced(v_value60, 160)
                        let v_value226: Int64 = try load(v_psy_noise_compand, Int64.self)
                        let v_psy_noise_compand_short_mapping: Int64 = try displaced(v_value60, 168)
                        let v_value228: Int64 = try load(v_psy_noise_compand_short_mapping, Int64.self)
                        try port_vorbis_encode_compand_setup(v_vi, v_value224, 0, v_value226, v_value228)
                        let v_block87: Int64 = try displaced(v_hi1, 160)
                        let v_arrayidx88: Int64 = try displaced(v_block87, 32)
                        let v_noise_compand_setting89: Int64 = try displaced(v_arrayidx88, 24)
                        let v_value234: Double = try load(v_noise_compand_setting89, Double.self)
                        let v_psy_noise_compand90: Int64 = try displaced(v_value60, 160)
                        let v_value236: Int64 = try load(v_psy_noise_compand90, Int64.self)
                        let v_psy_noise_compand_short_mapping91: Int64 = try displaced(v_value60, 168)
                        let v_value238: Int64 = try load(v_psy_noise_compand_short_mapping91, Int64.self)
                        try port_vorbis_encode_compand_setup(v_vi, v_value234, 1, v_value236, v_value238)
                        let v_tobool92: Bool = v_spec_select167 != 0
                        if v_tobool92 {
                        } else {
                            let v_block94: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx95: Int64 = try displaced(v_block94, 64)
                            let v_noise_compand_setting96: Int64 = try displaced(v_arrayidx95, 24)
                            let v_value247: Double = try load(v_noise_compand_setting96, Double.self)
                            let v_psy_noise_compand97: Int64 = try displaced(v_value60, 160)
                            let v_value249: Int64 = try load(v_psy_noise_compand97, Int64.self)
                            let v_psy_noise_compand_long_mapping: Int64 = try displaced(v_value60, 176)
                            let v_value251: Int64 = try load(v_psy_noise_compand_long_mapping, Int64.self)
                            try port_vorbis_encode_compand_setup(v_vi, v_value247, 2, v_value249, v_value251)
                            let v_block98: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx99: Int64 = try displaced(v_block98, 96)
                            let v_noise_compand_setting100: Int64 = try displaced(v_arrayidx99, 24)
                            let v_value256: Double = try load(v_noise_compand_setting100, Double.self)
                            let v_psy_noise_compand101: Int64 = try displaced(v_value60, 160)
                            let v_value258: Int64 = try load(v_psy_noise_compand101, Int64.self)
                            let v_psy_noise_compand_long_mapping102: Int64 = try displaced(v_value60, 176)
                            let v_value260: Int64 = try load(v_psy_noise_compand_long_mapping102, Int64.self)
                            try port_vorbis_encode_compand_setup(v_vi, v_value256, 3, v_value258, v_value260)
                        }
                        let v_block104: Int64 = try displaced(v_hi1, 160)
                        let v_idxprom105: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                        let v_arrayidx106: Int64 = try displaced(v_block104, addOffset(0, scaled(Int64(v_idxprom105), 32)))
                        let v_tone_peaklimit_setting: Int64 = try displaced(v_arrayidx106, 8)
                        let v_value267: Double = try load(v_tone_peaklimit_setting, Double.self)
                        let v_psy_tone_dBsuppress: Int64 = try displaced(v_value60, 80)
                        let v_value269: Int64 = try load(v_psy_tone_dBsuppress, Int64.self)
                        try port_vorbis_encode_peak_setup(v_vi, v_value267, 0, v_value269)
                        let v_block107: Int64 = try displaced(v_hi1, 160)
                        let v_arrayidx108: Int64 = try displaced(v_block107, 32)
                        let v_tone_peaklimit_setting109: Int64 = try displaced(v_arrayidx108, 8)
                        let v_value275: Double = try load(v_tone_peaklimit_setting109, Double.self)
                        let v_psy_tone_dBsuppress110: Int64 = try displaced(v_value60, 80)
                        let v_value277: Int64 = try load(v_psy_tone_dBsuppress110, Int64.self)
                        try port_vorbis_encode_peak_setup(v_vi, v_value275, 1, v_value277)
                        let v_tobool111: Bool = v_spec_select167 != 0
                        if v_tobool111 {
                        } else {
                            let v_block113: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx114: Int64 = try displaced(v_block113, 64)
                            let v_tone_peaklimit_setting115: Int64 = try displaced(v_arrayidx114, 8)
                            let v_value286: Double = try load(v_tone_peaklimit_setting115, Double.self)
                            let v_psy_tone_dBsuppress116: Int64 = try displaced(v_value60, 80)
                            let v_value288: Int64 = try load(v_psy_tone_dBsuppress116, Int64.self)
                            try port_vorbis_encode_peak_setup(v_vi, v_value286, 2, v_value288)
                            let v_block117: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx118: Int64 = try displaced(v_block117, 96)
                            let v_tone_peaklimit_setting119: Int64 = try displaced(v_arrayidx118, 8)
                            let v_value293: Double = try load(v_tone_peaklimit_setting119, Double.self)
                            let v_psy_tone_dBsuppress120: Int64 = try displaced(v_value60, 80)
                            let v_value295: Int64 = try load(v_psy_tone_dBsuppress120, Int64.self)
                            try port_vorbis_encode_peak_setup(v_vi, v_value293, 3, v_value295)
                        }
                        let v_block122: Int64 = try displaced(v_hi1, 160)
                        let v_idxprom123: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                        let v_arrayidx124: Int64 = try displaced(v_block122, addOffset(0, scaled(Int64(v_idxprom123), 32)))
                        let v_noise_bias_setting: Int64 = try displaced(v_arrayidx124, 16)
                        v_value302 = try load(v_noise_bias_setting, Double.self)
                        let v_psy_noise_dBsuppress: Int64 = try displaced(v_value60, 152)
                        v_value304 = try load(v_psy_noise_dBsuppress, Int64.self)
                        let v_psy_noise_bias_impulse: Int64 = try displaced(v_value60, 120)
                        v_value306 = try load(v_psy_noise_bias_impulse, Int64.self)
                        let v_psy_noiseguards: Int64 = try displaced(v_value60, 112)
                        v_value308 = try load(v_psy_noiseguards, Int64.self)
                        let v_cmp125: Bool = v_spec_select == 0
                        if v_cmp125 {
                            let v_impulse_noisetune: Int64 = try displaced(v_hi1, 24)
                            v_value314 = try load(v_impulse_noisetune, Double.self)
                            v_cond = v_value314
                        } else {
                            v_cond = Double(bitPattern: 0)
                        }
                        try port_vorbis_encode_noisebias_setup(v_vi, v_value302, 0, v_value304, v_value306, v_value308, v_cond)
                        let v_block127: Int64 = try displaced(v_hi1, 160)
                        let v_arrayidx128: Int64 = try displaced(v_block127, 32)
                        let v_noise_bias_setting129: Int64 = try displaced(v_arrayidx128, 16)
                        let v_value322: Double = try load(v_noise_bias_setting129, Double.self)
                        let v_psy_noise_dBsuppress130: Int64 = try displaced(v_value60, 152)
                        let v_value324: Int64 = try load(v_psy_noise_dBsuppress130, Int64.self)
                        let v_psy_noise_bias_padding: Int64 = try displaced(v_value60, 128)
                        let v_value326: Int64 = try load(v_psy_noise_bias_padding, Int64.self)
                        let v_psy_noiseguards131: Int64 = try displaced(v_value60, 112)
                        let v_value328: Int64 = try load(v_psy_noiseguards131, Int64.self)
                        try port_vorbis_encode_noisebias_setup(v_vi, v_value322, 1, v_value324, v_value326, v_value328, Double(bitPattern: 0))
                        let v_tobool132: Bool = v_spec_select167 != 0
                        if v_tobool132 {
                        } else {
                            let v_block134: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx135: Int64 = try displaced(v_block134, 64)
                            let v_noise_bias_setting136: Int64 = try displaced(v_arrayidx135, 16)
                            let v_value337: Double = try load(v_noise_bias_setting136, Double.self)
                            let v_psy_noise_dBsuppress137: Int64 = try displaced(v_value60, 152)
                            let v_value339: Int64 = try load(v_psy_noise_dBsuppress137, Int64.self)
                            let v_psy_noise_bias_trans: Int64 = try displaced(v_value60, 136)
                            let v_value341: Int64 = try load(v_psy_noise_bias_trans, Int64.self)
                            let v_psy_noiseguards138: Int64 = try displaced(v_value60, 112)
                            let v_value343: Int64 = try load(v_psy_noiseguards138, Int64.self)
                            try port_vorbis_encode_noisebias_setup(v_vi, v_value337, 2, v_value339, v_value341, v_value343, Double(bitPattern: 0))
                            let v_block139: Int64 = try displaced(v_hi1, 160)
                            let v_arrayidx140: Int64 = try displaced(v_block139, 96)
                            let v_noise_bias_setting141: Int64 = try displaced(v_arrayidx140, 16)
                            let v_value348: Double = try load(v_noise_bias_setting141, Double.self)
                            let v_psy_noise_dBsuppress142: Int64 = try displaced(v_value60, 152)
                            let v_value350: Int64 = try load(v_psy_noise_dBsuppress142, Int64.self)
                            let v_psy_noise_bias_long: Int64 = try displaced(v_value60, 144)
                            let v_value352: Int64 = try load(v_psy_noise_bias_long, Int64.self)
                            let v_psy_noiseguards143: Int64 = try displaced(v_value60, 112)
                            let v_value354: Int64 = try load(v_psy_noiseguards143, Int64.self)
                            try port_vorbis_encode_noisebias_setup(v_vi, v_value348, 3, v_value350, v_value352, v_value354, Double(bitPattern: 0))
                        }
                        try port_vorbis_encode_ath_setup(v_vi, 0)
                        try port_vorbis_encode_ath_setup(v_vi, 1)
                        let v_tobool145: Bool = v_spec_select167 != 0
                        if v_tobool145 {
                        } else {
                            try port_vorbis_encode_ath_setup(v_vi, 2)
                            try port_vorbis_encode_ath_setup(v_vi, 3)
                        }
                        let v_base_setting148: Int64 = try displaced(v_hi1, 16)
                        let v_value368: Double = try load(v_base_setting148, Double.self)
                        let v_maps: Int64 = try displaced(v_value60, 304)
                        let v_value370: Int64 = try load(v_maps, Int64.self)
                        try port_vorbis_encode_map_n_res_setup(v_vi, v_value368, v_value370)
                        let v_bitrate_av: Int64 = try displaced(v_hi1, 48)
                        let v_value374: Int64 = try load(v_bitrate_av, Int64.self)
                        let v_cmp149: Bool = v_value374 > 0
                        if v_cmp149 {
                            let v_bitrate_av152: Int64 = try displaced(v_hi1, 48)
                            let v_value380: Int64 = try load(v_bitrate_av152, Int64.self)
                            let v_bitrate_nominal: Int64 = try displaced(v_vi, 24)
                            try store(v_bitrate_nominal, Int64(v_value380))
                        } else {
                            let v_call: Double = try port_setting_to_approx_bitrate(v_vi)
                            let v_conv153: Int64 = truncateInteger(v_call, Int64.self)
                            let v_bitrate_nominal154: Int64 = try displaced(v_vi, 24)
                            try store(v_bitrate_nominal154, Int64(v_conv153))
                        }
                        let v_bitrate_min: Int64 = try displaced(v_hi1, 40)
                        let v_value392: Int64 = try load(v_bitrate_min, Int64.self)
                        let v_bitrate_lower: Int64 = try displaced(v_vi, 32)
                        try store(v_bitrate_lower, Int64(v_value392))
                        let v_bitrate_max: Int64 = try displaced(v_hi1, 64)
                        let v_value396: Int64 = try load(v_bitrate_max, Int64.self)
                        let v_bitrate_upper: Int64 = try displaced(v_vi, 16)
                        try store(v_bitrate_upper, Int64(v_value396))
                        let v_bitrate_av156: Int64 = try displaced(v_hi1, 48)
                        let v_value400: Int64 = try load(v_bitrate_av156, Int64.self)
                        let v_tobool157: Bool = v_value400 != 0
                        if v_tobool157 {
                            let v_bitrate_reservoir: Int64 = try displaced(v_hi1, 72)
                            let v_value406: Int64 = try load(v_bitrate_reservoir, Int64.self)
                            let v_conv159: Double = Double(v_value406)
                            let v_bitrate_av160: Int64 = try displaced(v_hi1, 48)
                            let v_value409: Int64 = try load(v_bitrate_av160, Int64.self)
                            let v_conv161: Double = Double(v_value409)
                            let v_div: Double = v_conv159 / v_conv161
                            let v_conv162: Int64 = truncateInteger(v_div, Int64.self)
                            let v_bitrate_window: Int64 = try displaced(v_vi, 40)
                            try store(v_bitrate_window, Int64(v_conv162))
                        } else {
                            let v_bitrate_window164: Int64 = try displaced(v_vi, 40)
                            try store(v_bitrate_window164, Int64(0))
                        }
                        let v_managed: Int64 = try displaced(v_hi1, 36)
                        let v_value421: Int32 = try load(v_managed, Int32.self)
                        let v_tobool166: Bool = v_value421 != 0
                        if v_tobool166 {
                            let v_bitrate_av168: Int64 = try displaced(v_hi1, 48)
                            let v_value426: Int64 = try load(v_bitrate_av168, Int64.self)
                            let v_bi: Int64 = try displaced(v_value2, 5440)
                            let v_avg_rate: Int64 = try displaced(v_bi, 0)
                            try store(v_avg_rate, Int64(v_value426))
                            let v_bitrate_min169: Int64 = try displaced(v_hi1, 40)
                            let v_value431: Int64 = try load(v_bitrate_min169, Int64.self)
                            let v_bi170: Int64 = try displaced(v_value2, 5440)
                            let v_min_rate: Int64 = try displaced(v_bi170, 8)
                            try store(v_min_rate, Int64(v_value431))
                            let v_bitrate_max171: Int64 = try displaced(v_hi1, 64)
                            let v_value436: Int64 = try load(v_bitrate_max171, Int64.self)
                            let v_bi172: Int64 = try displaced(v_value2, 5440)
                            let v_max_rate: Int64 = try displaced(v_bi172, 16)
                            try store(v_max_rate, Int64(v_value436))
                            let v_bitrate_reservoir173: Int64 = try displaced(v_hi1, 72)
                            let v_value441: Int64 = try load(v_bitrate_reservoir173, Int64.self)
                            let v_bi174: Int64 = try displaced(v_value2, 5440)
                            let v_reservoir_bits: Int64 = try displaced(v_bi174, 24)
                            try store(v_reservoir_bits, Int64(v_value441))
                            let v_bitrate_reservoir_bias: Int64 = try displaced(v_hi1, 80)
                            let v_value446: Double = try load(v_bitrate_reservoir_bias, Double.self)
                            let v_bi175: Int64 = try displaced(v_value2, 5440)
                            let v_reservoir_bias: Int64 = try displaced(v_bi175, 32)
                            try store(v_reservoir_bias, Double(v_value446))
                            let v_bitrate_av_damp: Int64 = try displaced(v_hi1, 56)
                            let v_value451: Double = try load(v_bitrate_av_damp, Double.self)
                            let v_bi176: Int64 = try displaced(v_value2, 5440)
                            let v_slew_damp: Int64 = try displaced(v_bi176, 40)
                            try store(v_slew_damp, Double(v_value451))
                            v_retval_0 = 0
                        } else {
                            v_retval_0 = 0
                        }
                    }
                }
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_encode_setup_managed(_ v_vi: Int64, _ v_channels: Int64, _ v_rate: Int64, _ v_max_bitrate: Int64, _ v_nominal_bitrate: Int64, _ v_min_bitrate: Int64) throws -> Int32 {
        var v_conv: Double = 0
        var v_conv15: Int64 = 0
        var v_conv18: Int64 = 0
        var v_hi1: Int64 = 0
        var v_nominal_bitrate_addr_2: Int64 = 0
        var v_retval_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_cmp: Bool = v_rate <= 0
                if v_cmp {
                    v_retval_0 = -131
                    block = 9
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                let v_value12: Int64 = try load(v_codec_setup, Int64.self)
                v_hi1 = try displaced(v_value12, 5488)
                v_conv = Double(v_nominal_bitrate)
                let v_conv2: Double = Double(v_nominal_bitrate)
                let v_cmp3: Bool = v_conv2 <= Double(bitPattern: 0)
                if v_cmp3 {
                    block = 2
                    continue
                }
                v_nominal_bitrate_addr_2 = v_nominal_bitrate
                block = 7
                continue
            case 2: // if.then5
                let v_conv6: Double = Double(v_max_bitrate)
                let v_cmp7: Bool = v_conv6 > Double(bitPattern: 0)
                if v_cmp7 {
                    block = 3
                    continue
                }
                block = 6
                continue
            case 3: // if.then9
                let v_conv10: Double = Double(v_min_bitrate)
                let v_cmp11: Bool = v_conv10 > Double(bitPattern: 0)
                if v_cmp11 {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // if.then13
                let v_add: Int64 = v_max_bitrate &+ v_min_bitrate
                let v_conv14: Double = Double(v_add)
                let v_mul: Double = v_conv14 * Double(bitPattern: 4602678819172646912)
                v_conv15 = truncateInteger(v_mul, Int64.self)
                v_nominal_bitrate_addr_2 = v_conv15
                block = 7
                continue
            case 5: // if.else
                let v_conv16: Double = Double(v_max_bitrate)
                let v_mul17: Double = v_conv16 * Double(bitPattern: 4606056518893174784)
                v_conv18 = truncateInteger(v_mul17, Int64.self)
                v_nominal_bitrate_addr_2 = v_conv18
                block = 7
                continue
            case 6: // if.else20
                let v_conv21: Double = Double(v_min_bitrate)
                let v_cmp22: Bool = v_conv21 > Double(bitPattern: 0)
                if v_cmp22 {
                    v_nominal_bitrate_addr_2 = v_min_bitrate
                    block = 7
                    continue
                }
                v_retval_0 = -131
                block = 9
                continue
            case 7: // if.end28
                let v_conv29: Float = Float(v_nominal_bitrate_addr_2)
                let v_req: Int64 = try displaced(v_hi1, 32)
                try store(v_req, Float(v_conv29))
                let v_conv30: Double = Double(v_nominal_bitrate_addr_2)
                let v_base_setting: Int64 = try displaced(v_hi1, 16)
                let v_call: Int64 = try port_get_setup_template(v_channels, v_rate, v_conv30, 1, v_base_setting)
                let v_setup: Int64 = try displaced(v_hi1, 8)
                try store(v_setup, Int64(v_call))
                let v_setup31: Int64 = try displaced(v_hi1, 8)
                let v_value53: Int64 = try load(v_setup31, Int64.self)
                let v_tobool: Bool = v_value53 != 0
                if v_tobool {
                    block = 8
                    continue
                }
                v_retval_0 = -130
                block = 9
                continue
            case 8: // if.end33
                try port_vorbis_encode_setup_setting(v_vi, v_channels, v_rate)
                let v_coupling_p: Int64 = try displaced(v_hi1, 96)
                try store(v_coupling_p, Int32(1))
                let v_managed: Int64 = try displaced(v_hi1, 36)
                try store(v_managed, Int32(1))
                let v_bitrate_min: Int64 = try displaced(v_hi1, 40)
                try store(v_bitrate_min, Int64(v_min_bitrate))
                let v_bitrate_max: Int64 = try displaced(v_hi1, 64)
                try store(v_bitrate_max, Int64(v_max_bitrate))
                let v_conv34: Int64 = truncateInteger(v_conv, Int64.self)
                let v_bitrate_av: Int64 = try displaced(v_hi1, 48)
                try store(v_bitrate_av, Int64(v_conv34))
                let v_bitrate_av_damp: Int64 = try displaced(v_hi1, 56)
                try store(v_bitrate_av_damp, Double(Double(bitPattern: 4609434218613702656)))
                let v_mul35: Int64 = v_nominal_bitrate_addr_2 &* 2
                let v_bitrate_reservoir: Int64 = try displaced(v_hi1, 72)
                try store(v_bitrate_reservoir, Int64(v_mul35))
                let v_bitrate_reservoir_bias: Int64 = try displaced(v_hi1, 80)
                try store(v_bitrate_reservoir_bias, Double(Double(bitPattern: 4591870180066957722)))
                v_retval_0 = 0
                block = 9
                continue
            case 9: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_encode_setup_setting(_ v_vi: Int64, _ v_channels: Int64, _ v_rate: Int64) throws -> Void {
        var v_conv5: Int32 = 0
        var v_hi1: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_sub: Double = 0
        var v_value7: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value4: Int64 = try load(v_codec_setup, Int64.self)
        v_hi1 = try displaced(v_value4, 5488)
        let v_setup2: Int64 = try displaced(v_hi1, 8)
        v_value7 = try load(v_setup2, Int64.self)
        let v_version: Int64 = try displaced(v_vi, 0)
        try store(v_version, Int32(0))
        let v_conv: Int32 = Int32(truncatingIfNeeded: v_channels)
        let v_channels3: Int64 = try displaced(v_vi, 4)
        try store(v_channels3, Int32(v_conv))
        let v_rate4: Int64 = try displaced(v_vi, 8)
        try store(v_rate4, Int64(v_rate))
        let v_impulse_block_p: Int64 = try displaced(v_hi1, 88)
        try store(v_impulse_block_p, Int32(1))
        let v_noise_normalize_p: Int64 = try displaced(v_hi1, 92)
        try store(v_noise_normalize_p, Int32(1))
        let v_base_setting: Int64 = try displaced(v_hi1, 16)
        let v_value20: Double = try load(v_base_setting, Double.self)
        v_conv5 = truncateInteger(v_value20, Int32.self)
        let v_base_setting6: Int64 = try displaced(v_hi1, 16)
        let v_value23: Double = try load(v_base_setting6, Double.self)
        let v_conv7: Double = Double(v_conv5)
        v_sub = v_value23 - v_conv7
        let v_base_setting8: Int64 = try displaced(v_hi1, 16)
        let v_value27: Double = try load(v_base_setting8, Double.self)
        let v_stereo_point_setting: Int64 = try displaced(v_hi1, 104)
        try store(v_stereo_point_setting, Double(v_value27))
        let v_lowpass_altered: Int64 = try displaced(v_hi1, 120)
        let v_value31: Int32 = try load(v_lowpass_altered, Int32.self)
        let v_tobool: Bool = v_value31 != 0
        if v_tobool {
        } else {
            let v_psy_lowpass: Int64 = try displaced(v_value7, 240)
            let v_value38: Int64 = try load(v_psy_lowpass, Int64.self)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv5)
            let v_arrayidx: Int64 = try displaced(v_value38, addOffset(0, scaled(Int64(v_idxprom), 8)))
            let v_value41: Double = try load(v_arrayidx, Double.self)
            let v_sub9: Double = Double(bitPattern: 4607182418800017408) - v_sub
            let v_mul: Double = v_value41 * v_sub9
            let v_psy_lowpass10: Int64 = try displaced(v_value7, 240)
            let v_value45: Int64 = try load(v_psy_lowpass10, Int64.self)
            let v_add: Int32 = v_conv5 &+ 1
            let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_add)
            let v_arrayidx12: Int64 = try displaced(v_value45, addOffset(0, scaled(Int64(v_idxprom11), 8)))
            let v_value49: Double = try load(v_arrayidx12, Double.self)
            let v_mul13: Double = v_value49 * v_sub
            let v_add14: Double = v_mul + v_mul13
            let v_lowpass_kHz: Int64 = try displaced(v_hi1, 112)
            try store(v_lowpass_kHz, Double(v_add14))
        }
        let v_psy_ath_float: Int64 = try displaced(v_value7, 224)
        let v_value56: Int64 = try load(v_psy_ath_float, Int64.self)
        let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_conv5)
        let v_arrayidx16: Int64 = try displaced(v_value56, addOffset(0, scaled(Int64(v_idxprom15), 4)))
        let v_value59: Int32 = try load(v_arrayidx16, Int32.self)
        let v_conv17: Double = Double(v_value59)
        let v_sub18: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul19: Double = v_conv17 * v_sub18
        let v_psy_ath_float20: Int64 = try displaced(v_value7, 224)
        let v_value64: Int64 = try load(v_psy_ath_float20, Int64.self)
        let v_add21: Int32 = v_conv5 &+ 1
        let v_idxprom22: Int64 = Int64(truncatingIfNeeded: v_add21)
        let v_arrayidx23: Int64 = try displaced(v_value64, addOffset(0, scaled(Int64(v_idxprom22), 4)))
        let v_value68: Int32 = try load(v_arrayidx23, Int32.self)
        let v_conv24: Double = Double(v_value68)
        let v_mul25: Double = v_conv24 * v_sub
        let v_add26: Double = v_mul19 + v_mul25
        let v_ath_floating_dB: Int64 = try displaced(v_hi1, 128)
        try store(v_ath_floating_dB, Double(v_add26))
        let v_psy_ath_abs: Int64 = try displaced(v_value7, 232)
        let v_value75: Int64 = try load(v_psy_ath_abs, Int64.self)
        let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_conv5)
        let v_arrayidx28: Int64 = try displaced(v_value75, addOffset(0, scaled(Int64(v_idxprom27), 4)))
        let v_value78: Int32 = try load(v_arrayidx28, Int32.self)
        let v_conv29: Double = Double(v_value78)
        let v_sub30: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul31: Double = v_conv29 * v_sub30
        let v_psy_ath_abs32: Int64 = try displaced(v_value7, 232)
        let v_value83: Int64 = try load(v_psy_ath_abs32, Int64.self)
        let v_add33: Int32 = v_conv5 &+ 1
        let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_add33)
        let v_arrayidx35: Int64 = try displaced(v_value83, addOffset(0, scaled(Int64(v_idxprom34), 4)))
        let v_value87: Int32 = try load(v_arrayidx35, Int32.self)
        let v_conv36: Double = Double(v_value87)
        let v_mul37: Double = v_conv36 * v_sub
        let v_add38: Double = v_mul31 + v_mul37
        let v_ath_absolute_dB: Int64 = try displaced(v_hi1, 136)
        try store(v_ath_absolute_dB, Double(v_add38))
        let v_amplitude_track_dBpersec: Int64 = try displaced(v_hi1, 144)
        try store(v_amplitude_track_dBpersec, Double(Double(bitPattern: 13841813454723219456)))
        let v_base_setting39: Int64 = try displaced(v_hi1, 16)
        let v_value96: Double = try load(v_base_setting39, Double.self)
        let v_trigger_setting: Int64 = try displaced(v_hi1, 152)
        try store(v_trigger_setting, Double(v_value96))
        v_i_0 = 0
        loop3: while true {
            let v_cmp: Bool = v_i_0 < 4
            if v_cmp {
                let v_base_setting41: Int64 = try displaced(v_hi1, 16)
                let v_value108: Double = try load(v_base_setting41, Double.self)
                let v_block: Int64 = try displaced(v_hi1, 160)
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx43: Int64 = try displaced(v_block, addOffset(0, scaled(Int64(v_idxprom42), 32)))
                let v_tone_mask_setting: Int64 = try displaced(v_arrayidx43, 0)
                try store(v_tone_mask_setting, Double(v_value108))
                let v_base_setting44: Int64 = try displaced(v_hi1, 16)
                let v_value115: Double = try load(v_base_setting44, Double.self)
                let v_block45: Int64 = try displaced(v_hi1, 160)
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx47: Int64 = try displaced(v_block45, addOffset(0, scaled(Int64(v_idxprom46), 32)))
                let v_tone_peaklimit_setting: Int64 = try displaced(v_arrayidx47, 8)
                try store(v_tone_peaklimit_setting, Double(v_value115))
                let v_base_setting48: Int64 = try displaced(v_hi1, 16)
                let v_value122: Double = try load(v_base_setting48, Double.self)
                let v_block49: Int64 = try displaced(v_hi1, 160)
                let v_idxprom50: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx51: Int64 = try displaced(v_block49, addOffset(0, scaled(Int64(v_idxprom50), 32)))
                let v_noise_bias_setting: Int64 = try displaced(v_arrayidx51, 16)
                try store(v_noise_bias_setting, Double(v_value122))
                let v_base_setting52: Int64 = try displaced(v_hi1, 16)
                let v_value129: Double = try load(v_base_setting52, Double.self)
                let v_block53: Int64 = try displaced(v_hi1, 160)
                let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx55: Int64 = try displaced(v_block53, addOffset(0, scaled(Int64(v_idxprom54), 32)))
                let v_noise_compand_setting: Int64 = try displaced(v_arrayidx55, 24)
                try store(v_noise_compand_setting, Double(v_value129))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop3
            } else {
                break loop3
            }
        }
        return
    }

    @_spi(Port) public func port_vorbis_encode_setup_vbr(_ v_vi: Int64, _ v_channels: Int64, _ v_rate: Int64, _ v_quality: Float) throws -> Int32 {
        var v_hi1: Int64 = 0
        var v_retval_0: Int32 = 0
        let v_cmp: Bool = v_rate <= 0
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_codec_setup: Int64 = try displaced(v_vi, 48)
            let v_value10: Int64 = try load(v_codec_setup, Int64.self)
            v_hi1 = try displaced(v_value10, 5488)
            let v_conv: Double = Double(v_quality)
            let v_add: Double = v_conv + Double(bitPattern: 4502148214488346440)
            let v_conv2: Float = Float(v_add)
            let v_conv3: Double = Double(v_conv2)
            let v_cmp4: Bool = v_conv3 >= Double(bitPattern: 4607182418800017408)
            let v_quality_addr_0: Float = v_cmp4 ? Float(bitPattern: 1065351538) : v_conv2
            let v_req: Int64 = try displaced(v_hi1, 32)
            try store(v_req, Float(v_quality_addr_0))
            let v_conv8: Double = Double(v_quality_addr_0)
            let v_base_setting: Int64 = try displaced(v_hi1, 16)
            let v_call: Int64 = try port_get_setup_template(v_channels, v_rate, v_conv8, 0, v_base_setting)
            let v_setup: Int64 = try displaced(v_hi1, 8)
            try store(v_setup, Int64(v_call))
            let v_setup9: Int64 = try displaced(v_hi1, 8)
            let v_value27: Int64 = try load(v_setup9, Int64.self)
            let v_tobool: Bool = v_value27 != 0
            if v_tobool {
                try port_vorbis_encode_setup_setting(v_vi, v_channels, v_rate)
                let v_managed: Int64 = try displaced(v_hi1, 36)
                try store(v_managed, Int32(0))
                let v_coupling_p: Int64 = try displaced(v_hi1, 96)
                try store(v_coupling_p, Int32(1))
                v_retval_0 = 0
            } else {
                v_retval_0 = -130
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_encode_tonemask_setup(_ v_vi: Int64, _ v_s: Double, _ v_block: Int32, _ v_att: Int64, _ v_max: Int64, _ v_in: Int64) throws -> Void {
        var v_conv: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_sub: Double = 0
        var v_value14: Int64 = 0
        v_conv = truncateInteger(v_s, Int32.self)
        let v_conv1: Double = Double(v_conv)
        v_sub = v_s - v_conv1
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value10: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_param: Int64 = try displaced(v_value10, 4912)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_block)
        let v_arrayidx: Int64 = try displaced(v_psy_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
        v_value14 = try load(v_arrayidx, Int64.self)
        let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx3: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom2), 20)))
        let v_att4: Int64 = try displaced(v_arrayidx3, 0)
        let v_arrayidx5: Int64 = try displaced(v_att4, 0)
        let v_value19: Int32 = try load(v_arrayidx5, Int32.self)
        let v_conv6: Double = Double(v_value19)
        let v_sub7: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul: Double = v_conv6 * v_sub7
        let v_add: Int32 = v_conv &+ 1
        let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_add)
        let v_arrayidx9: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom8), 20)))
        let v_att10: Int64 = try displaced(v_arrayidx9, 0)
        let v_arrayidx11: Int64 = try displaced(v_att10, 0)
        let v_value28: Int32 = try load(v_arrayidx11, Int32.self)
        let v_conv12: Double = Double(v_value28)
        let v_mul13: Double = v_conv12 * v_sub
        let v_add14: Double = v_mul + v_mul13
        let v_conv15: Float = Float(v_add14)
        let v_tone_masteratt: Int64 = try displaced(v_value14, 12)
        let v_arrayidx16: Int64 = try displaced(v_tone_masteratt, 0)
        try store(v_arrayidx16, Float(v_conv15))
        let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx18: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom17), 20)))
        let v_att19: Int64 = try displaced(v_arrayidx18, 0)
        let v_arrayidx20: Int64 = try displaced(v_att19, 4)
        let v_value40: Int32 = try load(v_arrayidx20, Int32.self)
        let v_conv21: Double = Double(v_value40)
        let v_sub22: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul23: Double = v_conv21 * v_sub22
        let v_add24: Int32 = v_conv &+ 1
        let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_add24)
        let v_arrayidx26: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom25), 20)))
        let v_att27: Int64 = try displaced(v_arrayidx26, 0)
        let v_arrayidx28: Int64 = try displaced(v_att27, 4)
        let v_value49: Int32 = try load(v_arrayidx28, Int32.self)
        let v_conv29: Double = Double(v_value49)
        let v_mul30: Double = v_conv29 * v_sub
        let v_add31: Double = v_mul23 + v_mul30
        let v_conv32: Float = Float(v_add31)
        let v_tone_masteratt33: Int64 = try displaced(v_value14, 12)
        let v_arrayidx34: Int64 = try displaced(v_tone_masteratt33, 4)
        try store(v_arrayidx34, Float(v_conv32))
        let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx36: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom35), 20)))
        let v_att37: Int64 = try displaced(v_arrayidx36, 0)
        let v_arrayidx38: Int64 = try displaced(v_att37, 8)
        let v_value61: Int32 = try load(v_arrayidx38, Int32.self)
        let v_conv39: Double = Double(v_value61)
        let v_sub40: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul41: Double = v_conv39 * v_sub40
        let v_add42: Int32 = v_conv &+ 1
        let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_add42)
        let v_arrayidx44: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom43), 20)))
        let v_att45: Int64 = try displaced(v_arrayidx44, 0)
        let v_arrayidx46: Int64 = try displaced(v_att45, 8)
        let v_value70: Int32 = try load(v_arrayidx46, Int32.self)
        let v_conv47: Double = Double(v_value70)
        let v_mul48: Double = v_conv47 * v_sub
        let v_add49: Double = v_mul41 + v_mul48
        let v_conv50: Float = Float(v_add49)
        let v_tone_masteratt51: Int64 = try displaced(v_value14, 12)
        let v_arrayidx52: Int64 = try displaced(v_tone_masteratt51, 8)
        try store(v_arrayidx52, Float(v_conv50))
        let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx54: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom53), 20)))
        let v_boost: Int64 = try displaced(v_arrayidx54, 12)
        let v_value81: Float = try load(v_boost, Float.self)
        let v_conv55: Double = Double(v_value81)
        let v_sub56: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul57: Double = v_conv55 * v_sub56
        let v_add58: Int32 = v_conv &+ 1
        let v_idxprom59: Int64 = Int64(truncatingIfNeeded: v_add58)
        let v_arrayidx60: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom59), 20)))
        let v_boost61: Int64 = try displaced(v_arrayidx60, 12)
        let v_value89: Float = try load(v_boost61, Float.self)
        let v_conv62: Double = Double(v_value89)
        let v_mul63: Double = v_conv62 * v_sub
        let v_add64: Double = v_mul57 + v_mul63
        let v_conv65: Float = Float(v_add64)
        let v_tone_centerboost: Int64 = try displaced(v_value14, 24)
        try store(v_tone_centerboost, Float(v_conv65))
        let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx67: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom66), 20)))
        let v_decay: Int64 = try displaced(v_arrayidx67, 16)
        let v_value99: Float = try load(v_decay, Float.self)
        let v_conv68: Double = Double(v_value99)
        let v_sub69: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul70: Double = v_conv68 * v_sub69
        let v_add71: Int32 = v_conv &+ 1
        let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_add71)
        let v_arrayidx73: Int64 = try displaced(v_att, addOffset(0, scaled(Int64(v_idxprom72), 20)))
        let v_decay74: Int64 = try displaced(v_arrayidx73, 16)
        let v_value107: Float = try load(v_decay74, Float.self)
        let v_conv75: Double = Double(v_value107)
        let v_mul76: Double = v_conv75 * v_sub
        let v_add77: Double = v_mul70 + v_mul76
        let v_conv78: Float = Float(v_add77)
        let v_tone_decay: Int64 = try displaced(v_value14, 28)
        try store(v_tone_decay, Float(v_conv78))
        let v_idxprom79: Int64 = Int64(truncatingIfNeeded: v_conv)
        let v_arrayidx80: Int64 = try displaced(v_max, addOffset(0, scaled(Int64(v_idxprom79), 4)))
        let v_value116: Int32 = try load(v_arrayidx80, Int32.self)
        let v_conv81: Double = Double(v_value116)
        let v_sub82: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul83: Double = v_conv81 * v_sub82
        let v_add84: Int32 = v_conv &+ 1
        let v_idxprom85: Int64 = Int64(truncatingIfNeeded: v_add84)
        let v_arrayidx86: Int64 = try displaced(v_max, addOffset(0, scaled(Int64(v_idxprom85), 4)))
        let v_value123: Int32 = try load(v_arrayidx86, Int32.self)
        let v_conv87: Double = Double(v_value123)
        let v_mul88: Double = v_conv87 * v_sub
        let v_add89: Double = v_mul83 + v_mul88
        let v_conv90: Float = Float(v_add89)
        let v_max_curve_dB: Int64 = try displaced(v_value14, 496)
        try store(v_max_curve_dB, Float(v_conv90))
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < 17
            if v_cmp {
                let v_idxprom92: Int64 = Int64(truncatingIfNeeded: v_conv)
                let v_arrayidx93: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom92), 68)))
                let v_block94: Int64 = try displaced(v_arrayidx93, 0)
                let v_idxprom95: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx96: Int64 = try displaced(v_block94, addOffset(0, scaled(Int64(v_idxprom95), 4)))
                let v_value144: Int32 = try load(v_arrayidx96, Int32.self)
                let v_conv97: Double = Double(v_value144)
                let v_sub98: Double = Double(bitPattern: 4607182418800017408) - v_sub
                let v_mul99: Double = v_conv97 * v_sub98
                let v_add100: Int32 = v_conv &+ 1
                let v_idxprom101: Int64 = Int64(truncatingIfNeeded: v_add100)
                let v_arrayidx102: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom101), 68)))
                let v_block103: Int64 = try displaced(v_arrayidx102, 0)
                let v_idxprom104: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx105: Int64 = try displaced(v_block103, addOffset(0, scaled(Int64(v_idxprom104), 4)))
                let v_value154: Int32 = try load(v_arrayidx105, Int32.self)
                let v_conv106: Double = Double(v_value154)
                let v_mul107: Double = v_conv106 * v_sub
                let v_add108: Double = v_mul99 + v_mul107
                let v_conv109: Float = Float(v_add108)
                let v_toneatt: Int64 = try displaced(v_value14, 36)
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx111: Int64 = try displaced(v_toneatt, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                try store(v_arrayidx111, Float(v_conv109))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }
}
