// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/envelope.c
extension Kernel {
    func port__ve_amp(_ v_ve: Int64, _ v_gi: Int64, _ v_data: Int64, _ v_bands: Int64, _ v_filters: Int64) throws -> Int32 {
        var v_acc_0: Float = 0
        var v_add100: Int64 = 0
        var v_add119: Float = 0
        var v_cond: Int32 = 0
        var v_cond143: Float = 0
        var v_cond157: Float = 0
        var v_cond182: Float = 0
        var v_cond196: Float = 0
        var v_conv: Int64 = 0
        var v_conv39: Float = 0
        var v_decay: Int64 = 0
        var v_div4: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_i_3: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc121: Int64 = 0
        var v_inc198: Int64 = 0
        var v_inc232: Int64 = 0
        var v_j_0: Int64 = 0
        var v_mul124: Float = 0
        var v_p_1: Int32 = 0
        var v_penalty_0: Float = 0
        var v_penalty_1: Float = 0
        var v_premax_0: Float = 0
        var v_premin_0: Float = 0
        var v_ret_0: Int32 = 0
        var v_ret_2: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_spec_select128: Int32 = 0
        var v_sub200: Float = 0
        var v_sub201: Float = 0
        var v_val: Int64 = 0
        var v_value11: Float = 0
        var v_value13: Int64 = 0
        var v_value249: Int32 = 0
        var v_value267: Float = 0
        var v_value283: Float = 0
        var v_value318: Float = 0
        var v_value332: Float = 0
        var v_value44: Float = 0
        var v_value94: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_decay = try allocate(scaled(Int64(1), 4))
        stack.append(v_decay)
        v_val = try allocate(scaled(Int64(1), 4))
        stack.append(v_val)
        let v_winlength: Int64 = try displaced(v_ve, 4)
        let v_value8: Int32 = try load(v_winlength, Int32.self)
        v_conv = Int64(truncatingIfNeeded: v_value8)
        let v_minenergy: Int64 = try displaced(v_ve, 12)
        v_value11 = try load(v_minenergy, Float.self)
        let v_mul: Int64 = v_conv &* 4
        v_value13 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value13)
        let v_stretch1: Int64 = try displaced(v_ve, 232)
        let v_value15: Int32 = try load(v_stretch1, Int32.self)
        let v_div: Int32 = try signedDivision(v_value15, 2, remainder: false)
        let v_cmp: Bool = 2 < v_div
        if v_cmp {
            let v_stretch3: Int64 = try displaced(v_ve, 232)
            let v_value23: Int32 = try load(v_stretch3, Int32.self)
            v_div4 = try signedDivision(v_value23, 2, remainder: false)
            v_cond = v_div4
        } else {
            v_cond = 2
        }
        let v_stretch_penalty: Int64 = try displaced(v_gi, 60)
        let v_value28: Float = try load(v_stretch_penalty, Float.self)
        let v_stretch5: Int64 = try displaced(v_ve, 232)
        let v_value30: Int32 = try load(v_stretch5, Int32.self)
        let v_div6: Int32 = try signedDivision(v_value30, 2, remainder: false)
        let v_sub: Int32 = v_div6 &- 2
        let v_conv7: Float = Float(v_sub)
        let v_sub8: Float = v_value28 - v_conv7
        let v_cmp9: Bool = v_sub8 < Float(bitPattern: 0)
        v_penalty_0 = v_cmp9 ? Float(bitPattern: 0) : v_sub8
        let v_stretch_penalty11: Int64 = try displaced(v_gi, 60)
        let v_value38: Float = try load(v_stretch_penalty11, Float.self)
        let v_cmp12: Bool = v_penalty_0 > v_value38
        if v_cmp12 {
            let v_stretch_penalty15: Int64 = try displaced(v_gi, 60)
            v_value44 = try load(v_stretch_penalty15, Float.self)
            v_penalty_1 = v_value44
        } else {
            v_penalty_1 = v_penalty_0
        }
        v_i_0 = 0
        loop5: while true {
            let v_cmp17: Bool = v_i_0 < v_conv
            if v_cmp17 {
                let v_arrayidx: Int64 = try displaced(v_data, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value56: Float = try load(v_arrayidx, Float.self)
                let v_mdct_win: Int64 = try displaced(v_ve, 48)
                let v_value58: Int64 = try load(v_mdct_win, Int64.self)
                let v_arrayidx19: Int64 = try displaced(v_value58, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value60: Float = try load(v_arrayidx19, Float.self)
                let v_mul20: Float = v_value56 * v_value60
                let v_arrayidx21: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_i_0), 4)))
                try store(v_arrayidx21, Float(v_mul20))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop5
            } else {
                break loop5
            }
        }
        let v_mdct: Int64 = try displaced(v_ve, 16)
        try mdctForward(v_mdct, v_value13, v_value13)
        let v_arrayidx22: Int64 = try displaced(v_value13, 0)
        let v_value69: Float = try load(v_arrayidx22, Float.self)
        let v_arrayidx23: Int64 = try displaced(v_value13, 0)
        let v_value71: Float = try load(v_arrayidx23, Float.self)
        let v_mul24: Float = v_value69 * v_value71
        let v_conv25: Double = Double(v_mul24)
        let v_arrayidx26: Int64 = try displaced(v_value13, 4)
        let v_value75: Float = try load(v_arrayidx26, Float.self)
        let v_conv27: Double = Double(v_value75)
        let v_mul28: Double = Double(bitPattern: 4604480259023595110) * v_conv27
        let v_arrayidx29: Int64 = try displaced(v_value13, 4)
        let v_value79: Float = try load(v_arrayidx29, Float.self)
        let v_conv30: Double = Double(v_value79)
        let v_mul31: Double = v_mul28 * v_conv30
        let v_add: Double = v_conv25 + v_mul31
        let v_arrayidx32: Int64 = try displaced(v_value13, 8)
        let v_value84: Float = try load(v_arrayidx32, Float.self)
        let v_conv33: Double = Double(v_value84)
        let v_mul34: Double = Double(bitPattern: 4596373779694328218) * v_conv33
        let v_arrayidx35: Int64 = try displaced(v_value13, 8)
        let v_value88: Float = try load(v_arrayidx35, Float.self)
        let v_conv36: Double = Double(v_value88)
        let v_mul37: Double = v_mul34 * v_conv36
        let v_add38: Double = v_add + v_mul37
        v_conv39 = Float(v_add38)
        let v_nearptr: Int64 = try displaced(v_filters, 140)
        v_value94 = try load(v_nearptr, Int32.self)
        let v_cmp40: Bool = v_value94 == 0
        if v_cmp40 {
            let v_nearDC_partialacc: Int64 = try displaced(v_filters, 136)
            let v_value100: Float = try load(v_nearDC_partialacc, Float.self)
            let v_add43: Float = v_value100 + v_conv39
            let v_nearDC_acc: Int64 = try displaced(v_filters, 132)
            try store(v_nearDC_acc, Float(v_add43))
            try store(v_decay, Float(v_add43))
            let v_nearDC_partialacc44: Int64 = try displaced(v_filters, 136)
            try store(v_nearDC_partialacc44, Float(v_conv39))
        } else {
            let v_nearDC_acc45: Int64 = try displaced(v_filters, 132)
            let v_value110: Float = try load(v_nearDC_acc45, Float.self)
            let v_add46: Float = v_value110 + v_conv39
            try store(v_nearDC_acc45, Float(v_add46))
            try store(v_decay, Float(v_add46))
            let v_nearDC_partialacc47: Int64 = try displaced(v_filters, 136)
            let v_value115: Float = try load(v_nearDC_partialacc47, Float.self)
            let v_add48: Float = v_value115 + v_conv39
            try store(v_nearDC_partialacc47, Float(v_add48))
        }
        let v_nearDC: Int64 = try displaced(v_filters, 72)
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_value94)
        let v_arrayidx50: Int64 = try displaced(v_nearDC, addOffset(0, scaled(Int64(v_idxprom), 4)))
        let v_value122: Float = try load(v_arrayidx50, Float.self)
        let v_nearDC_acc51: Int64 = try displaced(v_filters, 132)
        let v_value124: Float = try load(v_nearDC_acc51, Float.self)
        let v_sub52: Float = v_value124 - v_value122
        try store(v_nearDC_acc51, Float(v_sub52))
        let v_nearDC53: Int64 = try displaced(v_filters, 72)
        let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_value94)
        let v_arrayidx55: Int64 = try displaced(v_nearDC53, addOffset(0, scaled(Int64(v_idxprom54), 4)))
        try store(v_arrayidx55, Float(v_conv39))
        let v_value131: Float = try load(v_decay, Float.self)
        let v_conv56: Double = Double(v_value131)
        let v_mul57: Double = v_conv56 * Double(bitPattern: 4589168020290535424)
        let v_conv58: Float = Float(v_mul57)
        try store(v_decay, Float(v_conv58))
        let v_nearptr59: Int64 = try displaced(v_filters, 140)
        let v_value137: Int32 = try load(v_nearptr59, Int32.self)
        let v_inc60: Int32 = v_value137 &+ 1
        try store(v_nearptr59, Int32(v_inc60))
        let v_nearptr61: Int64 = try displaced(v_filters, 140)
        let v_value141: Int32 = try load(v_nearptr61, Int32.self)
        let v_cmp62: Bool = v_value141 >= 15
        if v_cmp62 {
            let v_nearptr65: Int64 = try displaced(v_filters, 140)
            try store(v_nearptr65, Int32(0))
        } else {
        }
        let v_call: Float = try port_todB(v_decay)
        let v_conv67: Double = Double(v_call)
        let v_mul68: Double = v_conv67 * Double(bitPattern: 4602678819172646912)
        let v_sub69: Double = v_mul68 - Double(bitPattern: 4624633867356078080)
        let v_conv70: Float = Float(v_sub69)
        try store(v_decay, Float(v_conv70))
        v_i_1 = 0
        loop13: while true {
            let v_div72: Int64 = try signedDivision(v_conv, 2, remainder: false)
            let v_cmp73: Bool = v_i_1 < v_div72
            if v_cmp73 {
                let v_arrayidx76: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value167: Float = try load(v_arrayidx76, Float.self)
                let v_arrayidx77: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value169: Float = try load(v_arrayidx77, Float.self)
                let v_mul78: Float = v_value167 * v_value169
                let v_add79: Int64 = v_i_1 &+ 1
                let v_arrayidx80: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_add79), 4)))
                let v_value173: Float = try load(v_arrayidx80, Float.self)
                let v_add81: Int64 = v_i_1 &+ 1
                let v_arrayidx82: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_add81), 4)))
                let v_value176: Float = try load(v_arrayidx82, Float.self)
                let v_mul83: Float = v_value173 * v_value176
                let v_add84: Float = v_mul78 + v_mul83
                try store(v_val, Float(v_add84))
                let v_call85: Float = try port_todB(v_val)
                let v_mul86: Float = v_call85 * Float(bitPattern: 1056964608)
                try store(v_val, Float(v_mul86))
                let v_value183: Float = try load(v_val, Float.self)
                let v_value184: Float = try load(v_decay, Float.self)
                let v_cmp87: Bool = v_value183 < v_value184
                if v_cmp87 {
                    let v_value189: Float = try load(v_decay, Float.self)
                    try store(v_val, Float(v_value189))
                } else {
                }
                let v_value192: Float = try load(v_val, Float.self)
                let v_cmp91: Bool = v_value192 < v_value11
                if v_cmp91 {
                    try store(v_val, Float(v_value11))
                } else {
                }
                let v_value198: Float = try load(v_val, Float.self)
                let v_shr: Int64 = v_i_1 >> 1
                let v_arrayidx95: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_shr), 4)))
                try store(v_arrayidx95, Float(v_value198))
                let v_value202: Float = try load(v_decay, Float.self)
                let v_conv96: Double = Double(v_value202)
                let v_sub97: Double = v_conv96 - Double(bitPattern: 4620693217682128896)
                let v_conv98: Float = Float(v_sub97)
                try store(v_decay, Float(v_conv98))
                v_add100 = v_i_1 &+ 2
                v_i_1 = v_add100
                continue loop13
            } else {
                (v_j_0, v_ret_0) = (0, 0)
                break loop13
            }
        }
        loop19: while true {
            let v_cmp103: Bool = v_j_0 < 7
            if v_cmp103 {
                (v_acc_0, v_i_2) = (Float(bitPattern: 0), 0)
                loop20: while true {
                    let v_arrayidx107: Int64 = try displaced(v_bands, addOffset(0, scaled(Int64(v_j_0), 24)))
                    let v_end: Int64 = try displaced(v_arrayidx107, 4)
                    let v_value224: Int32 = try load(v_end, Int32.self)
                    let v_conv108: Int64 = Int64(truncatingIfNeeded: v_value224)
                    let v_cmp109: Bool = v_i_2 < v_conv108
                    if v_cmp109 {
                        let v_arrayidx112: Int64 = try displaced(v_bands, addOffset(0, scaled(Int64(v_j_0), 24)))
                        let v_begin: Int64 = try displaced(v_arrayidx112, 0)
                        let v_value231: Int32 = try load(v_begin, Int32.self)
                        let v_conv113: Int64 = Int64(truncatingIfNeeded: v_value231)
                        let v_add114: Int64 = v_i_2 &+ v_conv113
                        let v_arrayidx115: Int64 = try displaced(v_value13, addOffset(0, scaled(Int64(v_add114), 4)))
                        let v_value235: Float = try load(v_arrayidx115, Float.self)
                        let v_arrayidx116: Int64 = try displaced(v_bands, addOffset(0, scaled(Int64(v_j_0), 24)))
                        let v_window: Int64 = try displaced(v_arrayidx116, 8)
                        let v_value238: Int64 = try load(v_window, Int64.self)
                        let v_arrayidx117: Int64 = try displaced(v_value238, addOffset(0, scaled(Int64(v_i_2), 4)))
                        let v_value240: Float = try load(v_arrayidx117, Float.self)
                        let v_mul118: Float = v_value235 * v_value240
                        v_add119 = v_acc_0 + v_mul118
                        v_inc121 = v_i_2 &+ 1
                        (v_acc_0, v_i_2) = (v_add119, v_inc121)
                        continue loop20
                    } else {
                        break loop20
                    }
                }
                let v_arrayidx123: Int64 = try displaced(v_bands, addOffset(0, scaled(Int64(v_j_0), 24)))
                let v_total: Int64 = try displaced(v_arrayidx123, 16)
                let v_value245: Float = try load(v_total, Float.self)
                v_mul124 = v_acc_0 * v_value245
                let v_arrayidx125: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                let v_ampptr: Int64 = try displaced(v_arrayidx125, 68)
                v_value249 = try load(v_ampptr, Int32.self)
                let v_dec: Int32 = v_value249 &+ -1
                let v_cmp126: Bool = v_dec < 0
                let v_add129: Int32 = v_dec &+ 17
                v_spec_select = v_cmp126 ? v_add129 : v_dec
                let v_arrayidx131: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                let v_ampbuf: Int64 = try displaced(v_arrayidx131, 0)
                let v_idxprom132: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                let v_arrayidx133: Int64 = try displaced(v_ampbuf, addOffset(0, scaled(Int64(v_idxprom132), 4)))
                let v_value258: Float = try load(v_arrayidx133, Float.self)
                let v_cmp134: Bool = v_mul124 < v_value258
                if v_cmp134 {
                    let v_arrayidx137: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                    let v_ampbuf138: Int64 = try displaced(v_arrayidx137, 0)
                    let v_idxprom139: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                    let v_arrayidx140: Int64 = try displaced(v_ampbuf138, addOffset(0, scaled(Int64(v_idxprom139), 4)))
                    v_value267 = try load(v_arrayidx140, Float.self)
                    v_cond143 = v_value267
                } else {
                    v_cond143 = v_mul124
                }
                let v_arrayidx144: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                let v_ampbuf145: Int64 = try displaced(v_arrayidx144, 0)
                let v_idxprom146: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                let v_arrayidx147: Int64 = try displaced(v_ampbuf145, addOffset(0, scaled(Int64(v_idxprom146), 4)))
                let v_value274: Float = try load(v_arrayidx147, Float.self)
                let v_cmp148: Bool = v_mul124 > v_value274
                if v_cmp148 {
                    let v_arrayidx151: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                    let v_ampbuf152: Int64 = try displaced(v_arrayidx151, 0)
                    let v_idxprom153: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                    let v_arrayidx154: Int64 = try displaced(v_ampbuf152, addOffset(0, scaled(Int64(v_idxprom153), 4)))
                    v_value283 = try load(v_arrayidx154, Float.self)
                    v_cond157 = v_value283
                } else {
                    v_cond157 = v_mul124
                }
                (v_p_1, v_i_3, v_premax_0, v_premin_0) = (v_spec_select, 0, Float(bitPattern: 3351465856), Float(bitPattern: 1203982208))
                loop27: while true {
                    let v_conv159: Int64 = Int64(truncatingIfNeeded: v_cond)
                    let v_cmp160: Bool = v_i_3 < v_conv159
                    if v_cmp160 {
                        let v_dec163: Int32 = v_p_1 &+ -1
                        let v_cmp164: Bool = v_dec163 < 0
                        let v_add167: Int32 = v_dec163 &+ 17
                        v_spec_select128 = v_cmp164 ? v_add167 : v_dec163
                        let v_arrayidx169: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                        let v_ampbuf170: Int64 = try displaced(v_arrayidx169, 0)
                        let v_idxprom171: Int64 = Int64(truncatingIfNeeded: v_spec_select128)
                        let v_arrayidx172: Int64 = try displaced(v_ampbuf170, addOffset(0, scaled(Int64(v_idxprom171), 4)))
                        let v_value309: Float = try load(v_arrayidx172, Float.self)
                        let v_cmp173: Bool = v_premax_0 < v_value309
                        if v_cmp173 {
                            let v_arrayidx176: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                            let v_ampbuf177: Int64 = try displaced(v_arrayidx176, 0)
                            let v_idxprom178: Int64 = Int64(truncatingIfNeeded: v_spec_select128)
                            let v_arrayidx179: Int64 = try displaced(v_ampbuf177, addOffset(0, scaled(Int64(v_idxprom178), 4)))
                            v_value318 = try load(v_arrayidx179, Float.self)
                            v_cond182 = v_value318
                        } else {
                            v_cond182 = v_premax_0
                        }
                        let v_arrayidx183: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                        let v_ampbuf184: Int64 = try displaced(v_arrayidx183, 0)
                        let v_idxprom185: Int64 = Int64(truncatingIfNeeded: v_spec_select128)
                        let v_arrayidx186: Int64 = try displaced(v_ampbuf184, addOffset(0, scaled(Int64(v_idxprom185), 4)))
                        let v_value324: Float = try load(v_arrayidx186, Float.self)
                        let v_cmp187: Bool = v_premin_0 > v_value324
                        if v_cmp187 {
                            let v_arrayidx190: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                            let v_ampbuf191: Int64 = try displaced(v_arrayidx190, 0)
                            let v_idxprom192: Int64 = Int64(truncatingIfNeeded: v_spec_select128)
                            let v_arrayidx193: Int64 = try displaced(v_ampbuf191, addOffset(0, scaled(Int64(v_idxprom192), 4)))
                            v_value332 = try load(v_arrayidx193, Float.self)
                            v_cond196 = v_value332
                        } else {
                            v_cond196 = v_premin_0
                        }
                        v_inc198 = v_i_3 &+ 1
                        (v_p_1, v_i_3, v_premax_0, v_premin_0) = (v_spec_select128, v_inc198, v_cond182, v_cond196)
                        continue loop27
                    } else {
                        break loop27
                    }
                }
                v_sub200 = v_cond157 - v_premin_0
                v_sub201 = v_cond143 - v_premax_0
                let v_arrayidx202: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                let v_ampbuf203: Int64 = try displaced(v_arrayidx202, 0)
                let v_idxprom204: Int64 = Int64(truncatingIfNeeded: v_value249)
                let v_arrayidx205: Int64 = try displaced(v_ampbuf203, addOffset(0, scaled(Int64(v_idxprom204), 4)))
                try store(v_arrayidx205, Float(v_mul124))
                let v_arrayidx206: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                let v_ampptr207: Int64 = try displaced(v_arrayidx206, 68)
                let v_value344: Int32 = try load(v_ampptr207, Int32.self)
                let v_inc208: Int32 = v_value344 &+ 1
                try store(v_ampptr207, Int32(v_inc208))
                let v_arrayidx209: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                let v_ampptr210: Int64 = try displaced(v_arrayidx209, 68)
                let v_value349: Int32 = try load(v_ampptr210, Int32.self)
                let v_cmp211: Bool = v_value349 >= 17
                if v_cmp211 {
                    let v_arrayidx214: Int64 = try displaced(v_filters, addOffset(0, scaled(Int64(v_j_0), 144)))
                    let v_ampptr215: Int64 = try displaced(v_arrayidx214, 68)
                    try store(v_ampptr215, Int32(0))
                } else {
                }
                let v_preecho_thresh: Int64 = try displaced(v_gi, 4)
                let v_arrayidx217: Int64 = try displaced(v_preecho_thresh, addOffset(0, scaled(Int64(v_j_0), 4)))
                let v_value359: Float = try load(v_arrayidx217, Float.self)
                let v_add218: Float = v_value359 + v_penalty_1
                let v_cmp219: Bool = v_sub201 > v_add218
                let v_or: Int32 = v_ret_0 | 1
                let v_or222: Int32 = v_or | 4
                let v_ret_1: Int32 = v_cmp219 ? v_or222 : v_ret_0
                let v_postecho_thresh: Int64 = try displaced(v_gi, 32)
                let v_arrayidx224: Int64 = try displaced(v_postecho_thresh, addOffset(0, scaled(Int64(v_j_0), 4)))
                let v_value367: Float = try load(v_arrayidx224, Float.self)
                let v_sub225: Float = v_value367 - v_penalty_1
                let v_cmp226: Bool = v_sub200 < v_sub225
                let v_or229: Int32 = v_ret_1 | 2
                v_ret_2 = v_cmp226 ? v_or229 : v_ret_1
                v_inc232 = v_j_0 &+ 1
                (v_j_0, v_ret_0) = (v_inc232, v_ret_2)
                continue loop19
            } else {
                break loop19
            }
        }
        return v_ret_0
    }

    func port__ve_envelope_clear(_ v_e: Int64) throws -> Void {
        envelopeAmplitudePlans.removeValue(forKey: v_e)
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        let v_mdct: Int64 = try displaced(v_e, 16)
        try port_mdct_clear(v_mdct)
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < 7
            if v_cmp {
                let v_band: Int64 = try displaced(v_e, 56)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_band, addOffset(0, scaled(Int64(v_idxprom), 24)))
                let v_window: Int64 = try displaced(v_arrayidx, 8)
                let v_value17: Int64 = try load(v_window, Int64.self)
                try port_free(v_value17)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        let v_mdct_win: Int64 = try displaced(v_e, 48)
        let v_value22: Int64 = try load(v_mdct_win, Int64.self)
        try port_free(v_value22)
        let v_filter: Int64 = try displaced(v_e, 224)
        let v_value25: Int64 = try load(v_filter, Int64.self)
        try port_free(v_value25)
        let v_mark: Int64 = try displaced(v_e, 240)
        let v_value28: Int64 = try load(v_mark, Int64.self)
        try port_free(v_value28)
        try port_llvm_memset_p0_i64(v_e, 0, 280, false)
        return
    }

    func port__ve_envelope_init(_ v_e: Int64, _ v_vi: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc111: Int32 = 0
        var v_inc97: Int32 = 0
        var v_j_0: Int32 = 0
        var v_value137: Int32 = 0
        var v_value6: Int32 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value3: Int64 = try load(v_codec_setup, Int64.self)
        let v_psy_g_param: Int64 = try displaced(v_value3, 4944)
        let v_channels: Int64 = try displaced(v_vi, 4)
        v_value6 = try load(v_channels, Int32.self)
        let v_winlength: Int64 = try displaced(v_e, 4)
        try store(v_winlength, Int32(128))
        let v_searchstep: Int64 = try displaced(v_e, 8)
        try store(v_searchstep, Int32(64))
        let v_preecho_minenergy: Int64 = try displaced(v_psy_g_param, 64)
        let v_value12: Float = try load(v_preecho_minenergy, Float.self)
        let v_minenergy: Int64 = try displaced(v_e, 12)
        try store(v_minenergy, Float(v_value12))
        let v_ch1: Int64 = try displaced(v_e, 0)
        try store(v_ch1, Int32(v_value6))
        let v_storage: Int64 = try displaced(v_e, 248)
        try store(v_storage, Int64(128))
        let v_blocksizes: Int64 = try displaced(v_value3, 0)
        let v_arrayidx: Int64 = try displaced(v_blocksizes, 8)
        let v_value21: Int64 = try load(v_arrayidx, Int64.self)
        let v_div: Int64 = try signedDivision(v_value21, 2, remainder: false)
        let v_cursor: Int64 = try displaced(v_e, 272)
        try store(v_cursor, Int64(v_div))
        let v_conv: Int64 = Int64(truncatingIfNeeded: 128)
        let v_call: Int64 = try port_calloc(v_conv, 4)
        let v_mdct_win: Int64 = try displaced(v_e, 48)
        try store(v_mdct_win, Int64(v_call))
        let v_mdct: Int64 = try displaced(v_e, 16)
        try port_mdct_init(v_mdct, 128)
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < 128
            if v_cmp {
                let v_conv3: Double = Double(v_i_0)
                let v_conv4: Double = Double(128)
                let v_sub: Double = v_conv4 - Double(bitPattern: 4607182418800017408)
                let v_div5: Double = v_conv3 / v_sub
                let v_mul: Double = v_div5 * Double(bitPattern: 4614256656552045848)
                let v_call6: Double = try port_sin(v_mul)
                let v_conv7: Float = Float(v_call6)
                let v_mdct_win8: Int64 = try displaced(v_e, 48)
                let v_value51: Int64 = try load(v_mdct_win8, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx9: Int64 = try displaced(v_value51, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx9, Float(v_conv7))
                let v_mdct_win10: Int64 = try displaced(v_e, 48)
                let v_value56: Int64 = try load(v_mdct_win10, Int64.self)
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx12: Int64 = try displaced(v_value56, addOffset(0, scaled(Int64(v_idxprom11), 4)))
                let v_value59: Float = try load(v_arrayidx12, Float.self)
                let v_mdct_win13: Int64 = try displaced(v_e, 48)
                let v_value61: Int64 = try load(v_mdct_win13, Int64.self)
                let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx15: Int64 = try displaced(v_value61, addOffset(0, scaled(Int64(v_idxprom14), 4)))
                let v_value64: Float = try load(v_arrayidx15, Float.self)
                let v_mul16: Float = v_value64 * v_value59
                try store(v_arrayidx15, Float(v_mul16))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        let v_band: Int64 = try displaced(v_e, 56)
        let v_arrayidx17: Int64 = try displaced(v_band, 0)
        let v_begin: Int64 = try displaced(v_arrayidx17, 0)
        try store(v_begin, Int32(2))
        let v_band18: Int64 = try displaced(v_e, 56)
        let v_arrayidx19: Int64 = try displaced(v_band18, 0)
        let v_end: Int64 = try displaced(v_arrayidx19, 4)
        try store(v_end, Int32(4))
        let v_band20: Int64 = try displaced(v_e, 56)
        let v_arrayidx21: Int64 = try displaced(v_band20, 24)
        let v_begin22: Int64 = try displaced(v_arrayidx21, 0)
        try store(v_begin22, Int32(4))
        let v_band23: Int64 = try displaced(v_e, 56)
        let v_arrayidx24: Int64 = try displaced(v_band23, 24)
        let v_end25: Int64 = try displaced(v_arrayidx24, 4)
        try store(v_end25, Int32(5))
        let v_band26: Int64 = try displaced(v_e, 56)
        let v_arrayidx27: Int64 = try displaced(v_band26, 48)
        let v_begin28: Int64 = try displaced(v_arrayidx27, 0)
        try store(v_begin28, Int32(6))
        let v_band29: Int64 = try displaced(v_e, 56)
        let v_arrayidx30: Int64 = try displaced(v_band29, 48)
        let v_end31: Int64 = try displaced(v_arrayidx30, 4)
        try store(v_end31, Int32(6))
        let v_band32: Int64 = try displaced(v_e, 56)
        let v_arrayidx33: Int64 = try displaced(v_band32, 72)
        let v_begin34: Int64 = try displaced(v_arrayidx33, 0)
        try store(v_begin34, Int32(9))
        let v_band35: Int64 = try displaced(v_e, 56)
        let v_arrayidx36: Int64 = try displaced(v_band35, 72)
        let v_end37: Int64 = try displaced(v_arrayidx36, 4)
        try store(v_end37, Int32(8))
        let v_band38: Int64 = try displaced(v_e, 56)
        let v_arrayidx39: Int64 = try displaced(v_band38, 96)
        let v_begin40: Int64 = try displaced(v_arrayidx39, 0)
        try store(v_begin40, Int32(13))
        let v_band41: Int64 = try displaced(v_e, 56)
        let v_arrayidx42: Int64 = try displaced(v_band41, 96)
        let v_end43: Int64 = try displaced(v_arrayidx42, 4)
        try store(v_end43, Int32(8))
        let v_band44: Int64 = try displaced(v_e, 56)
        let v_arrayidx45: Int64 = try displaced(v_band44, 120)
        let v_begin46: Int64 = try displaced(v_arrayidx45, 0)
        try store(v_begin46, Int32(17))
        let v_band47: Int64 = try displaced(v_e, 56)
        let v_arrayidx48: Int64 = try displaced(v_band47, 120)
        let v_end49: Int64 = try displaced(v_arrayidx48, 4)
        try store(v_end49, Int32(8))
        let v_band50: Int64 = try displaced(v_e, 56)
        let v_arrayidx51: Int64 = try displaced(v_band50, 144)
        let v_begin52: Int64 = try displaced(v_arrayidx51, 0)
        try store(v_begin52, Int32(22))
        let v_band53: Int64 = try displaced(v_e, 56)
        let v_arrayidx54: Int64 = try displaced(v_band53, 144)
        let v_end55: Int64 = try displaced(v_arrayidx54, 4)
        try store(v_end55, Int32(8))
        v_j_0 = 0
        loop4: while true {
            let v_cmp57: Bool = v_j_0 < 7
            if v_cmp57 {
                let v_band60: Int64 = try displaced(v_e, 56)
                let v_idxprom61: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx62: Int64 = try displaced(v_band60, addOffset(0, scaled(Int64(v_idxprom61), 24)))
                let v_end63: Int64 = try displaced(v_arrayidx62, 4)
                v_value137 = try load(v_end63, Int32.self)
                let v_conv64: Int64 = Int64(truncatingIfNeeded: v_value137)
                let v_mul65: Int64 = v_conv64 &* 4
                let v_call66: Int64 = try port_malloc(v_mul65)
                let v_band67: Int64 = try displaced(v_e, 56)
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx69: Int64 = try displaced(v_band67, addOffset(0, scaled(Int64(v_idxprom68), 24)))
                let v_window: Int64 = try displaced(v_arrayidx69, 8)
                try store(v_window, Int64(v_call66))
                v_i_1 = 0
                loop6: while true {
                    let v_cmp71: Bool = v_i_1 < v_value137
                    if v_cmp71 {
                        let v_conv74: Double = Double(v_i_1)
                        let v_add: Double = v_conv74 + Double(bitPattern: 4602678819172646912)
                        let v_conv75: Double = Double(v_value137)
                        let v_div76: Double = v_add / v_conv75
                        let v_mul77: Double = v_div76 * Double(bitPattern: 4614256656552045848)
                        let v_call78: Double = try port_sin(v_mul77)
                        let v_conv79: Float = Float(v_call78)
                        let v_band80: Int64 = try displaced(v_e, 56)
                        let v_idxprom81: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx82: Int64 = try displaced(v_band80, addOffset(0, scaled(Int64(v_idxprom81), 24)))
                        let v_window83: Int64 = try displaced(v_arrayidx82, 8)
                        let v_value165: Int64 = try load(v_window83, Int64.self)
                        let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx85: Int64 = try displaced(v_value165, addOffset(0, scaled(Int64(v_idxprom84), 4)))
                        try store(v_arrayidx85, Float(v_conv79))
                        let v_band86: Int64 = try displaced(v_e, 56)
                        let v_idxprom87: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx88: Int64 = try displaced(v_band86, addOffset(0, scaled(Int64(v_idxprom87), 24)))
                        let v_window89: Int64 = try displaced(v_arrayidx88, 8)
                        let v_value173: Int64 = try load(v_window89, Int64.self)
                        let v_idxprom90: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx91: Int64 = try displaced(v_value173, addOffset(0, scaled(Int64(v_idxprom90), 4)))
                        let v_value176: Float = try load(v_arrayidx91, Float.self)
                        let v_band92: Int64 = try displaced(v_e, 56)
                        let v_idxprom93: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx94: Int64 = try displaced(v_band92, addOffset(0, scaled(Int64(v_idxprom93), 24)))
                        let v_total: Int64 = try displaced(v_arrayidx94, 16)
                        let v_value181: Float = try load(v_total, Float.self)
                        let v_add95: Float = v_value181 + v_value176
                        try store(v_total, Float(v_add95))
                        v_inc97 = v_i_1 &+ 1
                        v_i_1 = v_inc97
                        continue loop6
                    } else {
                        break loop6
                    }
                }
                let v_band99: Int64 = try displaced(v_e, 56)
                let v_idxprom100: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx101: Int64 = try displaced(v_band99, addOffset(0, scaled(Int64(v_idxprom100), 24)))
                let v_total102: Int64 = try displaced(v_arrayidx101, 16)
                let v_value189: Float = try load(v_total102, Float.self)
                let v_conv103: Double = Double(v_value189)
                let v_div104: Double = Double(bitPattern: 4607182418800017408) / v_conv103
                let v_conv105: Float = Float(v_div104)
                let v_band106: Int64 = try displaced(v_e, 56)
                let v_idxprom107: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx108: Int64 = try displaced(v_band106, addOffset(0, scaled(Int64(v_idxprom107), 24)))
                let v_total109: Int64 = try displaced(v_arrayidx108, 16)
                try store(v_total109, Float(v_conv105))
                v_inc111 = v_j_0 &+ 1
                v_j_0 = v_inc111
                continue loop4
            } else {
                break loop4
            }
        }
        let v_mul113: Int32 = 7 &* v_value6
        let v_conv114: Int64 = Int64(truncatingIfNeeded: v_mul113)
        let v_call115: Int64 = try port_calloc(v_conv114, 144)
        let v_filter: Int64 = try displaced(v_e, 224)
        try store(v_filter, Int64(v_call115))
        let v_storage116: Int64 = try displaced(v_e, 248)
        let v_value205: Int64 = try load(v_storage116, Int64.self)
        let v_call117: Int64 = try port_calloc(v_value205, 4)
        let v_mark: Int64 = try displaced(v_e, 240)
        try store(v_mark, Int64(v_call117))
        return
    }

    func port__ve_envelope_mark(_ v_v: Int64) throws -> Int32 {
        var v_add: Int64 = 0
        var v_add16: Int64 = 0
        var v_add24: Int64 = 0
        var v_beginW_0: Int64 = 0
        var v_div29: Int64 = 0
        var v_div32: Int64 = 0
        var v_endW_0: Int64 = 0
        var v_i_0: Int64 = 0
        var v_inc: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_sub: Int64 = 0
        var v_sub12: Int64 = 0
        var v_sub20: Int64 = 0
        var v_value4: Int64 = 0
        var v_value8: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_backend_state: Int64 = try displaced(v_v, 136)
                let v_value2: Int64 = try load(v_backend_state, Int64.self)
                let v_ve1: Int64 = try displaced(v_value2, 0)
                v_value4 = try load(v_ve1, Int64.self)
                let v_vi2: Int64 = try displaced(v_v, 8)
                let v_value6: Int64 = try load(v_vi2, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value6, 48)
                v_value8 = try load(v_codec_setup, Int64.self)
                let v_centerW3: Int64 = try displaced(v_v, 80)
                let v_value10: Int64 = try load(v_centerW3, Int64.self)
                let v_blocksizes: Int64 = try displaced(v_value8, 0)
                let v_W: Int64 = try displaced(v_v, 64)
                let v_value13: Int64 = try load(v_W, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value13), 8)))
                let v_value15: Int64 = try load(v_arrayidx, Int64.self)
                let v_div: Int64 = try signedDivision(v_value15, 4, remainder: false)
                v_sub = v_value10 &- v_div
                let v_blocksizes4: Int64 = try displaced(v_value8, 0)
                let v_W5: Int64 = try displaced(v_v, 64)
                let v_value20: Int64 = try load(v_W5, Int64.self)
                let v_arrayidx6: Int64 = try displaced(v_blocksizes4, addOffset(0, scaled(Int64(v_value20), 8)))
                let v_value22: Int64 = try load(v_arrayidx6, Int64.self)
                let v_div7: Int64 = try signedDivision(v_value22, 4, remainder: false)
                v_add = v_value10 &+ v_div7
                let v_W8: Int64 = try displaced(v_v, 64)
                let v_value26: Int64 = try load(v_W8, Int64.self)
                let v_tobool: Bool = v_value26 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // if.then
                let v_blocksizes9: Int64 = try displaced(v_value8, 0)
                let v_lW: Int64 = try displaced(v_v, 56)
                let v_value34: Int64 = try load(v_lW, Int64.self)
                let v_arrayidx10: Int64 = try displaced(v_blocksizes9, addOffset(0, scaled(Int64(v_value34), 8)))
                let v_value36: Int64 = try load(v_arrayidx10, Int64.self)
                let v_div11: Int64 = try signedDivision(v_value36, 4, remainder: false)
                v_sub12 = v_sub &- v_div11
                let v_blocksizes13: Int64 = try displaced(v_value8, 0)
                let v_nW: Int64 = try displaced(v_v, 72)
                let v_value41: Int64 = try load(v_nW, Int64.self)
                let v_arrayidx14: Int64 = try displaced(v_blocksizes13, addOffset(0, scaled(Int64(v_value41), 8)))
                let v_value43: Int64 = try load(v_arrayidx14, Int64.self)
                let v_div15: Int64 = try signedDivision(v_value43, 4, remainder: false)
                v_add16 = v_add &+ v_div15
                (v_endW_0, v_beginW_0) = (v_add16, v_sub12)
                block = 3
                continue
            case 2: // if.else
                let v_blocksizes17: Int64 = try displaced(v_value8, 0)
                let v_arrayidx18: Int64 = try displaced(v_blocksizes17, 0)
                let v_value50: Int64 = try load(v_arrayidx18, Int64.self)
                let v_div19: Int64 = try signedDivision(v_value50, 4, remainder: false)
                v_sub20 = v_sub &- v_div19
                let v_blocksizes21: Int64 = try displaced(v_value8, 0)
                let v_arrayidx22: Int64 = try displaced(v_blocksizes21, 0)
                let v_value55: Int64 = try load(v_arrayidx22, Int64.self)
                let v_div23: Int64 = try signedDivision(v_value55, 4, remainder: false)
                v_add24 = v_add &+ v_div23
                (v_endW_0, v_beginW_0) = (v_add24, v_sub20)
                block = 3
                continue
            case 3: // if.end
                let v_curmark: Int64 = try displaced(v_value4, 264)
                let v_value62: Int64 = try load(v_curmark, Int64.self)
                let v_cmp: Bool = v_value62 >= v_beginW_0
                if v_cmp {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // land.lhs.true
                let v_curmark25: Int64 = try displaced(v_value4, 264)
                let v_value68: Int64 = try load(v_curmark25, Int64.self)
                let v_cmp26: Bool = v_value68 < v_endW_0
                if v_cmp26 {
                    v_retval_0 = 1
                    block = 9
                    continue
                }
                block = 5
                continue
            case 5: // if.end28
                let v_searchstep: Int64 = try displaced(v_value4, 8)
                let v_value73: Int32 = try load(v_searchstep, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value73)
                v_div29 = try signedDivision(v_beginW_0, v_conv, remainder: false)
                let v_searchstep30: Int64 = try displaced(v_value4, 8)
                let v_value77: Int32 = try load(v_searchstep30, Int32.self)
                let v_conv31: Int64 = Int64(truncatingIfNeeded: v_value77)
                v_div32 = try signedDivision(v_endW_0, v_conv31, remainder: false)
                v_i_0 = v_div29
                block = 6
                continue
            case 6: // for.cond
                let v_cmp33: Bool = v_i_0 < v_div32
                if v_cmp33 {
                    block = 7
                    continue
                }
                v_retval_0 = 0
                block = 9
                continue
            case 7: // for.body
                let v_mark: Int64 = try displaced(v_value4, 240)
                let v_value89: Int64 = try load(v_mark, Int64.self)
                let v_arrayidx35: Int64 = try displaced(v_value89, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value91: Int32 = try load(v_arrayidx35, Int32.self)
                let v_tobool36: Bool = v_value91 != 0
                if v_tobool36 {
                    v_retval_0 = 1
                    block = 9
                    continue
                }
                block = 8
                continue
            case 8: // for.inc
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 6
                continue
            case 9: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__ve_envelope_search(_ v_v: Int64) throws -> Int64 {
        if let result = try checkedEnvelopeSearch(v_v) { return result }
        var v__: Int64 = 0
        var v_add118: Int64 = 0
        var v_add88: Int64 = 0
        var v_conv19: Int64 = 0
        var v_i_0: Int64 = 0
        var v_inc41: Int64 = 0
        var v_inc71: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_or: Int32 = 0
        var v_psy_g_param: Int64 = 0
        var v_ret_0: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_spec_select: Int32 = 0
        var v_sub: Int32 = 0
        var v_value158: Int64 = 0
        var v_value177: Int64 = 0
        var v_value4: Int64 = 0
        var v_value9: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vi1: Int64 = try displaced(v_v, 8)
                let v_value2: Int64 = try load(v_vi1, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value2, 48)
                v_value4 = try load(v_codec_setup, Int64.self)
                v_psy_g_param = try displaced(v_value4, 4944)
                let v_backend_state: Int64 = try displaced(v_v, 136)
                let v_value7: Int64 = try load(v_backend_state, Int64.self)
                let v_ve2: Int64 = try displaced(v_value7, 0)
                v_value9 = try load(v_ve2, Int64.self)
                let v_current: Int64 = try displaced(v_value9, 256)
                let v_value11: Int64 = try load(v_current, Int64.self)
                let v_searchstep: Int64 = try displaced(v_value9, 8)
                let v_value13: Int32 = try load(v_searchstep, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value13)
                let v_div: Int64 = try signedDivision(v_value11, v_conv, remainder: false)
                let v_conv3: Int32 = Int32(truncatingIfNeeded: v_div)
                let v_pcm_current: Int64 = try displaced(v_v, 36)
                let v_value18: Int32 = try load(v_pcm_current, Int32.self)
                let v_searchstep4: Int64 = try displaced(v_value9, 8)
                let v_value20: Int32 = try load(v_searchstep4, Int32.self)
                let v_div5: Int32 = try signedDivision(v_value18, v_value20, remainder: false)
                v_sub = v_div5 &- 4
                let v_cmp: Bool = v_conv3 < 0
                v_spec_select = v_cmp ? 0 : v_conv3
                let v_add: Int32 = v_sub &+ 4
                let v_add7: Int32 = v_add &+ 2
                let v_conv8: Int64 = Int64(truncatingIfNeeded: v_add7)
                let v_storage: Int64 = try displaced(v_value9, 248)
                let v_value29: Int64 = try load(v_storage, Int64.self)
                let v_cmp9: Bool = v_conv8 > v_value29
                if v_cmp9 {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // if.then11
                let v_add12: Int32 = v_sub &+ 4
                let v_add13: Int32 = v_add12 &+ 2
                let v_conv14: Int64 = Int64(truncatingIfNeeded: v_add13)
                let v_storage15: Int64 = try displaced(v_value9, 248)
                try store(v_storage15, Int64(v_conv14))
                let v_mark: Int64 = try displaced(v_value9, 240)
                let v_value41: Int64 = try load(v_mark, Int64.self)
                let v_storage16: Int64 = try displaced(v_value9, 248)
                let v_value43: Int64 = try load(v_storage16, Int64.self)
                let v_mul: Int64 = v_value43 &* 4
                let v_call: Int64 = try port_realloc(v_value41, v_mul)
                let v_mark17: Int64 = try displaced(v_value9, 240)
                try store(v_mark17, Int64(v_call))
                block = 2
                continue
            case 2: // if.end18
                v_conv19 = Int64(truncatingIfNeeded: v_spec_select)
                v_j_0 = v_conv19
                block = 3
                continue
            case 3: // for.cond
                let v_conv20: Int64 = Int64(truncatingIfNeeded: v_sub)
                let v_cmp21: Bool = v_j_0 < v_conv20
                if v_cmp21 {
                    block = 4
                    continue
                }
                block = 17
                continue
            case 4: // for.body
                let v_stretch: Int64 = try displaced(v_value9, 232)
                let v_value62: Int32 = try load(v_stretch, Int32.self)
                let v_inc: Int32 = v_value62 &+ 1
                try store(v_stretch, Int32(v_inc))
                let v_stretch23: Int64 = try displaced(v_value9, 232)
                let v_value66: Int32 = try load(v_stretch23, Int32.self)
                let v_cmp24: Bool = v_value66 > 24
                if v_cmp24 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // if.then26
                let v_stretch27: Int64 = try displaced(v_value9, 232)
                try store(v_stretch27, Int32(24))
                block = 6
                continue
            case 6: // if.end28
                (v_ret_0, v_i_0) = (0, 0)
                block = 7
                continue
            case 7: // for.cond29
                let v_ch: Int64 = try displaced(v_value9, 0)
                let v_value82: Int32 = try load(v_ch, Int32.self)
                let v_conv30: Int64 = Int64(truncatingIfNeeded: v_value82)
                let v_cmp31: Bool = v_i_0 < v_conv30
                if v_cmp31 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // for.body33
                let v_pcm34: Int64 = try displaced(v_v, 16)
                let v_value88: Int64 = try load(v_pcm34, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value88, addOffset(0, scaled(Int64(v_i_0), 8)))
                let v_value90: Int64 = try load(v_arrayidx, Int64.self)
                let v_searchstep35: Int64 = try displaced(v_value9, 8)
                let v_value92: Int32 = try load(v_searchstep35, Int32.self)
                let v_conv36: Int64 = Int64(truncatingIfNeeded: v_value92)
                let v_mul37: Int64 = v_conv36 &* v_j_0
                let v_add_ptr: Int64 = try displaced(v_value90, addOffset(0, scaled(Int64(v_mul37), 4)))
                let v_band: Int64 = try displaced(v_value9, 56)
                let v_arraydecay: Int64 = try displaced(v_band, 0)
                let v_filter: Int64 = try displaced(v_value9, 224)
                let v_value99: Int64 = try load(v_filter, Int64.self)
                let v_mul38: Int64 = v_i_0 &* 7
                let v_add_ptr39: Int64 = try displaced(v_value99, addOffset(0, scaled(Int64(v_mul38), 144)))
                let v_call40: Int32 = try envelopeAmplitude(v_value9, v_psy_g_param, v_add_ptr, v_arraydecay, v_add_ptr39)
                v_or = v_ret_0 | v_call40
                v_inc41 = v_i_0 &+ 1
                (v_ret_0, v_i_0) = (v_or, v_inc41)
                block = 7
                continue
            case 9: // for.end
                let v_mark42: Int64 = try displaced(v_value9, 240)
                let v_value106: Int64 = try load(v_mark42, Int64.self)
                let v_add43: Int64 = v_j_0 &+ 2
                let v_arrayidx44: Int64 = try displaced(v_value106, addOffset(0, scaled(Int64(v_add43), 4)))
                try store(v_arrayidx44, Int32(0))
                let v_and: Int32 = v_ret_0 & 1
                let v_tobool: Bool = v_and != 0
                if v_tobool {
                    block = 10
                    continue
                }
                block = 11
                continue
            case 10: // if.then45
                let v_mark46: Int64 = try displaced(v_value9, 240)
                let v_value116: Int64 = try load(v_mark46, Int64.self)
                let v_arrayidx47: Int64 = try displaced(v_value116, addOffset(0, scaled(Int64(v_j_0), 4)))
                try store(v_arrayidx47, Int32(1))
                let v_mark48: Int64 = try displaced(v_value9, 240)
                let v_value120: Int64 = try load(v_mark48, Int64.self)
                let v_add49: Int64 = v_j_0 &+ 1
                let v_arrayidx50: Int64 = try displaced(v_value120, addOffset(0, scaled(Int64(v_add49), 4)))
                try store(v_arrayidx50, Int32(1))
                block = 11
                continue
            case 11: // if.end51
                let v_and52: Int32 = v_ret_0 & 2
                let v_tobool53: Bool = v_and52 != 0
                if v_tobool53 {
                    block = 12
                    continue
                }
                block = 14
                continue
            case 12: // if.then54
                let v_mark55: Int64 = try displaced(v_value9, 240)
                let v_value131: Int64 = try load(v_mark55, Int64.self)
                let v_arrayidx56: Int64 = try displaced(v_value131, addOffset(0, scaled(Int64(v_j_0), 4)))
                try store(v_arrayidx56, Int32(1))
                let v_cmp57: Bool = v_j_0 > 0
                if v_cmp57 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // if.then59
                let v_mark60: Int64 = try displaced(v_value9, 240)
                let v_value138: Int64 = try load(v_mark60, Int64.self)
                let v_sub61: Int64 = v_j_0 &- 1
                let v_arrayidx62: Int64 = try displaced(v_value138, addOffset(0, scaled(Int64(v_sub61), 4)))
                try store(v_arrayidx62, Int32(1))
                block = 14
                continue
            case 14: // if.end64
                let v_and65: Int32 = v_ret_0 & 4
                let v_tobool66: Bool = v_and65 != 0
                if v_tobool66 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then67
                let v_stretch68: Int64 = try displaced(v_value9, 232)
                try store(v_stretch68, Int32(-1))
                block = 16
                continue
            case 16: // for.inc70
                v_inc71 = v_j_0 &+ 1
                v_j_0 = v_inc71
                block = 3
                continue
            case 17: // for.end72
                let v_searchstep73: Int64 = try displaced(v_value9, 8)
                let v_value152: Int32 = try load(v_searchstep73, Int32.self)
                let v_mul74: Int32 = v_sub &* v_value152
                let v_conv75: Int64 = Int64(truncatingIfNeeded: v_mul74)
                let v_current76: Int64 = try displaced(v_value9, 256)
                try store(v_current76, Int64(v_conv75))
                let v_centerW77: Int64 = try displaced(v_v, 80)
                v_value158 = try load(v_centerW77, Int64.self)
                let v_blocksizes: Int64 = try displaced(v_value4, 0)
                let v_W: Int64 = try displaced(v_v, 64)
                let v_value161: Int64 = try load(v_W, Int64.self)
                let v_arrayidx78: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value161), 8)))
                let v_value163: Int64 = try load(v_arrayidx78, Int64.self)
                let v_div79: Int64 = try signedDivision(v_value163, 4, remainder: false)
                let v_add80: Int64 = v_value158 &+ v_div79
                let v_blocksizes81: Int64 = try displaced(v_value4, 0)
                let v_arrayidx82: Int64 = try displaced(v_blocksizes81, 8)
                let v_value168: Int64 = try load(v_arrayidx82, Int64.self)
                let v_div83: Int64 = try signedDivision(v_value168, 2, remainder: false)
                let v_add84: Int64 = v_add80 &+ v_div83
                let v_blocksizes85: Int64 = try displaced(v_value4, 0)
                let v_arrayidx86: Int64 = try displaced(v_blocksizes85, 0)
                let v_value173: Int64 = try load(v_arrayidx86, Int64.self)
                let v_div87: Int64 = try signedDivision(v_value173, 4, remainder: false)
                v_add88 = v_add84 &+ v_div87
                let v_cursor: Int64 = try displaced(v_value9, 272)
                v_value177 = try load(v_cursor, Int64.self)
                v_j_1 = v_value177
                block = 18
                continue
            case 18: // while.cond
                let v_current89: Int64 = try displaced(v_value9, 256)
                let v_value184: Int64 = try load(v_current89, Int64.self)
                let v_searchstep90: Int64 = try displaced(v_value9, 8)
                let v_value186: Int32 = try load(v_searchstep90, Int32.self)
                let v_conv91: Int64 = Int64(truncatingIfNeeded: v_value186)
                let v_sub92: Int64 = v_value184 &- v_conv91
                let v_cmp93: Bool = v_j_1 < v_sub92
                if v_cmp93 {
                    block = 19
                    continue
                }
                v_retval_0 = -1
                block = 23
                continue
            case 19: // while.body
                let v_cmp95: Bool = v_j_1 >= v_add88
                if v_cmp95 {
                    v_retval_0 = 1
                    block = 23
                    continue
                }
                block = 20
                continue
            case 20: // if.end98
                let v_cursor99: Int64 = try displaced(v_value9, 272)
                try store(v_cursor99, Int64(v_j_1))
                let v_mark100: Int64 = try displaced(v_value9, 240)
                let v_value199: Int64 = try load(v_mark100, Int64.self)
                let v_searchstep101: Int64 = try displaced(v_value9, 8)
                let v_value201: Int32 = try load(v_searchstep101, Int32.self)
                let v_conv102: Int64 = Int64(truncatingIfNeeded: v_value201)
                let v_div103: Int64 = try signedDivision(v_j_1, v_conv102, remainder: false)
                let v_arrayidx104: Int64 = try displaced(v_value199, addOffset(0, scaled(Int64(v_div103), 4)))
                let v_value205: Int32 = try load(v_arrayidx104, Int32.self)
                let v_tobool105: Bool = v_value205 != 0
                let v_cmp107: Bool = v_j_1 > v_value158
                let v_or_cond: Bool = v_tobool105 ? v_cmp107 : false
                if v_or_cond {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // if.then109
                let v_curmark: Int64 = try displaced(v_value9, 264)
                try store(v_curmark, Int64(v_j_1))
                let v_cmp110: Bool = v_j_1 >= v_add88
                v__ = v_cmp110 ? 1 : 0
                v_retval_0 = v__
                block = 23
                continue
            case 22: // if.end115
                let v_searchstep116: Int64 = try displaced(v_value9, 8)
                let v_value217: Int32 = try load(v_searchstep116, Int32.self)
                let v_conv117: Int64 = Int64(truncatingIfNeeded: v_value217)
                v_add118 = v_j_1 &+ v_conv117
                v_j_1 = v_add118
                block = 18
                continue
            case 23: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__ve_envelope_shift(_ v_e: Int64, _ v_shift: Int64) throws -> Void {
        let v_current: Int64 = try displaced(v_e, 256)
        let v_value3: Int64 = try load(v_current, Int64.self)
        let v_searchstep: Int64 = try displaced(v_e, 8)
        let v_value5: Int32 = try load(v_searchstep, Int32.self)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value5)
        let v_div: Int64 = try signedDivision(v_value3, v_conv, remainder: false)
        let v_add: Int64 = v_div &+ 2
        let v_conv1: Int32 = Int32(truncatingIfNeeded: v_add)
        let v_searchstep2: Int64 = try displaced(v_e, 8)
        let v_value11: Int32 = try load(v_searchstep2, Int32.self)
        let v_conv3: Int64 = Int64(truncatingIfNeeded: v_value11)
        let v_div4: Int64 = try signedDivision(v_shift, v_conv3, remainder: false)
        let v_conv5: Int32 = Int32(truncatingIfNeeded: v_div4)
        let v_mark: Int64 = try displaced(v_e, 240)
        let v_value16: Int64 = try load(v_mark, Int64.self)
        let v_mark6: Int64 = try displaced(v_e, 240)
        let v_value18: Int64 = try load(v_mark6, Int64.self)
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_conv5)
        let v_add_ptr: Int64 = try displaced(v_value18, addOffset(0, scaled(Int64(v_idx_ext), 4)))
        let v_sub: Int32 = v_conv1 &- v_conv5
        let v_conv7: Int64 = Int64(truncatingIfNeeded: v_sub)
        let v_mul: Int64 = v_conv7 &* 4
        try port_llvm_memmove_p0_p0_i64(v_value16, v_add_ptr, v_mul, false)
        let v_current8: Int64 = try displaced(v_e, 256)
        let v_value27: Int64 = try load(v_current8, Int64.self)
        let v_sub9: Int64 = v_value27 &- v_shift
        try store(v_current8, Int64(v_sub9))
        let v_curmark: Int64 = try displaced(v_e, 264)
        let v_value31: Int64 = try load(v_curmark, Int64.self)
        let v_cmp: Bool = v_value31 >= 0
        if v_cmp {
            let v_curmark11: Int64 = try displaced(v_e, 264)
            let v_value38: Int64 = try load(v_curmark11, Int64.self)
            let v_sub12: Int64 = v_value38 &- v_shift
            try store(v_curmark11, Int64(v_sub12))
        } else {
        }
        let v_cursor: Int64 = try displaced(v_e, 272)
        let v_value43: Int64 = try load(v_cursor, Int64.self)
        let v_sub13: Int64 = v_value43 &- v_shift
        try store(v_cursor, Int64(v_sub13))
        return
    }

    func port_todB(_ v_x: Int64) throws -> Float {
        let v_value1: Float = try load(v_x, Float.self)
        let v_value2: Int32 = Int32(bitPattern: v_value1.bitPattern)
        let v_and: Int32 = v_value2 & 2147483647
        let v_conv: Float = Float(UInt32(bitPattern: v_and))
        let v_mul: Float = v_conv * Float(bitPattern: 893429953)
        let v_sub: Float = v_mul - Float(bitPattern: 1144989552)
        return v_sub
    }

    func port_todB_19(_ v_x: Int64) throws -> Float {
        let v_value1: Float = try load(v_x, Float.self)
        let v_value2: Int32 = Int32(bitPattern: v_value1.bitPattern)
        let v_and: Int32 = v_value2 & 2147483647
        let v_conv: Float = Float(UInt32(bitPattern: v_and))
        let v_mul: Float = v_conv * Float(bitPattern: 893429953)
        let v_sub: Float = v_mul - Float(bitPattern: 1144989552)
        return v_sub
    }
}
