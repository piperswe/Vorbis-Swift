// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__ve_amp(_ v_ve: Int32, _ v_gi: Int32, _ v_data: Int32, _ v_bands: Int32, _ v_filters: Int32) -> Int32 {
    var v_acc_0: Float = 0
    var v_add114: Float = 0
    var v_add97: Int32 = 0
    var v_cond: Int32 = 0
    var v_cond136: Float = 0
    var v_cond148: Float = 0
    var v_cond170: Float = 0
    var v_cond182: Float = 0
    var v_conv37: Float = 0
    var v_decay: Int32 = 0
    var v_div3: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc116: Int32 = 0
    var v_inc184: Int32 = 0
    var v_inc217: Int32 = 0
    var v_j_0: Int32 = 0
    var v_mul119: Float = 0
    var v_p_1: Int32 = 0
    var v_penalty_0: Float = 0
    var v_penalty_1: Float = 0
    var v_premax_0: Float = 0
    var v_premin_0: Float = 0
    var v_ret_0: Int32 = 0
    var v_ret_2: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_spec_select128: Int32 = 0
    var v_sub186: Float = 0
    var v_sub187: Float = 0
    var v_val: Int32 = 0
    var v_value10: Float = 0
    var v_value12: Int32 = 0
    var v_value244: Int32 = 0
    var v_value260: Float = 0
    var v_value274: Float = 0
    var v_value306: Float = 0
    var v_value318: Float = 0
    var v_value43: Float = 0
    var v_value8: Int32 = 0
    var v_value93: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_decay = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    v_val = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    let v_winlength: Int32 = (v_ve) &+ (4)
    v_value8 = load(v_winlength, Int32.self)
    let v_minenergy: Int32 = (v_ve) &+ (12)
    v_value10 = load(v_minenergy, Float.self)
    let v_mul: Int32 = v_value8 &* 4
    v_value12 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    let v_stretch1: Int32 = (v_ve) &+ (156)
    let v_value14: Int32 = load(v_stretch1, Int32.self)
    let v_div: Int32 = v_value14 / 2
    let v_cmp: Bool = 2 < v_div
    if v_cmp {
        let v_stretch2: Int32 = (v_ve) &+ (156)
        let v_value22: Int32 = load(v_stretch2, Int32.self)
        v_div3 = v_value22 / 2
        v_cond = v_div3
    } else {
        v_cond = 2
    }
    let v_stretch_penalty: Int32 = (v_gi) &+ (60)
    let v_value27: Float = load(v_stretch_penalty, Float.self)
    let v_stretch4: Int32 = (v_ve) &+ (156)
    let v_value29: Int32 = load(v_stretch4, Int32.self)
    let v_div5: Int32 = v_value29 / 2
    let v_sub: Int32 = v_div5 &- 2
    let v_conv: Float = Float(v_sub)
    let v_sub6: Float = v_value27 - v_conv
    let v_cmp7: Bool = v_sub6 < Float(bitPattern: 0)
    v_penalty_0 = v_cmp7 ? Float(bitPattern: 0) : v_sub6
    let v_stretch_penalty9: Int32 = (v_gi) &+ (60)
    let v_value37: Float = load(v_stretch_penalty9, Float.self)
    let v_cmp10: Bool = v_penalty_0 > v_value37
    if v_cmp10 {
        let v_stretch_penalty13: Int32 = (v_gi) &+ (60)
        v_value43 = load(v_stretch_penalty13, Float.self)
        v_penalty_1 = v_value43
    } else {
        v_penalty_1 = v_penalty_0
    }
    v_i_0 = 0
    loop5: while true {
        let v_cmp15: Bool = v_i_0 < v_value8
        if v_cmp15 {
            let v_arrayidx: Int32 = (v_data) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value55: Float = load(v_arrayidx, Float.self)
            let v_mdct_win: Int32 = (v_ve) &+ (36)
            let v_value57: Int32 = load(v_mdct_win, Int32.self)
            let v_arrayidx17: Int32 = (v_value57) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value59: Float = load(v_arrayidx17, Float.self)
            let v_mul18: Float = v_value55 * v_value59
            let v_arrayidx19: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx19, Float(v_mul18))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop5
        } else {
            break loop5
        }
    }
    let v_mdct: Int32 = (v_ve) &+ (16)
    watch_mdct_forward(v_mdct, v_value12, v_value12)
    let v_arrayidx20: Int32 = (v_value12)
    let v_value68: Float = load(v_arrayidx20, Float.self)
    let v_arrayidx21: Int32 = (v_value12)
    let v_value70: Float = load(v_arrayidx21, Float.self)
    let v_mul22: Float = v_value68 * v_value70
    let v_conv23: Double = Double(v_mul22)
    let v_arrayidx24: Int32 = (v_value12) &+ (4)
    let v_value74: Float = load(v_arrayidx24, Float.self)
    let v_conv25: Double = Double(v_value74)
    let v_mul26: Double = Double(bitPattern: 4604480259023595110) * v_conv25
    let v_arrayidx27: Int32 = (v_value12) &+ (4)
    let v_value78: Float = load(v_arrayidx27, Float.self)
    let v_conv28: Double = Double(v_value78)
    let v_mul29: Double = v_mul26 * v_conv28
    let v_add: Double = v_conv23 + v_mul29
    let v_arrayidx30: Int32 = (v_value12) &+ (8)
    let v_value83: Float = load(v_arrayidx30, Float.self)
    let v_conv31: Double = Double(v_value83)
    let v_mul32: Double = Double(bitPattern: 4596373779694328218) * v_conv31
    let v_arrayidx33: Int32 = (v_value12) &+ (8)
    let v_value87: Float = load(v_arrayidx33, Float.self)
    let v_conv34: Double = Double(v_value87)
    let v_mul35: Double = v_mul32 * v_conv34
    let v_add36: Double = v_add + v_mul35
    v_conv37 = Float(v_add36)
    let v_nearptr: Int32 = (v_filters) &+ (140)
    v_value93 = load(v_nearptr, Int32.self)
    let v_cmp38: Bool = v_value93 == 0
    if v_cmp38 {
        let v_nearDC_partialacc: Int32 = (v_filters) &+ (136)
        let v_value99: Float = load(v_nearDC_partialacc, Float.self)
        let v_add41: Float = v_value99 + v_conv37
        let v_nearDC_acc: Int32 = (v_filters) &+ (132)
        store(v_nearDC_acc, Float(v_add41))
        store(v_decay, Float(v_add41))
        let v_nearDC_partialacc42: Int32 = (v_filters) &+ (136)
        store(v_nearDC_partialacc42, Float(v_conv37))
    } else {
        let v_nearDC_acc43: Int32 = (v_filters) &+ (132)
        let v_value109: Float = load(v_nearDC_acc43, Float.self)
        let v_add44: Float = v_value109 + v_conv37
        store(v_nearDC_acc43, Float(v_add44))
        store(v_decay, Float(v_add44))
        let v_nearDC_partialacc45: Int32 = (v_filters) &+ (136)
        let v_value114: Float = load(v_nearDC_partialacc45, Float.self)
        let v_add46: Float = v_value114 + v_conv37
        store(v_nearDC_partialacc45, Float(v_add46))
    }
    let v_nearDC: Int32 = (v_filters) &+ (72)
    let v_arrayidx48: Int32 = (v_nearDC) &+ (Int32(truncatingIfNeeded: v_value93) &* 4)
    let v_value120: Float = load(v_arrayidx48, Float.self)
    let v_nearDC_acc49: Int32 = (v_filters) &+ (132)
    let v_value122: Float = load(v_nearDC_acc49, Float.self)
    let v_sub50: Float = v_value122 - v_value120
    store(v_nearDC_acc49, Float(v_sub50))
    let v_nearDC51: Int32 = (v_filters) &+ (72)
    let v_arrayidx52: Int32 = (v_nearDC51) &+ (Int32(truncatingIfNeeded: v_value93) &* 4)
    store(v_arrayidx52, Float(v_conv37))
    let v_value128: Float = load(v_decay, Float.self)
    let v_conv53: Double = Double(v_value128)
    let v_mul54: Double = v_conv53 * Double(bitPattern: 4589168020290535424)
    let v_conv55: Float = Float(v_mul54)
    store(v_decay, Float(v_conv55))
    let v_nearptr56: Int32 = (v_filters) &+ (140)
    let v_value134: Int32 = load(v_nearptr56, Int32.self)
    let v_inc57: Int32 = v_value134 &+ 1
    store(v_nearptr56, Int32(v_inc57))
    let v_nearptr58: Int32 = (v_filters) &+ (140)
    let v_value138: Int32 = load(v_nearptr58, Int32.self)
    let v_cmp59: Bool = v_value138 >= 15
    if v_cmp59 {
        let v_nearptr62: Int32 = (v_filters) &+ (140)
        store(v_nearptr62, Int32(0))
    } else {
    }
    let v_call: Float = watch_todB(v_decay)
    let v_conv64: Double = Double(v_call)
    let v_mul65: Double = v_conv64 * Double(bitPattern: 4602678819172646912)
    let v_sub66: Double = v_mul65 - Double(bitPattern: 4624633867356078080)
    let v_conv67: Float = Float(v_sub66)
    store(v_decay, Float(v_conv67))
    v_i_1 = 0
    loop13: while true {
        let v_div69: Int32 = v_value8 / 2
        let v_cmp70: Bool = v_i_1 < v_div69
        if v_cmp70 {
            let v_arrayidx73: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value164: Float = load(v_arrayidx73, Float.self)
            let v_arrayidx74: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value166: Float = load(v_arrayidx74, Float.self)
            let v_mul75: Float = v_value164 * v_value166
            let v_add76: Int32 = v_i_1 &+ 1
            let v_arrayidx77: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_add76) &* 4)
            let v_value170: Float = load(v_arrayidx77, Float.self)
            let v_add78: Int32 = v_i_1 &+ 1
            let v_arrayidx79: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_add78) &* 4)
            let v_value173: Float = load(v_arrayidx79, Float.self)
            let v_mul80: Float = v_value170 * v_value173
            let v_add81: Float = v_mul75 + v_mul80
            store(v_val, Float(v_add81))
            let v_call82: Float = watch_todB(v_val)
            let v_mul83: Float = v_call82 * Float(bitPattern: 1056964608)
            store(v_val, Float(v_mul83))
            let v_value180: Float = load(v_val, Float.self)
            let v_value181: Float = load(v_decay, Float.self)
            let v_cmp84: Bool = v_value180 < v_value181
            if v_cmp84 {
                let v_value186: Float = load(v_decay, Float.self)
                store(v_val, Float(v_value186))
            } else {
            }
            let v_value189: Float = load(v_val, Float.self)
            let v_cmp88: Bool = v_value189 < v_value10
            if v_cmp88 {
                store(v_val, Float(v_value10))
            } else {
            }
            let v_value195: Float = load(v_val, Float.self)
            let v_shr: Int32 = v_i_1 >> 1
            let v_arrayidx92: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
            store(v_arrayidx92, Float(v_value195))
            let v_value199: Float = load(v_decay, Float.self)
            let v_conv93: Double = Double(v_value199)
            let v_sub94: Double = v_conv93 - Double(bitPattern: 4620693217682128896)
            let v_conv95: Float = Float(v_sub94)
            store(v_decay, Float(v_conv95))
            v_add97 = v_i_1 &+ 2
            v_i_1 = v_add97
            continue loop13
        } else {
            (v_j_0, v_ret_0) = (0, 0)
            break loop13
        }
    }
    loop19: while true {
        let v_cmp100: Bool = v_j_0 < 7
        if v_cmp100 {
            (v_acc_0, v_i_2) = (Float(bitPattern: 0), 0)
            loop20: while true {
                let v_arrayidx104: Int32 = (v_bands) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
                let v_end: Int32 = (v_arrayidx104) &+ (4)
                let v_value221: Int32 = load(v_end, Int32.self)
                let v_cmp105: Bool = v_i_2 < v_value221
                if v_cmp105 {
                    let v_arrayidx108: Int32 = (v_bands) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
                    let v_begin: Int32 = (v_arrayidx108)
                    let v_value227: Int32 = load(v_begin, Int32.self)
                    let v_add109: Int32 = v_i_2 &+ v_value227
                    let v_arrayidx110: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_add109) &* 4)
                    let v_value230: Float = load(v_arrayidx110, Float.self)
                    let v_arrayidx111: Int32 = (v_bands) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
                    let v_window: Int32 = (v_arrayidx111) &+ (8)
                    let v_value233: Int32 = load(v_window, Int32.self)
                    let v_arrayidx112: Int32 = (v_value233) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                    let v_value235: Float = load(v_arrayidx112, Float.self)
                    let v_mul113: Float = v_value230 * v_value235
                    v_add114 = v_acc_0 + v_mul113
                    v_inc116 = v_i_2 &+ 1
                    (v_acc_0, v_i_2) = (v_add114, v_inc116)
                    continue loop20
                } else {
                    break loop20
                }
            }
            let v_arrayidx118: Int32 = (v_bands) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
            let v_total: Int32 = (v_arrayidx118) &+ (12)
            let v_value240: Float = load(v_total, Float.self)
            v_mul119 = v_acc_0 * v_value240
            let v_arrayidx120: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
            let v_ampptr: Int32 = (v_arrayidx120) &+ (68)
            v_value244 = load(v_ampptr, Int32.self)
            let v_dec: Int32 = v_value244 &+ -1
            let v_cmp121: Bool = v_dec < 0
            let v_add124: Int32 = v_dec &+ 17
            v_spec_select = v_cmp121 ? v_add124 : v_dec
            let v_arrayidx126: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
            let v_ampbuf: Int32 = (v_arrayidx126)
            let v_arrayidx127: Int32 = (v_ampbuf) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 4)
            let v_value252: Float = load(v_arrayidx127, Float.self)
            let v_cmp128: Bool = v_mul119 < v_value252
            if v_cmp128 {
                let v_arrayidx131: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
                let v_ampbuf132: Int32 = (v_arrayidx131)
                let v_arrayidx133: Int32 = (v_ampbuf132) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 4)
                v_value260 = load(v_arrayidx133, Float.self)
                v_cond136 = v_value260
            } else {
                v_cond136 = v_mul119
            }
            let v_arrayidx137: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
            let v_ampbuf138: Int32 = (v_arrayidx137)
            let v_arrayidx139: Int32 = (v_ampbuf138) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 4)
            let v_value266: Float = load(v_arrayidx139, Float.self)
            let v_cmp140: Bool = v_mul119 > v_value266
            if v_cmp140 {
                let v_arrayidx143: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
                let v_ampbuf144: Int32 = (v_arrayidx143)
                let v_arrayidx145: Int32 = (v_ampbuf144) &+ (Int32(truncatingIfNeeded: v_spec_select) &* 4)
                v_value274 = load(v_arrayidx145, Float.self)
                v_cond148 = v_value274
            } else {
                v_cond148 = v_mul119
            }
            (v_p_1, v_i_3, v_premax_0, v_premin_0) = (v_spec_select, 0, Float(bitPattern: 3351465856), Float(bitPattern: 1203982208))
            loop27: while true {
                let v_cmp150: Bool = v_i_3 < v_cond
                if v_cmp150 {
                    let v_dec153: Int32 = v_p_1 &+ -1
                    let v_cmp154: Bool = v_dec153 < 0
                    let v_add157: Int32 = v_dec153 &+ 17
                    v_spec_select128 = v_cmp154 ? v_add157 : v_dec153
                    let v_arrayidx159: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
                    let v_ampbuf160: Int32 = (v_arrayidx159)
                    let v_arrayidx161: Int32 = (v_ampbuf160) &+ (Int32(truncatingIfNeeded: v_spec_select128) &* 4)
                    let v_value298: Float = load(v_arrayidx161, Float.self)
                    let v_cmp162: Bool = v_premax_0 < v_value298
                    if v_cmp162 {
                        let v_arrayidx165: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
                        let v_ampbuf166: Int32 = (v_arrayidx165)
                        let v_arrayidx167: Int32 = (v_ampbuf166) &+ (Int32(truncatingIfNeeded: v_spec_select128) &* 4)
                        v_value306 = load(v_arrayidx167, Float.self)
                        v_cond170 = v_value306
                    } else {
                        v_cond170 = v_premax_0
                    }
                    let v_arrayidx171: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
                    let v_ampbuf172: Int32 = (v_arrayidx171)
                    let v_arrayidx173: Int32 = (v_ampbuf172) &+ (Int32(truncatingIfNeeded: v_spec_select128) &* 4)
                    let v_value311: Float = load(v_arrayidx173, Float.self)
                    let v_cmp174: Bool = v_premin_0 > v_value311
                    if v_cmp174 {
                        let v_arrayidx177: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
                        let v_ampbuf178: Int32 = (v_arrayidx177)
                        let v_arrayidx179: Int32 = (v_ampbuf178) &+ (Int32(truncatingIfNeeded: v_spec_select128) &* 4)
                        v_value318 = load(v_arrayidx179, Float.self)
                        v_cond182 = v_value318
                    } else {
                        v_cond182 = v_premin_0
                    }
                    v_inc184 = v_i_3 &+ 1
                    (v_p_1, v_i_3, v_premax_0, v_premin_0) = (v_spec_select128, v_inc184, v_cond170, v_cond182)
                    continue loop27
                } else {
                    break loop27
                }
            }
            v_sub186 = v_cond148 - v_premin_0
            v_sub187 = v_cond136 - v_premax_0
            let v_arrayidx188: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
            let v_ampbuf189: Int32 = (v_arrayidx188)
            let v_arrayidx190: Int32 = (v_ampbuf189) &+ (Int32(truncatingIfNeeded: v_value244) &* 4)
            store(v_arrayidx190, Float(v_mul119))
            let v_arrayidx191: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
            let v_ampptr192: Int32 = (v_arrayidx191) &+ (68)
            let v_value329: Int32 = load(v_ampptr192, Int32.self)
            let v_inc193: Int32 = v_value329 &+ 1
            store(v_ampptr192, Int32(v_inc193))
            let v_arrayidx194: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
            let v_ampptr195: Int32 = (v_arrayidx194) &+ (68)
            let v_value334: Int32 = load(v_ampptr195, Int32.self)
            let v_cmp196: Bool = v_value334 >= 17
            if v_cmp196 {
                let v_arrayidx199: Int32 = (v_filters) &+ (Int32(truncatingIfNeeded: v_j_0) &* 144)
                let v_ampptr200: Int32 = (v_arrayidx199) &+ (68)
                store(v_ampptr200, Int32(0))
            } else {
            }
            let v_preecho_thresh: Int32 = (v_gi) &+ (4)
            let v_arrayidx202: Int32 = (v_preecho_thresh) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value344: Float = load(v_arrayidx202, Float.self)
            let v_add203: Float = v_value344 + v_penalty_1
            let v_cmp204: Bool = v_sub187 > v_add203
            let v_or: Int32 = v_ret_0 | 1
            let v_or207: Int32 = v_or | 4
            let v_ret_1: Int32 = v_cmp204 ? v_or207 : v_ret_0
            let v_postecho_thresh: Int32 = (v_gi) &+ (32)
            let v_arrayidx209: Int32 = (v_postecho_thresh) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value352: Float = load(v_arrayidx209, Float.self)
            let v_sub210: Float = v_value352 - v_penalty_1
            let v_cmp211: Bool = v_sub186 < v_sub210
            let v_or214: Int32 = v_ret_1 | 2
            v_ret_2 = v_cmp211 ? v_or214 : v_ret_1
            v_inc217 = v_j_0 &+ 1
            (v_j_0, v_ret_0) = (v_inc217, v_ret_2)
            continue loop19
        } else {
            break loop19
        }
    }
    return v_ret_0
}

func watch__ve_envelope_clear(_ v_e: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    let v_mdct: Int32 = (v_e) &+ (16)
    watch_mdct_clear(v_mdct)
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 7
        if v_cmp {
            let v_band: Int32 = (v_e) &+ (40)
            let v_arrayidx: Int32 = (v_band) &+ (Int32(truncatingIfNeeded: v_i_0) &* 16)
            let v_window: Int32 = (v_arrayidx) &+ (8)
            let v_value16: Int32 = load(v_window, Int32.self)
            watch_free(v_value16)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_mdct_win: Int32 = (v_e) &+ (36)
    let v_value21: Int32 = load(v_mdct_win, Int32.self)
    watch_free(v_value21)
    let v_filter: Int32 = (v_e) &+ (152)
    let v_value24: Int32 = load(v_filter, Int32.self)
    watch_free(v_value24)
    let v_mark: Int32 = (v_e) &+ (160)
    let v_value27: Int32 = load(v_mark, Int32.self)
    watch_free(v_value27)
    watch_llvm_memset_p0_i32(v_e, 0, 180, false)
    return
}

func watch__ve_envelope_init(_ v_e: Int32, _ v_vi: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc83: Int32 = 0
    var v_inc95: Int32 = 0
    var v_j_0: Int32 = 0
    var v_value132: Int32 = 0
    var v_value6: Int32 = 0
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value3: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_g_param: Int32 = (v_value3) &+ (2868)
    let v_channels: Int32 = (v_vi) &+ (4)
    v_value6 = load(v_channels, Int32.self)
    let v_winlength: Int32 = (v_e) &+ (4)
    store(v_winlength, Int32(128))
    let v_searchstep: Int32 = (v_e) &+ (8)
    store(v_searchstep, Int32(64))
    let v_preecho_minenergy: Int32 = (v_psy_g_param) &+ (64)
    let v_value12: Float = load(v_preecho_minenergy, Float.self)
    let v_minenergy: Int32 = (v_e) &+ (12)
    store(v_minenergy, Float(v_value12))
    let v_ch1: Int32 = (v_e)
    store(v_ch1, Int32(v_value6))
    let v_storage: Int32 = (v_e) &+ (164)
    store(v_storage, Int32(128))
    let v_blocksizes: Int32 = (v_value3)
    let v_arrayidx: Int32 = (v_blocksizes) &+ (4)
    let v_value21: Int32 = load(v_arrayidx, Int32.self)
    let v_div: Int32 = v_value21 / 2
    let v_cursor: Int32 = (v_e) &+ (176)
    store(v_cursor, Int32(v_div))
    let v_call: Int32 = watch_calloc(128, 4)
    let v_mdct_win: Int32 = (v_e) &+ (36)
    store(v_mdct_win, Int32(v_call))
    let v_mdct: Int32 = (v_e) &+ (16)
    watch_mdct_init(v_mdct, 128)
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 128
        if v_cmp {
            let v_conv: Double = Double(v_i_0)
            let v_conv2: Double = Double(128)
            let v_sub: Double = v_conv2 - Double(bitPattern: 4607182418800017408)
            let v_div3: Double = v_conv / v_sub
            let v_mul: Double = v_div3 * Double(bitPattern: 4614256656552045848)
            let v_value46: Double = watch_llvm_sin_f64(v_mul)
            let v_conv4: Float = Float(v_value46)
            let v_mdct_win5: Int32 = (v_e) &+ (36)
            let v_value50: Int32 = load(v_mdct_win5, Int32.self)
            let v_arrayidx6: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx6, Float(v_conv4))
            let v_mdct_win7: Int32 = (v_e) &+ (36)
            let v_value54: Int32 = load(v_mdct_win7, Int32.self)
            let v_arrayidx8: Int32 = (v_value54) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value56: Float = load(v_arrayidx8, Float.self)
            let v_mdct_win9: Int32 = (v_e) &+ (36)
            let v_value58: Int32 = load(v_mdct_win9, Int32.self)
            let v_arrayidx10: Int32 = (v_value58) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value60: Float = load(v_arrayidx10, Float.self)
            let v_mul11: Float = v_value60 * v_value56
            store(v_arrayidx10, Float(v_mul11))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_band: Int32 = (v_e) &+ (40)
    let v_arrayidx12: Int32 = (v_band)
    let v_begin: Int32 = (v_arrayidx12)
    store(v_begin, Int32(2))
    let v_band13: Int32 = (v_e) &+ (40)
    let v_arrayidx14: Int32 = (v_band13)
    let v_end: Int32 = (v_arrayidx14) &+ (4)
    store(v_end, Int32(4))
    let v_band15: Int32 = (v_e) &+ (40)
    let v_arrayidx16: Int32 = (v_band15) &+ (16)
    let v_begin17: Int32 = (v_arrayidx16)
    store(v_begin17, Int32(4))
    let v_band18: Int32 = (v_e) &+ (40)
    let v_arrayidx19: Int32 = (v_band18) &+ (16)
    let v_end20: Int32 = (v_arrayidx19) &+ (4)
    store(v_end20, Int32(5))
    let v_band21: Int32 = (v_e) &+ (40)
    let v_arrayidx22: Int32 = (v_band21) &+ (32)
    let v_begin23: Int32 = (v_arrayidx22)
    store(v_begin23, Int32(6))
    let v_band24: Int32 = (v_e) &+ (40)
    let v_arrayidx25: Int32 = (v_band24) &+ (32)
    let v_end26: Int32 = (v_arrayidx25) &+ (4)
    store(v_end26, Int32(6))
    let v_band27: Int32 = (v_e) &+ (40)
    let v_arrayidx28: Int32 = (v_band27) &+ (48)
    let v_begin29: Int32 = (v_arrayidx28)
    store(v_begin29, Int32(9))
    let v_band30: Int32 = (v_e) &+ (40)
    let v_arrayidx31: Int32 = (v_band30) &+ (48)
    let v_end32: Int32 = (v_arrayidx31) &+ (4)
    store(v_end32, Int32(8))
    let v_band33: Int32 = (v_e) &+ (40)
    let v_arrayidx34: Int32 = (v_band33) &+ (64)
    let v_begin35: Int32 = (v_arrayidx34)
    store(v_begin35, Int32(13))
    let v_band36: Int32 = (v_e) &+ (40)
    let v_arrayidx37: Int32 = (v_band36) &+ (64)
    let v_end38: Int32 = (v_arrayidx37) &+ (4)
    store(v_end38, Int32(8))
    let v_band39: Int32 = (v_e) &+ (40)
    let v_arrayidx40: Int32 = (v_band39) &+ (80)
    let v_begin41: Int32 = (v_arrayidx40)
    store(v_begin41, Int32(17))
    let v_band42: Int32 = (v_e) &+ (40)
    let v_arrayidx43: Int32 = (v_band42) &+ (80)
    let v_end44: Int32 = (v_arrayidx43) &+ (4)
    store(v_end44, Int32(8))
    let v_band45: Int32 = (v_e) &+ (40)
    let v_arrayidx46: Int32 = (v_band45) &+ (96)
    let v_begin47: Int32 = (v_arrayidx46)
    store(v_begin47, Int32(22))
    let v_band48: Int32 = (v_e) &+ (40)
    let v_arrayidx49: Int32 = (v_band48) &+ (96)
    let v_end50: Int32 = (v_arrayidx49) &+ (4)
    store(v_end50, Int32(8))
    v_j_0 = 0
    loop4: while true {
        let v_cmp52: Bool = v_j_0 < 7
        if v_cmp52 {
            let v_band55: Int32 = (v_e) &+ (40)
            let v_arrayidx56: Int32 = (v_band55) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
            let v_end57: Int32 = (v_arrayidx56) &+ (4)
            v_value132 = load(v_end57, Int32.self)
            let v_mul58: Int32 = v_value132 &* 4
            let v_call59: Int32 = watch_malloc(v_mul58)
            let v_band60: Int32 = (v_e) &+ (40)
            let v_arrayidx61: Int32 = (v_band60) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
            let v_window: Int32 = (v_arrayidx61) &+ (8)
            store(v_window, Int32(v_call59))
            v_i_1 = 0
            loop6: while true {
                let v_cmp63: Bool = v_i_1 < v_value132
                if v_cmp63 {
                    let v_conv66: Double = Double(v_i_1)
                    let v_add: Double = v_conv66 + Double(bitPattern: 4602678819172646912)
                    let v_conv67: Double = Double(v_value132)
                    let v_div68: Double = v_add / v_conv67
                    let v_mul69: Double = v_div68 * Double(bitPattern: 4614256656552045848)
                    let v_value152: Double = watch_llvm_sin_f64(v_mul69)
                    let v_conv70: Float = Float(v_value152)
                    let v_band71: Int32 = (v_e) &+ (40)
                    let v_arrayidx72: Int32 = (v_band71) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
                    let v_window73: Int32 = (v_arrayidx72) &+ (8)
                    let v_value157: Int32 = load(v_window73, Int32.self)
                    let v_arrayidx74: Int32 = (v_value157) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    store(v_arrayidx74, Float(v_conv70))
                    let v_band75: Int32 = (v_e) &+ (40)
                    let v_arrayidx76: Int32 = (v_band75) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
                    let v_window77: Int32 = (v_arrayidx76) &+ (8)
                    let v_value163: Int32 = load(v_window77, Int32.self)
                    let v_arrayidx78: Int32 = (v_value163) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value165: Float = load(v_arrayidx78, Float.self)
                    let v_band79: Int32 = (v_e) &+ (40)
                    let v_arrayidx80: Int32 = (v_band79) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
                    let v_total: Int32 = (v_arrayidx80) &+ (12)
                    let v_value169: Float = load(v_total, Float.self)
                    let v_add81: Float = v_value169 + v_value165
                    store(v_total, Float(v_add81))
                    v_inc83 = v_i_1 &+ 1
                    v_i_1 = v_inc83
                    continue loop6
                } else {
                    break loop6
                }
            }
            let v_band85: Int32 = (v_e) &+ (40)
            let v_arrayidx86: Int32 = (v_band85) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
            let v_total87: Int32 = (v_arrayidx86) &+ (12)
            let v_value176: Float = load(v_total87, Float.self)
            let v_conv88: Double = Double(v_value176)
            let v_div89: Double = Double(bitPattern: 4607182418800017408) / v_conv88
            let v_conv90: Float = Float(v_div89)
            let v_band91: Int32 = (v_e) &+ (40)
            let v_arrayidx92: Int32 = (v_band91) &+ (Int32(truncatingIfNeeded: v_j_0) &* 16)
            let v_total93: Int32 = (v_arrayidx92) &+ (12)
            store(v_total93, Float(v_conv90))
            v_inc95 = v_j_0 &+ 1
            v_j_0 = v_inc95
            continue loop4
        } else {
            break loop4
        }
    }
    let v_mul97: Int32 = 7 &* v_value6
    let v_call98: Int32 = watch_calloc(v_mul97, 144)
    let v_filter: Int32 = (v_e) &+ (152)
    store(v_filter, Int32(v_call98))
    let v_storage99: Int32 = (v_e) &+ (164)
    let v_value190: Int32 = load(v_storage99, Int32.self)
    let v_call100: Int32 = watch_calloc(v_value190, 4)
    let v_mark: Int32 = (v_e) &+ (160)
    store(v_mark, Int32(v_call100))
    return
}

func watch__ve_envelope_mark(_ v_v: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_add16: Int32 = 0
    var v_add24: Int32 = 0
    var v_beginW_0: Int32 = 0
    var v_div29: Int32 = 0
    var v_div31: Int32 = 0
    var v_endW_0: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_sub: Int32 = 0
    var v_sub12: Int32 = 0
    var v_sub20: Int32 = 0
    var v_value4: Int32 = 0
    var v_value8: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_backend_state: Int32 = (v_v) &+ (104)
            let v_value2: Int32 = load(v_backend_state, Int32.self)
            let v_ve1: Int32 = (v_value2)
            v_value4 = load(v_ve1, Int32.self)
            let v_vi2: Int32 = (v_v) &+ (4)
            let v_value6: Int32 = load(v_vi2, Int32.self)
            let v_codec_setup: Int32 = (v_value6) &+ (28)
            v_value8 = load(v_codec_setup, Int32.self)
            let v_centerW3: Int32 = (v_v) &+ (48)
            let v_value10: Int32 = load(v_centerW3, Int32.self)
            let v_blocksizes: Int32 = (v_value8)
            let v_W: Int32 = (v_v) &+ (40)
            let v_value13: Int32 = load(v_W, Int32.self)
            let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value13) &* 4)
            let v_value15: Int32 = load(v_arrayidx, Int32.self)
            let v_div: Int32 = v_value15 / 4
            v_sub = v_value10 &- v_div
            let v_blocksizes4: Int32 = (v_value8)
            let v_W5: Int32 = (v_v) &+ (40)
            let v_value20: Int32 = load(v_W5, Int32.self)
            let v_arrayidx6: Int32 = (v_blocksizes4) &+ (Int32(truncatingIfNeeded: v_value20) &* 4)
            let v_value22: Int32 = load(v_arrayidx6, Int32.self)
            let v_div7: Int32 = v_value22 / 4
            v_add = v_value10 &+ v_div7
            let v_W8: Int32 = (v_v) &+ (40)
            let v_value26: Int32 = load(v_W8, Int32.self)
            let v_tobool: Bool = v_value26 != 0
            if v_tobool {
                block = 1
                continue
            }
            block = 2
            continue
        case 1: // if.then
            let v_blocksizes9: Int32 = (v_value8)
            let v_lW: Int32 = (v_v) &+ (36)
            let v_value34: Int32 = load(v_lW, Int32.self)
            let v_arrayidx10: Int32 = (v_blocksizes9) &+ (Int32(truncatingIfNeeded: v_value34) &* 4)
            let v_value36: Int32 = load(v_arrayidx10, Int32.self)
            let v_div11: Int32 = v_value36 / 4
            v_sub12 = v_sub &- v_div11
            let v_blocksizes13: Int32 = (v_value8)
            let v_nW: Int32 = (v_v) &+ (44)
            let v_value41: Int32 = load(v_nW, Int32.self)
            let v_arrayidx14: Int32 = (v_blocksizes13) &+ (Int32(truncatingIfNeeded: v_value41) &* 4)
            let v_value43: Int32 = load(v_arrayidx14, Int32.self)
            let v_div15: Int32 = v_value43 / 4
            v_add16 = v_add &+ v_div15
            (v_endW_0, v_beginW_0) = (v_add16, v_sub12)
            block = 3
            continue
        case 2: // if.else
            let v_blocksizes17: Int32 = (v_value8)
            let v_arrayidx18: Int32 = (v_blocksizes17)
            let v_value50: Int32 = load(v_arrayidx18, Int32.self)
            let v_div19: Int32 = v_value50 / 4
            v_sub20 = v_sub &- v_div19
            let v_blocksizes21: Int32 = (v_value8)
            let v_arrayidx22: Int32 = (v_blocksizes21)
            let v_value55: Int32 = load(v_arrayidx22, Int32.self)
            let v_div23: Int32 = v_value55 / 4
            v_add24 = v_add &+ v_div23
            (v_endW_0, v_beginW_0) = (v_add24, v_sub20)
            block = 3
            continue
        case 3: // if.end
            let v_curmark: Int32 = (v_value4) &+ (172)
            let v_value62: Int32 = load(v_curmark, Int32.self)
            let v_cmp: Bool = v_value62 >= v_beginW_0
            if v_cmp {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // land.lhs.true
            let v_curmark25: Int32 = (v_value4) &+ (172)
            let v_value68: Int32 = load(v_curmark25, Int32.self)
            let v_cmp26: Bool = v_value68 < v_endW_0
            if v_cmp26 {
                v_retval_0 = 1
                block = 9
                continue
            }
            block = 5
            continue
        case 5: // if.end28
            let v_searchstep: Int32 = (v_value4) &+ (8)
            let v_value73: Int32 = load(v_searchstep, Int32.self)
            v_div29 = v_beginW_0 / v_value73
            let v_searchstep30: Int32 = (v_value4) &+ (8)
            let v_value76: Int32 = load(v_searchstep30, Int32.self)
            v_div31 = v_endW_0 / v_value76
            v_i_0 = v_div29
            block = 6
            continue
        case 6: // for.cond
            let v_cmp32: Bool = v_i_0 < v_div31
            if v_cmp32 {
                block = 7
                continue
            }
            v_retval_0 = 0
            block = 9
            continue
        case 7: // for.body
            let v_mark: Int32 = (v_value4) &+ (160)
            let v_value87: Int32 = load(v_mark, Int32.self)
            let v_arrayidx33: Int32 = (v_value87) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value89: Int32 = load(v_arrayidx33, Int32.self)
            let v_tobool34: Bool = v_value89 != 0
            if v_tobool34 {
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
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__ve_envelope_search(_ v_v: Int32) -> Int32 {
    var v__: Int32 = 0
    var v_add74: Int32 = 0
    var v_add97: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc29: Int32 = 0
    var v_inc58: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_or: Int32 = 0
    var v_psy_g_param: Int32 = 0
    var v_ret_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_sub: Int32 = 0
    var v_value149: Int32 = 0
    var v_value168: Int32 = 0
    var v_value4: Int32 = 0
    var v_value9: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vi1: Int32 = (v_v) &+ (4)
            let v_value2: Int32 = load(v_vi1, Int32.self)
            let v_codec_setup: Int32 = (v_value2) &+ (28)
            v_value4 = load(v_codec_setup, Int32.self)
            v_psy_g_param = (v_value4) &+ (2868)
            let v_backend_state: Int32 = (v_v) &+ (104)
            let v_value7: Int32 = load(v_backend_state, Int32.self)
            let v_ve2: Int32 = (v_value7)
            v_value9 = load(v_ve2, Int32.self)
            let v_current: Int32 = (v_value9) &+ (168)
            let v_value11: Int32 = load(v_current, Int32.self)
            let v_searchstep: Int32 = (v_value9) &+ (8)
            let v_value13: Int32 = load(v_searchstep, Int32.self)
            let v_div: Int32 = v_value11 / v_value13
            let v_pcm_current: Int32 = (v_v) &+ (20)
            let v_value16: Int32 = load(v_pcm_current, Int32.self)
            let v_searchstep3: Int32 = (v_value9) &+ (8)
            let v_value18: Int32 = load(v_searchstep3, Int32.self)
            let v_div4: Int32 = v_value16 / v_value18
            v_sub = v_div4 &- 4
            let v_cmp: Bool = v_div < 0
            v_spec_select = v_cmp ? 0 : v_div
            let v_add: Int32 = v_sub &+ 4
            let v_add5: Int32 = v_add &+ 2
            let v_storage: Int32 = (v_value9) &+ (164)
            let v_value26: Int32 = load(v_storage, Int32.self)
            let v_cmp6: Bool = v_add5 > v_value26
            if v_cmp6 {
                block = 1
                continue
            }
            block = 2
            continue
        case 1: // if.then7
            let v_add8: Int32 = v_sub &+ 4
            let v_add9: Int32 = v_add8 &+ 2
            let v_storage10: Int32 = (v_value9) &+ (164)
            store(v_storage10, Int32(v_add9))
            let v_mark: Int32 = (v_value9) &+ (160)
            let v_value37: Int32 = load(v_mark, Int32.self)
            let v_storage11: Int32 = (v_value9) &+ (164)
            let v_value39: Int32 = load(v_storage11, Int32.self)
            let v_mul: Int32 = v_value39 &* 4
            let v_call: Int32 = watch_realloc(v_value37, v_mul)
            let v_mark12: Int32 = (v_value9) &+ (160)
            store(v_mark12, Int32(v_call))
            block = 2
            continue
        case 2: // if.end13
            v_j_0 = v_spec_select
            block = 3
            continue
        case 3: // for.cond
            let v_cmp14: Bool = v_j_0 < v_sub
            if v_cmp14 {
                block = 4
                continue
            }
            block = 17
            continue
        case 4: // for.body
            let v_stretch: Int32 = (v_value9) &+ (156)
            let v_value56: Int32 = load(v_stretch, Int32.self)
            let v_inc: Int32 = v_value56 &+ 1
            store(v_stretch, Int32(v_inc))
            let v_stretch15: Int32 = (v_value9) &+ (156)
            let v_value60: Int32 = load(v_stretch15, Int32.self)
            let v_cmp16: Bool = v_value60 > 24
            if v_cmp16 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // if.then17
            let v_stretch18: Int32 = (v_value9) &+ (156)
            store(v_stretch18, Int32(24))
            block = 6
            continue
        case 6: // if.end19
            (v_ret_0, v_i_0) = (0, 0)
            block = 7
            continue
        case 7: // for.cond20
            let v_ch: Int32 = (v_value9)
            let v_value76: Int32 = load(v_ch, Int32.self)
            let v_cmp21: Bool = v_i_0 < v_value76
            if v_cmp21 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // for.body22
            let v_pcm23: Int32 = (v_v) &+ (8)
            let v_value81: Int32 = load(v_pcm23, Int32.self)
            let v_arrayidx: Int32 = (v_value81) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value83: Int32 = load(v_arrayidx, Int32.self)
            let v_searchstep24: Int32 = (v_value9) &+ (8)
            let v_value85: Int32 = load(v_searchstep24, Int32.self)
            let v_mul25: Int32 = v_value85 &* v_j_0
            let v_add_ptr: Int32 = (v_value83) &+ (Int32(truncatingIfNeeded: v_mul25) &* 4)
            let v_band: Int32 = (v_value9) &+ (40)
            let v_arraydecay: Int32 = (v_band)
            let v_filter: Int32 = (v_value9) &+ (152)
            let v_value91: Int32 = load(v_filter, Int32.self)
            let v_mul26: Int32 = v_i_0 &* 7
            let v_add_ptr27: Int32 = (v_value91) &+ (Int32(truncatingIfNeeded: v_mul26) &* 144)
            let v_call28: Int32 = watch__ve_amp(v_value9, v_psy_g_param, v_add_ptr, v_arraydecay, v_add_ptr27)
            v_or = v_ret_0 | v_call28
            v_inc29 = v_i_0 &+ 1
            (v_ret_0, v_i_0) = (v_or, v_inc29)
            block = 7
            continue
        case 9: // for.end
            let v_mark30: Int32 = (v_value9) &+ (160)
            let v_value98: Int32 = load(v_mark30, Int32.self)
            let v_add31: Int32 = v_j_0 &+ 2
            let v_arrayidx32: Int32 = (v_value98) &+ (Int32(truncatingIfNeeded: v_add31) &* 4)
            store(v_arrayidx32, Int32(0))
            let v_and: Int32 = v_ret_0 & 1
            let v_tobool: Bool = v_and != 0
            if v_tobool {
                block = 10
                continue
            }
            block = 11
            continue
        case 10: // if.then33
            let v_mark34: Int32 = (v_value9) &+ (160)
            let v_value108: Int32 = load(v_mark34, Int32.self)
            let v_arrayidx35: Int32 = (v_value108) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx35, Int32(1))
            let v_mark36: Int32 = (v_value9) &+ (160)
            let v_value112: Int32 = load(v_mark36, Int32.self)
            let v_add37: Int32 = v_j_0 &+ 1
            let v_arrayidx38: Int32 = (v_value112) &+ (Int32(truncatingIfNeeded: v_add37) &* 4)
            store(v_arrayidx38, Int32(1))
            block = 11
            continue
        case 11: // if.end39
            let v_and40: Int32 = v_ret_0 & 2
            let v_tobool41: Bool = v_and40 != 0
            if v_tobool41 {
                block = 12
                continue
            }
            block = 14
            continue
        case 12: // if.then42
            let v_mark43: Int32 = (v_value9) &+ (160)
            let v_value123: Int32 = load(v_mark43, Int32.self)
            let v_arrayidx44: Int32 = (v_value123) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx44, Int32(1))
            let v_cmp45: Bool = v_j_0 > 0
            if v_cmp45 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // if.then46
            let v_mark47: Int32 = (v_value9) &+ (160)
            let v_value130: Int32 = load(v_mark47, Int32.self)
            let v_sub48: Int32 = v_j_0 &- 1
            let v_arrayidx49: Int32 = (v_value130) &+ (Int32(truncatingIfNeeded: v_sub48) &* 4)
            store(v_arrayidx49, Int32(1))
            block = 14
            continue
        case 14: // if.end51
            let v_and52: Int32 = v_ret_0 & 4
            let v_tobool53: Bool = v_and52 != 0
            if v_tobool53 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then54
            let v_stretch55: Int32 = (v_value9) &+ (156)
            store(v_stretch55, Int32(-1))
            block = 16
            continue
        case 16: // for.inc57
            v_inc58 = v_j_0 &+ 1
            v_j_0 = v_inc58
            block = 3
            continue
        case 17: // for.end59
            let v_searchstep60: Int32 = (v_value9) &+ (8)
            let v_value144: Int32 = load(v_searchstep60, Int32.self)
            let v_mul61: Int32 = v_sub &* v_value144
            let v_current62: Int32 = (v_value9) &+ (168)
            store(v_current62, Int32(v_mul61))
            let v_centerW63: Int32 = (v_v) &+ (48)
            v_value149 = load(v_centerW63, Int32.self)
            let v_blocksizes: Int32 = (v_value4)
            let v_W: Int32 = (v_v) &+ (40)
            let v_value152: Int32 = load(v_W, Int32.self)
            let v_arrayidx64: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value152) &* 4)
            let v_value154: Int32 = load(v_arrayidx64, Int32.self)
            let v_div65: Int32 = v_value154 / 4
            let v_add66: Int32 = v_value149 &+ v_div65
            let v_blocksizes67: Int32 = (v_value4)
            let v_arrayidx68: Int32 = (v_blocksizes67) &+ (4)
            let v_value159: Int32 = load(v_arrayidx68, Int32.self)
            let v_div69: Int32 = v_value159 / 2
            let v_add70: Int32 = v_add66 &+ v_div69
            let v_blocksizes71: Int32 = (v_value4)
            let v_arrayidx72: Int32 = (v_blocksizes71)
            let v_value164: Int32 = load(v_arrayidx72, Int32.self)
            let v_div73: Int32 = v_value164 / 4
            v_add74 = v_add70 &+ v_div73
            let v_cursor: Int32 = (v_value9) &+ (176)
            v_value168 = load(v_cursor, Int32.self)
            v_j_1 = v_value168
            block = 18
            continue
        case 18: // while.cond
            let v_current75: Int32 = (v_value9) &+ (168)
            let v_value175: Int32 = load(v_current75, Int32.self)
            let v_searchstep76: Int32 = (v_value9) &+ (8)
            let v_value177: Int32 = load(v_searchstep76, Int32.self)
            let v_sub77: Int32 = v_value175 &- v_value177
            let v_cmp78: Bool = v_j_1 < v_sub77
            if v_cmp78 {
                block = 19
                continue
            }
            v_retval_0 = -1
            block = 23
            continue
        case 19: // while.body
            let v_cmp79: Bool = v_j_1 >= v_add74
            if v_cmp79 {
                v_retval_0 = 1
                block = 23
                continue
            }
            block = 20
            continue
        case 20: // if.end81
            let v_cursor82: Int32 = (v_value9) &+ (176)
            store(v_cursor82, Int32(v_j_1))
            let v_mark83: Int32 = (v_value9) &+ (160)
            let v_value189: Int32 = load(v_mark83, Int32.self)
            let v_searchstep84: Int32 = (v_value9) &+ (8)
            let v_value191: Int32 = load(v_searchstep84, Int32.self)
            let v_div85: Int32 = v_j_1 / v_value191
            let v_arrayidx86: Int32 = (v_value189) &+ (Int32(truncatingIfNeeded: v_div85) &* 4)
            let v_value194: Int32 = load(v_arrayidx86, Int32.self)
            let v_tobool87: Bool = v_value194 != 0
            let v_cmp89: Bool = v_j_1 > v_value149
            let v_or_cond: Bool = v_tobool87 ? v_cmp89 : false
            if v_or_cond {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // if.then90
            let v_curmark: Int32 = (v_value9) &+ (172)
            store(v_curmark, Int32(v_j_1))
            let v_cmp91: Bool = v_j_1 >= v_add74
            v__ = v_cmp91 ? 1 : 0
            v_retval_0 = v__
            block = 23
            continue
        case 22: // if.end95
            let v_searchstep96: Int32 = (v_value9) &+ (8)
            let v_value206: Int32 = load(v_searchstep96, Int32.self)
            v_add97 = v_j_1 &+ v_value206
            v_j_1 = v_add97
            block = 18
            continue
        case 23: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__ve_envelope_shift(_ v_e: Int32, _ v_shift: Int32) -> Void {
    let v_current: Int32 = (v_e) &+ (168)
    let v_value3: Int32 = load(v_current, Int32.self)
    let v_searchstep: Int32 = (v_e) &+ (8)
    let v_value5: Int32 = load(v_searchstep, Int32.self)
    let v_div: Int32 = v_value3 / v_value5
    let v_add: Int32 = v_div &+ 2
    let v_searchstep1: Int32 = (v_e) &+ (8)
    let v_value9: Int32 = load(v_searchstep1, Int32.self)
    let v_div2: Int32 = v_shift / v_value9
    let v_mark: Int32 = (v_e) &+ (160)
    let v_value12: Int32 = load(v_mark, Int32.self)
    let v_mark3: Int32 = (v_e) &+ (160)
    let v_value14: Int32 = load(v_mark3, Int32.self)
    let v_add_ptr: Int32 = (v_value14) &+ (Int32(truncatingIfNeeded: v_div2) &* 4)
    let v_sub: Int32 = v_add &- v_div2
    let v_mul: Int32 = v_sub &* 4
    watch_llvm_memmove_p0_p0_i32(v_value12, v_add_ptr, v_mul, false)
    let v_current4: Int32 = (v_e) &+ (168)
    let v_value21: Int32 = load(v_current4, Int32.self)
    let v_sub5: Int32 = v_value21 &- v_shift
    store(v_current4, Int32(v_sub5))
    let v_curmark: Int32 = (v_e) &+ (172)
    let v_value25: Int32 = load(v_curmark, Int32.self)
    let v_cmp: Bool = v_value25 >= 0
    if v_cmp {
        let v_curmark6: Int32 = (v_e) &+ (172)
        let v_value32: Int32 = load(v_curmark6, Int32.self)
        let v_sub7: Int32 = v_value32 &- v_shift
        store(v_curmark6, Int32(v_sub7))
    } else {
    }
    let v_cursor: Int32 = (v_e) &+ (176)
    let v_value37: Int32 = load(v_cursor, Int32.self)
    let v_sub8: Int32 = v_value37 &- v_shift
    store(v_cursor, Int32(v_sub8))
    return
}

func watch_todB(_ v_x: Int32) -> Float {
    let v_value1: Float = load(v_x, Float.self)
    let v_value2: Int32 = Int32(bitPattern: v_value1.bitPattern)
    let v_and: Int32 = v_value2 & 2147483647
    let v_conv: Float = Float(UInt32(bitPattern: v_and))
    let v_mul: Float = v_conv * Float(bitPattern: 893429953)
    let v_sub: Float = v_mul - Float(bitPattern: 1144989552)
    return v_sub
}

func watch_todB_19(_ v_x: Int32) -> Float {
    let v_value1: Float = load(v_x, Float.self)
    let v_value2: Int32 = Int32(bitPattern: v_value1.bitPattern)
    let v_and: Int32 = v_value2 & 2147483647
    let v_conv: Float = Float(UInt32(bitPattern: v_and))
    let v_mul: Float = v_conv * Float(bitPattern: 893429953)
    let v_sub: Float = v_mul - Float(bitPattern: 1144989552)
    return v_sub
}

#endif
