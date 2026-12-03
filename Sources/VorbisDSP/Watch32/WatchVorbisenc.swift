// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_book_dup_or_new(_ v_ci: Int32, _ v_book: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value22: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_i_0 = 0
            block = 1
            continue
        case 1: // for.cond
            let v_books: Int32 = (v_ci) &+ (24)
            let v_value9: Int32 = load(v_books, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value9
            if v_cmp {
                block = 2
                continue
            }
            block = 4
            continue
        case 2: // for.body
            let v_book_param: Int32 = (v_ci) &+ (1824)
            let v_arrayidx: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value16: Int32 = load(v_arrayidx, Int32.self)
            let v_cmp1: Bool = v_value16 == v_book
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
            let v_books2: Int32 = (v_ci) &+ (24)
            v_value22 = load(v_books2, Int32.self)
            let v_inc3: Int32 = v_value22 &+ 1
            store(v_books2, Int32(v_inc3))
            v_retval_0 = v_value22
            block = 5
            continue
        case 5: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_get_setup_template(_ v_ch: Int32, _ v_srate: Int32, _ v_req: Double, _ v_q_or_bitrate: Int32, _ v_base_setting: Int32) -> Int32 {
    var v_cond: Int32 = 0
    var v_div: Double = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc32: Int32 = 0
    var v_inc45: Int32 = 0
    var v_inc68: Int32 = 0
    var v_j_0: Int32 = 0
    var v_req_addr_0: Double = 0
    var v_retval_0: Int32 = 0
    var v_value139: Int32 = 0
    var v_value60: Int32 = 0
    var v_value68: Int32 = 0
    var v_value74: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_tobool: Bool = v_q_or_bitrate != 0
            if v_tobool {
                block = 1
                continue
            }
            v_req_addr_0 = v_req
            block = 2
            continue
        case 1: // if.then
            let v_conv: Double = Double(v_ch)
            v_div = v_req / v_conv
            v_req_addr_0 = v_div
            block = 2
            continue
        case 2: // if.end
            v_i_0 = 0
            block = 3
            continue
        case 3: // while.cond
            let v_arrayidx: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value24: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool1: Bool = v_value24 != 0
            if v_tobool1 {
                block = 4
                continue
            }
            v_retval_0 = 0
            block = 24
            continue
        case 4: // while.body
            let v_arrayidx2: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value30: Int32 = load(v_arrayidx2, Int32.self)
            let v_coupling_restriction: Int32 = (v_value30) &+ (12)
            let v_value32: Int32 = load(v_coupling_restriction, Int32.self)
            let v_cmp: Bool = v_value32 == -1
            if v_cmp {
                block = 6
                continue
            }
            block = 5
            continue
        case 5: // lor.lhs.false
            let v_arrayidx4: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value38: Int32 = load(v_arrayidx4, Int32.self)
            let v_coupling_restriction5: Int32 = (v_value38) &+ (12)
            let v_value40: Int32 = load(v_coupling_restriction5, Int32.self)
            let v_cmp6: Bool = v_value40 == v_ch
            if v_cmp6 {
                block = 6
                continue
            }
            block = 23
            continue
        case 6: // if.then8
            let v_arrayidx9: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value44: Int32 = load(v_arrayidx9, Int32.self)
            let v_samplerate_min_restriction: Int32 = (v_value44) &+ (16)
            let v_value46: Int32 = load(v_samplerate_min_restriction, Int32.self)
            let v_cmp10: Bool = v_srate >= v_value46
            if v_cmp10 {
                block = 7
                continue
            }
            block = 23
            continue
        case 7: // land.lhs.true
            let v_arrayidx12: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value51: Int32 = load(v_arrayidx12, Int32.self)
            let v_samplerate_max_restriction: Int32 = (v_value51) &+ (20)
            let v_value53: Int32 = load(v_samplerate_max_restriction, Int32.self)
            let v_cmp13: Bool = v_srate <= v_value53
            if v_cmp13 {
                block = 8
                continue
            }
            block = 23
            continue
        case 8: // if.then15
            let v_arrayidx16: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value58: Int32 = load(v_arrayidx16, Int32.self)
            let v_mappings17: Int32 = (v_value58)
            v_value60 = load(v_mappings17, Int32.self)
            let v_tobool18: Bool = v_q_or_bitrate != 0
            if v_tobool18 {
                block = 9
                continue
            }
            block = 10
            continue
        case 9: // cond.true
            let v_arrayidx19: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value66: Int32 = load(v_arrayidx19, Int32.self)
            let v_rate_mapping: Int32 = (v_value66) &+ (4)
            v_value68 = load(v_rate_mapping, Int32.self)
            v_cond = v_value68
            block = 11
            continue
        case 10: // cond.false
            let v_arrayidx20: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value72: Int32 = load(v_arrayidx20, Int32.self)
            let v_quality_mapping: Int32 = (v_value72) &+ (8)
            v_value74 = load(v_quality_mapping, Int32.self)
            v_cond = v_value74
            block = 11
            continue
        case 11: // cond.end
            let v_arrayidx21: Int32 = (v_cond)
            let v_value78: Double = load(v_arrayidx21, Double.self)
            let v_cmp22: Bool = v_req_addr_0 < v_value78
            if v_cmp22 {
                block = 12
                continue
            }
            block = 13
            continue
        case 12: // if.then24
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 3
            continue
        case 13: // if.end25
            let v_arrayidx26: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value84: Int32 = load(v_arrayidx26, Int32.self)
            let v_mappings27: Int32 = (v_value84)
            let v_value86: Int32 = load(v_mappings27, Int32.self)
            let v_arrayidx28: Int32 = (v_cond) &+ (Int32(truncatingIfNeeded: v_value86) &* 8)
            let v_value88: Double = load(v_arrayidx28, Double.self)
            let v_cmp29: Bool = v_req_addr_0 > v_value88
            if v_cmp29 {
                block = 14
                continue
            }
            v_j_0 = 0
            block = 15
            continue
        case 14: // if.then31
            v_inc32 = v_i_0 &+ 1
            v_i_0 = v_inc32
            block = 3
            continue
        case 15: // for.cond
            let v_cmp34: Bool = v_j_0 < v_value60
            if v_cmp34 {
                block = 16
                continue
            }
            block = 19
            continue
        case 16: // for.body
            let v_arrayidx36: Int32 = (v_cond) &+ (Int32(truncatingIfNeeded: v_j_0) &* 8)
            let v_value101: Double = load(v_arrayidx36, Double.self)
            let v_cmp37: Bool = v_req_addr_0 >= v_value101
            if v_cmp37 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // land.lhs.true39
            let v_add: Int32 = v_j_0 &+ 1
            let v_arrayidx40: Int32 = (v_cond) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
            let v_value107: Double = load(v_arrayidx40, Double.self)
            let v_cmp41: Bool = v_req_addr_0 < v_value107
            if v_cmp41 {
                block = 19
                continue
            }
            block = 18
            continue
        case 18: // for.inc
            v_inc45 = v_j_0 &+ 1
            v_j_0 = v_inc45
            block = 15
            continue
        case 19: // for.end
            let v_cmp46: Bool = v_j_0 == v_value60
            if v_cmp46 {
                block = 20
                continue
            }
            block = 21
            continue
        case 20: // if.then48
            let v_conv49: Double = Double(v_j_0)
            let v_sub: Double = v_conv49 - Double(bitPattern: 4562254508917369340)
            store(v_base_setting, Double(v_sub))
            block = 22
            continue
        case 21: // if.else
            let v_arrayidx50: Int32 = (v_cond) &+ (Int32(truncatingIfNeeded: v_j_0) &* 8)
            let v_value121: Double = load(v_arrayidx50, Double.self)
            let v_conv51: Float = Float(v_value121)
            let v_add52: Int32 = v_j_0 &+ 1
            let v_arrayidx53: Int32 = (v_cond) &+ (Int32(truncatingIfNeeded: v_add52) &* 8)
            let v_value125: Double = load(v_arrayidx53, Double.self)
            let v_conv54: Float = Float(v_value125)
            let v_conv55: Double = Double(v_conv51)
            let v_sub56: Double = v_req_addr_0 - v_conv55
            let v_sub57: Float = v_conv54 - v_conv51
            let v_conv58: Double = Double(v_sub57)
            let v_div59: Double = v_sub56 / v_conv58
            let v_conv60: Float = Float(v_div59)
            let v_conv61: Float = Float(v_j_0)
            let v_add62: Float = v_conv61 + v_conv60
            let v_conv63: Double = Double(v_add62)
            store(v_base_setting, Double(v_conv63))
            block = 22
            continue
        case 22: // if.end64
            let v_arrayidx65: Int32 = (watchTableBase + 26272) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value139 = load(v_arrayidx65, Int32.self)
            v_retval_0 = v_value139
            block = 24
            continue
        case 23: // if.end67
            v_inc68 = v_i_0 &+ 1
            v_i_0 = v_inc68
            block = 3
            continue
        case 24: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_setting_to_approx_bitrate(_ v_vi: Int32) -> Double {
    var v_conv: Int32 = 0
    var v_mul11: Double = 0
    var v_retval_0: Double = 0
    var v_sub: Double = 0
    var v_value14: Int32 = 0
    var v_value16: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value2: Int32 = load(v_codec_setup, Int32.self)
    let v_hi1: Int32 = (v_value2) &+ (3392)
    let v_setup2: Int32 = (v_hi1) &+ (4)
    let v_value5: Int32 = load(v_setup2, Int32.self)
    let v_base_setting: Int32 = (v_hi1) &+ (8)
    let v_value7: Double = load(v_base_setting, Double.self)
    v_conv = truncateInteger(v_value7, Int32.self)
    let v_base_setting3: Int32 = (v_hi1) &+ (8)
    let v_value10: Double = load(v_base_setting3, Double.self)
    let v_conv4: Double = Double(v_conv)
    v_sub = v_value10 - v_conv4
    let v_channels: Int32 = (v_vi) &+ (4)
    v_value14 = load(v_channels, Int32.self)
    let v_rate_mapping: Int32 = (v_value5) &+ (4)
    v_value16 = load(v_rate_mapping, Int32.self)
    let v_cmp: Bool = v_value16 == 0
    if v_cmp {
        v_retval_0 = Double(bitPattern: 13830554455654793216)
    } else {
        let v_arrayidx: Int32 = (v_value16) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
        let v_value23: Double = load(v_arrayidx, Double.self)
        let v_sub6: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul: Double = v_value23 * v_sub6
        let v_add: Int32 = v_conv &+ 1
        let v_arrayidx7: Int32 = (v_value16) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
        let v_value28: Double = load(v_arrayidx7, Double.self)
        let v_mul8: Double = v_value28 * v_sub
        let v_add9: Double = v_mul + v_mul8
        let v_conv10: Double = Double(v_value14)
        v_mul11 = v_add9 * v_conv10
        v_retval_0 = v_mul11
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_encode_ath_setup(_ v_vi: Int32, _ v_block: Int32) -> Void {
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value3: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_param: Int32 = (v_value3) &+ (2852)
    let v_arrayidx: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    let v_value6: Int32 = load(v_arrayidx, Int32.self)
    let v_hi: Int32 = (v_value3) &+ (3392)
    let v_ath_floating_dB: Int32 = (v_hi) &+ (104)
    let v_value9: Double = load(v_ath_floating_dB, Double.self)
    let v_conv: Float = Float(v_value9)
    let v_ath_adjatt: Int32 = (v_value6) &+ (4)
    store(v_ath_adjatt, Float(v_conv))
    let v_hi1: Int32 = (v_value3) &+ (3392)
    let v_ath_absolute_dB: Int32 = (v_hi1) &+ (112)
    let v_value15: Double = load(v_ath_absolute_dB, Double.self)
    let v_conv2: Float = Float(v_value15)
    let v_ath_maxatt: Int32 = (v_value6) &+ (8)
    store(v_ath_maxatt, Float(v_conv2))
    return
}

@_spi(Port) public func watch_vorbis_encode_blocksize_setup(_ v_vi: Int32, _ v_s: Double, _ v_shortb: Int32, _ v_longb: Int32) -> Void {
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value5: Int32 = load(v_codec_setup, Int32.self)
    let v_conv: Int32 = truncateInteger(v_s, Int32.self)
    let v_arrayidx: Int32 = (v_shortb) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
    let v_value8: Int32 = load(v_arrayidx, Int32.self)
    let v_arrayidx1: Int32 = (v_longb) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
    let v_value10: Int32 = load(v_arrayidx1, Int32.self)
    let v_blocksizes: Int32 = (v_value5)
    let v_arrayidx2: Int32 = (v_blocksizes)
    store(v_arrayidx2, Int32(v_value8))
    let v_blocksizes3: Int32 = (v_value5)
    let v_arrayidx4: Int32 = (v_blocksizes3) &+ (4)
    store(v_arrayidx4, Int32(v_value10))
    return
}

@_spi(Port) public func watch_vorbis_encode_compand_setup(_ v_vi: Int32, _ v_s: Double, _ v_block: Int32, _ v_in: Int32, _ v_x: Int32) -> Void {
    var v_ds_0: Double = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_is_0: Int32 = 0
    var v_value12: Int32 = 0
    let v_conv: Int32 = truncateInteger(v_s, Int32.self)
    let v_conv1: Double = Double(v_conv)
    let v_sub: Double = v_s - v_conv1
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value9: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_param: Int32 = (v_value9) &+ (2852)
    let v_arrayidx: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    v_value12 = load(v_arrayidx, Int32.self)
    let v_arrayidx2: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
    let v_value14: Double = load(v_arrayidx2, Double.self)
    let v_sub3: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul: Double = v_value14 * v_sub3
    let v_add: Int32 = v_conv &+ 1
    let v_arrayidx4: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
    let v_value19: Double = load(v_arrayidx4, Double.self)
    let v_mul5: Double = v_value19 * v_sub
    let v_add6: Double = v_mul + v_mul5
    let v_conv7: Int32 = truncateInteger(v_add6, Int32.self)
    let v_conv8: Double = Double(v_conv7)
    let v_sub9: Double = v_add6 - v_conv8
    let v_cmp: Bool = v_sub9 == Double(bitPattern: 0)
    let v_cmp11: Bool = v_conv7 > 0
    let v_or_cond: Bool = v_cmp && v_cmp11
    let v_dec: Int32 = v_conv7 &+ -1
    v_ds_0 = v_or_cond ? Double(bitPattern: 4607182418800017408) : v_sub9
    v_is_0 = v_or_cond ? v_dec : v_conv7
    v_i_0 = 0
    loop1: while true {
        let v_cmp13: Bool = v_i_0 < 40
        if v_cmp13 {
            let v_arrayidx15: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_is_0) &* 160)
            let v_data: Int32 = (v_arrayidx15)
            let v_arrayidx16: Int32 = (v_data) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value43: Int32 = load(v_arrayidx16, Int32.self)
            let v_conv17: Double = Double(v_value43)
            let v_sub18: Double = Double(bitPattern: 4607182418800017408) - v_ds_0
            let v_mul19: Double = v_conv17 * v_sub18
            let v_add20: Int32 = v_is_0 &+ 1
            let v_arrayidx21: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_add20) &* 160)
            let v_data22: Int32 = (v_arrayidx21)
            let v_arrayidx23: Int32 = (v_data22) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value51: Int32 = load(v_arrayidx23, Int32.self)
            let v_conv24: Double = Double(v_value51)
            let v_mul25: Double = v_conv24 * v_ds_0
            let v_add26: Double = v_mul19 + v_mul25
            let v_conv27: Float = Float(v_add26)
            let v_noisecompand: Int32 = (v_value12) &+ (336)
            let v_arrayidx28: Int32 = (v_noisecompand) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx28, Float(v_conv27))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

@_spi(Port) public func watch_vorbis_encode_ctl(_ v_vi: Int32, _ v_number: Int32, _ v_arg: Int32) -> Int32 {
    var v_call204: Int32 = 0
    var v_cond: Int32 = 0
    var v_hi1: Int32 = 0
    var v_new_base: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value356: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_new_base = Int32(truncatingIfNeeded: stack.allocate(8 * Int(1)))
            let v_tobool: Bool = v_vi != 0
            if v_tobool {
                block = 1
                continue
            }
            v_retval_0 = -131
            block = 50
            continue
        case 1: // if.then
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            let v_value10: Int32 = load(v_codec_setup, Int32.self)
            v_hi1 = (v_value10) &+ (3392)
            let v_and: Int32 = v_number & 15
            let v_tobool2: Bool = v_and != 0
            if v_tobool2 {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // land.lhs.true
            let v_set_in_stone: Int32 = (v_hi1)
            let v_value18: Int32 = load(v_set_in_stone, Int32.self)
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
            let v_managed: Int32 = (v_hi1) &+ (28)
            let v_value35: Int32 = load(v_managed, Int32.self)
            let v_management_active: Int32 = (v_arg)
            store(v_management_active, Int32(v_value35))
            let v_bitrate_reservoir: Int32 = (v_hi1) &+ (52)
            let v_value39: Int32 = load(v_bitrate_reservoir, Int32.self)
            let v_conv: Double = Double(v_value39)
            let v_rate: Int32 = (v_vi) &+ (8)
            let v_value42: Int32 = load(v_rate, Int32.self)
            let v_conv5: Double = Double(v_value42)
            let v_div: Double = v_conv / v_conv5
            let v_bitrate_av_window: Int32 = (v_arg) &+ (32)
            store(v_bitrate_av_window, Double(v_div))
            let v_bitrate_hard_window: Int32 = (v_arg) &+ (16)
            store(v_bitrate_hard_window, Double(v_div))
            let v_bitrate_av_window_center: Int32 = (v_arg) &+ (40)
            store(v_bitrate_av_window_center, Double(Double(bitPattern: 4607182418800017408)))
            let v_bitrate_min: Int32 = (v_hi1) &+ (32)
            let v_value52: Int32 = load(v_bitrate_min, Int32.self)
            let v_bitrate_hard_min: Int32 = (v_arg) &+ (4)
            store(v_bitrate_hard_min, Int32(v_value52))
            let v_bitrate_max: Int32 = (v_hi1) &+ (48)
            let v_value56: Int32 = load(v_bitrate_max, Int32.self)
            let v_bitrate_hard_max: Int32 = (v_arg) &+ (8)
            store(v_bitrate_hard_max, Int32(v_value56))
            let v_bitrate_av: Int32 = (v_hi1) &+ (36)
            let v_value60: Int32 = load(v_bitrate_av, Int32.self)
            let v_bitrate_av_lo: Int32 = (v_arg) &+ (24)
            store(v_bitrate_av_lo, Int32(v_value60))
            let v_bitrate_av6: Int32 = (v_hi1) &+ (36)
            let v_value64: Int32 = load(v_bitrate_av6, Int32.self)
            let v_bitrate_av_hi: Int32 = (v_arg) &+ (28)
            store(v_bitrate_av_hi, Int32(v_value64))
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
            let v_managed11: Int32 = (v_hi1) &+ (28)
            store(v_managed11, Int32(0))
            v_retval_0 = 0
            block = 50
            continue
        case 7: // if.else
            let v_management_active12: Int32 = (v_arg)
            let v_value76: Int32 = load(v_management_active12, Int32.self)
            let v_managed13: Int32 = (v_hi1) &+ (28)
            store(v_managed13, Int32(v_value76))
            _ = watch_vorbis_encode_ctl(v_vi, 18, v_arg)
            _ = watch_vorbis_encode_ctl(v_vi, 19, v_arg)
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
            let v_bitrate_av21: Int32 = (v_hi1) &+ (36)
            store(v_bitrate_av21, Int32(0))
            v_retval_0 = 0
            block = 50
            continue
        case 10: // if.else22
            let v_bitrate_av_lo23: Int32 = (v_arg) &+ (24)
            let v_value91: Int32 = load(v_bitrate_av_lo23, Int32.self)
            let v_bitrate_av_hi24: Int32 = (v_arg) &+ (28)
            let v_value93: Int32 = load(v_bitrate_av_hi24, Int32.self)
            let v_add: Int32 = v_value91 &+ v_value93
            let v_conv25: Double = Double(v_add)
            let v_mul: Double = v_conv25 * Double(bitPattern: 4602678819172646912)
            let v_conv26: Int32 = truncateInteger(v_mul, Int32.self)
            let v_bitrate_av27: Int32 = (v_hi1) &+ (36)
            store(v_bitrate_av27, Int32(v_conv26))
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
            let v_bitrate_min34: Int32 = (v_hi1) &+ (32)
            store(v_bitrate_min34, Int32(0))
            let v_bitrate_max35: Int32 = (v_hi1) &+ (48)
            store(v_bitrate_max35, Int32(0))
            block = 14
            continue
        case 13: // if.else36
            let v_bitrate_hard_min37: Int32 = (v_arg) &+ (4)
            let v_value112: Int32 = load(v_bitrate_hard_min37, Int32.self)
            let v_bitrate_min38: Int32 = (v_hi1) &+ (32)
            store(v_bitrate_min38, Int32(v_value112))
            let v_bitrate_hard_max39: Int32 = (v_arg) &+ (8)
            let v_value116: Int32 = load(v_bitrate_hard_max39, Int32.self)
            let v_bitrate_max40: Int32 = (v_hi1) &+ (48)
            store(v_bitrate_max40, Int32(v_value116))
            let v_bitrate_hard_window41: Int32 = (v_arg) &+ (16)
            let v_value120: Double = load(v_bitrate_hard_window41, Double.self)
            let v_bitrate_max42: Int32 = (v_hi1) &+ (48)
            let v_value122: Int32 = load(v_bitrate_max42, Int32.self)
            let v_bitrate_min43: Int32 = (v_hi1) &+ (32)
            let v_value124: Int32 = load(v_bitrate_min43, Int32.self)
            let v_add44: Int32 = v_value122 &+ v_value124
            let v_conv45: Double = Double(v_add44)
            let v_mul46: Double = v_value120 * v_conv45
            let v_mul47: Double = v_mul46 * Double(bitPattern: 4602678819172646912)
            let v_conv48: Int32 = truncateInteger(v_mul47, Int32.self)
            let v_bitrate_reservoir49: Int32 = (v_hi1) &+ (52)
            store(v_bitrate_reservoir49, Int32(v_conv48))
            block = 14
            continue
        case 14: // if.end50
            let v_bitrate_reservoir51: Int32 = (v_hi1) &+ (52)
            let v_value134: Int32 = load(v_bitrate_reservoir51, Int32.self)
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
            let v_bitrate_reservoir56: Int32 = (v_hi1) &+ (52)
            store(v_bitrate_reservoir56, Int32(128))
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
            let v_managed64: Int32 = (v_hi1) &+ (28)
            let v_value146: Int32 = load(v_managed64, Int32.self)
            let v_management_active65: Int32 = (v_arg)
            store(v_management_active65, Int32(v_value146))
            let v_bitrate_min66: Int32 = (v_hi1) &+ (32)
            let v_value150: Int32 = load(v_bitrate_min66, Int32.self)
            let v_div67: Int32 = v_value150 / 1000
            let v_bitrate_limit_min_kbps: Int32 = (v_arg) &+ (4)
            store(v_bitrate_limit_min_kbps, Int32(v_div67))
            let v_bitrate_max68: Int32 = (v_hi1) &+ (48)
            let v_value155: Int32 = load(v_bitrate_max68, Int32.self)
            let v_div69: Int32 = v_value155 / 1000
            let v_bitrate_limit_max_kbps: Int32 = (v_arg) &+ (8)
            store(v_bitrate_limit_max_kbps, Int32(v_div69))
            let v_bitrate_av70: Int32 = (v_hi1) &+ (36)
            let v_value160: Int32 = load(v_bitrate_av70, Int32.self)
            let v_div71: Int32 = v_value160 / 1000
            let v_bitrate_average_kbps: Int32 = (v_arg) &+ (24)
            store(v_bitrate_average_kbps, Int32(v_div71))
            let v_bitrate_av_damp: Int32 = (v_hi1) &+ (40)
            let v_value165: Double = load(v_bitrate_av_damp, Double.self)
            let v_bitrate_average_damping: Int32 = (v_arg) &+ (32)
            store(v_bitrate_average_damping, Double(v_value165))
            let v_bitrate_reservoir72: Int32 = (v_hi1) &+ (52)
            let v_value169: Int32 = load(v_bitrate_reservoir72, Int32.self)
            let v_bitrate_limit_reservoir_bits: Int32 = (v_arg) &+ (12)
            store(v_bitrate_limit_reservoir_bits, Int32(v_value169))
            let v_bitrate_reservoir_bias: Int32 = (v_hi1) &+ (56)
            let v_value173: Double = load(v_bitrate_reservoir_bias, Double.self)
            let v_bitrate_limit_reservoir_bias: Int32 = (v_arg) &+ (16)
            store(v_bitrate_limit_reservoir_bias, Double(v_value173))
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
            let v_managed78: Int32 = (v_hi1) &+ (28)
            store(v_managed78, Int32(0))
            v_retval_0 = 0
            block = 50
            continue
        case 20: // if.else79
            let v_bitrate_limit_min_kbps80: Int32 = (v_arg) &+ (4)
            let v_value185: Int32 = load(v_bitrate_limit_min_kbps80, Int32.self)
            let v_cmp81: Bool = v_value185 > 0
            if v_cmp81 {
                block = 21
                continue
            }
            block = 23
            continue
        case 21: // land.lhs.true83
            let v_bitrate_average_kbps84: Int32 = (v_arg) &+ (24)
            let v_value191: Int32 = load(v_bitrate_average_kbps84, Int32.self)
            let v_cmp85: Bool = v_value191 > 0
            if v_cmp85 {
                block = 22
                continue
            }
            block = 23
            continue
        case 22: // land.lhs.true87
            let v_bitrate_limit_min_kbps88: Int32 = (v_arg) &+ (4)
            let v_value196: Int32 = load(v_bitrate_limit_min_kbps88, Int32.self)
            let v_bitrate_average_kbps89: Int32 = (v_arg) &+ (24)
            let v_value198: Int32 = load(v_bitrate_average_kbps89, Int32.self)
            let v_cmp90: Bool = v_value196 > v_value198
            if v_cmp90 {
                v_retval_0 = -131
                block = 50
                continue
            }
            block = 23
            continue
        case 23: // if.end93
            let v_bitrate_limit_max_kbps94: Int32 = (v_arg) &+ (8)
            let v_value202: Int32 = load(v_bitrate_limit_max_kbps94, Int32.self)
            let v_cmp95: Bool = v_value202 > 0
            if v_cmp95 {
                block = 24
                continue
            }
            block = 26
            continue
        case 24: // land.lhs.true97
            let v_bitrate_average_kbps98: Int32 = (v_arg) &+ (24)
            let v_value208: Int32 = load(v_bitrate_average_kbps98, Int32.self)
            let v_cmp99: Bool = v_value208 > 0
            if v_cmp99 {
                block = 25
                continue
            }
            block = 26
            continue
        case 25: // land.lhs.true101
            let v_bitrate_limit_max_kbps102: Int32 = (v_arg) &+ (8)
            let v_value213: Int32 = load(v_bitrate_limit_max_kbps102, Int32.self)
            let v_bitrate_average_kbps103: Int32 = (v_arg) &+ (24)
            let v_value215: Int32 = load(v_bitrate_average_kbps103, Int32.self)
            let v_cmp104: Bool = v_value213 < v_value215
            if v_cmp104 {
                v_retval_0 = -131
                block = 50
                continue
            }
            block = 26
            continue
        case 26: // if.end107
            let v_bitrate_limit_min_kbps108: Int32 = (v_arg) &+ (4)
            let v_value219: Int32 = load(v_bitrate_limit_min_kbps108, Int32.self)
            let v_cmp109: Bool = v_value219 > 0
            if v_cmp109 {
                block = 27
                continue
            }
            block = 29
            continue
        case 27: // land.lhs.true111
            let v_bitrate_limit_max_kbps112: Int32 = (v_arg) &+ (8)
            let v_value225: Int32 = load(v_bitrate_limit_max_kbps112, Int32.self)
            let v_cmp113: Bool = v_value225 > 0
            if v_cmp113 {
                block = 28
                continue
            }
            block = 29
            continue
        case 28: // land.lhs.true115
            let v_bitrate_limit_min_kbps116: Int32 = (v_arg) &+ (4)
            let v_value230: Int32 = load(v_bitrate_limit_min_kbps116, Int32.self)
            let v_bitrate_limit_max_kbps117: Int32 = (v_arg) &+ (8)
            let v_value232: Int32 = load(v_bitrate_limit_max_kbps117, Int32.self)
            let v_cmp118: Bool = v_value230 > v_value232
            if v_cmp118 {
                v_retval_0 = -131
                block = 50
                continue
            }
            block = 29
            continue
        case 29: // if.end121
            let v_bitrate_average_damping122: Int32 = (v_arg) &+ (32)
            let v_value236: Double = load(v_bitrate_average_damping122, Double.self)
            let v_cmp123: Bool = v_value236 <= Double(bitPattern: 0)
            if v_cmp123 {
                v_retval_0 = -131
                block = 50
                continue
            }
            block = 30
            continue
        case 30: // if.end126
            let v_bitrate_limit_reservoir_bits127: Int32 = (v_arg) &+ (12)
            let v_value241: Int32 = load(v_bitrate_limit_reservoir_bits127, Int32.self)
            let v_cmp128: Bool = v_value241 < 0
            if v_cmp128 {
                v_retval_0 = -131
                block = 50
                continue
            }
            block = 31
            continue
        case 31: // if.end131
            let v_bitrate_limit_reservoir_bias132: Int32 = (v_arg) &+ (16)
            let v_value246: Double = load(v_bitrate_limit_reservoir_bias132, Double.self)
            let v_cmp133: Bool = v_value246 < Double(bitPattern: 0)
            if v_cmp133 {
                v_retval_0 = -131
                block = 50
                continue
            }
            block = 32
            continue
        case 32: // if.end136
            let v_bitrate_limit_reservoir_bias137: Int32 = (v_arg) &+ (16)
            let v_value251: Double = load(v_bitrate_limit_reservoir_bias137, Double.self)
            let v_cmp138: Bool = v_value251 > Double(bitPattern: 4607182418800017408)
            if v_cmp138 {
                v_retval_0 = -131
                block = 50
                continue
            }
            block = 33
            continue
        case 33: // if.end141
            let v_management_active142: Int32 = (v_arg)
            let v_value256: Int32 = load(v_management_active142, Int32.self)
            let v_managed143: Int32 = (v_hi1) &+ (28)
            store(v_managed143, Int32(v_value256))
            let v_bitrate_limit_min_kbps144: Int32 = (v_arg) &+ (4)
            let v_value260: Int32 = load(v_bitrate_limit_min_kbps144, Int32.self)
            let v_mul145: Int32 = v_value260 &* 1000
            let v_bitrate_min146: Int32 = (v_hi1) &+ (32)
            store(v_bitrate_min146, Int32(v_mul145))
            let v_bitrate_limit_max_kbps147: Int32 = (v_arg) &+ (8)
            let v_value265: Int32 = load(v_bitrate_limit_max_kbps147, Int32.self)
            let v_mul148: Int32 = v_value265 &* 1000
            let v_bitrate_max149: Int32 = (v_hi1) &+ (48)
            store(v_bitrate_max149, Int32(v_mul148))
            let v_bitrate_average_kbps150: Int32 = (v_arg) &+ (24)
            let v_value270: Int32 = load(v_bitrate_average_kbps150, Int32.self)
            let v_mul151: Int32 = v_value270 &* 1000
            let v_bitrate_av152: Int32 = (v_hi1) &+ (36)
            store(v_bitrate_av152, Int32(v_mul151))
            let v_bitrate_average_damping153: Int32 = (v_arg) &+ (32)
            let v_value275: Double = load(v_bitrate_average_damping153, Double.self)
            let v_bitrate_av_damp154: Int32 = (v_hi1) &+ (40)
            store(v_bitrate_av_damp154, Double(v_value275))
            let v_bitrate_limit_reservoir_bits155: Int32 = (v_arg) &+ (12)
            let v_value279: Int32 = load(v_bitrate_limit_reservoir_bits155, Int32.self)
            let v_bitrate_reservoir156: Int32 = (v_hi1) &+ (52)
            store(v_bitrate_reservoir156, Int32(v_value279))
            let v_bitrate_limit_reservoir_bias157: Int32 = (v_arg) &+ (16)
            let v_value283: Double = load(v_bitrate_limit_reservoir_bias157, Double.self)
            let v_bitrate_reservoir_bias158: Int32 = (v_hi1) &+ (56)
            store(v_bitrate_reservoir_bias158, Double(v_value283))
            v_retval_0 = 0
            block = 50
            continue
        case 34: // sw.bb160
            let v_lowpass_kHz: Int32 = (v_hi1) &+ (88)
            let v_value288: Double = load(v_lowpass_kHz, Double.self)
            store(v_arg, Double(v_value288))
            v_retval_0 = 0
            block = 50
            continue
        case 35: // sw.bb161
            let v_value291: Double = load(v_arg, Double.self)
            let v_lowpass_kHz163: Int32 = (v_hi1) &+ (88)
            store(v_lowpass_kHz163, Double(v_value291))
            let v_lowpass_kHz164: Int32 = (v_hi1) &+ (88)
            let v_value295: Double = load(v_lowpass_kHz164, Double.self)
            let v_cmp165: Bool = v_value295 < Double(bitPattern: 4611686018427387904)
            if v_cmp165 {
                block = 36
                continue
            }
            block = 37
            continue
        case 36: // if.then167
            let v_lowpass_kHz168: Int32 = (v_hi1) &+ (88)
            store(v_lowpass_kHz168, Double(Double(bitPattern: 4611686018427387904)))
            block = 37
            continue
        case 37: // if.end169
            let v_lowpass_kHz170: Int32 = (v_hi1) &+ (88)
            let v_value304: Double = load(v_lowpass_kHz170, Double.self)
            let v_cmp171: Bool = v_value304 > Double(bitPattern: 4636666922610458624)
            if v_cmp171 {
                block = 38
                continue
            }
            block = 39
            continue
        case 38: // if.then173
            let v_lowpass_kHz174: Int32 = (v_hi1) &+ (88)
            store(v_lowpass_kHz174, Double(Double(bitPattern: 4636666922610458624)))
            block = 39
            continue
        case 39: // if.end175
            let v_lowpass_altered: Int32 = (v_hi1) &+ (96)
            store(v_lowpass_altered, Int32(1))
            v_retval_0 = 0
            block = 50
            continue
        case 40: // sw.bb176
            let v_impulse_noisetune: Int32 = (v_hi1) &+ (16)
            let v_value316: Double = load(v_impulse_noisetune, Double.self)
            store(v_arg, Double(v_value316))
            v_retval_0 = 0
            block = 50
            continue
        case 41: // sw.bb178
            let v_value319: Double = load(v_arg, Double.self)
            let v_impulse_noisetune180: Int32 = (v_hi1) &+ (16)
            store(v_impulse_noisetune180, Double(v_value319))
            let v_impulse_noisetune181: Int32 = (v_hi1) &+ (16)
            let v_value323: Double = load(v_impulse_noisetune181, Double.self)
            let v_cmp182: Bool = v_value323 > Double(bitPattern: 0)
            if v_cmp182 {
                block = 42
                continue
            }
            block = 43
            continue
        case 42: // if.then184
            let v_impulse_noisetune185: Int32 = (v_hi1) &+ (16)
            store(v_impulse_noisetune185, Double(Double(bitPattern: 0)))
            block = 43
            continue
        case 43: // if.end186
            let v_impulse_noisetune187: Int32 = (v_hi1) &+ (16)
            let v_value332: Double = load(v_impulse_noisetune187, Double.self)
            let v_cmp188: Bool = v_value332 < Double(bitPattern: 13848005904210853888)
            if v_cmp188 {
                block = 44
                continue
            }
            v_retval_0 = 0
            block = 50
            continue
        case 44: // if.then190
            let v_impulse_noisetune191: Int32 = (v_hi1) &+ (16)
            store(v_impulse_noisetune191, Double(Double(bitPattern: 13848005904210853888)))
            v_retval_0 = 0
            block = 50
            continue
        case 45: // sw.bb193
            let v_coupling_p: Int32 = (v_hi1) &+ (72)
            let v_value340: Int32 = load(v_coupling_p, Int32.self)
            store(v_arg, Int32(v_value340))
            v_retval_0 = 0
            block = 50
            continue
        case 46: // sw.bb194
            store(v_new_base, Double(Double(bitPattern: 0)))
            let v_value344: Int32 = load(v_arg, Int32.self)
            let v_cmp196: Bool = v_value344 != 0
            let v_conv197: Int32 = v_cmp196 ? 1 : 0
            let v_coupling_p198: Int32 = (v_hi1) &+ (72)
            store(v_coupling_p198, Int32(v_conv197))
            let v_coupling_p199: Int32 = (v_hi1) &+ (72)
            let v_value350: Int32 = load(v_coupling_p199, Int32.self)
            let v_tobool200: Bool = v_value350 != 0
            if v_tobool200 {
                block = 47
                continue
            }
            v_cond = -1
            block = 48
            continue
        case 47: // cond.true
            let v_channels: Int32 = (v_vi) &+ (4)
            v_value356 = load(v_channels, Int32.self)
            v_cond = v_value356
            block = 48
            continue
        case 48: // cond.end
            let v_rate201: Int32 = (v_vi) &+ (8)
            let v_value360: Int32 = load(v_rate201, Int32.self)
            let v_req: Int32 = (v_hi1) &+ (24)
            let v_value362: Float = load(v_req, Float.self)
            let v_conv202: Double = Double(v_value362)
            let v_managed203: Int32 = (v_hi1) &+ (28)
            let v_value365: Int32 = load(v_managed203, Int32.self)
            v_call204 = watch_get_setup_template(v_cond, v_value360, v_conv202, v_value365, v_new_base)
            let v_tobool205: Bool = v_call204 != 0
            if v_tobool205 {
                block = 49
                continue
            }
            v_retval_0 = -130
            block = 50
            continue
        case 49: // if.end207
            let v_setup: Int32 = (v_hi1) &+ (4)
            store(v_setup, Int32(v_call204))
            let v_value373: Double = load(v_new_base, Double.self)
            let v_base_setting: Int32 = (v_hi1) &+ (8)
            store(v_base_setting, Double(v_value373))
            let v_channels208: Int32 = (v_vi) &+ (4)
            let v_value377: Int32 = load(v_channels208, Int32.self)
            let v_rate209: Int32 = (v_vi) &+ (8)
            let v_value379: Int32 = load(v_rate209, Int32.self)
            watch_vorbis_encode_setup_setting(v_vi, v_value377, v_value379)
            v_retval_0 = 0
            block = 50
            continue
        case 50: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_encode_floor_setup(_ v_vi: Int32, _ v_s: Int32, _ v_books: Int32, _ v_in: Int32, _ v_x: Int32) -> Void {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc42: Int32 = 0
    var v_inc45: Int32 = 0
    var v_inc57: Int32 = 0
    var v_k_0: Int32 = 0
    var v_maxbook_0: Int32 = 0
    var v_maxbook_1: Int32 = 0
    var v_maxbook_2: Int32 = 0
    var v_maxbook_3: Int32 = 0
    var v_maxclass_0: Int32 = 0
    var v_maxclass_1: Int32 = 0
    var v_value15: Int32 = 0
    var v_value36: Int32 = 0
    var v_value57: Int32 = 0
    var v_value8: Int32 = 0
    var v_value91: Int32 = 0
    v_call = watch_calloc(1, 1120)
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value8 = load(v_codec_setup, Int32.self)
    let v_arrayidx: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_s) &* 4)
    let v_value10: Int32 = load(v_arrayidx, Int32.self)
    let v_add_ptr: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_value10) &* 1120)
    watch_llvm_memcpy_p0_p0_i32(v_call, v_add_ptr, 1120, false)
    let v_partitions1: Int32 = (v_call)
    v_value15 = load(v_partitions1, Int32.self)
    (v_i_0, v_maxclass_0) = (0, -1)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_value15
        if v_cmp {
            let v_partitionclass: Int32 = (v_call) &+ (4)
            let v_arrayidx2: Int32 = (v_partitionclass) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value30: Int32 = load(v_arrayidx2, Int32.self)
            let v_cmp3: Bool = v_value30 > v_maxclass_0
            if v_cmp3 {
                let v_partitionclass4: Int32 = (v_call) &+ (4)
                let v_arrayidx5: Int32 = (v_partitionclass4) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                v_value36 = load(v_arrayidx5, Int32.self)
                v_maxclass_1 = v_value36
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
        let v_cmp7: Bool = v_i_1 <= v_maxclass_0
        if v_cmp7 {
            let v_class_book: Int32 = (v_call) &+ (256)
            let v_arrayidx9: Int32 = (v_class_book) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value50: Int32 = load(v_arrayidx9, Int32.self)
            let v_cmp10: Bool = v_value50 > v_maxbook_0
            if v_cmp10 {
                let v_class_book12: Int32 = (v_call) &+ (256)
                let v_arrayidx13: Int32 = (v_class_book12) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                v_value57 = load(v_arrayidx13, Int32.self)
                v_maxbook_1 = v_value57
            } else {
                v_maxbook_1 = v_maxbook_0
            }
            let v_books15: Int32 = (v_value8) &+ (24)
            let v_value61: Int32 = load(v_books15, Int32.self)
            let v_class_book16: Int32 = (v_call) &+ (256)
            let v_arrayidx17: Int32 = (v_class_book16) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value64: Int32 = load(v_arrayidx17, Int32.self)
            let v_add: Int32 = v_value64 &+ v_value61
            store(v_arrayidx17, Int32(v_add))
            (v_k_0, v_maxbook_2) = (0, v_maxbook_1)
            loop9: while true {
                let v_class_subs: Int32 = (v_call) &+ (192)
                let v_arrayidx19: Int32 = (v_class_subs) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                let v_value75: Int32 = load(v_arrayidx19, Int32.self)
                let v_shl: Int32 = 1 << v_value75
                let v_cmp20: Bool = v_k_0 < v_shl
                if v_cmp20 {
                    let v_class_subbook: Int32 = (v_call) &+ (320)
                    let v_arrayidx22: Int32 = (v_class_subbook) &+ (Int32(truncatingIfNeeded: v_i_1) &* 32)
                    let v_arrayidx23: Int32 = (v_arrayidx22) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                    let v_value83: Int32 = load(v_arrayidx23, Int32.self)
                    let v_cmp24: Bool = v_value83 > v_maxbook_2
                    if v_cmp24 {
                        let v_class_subbook26: Int32 = (v_call) &+ (320)
                        let v_arrayidx27: Int32 = (v_class_subbook26) &+ (Int32(truncatingIfNeeded: v_i_1) &* 32)
                        let v_arrayidx28: Int32 = (v_arrayidx27) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                        v_value91 = load(v_arrayidx28, Int32.self)
                        v_maxbook_3 = v_value91
                    } else {
                        v_maxbook_3 = v_maxbook_2
                    }
                    let v_class_subbook30: Int32 = (v_call) &+ (320)
                    let v_arrayidx31: Int32 = (v_class_subbook30) &+ (Int32(truncatingIfNeeded: v_i_1) &* 32)
                    let v_arrayidx32: Int32 = (v_arrayidx31) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                    let v_value96: Int32 = load(v_arrayidx32, Int32.self)
                    let v_cmp33: Bool = v_value96 >= 0
                    if v_cmp33 {
                        let v_books35: Int32 = (v_value8) &+ (24)
                        let v_value101: Int32 = load(v_books35, Int32.self)
                        let v_class_subbook36: Int32 = (v_call) &+ (320)
                        let v_arrayidx37: Int32 = (v_class_subbook36) &+ (Int32(truncatingIfNeeded: v_i_1) &* 32)
                        let v_arrayidx38: Int32 = (v_arrayidx37) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                        let v_value105: Int32 = load(v_arrayidx38, Int32.self)
                        let v_add39: Int32 = v_value105 &+ v_value101
                        store(v_arrayidx38, Int32(v_add39))
                    } else {
                    }
                    v_inc42 = v_k_0 &+ 1
                    (v_k_0, v_maxbook_2) = (v_inc42, v_maxbook_3)
                    continue loop9
                } else {
                    break loop9
                }
            }
            v_inc45 = v_i_1 &+ 1
            (v_i_1, v_maxbook_0) = (v_inc45, v_maxbook_2)
            continue loop5
        } else {
            v_i_2 = 0
            break loop5
        }
    }
    loop16: while true {
        let v_cmp48: Bool = v_i_2 <= v_maxbook_0
        if v_cmp48 {
            let v_arrayidx50: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_s) &* 4)
            let v_value118: Int32 = load(v_arrayidx50, Int32.self)
            let v_arrayidx51: Int32 = (v_books) &+ (Int32(truncatingIfNeeded: v_value118) &* 4)
            let v_value120: Int32 = load(v_arrayidx51, Int32.self)
            let v_arrayidx52: Int32 = (v_value120) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value122: Int32 = load(v_arrayidx52, Int32.self)
            let v_book_param: Int32 = (v_value8) &+ (1824)
            let v_books53: Int32 = (v_value8) &+ (24)
            let v_value125: Int32 = load(v_books53, Int32.self)
            let v_inc54: Int32 = v_value125 &+ 1
            store(v_books53, Int32(v_inc54))
            let v_arrayidx55: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_value125) &* 4)
            store(v_arrayidx55, Int32(v_value122))
            v_inc57 = v_i_2 &+ 1
            v_i_2 = v_inc57
            continue loop16
        } else {
            break loop16
        }
    }
    let v_floor_type: Int32 = (v_value8) &+ (800)
    let v_floors: Int32 = (v_value8) &+ (16)
    let v_value133: Int32 = load(v_floors, Int32.self)
    let v_arrayidx59: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_value133) &* 4)
    store(v_arrayidx59, Int32(1))
    let v_floor_param: Int32 = (v_value8) &+ (1056)
    let v_floors60: Int32 = (v_value8) &+ (16)
    let v_value138: Int32 = load(v_floors60, Int32.self)
    let v_arrayidx61: Int32 = (v_floor_param) &+ (Int32(truncatingIfNeeded: v_value138) &* 4)
    store(v_arrayidx61, Int32(v_call))
    let v_floors62: Int32 = (v_value8) &+ (16)
    let v_value142: Int32 = load(v_floors62, Int32.self)
    let v_inc63: Int32 = v_value142 &+ 1
    store(v_floors62, Int32(v_inc63))
    return
}

@_spi(Port) public func watch_vorbis_encode_global_psych_setup(_ v_vi: Int32, _ v_s: Double, _ v_in: Int32, _ v_x: Int32) -> Void {
    var v_ds_0: Double = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_is_0: Int32 = 0
    var v_psy_g_param: Int32 = 0
    var v_value8: Int32 = 0
    let v_conv: Int32 = truncateInteger(v_s, Int32.self)
    let v_conv1: Double = Double(v_conv)
    let v_sub: Double = v_s - v_conv1
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value8 = load(v_codec_setup, Int32.self)
    v_psy_g_param = (v_value8) &+ (2868)
    let v_arrayidx: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
    let v_value11: Double = load(v_arrayidx, Double.self)
    let v_conv2: Int32 = truncateInteger(v_value11, Int32.self)
    let v_add_ptr: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_conv2) &* 492)
    watch_llvm_memcpy_p0_p0_i32(v_psy_g_param, v_add_ptr, 492, false)
    let v_arrayidx3: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
    let v_value17: Double = load(v_arrayidx3, Double.self)
    let v_sub4: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul: Double = v_value17 * v_sub4
    let v_add: Int32 = v_conv &+ 1
    let v_arrayidx5: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
    let v_value22: Double = load(v_arrayidx5, Double.self)
    let v_mul6: Double = v_value22 * v_sub
    let v_add7: Double = v_mul + v_mul6
    let v_conv8: Int32 = truncateInteger(v_add7, Int32.self)
    let v_conv9: Double = Double(v_conv8)
    let v_sub10: Double = v_add7 - v_conv9
    let v_cmp: Bool = v_sub10 == Double(bitPattern: 0)
    let v_cmp12: Bool = v_conv8 > 0
    let v_or_cond: Bool = v_cmp && v_cmp12
    let v_dec: Int32 = v_conv8 &+ -1
    v_ds_0 = v_or_cond ? Double(bitPattern: 4607182418800017408) : v_sub10
    v_is_0 = v_or_cond ? v_dec : v_conv8
    v_i_0 = 0
    loop1: while true {
        let v_cmp14: Bool = v_i_0 < 4
        if v_cmp14 {
            let v_arrayidx16: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_is_0) &* 492)
            let v_preecho_thresh: Int32 = (v_arrayidx16) &+ (4)
            let v_arrayidx17: Int32 = (v_preecho_thresh) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value46: Float = load(v_arrayidx17, Float.self)
            let v_conv18: Double = Double(v_value46)
            let v_sub19: Double = Double(bitPattern: 4607182418800017408) - v_ds_0
            let v_mul20: Double = v_conv18 * v_sub19
            let v_add21: Int32 = v_is_0 &+ 1
            let v_arrayidx22: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_add21) &* 492)
            let v_preecho_thresh23: Int32 = (v_arrayidx22) &+ (4)
            let v_arrayidx24: Int32 = (v_preecho_thresh23) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value54: Float = load(v_arrayidx24, Float.self)
            let v_conv25: Double = Double(v_value54)
            let v_mul26: Double = v_conv25 * v_ds_0
            let v_add27: Double = v_mul20 + v_mul26
            let v_conv28: Float = Float(v_add27)
            let v_preecho_thresh29: Int32 = (v_psy_g_param) &+ (4)
            let v_arrayidx30: Int32 = (v_preecho_thresh29) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx30, Float(v_conv28))
            let v_arrayidx31: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_is_0) &* 492)
            let v_postecho_thresh: Int32 = (v_arrayidx31) &+ (32)
            let v_arrayidx32: Int32 = (v_postecho_thresh) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value65: Float = load(v_arrayidx32, Float.self)
            let v_conv33: Double = Double(v_value65)
            let v_sub34: Double = Double(bitPattern: 4607182418800017408) - v_ds_0
            let v_mul35: Double = v_conv33 * v_sub34
            let v_add36: Int32 = v_is_0 &+ 1
            let v_arrayidx37: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_add36) &* 492)
            let v_postecho_thresh38: Int32 = (v_arrayidx37) &+ (32)
            let v_arrayidx39: Int32 = (v_postecho_thresh38) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value73: Float = load(v_arrayidx39, Float.self)
            let v_conv40: Double = Double(v_value73)
            let v_mul41: Double = v_conv40 * v_ds_0
            let v_add42: Double = v_mul35 + v_mul41
            let v_conv43: Float = Float(v_add42)
            let v_postecho_thresh44: Int32 = (v_psy_g_param) &+ (32)
            let v_arrayidx45: Int32 = (v_postecho_thresh44) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx45, Float(v_conv43))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_hi: Int32 = (v_value8) &+ (3392)
    let v_amplitude_track_dBpersec: Int32 = (v_hi) &+ (120)
    let v_value84: Double = load(v_amplitude_track_dBpersec, Double.self)
    let v_conv46: Float = Float(v_value84)
    let v_ampmax_att_per_sec: Int32 = (v_psy_g_param) &+ (68)
    store(v_ampmax_att_per_sec, Float(v_conv46))
    return
}

@_spi(Port) public func watch_vorbis_encode_global_stereo(_ v_vi: Int32, _ v_hi: Int32, _ v_p: Int32) -> Void {
    var v_conv1: Int32 = 0
    var v_conv149: Float = 0
    var v_conv3: Double = 0
    var v_conv99: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc134: Int32 = 0
    var v_inc181: Int32 = 0
    var v_inc199: Int32 = 0
    var v_psy_g_param: Int32 = 0
    var v_value11: Int32 = 0
    let v_stereo_point_setting: Int32 = (v_hi) &+ (80)
    let v_value4: Double = load(v_stereo_point_setting, Double.self)
    let v_conv: Float = Float(v_value4)
    v_conv1 = truncateInteger(v_conv, Int32.self)
    let v_conv2: Float = Float(v_conv1)
    let v_sub: Float = v_conv - v_conv2
    v_conv3 = Double(v_sub)
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value11 = load(v_codec_setup, Int32.self)
    v_psy_g_param = (v_value11) &+ (2868)
    let v_tobool: Bool = v_p != 0
    if v_tobool {
        let v_coupling_prepointamp: Int32 = (v_psy_g_param) &+ (252)
        let v_arraydecay: Int32 = (v_coupling_prepointamp)
        let v_arrayidx: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_conv1) &* 240)
        let v_pre: Int32 = (v_arrayidx)
        let v_arraydecay4: Int32 = (v_pre)
        watch_llvm_memcpy_p0_p0_i32(v_arraydecay, v_arraydecay4, 60, false)
        let v_coupling_postpointamp: Int32 = (v_psy_g_param) &+ (312)
        let v_arraydecay5: Int32 = (v_coupling_postpointamp)
        let v_arrayidx6: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_conv1) &* 240)
        let v_post: Int32 = (v_arrayidx6) &+ (60)
        let v_arraydecay7: Int32 = (v_post)
        watch_llvm_memcpy_p0_p0_i32(v_arraydecay5, v_arraydecay7, 60, false)
        let v_managed: Int32 = (v_hi) &+ (28)
        let v_value32: Int32 = load(v_managed, Int32.self)
        let v_tobool8: Bool = v_value32 != 0
        if v_tobool8 {
            v_i_0 = 0
            loop2: while true {
                let v_cmp: Bool = v_i_0 < 15
                if v_cmp {
                    let v_arrayidx11: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_conv1) &* 240)
                    let v_kHz12: Int32 = (v_arrayidx11) &+ (120)
                    let v_arrayidx13: Int32 = (v_kHz12) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value46: Float = load(v_arrayidx13, Float.self)
                    let v_conv14: Double = Double(v_value46)
                    let v_sub15: Double = Double(bitPattern: 4607182418800017408) - v_conv3
                    let v_mul: Double = v_conv14 * v_sub15
                    let v_add: Int32 = v_conv1 &+ 1
                    let v_arrayidx16: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_add) &* 240)
                    let v_kHz17: Int32 = (v_arrayidx16) &+ (120)
                    let v_arrayidx18: Int32 = (v_kHz17) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value54: Float = load(v_arrayidx18, Float.self)
                    let v_conv19: Double = Double(v_value54)
                    let v_mul20: Double = v_conv19 * v_conv3
                    let v_add21: Double = v_mul + v_mul20
                    let v_conv22: Float = Float(v_add21)
                    let v_conv23: Double = Double(v_conv22)
                    let v_mul24: Double = v_conv23 * Double(bitPattern: 4652007308841189376)
                    let v_rate: Int32 = (v_vi) &+ (8)
                    let v_value62: Int32 = load(v_rate, Int32.self)
                    let v_conv25: Double = Double(v_value62)
                    let v_div: Double = v_mul24 / v_conv25
                    let v_blocksizes: Int32 = (v_value11)
                    let v_arrayidx26: Int32 = (v_blocksizes)
                    let v_value67: Int32 = load(v_arrayidx26, Int32.self)
                    let v_conv27: Double = Double(v_value67)
                    let v_mul28: Double = v_div * v_conv27
                    let v_conv29: Int32 = truncateInteger(v_mul28, Int32.self)
                    let v_coupling_pointlimit: Int32 = (v_psy_g_param) &+ (132)
                    let v_arrayidx30: Int32 = (v_coupling_pointlimit)
                    let v_arrayidx31: Int32 = (v_arrayidx30) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx31, Int32(v_conv29))
                    let v_conv32: Double = Double(v_conv22)
                    let v_mul33: Double = v_conv32 * Double(bitPattern: 4652007308841189376)
                    let v_rate34: Int32 = (v_vi) &+ (8)
                    let v_value78: Int32 = load(v_rate34, Int32.self)
                    let v_conv35: Double = Double(v_value78)
                    let v_div36: Double = v_mul33 / v_conv35
                    let v_blocksizes37: Int32 = (v_value11)
                    let v_arrayidx38: Int32 = (v_blocksizes37) &+ (4)
                    let v_value83: Int32 = load(v_arrayidx38, Int32.self)
                    let v_conv39: Double = Double(v_value83)
                    let v_mul40: Double = v_div36 * v_conv39
                    let v_conv41: Int32 = truncateInteger(v_mul40, Int32.self)
                    let v_coupling_pointlimit42: Int32 = (v_psy_g_param) &+ (132)
                    let v_arrayidx43: Int32 = (v_coupling_pointlimit42) &+ (60)
                    let v_arrayidx44: Int32 = (v_arrayidx43) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx44, Int32(v_conv41))
                    let v_conv45: Int32 = truncateInteger(v_conv22, Int32.self)
                    let v_coupling_pkHz: Int32 = (v_psy_g_param) &+ (72)
                    let v_arrayidx46: Int32 = (v_coupling_pkHz) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx46, Int32(v_conv45))
                    let v_arrayidx47: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_conv1) &* 240)
                    let v_lowpasskHz: Int32 = (v_arrayidx47) &+ (180)
                    let v_arrayidx48: Int32 = (v_lowpasskHz) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value98: Float = load(v_arrayidx48, Float.self)
                    let v_conv49: Double = Double(v_value98)
                    let v_sub50: Double = Double(bitPattern: 4607182418800017408) - v_conv3
                    let v_mul51: Double = v_conv49 * v_sub50
                    let v_add52: Int32 = v_conv1 &+ 1
                    let v_arrayidx53: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_add52) &* 240)
                    let v_lowpasskHz54: Int32 = (v_arrayidx53) &+ (180)
                    let v_arrayidx55: Int32 = (v_lowpasskHz54) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value106: Float = load(v_arrayidx55, Float.self)
                    let v_conv56: Double = Double(v_value106)
                    let v_mul57: Double = v_conv56 * v_conv3
                    let v_add58: Double = v_mul51 + v_mul57
                    let v_conv59: Float = Float(v_add58)
                    let v_conv60: Double = Double(v_conv59)
                    let v_mul61: Double = v_conv60 * Double(bitPattern: 4652007308841189376)
                    let v_rate62: Int32 = (v_vi) &+ (8)
                    let v_value114: Int32 = load(v_rate62, Int32.self)
                    let v_conv63: Double = Double(v_value114)
                    let v_div64: Double = v_mul61 / v_conv63
                    let v_blocksizes65: Int32 = (v_value11)
                    let v_arrayidx66: Int32 = (v_blocksizes65)
                    let v_value119: Int32 = load(v_arrayidx66, Int32.self)
                    let v_conv67: Double = Double(v_value119)
                    let v_mul68: Double = v_div64 * v_conv67
                    let v_conv69: Int32 = truncateInteger(v_mul68, Int32.self)
                    let v_sliding_lowpass: Int32 = (v_psy_g_param) &+ (372)
                    let v_arrayidx70: Int32 = (v_sliding_lowpass)
                    let v_arrayidx71: Int32 = (v_arrayidx70) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx71, Int32(v_conv69))
                    let v_conv72: Double = Double(v_conv59)
                    let v_mul73: Double = v_conv72 * Double(bitPattern: 4652007308841189376)
                    let v_rate74: Int32 = (v_vi) &+ (8)
                    let v_value130: Int32 = load(v_rate74, Int32.self)
                    let v_conv75: Double = Double(v_value130)
                    let v_div76: Double = v_mul73 / v_conv75
                    let v_blocksizes77: Int32 = (v_value11)
                    let v_arrayidx78: Int32 = (v_blocksizes77) &+ (4)
                    let v_value135: Int32 = load(v_arrayidx78, Int32.self)
                    let v_conv79: Double = Double(v_value135)
                    let v_mul80: Double = v_div76 * v_conv79
                    let v_conv81: Int32 = truncateInteger(v_mul80, Int32.self)
                    let v_sliding_lowpass82: Int32 = (v_psy_g_param) &+ (372)
                    let v_arrayidx83: Int32 = (v_sliding_lowpass82) &+ (60)
                    let v_arrayidx84: Int32 = (v_arrayidx83) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx84, Int32(v_conv81))
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop2
                } else {
                    break loop2
                }
            }
        } else {
            let v_arrayidx86: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_conv1) &* 240)
            let v_kHz87: Int32 = (v_arrayidx86) &+ (120)
            let v_arrayidx88: Int32 = (v_kHz87) &+ (28)
            let v_value147: Float = load(v_arrayidx88, Float.self)
            let v_conv89: Double = Double(v_value147)
            let v_sub90: Double = Double(bitPattern: 4607182418800017408) - v_conv3
            let v_mul91: Double = v_conv89 * v_sub90
            let v_add92: Int32 = v_conv1 &+ 1
            let v_arrayidx93: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_add92) &* 240)
            let v_kHz94: Int32 = (v_arrayidx93) &+ (120)
            let v_arrayidx95: Int32 = (v_kHz94) &+ (28)
            let v_value155: Float = load(v_arrayidx95, Float.self)
            let v_conv96: Double = Double(v_value155)
            let v_mul97: Double = v_conv96 * v_conv3
            let v_add98: Double = v_mul91 + v_mul97
            v_conv99 = Float(v_add98)
            v_i_1 = 0
            loop5: while true {
                let v_cmp101: Bool = v_i_1 < 15
                if v_cmp101 {
                    let v_conv104: Double = Double(v_conv99)
                    let v_mul105: Double = v_conv104 * Double(bitPattern: 4652007308841189376)
                    let v_rate106: Int32 = (v_vi) &+ (8)
                    let v_value171: Int32 = load(v_rate106, Int32.self)
                    let v_conv107: Double = Double(v_value171)
                    let v_div108: Double = v_mul105 / v_conv107
                    let v_blocksizes109: Int32 = (v_value11)
                    let v_arrayidx110: Int32 = (v_blocksizes109)
                    let v_value176: Int32 = load(v_arrayidx110, Int32.self)
                    let v_conv111: Double = Double(v_value176)
                    let v_mul112: Double = v_div108 * v_conv111
                    let v_conv113: Int32 = truncateInteger(v_mul112, Int32.self)
                    let v_coupling_pointlimit114: Int32 = (v_psy_g_param) &+ (132)
                    let v_arrayidx115: Int32 = (v_coupling_pointlimit114)
                    let v_arrayidx116: Int32 = (v_arrayidx115) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    store(v_arrayidx116, Int32(v_conv113))
                    let v_conv117: Double = Double(v_conv99)
                    let v_mul118: Double = v_conv117 * Double(bitPattern: 4652007308841189376)
                    let v_rate119: Int32 = (v_vi) &+ (8)
                    let v_value187: Int32 = load(v_rate119, Int32.self)
                    let v_conv120: Double = Double(v_value187)
                    let v_div121: Double = v_mul118 / v_conv120
                    let v_blocksizes122: Int32 = (v_value11)
                    let v_arrayidx123: Int32 = (v_blocksizes122) &+ (4)
                    let v_value192: Int32 = load(v_arrayidx123, Int32.self)
                    let v_conv124: Double = Double(v_value192)
                    let v_mul125: Double = v_div121 * v_conv124
                    let v_conv126: Int32 = truncateInteger(v_mul125, Int32.self)
                    let v_coupling_pointlimit127: Int32 = (v_psy_g_param) &+ (132)
                    let v_arrayidx128: Int32 = (v_coupling_pointlimit127) &+ (60)
                    let v_arrayidx129: Int32 = (v_arrayidx128) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    store(v_arrayidx129, Int32(v_conv126))
                    let v_conv130: Int32 = truncateInteger(v_conv99, Int32.self)
                    let v_coupling_pkHz131: Int32 = (v_psy_g_param) &+ (72)
                    let v_arrayidx132: Int32 = (v_coupling_pkHz131) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    store(v_arrayidx132, Int32(v_conv130))
                    v_inc134 = v_i_1 &+ 1
                    v_i_1 = v_inc134
                    continue loop5
                } else {
                    break loop5
                }
            }
            let v_arrayidx136: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_conv1) &* 240)
            let v_lowpasskHz137: Int32 = (v_arrayidx136) &+ (180)
            let v_arrayidx138: Int32 = (v_lowpasskHz137) &+ (28)
            let v_value208: Float = load(v_arrayidx138, Float.self)
            let v_conv139: Double = Double(v_value208)
            let v_sub140: Double = Double(bitPattern: 4607182418800017408) - v_conv3
            let v_mul141: Double = v_conv139 * v_sub140
            let v_add142: Int32 = v_conv1 &+ 1
            let v_arrayidx143: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_add142) &* 240)
            let v_lowpasskHz144: Int32 = (v_arrayidx143) &+ (180)
            let v_arrayidx145: Int32 = (v_lowpasskHz144) &+ (28)
            let v_value216: Float = load(v_arrayidx145, Float.self)
            let v_conv146: Double = Double(v_value216)
            let v_mul147: Double = v_conv146 * v_conv3
            let v_add148: Double = v_mul141 + v_mul147
            v_conv149 = Float(v_add148)
            v_i_2 = 0
            loop8: while true {
                let v_cmp151: Bool = v_i_2 < 15
                if v_cmp151 {
                    let v_conv154: Double = Double(v_conv149)
                    let v_mul155: Double = v_conv154 * Double(bitPattern: 4652007308841189376)
                    let v_rate156: Int32 = (v_vi) &+ (8)
                    let v_value231: Int32 = load(v_rate156, Int32.self)
                    let v_conv157: Double = Double(v_value231)
                    let v_div158: Double = v_mul155 / v_conv157
                    let v_blocksizes159: Int32 = (v_value11)
                    let v_arrayidx160: Int32 = (v_blocksizes159)
                    let v_value236: Int32 = load(v_arrayidx160, Int32.self)
                    let v_conv161: Double = Double(v_value236)
                    let v_mul162: Double = v_div158 * v_conv161
                    let v_conv163: Int32 = truncateInteger(v_mul162, Int32.self)
                    let v_sliding_lowpass164: Int32 = (v_psy_g_param) &+ (372)
                    let v_arrayidx165: Int32 = (v_sliding_lowpass164)
                    let v_arrayidx166: Int32 = (v_arrayidx165) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                    store(v_arrayidx166, Int32(v_conv163))
                    let v_conv167: Double = Double(v_conv149)
                    let v_mul168: Double = v_conv167 * Double(bitPattern: 4652007308841189376)
                    let v_rate169: Int32 = (v_vi) &+ (8)
                    let v_value247: Int32 = load(v_rate169, Int32.self)
                    let v_conv170: Double = Double(v_value247)
                    let v_div171: Double = v_mul168 / v_conv170
                    let v_blocksizes172: Int32 = (v_value11)
                    let v_arrayidx173: Int32 = (v_blocksizes172) &+ (4)
                    let v_value252: Int32 = load(v_arrayidx173, Int32.self)
                    let v_conv174: Double = Double(v_value252)
                    let v_mul175: Double = v_div171 * v_conv174
                    let v_conv176: Int32 = truncateInteger(v_mul175, Int32.self)
                    let v_sliding_lowpass177: Int32 = (v_psy_g_param) &+ (372)
                    let v_arrayidx178: Int32 = (v_sliding_lowpass177) &+ (60)
                    let v_arrayidx179: Int32 = (v_arrayidx178) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                    store(v_arrayidx179, Int32(v_conv176))
                    v_inc181 = v_i_2 &+ 1
                    v_i_2 = v_inc181
                    continue loop8
                } else {
                    break loop8
                }
            }
        }
    } else {
        v_i_3 = 0
        loop10: while true {
            let v_cmp185: Bool = v_i_3 < 15
            if v_cmp185 {
                let v_blocksizes188: Int32 = (v_value11)
                let v_arrayidx189: Int32 = (v_blocksizes188)
                let v_value268: Int32 = load(v_arrayidx189, Int32.self)
                let v_sliding_lowpass190: Int32 = (v_psy_g_param) &+ (372)
                let v_arrayidx191: Int32 = (v_sliding_lowpass190)
                let v_arrayidx192: Int32 = (v_arrayidx191) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                store(v_arrayidx192, Int32(v_value268))
                let v_blocksizes193: Int32 = (v_value11)
                let v_arrayidx194: Int32 = (v_blocksizes193) &+ (4)
                let v_value275: Int32 = load(v_arrayidx194, Int32.self)
                let v_sliding_lowpass195: Int32 = (v_psy_g_param) &+ (372)
                let v_arrayidx196: Int32 = (v_sliding_lowpass195) &+ (60)
                let v_arrayidx197: Int32 = (v_arrayidx196) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                store(v_arrayidx197, Int32(v_value275))
                v_inc199 = v_i_3 &+ 1
                v_i_3 = v_inc199
                continue loop10
            } else {
                break loop10
            }
        }
    }
    return
}

@_spi(Port) public func watch_vorbis_encode_init(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_max_bitrate: Int32, _ v_nominal_bitrate: Int32, _ v_min_bitrate: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call1: Int32 = 0
    var v_retval_0: Int32 = 0
    v_call = watch_vorbis_encode_setup_managed(v_vi, v_channels, v_rate, v_max_bitrate, v_nominal_bitrate, v_min_bitrate)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        watch_vorbis_info_clear(v_vi)
        v_retval_0 = v_call
    } else {
        v_call1 = watch_vorbis_encode_setup_init(v_vi)
        let v_tobool2: Bool = v_call1 != 0
        if v_tobool2 {
            watch_vorbis_info_clear(v_vi)
            v_retval_0 = v_call1
        } else {
            v_retval_0 = v_call1
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_encode_init_vbr(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_base_quality: Float) -> Int32 {
    var v_call: Int32 = 0
    var v_call1: Int32 = 0
    var v_retval_0: Int32 = 0
    v_call = watch_vorbis_encode_setup_vbr(v_vi, v_channels, v_rate, v_base_quality)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        watch_vorbis_info_clear(v_vi)
        v_retval_0 = v_call
    } else {
        v_call1 = watch_vorbis_encode_setup_init(v_vi)
        let v_tobool2: Bool = v_call1 != 0
        if v_tobool2 {
            watch_vorbis_info_clear(v_vi)
            v_retval_0 = v_call1
        } else {
            v_retval_0 = v_call1
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_encode_map_n_res_setup(_ v_vi: Int32, _ v_s: Double, _ v_maps: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc44: Int32 = 0
    var v_j_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_value11: Int32 = 0
    var v_value4: Int32 = 0
    var v_value8: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value4 = load(v_codec_setup, Int32.self)
    let v_conv: Int32 = truncateInteger(v_s, Int32.self)
    let v_arrayidx: Int32 = (v_maps) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
    let v_map1: Int32 = (v_arrayidx)
    v_value8 = load(v_map1, Int32.self)
    let v_arrayidx2: Int32 = (v_maps) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
    let v_res3: Int32 = (v_arrayidx2) &+ (4)
    v_value11 = load(v_res3, Int32.self)
    let v_blocksizes: Int32 = (v_value4)
    let v_arrayidx4: Int32 = (v_blocksizes)
    let v_value14: Int32 = load(v_arrayidx4, Int32.self)
    let v_blocksizes5: Int32 = (v_value4)
    let v_arrayidx6: Int32 = (v_blocksizes5) &+ (4)
    let v_value17: Int32 = load(v_arrayidx6, Int32.self)
    let v_cmp: Bool = v_value14 == v_value17
    v_spec_select = v_cmp ? 1 : 2
    v_i_0 = 0
    loop1: while true {
        let v_cmp8: Bool = v_i_0 < v_spec_select
        if v_cmp8 {
            let v_call: Int32 = watch_calloc(1, 3208)
            let v_map_param: Int32 = (v_value4) &+ (544)
            let v_arrayidx10: Int32 = (v_map_param) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx10, Int32(v_call))
            let v_call11: Int32 = watch_calloc(1, 16)
            let v_mode_param: Int32 = (v_value4) &+ (32)
            let v_arrayidx12: Int32 = (v_mode_param) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx12, Int32(v_call11))
            let v_mode_param13: Int32 = (v_value4) &+ (32)
            let v_arrayidx14: Int32 = (v_mode_param13) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value41: Int32 = load(v_arrayidx14, Int32.self)
            let v_add_ptr: Int32 = (watchTableBase + 26240) &+ (Int32(truncatingIfNeeded: v_i_0) &* 16)
            watch_llvm_memcpy_p0_p0_i32(v_value41, v_add_ptr, 16, false)
            let v_modes15: Int32 = (v_value4) &+ (8)
            let v_value46: Int32 = load(v_modes15, Int32.self)
            let v_cmp16: Bool = v_i_0 >= v_value46
            if v_cmp16 {
                let v_add: Int32 = v_i_0 &+ 1
                let v_modes19: Int32 = (v_value4) &+ (8)
                store(v_modes19, Int32(v_add))
            } else {
            }
            let v_map_type: Int32 = (v_value4) &+ (288)
            let v_arrayidx21: Int32 = (v_map_type) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx21, Int32(0))
            let v_map_param22: Int32 = (v_value4) &+ (544)
            let v_arrayidx23: Int32 = (v_map_param22) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value60: Int32 = load(v_arrayidx23, Int32.self)
            let v_add_ptr24: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_i_0) &* 3208)
            watch_llvm_memcpy_p0_p0_i32(v_value60, v_add_ptr24, 3208, false)
            let v_maps25: Int32 = (v_value4) &+ (12)
            let v_value64: Int32 = load(v_maps25, Int32.self)
            let v_cmp26: Bool = v_i_0 >= v_value64
            if v_cmp26 {
                let v_add29: Int32 = v_i_0 &+ 1
                let v_maps30: Int32 = (v_value4) &+ (12)
                store(v_maps30, Int32(v_add29))
            } else {
            }
            v_j_0 = 0
            loop7: while true {
                let v_arrayidx33: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_i_0) &* 3208)
                let v_submaps: Int32 = (v_arrayidx33)
                let v_value80: Int32 = load(v_submaps, Int32.self)
                let v_cmp34: Bool = v_j_0 < v_value80
                if v_cmp34 {
                    let v_arrayidx37: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_i_0) &* 3208)
                    let v_residuesubmap: Int32 = (v_arrayidx37) &+ (1092)
                    let v_arrayidx38: Int32 = (v_residuesubmap) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value86: Int32 = load(v_arrayidx38, Int32.self)
                    let v_arrayidx39: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_i_0) &* 3208)
                    let v_residuesubmap40: Int32 = (v_arrayidx39) &+ (1092)
                    let v_arrayidx41: Int32 = (v_residuesubmap40) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value90: Int32 = load(v_arrayidx41, Int32.self)
                    let v_add_ptr42: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_value90) &* 32)
                    watch_vorbis_encode_residue_setup(v_vi, v_value86, v_i_0, v_add_ptr42)
                    v_inc = v_j_0 &+ 1
                    v_j_0 = v_inc
                    continue loop7
                } else {
                    break loop7
                }
            }
            v_inc44 = v_i_0 &+ 1
            v_i_0 = v_inc44
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

@_spi(Port) public func watch_vorbis_encode_noisebias_setup(_ v_vi: Int32, _ v_s: Double, _ v_block: Int32, _ v_suppress: Int32, _ v_in: Int32, _ v_guard: Int32, _ v_userbias: Double) -> Void {
    var v_add45: Float = 0
    var v_conv: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc36: Int32 = 0
    var v_inc65: Int32 = 0
    var v_inc68: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_sub: Double = 0
    var v_value14: Int32 = 0
    v_conv = truncateInteger(v_s, Int32.self)
    let v_conv1: Double = Double(v_conv)
    v_sub = v_s - v_conv1
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value11: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_param: Int32 = (v_value11) &+ (2852)
    let v_arrayidx: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    v_value14 = load(v_arrayidx, Int32.self)
    let v_arrayidx2: Int32 = (v_suppress) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
    let v_value16: Int32 = load(v_arrayidx2, Int32.self)
    let v_conv3: Double = Double(v_value16)
    let v_sub4: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul: Double = v_conv3 * v_sub4
    let v_add: Int32 = v_conv &+ 1
    let v_arrayidx5: Int32 = (v_suppress) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
    let v_value22: Int32 = load(v_arrayidx5, Int32.self)
    let v_conv6: Double = Double(v_value22)
    let v_mul7: Double = v_conv6 * v_sub
    let v_add8: Double = v_mul + v_mul7
    let v_conv9: Float = Float(v_add8)
    let v_noisemaxsupp: Int32 = (v_value14) &+ (108)
    store(v_noisemaxsupp, Float(v_conv9))
    let v_arrayidx10: Int32 = (v_guard) &+ (Int32(truncatingIfNeeded: v_block) &* 12)
    let v_lo: Int32 = (v_arrayidx10)
    let v_value31: Int32 = load(v_lo, Int32.self)
    let v_noisewindowlomin: Int32 = (v_value14) &+ (120)
    store(v_noisewindowlomin, Int32(v_value31))
    let v_arrayidx11: Int32 = (v_guard) &+ (Int32(truncatingIfNeeded: v_block) &* 12)
    let v_hi: Int32 = (v_arrayidx11) &+ (4)
    let v_value36: Int32 = load(v_hi, Int32.self)
    let v_noisewindowhimin: Int32 = (v_value14) &+ (124)
    store(v_noisewindowhimin, Int32(v_value36))
    let v_arrayidx12: Int32 = (v_guard) &+ (Int32(truncatingIfNeeded: v_block) &* 12)
    let v_fixed: Int32 = (v_arrayidx12) &+ (8)
    let v_value41: Int32 = load(v_fixed, Int32.self)
    let v_noisewindowfixed: Int32 = (v_value14) &+ (128)
    store(v_noisewindowfixed, Int32(v_value41))
    v_j_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_j_0 < 3
        if v_cmp {
            v_i_0 = 0
            loop2: while true {
                let v_cmp15: Bool = v_i_0 < 17
                if v_cmp15 {
                    let v_arrayidx18: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_conv) &* 204)
                    let v_data: Int32 = (v_arrayidx18)
                    let v_arrayidx19: Int32 = (v_data) &+ (Int32(truncatingIfNeeded: v_j_0) &* 68)
                    let v_arrayidx20: Int32 = (v_arrayidx19) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value63: Int32 = load(v_arrayidx20, Int32.self)
                    let v_conv21: Double = Double(v_value63)
                    let v_sub22: Double = Double(bitPattern: 4607182418800017408) - v_sub
                    let v_mul23: Double = v_conv21 * v_sub22
                    let v_add24: Int32 = v_conv &+ 1
                    let v_arrayidx25: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_add24) &* 204)
                    let v_data26: Int32 = (v_arrayidx25)
                    let v_arrayidx27: Int32 = (v_data26) &+ (Int32(truncatingIfNeeded: v_j_0) &* 68)
                    let v_arrayidx28: Int32 = (v_arrayidx27) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value72: Int32 = load(v_arrayidx28, Int32.self)
                    let v_conv29: Double = Double(v_value72)
                    let v_mul30: Double = v_conv29 * v_sub
                    let v_add31: Double = v_mul23 + v_mul30
                    let v_conv32: Float = Float(v_add31)
                    let v_noiseoff: Int32 = (v_value14) &+ (132)
                    let v_arrayidx33: Int32 = (v_noiseoff) &+ (Int32(truncatingIfNeeded: v_j_0) &* 68)
                    let v_arrayidx34: Int32 = (v_arrayidx33) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx34, Float(v_conv32))
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop2
                } else {
                    break loop2
                }
            }
            v_inc36 = v_j_0 &+ 1
            v_j_0 = v_inc36
            continue loop1
        } else {
            v_j_1 = 0
            break loop1
        }
    }
    loop5: while true {
        let v_cmp39: Bool = v_j_1 < 3
        if v_cmp39 {
            let v_noiseoff42: Int32 = (v_value14) &+ (132)
            let v_arrayidx43: Int32 = (v_noiseoff42) &+ (Int32(truncatingIfNeeded: v_j_1) &* 68)
            let v_arrayidx44: Int32 = (v_arrayidx43)
            let v_value93: Float = load(v_arrayidx44, Float.self)
            v_add45 = v_value93 + Float(bitPattern: 1086324736)
            v_i_1 = 0
            loop7: while true {
                let v_cmp47: Bool = v_i_1 < 17
                if v_cmp47 {
                    let v_noiseoff50: Int32 = (v_value14) &+ (132)
                    let v_arrayidx51: Int32 = (v_noiseoff50) &+ (Int32(truncatingIfNeeded: v_j_1) &* 68)
                    let v_arrayidx52: Int32 = (v_arrayidx51) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value106: Float = load(v_arrayidx52, Float.self)
                    let v_conv53: Double = Double(v_value106)
                    let v_add54: Double = v_conv53 + v_userbias
                    let v_conv55: Float = Float(v_add54)
                    store(v_arrayidx52, Float(v_conv55))
                    let v_noiseoff56: Int32 = (v_value14) &+ (132)
                    let v_arrayidx57: Int32 = (v_noiseoff56) &+ (Int32(truncatingIfNeeded: v_j_1) &* 68)
                    let v_arrayidx58: Int32 = (v_arrayidx57) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value114: Float = load(v_arrayidx58, Float.self)
                    let v_cmp59: Bool = v_value114 < v_add45
                    if v_cmp59 {
                        let v_noiseoff61: Int32 = (v_value14) &+ (132)
                        let v_arrayidx62: Int32 = (v_noiseoff61) &+ (Int32(truncatingIfNeeded: v_j_1) &* 68)
                        let v_arrayidx63: Int32 = (v_arrayidx62) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                        store(v_arrayidx63, Float(v_add45))
                    } else {
                    }
                    v_inc65 = v_i_1 &+ 1
                    v_i_1 = v_inc65
                    continue loop7
                } else {
                    break loop7
                }
            }
            v_inc68 = v_j_1 &+ 1
            v_j_1 = v_inc68
            continue loop5
        } else {
            break loop5
        }
    }
    return
}

@_spi(Port) public func watch_vorbis_encode_peak_setup(_ v_vi: Int32, _ v_s: Double, _ v_block: Int32, _ v_suppress: Int32) -> Void {
    let v_conv: Int32 = truncateInteger(v_s, Int32.self)
    let v_conv1: Double = Double(v_conv)
    let v_sub: Double = v_s - v_conv1
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value8: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_param: Int32 = (v_value8) &+ (2852)
    let v_arrayidx: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    let v_value11: Int32 = load(v_arrayidx, Int32.self)
    let v_arrayidx2: Int32 = (v_suppress) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
    let v_value13: Int32 = load(v_arrayidx2, Int32.self)
    let v_conv3: Double = Double(v_value13)
    let v_sub4: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul: Double = v_conv3 * v_sub4
    let v_add: Int32 = v_conv &+ 1
    let v_arrayidx5: Int32 = (v_suppress) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
    let v_value19: Int32 = load(v_arrayidx5, Int32.self)
    let v_conv6: Double = Double(v_value19)
    let v_mul7: Double = v_conv6 * v_sub
    let v_add8: Double = v_mul + v_mul7
    let v_conv9: Float = Float(v_add8)
    let v_tone_abs_limit: Int32 = (v_value11) &+ (32)
    store(v_tone_abs_limit, Float(v_conv9))
    return
}

@_spi(Port) public func watch_vorbis_encode_psyset_setup(_ v_vi: Int32, _ v_s: Double, _ v_nn_start: Int32, _ v_nn_partition: Int32, _ v_nn_thresh: Int32, _ v_block: Int32) -> Void {
    var v_call: Int32 = 0
    var v_conv: Int32 = 0
    var v_hi1: Int32 = 0
    var v_p_0: Int32 = 0
    var v_value10: Int32 = 0
    var v_value7: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value7 = load(v_codec_setup, Int32.self)
    let v_psy_param: Int32 = (v_value7) &+ (2852)
    let v_arrayidx: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    v_value10 = load(v_arrayidx, Int32.self)
    v_hi1 = (v_value7) &+ (3392)
    v_conv = truncateInteger(v_s, Int32.self)
    let v_psys: Int32 = (v_value7) &+ (28)
    let v_value14: Int32 = load(v_psys, Int32.self)
    let v_cmp: Bool = v_block >= v_value14
    if v_cmp {
        let v_add: Int32 = v_block &+ 1
        let v_psys3: Int32 = (v_value7) &+ (28)
        store(v_psys3, Int32(v_add))
    } else {
    }
    let v_tobool: Bool = v_value10 != 0
    if v_tobool {
        v_p_0 = v_value10
    } else {
        v_call = watch_calloc(1, 520)
        let v_psy_param5: Int32 = (v_value7) &+ (2852)
        let v_arrayidx6: Int32 = (v_psy_param5) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
        store(v_arrayidx6, Int32(v_call))
        v_p_0 = v_call
    }
    watch_llvm_memcpy_p0_p0_i32(v_p_0, watchTableBase + 25720, 520, false)
    let v_shr: Int32 = v_block >> 1
    let v_blockflag: Int32 = (v_p_0)
    store(v_blockflag, Int32(v_shr))
    let v_noise_normalize_p: Int32 = (v_hi1) &+ (68)
    let v_value41: Int32 = load(v_noise_normalize_p, Int32.self)
    let v_tobool8: Bool = v_value41 != 0
    if v_tobool8 {
        let v_normal_p: Int32 = (v_p_0) &+ (500)
        store(v_normal_p, Int32(1))
        let v_arrayidx10: Int32 = (v_nn_start) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
        let v_value49: Int32 = load(v_arrayidx10, Int32.self)
        let v_normal_start: Int32 = (v_p_0) &+ (504)
        store(v_normal_start, Int32(v_value49))
        let v_arrayidx11: Int32 = (v_nn_partition) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
        let v_value53: Int32 = load(v_arrayidx11, Int32.self)
        let v_normal_partition: Int32 = (v_p_0) &+ (508)
        store(v_normal_partition, Int32(v_value53))
        let v_arrayidx12: Int32 = (v_nn_thresh) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
        let v_value57: Double = load(v_arrayidx12, Double.self)
        let v_normal_thresh: Int32 = (v_p_0) &+ (512)
        store(v_normal_thresh, Double(v_value57))
    } else {
    }
    return
}

@_spi(Port) public func watch_vorbis_encode_residue_setup(_ v_vi: Int32, _ v_number: Int32, _ v_block: Int32, _ v_res: Int32) -> Void {
    var v_booklist_0: Int32 = 0
    var v_booklist_1: Int32 = 0
    var v_booklist_2: Int32 = 0
    var v_booklist_3: Int32 = 0
    var v_booklist_4: Int32 = 0
    var v_booklist_5: Int32 = 0
    var v_call: Int32 = 0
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
    var v_inc106: Int32 = 0
    var v_inc116: Int32 = 0
    var v_inc119: Int32 = 0
    var v_inc17: Int32 = 0
    var v_inc188: Int32 = 0
    var v_inc192: Int32 = 0
    var v_inc195: Int32 = 0
    var v_inc42: Int32 = 0
    var v_inc52: Int32 = 0
    var v_inc55: Int32 = 0
    var v_inc75: Int32 = 0
    var v_inc78: Int32 = 0
    var v_j_0: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_k_3: Int32 = 0
    var v_k157_0: Int32 = 0
    var v_mul139: Double = 0
    var v_mul145: Double = 0
    var v_shr: Int32 = 0
    var v_spec_select144: Int32 = 0
    var v_value315: Int32 = 0
    var v_value5: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value5 = load(v_codec_setup, Int32.self)
    v_call = watch_malloc(2840)
    let v_residue_param: Int32 = (v_value5) &+ (1568)
    let v_arrayidx: Int32 = (v_residue_param) &+ (Int32(truncatingIfNeeded: v_number) &* 4)
    store(v_arrayidx, Int32(v_call))
    let v_res1: Int32 = (v_res) &+ (12)
    let v_value12: Int32 = load(v_res1, Int32.self)
    watch_llvm_memcpy_p0_p0_i32(v_call, v_value12, 2840, false)
    let v_residues: Int32 = (v_value5) &+ (20)
    let v_value16: Int32 = load(v_residues, Int32.self)
    let v_cmp: Bool = v_value16 <= v_number
    if v_cmp {
        let v_add: Int32 = v_number &+ 1
        let v_residues2: Int32 = (v_value5) &+ (20)
        store(v_residues2, Int32(v_add))
    } else {
    }
    let v_grouping: Int32 = (v_res) &+ (8)
    let v_value27: Int32 = load(v_grouping, Int32.self)
    let v_grouping3: Int32 = (v_call) &+ (8)
    store(v_grouping3, Int32(v_value27))
    let v_res_type: Int32 = (v_res)
    let v_value31: Int32 = load(v_res_type, Int32.self)
    let v_residue_type: Int32 = (v_value5) &+ (1312)
    let v_arrayidx4: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_number) &* 4)
    store(v_arrayidx4, Int32(v_value31))
    let v_hi: Int32 = (v_value5) &+ (3392)
    let v_managed: Int32 = (v_hi) &+ (28)
    let v_value37: Int32 = load(v_managed, Int32.self)
    let v_tobool: Bool = v_value37 != 0
    if v_tobool {
        v_i_0 = 0
        loop3: while true {
            let v_partitions: Int32 = (v_call) &+ (12)
            let v_value46: Int32 = load(v_partitions, Int32.self)
            let v_cmp6: Bool = v_i_0 < v_value46
            if v_cmp6 {
                v_k_0 = 0
                loop4: while true {
                    let v_cmp8: Bool = v_k_0 < 4
                    if v_cmp8 {
                        let v_books_base_managed: Int32 = (v_res) &+ (28)
                        let v_value58: Int32 = load(v_books_base_managed, Int32.self)
                        let v_books: Int32 = (v_value58)
                        let v_arrayidx10: Int32 = (v_books) &+ (Int32(truncatingIfNeeded: v_i_0) &* 16)
                        let v_arrayidx11: Int32 = (v_arrayidx10) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                        let v_value62: Int32 = load(v_arrayidx11, Int32.self)
                        let v_tobool12: Bool = v_value62 != 0
                        if v_tobool12 {
                            let v_shl: Int32 = 1 << v_k_0
                            let v_secondstages: Int32 = (v_call) &+ (24)
                            let v_arrayidx14: Int32 = (v_secondstages) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                            let v_value69: Int32 = load(v_arrayidx14, Int32.self)
                            let v_or: Int32 = v_value69 | v_shl
                            store(v_arrayidx14, Int32(v_or))
                        } else {
                        }
                        v_inc = v_k_0 &+ 1
                        v_k_0 = v_inc
                        continue loop4
                    } else {
                        break loop4
                    }
                }
                v_inc17 = v_i_0 &+ 1
                v_i_0 = v_inc17
                continue loop3
            } else {
                break loop3
            }
        }
        let v_book_aux_managed: Int32 = (v_res) &+ (20)
        let v_value76: Int32 = load(v_book_aux_managed, Int32.self)
        let v_call19: Int32 = watch_book_dup_or_new(v_value5, v_value76)
        let v_groupbook: Int32 = (v_call) &+ (20)
        store(v_groupbook, Int32(v_call19))
        let v_book_aux_managed20: Int32 = (v_res) &+ (20)
        let v_value82: Int32 = load(v_book_aux_managed20, Int32.self)
        let v_book_param: Int32 = (v_value5) &+ (1824)
        let v_groupbook21: Int32 = (v_call) &+ (20)
        let v_value85: Int32 = load(v_groupbook21, Int32.self)
        let v_arrayidx22: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_value85) &* 4)
        store(v_arrayidx22, Int32(v_value82))
        (v_booklist_0, v_i_1) = (0, 0)
        loop10: while true {
            let v_partitions24: Int32 = (v_call) &+ (12)
            let v_value96: Int32 = load(v_partitions24, Int32.self)
            let v_cmp25: Bool = v_i_1 < v_value96
            if v_cmp25 {
                (v_k_1, v_booklist_1) = (0, v_booklist_0)
                loop11: while true {
                    let v_cmp28: Bool = v_k_1 < 4
                    if v_cmp28 {
                        let v_books_base_managed30: Int32 = (v_res) &+ (28)
                        let v_value109: Int32 = load(v_books_base_managed30, Int32.self)
                        let v_books31: Int32 = (v_value109)
                        let v_arrayidx32: Int32 = (v_books31) &+ (Int32(truncatingIfNeeded: v_i_1) &* 16)
                        let v_arrayidx33: Int32 = (v_arrayidx32) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
                        let v_value113: Int32 = load(v_arrayidx33, Int32.self)
                        let v_tobool34: Bool = v_value113 != 0
                        if v_tobool34 {
                            let v_books_base_managed36: Int32 = (v_res) &+ (28)
                            let v_value118: Int32 = load(v_books_base_managed36, Int32.self)
                            let v_books37: Int32 = (v_value118)
                            let v_arrayidx38: Int32 = (v_books37) &+ (Int32(truncatingIfNeeded: v_i_1) &* 16)
                            let v_arrayidx39: Int32 = (v_arrayidx38) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
                            let v_value122: Int32 = load(v_arrayidx39, Int32.self)
                            let v_call40: Int32 = watch_book_dup_or_new(v_value5, v_value122)
                            let v_booklist41: Int32 = (v_call) &+ (280)
                            v_inc42 = v_booklist_1 &+ 1
                            let v_arrayidx43: Int32 = (v_booklist41) &+ (Int32(truncatingIfNeeded: v_booklist_1) &* 4)
                            store(v_arrayidx43, Int32(v_call40))
                            let v_books_base_managed44: Int32 = (v_res) &+ (28)
                            let v_value129: Int32 = load(v_books_base_managed44, Int32.self)
                            let v_books45: Int32 = (v_value129)
                            let v_arrayidx46: Int32 = (v_books45) &+ (Int32(truncatingIfNeeded: v_i_1) &* 16)
                            let v_arrayidx47: Int32 = (v_arrayidx46) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
                            let v_value133: Int32 = load(v_arrayidx47, Int32.self)
                            let v_book_param48: Int32 = (v_value5) &+ (1824)
                            let v_arrayidx49: Int32 = (v_book_param48) &+ (Int32(truncatingIfNeeded: v_call40) &* 4)
                            store(v_arrayidx49, Int32(v_value133))
                            v_booklist_2 = v_inc42
                        } else {
                            v_booklist_2 = v_booklist_1
                        }
                        v_inc52 = v_k_1 &+ 1
                        (v_k_1, v_booklist_1) = (v_inc52, v_booklist_2)
                        continue loop11
                    } else {
                        break loop11
                    }
                }
                v_inc55 = v_i_1 &+ 1
                (v_booklist_0, v_i_1) = (v_booklist_1, v_inc55)
                continue loop10
            } else {
                break loop10
            }
        }
    } else {
        v_i_2 = 0
        loop16: while true {
            let v_partitions58: Int32 = (v_call) &+ (12)
            let v_value144: Int32 = load(v_partitions58, Int32.self)
            let v_cmp59: Bool = v_i_2 < v_value144
            if v_cmp59 {
                v_k_2 = 0
                loop17: while true {
                    let v_cmp62: Bool = v_k_2 < 4
                    if v_cmp62 {
                        let v_books_base: Int32 = (v_res) &+ (24)
                        let v_value156: Int32 = load(v_books_base, Int32.self)
                        let v_books64: Int32 = (v_value156)
                        let v_arrayidx65: Int32 = (v_books64) &+ (Int32(truncatingIfNeeded: v_i_2) &* 16)
                        let v_arrayidx66: Int32 = (v_arrayidx65) &+ (Int32(truncatingIfNeeded: v_k_2) &* 4)
                        let v_value160: Int32 = load(v_arrayidx66, Int32.self)
                        let v_tobool67: Bool = v_value160 != 0
                        if v_tobool67 {
                            let v_shl69: Int32 = 1 << v_k_2
                            let v_secondstages70: Int32 = (v_call) &+ (24)
                            let v_arrayidx71: Int32 = (v_secondstages70) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                            let v_value167: Int32 = load(v_arrayidx71, Int32.self)
                            let v_or72: Int32 = v_value167 | v_shl69
                            store(v_arrayidx71, Int32(v_or72))
                        } else {
                        }
                        v_inc75 = v_k_2 &+ 1
                        v_k_2 = v_inc75
                        continue loop17
                    } else {
                        break loop17
                    }
                }
                v_inc78 = v_i_2 &+ 1
                v_i_2 = v_inc78
                continue loop16
            } else {
                break loop16
            }
        }
        let v_book_aux: Int32 = (v_res) &+ (16)
        let v_value174: Int32 = load(v_book_aux, Int32.self)
        let v_call80: Int32 = watch_book_dup_or_new(v_value5, v_value174)
        let v_groupbook81: Int32 = (v_call) &+ (20)
        store(v_groupbook81, Int32(v_call80))
        let v_book_aux82: Int32 = (v_res) &+ (16)
        let v_value179: Int32 = load(v_book_aux82, Int32.self)
        let v_book_param83: Int32 = (v_value5) &+ (1824)
        let v_groupbook84: Int32 = (v_call) &+ (20)
        let v_value182: Int32 = load(v_groupbook84, Int32.self)
        let v_arrayidx85: Int32 = (v_book_param83) &+ (Int32(truncatingIfNeeded: v_value182) &* 4)
        store(v_arrayidx85, Int32(v_value179))
        (v_booklist_3, v_i_3) = (0, 0)
        loop23: while true {
            let v_partitions87: Int32 = (v_call) &+ (12)
            let v_value193: Int32 = load(v_partitions87, Int32.self)
            let v_cmp88: Bool = v_i_3 < v_value193
            if v_cmp88 {
                (v_k_3, v_booklist_4) = (0, v_booklist_3)
                loop24: while true {
                    let v_cmp91: Bool = v_k_3 < 4
                    if v_cmp91 {
                        let v_books_base93: Int32 = (v_res) &+ (24)
                        let v_value205: Int32 = load(v_books_base93, Int32.self)
                        let v_books94: Int32 = (v_value205)
                        let v_arrayidx95: Int32 = (v_books94) &+ (Int32(truncatingIfNeeded: v_i_3) &* 16)
                        let v_arrayidx96: Int32 = (v_arrayidx95) &+ (Int32(truncatingIfNeeded: v_k_3) &* 4)
                        let v_value209: Int32 = load(v_arrayidx96, Int32.self)
                        let v_tobool97: Bool = v_value209 != 0
                        if v_tobool97 {
                            let v_books_base100: Int32 = (v_res) &+ (24)
                            let v_value214: Int32 = load(v_books_base100, Int32.self)
                            let v_books101: Int32 = (v_value214)
                            let v_arrayidx102: Int32 = (v_books101) &+ (Int32(truncatingIfNeeded: v_i_3) &* 16)
                            let v_arrayidx103: Int32 = (v_arrayidx102) &+ (Int32(truncatingIfNeeded: v_k_3) &* 4)
                            let v_value218: Int32 = load(v_arrayidx103, Int32.self)
                            let v_call104: Int32 = watch_book_dup_or_new(v_value5, v_value218)
                            let v_booklist105: Int32 = (v_call) &+ (280)
                            v_inc106 = v_booklist_4 &+ 1
                            let v_arrayidx107: Int32 = (v_booklist105) &+ (Int32(truncatingIfNeeded: v_booklist_4) &* 4)
                            store(v_arrayidx107, Int32(v_call104))
                            let v_books_base108: Int32 = (v_res) &+ (24)
                            let v_value225: Int32 = load(v_books_base108, Int32.self)
                            let v_books109: Int32 = (v_value225)
                            let v_arrayidx110: Int32 = (v_books109) &+ (Int32(truncatingIfNeeded: v_i_3) &* 16)
                            let v_arrayidx111: Int32 = (v_arrayidx110) &+ (Int32(truncatingIfNeeded: v_k_3) &* 4)
                            let v_value229: Int32 = load(v_arrayidx111, Int32.self)
                            let v_book_param112: Int32 = (v_value5) &+ (1824)
                            let v_arrayidx113: Int32 = (v_book_param112) &+ (Int32(truncatingIfNeeded: v_call104) &* 4)
                            store(v_arrayidx113, Int32(v_value229))
                            v_booklist_5 = v_inc106
                        } else {
                            v_booklist_5 = v_booklist_4
                        }
                        v_inc116 = v_k_3 &+ 1
                        (v_k_3, v_booklist_4) = (v_inc116, v_booklist_5)
                        continue loop24
                    } else {
                        break loop24
                    }
                }
                v_inc119 = v_i_3 &+ 1
                (v_booklist_3, v_i_3) = (v_booklist_4, v_inc119)
                continue loop23
            } else {
                break loop23
            }
        }
    }
    let v_hi122: Int32 = (v_value5) &+ (3392)
    let v_lowpass_kHz: Int32 = (v_hi122) &+ (88)
    let v_value238: Double = load(v_lowpass_kHz, Double.self)
    let v_mul: Double = v_value238 * Double(bitPattern: 4652007308841189376)
    let v_floor_param: Int32 = (v_value5) &+ (1056)
    let v_arrayidx123: Int32 = (v_floor_param) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    let v_value242: Int32 = load(v_arrayidx123, Int32.self)
    let v_rate: Int32 = (v_vi) &+ (8)
    let v_value244: Int32 = load(v_rate, Int32.self)
    let v_conv: Double = Double(v_value244)
    v_div = v_conv / Double(bitPattern: 4611686018427387904)
    let v_blocksizes: Int32 = (v_value5)
    let v_arrayidx124: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    let v_value249: Int32 = load(v_arrayidx124, Int32.self)
    v_shr = v_value249 >> 1
    let v_cmp125: Bool = v_mul > v_div
    v_freq_0 = v_cmp125 ? v_div : v_mul
    let v_div129: Double = v_freq_0 / v_div
    let v_conv130: Double = Double(v_shr)
    let v_mul131: Double = v_div129 * v_conv130
    let v_conv132: Int32 = truncateInteger(v_mul131, Int32.self)
    let v_n: Int32 = (v_value242) &+ (1116)
    store(v_n, Int32(v_conv132))
    let v_limit_type: Int32 = (v_res) &+ (4)
    let v_value260: Int32 = load(v_limit_type, Int32.self)
    switch v_value260 {
    case 1:
        let v_hi133: Int32 = (v_value5) &+ (3392)
        let v_managed134: Int32 = (v_hi133) &+ (28)
        let v_value267: Int32 = load(v_managed134, Int32.self)
        let v_tobool135: Bool = v_value267 != 0
        if v_tobool135 {
            let v_psy_g_param: Int32 = (v_value5) &+ (2868)
            let v_coupling_pkHz: Int32 = (v_psy_g_param) &+ (72)
            let v_arrayidx137: Int32 = (v_coupling_pkHz) &+ (56)
            let v_value275: Int32 = load(v_arrayidx137, Int32.self)
            let v_conv138: Double = Double(v_value275)
            v_mul139 = v_conv138 * Double(bitPattern: 4652007308841189376)
            v_freq_1 = v_mul139
        } else {
            let v_psy_g_param141: Int32 = (v_value5) &+ (2868)
            let v_coupling_pkHz142: Int32 = (v_psy_g_param141) &+ (72)
            let v_arrayidx143: Int32 = (v_coupling_pkHz142) &+ (28)
            let v_value283: Int32 = load(v_arrayidx143, Int32.self)
            let v_conv144: Double = Double(v_value283)
            v_mul145 = v_conv144 * Double(bitPattern: 4652007308841189376)
            v_freq_1 = v_mul145
        }
        let v_cmp147: Bool = v_freq_1 > v_div
        v_freq_2 = v_cmp147 ? v_div : v_freq_1
        v_freq_3 = v_freq_2
    case 2:
        v_freq_3 = Double(bitPattern: 4643000109586448384)
    default:
        v_freq_3 = v_freq_0
    }
    let v_residue_type152: Int32 = (v_value5) &+ (1312)
    let v_arrayidx153: Int32 = (v_residue_type152) &+ (Int32(truncatingIfNeeded: v_number) &* 4)
    let v_value295: Int32 = load(v_arrayidx153, Int32.self)
    let v_cmp154: Bool = v_value295 == 2
    if v_cmp154 {
        (v_ch_0, v_i_4) = (0, 0)
        loop36: while true {
            let v_maps: Int32 = (v_value5) &+ (12)
            let v_value306: Int32 = load(v_maps, Int32.self)
            let v_cmp159: Bool = v_i_4 < v_value306
            let v_cmp161: Bool = v_ch_0 == 0
            let v_spec_select: Bool = v_cmp159 ? v_cmp161 : false
            if v_spec_select {
                let v_map_param: Int32 = (v_value5) &+ (544)
                let v_arrayidx164: Int32 = (v_map_param) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
                v_value315 = load(v_arrayidx164, Int32.self)
                (v_j_0, v_ch_1) = (0, v_ch_0)
                loop38: while true {
                    let v_submaps: Int32 = (v_value315)
                    let v_value323: Int32 = load(v_submaps, Int32.self)
                    let v_cmp166: Bool = v_j_0 < v_value323
                    let v_cmp169: Bool = v_ch_1 == 0
                    let v_spec_select143: Bool = v_cmp166 ? v_cmp169 : false
                    if v_spec_select143 {
                        let v_residuesubmap: Int32 = (v_value315) &+ (1092)
                        let v_arrayidx173: Int32 = (v_residuesubmap) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                        let v_value331: Int32 = load(v_arrayidx173, Int32.self)
                        let v_cmp174: Bool = v_value331 == v_number
                        if v_cmp174 {
                            (v_k157_0, v_ch_2) = (0, v_ch_1)
                            loop40: while true {
                                let v_channels: Int32 = (v_vi) &+ (4)
                                let v_value341: Int32 = load(v_channels, Int32.self)
                                let v_cmp178: Bool = v_k157_0 < v_value341
                                if v_cmp178 {
                                    let v_chmuxlist: Int32 = (v_value315) &+ (4)
                                    let v_arrayidx181: Int32 = (v_chmuxlist) &+ (Int32(truncatingIfNeeded: v_k157_0) &* 4)
                                    let v_value346: Int32 = load(v_arrayidx181, Int32.self)
                                    let v_cmp182: Bool = v_value346 == v_j_0
                                    let v_inc185: Int32 = v_ch_2 &+ 1
                                    v_spec_select144 = v_cmp182 ? v_inc185 : v_ch_2
                                    v_inc188 = v_k157_0 &+ 1
                                    (v_k157_0, v_ch_2) = (v_inc188, v_spec_select144)
                                    continue loop40
                                } else {
                                    v_ch_4 = v_ch_2
                                    break loop40
                                }
                            }
                        } else {
                            v_ch_4 = v_ch_1
                        }
                        v_inc192 = v_j_0 &+ 1
                        (v_j_0, v_ch_1) = (v_inc192, v_ch_4)
                        continue loop38
                    } else {
                        break loop38
                    }
                }
                v_inc195 = v_i_4 &+ 1
                (v_ch_0, v_i_4) = (v_ch_1, v_inc195)
                continue loop36
            } else {
                break loop36
            }
        }
        let v_div197: Double = v_freq_3 / v_div
        let v_conv198: Double = Double(v_shr)
        let v_mul199: Double = v_div197 * v_conv198
        let v_conv200: Double = Double(v_ch_0)
        let v_mul201: Double = v_mul199 * v_conv200
        let v_grouping202: Int32 = (v_call) &+ (8)
        let v_value358: Int32 = load(v_grouping202, Int32.self)
        let v_conv203: Double = Double(v_value358)
        let v_div204: Double = v_mul201 / v_conv203
        let v_add205: Double = v_div204 + Double(bitPattern: 4606281698874543309)
        let v_conv206: Int32 = truncateInteger(v_add205, Int32.self)
        let v_grouping207: Int32 = (v_call) &+ (8)
        let v_value364: Int32 = load(v_grouping207, Int32.self)
        let v_mul208: Int32 = v_conv206 &* v_value364
        let v_end: Int32 = (v_call) &+ (4)
        store(v_end, Int32(v_mul208))
        let v_end209: Int32 = (v_call) &+ (4)
        let v_value369: Int32 = load(v_end209, Int32.self)
        let v_mul210: Int32 = v_shr &* v_ch_0
        let v_cmp211: Bool = v_value369 > v_mul210
        if v_cmp211 {
            let v_mul214: Int32 = v_shr &* v_ch_0
            let v_grouping215: Int32 = (v_call) &+ (8)
            let v_value377: Int32 = load(v_grouping215, Int32.self)
            let v_div216: Int32 = v_mul214 / v_value377
            let v_grouping217: Int32 = (v_call) &+ (8)
            let v_value380: Int32 = load(v_grouping217, Int32.self)
            let v_mul218: Int32 = v_div216 &* v_value380
            let v_end219: Int32 = (v_call) &+ (4)
            store(v_end219, Int32(v_mul218))
        } else {
        }
    } else {
        let v_div222: Double = v_freq_3 / v_div
        let v_conv223: Double = Double(v_shr)
        let v_mul224: Double = v_div222 * v_conv223
        let v_grouping225: Int32 = (v_call) &+ (8)
        let v_value389: Int32 = load(v_grouping225, Int32.self)
        let v_conv226: Double = Double(v_value389)
        let v_div227: Double = v_mul224 / v_conv226
        let v_add228: Double = v_div227 + Double(bitPattern: 4606281698874543309)
        let v_conv229: Int32 = truncateInteger(v_add228, Int32.self)
        let v_grouping230: Int32 = (v_call) &+ (8)
        let v_value395: Int32 = load(v_grouping230, Int32.self)
        let v_mul231: Int32 = v_conv229 &* v_value395
        let v_end232: Int32 = (v_call) &+ (4)
        store(v_end232, Int32(v_mul231))
        let v_end233: Int32 = (v_call) &+ (4)
        let v_value400: Int32 = load(v_end233, Int32.self)
        let v_cmp234: Bool = v_value400 > v_shr
        if v_cmp234 {
            let v_grouping237: Int32 = (v_call) &+ (8)
            let v_value405: Int32 = load(v_grouping237, Int32.self)
            let v_div238: Int32 = v_shr / v_value405
            let v_grouping239: Int32 = (v_call) &+ (8)
            let v_value408: Int32 = load(v_grouping239, Int32.self)
            let v_mul240: Int32 = v_div238 &* v_value408
            let v_end241: Int32 = (v_call) &+ (4)
            store(v_end241, Int32(v_mul240))
        } else {
        }
    }
    let v_end244: Int32 = (v_call) &+ (4)
    let v_value414: Int32 = load(v_end244, Int32.self)
    let v_cmp245: Bool = v_value414 == 0
    if v_cmp245 {
        let v_grouping248: Int32 = (v_call) &+ (8)
        let v_value420: Int32 = load(v_grouping248, Int32.self)
        let v_end249: Int32 = (v_call) &+ (4)
        store(v_end249, Int32(v_value420))
    } else {
    }
    return
}

@_spi(Port) public func watch_vorbis_encode_setup_init(_ v_vi: Int32) -> Int32 {
    var v_cond: Double = 0
    var v_hi1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_spec_select167: Int32 = 0
    var v_value2: Int32 = 0
    var v_value297: Double = 0
    var v_value299: Int32 = 0
    var v_value301: Int32 = 0
    var v_value303: Int32 = 0
    var v_value309: Double = 0
    var v_value60: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value2 = load(v_codec_setup, Int32.self)
    v_hi1 = (v_value2) &+ (3392)
    let v_cmp: Bool = v_value2 == 0
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_channels: Int32 = (v_vi) &+ (4)
        let v_value10: Int32 = load(v_channels, Int32.self)
        let v_cmp2: Bool = v_value10 < 1
        if v_cmp2 {
            v_retval_0 = -131
        } else {
            let v_channels3: Int32 = (v_vi) &+ (4)
            let v_value15: Int32 = load(v_channels3, Int32.self)
            let v_cmp4: Bool = v_value15 > 255
            if v_cmp4 {
                v_retval_0 = -131
            } else {
                let v_impulse_block_p: Int32 = (v_hi1) &+ (64)
                let v_value20: Int32 = load(v_impulse_block_p, Int32.self)
                let v_tobool: Bool = v_value20 != 0
                v_spec_select = v_tobool ? 0 : 1
                let v_ath_floating_dB: Int32 = (v_hi1) &+ (104)
                let v_value24: Double = load(v_ath_floating_dB, Double.self)
                let v_cmp9: Bool = v_value24 > Double(bitPattern: 13858701953325858816)
                if v_cmp9 {
                    let v_ath_floating_dB11: Int32 = (v_hi1) &+ (104)
                    store(v_ath_floating_dB11, Double(Double(bitPattern: 13858701953325858816)))
                } else {
                }
                let v_ath_floating_dB13: Int32 = (v_hi1) &+ (104)
                let v_value33: Double = load(v_ath_floating_dB13, Double.self)
                let v_cmp14: Bool = v_value33 < Double(bitPattern: 13864612927836782592)
                if v_cmp14 {
                    let v_ath_floating_dB16: Int32 = (v_hi1) &+ (104)
                    store(v_ath_floating_dB16, Double(Double(bitPattern: 13864612927836782592)))
                } else {
                }
                let v_amplitude_track_dBpersec: Int32 = (v_hi1) &+ (120)
                let v_value42: Double = load(v_amplitude_track_dBpersec, Double.self)
                let v_cmp18: Bool = v_value42 > Double(bitPattern: 0)
                if v_cmp18 {
                    let v_amplitude_track_dBpersec20: Int32 = (v_hi1) &+ (120)
                    store(v_amplitude_track_dBpersec20, Double(Double(bitPattern: 0)))
                } else {
                }
                let v_amplitude_track_dBpersec22: Int32 = (v_hi1) &+ (120)
                let v_value51: Double = load(v_amplitude_track_dBpersec22, Double.self)
                let v_cmp23: Bool = v_value51 < Double(bitPattern: 13904980329019473920)
                if v_cmp23 {
                    let v_amplitude_track_dBpersec25: Int32 = (v_hi1) &+ (120)
                    store(v_amplitude_track_dBpersec25, Double(Double(bitPattern: 13904980329019473920)))
                } else {
                }
                let v_setup27: Int32 = (v_hi1) &+ (4)
                v_value60 = load(v_setup27, Int32.self)
                let v_cmp28: Bool = v_value60 == 0
                if v_cmp28 {
                    v_retval_0 = -131
                } else {
                    let v_set_in_stone: Int32 = (v_hi1)
                    store(v_set_in_stone, Int32(1))
                    let v_base_setting: Int32 = (v_hi1) &+ (8)
                    let v_value67: Double = load(v_base_setting, Double.self)
                    let v_blocksize_short: Int32 = (v_value60) &+ (24)
                    let v_value69: Int32 = load(v_blocksize_short, Int32.self)
                    let v_blocksize_long: Int32 = (v_value60) &+ (28)
                    let v_value71: Int32 = load(v_blocksize_long, Int32.self)
                    watch_vorbis_encode_blocksize_setup(v_vi, v_value67, v_value69, v_value71)
                    let v_blocksizes: Int32 = (v_value2)
                    let v_arrayidx: Int32 = (v_blocksizes)
                    let v_value76: Int32 = load(v_arrayidx, Int32.self)
                    let v_blocksizes31: Int32 = (v_value2)
                    let v_arrayidx32: Int32 = (v_blocksizes31) &+ (4)
                    let v_value79: Int32 = load(v_arrayidx32, Int32.self)
                    let v_cmp33: Bool = v_value76 == v_value79
                    v_spec_select167 = v_cmp33 ? 1 : 0
                    v_i_0 = 0
                    loop13: while true {
                        let v_floor_mappings: Int32 = (v_value60) &+ (144)
                        let v_value88: Int32 = load(v_floor_mappings, Int32.self)
                        let v_cmp36: Bool = v_i_0 < v_value88
                        if v_cmp36 {
                            let v_base_setting37: Int32 = (v_hi1) &+ (8)
                            let v_value93: Double = load(v_base_setting37, Double.self)
                            let v_conv: Int32 = truncateInteger(v_value93, Int32.self)
                            let v_floor_books: Int32 = (v_value60) &+ (136)
                            let v_value96: Int32 = load(v_floor_books, Int32.self)
                            let v_floor_params: Int32 = (v_value60) &+ (140)
                            let v_value98: Int32 = load(v_floor_params, Int32.self)
                            let v_floor_mapping_list: Int32 = (v_value60) &+ (148)
                            let v_value100: Int32 = load(v_floor_mapping_list, Int32.self)
                            let v_arrayidx38: Int32 = (v_value100) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                            let v_value102: Int32 = load(v_arrayidx38, Int32.self)
                            watch_vorbis_encode_floor_setup(v_vi, v_conv, v_value96, v_value98, v_value102)
                            v_inc = v_i_0 &+ 1
                            v_i_0 = v_inc
                            continue loop13
                        } else {
                            break loop13
                        }
                    }
                    let v_trigger_setting: Int32 = (v_hi1) &+ (128)
                    let v_value107: Double = load(v_trigger_setting, Double.self)
                    let v_global_params: Int32 = (v_value60) &+ (124)
                    let v_value109: Int32 = load(v_global_params, Int32.self)
                    let v_global_mapping: Int32 = (v_value60) &+ (128)
                    let v_value111: Int32 = load(v_global_mapping, Int32.self)
                    watch_vorbis_encode_global_psych_setup(v_vi, v_value107, v_value109, v_value111)
                    let v_stereo_modes: Int32 = (v_value60) &+ (132)
                    let v_value115: Int32 = load(v_stereo_modes, Int32.self)
                    watch_vorbis_encode_global_stereo(v_vi, v_hi1, v_value115)
                    let v_base_setting39: Int32 = (v_hi1) &+ (8)
                    let v_value119: Double = load(v_base_setting39, Double.self)
                    let v_psy_noise_normal_start: Int32 = (v_value60) &+ (92)
                    let v_arrayidx40: Int32 = (v_psy_noise_normal_start)
                    let v_value122: Int32 = load(v_arrayidx40, Int32.self)
                    let v_psy_noise_normal_partition: Int32 = (v_value60) &+ (100)
                    let v_arrayidx41: Int32 = (v_psy_noise_normal_partition)
                    let v_value125: Int32 = load(v_arrayidx41, Int32.self)
                    let v_psy_noise_normal_thresh: Int32 = (v_value60) &+ (108)
                    let v_value127: Int32 = load(v_psy_noise_normal_thresh, Int32.self)
                    watch_vorbis_encode_psyset_setup(v_vi, v_value119, v_value122, v_value125, v_value127, 0)
                    let v_base_setting42: Int32 = (v_hi1) &+ (8)
                    let v_value131: Double = load(v_base_setting42, Double.self)
                    let v_psy_noise_normal_start43: Int32 = (v_value60) &+ (92)
                    let v_arrayidx44: Int32 = (v_psy_noise_normal_start43)
                    let v_value134: Int32 = load(v_arrayidx44, Int32.self)
                    let v_psy_noise_normal_partition45: Int32 = (v_value60) &+ (100)
                    let v_arrayidx46: Int32 = (v_psy_noise_normal_partition45)
                    let v_value137: Int32 = load(v_arrayidx46, Int32.self)
                    let v_psy_noise_normal_thresh47: Int32 = (v_value60) &+ (108)
                    let v_value139: Int32 = load(v_psy_noise_normal_thresh47, Int32.self)
                    watch_vorbis_encode_psyset_setup(v_vi, v_value131, v_value134, v_value137, v_value139, 1)
                    let v_tobool48: Bool = v_spec_select167 != 0
                    if v_tobool48 {
                    } else {
                        let v_base_setting50: Int32 = (v_hi1) &+ (8)
                        let v_value146: Double = load(v_base_setting50, Double.self)
                        let v_psy_noise_normal_start51: Int32 = (v_value60) &+ (92)
                        let v_arrayidx52: Int32 = (v_psy_noise_normal_start51) &+ (4)
                        let v_value149: Int32 = load(v_arrayidx52, Int32.self)
                        let v_psy_noise_normal_partition53: Int32 = (v_value60) &+ (100)
                        let v_arrayidx54: Int32 = (v_psy_noise_normal_partition53) &+ (4)
                        let v_value152: Int32 = load(v_arrayidx54, Int32.self)
                        let v_psy_noise_normal_thresh55: Int32 = (v_value60) &+ (108)
                        let v_value154: Int32 = load(v_psy_noise_normal_thresh55, Int32.self)
                        watch_vorbis_encode_psyset_setup(v_vi, v_value146, v_value149, v_value152, v_value154, 2)
                        let v_base_setting56: Int32 = (v_hi1) &+ (8)
                        let v_value157: Double = load(v_base_setting56, Double.self)
                        let v_psy_noise_normal_start57: Int32 = (v_value60) &+ (92)
                        let v_arrayidx58: Int32 = (v_psy_noise_normal_start57) &+ (4)
                        let v_value160: Int32 = load(v_arrayidx58, Int32.self)
                        let v_psy_noise_normal_partition59: Int32 = (v_value60) &+ (100)
                        let v_arrayidx60: Int32 = (v_psy_noise_normal_partition59) &+ (4)
                        let v_value163: Int32 = load(v_arrayidx60, Int32.self)
                        let v_psy_noise_normal_thresh61: Int32 = (v_value60) &+ (108)
                        let v_value165: Int32 = load(v_psy_noise_normal_thresh61, Int32.self)
                        watch_vorbis_encode_psyset_setup(v_vi, v_value157, v_value160, v_value163, v_value165, 3)
                    }
                    let v_block: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx63: Int32 = (v_block) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 32)
                    let v_tone_mask_setting: Int32 = (v_arrayidx63)
                    let v_value171: Double = load(v_tone_mask_setting, Double.self)
                    let v_psy_tone_masteratt: Int32 = (v_value60) &+ (32)
                    let v_value173: Int32 = load(v_psy_tone_masteratt, Int32.self)
                    let v_psy_tone_0dB: Int32 = (v_value60) &+ (36)
                    let v_value175: Int32 = load(v_psy_tone_0dB, Int32.self)
                    let v_psy_tone_adj_impulse: Int32 = (v_value60) &+ (44)
                    let v_value177: Int32 = load(v_psy_tone_adj_impulse, Int32.self)
                    watch_vorbis_encode_tonemask_setup(v_vi, v_value171, 0, v_value173, v_value175, v_value177)
                    let v_block64: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx65: Int32 = (v_block64) &+ (32)
                    let v_tone_mask_setting66: Int32 = (v_arrayidx65)
                    let v_value183: Double = load(v_tone_mask_setting66, Double.self)
                    let v_psy_tone_masteratt67: Int32 = (v_value60) &+ (32)
                    let v_value185: Int32 = load(v_psy_tone_masteratt67, Int32.self)
                    let v_psy_tone_0dB68: Int32 = (v_value60) &+ (36)
                    let v_value187: Int32 = load(v_psy_tone_0dB68, Int32.self)
                    let v_psy_tone_adj_other: Int32 = (v_value60) &+ (52)
                    let v_value189: Int32 = load(v_psy_tone_adj_other, Int32.self)
                    watch_vorbis_encode_tonemask_setup(v_vi, v_value183, 1, v_value185, v_value187, v_value189)
                    let v_tobool69: Bool = v_spec_select167 != 0
                    if v_tobool69 {
                    } else {
                        let v_block71: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx72: Int32 = (v_block71) &+ (64)
                        let v_tone_mask_setting73: Int32 = (v_arrayidx72)
                        let v_value198: Double = load(v_tone_mask_setting73, Double.self)
                        let v_psy_tone_masteratt74: Int32 = (v_value60) &+ (32)
                        let v_value200: Int32 = load(v_psy_tone_masteratt74, Int32.self)
                        let v_psy_tone_0dB75: Int32 = (v_value60) &+ (36)
                        let v_value202: Int32 = load(v_psy_tone_0dB75, Int32.self)
                        let v_psy_tone_adj_other76: Int32 = (v_value60) &+ (52)
                        let v_value204: Int32 = load(v_psy_tone_adj_other76, Int32.self)
                        watch_vorbis_encode_tonemask_setup(v_vi, v_value198, 2, v_value200, v_value202, v_value204)
                        let v_block77: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx78: Int32 = (v_block77) &+ (96)
                        let v_tone_mask_setting79: Int32 = (v_arrayidx78)
                        let v_value209: Double = load(v_tone_mask_setting79, Double.self)
                        let v_psy_tone_masteratt80: Int32 = (v_value60) &+ (32)
                        let v_value211: Int32 = load(v_psy_tone_masteratt80, Int32.self)
                        let v_psy_tone_0dB81: Int32 = (v_value60) &+ (36)
                        let v_value213: Int32 = load(v_psy_tone_0dB81, Int32.self)
                        let v_psy_tone_adj_long: Int32 = (v_value60) &+ (48)
                        let v_value215: Int32 = load(v_psy_tone_adj_long, Int32.self)
                        watch_vorbis_encode_tonemask_setup(v_vi, v_value209, 3, v_value211, v_value213, v_value215)
                    }
                    let v_block83: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx84: Int32 = (v_block83) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 32)
                    let v_noise_compand_setting: Int32 = (v_arrayidx84) &+ (24)
                    let v_value221: Double = load(v_noise_compand_setting, Double.self)
                    let v_psy_noise_compand: Int32 = (v_value60) &+ (80)
                    let v_value223: Int32 = load(v_psy_noise_compand, Int32.self)
                    let v_psy_noise_compand_short_mapping: Int32 = (v_value60) &+ (84)
                    let v_value225: Int32 = load(v_psy_noise_compand_short_mapping, Int32.self)
                    watch_vorbis_encode_compand_setup(v_vi, v_value221, 0, v_value223, v_value225)
                    let v_block85: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx86: Int32 = (v_block85) &+ (32)
                    let v_noise_compand_setting87: Int32 = (v_arrayidx86) &+ (24)
                    let v_value231: Double = load(v_noise_compand_setting87, Double.self)
                    let v_psy_noise_compand88: Int32 = (v_value60) &+ (80)
                    let v_value233: Int32 = load(v_psy_noise_compand88, Int32.self)
                    let v_psy_noise_compand_short_mapping89: Int32 = (v_value60) &+ (84)
                    let v_value235: Int32 = load(v_psy_noise_compand_short_mapping89, Int32.self)
                    watch_vorbis_encode_compand_setup(v_vi, v_value231, 1, v_value233, v_value235)
                    let v_tobool90: Bool = v_spec_select167 != 0
                    if v_tobool90 {
                    } else {
                        let v_block92: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx93: Int32 = (v_block92) &+ (64)
                        let v_noise_compand_setting94: Int32 = (v_arrayidx93) &+ (24)
                        let v_value244: Double = load(v_noise_compand_setting94, Double.self)
                        let v_psy_noise_compand95: Int32 = (v_value60) &+ (80)
                        let v_value246: Int32 = load(v_psy_noise_compand95, Int32.self)
                        let v_psy_noise_compand_long_mapping: Int32 = (v_value60) &+ (88)
                        let v_value248: Int32 = load(v_psy_noise_compand_long_mapping, Int32.self)
                        watch_vorbis_encode_compand_setup(v_vi, v_value244, 2, v_value246, v_value248)
                        let v_block96: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx97: Int32 = (v_block96) &+ (96)
                        let v_noise_compand_setting98: Int32 = (v_arrayidx97) &+ (24)
                        let v_value253: Double = load(v_noise_compand_setting98, Double.self)
                        let v_psy_noise_compand99: Int32 = (v_value60) &+ (80)
                        let v_value255: Int32 = load(v_psy_noise_compand99, Int32.self)
                        let v_psy_noise_compand_long_mapping100: Int32 = (v_value60) &+ (88)
                        let v_value257: Int32 = load(v_psy_noise_compand_long_mapping100, Int32.self)
                        watch_vorbis_encode_compand_setup(v_vi, v_value253, 3, v_value255, v_value257)
                    }
                    let v_block102: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx103: Int32 = (v_block102) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 32)
                    let v_tone_peaklimit_setting: Int32 = (v_arrayidx103) &+ (8)
                    let v_value263: Double = load(v_tone_peaklimit_setting, Double.self)
                    let v_psy_tone_dBsuppress: Int32 = (v_value60) &+ (40)
                    let v_value265: Int32 = load(v_psy_tone_dBsuppress, Int32.self)
                    watch_vorbis_encode_peak_setup(v_vi, v_value263, 0, v_value265)
                    let v_block104: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx105: Int32 = (v_block104) &+ (32)
                    let v_tone_peaklimit_setting106: Int32 = (v_arrayidx105) &+ (8)
                    let v_value271: Double = load(v_tone_peaklimit_setting106, Double.self)
                    let v_psy_tone_dBsuppress107: Int32 = (v_value60) &+ (40)
                    let v_value273: Int32 = load(v_psy_tone_dBsuppress107, Int32.self)
                    watch_vorbis_encode_peak_setup(v_vi, v_value271, 1, v_value273)
                    let v_tobool108: Bool = v_spec_select167 != 0
                    if v_tobool108 {
                    } else {
                        let v_block110: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx111: Int32 = (v_block110) &+ (64)
                        let v_tone_peaklimit_setting112: Int32 = (v_arrayidx111) &+ (8)
                        let v_value282: Double = load(v_tone_peaklimit_setting112, Double.self)
                        let v_psy_tone_dBsuppress113: Int32 = (v_value60) &+ (40)
                        let v_value284: Int32 = load(v_psy_tone_dBsuppress113, Int32.self)
                        watch_vorbis_encode_peak_setup(v_vi, v_value282, 2, v_value284)
                        let v_block114: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx115: Int32 = (v_block114) &+ (96)
                        let v_tone_peaklimit_setting116: Int32 = (v_arrayidx115) &+ (8)
                        let v_value289: Double = load(v_tone_peaklimit_setting116, Double.self)
                        let v_psy_tone_dBsuppress117: Int32 = (v_value60) &+ (40)
                        let v_value291: Int32 = load(v_psy_tone_dBsuppress117, Int32.self)
                        watch_vorbis_encode_peak_setup(v_vi, v_value289, 3, v_value291)
                    }
                    let v_block119: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx120: Int32 = (v_block119) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 32)
                    let v_noise_bias_setting: Int32 = (v_arrayidx120) &+ (16)
                    v_value297 = load(v_noise_bias_setting, Double.self)
                    let v_psy_noise_dBsuppress: Int32 = (v_value60) &+ (76)
                    v_value299 = load(v_psy_noise_dBsuppress, Int32.self)
                    let v_psy_noise_bias_impulse: Int32 = (v_value60) &+ (60)
                    v_value301 = load(v_psy_noise_bias_impulse, Int32.self)
                    let v_psy_noiseguards: Int32 = (v_value60) &+ (56)
                    v_value303 = load(v_psy_noiseguards, Int32.self)
                    let v_cmp121: Bool = v_spec_select == 0
                    if v_cmp121 {
                        let v_impulse_noisetune: Int32 = (v_hi1) &+ (16)
                        v_value309 = load(v_impulse_noisetune, Double.self)
                        v_cond = v_value309
                    } else {
                        v_cond = Double(bitPattern: 0)
                    }
                    watch_vorbis_encode_noisebias_setup(v_vi, v_value297, 0, v_value299, v_value301, v_value303, v_cond)
                    let v_block123: Int32 = (v_hi1) &+ (136)
                    let v_arrayidx124: Int32 = (v_block123) &+ (32)
                    let v_noise_bias_setting125: Int32 = (v_arrayidx124) &+ (16)
                    let v_value317: Double = load(v_noise_bias_setting125, Double.self)
                    let v_psy_noise_dBsuppress126: Int32 = (v_value60) &+ (76)
                    let v_value319: Int32 = load(v_psy_noise_dBsuppress126, Int32.self)
                    let v_psy_noise_bias_padding: Int32 = (v_value60) &+ (64)
                    let v_value321: Int32 = load(v_psy_noise_bias_padding, Int32.self)
                    let v_psy_noiseguards127: Int32 = (v_value60) &+ (56)
                    let v_value323: Int32 = load(v_psy_noiseguards127, Int32.self)
                    watch_vorbis_encode_noisebias_setup(v_vi, v_value317, 1, v_value319, v_value321, v_value323, Double(bitPattern: 0))
                    let v_tobool128: Bool = v_spec_select167 != 0
                    if v_tobool128 {
                    } else {
                        let v_block130: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx131: Int32 = (v_block130) &+ (64)
                        let v_noise_bias_setting132: Int32 = (v_arrayidx131) &+ (16)
                        let v_value332: Double = load(v_noise_bias_setting132, Double.self)
                        let v_psy_noise_dBsuppress133: Int32 = (v_value60) &+ (76)
                        let v_value334: Int32 = load(v_psy_noise_dBsuppress133, Int32.self)
                        let v_psy_noise_bias_trans: Int32 = (v_value60) &+ (68)
                        let v_value336: Int32 = load(v_psy_noise_bias_trans, Int32.self)
                        let v_psy_noiseguards134: Int32 = (v_value60) &+ (56)
                        let v_value338: Int32 = load(v_psy_noiseguards134, Int32.self)
                        watch_vorbis_encode_noisebias_setup(v_vi, v_value332, 2, v_value334, v_value336, v_value338, Double(bitPattern: 0))
                        let v_block135: Int32 = (v_hi1) &+ (136)
                        let v_arrayidx136: Int32 = (v_block135) &+ (96)
                        let v_noise_bias_setting137: Int32 = (v_arrayidx136) &+ (16)
                        let v_value343: Double = load(v_noise_bias_setting137, Double.self)
                        let v_psy_noise_dBsuppress138: Int32 = (v_value60) &+ (76)
                        let v_value345: Int32 = load(v_psy_noise_dBsuppress138, Int32.self)
                        let v_psy_noise_bias_long: Int32 = (v_value60) &+ (72)
                        let v_value347: Int32 = load(v_psy_noise_bias_long, Int32.self)
                        let v_psy_noiseguards139: Int32 = (v_value60) &+ (56)
                        let v_value349: Int32 = load(v_psy_noiseguards139, Int32.self)
                        watch_vorbis_encode_noisebias_setup(v_vi, v_value343, 3, v_value345, v_value347, v_value349, Double(bitPattern: 0))
                    }
                    watch_vorbis_encode_ath_setup(v_vi, 0)
                    watch_vorbis_encode_ath_setup(v_vi, 1)
                    let v_tobool141: Bool = v_spec_select167 != 0
                    if v_tobool141 {
                    } else {
                        watch_vorbis_encode_ath_setup(v_vi, 2)
                        watch_vorbis_encode_ath_setup(v_vi, 3)
                    }
                    let v_base_setting144: Int32 = (v_hi1) &+ (8)
                    let v_value363: Double = load(v_base_setting144, Double.self)
                    let v_maps: Int32 = (v_value60) &+ (152)
                    let v_value365: Int32 = load(v_maps, Int32.self)
                    watch_vorbis_encode_map_n_res_setup(v_vi, v_value363, v_value365)
                    let v_bitrate_av: Int32 = (v_hi1) &+ (36)
                    let v_value369: Int32 = load(v_bitrate_av, Int32.self)
                    let v_cmp145: Bool = v_value369 > 0
                    if v_cmp145 {
                        let v_bitrate_av148: Int32 = (v_hi1) &+ (36)
                        let v_value375: Int32 = load(v_bitrate_av148, Int32.self)
                        let v_bitrate_nominal: Int32 = (v_vi) &+ (16)
                        store(v_bitrate_nominal, Int32(v_value375))
                    } else {
                        let v_call: Double = watch_setting_to_approx_bitrate(v_vi)
                        let v_conv149: Int32 = truncateInteger(v_call, Int32.self)
                        let v_bitrate_nominal150: Int32 = (v_vi) &+ (16)
                        store(v_bitrate_nominal150, Int32(v_conv149))
                    }
                    let v_bitrate_min: Int32 = (v_hi1) &+ (32)
                    let v_value387: Int32 = load(v_bitrate_min, Int32.self)
                    let v_bitrate_lower: Int32 = (v_vi) &+ (20)
                    store(v_bitrate_lower, Int32(v_value387))
                    let v_bitrate_max: Int32 = (v_hi1) &+ (48)
                    let v_value391: Int32 = load(v_bitrate_max, Int32.self)
                    let v_bitrate_upper: Int32 = (v_vi) &+ (12)
                    store(v_bitrate_upper, Int32(v_value391))
                    let v_bitrate_av152: Int32 = (v_hi1) &+ (36)
                    let v_value395: Int32 = load(v_bitrate_av152, Int32.self)
                    let v_tobool153: Bool = v_value395 != 0
                    if v_tobool153 {
                        let v_bitrate_reservoir: Int32 = (v_hi1) &+ (52)
                        let v_value401: Int32 = load(v_bitrate_reservoir, Int32.self)
                        let v_conv155: Double = Double(v_value401)
                        let v_bitrate_av156: Int32 = (v_hi1) &+ (36)
                        let v_value404: Int32 = load(v_bitrate_av156, Int32.self)
                        let v_conv157: Double = Double(v_value404)
                        let v_div: Double = v_conv155 / v_conv157
                        let v_conv158: Int32 = truncateInteger(v_div, Int32.self)
                        let v_bitrate_window: Int32 = (v_vi) &+ (24)
                        store(v_bitrate_window, Int32(v_conv158))
                    } else {
                        let v_bitrate_window160: Int32 = (v_vi) &+ (24)
                        store(v_bitrate_window160, Int32(0))
                    }
                    let v_managed: Int32 = (v_hi1) &+ (28)
                    let v_value416: Int32 = load(v_managed, Int32.self)
                    let v_tobool162: Bool = v_value416 != 0
                    if v_tobool162 {
                        let v_bitrate_av164: Int32 = (v_hi1) &+ (36)
                        let v_value421: Int32 = load(v_bitrate_av164, Int32.self)
                        let v_bi: Int32 = (v_value2) &+ (3360)
                        let v_avg_rate: Int32 = (v_bi)
                        store(v_avg_rate, Int32(v_value421))
                        let v_bitrate_min165: Int32 = (v_hi1) &+ (32)
                        let v_value426: Int32 = load(v_bitrate_min165, Int32.self)
                        let v_bi166: Int32 = (v_value2) &+ (3360)
                        let v_min_rate: Int32 = (v_bi166) &+ (4)
                        store(v_min_rate, Int32(v_value426))
                        let v_bitrate_max167: Int32 = (v_hi1) &+ (48)
                        let v_value431: Int32 = load(v_bitrate_max167, Int32.self)
                        let v_bi168: Int32 = (v_value2) &+ (3360)
                        let v_max_rate: Int32 = (v_bi168) &+ (8)
                        store(v_max_rate, Int32(v_value431))
                        let v_bitrate_reservoir169: Int32 = (v_hi1) &+ (52)
                        let v_value436: Int32 = load(v_bitrate_reservoir169, Int32.self)
                        let v_bi170: Int32 = (v_value2) &+ (3360)
                        let v_reservoir_bits: Int32 = (v_bi170) &+ (12)
                        store(v_reservoir_bits, Int32(v_value436))
                        let v_bitrate_reservoir_bias: Int32 = (v_hi1) &+ (56)
                        let v_value441: Double = load(v_bitrate_reservoir_bias, Double.self)
                        let v_bi171: Int32 = (v_value2) &+ (3360)
                        let v_reservoir_bias: Int32 = (v_bi171) &+ (16)
                        store(v_reservoir_bias, Double(v_value441))
                        let v_bitrate_av_damp: Int32 = (v_hi1) &+ (40)
                        let v_value446: Double = load(v_bitrate_av_damp, Double.self)
                        let v_bi172: Int32 = (v_value2) &+ (3360)
                        let v_slew_damp: Int32 = (v_bi172) &+ (24)
                        store(v_slew_damp, Double(v_value446))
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

@_spi(Port) public func watch_vorbis_encode_setup_managed(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_max_bitrate: Int32, _ v_nominal_bitrate: Int32, _ v_min_bitrate: Int32) -> Int32 {
    var v_conv: Double = 0
    var v_conv15: Int32 = 0
    var v_conv18: Int32 = 0
    var v_hi1: Int32 = 0
    var v_nominal_bitrate_addr_2: Int32 = 0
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
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            let v_value12: Int32 = load(v_codec_setup, Int32.self)
            v_hi1 = (v_value12) &+ (3392)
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
            let v_add: Int32 = v_max_bitrate &+ v_min_bitrate
            let v_conv14: Double = Double(v_add)
            let v_mul: Double = v_conv14 * Double(bitPattern: 4602678819172646912)
            v_conv15 = truncateInteger(v_mul, Int32.self)
            v_nominal_bitrate_addr_2 = v_conv15
            block = 7
            continue
        case 5: // if.else
            let v_conv16: Double = Double(v_max_bitrate)
            let v_mul17: Double = v_conv16 * Double(bitPattern: 4606056518893174784)
            v_conv18 = truncateInteger(v_mul17, Int32.self)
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
            let v_req: Int32 = (v_hi1) &+ (24)
            store(v_req, Float(v_conv29))
            let v_conv30: Double = Double(v_nominal_bitrate_addr_2)
            let v_base_setting: Int32 = (v_hi1) &+ (8)
            let v_call: Int32 = watch_get_setup_template(v_channels, v_rate, v_conv30, 1, v_base_setting)
            let v_setup: Int32 = (v_hi1) &+ (4)
            store(v_setup, Int32(v_call))
            let v_setup31: Int32 = (v_hi1) &+ (4)
            let v_value53: Int32 = load(v_setup31, Int32.self)
            let v_tobool: Bool = v_value53 != 0
            if v_tobool {
                block = 8
                continue
            }
            v_retval_0 = -130
            block = 9
            continue
        case 8: // if.end33
            watch_vorbis_encode_setup_setting(v_vi, v_channels, v_rate)
            let v_coupling_p: Int32 = (v_hi1) &+ (72)
            store(v_coupling_p, Int32(1))
            let v_managed: Int32 = (v_hi1) &+ (28)
            store(v_managed, Int32(1))
            let v_bitrate_min: Int32 = (v_hi1) &+ (32)
            store(v_bitrate_min, Int32(v_min_bitrate))
            let v_bitrate_max: Int32 = (v_hi1) &+ (48)
            store(v_bitrate_max, Int32(v_max_bitrate))
            let v_conv34: Int32 = truncateInteger(v_conv, Int32.self)
            let v_bitrate_av: Int32 = (v_hi1) &+ (36)
            store(v_bitrate_av, Int32(v_conv34))
            let v_bitrate_av_damp: Int32 = (v_hi1) &+ (40)
            store(v_bitrate_av_damp, Double(Double(bitPattern: 4609434218613702656)))
            let v_mul35: Int32 = v_nominal_bitrate_addr_2 &* 2
            let v_bitrate_reservoir: Int32 = (v_hi1) &+ (52)
            store(v_bitrate_reservoir, Int32(v_mul35))
            let v_bitrate_reservoir_bias: Int32 = (v_hi1) &+ (56)
            store(v_bitrate_reservoir_bias, Double(Double(bitPattern: 4591870180066957722)))
            v_retval_0 = 0
            block = 9
            continue
        case 9: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_encode_setup_setting(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32) -> Void {
    var v_conv: Int32 = 0
    var v_hi1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_sub: Double = 0
    var v_value7: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value4: Int32 = load(v_codec_setup, Int32.self)
    v_hi1 = (v_value4) &+ (3392)
    let v_setup2: Int32 = (v_hi1) &+ (4)
    v_value7 = load(v_setup2, Int32.self)
    let v_version: Int32 = (v_vi)
    store(v_version, Int32(0))
    let v_channels3: Int32 = (v_vi) &+ (4)
    store(v_channels3, Int32(v_channels))
    let v_rate4: Int32 = (v_vi) &+ (8)
    store(v_rate4, Int32(v_rate))
    let v_impulse_block_p: Int32 = (v_hi1) &+ (64)
    store(v_impulse_block_p, Int32(1))
    let v_noise_normalize_p: Int32 = (v_hi1) &+ (68)
    store(v_noise_normalize_p, Int32(1))
    let v_base_setting: Int32 = (v_hi1) &+ (8)
    let v_value19: Double = load(v_base_setting, Double.self)
    v_conv = truncateInteger(v_value19, Int32.self)
    let v_base_setting5: Int32 = (v_hi1) &+ (8)
    let v_value22: Double = load(v_base_setting5, Double.self)
    let v_conv6: Double = Double(v_conv)
    v_sub = v_value22 - v_conv6
    let v_base_setting7: Int32 = (v_hi1) &+ (8)
    let v_value26: Double = load(v_base_setting7, Double.self)
    let v_stereo_point_setting: Int32 = (v_hi1) &+ (80)
    store(v_stereo_point_setting, Double(v_value26))
    let v_lowpass_altered: Int32 = (v_hi1) &+ (96)
    let v_value30: Int32 = load(v_lowpass_altered, Int32.self)
    let v_tobool: Bool = v_value30 != 0
    if v_tobool {
    } else {
        let v_psy_lowpass: Int32 = (v_value7) &+ (120)
        let v_value37: Int32 = load(v_psy_lowpass, Int32.self)
        let v_arrayidx: Int32 = (v_value37) &+ (Int32(truncatingIfNeeded: v_conv) &* 8)
        let v_value39: Double = load(v_arrayidx, Double.self)
        let v_sub8: Double = Double(bitPattern: 4607182418800017408) - v_sub
        let v_mul: Double = v_value39 * v_sub8
        let v_psy_lowpass9: Int32 = (v_value7) &+ (120)
        let v_value43: Int32 = load(v_psy_lowpass9, Int32.self)
        let v_add: Int32 = v_conv &+ 1
        let v_arrayidx10: Int32 = (v_value43) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
        let v_value46: Double = load(v_arrayidx10, Double.self)
        let v_mul11: Double = v_value46 * v_sub
        let v_add12: Double = v_mul + v_mul11
        let v_lowpass_kHz: Int32 = (v_hi1) &+ (88)
        store(v_lowpass_kHz, Double(v_add12))
    }
    let v_psy_ath_float: Int32 = (v_value7) &+ (112)
    let v_value53: Int32 = load(v_psy_ath_float, Int32.self)
    let v_arrayidx13: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
    let v_value55: Int32 = load(v_arrayidx13, Int32.self)
    let v_conv14: Double = Double(v_value55)
    let v_sub15: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul16: Double = v_conv14 * v_sub15
    let v_psy_ath_float17: Int32 = (v_value7) &+ (112)
    let v_value60: Int32 = load(v_psy_ath_float17, Int32.self)
    let v_add18: Int32 = v_conv &+ 1
    let v_arrayidx19: Int32 = (v_value60) &+ (Int32(truncatingIfNeeded: v_add18) &* 4)
    let v_value63: Int32 = load(v_arrayidx19, Int32.self)
    let v_conv20: Double = Double(v_value63)
    let v_mul21: Double = v_conv20 * v_sub
    let v_add22: Double = v_mul16 + v_mul21
    let v_ath_floating_dB: Int32 = (v_hi1) &+ (104)
    store(v_ath_floating_dB, Double(v_add22))
    let v_psy_ath_abs: Int32 = (v_value7) &+ (116)
    let v_value70: Int32 = load(v_psy_ath_abs, Int32.self)
    let v_arrayidx23: Int32 = (v_value70) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
    let v_value72: Int32 = load(v_arrayidx23, Int32.self)
    let v_conv24: Double = Double(v_value72)
    let v_sub25: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul26: Double = v_conv24 * v_sub25
    let v_psy_ath_abs27: Int32 = (v_value7) &+ (116)
    let v_value77: Int32 = load(v_psy_ath_abs27, Int32.self)
    let v_add28: Int32 = v_conv &+ 1
    let v_arrayidx29: Int32 = (v_value77) &+ (Int32(truncatingIfNeeded: v_add28) &* 4)
    let v_value80: Int32 = load(v_arrayidx29, Int32.self)
    let v_conv30: Double = Double(v_value80)
    let v_mul31: Double = v_conv30 * v_sub
    let v_add32: Double = v_mul26 + v_mul31
    let v_ath_absolute_dB: Int32 = (v_hi1) &+ (112)
    store(v_ath_absolute_dB, Double(v_add32))
    let v_amplitude_track_dBpersec: Int32 = (v_hi1) &+ (120)
    store(v_amplitude_track_dBpersec, Double(Double(bitPattern: 13841813454723219456)))
    let v_base_setting33: Int32 = (v_hi1) &+ (8)
    let v_value89: Double = load(v_base_setting33, Double.self)
    let v_trigger_setting: Int32 = (v_hi1) &+ (128)
    store(v_trigger_setting, Double(v_value89))
    v_i_0 = 0
    loop3: while true {
        let v_cmp: Bool = v_i_0 < 4
        if v_cmp {
            let v_base_setting35: Int32 = (v_hi1) &+ (8)
            let v_value101: Double = load(v_base_setting35, Double.self)
            let v_block: Int32 = (v_hi1) &+ (136)
            let v_arrayidx36: Int32 = (v_block) &+ (Int32(truncatingIfNeeded: v_i_0) &* 32)
            let v_tone_mask_setting: Int32 = (v_arrayidx36)
            store(v_tone_mask_setting, Double(v_value101))
            let v_base_setting37: Int32 = (v_hi1) &+ (8)
            let v_value107: Double = load(v_base_setting37, Double.self)
            let v_block38: Int32 = (v_hi1) &+ (136)
            let v_arrayidx39: Int32 = (v_block38) &+ (Int32(truncatingIfNeeded: v_i_0) &* 32)
            let v_tone_peaklimit_setting: Int32 = (v_arrayidx39) &+ (8)
            store(v_tone_peaklimit_setting, Double(v_value107))
            let v_base_setting40: Int32 = (v_hi1) &+ (8)
            let v_value113: Double = load(v_base_setting40, Double.self)
            let v_block41: Int32 = (v_hi1) &+ (136)
            let v_arrayidx42: Int32 = (v_block41) &+ (Int32(truncatingIfNeeded: v_i_0) &* 32)
            let v_noise_bias_setting: Int32 = (v_arrayidx42) &+ (16)
            store(v_noise_bias_setting, Double(v_value113))
            let v_base_setting43: Int32 = (v_hi1) &+ (8)
            let v_value119: Double = load(v_base_setting43, Double.self)
            let v_block44: Int32 = (v_hi1) &+ (136)
            let v_arrayidx45: Int32 = (v_block44) &+ (Int32(truncatingIfNeeded: v_i_0) &* 32)
            let v_noise_compand_setting: Int32 = (v_arrayidx45) &+ (24)
            store(v_noise_compand_setting, Double(v_value119))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop3
        } else {
            break loop3
        }
    }
    return
}

@_spi(Port) public func watch_vorbis_encode_setup_vbr(_ v_vi: Int32, _ v_channels: Int32, _ v_rate: Int32, _ v_quality: Float) -> Int32 {
    var v_hi1: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_cmp: Bool = v_rate <= 0
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_codec_setup: Int32 = (v_vi) &+ (28)
        let v_value10: Int32 = load(v_codec_setup, Int32.self)
        v_hi1 = (v_value10) &+ (3392)
        let v_conv: Double = Double(v_quality)
        let v_add: Double = v_conv + Double(bitPattern: 4502148214488346440)
        let v_conv2: Float = Float(v_add)
        let v_conv3: Double = Double(v_conv2)
        let v_cmp4: Bool = v_conv3 >= Double(bitPattern: 4607182418800017408)
        let v_quality_addr_0: Float = v_cmp4 ? Float(bitPattern: 1065351538) : v_conv2
        let v_req: Int32 = (v_hi1) &+ (24)
        store(v_req, Float(v_quality_addr_0))
        let v_conv8: Double = Double(v_quality_addr_0)
        let v_base_setting: Int32 = (v_hi1) &+ (8)
        let v_call: Int32 = watch_get_setup_template(v_channels, v_rate, v_conv8, 0, v_base_setting)
        let v_setup: Int32 = (v_hi1) &+ (4)
        store(v_setup, Int32(v_call))
        let v_setup9: Int32 = (v_hi1) &+ (4)
        let v_value27: Int32 = load(v_setup9, Int32.self)
        let v_tobool: Bool = v_value27 != 0
        if v_tobool {
            watch_vorbis_encode_setup_setting(v_vi, v_channels, v_rate)
            let v_managed: Int32 = (v_hi1) &+ (28)
            store(v_managed, Int32(0))
            let v_coupling_p: Int32 = (v_hi1) &+ (72)
            store(v_coupling_p, Int32(1))
            v_retval_0 = 0
        } else {
            v_retval_0 = -130
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_encode_tonemask_setup(_ v_vi: Int32, _ v_s: Double, _ v_block: Int32, _ v_att: Int32, _ v_max: Int32, _ v_in: Int32) -> Void {
    var v_conv: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_sub: Double = 0
    var v_value13: Int32 = 0
    v_conv = truncateInteger(v_s, Int32.self)
    let v_conv1: Double = Double(v_conv)
    v_sub = v_s - v_conv1
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value10: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_param: Int32 = (v_value10) &+ (2852)
    let v_arrayidx: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_block) &* 4)
    v_value13 = load(v_arrayidx, Int32.self)
    let v_arrayidx2: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_conv) &* 20)
    let v_att3: Int32 = (v_arrayidx2)
    let v_arrayidx4: Int32 = (v_att3)
    let v_value17: Int32 = load(v_arrayidx4, Int32.self)
    let v_conv5: Double = Double(v_value17)
    let v_sub6: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul: Double = v_conv5 * v_sub6
    let v_add: Int32 = v_conv &+ 1
    let v_arrayidx7: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_add) &* 20)
    let v_att8: Int32 = (v_arrayidx7)
    let v_arrayidx9: Int32 = (v_att8)
    let v_value25: Int32 = load(v_arrayidx9, Int32.self)
    let v_conv10: Double = Double(v_value25)
    let v_mul11: Double = v_conv10 * v_sub
    let v_add12: Double = v_mul + v_mul11
    let v_conv13: Float = Float(v_add12)
    let v_tone_masteratt: Int32 = (v_value13) &+ (12)
    let v_arrayidx14: Int32 = (v_tone_masteratt)
    store(v_arrayidx14, Float(v_conv13))
    let v_arrayidx15: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_conv) &* 20)
    let v_att16: Int32 = (v_arrayidx15)
    let v_arrayidx17: Int32 = (v_att16) &+ (4)
    let v_value36: Int32 = load(v_arrayidx17, Int32.self)
    let v_conv18: Double = Double(v_value36)
    let v_sub19: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul20: Double = v_conv18 * v_sub19
    let v_add21: Int32 = v_conv &+ 1
    let v_arrayidx22: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_add21) &* 20)
    let v_att23: Int32 = (v_arrayidx22)
    let v_arrayidx24: Int32 = (v_att23) &+ (4)
    let v_value44: Int32 = load(v_arrayidx24, Int32.self)
    let v_conv25: Double = Double(v_value44)
    let v_mul26: Double = v_conv25 * v_sub
    let v_add27: Double = v_mul20 + v_mul26
    let v_conv28: Float = Float(v_add27)
    let v_tone_masteratt29: Int32 = (v_value13) &+ (12)
    let v_arrayidx30: Int32 = (v_tone_masteratt29) &+ (4)
    store(v_arrayidx30, Float(v_conv28))
    let v_arrayidx31: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_conv) &* 20)
    let v_att32: Int32 = (v_arrayidx31)
    let v_arrayidx33: Int32 = (v_att32) &+ (8)
    let v_value55: Int32 = load(v_arrayidx33, Int32.self)
    let v_conv34: Double = Double(v_value55)
    let v_sub35: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul36: Double = v_conv34 * v_sub35
    let v_add37: Int32 = v_conv &+ 1
    let v_arrayidx38: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_add37) &* 20)
    let v_att39: Int32 = (v_arrayidx38)
    let v_arrayidx40: Int32 = (v_att39) &+ (8)
    let v_value63: Int32 = load(v_arrayidx40, Int32.self)
    let v_conv41: Double = Double(v_value63)
    let v_mul42: Double = v_conv41 * v_sub
    let v_add43: Double = v_mul36 + v_mul42
    let v_conv44: Float = Float(v_add43)
    let v_tone_masteratt45: Int32 = (v_value13) &+ (12)
    let v_arrayidx46: Int32 = (v_tone_masteratt45) &+ (8)
    store(v_arrayidx46, Float(v_conv44))
    let v_arrayidx47: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_conv) &* 20)
    let v_boost: Int32 = (v_arrayidx47) &+ (12)
    let v_value73: Float = load(v_boost, Float.self)
    let v_conv48: Double = Double(v_value73)
    let v_sub49: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul50: Double = v_conv48 * v_sub49
    let v_add51: Int32 = v_conv &+ 1
    let v_arrayidx52: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_add51) &* 20)
    let v_boost53: Int32 = (v_arrayidx52) &+ (12)
    let v_value80: Float = load(v_boost53, Float.self)
    let v_conv54: Double = Double(v_value80)
    let v_mul55: Double = v_conv54 * v_sub
    let v_add56: Double = v_mul50 + v_mul55
    let v_conv57: Float = Float(v_add56)
    let v_tone_centerboost: Int32 = (v_value13) &+ (24)
    store(v_tone_centerboost, Float(v_conv57))
    let v_arrayidx58: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_conv) &* 20)
    let v_decay: Int32 = (v_arrayidx58) &+ (16)
    let v_value89: Float = load(v_decay, Float.self)
    let v_conv59: Double = Double(v_value89)
    let v_sub60: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul61: Double = v_conv59 * v_sub60
    let v_add62: Int32 = v_conv &+ 1
    let v_arrayidx63: Int32 = (v_att) &+ (Int32(truncatingIfNeeded: v_add62) &* 20)
    let v_decay64: Int32 = (v_arrayidx63) &+ (16)
    let v_value96: Float = load(v_decay64, Float.self)
    let v_conv65: Double = Double(v_value96)
    let v_mul66: Double = v_conv65 * v_sub
    let v_add67: Double = v_mul61 + v_mul66
    let v_conv68: Float = Float(v_add67)
    let v_tone_decay: Int32 = (v_value13) &+ (28)
    store(v_tone_decay, Float(v_conv68))
    let v_arrayidx69: Int32 = (v_max) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
    let v_value104: Int32 = load(v_arrayidx69, Int32.self)
    let v_conv70: Double = Double(v_value104)
    let v_sub71: Double = Double(bitPattern: 4607182418800017408) - v_sub
    let v_mul72: Double = v_conv70 * v_sub71
    let v_add73: Int32 = v_conv &+ 1
    let v_arrayidx74: Int32 = (v_max) &+ (Int32(truncatingIfNeeded: v_add73) &* 4)
    let v_value110: Int32 = load(v_arrayidx74, Int32.self)
    let v_conv75: Double = Double(v_value110)
    let v_mul76: Double = v_conv75 * v_sub
    let v_add77: Double = v_mul72 + v_mul76
    let v_conv78: Float = Float(v_add77)
    let v_max_curve_dB: Int32 = (v_value13) &+ (496)
    store(v_max_curve_dB, Float(v_conv78))
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 17
        if v_cmp {
            let v_arrayidx80: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_conv) &* 68)
            let v_block81: Int32 = (v_arrayidx80)
            let v_arrayidx82: Int32 = (v_block81) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value129: Int32 = load(v_arrayidx82, Int32.self)
            let v_conv83: Double = Double(v_value129)
            let v_sub84: Double = Double(bitPattern: 4607182418800017408) - v_sub
            let v_mul85: Double = v_conv83 * v_sub84
            let v_add86: Int32 = v_conv &+ 1
            let v_arrayidx87: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_add86) &* 68)
            let v_block88: Int32 = (v_arrayidx87)
            let v_arrayidx89: Int32 = (v_block88) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value137: Int32 = load(v_arrayidx89, Int32.self)
            let v_conv90: Double = Double(v_value137)
            let v_mul91: Double = v_conv90 * v_sub
            let v_add92: Double = v_mul85 + v_mul91
            let v_conv93: Float = Float(v_add92)
            let v_toneatt: Int32 = (v_value13) &+ (36)
            let v_arrayidx94: Int32 = (v_toneatt) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx94, Float(v_conv93))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

#endif
