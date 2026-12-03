// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/bitrate.c
extension Kernel {
    @_spi(Port) public func port_vorbis_bitrate_addblock(_ v_vb: Int64) throws -> Int32 {
        var v_bi3: Int64 = 0
        var v_bms: Int64 = 0
        var v_choice_0: Int32 = 0
        var v_choice_1: Int32 = 0
        var v_choice_12: Int32 = 0
        var v_choice_3: Int32 = 0
        var v_choice_4: Int32 = 0
        var v_choice_5: Int32 = 0
        var v_choice_8: Int32 = 0
        var v_choice_9: Int32 = 0
        var v_cond: Int64 = 0
        var v_cond14: Int64 = 0
        var v_cond306: Int64 = 0
        var v_cond39: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv109: Int32 = 0
        var v_conv17: Int32 = 0
        var v_conv20: Int64 = 0
        var v_dec: Int32 = 0
        var v_dec157: Int32 = 0
        var v_dec212: Int64 = 0
        var v_div: Double = 0
        var v_div177: Int64 = 0
        var v_inc: Int32 = 0
        var v_inc129: Int32 = 0
        var v_minsize_0: Int64 = 0
        var v_mul: Int64 = 0
        var v_mul10: Int64 = 0
        var v_mul114: Int64 = 0
        var v_mul138: Int64 = 0
        var v_mul166: Int64 = 0
        var v_mul194: Int64 = 0
        var v_mul224: Int64 = 0
        var v_mul302: Int64 = 0
        var v_mul35: Int64 = 0
        var v_mul4: Int64 = 0
        var v_mul56: Int64 = 0
        var v_mul82: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_sub210: Int64 = 0
        var v_this_bits_0: Int64 = 0
        var v_this_bits_1: Int64 = 0
        var v_this_bits_10: Int64 = 0
        var v_this_bits_2: Int64 = 0
        var v_this_bits_3: Int64 = 0
        var v_this_bits_5: Int64 = 0
        var v_this_bits_6: Int64 = 0
        var v_this_bits_8: Int64 = 0
        var v_value11: Int64 = 0
        var v_value111: Int64 = 0
        var v_value2: Int64 = 0
        var v_value40: Int64 = 0
        var v_value453: Int64 = 0
        var v_value57: Int64 = 0
        var v_value9: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_internal: Int64 = try displaced(v_vb, 184)
                v_value2 = try load(v_internal, Int64.self)
                let v_vd1: Int64 = try displaced(v_vb, 104)
                let v_value4: Int64 = try load(v_vd1, Int64.self)
                let v_backend_state: Int64 = try displaced(v_value4, 136)
                let v_value6: Int64 = try load(v_backend_state, Int64.self)
                v_bms = try displaced(v_value6, 144)
                let v_vi2: Int64 = try displaced(v_value4, 8)
                v_value9 = try load(v_vi2, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value9, 48)
                v_value11 = try load(v_codec_setup, Int64.self)
                v_bi3 = try displaced(v_value11, 5440)
                let v_avgfloat: Int64 = try displaced(v_bms, 56)
                let v_value14: Double = try load(v_avgfloat, Double.self)
                let v_value15: Double = try port_llvm_rint_f64(v_value14)
                v_conv = truncateInteger(v_value15, Int32.self)
                let v_packetblob: Int64 = try displaced(v_value2, 16)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv)
                let v_arrayidx: Int64 = try displaced(v_packetblob, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value21: Int64 = try load(v_arrayidx, Int64.self)
                let v_call: Int64 = try port_oggpack_bytes(v_value21)
                v_mul = v_call &* 8
                let v_W: Int64 = try displaced(v_vb, 56)
                let v_value26: Int64 = try load(v_W, Int64.self)
                let v_tobool: Bool = v_value26 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // cond.true
                let v_min_bitsper: Int64 = try displaced(v_bms, 32)
                let v_value33: Int64 = try load(v_min_bitsper, Int64.self)
                let v_short_per_long: Int64 = try displaced(v_bms, 48)
                let v_value35: Int64 = try load(v_short_per_long, Int64.self)
                v_mul4 = v_value33 &* v_value35
                v_cond = v_mul4
                block = 3
                continue
            case 2: // cond.false
                let v_min_bitsper5: Int64 = try displaced(v_bms, 32)
                v_value40 = try load(v_min_bitsper5, Int64.self)
                v_cond = v_value40
                block = 3
                continue
            case 3: // cond.end
                let v_W6: Int64 = try displaced(v_vb, 56)
                let v_value44: Int64 = try load(v_W6, Int64.self)
                let v_tobool7: Bool = v_value44 != 0
                if v_tobool7 {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // cond.true8
                let v_max_bitsper: Int64 = try displaced(v_bms, 40)
                let v_value50: Int64 = try load(v_max_bitsper, Int64.self)
                let v_short_per_long9: Int64 = try displaced(v_bms, 48)
                let v_value52: Int64 = try load(v_short_per_long9, Int64.self)
                v_mul10 = v_value50 &* v_value52
                v_cond14 = v_mul10
                block = 6
                continue
            case 5: // cond.false11
                let v_max_bitsper12: Int64 = try displaced(v_bms, 40)
                v_value57 = try load(v_max_bitsper12, Int64.self)
                v_cond14 = v_value57
                block = 6
                continue
            case 6: // cond.end13
                let v_blocksizes: Int64 = try displaced(v_value11, 0)
                let v_W15: Int64 = try displaced(v_vb, 56)
                let v_value62: Int64 = try load(v_W15, Int64.self)
                let v_arrayidx16: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value62), 8)))
                let v_value64: Int64 = try load(v_arrayidx16, Int64.self)
                let v_shr: Int64 = v_value64 >> 1
                v_conv17 = Int32(truncatingIfNeeded: v_shr)
                let v_reservoir_bits: Int64 = try displaced(v_bi3, 24)
                let v_value68: Int64 = try load(v_reservoir_bits, Int64.self)
                let v_conv18: Double = Double(v_value68)
                let v_reservoir_bias: Int64 = try displaced(v_bi3, 32)
                let v_value71: Double = try load(v_reservoir_bias, Double.self)
                let v_mul19: Double = v_conv18 * v_value71
                v_conv20 = truncateInteger(v_mul19, Int64.self)
                let v_managed: Int64 = try displaced(v_bms, 0)
                let v_value75: Int32 = try load(v_managed, Int32.self)
                let v_tobool21: Bool = v_value75 != 0
                if v_tobool21 {
                    block = 9
                    continue
                }
                block = 7
                continue
            case 7: // if.then
                let v_vb22: Int64 = try displaced(v_bms, 64)
                let v_value81: Int64 = try load(v_vb22, Int64.self)
                let v_tobool23: Bool = v_value81 != 0
                if v_tobool23 {
                    v_retval_0 = -1
                    block = 57
                    continue
                }
                block = 8
                continue
            case 8: // if.end
                let v_vb25: Int64 = try displaced(v_bms, 64)
                try store(v_vb25, Int64(v_vb))
                v_retval_0 = 0
                block = 57
                continue
            case 9: // if.end26
                let v_vb27: Int64 = try displaced(v_bms, 64)
                try store(v_vb27, Int64(v_vb))
                let v_avg_bitsper: Int64 = try displaced(v_bms, 24)
                let v_value92: Int64 = try load(v_avg_bitsper, Int64.self)
                let v_cmp: Bool = v_value92 > 0
                if v_cmp {
                    block = 10
                    continue
                }
                (v_this_bits_2, v_choice_4) = (v_mul, v_conv)
                block = 22
                continue
            case 10: // if.then29
                let v_W30: Int64 = try displaced(v_vb, 56)
                let v_value98: Int64 = try load(v_W30, Int64.self)
                let v_tobool31: Bool = v_value98 != 0
                if v_tobool31 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // cond.true32
                let v_avg_bitsper33: Int64 = try displaced(v_bms, 24)
                let v_value104: Int64 = try load(v_avg_bitsper33, Int64.self)
                let v_short_per_long34: Int64 = try displaced(v_bms, 48)
                let v_value106: Int64 = try load(v_short_per_long34, Int64.self)
                v_mul35 = v_value104 &* v_value106
                v_cond39 = v_mul35
                block = 13
                continue
            case 12: // cond.false36
                let v_avg_bitsper37: Int64 = try displaced(v_bms, 24)
                v_value111 = try load(v_avg_bitsper37, Int64.self)
                v_cond39 = v_value111
                block = 13
                continue
            case 13: // cond.end38
                let v_slew_damp: Int64 = try displaced(v_bi3, 40)
                let v_value115: Double = try load(v_slew_damp, Double.self)
                v_div = Double(bitPattern: 4624633867356078080) / v_value115
                let v_avg_reservoir: Int64 = try displaced(v_bms, 8)
                let v_value118: Int64 = try load(v_avg_reservoir, Int64.self)
                let v_sub: Int64 = v_mul &- v_cond39
                let v_add: Int64 = v_value118 &+ v_sub
                let v_cmp40: Bool = v_add > v_conv20
                if v_cmp40 {
                    (v_this_bits_0, v_choice_0) = (v_mul, v_conv)
                    block = 14
                    continue
                }
                block = 17
                continue
            case 14: // while.cond
                let v_cmp43: Bool = v_choice_0 > 0
                let v_cmp45: Bool = v_this_bits_0 > v_cond39
                let v_or_cond: Bool = v_cmp43 ? v_cmp45 : false
                if v_or_cond {
                    block = 15
                    continue
                }
                v_choice_3 = v_choice_0
                block = 21
                continue
            case 15: // land.rhs
                let v_avg_reservoir47: Int64 = try displaced(v_bms, 8)
                let v_value137: Int64 = try load(v_avg_reservoir47, Int64.self)
                let v_sub48: Int64 = v_this_bits_0 &- v_cond39
                let v_add49: Int64 = v_value137 &+ v_sub48
                let v_cmp50: Bool = v_add49 > v_conv20
                if v_cmp50 {
                    block = 16
                    continue
                }
                v_choice_3 = v_choice_0
                block = 21
                continue
            case 16: // while.body
                v_dec = v_choice_0 &+ -1
                let v_packetblob52: Int64 = try displaced(v_value2, 16)
                let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_dec)
                let v_arrayidx54: Int64 = try displaced(v_packetblob52, addOffset(0, scaled(Int64(v_idxprom53), 8)))
                let v_value145: Int64 = try load(v_arrayidx54, Int64.self)
                let v_call55: Int64 = try port_oggpack_bytes(v_value145)
                v_mul56 = v_call55 &* 8
                (v_this_bits_0, v_choice_0) = (v_mul56, v_dec)
                block = 14
                continue
            case 17: // if.else
                let v_avg_reservoir57: Int64 = try displaced(v_bms, 8)
                let v_value149: Int64 = try load(v_avg_reservoir57, Int64.self)
                let v_sub58: Int64 = v_mul &- v_cond39
                let v_add59: Int64 = v_value149 &+ v_sub58
                let v_cmp60: Bool = v_add59 < v_conv20
                if v_cmp60 {
                    (v_this_bits_1, v_choice_1) = (v_mul, v_conv)
                    block = 18
                    continue
                }
                v_choice_3 = v_conv
                block = 21
                continue
            case 18: // while.cond63
                let v_add64: Int32 = v_choice_1 &+ 1
                let v_cmp65: Bool = v_add64 < 15
                let v_cmp68: Bool = v_this_bits_1 < v_cond39
                let v_or_cond150: Bool = v_cmp65 ? v_cmp68 : false
                if v_or_cond150 {
                    block = 19
                    continue
                }
                v_choice_3 = v_choice_1
                block = 21
                continue
            case 19: // land.rhs70
                let v_avg_reservoir71: Int64 = try displaced(v_bms, 8)
                let v_value167: Int64 = try load(v_avg_reservoir71, Int64.self)
                let v_sub72: Int64 = v_this_bits_1 &- v_cond39
                let v_add73: Int64 = v_value167 &+ v_sub72
                let v_cmp74: Bool = v_add73 < v_conv20
                if v_cmp74 {
                    block = 20
                    continue
                }
                v_choice_3 = v_choice_1
                block = 21
                continue
            case 20: // while.body77
                v_inc = v_choice_1 &+ 1
                let v_packetblob78: Int64 = try displaced(v_value2, 16)
                let v_idxprom79: Int64 = Int64(truncatingIfNeeded: v_inc)
                let v_arrayidx80: Int64 = try displaced(v_packetblob78, addOffset(0, scaled(Int64(v_idxprom79), 8)))
                let v_value175: Int64 = try load(v_arrayidx80, Int64.self)
                let v_call81: Int64 = try port_oggpack_bytes(v_value175)
                v_mul82 = v_call81 &* 8
                (v_this_bits_1, v_choice_1) = (v_mul82, v_inc)
                block = 18
                continue
            case 21: // if.end85
                let v_conv86: Double = Double(v_choice_3)
                let v_avgfloat87: Int64 = try displaced(v_bms, 56)
                let v_value181: Double = try load(v_avgfloat87, Double.self)
                let v_sub88: Double = v_conv86 - v_value181
                let v_value183: Double = try port_llvm_rint_f64(v_sub88)
                let v_conv89: Double = Double(v_conv17)
                let v_div90: Double = v_value183 / v_conv89
                let v_rate: Int64 = try displaced(v_value9, 8)
                let v_value187: Int64 = try load(v_rate, Int64.self)
                let v_conv91: Double = Double(v_value187)
                let v_mul92: Double = v_div90 * v_conv91
                let v_fneg: Double = -(v_div)
                let v_cmp93: Bool = v_mul92 < v_fneg
                let v_fneg96: Double = -(v_div)
                let v_slew_0: Double = v_cmp93 ? v_fneg96 : v_mul92
                let v_cmp98: Bool = v_slew_0 > v_div
                let v_slew_1: Double = v_cmp98 ? v_div : v_slew_0
                let v_rate102: Int64 = try displaced(v_value9, 8)
                let v_value197: Int64 = try load(v_rate102, Int64.self)
                let v_conv103: Double = Double(v_value197)
                let v_div104: Double = v_slew_1 / v_conv103
                let v_conv105: Double = Double(v_conv17)
                let v_mul106: Double = v_div104 * v_conv105
                let v_avgfloat107: Int64 = try displaced(v_bms, 56)
                let v_value203: Double = try load(v_avgfloat107, Double.self)
                let v_add108: Double = v_value203 + v_mul106
                try store(v_avgfloat107, Double(v_add108))
                let v_value206: Double = try port_llvm_rint_f64(v_add108)
                v_conv109 = truncateInteger(v_value206, Int32.self)
                let v_packetblob110: Int64 = try displaced(v_value2, 16)
                let v_idxprom111: Int64 = Int64(truncatingIfNeeded: v_conv109)
                let v_arrayidx112: Int64 = try displaced(v_packetblob110, addOffset(0, scaled(Int64(v_idxprom111), 8)))
                let v_value211: Int64 = try load(v_arrayidx112, Int64.self)
                let v_call113: Int64 = try port_oggpack_bytes(v_value211)
                v_mul114 = v_call113 &* 8
                (v_this_bits_2, v_choice_4) = (v_mul114, v_conv109)
                block = 22
                continue
            case 22: // if.end115
                let v_min_bitsper116: Int64 = try displaced(v_bms, 32)
                let v_value218: Int64 = try load(v_min_bitsper116, Int64.self)
                let v_cmp117: Bool = v_value218 > 0
                let v_cmp120: Bool = v_this_bits_2 < v_cond
                let v_or_cond153: Bool = v_cmp117 ? v_cmp120 : false
                if v_or_cond153 {
                    (v_this_bits_3, v_choice_5) = (v_this_bits_2, v_choice_4)
                    block = 23
                    continue
                }
                (v_this_bits_5, v_choice_8) = (v_this_bits_2, v_choice_4)
                block = 26
                continue
            case 23: // while.cond123
                let v_minmax_reservoir: Int64 = try displaced(v_bms, 16)
                let v_value231: Int64 = try load(v_minmax_reservoir, Int64.self)
                let v_sub124: Int64 = v_cond &- v_this_bits_3
                let v_sub125: Int64 = v_value231 &- v_sub124
                let v_cmp126: Bool = v_sub125 < 0
                if v_cmp126 {
                    block = 24
                    continue
                }
                (v_this_bits_5, v_choice_8) = (v_this_bits_3, v_choice_5)
                block = 26
                continue
            case 24: // while.body128
                v_inc129 = v_choice_5 &+ 1
                let v_cmp130: Bool = v_inc129 >= 15
                if v_cmp130 {
                    (v_this_bits_5, v_choice_8) = (v_this_bits_3, v_inc129)
                    block = 26
                    continue
                }
                block = 25
                continue
            case 25: // if.end133
                let v_packetblob134: Int64 = try displaced(v_value2, 16)
                let v_idxprom135: Int64 = Int64(truncatingIfNeeded: v_inc129)
                let v_arrayidx136: Int64 = try displaced(v_packetblob134, addOffset(0, scaled(Int64(v_idxprom135), 8)))
                let v_value242: Int64 = try load(v_arrayidx136, Int64.self)
                let v_call137: Int64 = try port_oggpack_bytes(v_value242)
                v_mul138 = v_call137 &* 8
                (v_this_bits_3, v_choice_5) = (v_mul138, v_inc129)
                block = 23
                continue
            case 26: // if.end141
                let v_max_bitsper142: Int64 = try displaced(v_bms, 40)
                let v_value248: Int64 = try load(v_max_bitsper142, Int64.self)
                let v_cmp143: Bool = v_value248 > 0
                let v_cmp146: Bool = v_this_bits_5 > v_cond14
                let v_or_cond154: Bool = v_cmp143 ? v_cmp146 : false
                if v_or_cond154 {
                    (v_this_bits_6, v_choice_9) = (v_this_bits_5, v_choice_8)
                    block = 27
                    continue
                }
                (v_this_bits_8, v_choice_12) = (v_this_bits_5, v_choice_8)
                block = 30
                continue
            case 27: // while.cond149
                let v_minmax_reservoir150: Int64 = try displaced(v_bms, 16)
                let v_value261: Int64 = try load(v_minmax_reservoir150, Int64.self)
                let v_sub151: Int64 = v_this_bits_6 &- v_cond14
                let v_add152: Int64 = v_value261 &+ v_sub151
                let v_reservoir_bits153: Int64 = try displaced(v_bi3, 24)
                let v_value265: Int64 = try load(v_reservoir_bits153, Int64.self)
                let v_cmp154: Bool = v_add152 > v_value265
                if v_cmp154 {
                    block = 28
                    continue
                }
                (v_this_bits_8, v_choice_12) = (v_this_bits_6, v_choice_9)
                block = 30
                continue
            case 28: // while.body156
                v_dec157 = v_choice_9 &+ -1
                let v_cmp158: Bool = v_dec157 < 0
                if v_cmp158 {
                    (v_this_bits_8, v_choice_12) = (v_this_bits_6, v_dec157)
                    block = 30
                    continue
                }
                block = 29
                continue
            case 29: // if.end161
                let v_packetblob162: Int64 = try displaced(v_value2, 16)
                let v_idxprom163: Int64 = Int64(truncatingIfNeeded: v_dec157)
                let v_arrayidx164: Int64 = try displaced(v_packetblob162, addOffset(0, scaled(Int64(v_idxprom163), 8)))
                let v_value274: Int64 = try load(v_arrayidx164, Int64.self)
                let v_call165: Int64 = try port_oggpack_bytes(v_value274)
                v_mul166 = v_call165 &* 8
                (v_this_bits_6, v_choice_9) = (v_mul166, v_dec157)
                block = 27
                continue
            case 30: // if.end169
                let v_cmp170: Bool = v_choice_12 < 0
                if v_cmp170 {
                    block = 31
                    continue
                }
                block = 33
                continue
            case 31: // if.then172
                let v_reservoir_bits173: Int64 = try displaced(v_bi3, 24)
                let v_value284: Int64 = try load(v_reservoir_bits173, Int64.self)
                let v_minmax_reservoir174: Int64 = try displaced(v_bms, 16)
                let v_value286: Int64 = try load(v_minmax_reservoir174, Int64.self)
                let v_sub175: Int64 = v_value284 &- v_value286
                let v_add176: Int64 = v_cond14 &+ v_sub175
                v_div177 = try signedDivision(v_add176, 8, remainder: false)
                let v_choice178: Int64 = try displaced(v_bms, 72)
                try store(v_choice178, Int32(0))
                let v_packetblob179: Int64 = try displaced(v_value2, 16)
                let v_idxprom180: Int64 = Int64(truncatingIfNeeded: 0)
                let v_arrayidx181: Int64 = try displaced(v_packetblob179, addOffset(0, scaled(Int64(v_idxprom180), 8)))
                let v_value295: Int64 = try load(v_arrayidx181, Int64.self)
                let v_call182: Int64 = try port_oggpack_bytes(v_value295)
                let v_cmp183: Bool = v_call182 > v_div177
                if v_cmp183 {
                    block = 32
                    continue
                }
                v_this_bits_10 = v_this_bits_8
                block = 37
                continue
            case 32: // if.then185
                let v_packetblob186: Int64 = try displaced(v_value2, 16)
                let v_idxprom187: Int64 = Int64(truncatingIfNeeded: 0)
                let v_arrayidx188: Int64 = try displaced(v_packetblob186, addOffset(0, scaled(Int64(v_idxprom187), 8)))
                let v_value304: Int64 = try load(v_arrayidx188, Int64.self)
                let v_mul189: Int64 = v_div177 &* 8
                try port_oggpack_writetrunc(v_value304, v_mul189)
                let v_packetblob190: Int64 = try displaced(v_value2, 16)
                let v_idxprom191: Int64 = Int64(truncatingIfNeeded: 0)
                let v_arrayidx192: Int64 = try displaced(v_packetblob190, addOffset(0, scaled(Int64(v_idxprom191), 8)))
                let v_value311: Int64 = try load(v_arrayidx192, Int64.self)
                let v_call193: Int64 = try port_oggpack_bytes(v_value311)
                v_mul194 = v_call193 &* 8
                v_this_bits_10 = v_mul194
                block = 37
                continue
            case 33: // if.else196
                let v_minmax_reservoir197: Int64 = try displaced(v_bms, 16)
                let v_value316: Int64 = try load(v_minmax_reservoir197, Int64.self)
                let v_sub198: Int64 = v_cond &- v_value316
                let v_add199: Int64 = v_sub198 &+ 7
                let v_div200: Int64 = try signedDivision(v_add199, 8, remainder: false)
                let v_cmp201: Bool = v_choice_12 >= 15
                v_spec_select = v_cmp201 ? 14 : v_choice_12
                let v_choice205: Int64 = try displaced(v_bms, 72)
                try store(v_choice205, Int32(v_spec_select))
                let v_packetblob206: Int64 = try displaced(v_value2, 16)
                let v_idxprom207: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                let v_arrayidx208: Int64 = try displaced(v_packetblob206, addOffset(0, scaled(Int64(v_idxprom207), 8)))
                let v_value327: Int64 = try load(v_arrayidx208, Int64.self)
                let v_call209: Int64 = try port_oggpack_bytes(v_value327)
                v_sub210 = v_div200 &- v_call209
                v_minsize_0 = v_sub210
                block = 34
                continue
            case 34: // while.cond211
                v_dec212 = v_minsize_0 &+ -1
                let v_cmp213: Bool = v_minsize_0 > 0
                if v_cmp213 {
                    block = 35
                    continue
                }
                block = 36
                continue
            case 35: // while.body215
                let v_packetblob216: Int64 = try displaced(v_value2, 16)
                let v_idxprom217: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                let v_arrayidx218: Int64 = try displaced(v_packetblob216, addOffset(0, scaled(Int64(v_idxprom217), 8)))
                let v_value341: Int64 = try load(v_arrayidx218, Int64.self)
                try port_oggpack_write(v_value341, 0, 8)
                v_minsize_0 = v_dec212
                block = 34
                continue
            case 36: // while.end219
                let v_packetblob220: Int64 = try displaced(v_value2, 16)
                let v_idxprom221: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                let v_arrayidx222: Int64 = try displaced(v_packetblob220, addOffset(0, scaled(Int64(v_idxprom221), 8)))
                let v_value348: Int64 = try load(v_arrayidx222, Int64.self)
                let v_call223: Int64 = try port_oggpack_bytes(v_value348)
                v_mul224 = v_call223 &* 8
                v_this_bits_10 = v_mul224
                block = 37
                continue
            case 37: // if.end225
                let v_min_bitsper226: Int64 = try displaced(v_bms, 32)
                let v_value354: Int64 = try load(v_min_bitsper226, Int64.self)
                let v_cmp227: Bool = v_value354 > 0
                if v_cmp227 {
                    block = 39
                    continue
                }
                block = 38
                continue
            case 38: // lor.lhs.false
                let v_max_bitsper229: Int64 = try displaced(v_bms, 40)
                let v_value360: Int64 = try load(v_max_bitsper229, Int64.self)
                let v_cmp230: Bool = v_value360 > 0
                if v_cmp230 {
                    block = 39
                    continue
                }
                block = 52
                continue
            case 39: // if.then232
                let v_cmp233: Bool = v_cond14 > 0
                let v_cmp236: Bool = v_this_bits_10 > v_cond14
                let v_or_cond151: Bool = v_cmp233 ? v_cmp236 : false
                if v_or_cond151 {
                    block = 40
                    continue
                }
                block = 41
                continue
            case 40: // if.then238
                let v_sub239: Int64 = v_this_bits_10 &- v_cond14
                let v_minmax_reservoir240: Int64 = try displaced(v_bms, 16)
                let v_value372: Int64 = try load(v_minmax_reservoir240, Int64.self)
                let v_add241: Int64 = v_value372 &+ v_sub239
                try store(v_minmax_reservoir240, Int64(v_add241))
                block = 52
                continue
            case 41: // if.else242
                let v_cmp243: Bool = v_cond > 0
                let v_cmp246: Bool = v_this_bits_10 < v_cond
                let v_or_cond152: Bool = v_cmp243 ? v_cmp246 : false
                if v_or_cond152 {
                    block = 42
                    continue
                }
                block = 43
                continue
            case 42: // if.then248
                let v_sub249: Int64 = v_this_bits_10 &- v_cond
                let v_minmax_reservoir250: Int64 = try displaced(v_bms, 16)
                let v_value384: Int64 = try load(v_minmax_reservoir250, Int64.self)
                let v_add251: Int64 = v_value384 &+ v_sub249
                try store(v_minmax_reservoir250, Int64(v_add251))
                block = 52
                continue
            case 43: // if.else252
                let v_minmax_reservoir253: Int64 = try displaced(v_bms, 16)
                let v_value389: Int64 = try load(v_minmax_reservoir253, Int64.self)
                let v_cmp254: Bool = v_value389 > v_conv20
                if v_cmp254 {
                    block = 44
                    continue
                }
                block = 48
                continue
            case 44: // if.then256
                let v_cmp257: Bool = v_cond14 > 0
                if v_cmp257 {
                    block = 45
                    continue
                }
                block = 47
                continue
            case 45: // if.then259
                let v_sub260: Int64 = v_this_bits_10 &- v_cond14
                let v_minmax_reservoir261: Int64 = try displaced(v_bms, 16)
                let v_value400: Int64 = try load(v_minmax_reservoir261, Int64.self)
                let v_add262: Int64 = v_value400 &+ v_sub260
                try store(v_minmax_reservoir261, Int64(v_add262))
                let v_minmax_reservoir263: Int64 = try displaced(v_bms, 16)
                let v_value404: Int64 = try load(v_minmax_reservoir263, Int64.self)
                let v_cmp264: Bool = v_value404 < v_conv20
                if v_cmp264 {
                    block = 46
                    continue
                }
                block = 52
                continue
            case 46: // if.then266
                let v_minmax_reservoir267: Int64 = try displaced(v_bms, 16)
                try store(v_minmax_reservoir267, Int64(v_conv20))
                block = 52
                continue
            case 47: // if.else269
                let v_minmax_reservoir270: Int64 = try displaced(v_bms, 16)
                try store(v_minmax_reservoir270, Int64(v_conv20))
                block = 52
                continue
            case 48: // if.else272
                let v_cmp273: Bool = v_cond > 0
                if v_cmp273 {
                    block = 49
                    continue
                }
                block = 51
                continue
            case 49: // if.then275
                let v_sub276: Int64 = v_this_bits_10 &- v_cond
                let v_minmax_reservoir277: Int64 = try displaced(v_bms, 16)
                let v_value420: Int64 = try load(v_minmax_reservoir277, Int64.self)
                let v_add278: Int64 = v_value420 &+ v_sub276
                try store(v_minmax_reservoir277, Int64(v_add278))
                let v_minmax_reservoir279: Int64 = try displaced(v_bms, 16)
                let v_value424: Int64 = try load(v_minmax_reservoir279, Int64.self)
                let v_cmp280: Bool = v_value424 > v_conv20
                if v_cmp280 {
                    block = 50
                    continue
                }
                block = 52
                continue
            case 50: // if.then282
                let v_minmax_reservoir283: Int64 = try displaced(v_bms, 16)
                try store(v_minmax_reservoir283, Int64(v_conv20))
                block = 52
                continue
            case 51: // if.else285
                let v_minmax_reservoir286: Int64 = try displaced(v_bms, 16)
                try store(v_minmax_reservoir286, Int64(v_conv20))
                block = 52
                continue
            case 52: // if.end291
                let v_avg_bitsper292: Int64 = try displaced(v_bms, 24)
                let v_value435: Int64 = try load(v_avg_bitsper292, Int64.self)
                let v_cmp293: Bool = v_value435 > 0
                if v_cmp293 {
                    block = 53
                    continue
                }
                v_retval_0 = 0
                block = 57
                continue
            case 53: // if.then295
                let v_W297: Int64 = try displaced(v_vb, 56)
                let v_value440: Int64 = try load(v_W297, Int64.self)
                let v_tobool298: Bool = v_value440 != 0
                if v_tobool298 {
                    block = 54
                    continue
                }
                block = 55
                continue
            case 54: // cond.true299
                let v_avg_bitsper300: Int64 = try displaced(v_bms, 24)
                let v_value446: Int64 = try load(v_avg_bitsper300, Int64.self)
                let v_short_per_long301: Int64 = try displaced(v_bms, 48)
                let v_value448: Int64 = try load(v_short_per_long301, Int64.self)
                v_mul302 = v_value446 &* v_value448
                v_cond306 = v_mul302
                block = 56
                continue
            case 55: // cond.false303
                let v_avg_bitsper304: Int64 = try displaced(v_bms, 24)
                v_value453 = try load(v_avg_bitsper304, Int64.self)
                v_cond306 = v_value453
                block = 56
                continue
            case 56: // cond.end305
                let v_sub307: Int64 = v_this_bits_10 &- v_cond306
                let v_avg_reservoir308: Int64 = try displaced(v_bms, 8)
                let v_value458: Int64 = try load(v_avg_reservoir308, Int64.self)
                let v_add309: Int64 = v_value458 &+ v_sub307
                try store(v_avg_reservoir308, Int64(v_add309))
                v_retval_0 = 0
                block = 57
                continue
            case 57: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_bitrate_clear(_ v_bm: Int64) throws -> Void {
        try port_llvm_memset_p0_i64(v_bm, 0, 80, false)
        return
    }

    @_spi(Port) public func port_vorbis_bitrate_flushpacket(_ v_vd: Int64, _ v_op: Int64) throws -> Int32 {
        var v_bms: Int64 = 0
        var v_choice_0: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value17: Int64 = 0
        var v_value25: Int32 = 0
        var v_value6: Int64 = 0
        let v_backend_state: Int64 = try displaced(v_vd, 136)
        let v_value3: Int64 = try load(v_backend_state, Int64.self)
        v_bms = try displaced(v_value3, 144)
        let v_vb1: Int64 = try displaced(v_bms, 64)
        v_value6 = try load(v_vb1, Int64.self)
        let v_tobool: Bool = v_value6 != 0
        if v_tobool {
            let v_tobool2: Bool = v_op != 0
            if v_tobool2 {
                let v_internal: Int64 = try displaced(v_value6, 184)
                v_value17 = try load(v_internal, Int64.self)
                let v_call: Int32 = try port_vorbis_bitrate_managed(v_value6)
                let v_tobool4: Bool = v_call != 0
                if v_tobool4 {
                    let v_choice6: Int64 = try displaced(v_bms, 72)
                    v_value25 = try load(v_choice6, Int32.self)
                    v_choice_0 = v_value25
                } else {
                    v_choice_0 = 7
                }
                let v_packetblob: Int64 = try displaced(v_value17, 16)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_choice_0)
                let v_arrayidx: Int64 = try displaced(v_packetblob, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value31: Int64 = try load(v_arrayidx, Int64.self)
                let v_call8: Int64 = try port_oggpack_get_buffer(v_value31)
                let v_packet: Int64 = try displaced(v_op, 0)
                try store(v_packet, Int64(v_call8))
                let v_packetblob9: Int64 = try displaced(v_value17, 16)
                let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_choice_0)
                let v_arrayidx11: Int64 = try displaced(v_packetblob9, addOffset(0, scaled(Int64(v_idxprom10), 8)))
                let v_value39: Int64 = try load(v_arrayidx11, Int64.self)
                let v_call12: Int64 = try port_oggpack_bytes(v_value39)
                let v_bytes: Int64 = try displaced(v_op, 8)
                try store(v_bytes, Int64(v_call12))
                let v_b_o_s: Int64 = try displaced(v_op, 16)
                try store(v_b_o_s, Int64(0))
                let v_eofflag: Int64 = try displaced(v_value6, 80)
                let v_value47: Int32 = try load(v_eofflag, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value47)
                let v_e_o_s: Int64 = try displaced(v_op, 24)
                try store(v_e_o_s, Int64(v_conv))
                let v_granulepos: Int64 = try displaced(v_value6, 88)
                let v_value52: Int64 = try load(v_granulepos, Int64.self)
                let v_granulepos13: Int64 = try displaced(v_op, 32)
                try store(v_granulepos13, Int64(v_value52))
                let v_sequence: Int64 = try displaced(v_value6, 96)
                let v_value56: Int64 = try load(v_sequence, Int64.self)
                let v_packetno: Int64 = try displaced(v_op, 40)
                try store(v_packetno, Int64(v_value56))
            } else {
            }
            let v_vb15: Int64 = try displaced(v_bms, 64)
            try store(v_vb15, Int64(0))
            v_retval_0 = 1
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_bitrate_init(_ v_vi: Int64, _ v_bm: Int64) throws -> Void {
        var v_bi1: Int64 = 0
        var v_value3: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value3 = try load(v_codec_setup, Int64.self)
        v_bi1 = try displaced(v_value3, 5440)
        try port_llvm_memset_p0_i64(v_bm, 0, 80, false)
        let v_tobool: Bool = v_bi1 != 0
        if v_tobool {
            let v_reservoir_bits: Int64 = try displaced(v_bi1, 24)
            let v_value13: Int64 = try load(v_reservoir_bits, Int64.self)
            let v_cmp: Bool = v_value13 > 0
            if v_cmp {
                let v_rate: Int64 = try displaced(v_vi, 8)
                let v_value18: Int64 = try load(v_rate, Int64.self)
                let v_blocksizes: Int64 = try displaced(v_value3, 0)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, 0)
                let v_value21: Int64 = try load(v_arrayidx, Int64.self)
                let v_shr: Int64 = v_value21 >> 1
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_shr)
                let v_blocksizes2: Int64 = try displaced(v_value3, 0)
                let v_arrayidx3: Int64 = try displaced(v_blocksizes2, 8)
                let v_value26: Int64 = try load(v_arrayidx3, Int64.self)
                let v_blocksizes4: Int64 = try displaced(v_value3, 0)
                let v_arrayidx5: Int64 = try displaced(v_blocksizes4, 0)
                let v_value29: Int64 = try load(v_arrayidx5, Int64.self)
                let v_div: Int64 = try signedDivision(v_value26, v_value29, remainder: false)
                let v_short_per_long: Int64 = try displaced(v_bm, 48)
                try store(v_short_per_long, Int64(v_div))
                let v_managed: Int64 = try displaced(v_bm, 0)
                try store(v_managed, Int32(1))
                let v_avg_rate: Int64 = try displaced(v_bi1, 0)
                let v_value36: Int64 = try load(v_avg_rate, Int64.self)
                let v_conv6: Double = Double(v_value36)
                let v_mul: Double = Double(bitPattern: 4607182418800017408) * v_conv6
                let v_conv7: Double = Double(v_conv)
                let v_mul8: Double = v_mul * v_conv7
                let v_conv9: Double = Double(v_value18)
                let v_div10: Double = v_mul8 / v_conv9
                let v_value43: Double = try port_llvm_rint_f64(v_div10)
                let v_conv11: Int64 = truncateInteger(v_value43, Int64.self)
                let v_avg_bitsper: Int64 = try displaced(v_bm, 24)
                try store(v_avg_bitsper, Int64(v_conv11))
                let v_min_rate: Int64 = try displaced(v_bi1, 8)
                let v_value49: Int64 = try load(v_min_rate, Int64.self)
                let v_conv12: Double = Double(v_value49)
                let v_mul13: Double = Double(bitPattern: 4607182418800017408) * v_conv12
                let v_conv14: Double = Double(v_conv)
                let v_mul15: Double = v_mul13 * v_conv14
                let v_conv16: Double = Double(v_value18)
                let v_div17: Double = v_mul15 / v_conv16
                let v_value56: Double = try port_llvm_rint_f64(v_div17)
                let v_conv18: Int64 = truncateInteger(v_value56, Int64.self)
                let v_min_bitsper: Int64 = try displaced(v_bm, 32)
                try store(v_min_bitsper, Int64(v_conv18))
                let v_max_rate: Int64 = try displaced(v_bi1, 16)
                let v_value61: Int64 = try load(v_max_rate, Int64.self)
                let v_conv19: Double = Double(v_value61)
                let v_mul20: Double = Double(bitPattern: 4607182418800017408) * v_conv19
                let v_conv21: Double = Double(v_conv)
                let v_mul22: Double = v_mul20 * v_conv21
                let v_conv23: Double = Double(v_value18)
                let v_div24: Double = v_mul22 / v_conv23
                let v_value68: Double = try port_llvm_rint_f64(v_div24)
                let v_conv25: Int64 = truncateInteger(v_value68, Int64.self)
                let v_max_bitsper: Int64 = try displaced(v_bm, 40)
                try store(v_max_bitsper, Int64(v_conv25))
                let v_avgfloat: Int64 = try displaced(v_bm, 56)
                try store(v_avgfloat, Double(Double(bitPattern: 4619567317775286272)))
                let v_reservoir_bits26: Int64 = try displaced(v_bi1, 24)
                let v_value75: Int64 = try load(v_reservoir_bits26, Int64.self)
                let v_conv27: Double = Double(v_value75)
                let v_reservoir_bias: Int64 = try displaced(v_bi1, 32)
                let v_value78: Double = try load(v_reservoir_bias, Double.self)
                let v_mul28: Double = v_conv27 * v_value78
                let v_conv29: Int64 = truncateInteger(v_mul28, Int64.self)
                let v_minmax_reservoir: Int64 = try displaced(v_bm, 16)
                try store(v_minmax_reservoir, Int64(v_conv29))
                let v_avg_reservoir: Int64 = try displaced(v_bm, 8)
                try store(v_avg_reservoir, Int64(v_conv29))
            } else {
            }
        } else {
        }
        return
    }

    @_spi(Port) public func port_vorbis_bitrate_managed(_ v_vb: Int64) throws -> Int32 {
        var v_bms: Int64 = 0
        var v_retval_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vd1: Int64 = try displaced(v_vb, 104)
                let v_value2: Int64 = try load(v_vd1, Int64.self)
                let v_backend_state: Int64 = try displaced(v_value2, 136)
                let v_value4: Int64 = try load(v_backend_state, Int64.self)
                v_bms = try displaced(v_value4, 144)
                let v_tobool: Bool = v_bms != 0
                if v_tobool {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // land.lhs.true
                let v_managed: Int64 = try displaced(v_bms, 0)
                let v_value12: Int32 = try load(v_managed, Int32.self)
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
            default: throw KernelFault.invalidReferenceState
            }
        }
    }
}
