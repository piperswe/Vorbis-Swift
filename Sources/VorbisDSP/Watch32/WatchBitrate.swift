// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
@_spi(Port) public func watch_vorbis_bitrate_addblock(_ v_vb: Int32) -> Int32 {
    var v_bi3: Int32 = 0
    var v_bms: Int32 = 0
    var v_choice_0: Int32 = 0
    var v_choice_1: Int32 = 0
    var v_choice_12: Int32 = 0
    var v_choice_3: Int32 = 0
    var v_choice_4: Int32 = 0
    var v_choice_5: Int32 = 0
    var v_choice_8: Int32 = 0
    var v_choice_9: Int32 = 0
    var v_cond: Int32 = 0
    var v_cond14: Int32 = 0
    var v_cond294: Int32 = 0
    var v_cond38: Int32 = 0
    var v_conv: Int32 = 0
    var v_conv106: Int32 = 0
    var v_conv19: Int32 = 0
    var v_dec: Int32 = 0
    var v_dec152: Int32 = 0
    var v_dec202: Int32 = 0
    var v_div: Double = 0
    var v_div171: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc125: Int32 = 0
    var v_minsize_0: Int32 = 0
    var v_mul: Int32 = 0
    var v_mul10: Int32 = 0
    var v_mul110: Int32 = 0
    var v_mul133: Int32 = 0
    var v_mul160: Int32 = 0
    var v_mul185: Int32 = 0
    var v_mul212: Int32 = 0
    var v_mul290: Int32 = 0
    var v_mul34: Int32 = 0
    var v_mul4: Int32 = 0
    var v_mul54: Int32 = 0
    var v_mul79: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_sub200: Int32 = 0
    var v_this_bits_0: Int32 = 0
    var v_this_bits_1: Int32 = 0
    var v_this_bits_10: Int32 = 0
    var v_this_bits_2: Int32 = 0
    var v_this_bits_3: Int32 = 0
    var v_this_bits_5: Int32 = 0
    var v_this_bits_6: Int32 = 0
    var v_this_bits_8: Int32 = 0
    var v_value109: Int32 = 0
    var v_value11: Int32 = 0
    var v_value2: Int32 = 0
    var v_value39: Int32 = 0
    var v_value440: Int32 = 0
    var v_value56: Int32 = 0
    var v_value9: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_internal: Int32 = (v_vb) &+ (104)
            v_value2 = load(v_internal, Int32.self)
            let v_vd1: Int32 = (v_vb) &+ (64)
            let v_value4: Int32 = load(v_vd1, Int32.self)
            let v_backend_state: Int32 = (v_value4) &+ (104)
            let v_value6: Int32 = load(v_backend_state, Int32.self)
            v_bms = (v_value6) &+ (80)
            let v_vi2: Int32 = (v_value4) &+ (4)
            v_value9 = load(v_vi2, Int32.self)
            let v_codec_setup: Int32 = (v_value9) &+ (28)
            v_value11 = load(v_codec_setup, Int32.self)
            v_bi3 = (v_value11) &+ (3360)
            let v_avgfloat: Int32 = (v_bms) &+ (32)
            let v_value14: Double = load(v_avgfloat, Double.self)
            let v_value15: Double = watch_llvm_rint_f64(v_value14)
            v_conv = truncateInteger(v_value15, Int32.self)
            let v_packetblob: Int32 = (v_value2) &+ (12)
            let v_arrayidx: Int32 = (v_packetblob) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
            let v_value20: Int32 = load(v_arrayidx, Int32.self)
            let v_call: Int32 = watch_oggpack_bytes(v_value20)
            v_mul = v_call &* 8
            let v_W: Int32 = (v_vb) &+ (28)
            let v_value25: Int32 = load(v_W, Int32.self)
            let v_tobool: Bool = v_value25 != 0
            if v_tobool {
                block = 1
                continue
            }
            block = 2
            continue
        case 1: // cond.true
            let v_min_bitsper: Int32 = (v_bms) &+ (16)
            let v_value32: Int32 = load(v_min_bitsper, Int32.self)
            let v_short_per_long: Int32 = (v_bms) &+ (24)
            let v_value34: Int32 = load(v_short_per_long, Int32.self)
            v_mul4 = v_value32 &* v_value34
            v_cond = v_mul4
            block = 3
            continue
        case 2: // cond.false
            let v_min_bitsper5: Int32 = (v_bms) &+ (16)
            v_value39 = load(v_min_bitsper5, Int32.self)
            v_cond = v_value39
            block = 3
            continue
        case 3: // cond.end
            let v_W6: Int32 = (v_vb) &+ (28)
            let v_value43: Int32 = load(v_W6, Int32.self)
            let v_tobool7: Bool = v_value43 != 0
            if v_tobool7 {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // cond.true8
            let v_max_bitsper: Int32 = (v_bms) &+ (20)
            let v_value49: Int32 = load(v_max_bitsper, Int32.self)
            let v_short_per_long9: Int32 = (v_bms) &+ (24)
            let v_value51: Int32 = load(v_short_per_long9, Int32.self)
            v_mul10 = v_value49 &* v_value51
            v_cond14 = v_mul10
            block = 6
            continue
        case 5: // cond.false11
            let v_max_bitsper12: Int32 = (v_bms) &+ (20)
            v_value56 = load(v_max_bitsper12, Int32.self)
            v_cond14 = v_value56
            block = 6
            continue
        case 6: // cond.end13
            let v_blocksizes: Int32 = (v_value11)
            let v_W15: Int32 = (v_vb) &+ (28)
            let v_value61: Int32 = load(v_W15, Int32.self)
            let v_arrayidx16: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value61) &* 4)
            let v_value63: Int32 = load(v_arrayidx16, Int32.self)
            v_shr = v_value63 >> 1
            let v_reservoir_bits: Int32 = (v_bi3) &+ (12)
            let v_value66: Int32 = load(v_reservoir_bits, Int32.self)
            let v_conv17: Double = Double(v_value66)
            let v_reservoir_bias: Int32 = (v_bi3) &+ (16)
            let v_value69: Double = load(v_reservoir_bias, Double.self)
            let v_mul18: Double = v_conv17 * v_value69
            v_conv19 = truncateInteger(v_mul18, Int32.self)
            let v_managed: Int32 = (v_bms)
            let v_value73: Int32 = load(v_managed, Int32.self)
            let v_tobool20: Bool = v_value73 != 0
            if v_tobool20 {
                block = 9
                continue
            }
            block = 7
            continue
        case 7: // if.then
            let v_vb21: Int32 = (v_bms) &+ (40)
            let v_value79: Int32 = load(v_vb21, Int32.self)
            let v_tobool22: Bool = v_value79 != 0
            if v_tobool22 {
                v_retval_0 = -1
                block = 57
                continue
            }
            block = 8
            continue
        case 8: // if.end
            let v_vb24: Int32 = (v_bms) &+ (40)
            store(v_vb24, Int32(v_vb))
            v_retval_0 = 0
            block = 57
            continue
        case 9: // if.end25
            let v_vb26: Int32 = (v_bms) &+ (40)
            store(v_vb26, Int32(v_vb))
            let v_avg_bitsper: Int32 = (v_bms) &+ (12)
            let v_value90: Int32 = load(v_avg_bitsper, Int32.self)
            let v_cmp: Bool = v_value90 > 0
            if v_cmp {
                block = 10
                continue
            }
            (v_this_bits_2, v_choice_4) = (v_mul, v_conv)
            block = 22
            continue
        case 10: // if.then28
            let v_W29: Int32 = (v_vb) &+ (28)
            let v_value96: Int32 = load(v_W29, Int32.self)
            let v_tobool30: Bool = v_value96 != 0
            if v_tobool30 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // cond.true31
            let v_avg_bitsper32: Int32 = (v_bms) &+ (12)
            let v_value102: Int32 = load(v_avg_bitsper32, Int32.self)
            let v_short_per_long33: Int32 = (v_bms) &+ (24)
            let v_value104: Int32 = load(v_short_per_long33, Int32.self)
            v_mul34 = v_value102 &* v_value104
            v_cond38 = v_mul34
            block = 13
            continue
        case 12: // cond.false35
            let v_avg_bitsper36: Int32 = (v_bms) &+ (12)
            v_value109 = load(v_avg_bitsper36, Int32.self)
            v_cond38 = v_value109
            block = 13
            continue
        case 13: // cond.end37
            let v_slew_damp: Int32 = (v_bi3) &+ (24)
            let v_value113: Double = load(v_slew_damp, Double.self)
            v_div = Double(bitPattern: 4624633867356078080) / v_value113
            let v_avg_reservoir: Int32 = (v_bms) &+ (4)
            let v_value116: Int32 = load(v_avg_reservoir, Int32.self)
            let v_sub: Int32 = v_mul &- v_cond38
            let v_add: Int32 = v_value116 &+ v_sub
            let v_cmp39: Bool = v_add > v_conv19
            if v_cmp39 {
                (v_this_bits_0, v_choice_0) = (v_mul, v_conv)
                block = 14
                continue
            }
            block = 17
            continue
        case 14: // while.cond
            let v_cmp42: Bool = v_choice_0 > 0
            let v_cmp44: Bool = v_this_bits_0 > v_cond38
            let v_or_cond: Bool = v_cmp42 ? v_cmp44 : false
            if v_or_cond {
                block = 15
                continue
            }
            v_choice_3 = v_choice_0
            block = 21
            continue
        case 15: // land.rhs
            let v_avg_reservoir46: Int32 = (v_bms) &+ (4)
            let v_value135: Int32 = load(v_avg_reservoir46, Int32.self)
            let v_sub47: Int32 = v_this_bits_0 &- v_cond38
            let v_add48: Int32 = v_value135 &+ v_sub47
            let v_cmp49: Bool = v_add48 > v_conv19
            if v_cmp49 {
                block = 16
                continue
            }
            v_choice_3 = v_choice_0
            block = 21
            continue
        case 16: // while.body
            v_dec = v_choice_0 &+ -1
            let v_packetblob51: Int32 = (v_value2) &+ (12)
            let v_arrayidx52: Int32 = (v_packetblob51) &+ (Int32(truncatingIfNeeded: v_dec) &* 4)
            let v_value142: Int32 = load(v_arrayidx52, Int32.self)
            let v_call53: Int32 = watch_oggpack_bytes(v_value142)
            v_mul54 = v_call53 &* 8
            (v_this_bits_0, v_choice_0) = (v_mul54, v_dec)
            block = 14
            continue
        case 17: // if.else
            let v_avg_reservoir55: Int32 = (v_bms) &+ (4)
            let v_value146: Int32 = load(v_avg_reservoir55, Int32.self)
            let v_sub56: Int32 = v_mul &- v_cond38
            let v_add57: Int32 = v_value146 &+ v_sub56
            let v_cmp58: Bool = v_add57 < v_conv19
            if v_cmp58 {
                (v_this_bits_1, v_choice_1) = (v_mul, v_conv)
                block = 18
                continue
            }
            v_choice_3 = v_conv
            block = 21
            continue
        case 18: // while.cond61
            let v_add62: Int32 = v_choice_1 &+ 1
            let v_cmp63: Bool = v_add62 < 15
            let v_cmp66: Bool = v_this_bits_1 < v_cond38
            let v_or_cond150: Bool = v_cmp63 ? v_cmp66 : false
            if v_or_cond150 {
                block = 19
                continue
            }
            v_choice_3 = v_choice_1
            block = 21
            continue
        case 19: // land.rhs68
            let v_avg_reservoir69: Int32 = (v_bms) &+ (4)
            let v_value164: Int32 = load(v_avg_reservoir69, Int32.self)
            let v_sub70: Int32 = v_this_bits_1 &- v_cond38
            let v_add71: Int32 = v_value164 &+ v_sub70
            let v_cmp72: Bool = v_add71 < v_conv19
            if v_cmp72 {
                block = 20
                continue
            }
            v_choice_3 = v_choice_1
            block = 21
            continue
        case 20: // while.body75
            v_inc = v_choice_1 &+ 1
            let v_packetblob76: Int32 = (v_value2) &+ (12)
            let v_arrayidx77: Int32 = (v_packetblob76) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
            let v_value171: Int32 = load(v_arrayidx77, Int32.self)
            let v_call78: Int32 = watch_oggpack_bytes(v_value171)
            v_mul79 = v_call78 &* 8
            (v_this_bits_1, v_choice_1) = (v_mul79, v_inc)
            block = 18
            continue
        case 21: // if.end82
            let v_conv83: Double = Double(v_choice_3)
            let v_avgfloat84: Int32 = (v_bms) &+ (32)
            let v_value177: Double = load(v_avgfloat84, Double.self)
            let v_sub85: Double = v_conv83 - v_value177
            let v_value179: Double = watch_llvm_rint_f64(v_sub85)
            let v_conv86: Double = Double(v_shr)
            let v_div87: Double = v_value179 / v_conv86
            let v_rate: Int32 = (v_value9) &+ (8)
            let v_value183: Int32 = load(v_rate, Int32.self)
            let v_conv88: Double = Double(v_value183)
            let v_mul89: Double = v_div87 * v_conv88
            let v_fneg: Double = -(v_div)
            let v_cmp90: Bool = v_mul89 < v_fneg
            let v_fneg93: Double = -(v_div)
            let v_slew_0: Double = v_cmp90 ? v_fneg93 : v_mul89
            let v_cmp95: Bool = v_slew_0 > v_div
            let v_slew_1: Double = v_cmp95 ? v_div : v_slew_0
            let v_rate99: Int32 = (v_value9) &+ (8)
            let v_value193: Int32 = load(v_rate99, Int32.self)
            let v_conv100: Double = Double(v_value193)
            let v_div101: Double = v_slew_1 / v_conv100
            let v_conv102: Double = Double(v_shr)
            let v_mul103: Double = v_div101 * v_conv102
            let v_avgfloat104: Int32 = (v_bms) &+ (32)
            let v_value199: Double = load(v_avgfloat104, Double.self)
            let v_add105: Double = v_value199 + v_mul103
            store(v_avgfloat104, Double(v_add105))
            let v_value202: Double = watch_llvm_rint_f64(v_add105)
            v_conv106 = truncateInteger(v_value202, Int32.self)
            let v_packetblob107: Int32 = (v_value2) &+ (12)
            let v_arrayidx108: Int32 = (v_packetblob107) &+ (Int32(truncatingIfNeeded: v_conv106) &* 4)
            let v_value206: Int32 = load(v_arrayidx108, Int32.self)
            let v_call109: Int32 = watch_oggpack_bytes(v_value206)
            v_mul110 = v_call109 &* 8
            (v_this_bits_2, v_choice_4) = (v_mul110, v_conv106)
            block = 22
            continue
        case 22: // if.end111
            let v_min_bitsper112: Int32 = (v_bms) &+ (16)
            let v_value213: Int32 = load(v_min_bitsper112, Int32.self)
            let v_cmp113: Bool = v_value213 > 0
            let v_cmp116: Bool = v_this_bits_2 < v_cond
            let v_or_cond153: Bool = v_cmp113 ? v_cmp116 : false
            if v_or_cond153 {
                (v_this_bits_3, v_choice_5) = (v_this_bits_2, v_choice_4)
                block = 23
                continue
            }
            (v_this_bits_5, v_choice_8) = (v_this_bits_2, v_choice_4)
            block = 26
            continue
        case 23: // while.cond119
            let v_minmax_reservoir: Int32 = (v_bms) &+ (8)
            let v_value226: Int32 = load(v_minmax_reservoir, Int32.self)
            let v_sub120: Int32 = v_cond &- v_this_bits_3
            let v_sub121: Int32 = v_value226 &- v_sub120
            let v_cmp122: Bool = v_sub121 < 0
            if v_cmp122 {
                block = 24
                continue
            }
            (v_this_bits_5, v_choice_8) = (v_this_bits_3, v_choice_5)
            block = 26
            continue
        case 24: // while.body124
            v_inc125 = v_choice_5 &+ 1
            let v_cmp126: Bool = v_inc125 >= 15
            if v_cmp126 {
                (v_this_bits_5, v_choice_8) = (v_this_bits_3, v_inc125)
                block = 26
                continue
            }
            block = 25
            continue
        case 25: // if.end129
            let v_packetblob130: Int32 = (v_value2) &+ (12)
            let v_arrayidx131: Int32 = (v_packetblob130) &+ (Int32(truncatingIfNeeded: v_inc125) &* 4)
            let v_value236: Int32 = load(v_arrayidx131, Int32.self)
            let v_call132: Int32 = watch_oggpack_bytes(v_value236)
            v_mul133 = v_call132 &* 8
            (v_this_bits_3, v_choice_5) = (v_mul133, v_inc125)
            block = 23
            continue
        case 26: // if.end136
            let v_max_bitsper137: Int32 = (v_bms) &+ (20)
            let v_value242: Int32 = load(v_max_bitsper137, Int32.self)
            let v_cmp138: Bool = v_value242 > 0
            let v_cmp141: Bool = v_this_bits_5 > v_cond14
            let v_or_cond154: Bool = v_cmp138 ? v_cmp141 : false
            if v_or_cond154 {
                (v_this_bits_6, v_choice_9) = (v_this_bits_5, v_choice_8)
                block = 27
                continue
            }
            (v_this_bits_8, v_choice_12) = (v_this_bits_5, v_choice_8)
            block = 30
            continue
        case 27: // while.cond144
            let v_minmax_reservoir145: Int32 = (v_bms) &+ (8)
            let v_value255: Int32 = load(v_minmax_reservoir145, Int32.self)
            let v_sub146: Int32 = v_this_bits_6 &- v_cond14
            let v_add147: Int32 = v_value255 &+ v_sub146
            let v_reservoir_bits148: Int32 = (v_bi3) &+ (12)
            let v_value259: Int32 = load(v_reservoir_bits148, Int32.self)
            let v_cmp149: Bool = v_add147 > v_value259
            if v_cmp149 {
                block = 28
                continue
            }
            (v_this_bits_8, v_choice_12) = (v_this_bits_6, v_choice_9)
            block = 30
            continue
        case 28: // while.body151
            v_dec152 = v_choice_9 &+ -1
            let v_cmp153: Bool = v_dec152 < 0
            if v_cmp153 {
                (v_this_bits_8, v_choice_12) = (v_this_bits_6, v_dec152)
                block = 30
                continue
            }
            block = 29
            continue
        case 29: // if.end156
            let v_packetblob157: Int32 = (v_value2) &+ (12)
            let v_arrayidx158: Int32 = (v_packetblob157) &+ (Int32(truncatingIfNeeded: v_dec152) &* 4)
            let v_value267: Int32 = load(v_arrayidx158, Int32.self)
            let v_call159: Int32 = watch_oggpack_bytes(v_value267)
            v_mul160 = v_call159 &* 8
            (v_this_bits_6, v_choice_9) = (v_mul160, v_dec152)
            block = 27
            continue
        case 30: // if.end163
            let v_cmp164: Bool = v_choice_12 < 0
            if v_cmp164 {
                block = 31
                continue
            }
            block = 33
            continue
        case 31: // if.then166
            let v_reservoir_bits167: Int32 = (v_bi3) &+ (12)
            let v_value277: Int32 = load(v_reservoir_bits167, Int32.self)
            let v_minmax_reservoir168: Int32 = (v_bms) &+ (8)
            let v_value279: Int32 = load(v_minmax_reservoir168, Int32.self)
            let v_sub169: Int32 = v_value277 &- v_value279
            let v_add170: Int32 = v_cond14 &+ v_sub169
            v_div171 = v_add170 / 8
            let v_choice172: Int32 = (v_bms) &+ (44)
            store(v_choice172, Int32(0))
            let v_packetblob173: Int32 = (v_value2) &+ (12)
            let v_arrayidx174: Int32 = (v_packetblob173)
            let v_value287: Int32 = load(v_arrayidx174, Int32.self)
            let v_call175: Int32 = watch_oggpack_bytes(v_value287)
            let v_cmp176: Bool = v_call175 > v_div171
            if v_cmp176 {
                block = 32
                continue
            }
            v_this_bits_10 = v_this_bits_8
            block = 37
            continue
        case 32: // if.then178
            let v_packetblob179: Int32 = (v_value2) &+ (12)
            let v_arrayidx180: Int32 = (v_packetblob179)
            let v_value295: Int32 = load(v_arrayidx180, Int32.self)
            let v_mul181: Int32 = v_div171 &* 8
            watch_oggpack_writetrunc(v_value295, v_mul181)
            let v_packetblob182: Int32 = (v_value2) &+ (12)
            let v_arrayidx183: Int32 = (v_packetblob182)
            let v_value301: Int32 = load(v_arrayidx183, Int32.self)
            let v_call184: Int32 = watch_oggpack_bytes(v_value301)
            v_mul185 = v_call184 &* 8
            v_this_bits_10 = v_mul185
            block = 37
            continue
        case 33: // if.else187
            let v_minmax_reservoir188: Int32 = (v_bms) &+ (8)
            let v_value306: Int32 = load(v_minmax_reservoir188, Int32.self)
            let v_sub189: Int32 = v_cond &- v_value306
            let v_add190: Int32 = v_sub189 &+ 7
            let v_div191: Int32 = v_add190 / 8
            let v_cmp192: Bool = v_choice_12 >= 15
            v_spec_select = v_cmp192 ? 14 : v_choice_12
            let v_choice196: Int32 = (v_bms) &+ (44)
            store(v_choice196, Int32(v_spec_select))
            let v_packetblob197: Int32 = (v_value2) &+ (12)
            let v_arrayidx198: Int32 = (v_packetblob197) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 4)
            let v_value316: Int32 = load(v_arrayidx198, Int32.self)
            let v_call199: Int32 = watch_oggpack_bytes(v_value316)
            v_sub200 = v_div191 &- v_call199
            v_minsize_0 = v_sub200
            block = 34
            continue
        case 34: // while.cond201
            v_dec202 = v_minsize_0 &+ -1
            let v_cmp203: Bool = v_minsize_0 > 0
            if v_cmp203 {
                block = 35
                continue
            }
            block = 36
            continue
        case 35: // while.body205
            let v_packetblob206: Int32 = (v_value2) &+ (12)
            let v_arrayidx207: Int32 = (v_packetblob206) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 4)
            let v_value329: Int32 = load(v_arrayidx207, Int32.self)
            watch_oggpack_write(v_value329, 0, 8)
            v_minsize_0 = v_dec202
            block = 34
            continue
        case 36: // while.end208
            let v_packetblob209: Int32 = (v_value2) &+ (12)
            let v_arrayidx210: Int32 = (v_packetblob209) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 4)
            let v_value335: Int32 = load(v_arrayidx210, Int32.self)
            let v_call211: Int32 = watch_oggpack_bytes(v_value335)
            v_mul212 = v_call211 &* 8
            v_this_bits_10 = v_mul212
            block = 37
            continue
        case 37: // if.end213
            let v_min_bitsper214: Int32 = (v_bms) &+ (16)
            let v_value341: Int32 = load(v_min_bitsper214, Int32.self)
            let v_cmp215: Bool = v_value341 > 0
            if v_cmp215 {
                block = 39
                continue
            }
            block = 38
            continue
        case 38: // lor.lhs.false
            let v_max_bitsper217: Int32 = (v_bms) &+ (20)
            let v_value347: Int32 = load(v_max_bitsper217, Int32.self)
            let v_cmp218: Bool = v_value347 > 0
            if v_cmp218 {
                block = 39
                continue
            }
            block = 52
            continue
        case 39: // if.then220
            let v_cmp221: Bool = v_cond14 > 0
            let v_cmp224: Bool = v_this_bits_10 > v_cond14
            let v_or_cond151: Bool = v_cmp221 ? v_cmp224 : false
            if v_or_cond151 {
                block = 40
                continue
            }
            block = 41
            continue
        case 40: // if.then226
            let v_sub227: Int32 = v_this_bits_10 &- v_cond14
            let v_minmax_reservoir228: Int32 = (v_bms) &+ (8)
            let v_value359: Int32 = load(v_minmax_reservoir228, Int32.self)
            let v_add229: Int32 = v_value359 &+ v_sub227
            store(v_minmax_reservoir228, Int32(v_add229))
            block = 52
            continue
        case 41: // if.else230
            let v_cmp231: Bool = v_cond > 0
            let v_cmp234: Bool = v_this_bits_10 < v_cond
            let v_or_cond152: Bool = v_cmp231 ? v_cmp234 : false
            if v_or_cond152 {
                block = 42
                continue
            }
            block = 43
            continue
        case 42: // if.then236
            let v_sub237: Int32 = v_this_bits_10 &- v_cond
            let v_minmax_reservoir238: Int32 = (v_bms) &+ (8)
            let v_value371: Int32 = load(v_minmax_reservoir238, Int32.self)
            let v_add239: Int32 = v_value371 &+ v_sub237
            store(v_minmax_reservoir238, Int32(v_add239))
            block = 52
            continue
        case 43: // if.else240
            let v_minmax_reservoir241: Int32 = (v_bms) &+ (8)
            let v_value376: Int32 = load(v_minmax_reservoir241, Int32.self)
            let v_cmp242: Bool = v_value376 > v_conv19
            if v_cmp242 {
                block = 44
                continue
            }
            block = 48
            continue
        case 44: // if.then244
            let v_cmp245: Bool = v_cond14 > 0
            if v_cmp245 {
                block = 45
                continue
            }
            block = 47
            continue
        case 45: // if.then247
            let v_sub248: Int32 = v_this_bits_10 &- v_cond14
            let v_minmax_reservoir249: Int32 = (v_bms) &+ (8)
            let v_value387: Int32 = load(v_minmax_reservoir249, Int32.self)
            let v_add250: Int32 = v_value387 &+ v_sub248
            store(v_minmax_reservoir249, Int32(v_add250))
            let v_minmax_reservoir251: Int32 = (v_bms) &+ (8)
            let v_value391: Int32 = load(v_minmax_reservoir251, Int32.self)
            let v_cmp252: Bool = v_value391 < v_conv19
            if v_cmp252 {
                block = 46
                continue
            }
            block = 52
            continue
        case 46: // if.then254
            let v_minmax_reservoir255: Int32 = (v_bms) &+ (8)
            store(v_minmax_reservoir255, Int32(v_conv19))
            block = 52
            continue
        case 47: // if.else257
            let v_minmax_reservoir258: Int32 = (v_bms) &+ (8)
            store(v_minmax_reservoir258, Int32(v_conv19))
            block = 52
            continue
        case 48: // if.else260
            let v_cmp261: Bool = v_cond > 0
            if v_cmp261 {
                block = 49
                continue
            }
            block = 51
            continue
        case 49: // if.then263
            let v_sub264: Int32 = v_this_bits_10 &- v_cond
            let v_minmax_reservoir265: Int32 = (v_bms) &+ (8)
            let v_value407: Int32 = load(v_minmax_reservoir265, Int32.self)
            let v_add266: Int32 = v_value407 &+ v_sub264
            store(v_minmax_reservoir265, Int32(v_add266))
            let v_minmax_reservoir267: Int32 = (v_bms) &+ (8)
            let v_value411: Int32 = load(v_minmax_reservoir267, Int32.self)
            let v_cmp268: Bool = v_value411 > v_conv19
            if v_cmp268 {
                block = 50
                continue
            }
            block = 52
            continue
        case 50: // if.then270
            let v_minmax_reservoir271: Int32 = (v_bms) &+ (8)
            store(v_minmax_reservoir271, Int32(v_conv19))
            block = 52
            continue
        case 51: // if.else273
            let v_minmax_reservoir274: Int32 = (v_bms) &+ (8)
            store(v_minmax_reservoir274, Int32(v_conv19))
            block = 52
            continue
        case 52: // if.end279
            let v_avg_bitsper280: Int32 = (v_bms) &+ (12)
            let v_value422: Int32 = load(v_avg_bitsper280, Int32.self)
            let v_cmp281: Bool = v_value422 > 0
            if v_cmp281 {
                block = 53
                continue
            }
            v_retval_0 = 0
            block = 57
            continue
        case 53: // if.then283
            let v_W285: Int32 = (v_vb) &+ (28)
            let v_value427: Int32 = load(v_W285, Int32.self)
            let v_tobool286: Bool = v_value427 != 0
            if v_tobool286 {
                block = 54
                continue
            }
            block = 55
            continue
        case 54: // cond.true287
            let v_avg_bitsper288: Int32 = (v_bms) &+ (12)
            let v_value433: Int32 = load(v_avg_bitsper288, Int32.self)
            let v_short_per_long289: Int32 = (v_bms) &+ (24)
            let v_value435: Int32 = load(v_short_per_long289, Int32.self)
            v_mul290 = v_value433 &* v_value435
            v_cond294 = v_mul290
            block = 56
            continue
        case 55: // cond.false291
            let v_avg_bitsper292: Int32 = (v_bms) &+ (12)
            v_value440 = load(v_avg_bitsper292, Int32.self)
            v_cond294 = v_value440
            block = 56
            continue
        case 56: // cond.end293
            let v_sub295: Int32 = v_this_bits_10 &- v_cond294
            let v_avg_reservoir296: Int32 = (v_bms) &+ (4)
            let v_value445: Int32 = load(v_avg_reservoir296, Int32.self)
            let v_add297: Int32 = v_value445 &+ v_sub295
            store(v_avg_reservoir296, Int32(v_add297))
            v_retval_0 = 0
            block = 57
            continue
        case 57: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_bitrate_clear(_ v_bm: Int32) -> Void {
    watch_llvm_memset_p0_i32(v_bm, 0, 48, false)
    return
}

@_spi(Port) public func watch_vorbis_bitrate_flushpacket(_ v_vd: Int32, _ v_op: Int32) -> Int32 {
    var v_bms: Int32 = 0
    var v_choice_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value17: Int32 = 0
    var v_value25: Int32 = 0
    var v_value6: Int32 = 0
    let v_backend_state: Int32 = (v_vd) &+ (104)
    let v_value3: Int32 = load(v_backend_state, Int32.self)
    v_bms = (v_value3) &+ (80)
    let v_vb1: Int32 = (v_bms) &+ (40)
    v_value6 = load(v_vb1, Int32.self)
    let v_tobool: Bool = v_value6 != 0
    if v_tobool {
        let v_tobool2: Bool = v_op != 0
        if v_tobool2 {
            let v_internal: Int32 = (v_value6) &+ (104)
            v_value17 = load(v_internal, Int32.self)
            let v_call: Int32 = watch_vorbis_bitrate_managed(v_value6)
            let v_tobool4: Bool = v_call != 0
            if v_tobool4 {
                let v_choice6: Int32 = (v_bms) &+ (44)
                v_value25 = load(v_choice6, Int32.self)
                v_choice_0 = v_value25
            } else {
                v_choice_0 = 7
            }
            let v_packetblob: Int32 = (v_value17) &+ (12)
            let v_arrayidx: Int32 = (v_packetblob) &+ (Int32(truncatingIfNeeded: v_choice_0) &* 4)
            let v_value30: Int32 = load(v_arrayidx, Int32.self)
            let v_call8: Int32 = watch_oggpack_get_buffer(v_value30)
            let v_packet: Int32 = (v_op)
            store(v_packet, Int32(v_call8))
            let v_packetblob9: Int32 = (v_value17) &+ (12)
            let v_arrayidx10: Int32 = (v_packetblob9) &+ (Int32(truncatingIfNeeded: v_choice_0) &* 4)
            let v_value37: Int32 = load(v_arrayidx10, Int32.self)
            let v_call11: Int32 = watch_oggpack_bytes(v_value37)
            let v_bytes: Int32 = (v_op) &+ (4)
            store(v_bytes, Int32(v_call11))
            let v_b_o_s: Int32 = (v_op) &+ (8)
            store(v_b_o_s, Int32(0))
            let v_eofflag: Int32 = (v_value6) &+ (44)
            let v_value45: Int32 = load(v_eofflag, Int32.self)
            let v_e_o_s: Int32 = (v_op) &+ (12)
            store(v_e_o_s, Int32(v_value45))
            let v_granulepos: Int32 = (v_value6) &+ (48)
            let v_value49: Int64 = load(v_granulepos, Int64.self)
            let v_granulepos12: Int32 = (v_op) &+ (16)
            store(v_granulepos12, Int64(v_value49))
            let v_sequence: Int32 = (v_value6) &+ (56)
            let v_value53: Int64 = load(v_sequence, Int64.self)
            let v_packetno: Int32 = (v_op) &+ (24)
            store(v_packetno, Int64(v_value53))
        } else {
        }
        let v_vb14: Int32 = (v_bms) &+ (40)
        store(v_vb14, Int32(0))
        v_retval_0 = 1
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_bitrate_init(_ v_vi: Int32, _ v_bm: Int32) -> Void {
    var v_bi1: Int32 = 0
    var v_value3: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    v_value3 = load(v_codec_setup, Int32.self)
    v_bi1 = (v_value3) &+ (3360)
    watch_llvm_memset_p0_i32(v_bm, 0, 48, false)
    let v_tobool: Bool = v_bi1 != 0
    if v_tobool {
        let v_reservoir_bits: Int32 = (v_bi1) &+ (12)
        let v_value13: Int32 = load(v_reservoir_bits, Int32.self)
        let v_cmp: Bool = v_value13 > 0
        if v_cmp {
            let v_rate: Int32 = (v_vi) &+ (8)
            let v_value18: Int32 = load(v_rate, Int32.self)
            let v_blocksizes: Int32 = (v_value3)
            let v_arrayidx: Int32 = (v_blocksizes)
            let v_value21: Int32 = load(v_arrayidx, Int32.self)
            let v_shr: Int32 = v_value21 >> 1
            let v_blocksizes2: Int32 = (v_value3)
            let v_arrayidx3: Int32 = (v_blocksizes2) &+ (4)
            let v_value25: Int32 = load(v_arrayidx3, Int32.self)
            let v_blocksizes4: Int32 = (v_value3)
            let v_arrayidx5: Int32 = (v_blocksizes4)
            let v_value28: Int32 = load(v_arrayidx5, Int32.self)
            let v_div: Int32 = v_value25 / v_value28
            let v_short_per_long: Int32 = (v_bm) &+ (24)
            store(v_short_per_long, Int32(v_div))
            let v_managed: Int32 = (v_bm)
            store(v_managed, Int32(1))
            let v_avg_rate: Int32 = (v_bi1)
            let v_value35: Int32 = load(v_avg_rate, Int32.self)
            let v_conv: Double = Double(v_value35)
            let v_mul: Double = Double(bitPattern: 4607182418800017408) * v_conv
            let v_conv6: Double = Double(v_shr)
            let v_mul7: Double = v_mul * v_conv6
            let v_conv8: Double = Double(v_value18)
            let v_div9: Double = v_mul7 / v_conv8
            let v_value42: Double = watch_llvm_rint_f64(v_div9)
            let v_conv10: Int32 = truncateInteger(v_value42, Int32.self)
            let v_avg_bitsper: Int32 = (v_bm) &+ (12)
            store(v_avg_bitsper, Int32(v_conv10))
            let v_min_rate: Int32 = (v_bi1) &+ (4)
            let v_value48: Int32 = load(v_min_rate, Int32.self)
            let v_conv11: Double = Double(v_value48)
            let v_mul12: Double = Double(bitPattern: 4607182418800017408) * v_conv11
            let v_conv13: Double = Double(v_shr)
            let v_mul14: Double = v_mul12 * v_conv13
            let v_conv15: Double = Double(v_value18)
            let v_div16: Double = v_mul14 / v_conv15
            let v_value55: Double = watch_llvm_rint_f64(v_div16)
            let v_conv17: Int32 = truncateInteger(v_value55, Int32.self)
            let v_min_bitsper: Int32 = (v_bm) &+ (16)
            store(v_min_bitsper, Int32(v_conv17))
            let v_max_rate: Int32 = (v_bi1) &+ (8)
            let v_value60: Int32 = load(v_max_rate, Int32.self)
            let v_conv18: Double = Double(v_value60)
            let v_mul19: Double = Double(bitPattern: 4607182418800017408) * v_conv18
            let v_conv20: Double = Double(v_shr)
            let v_mul21: Double = v_mul19 * v_conv20
            let v_conv22: Double = Double(v_value18)
            let v_div23: Double = v_mul21 / v_conv22
            let v_value67: Double = watch_llvm_rint_f64(v_div23)
            let v_conv24: Int32 = truncateInteger(v_value67, Int32.self)
            let v_max_bitsper: Int32 = (v_bm) &+ (20)
            store(v_max_bitsper, Int32(v_conv24))
            let v_avgfloat: Int32 = (v_bm) &+ (32)
            store(v_avgfloat, Double(Double(bitPattern: 4619567317775286272)))
            let v_reservoir_bits25: Int32 = (v_bi1) &+ (12)
            let v_value74: Int32 = load(v_reservoir_bits25, Int32.self)
            let v_conv26: Double = Double(v_value74)
            let v_reservoir_bias: Int32 = (v_bi1) &+ (16)
            let v_value77: Double = load(v_reservoir_bias, Double.self)
            let v_mul27: Double = v_conv26 * v_value77
            let v_conv28: Int32 = truncateInteger(v_mul27, Int32.self)
            let v_minmax_reservoir: Int32 = (v_bm) &+ (8)
            store(v_minmax_reservoir, Int32(v_conv28))
            let v_avg_reservoir: Int32 = (v_bm) &+ (4)
            store(v_avg_reservoir, Int32(v_conv28))
        } else {
        }
    } else {
    }
    return
}

@_spi(Port) public func watch_vorbis_bitrate_managed(_ v_vb: Int32) -> Int32 {
    var v_bms: Int32 = 0
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vd1: Int32 = (v_vb) &+ (64)
            let v_value2: Int32 = load(v_vd1, Int32.self)
            let v_backend_state: Int32 = (v_value2) &+ (104)
            let v_value4: Int32 = load(v_backend_state, Int32.self)
            v_bms = (v_value4) &+ (80)
            let v_tobool: Bool = v_bms != 0
            if v_tobool {
                block = 1
                continue
            }
            block = 2
            continue
        case 1: // land.lhs.true
            let v_managed: Int32 = (v_bms)
            let v_value12: Int32 = load(v_managed, Int32.self)
            let v_tobool2: Bool = v_value12 != 0
            if v_tobool2 {
                v_retval_0 = 1
                block = 3
                continue
            }
            block = 2
            continue
        case 2: // if.end
            v_retval_0 = 0
            block = 3
            continue
        case 3: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

#endif
