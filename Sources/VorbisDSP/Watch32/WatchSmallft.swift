// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_dradb2(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int32, _ v_ch: Int32, _ v_wa1: Int32) -> Void {
    var v_add10: Int32 = 0
    var v_add20: Int32 = 0
    var v_add21: Int32 = 0
    var v_add25: Int32 = 0
    var v_add26: Int32 = 0
    var v_add28: Int32 = 0
    var v_add66: Int32 = 0
    var v_add68: Int32 = 0
    var v_add92: Int32 = 0
    var v_add94: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc71: Int32 = 0
    var v_inc96: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_mul: Int32 = 0
    var v_shl11: Int32 = 0
    var v_shl69: Int32 = 0
    var v_sub: Int32 = 0
    var v_sub27: Int32 = 0
    var v_sub76: Int32 = 0
    var v_sub77: Int32 = 0
    var v_t1_0: Int32 = 0
    var v_t1_1: Int32 = 0
    var v_t1_2: Int32 = 0
    var v_t2_0: Int32 = 0
    var v_t2_1: Int32 = 0
    var v_t2_2: Int32 = 0
    var v_t3_0: Int32 = 0
    var v_t4_0: Int32 = 0
    var v_t5_0: Int32 = 0
    var v_t6_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_mul = v_l1 &* v_ido
            let v_shl: Int32 = v_ido << 1
            v_sub = v_shl &- 1
            (v_t1_0, v_t2_0, v_k_0) = (0, 0, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_k_0 < v_l1
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // for.body
            let v_arrayidx: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
            let v_value22: Float = load(v_arrayidx, Float.self)
            let v_add: Int32 = v_sub &+ v_t2_0
            let v_arrayidx1: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
            let v_value25: Float = load(v_arrayidx1, Float.self)
            let v_add2: Float = v_value22 + v_value25
            let v_arrayidx3: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t1_0) &* 4)
            store(v_arrayidx3, Float(v_add2))
            let v_arrayidx4: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
            let v_value30: Float = load(v_arrayidx4, Float.self)
            let v_add5: Int32 = v_sub &+ v_t2_0
            let v_arrayidx6: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add5) &* 4)
            let v_value33: Float = load(v_arrayidx6, Float.self)
            let v_sub7: Float = v_value30 - v_value33
            let v_add8: Int32 = v_t1_0 &+ v_mul
            let v_arrayidx9: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add8) &* 4)
            store(v_arrayidx9, Float(v_sub7))
            v_add10 = v_t1_0 &+ v_ido
            v_shl11 = v_add10 << 1
            v_inc = v_k_0 &+ 1
            (v_t1_0, v_t2_0, v_k_0) = (v_add10, v_shl11, v_inc)
            block = 1
            continue
        case 3: // for.end
            let v_cmp12: Bool = v_ido < 2
            if v_cmp12 {
                block = 14
                continue
            }
            block = 4
            continue
        case 4: // if.end
            let v_cmp13: Bool = v_ido == 2
            if v_cmp13 {
                block = 11
                continue
            }
            (v_t1_1, v_t2_1, v_k_1) = (0, 0, 0)
            block = 5
            continue
        case 5: // for.cond16
            let v_cmp17: Bool = v_k_1 < v_l1
            if v_cmp17 {
                block = 6
                continue
            }
            block = 10
            continue
        case 6: // for.body18
            let v_shl19: Int32 = v_ido << 1
            v_add20 = v_t2_1 &+ v_shl19
            v_add21 = v_mul &+ v_t1_1
            (v_t3_0, v_t4_0, v_t5_0, v_t6_0, v_i_0) = (v_t1_1, v_t2_1, v_add20, v_add21, 2)
            block = 7
            continue
        case 7: // for.cond22
            let v_cmp23: Bool = v_i_0 < v_ido
            if v_cmp23 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // for.body24
            v_add25 = v_t3_0 &+ 2
            v_add26 = v_t4_0 &+ 2
            v_sub27 = v_t5_0 &- 2
            v_add28 = v_t6_0 &+ 2
            let v_sub29: Int32 = v_add26 &- 1
            let v_arrayidx30: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub29) &* 4)
            let v_value78: Float = load(v_arrayidx30, Float.self)
            let v_sub31: Int32 = v_sub27 &- 1
            let v_arrayidx32: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub31) &* 4)
            let v_value81: Float = load(v_arrayidx32, Float.self)
            let v_add33: Float = v_value78 + v_value81
            let v_sub34: Int32 = v_add25 &- 1
            let v_arrayidx35: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub34) &* 4)
            store(v_arrayidx35, Float(v_add33))
            let v_sub36: Int32 = v_add26 &- 1
            let v_arrayidx37: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub36) &* 4)
            let v_value88: Float = load(v_arrayidx37, Float.self)
            let v_sub38: Int32 = v_sub27 &- 1
            let v_arrayidx39: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub38) &* 4)
            let v_value91: Float = load(v_arrayidx39, Float.self)
            let v_sub40: Float = v_value88 - v_value91
            let v_arrayidx41: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add26) &* 4)
            let v_value94: Float = load(v_arrayidx41, Float.self)
            let v_arrayidx42: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub27) &* 4)
            let v_value96: Float = load(v_arrayidx42, Float.self)
            let v_sub43: Float = v_value94 - v_value96
            let v_arrayidx44: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add25) &* 4)
            store(v_arrayidx44, Float(v_sub43))
            let v_arrayidx45: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add26) &* 4)
            let v_value101: Float = load(v_arrayidx45, Float.self)
            let v_arrayidx46: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub27) &* 4)
            let v_value103: Float = load(v_arrayidx46, Float.self)
            let v_add47: Float = v_value101 + v_value103
            let v_sub48: Int32 = v_i_0 &- 2
            let v_arrayidx49: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub48) &* 4)
            let v_value107: Float = load(v_arrayidx49, Float.self)
            let v_mul50: Float = v_value107 * v_sub40
            let v_sub51: Int32 = v_i_0 &- 1
            let v_arrayidx52: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub51) &* 4)
            let v_value111: Float = load(v_arrayidx52, Float.self)
            let v_mul53: Float = v_value111 * v_add47
            let v_sub54: Float = v_mul50 - v_mul53
            let v_sub55: Int32 = v_add28 &- 1
            let v_arrayidx56: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub55) &* 4)
            store(v_arrayidx56, Float(v_sub54))
            let v_sub57: Int32 = v_i_0 &- 2
            let v_arrayidx58: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub57) &* 4)
            let v_value119: Float = load(v_arrayidx58, Float.self)
            let v_mul59: Float = v_value119 * v_add47
            let v_sub60: Int32 = v_i_0 &- 1
            let v_arrayidx61: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub60) &* 4)
            let v_value123: Float = load(v_arrayidx61, Float.self)
            let v_mul62: Float = v_value123 * v_sub40
            let v_add63: Float = v_mul59 + v_mul62
            let v_arrayidx64: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add28) &* 4)
            store(v_arrayidx64, Float(v_add63))
            v_add66 = v_i_0 &+ 2
            (v_t3_0, v_t4_0, v_t5_0, v_t6_0, v_i_0) = (v_add25, v_add26, v_sub27, v_add28, v_add66)
            block = 7
            continue
        case 9: // for.end67
            v_add68 = v_t1_1 &+ v_ido
            v_shl69 = v_add68 << 1
            v_inc71 = v_k_1 &+ 1
            (v_t1_1, v_t2_1, v_k_1) = (v_add68, v_shl69, v_inc71)
            block = 5
            continue
        case 10: // for.end72
            let v_rem: Int32 = v_ido % 2
            let v_cmp73: Bool = v_rem == 1
            if v_cmp73 {
                block = 14
                continue
            }
            block = 11
            continue
        case 11: // L105
            v_sub76 = v_ido &- 1
            v_sub77 = v_ido &- 1
            (v_t1_2, v_t2_2, v_k_2) = (v_sub76, v_sub77, 0)
            block = 12
            continue
        case 12: // for.cond78
            let v_cmp79: Bool = v_k_2 < v_l1
            if v_cmp79 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // for.body80
            let v_arrayidx81: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_2) &* 4)
            let v_value147: Float = load(v_arrayidx81, Float.self)
            let v_arrayidx82: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_2) &* 4)
            let v_value149: Float = load(v_arrayidx82, Float.self)
            let v_add83: Float = v_value147 + v_value149
            let v_arrayidx84: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t1_2) &* 4)
            store(v_arrayidx84, Float(v_add83))
            let v_add85: Int32 = v_t2_2 &+ 1
            let v_arrayidx86: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add85) &* 4)
            let v_value155: Float = load(v_arrayidx86, Float.self)
            let v_add87: Int32 = v_t2_2 &+ 1
            let v_arrayidx88: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add87) &* 4)
            let v_value158: Float = load(v_arrayidx88, Float.self)
            let v_add89: Float = v_value155 + v_value158
            let v_fneg: Float = -(v_add89)
            let v_add90: Int32 = v_t1_2 &+ v_mul
            let v_arrayidx91: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add90) &* 4)
            store(v_arrayidx91, Float(v_fneg))
            v_add92 = v_t1_2 &+ v_ido
            let v_shl93: Int32 = v_ido << 1
            v_add94 = v_t2_2 &+ v_shl93
            v_inc96 = v_k_2 &+ 1
            (v_t1_2, v_t2_2, v_k_2) = (v_add92, v_add94, v_inc96)
            block = 12
            continue
        case 14: // for.end97
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_dradb3(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int32, _ v_ch: Int32, _ v_wa1: Int32, _ v_wa2: Int32) -> Void {
    var v_add: Int32 = 0
    var v_add116: Int32 = 0
    var v_add118: Int32 = 0
    var v_add22: Int32 = 0
    var v_add23: Int32 = 0
    var v_add24: Int32 = 0
    var v_add31: Int32 = 0
    var v_add32: Int32 = 0
    var v_add33: Int32 = 0
    var v_add34: Int32 = 0
    var v_add38: Int32 = 0
    var v_add40: Int32 = 0
    var v_add41: Int32 = 0
    var v_add42: Int32 = 0
    var v_add43: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc120: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_mul: Int32 = 0
    var v_shl: Int32 = 0
    var v_shl1: Int32 = 0
    var v_shl26: Int32 = 0
    var v_sub39: Int32 = 0
    var v_t1_0: Int32 = 0
    var v_t1_1: Int32 = 0
    var v_t10_0: Int32 = 0
    var v_t3_0: Int32 = 0
    var v_t5_0: Int32 = 0
    var v_t5_1: Int32 = 0
    var v_t6_0: Int32 = 0
    var v_t7_0: Int32 = 0
    var v_t8_0: Int32 = 0
    var v_t9_0: Int32 = 0
    v_mul = v_l1 &* v_ido
    v_shl = v_mul << 1
    v_shl1 = v_ido << 1
    let v_shl2: Int32 = v_ido << 1
    v_add = v_ido &+ v_shl2
    (v_t5_0, v_t3_0, v_t1_0, v_k_0) = (0, v_shl1, 0, 0)
    loop1: while true {
        let v_cmp: Bool = v_k_0 < v_l1
        if v_cmp {
            let v_sub: Int32 = v_t3_0 &- 1
            let v_arrayidx: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            let v_value28: Float = load(v_arrayidx, Float.self)
            let v_sub3: Int32 = v_t3_0 &- 1
            let v_arrayidx4: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub3) &* 4)
            let v_value31: Float = load(v_arrayidx4, Float.self)
            let v_add5: Float = v_value28 + v_value31
            let v_arrayidx6: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t5_0) &* 4)
            let v_value34: Float = load(v_arrayidx6, Float.self)
            let v_value35: Float = load(watchTableBase + 25684, Float.self)
            let v_mul7: Float = v_value35 * v_add5
            let v_add8: Float = v_value34 + v_mul7
            let v_arrayidx9: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t5_0) &* 4)
            let v_value39: Float = load(v_arrayidx9, Float.self)
            let v_add10: Float = v_value39 + v_add5
            let v_arrayidx11: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t1_0) &* 4)
            store(v_arrayidx11, Float(v_add10))
            let v_value43: Float = load(watchTableBase + 25688, Float.self)
            let v_arrayidx12: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_0) &* 4)
            let v_value45: Float = load(v_arrayidx12, Float.self)
            let v_arrayidx13: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_0) &* 4)
            let v_value47: Float = load(v_arrayidx13, Float.self)
            let v_add14: Float = v_value45 + v_value47
            let v_mul15: Float = v_value43 * v_add14
            let v_sub16: Float = v_add8 - v_mul15
            let v_add17: Int32 = v_t1_0 &+ v_mul
            let v_arrayidx18: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add17) &* 4)
            store(v_arrayidx18, Float(v_sub16))
            let v_add19: Float = v_add8 + v_mul15
            let v_add20: Int32 = v_t1_0 &+ v_shl
            let v_arrayidx21: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add20) &* 4)
            store(v_arrayidx21, Float(v_add19))
            v_add22 = v_t1_0 &+ v_ido
            v_add23 = v_t3_0 &+ v_add
            v_add24 = v_t5_0 &+ v_add
            v_inc = v_k_0 &+ 1
            (v_t5_0, v_t3_0, v_t1_0, v_k_0) = (v_add24, v_add23, v_add22, v_inc)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_cmp25: Bool = v_ido == 1
    if v_cmp25 {
    } else {
        v_shl26 = v_ido << 1
        (v_t1_1, v_k_1) = (0, 0)
        loop5: while true {
            let v_cmp28: Bool = v_k_1 < v_l1
            if v_cmp28 {
                let v_shl30: Int32 = v_t1_1 << 1
                v_add31 = v_t1_1 &+ v_shl30
                v_add32 = v_add31 &+ v_shl26
                v_add33 = v_t1_1 &+ v_mul
                v_add34 = v_add33 &+ v_mul
                (v_t8_0, v_t9_0, v_t10_0, v_t7_0, v_t6_0, v_t5_1, v_i_0) = (v_t1_1, v_add33, v_add34, v_add31, v_add32, v_add32, 2)
                loop7: while true {
                    let v_cmp36: Bool = v_i_0 < v_ido
                    if v_cmp36 {
                        v_add38 = v_t5_1 &+ 2
                        v_sub39 = v_t6_0 &- 2
                        v_add40 = v_t7_0 &+ 2
                        v_add41 = v_t8_0 &+ 2
                        v_add42 = v_t9_0 &+ 2
                        v_add43 = v_t10_0 &+ 2
                        let v_sub44: Int32 = v_add38 &- 1
                        let v_arrayidx45: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub44) &* 4)
                        let v_value100: Float = load(v_arrayidx45, Float.self)
                        let v_sub46: Int32 = v_sub39 &- 1
                        let v_arrayidx47: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub46) &* 4)
                        let v_value103: Float = load(v_arrayidx47, Float.self)
                        let v_add48: Float = v_value100 + v_value103
                        let v_sub49: Int32 = v_add40 &- 1
                        let v_arrayidx50: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub49) &* 4)
                        let v_value107: Float = load(v_arrayidx50, Float.self)
                        let v_value108: Float = load(watchTableBase + 25684, Float.self)
                        let v_mul51: Float = v_value108 * v_add48
                        let v_add52: Float = v_value107 + v_mul51
                        let v_sub53: Int32 = v_add40 &- 1
                        let v_arrayidx54: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub53) &* 4)
                        let v_value113: Float = load(v_arrayidx54, Float.self)
                        let v_add55: Float = v_value113 + v_add48
                        let v_sub56: Int32 = v_add41 &- 1
                        let v_arrayidx57: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub56) &* 4)
                        store(v_arrayidx57, Float(v_add55))
                        let v_arrayidx58: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add38) &* 4)
                        let v_value119: Float = load(v_arrayidx58, Float.self)
                        let v_arrayidx59: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub39) &* 4)
                        let v_value121: Float = load(v_arrayidx59, Float.self)
                        let v_sub60: Float = v_value119 - v_value121
                        let v_arrayidx61: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add40) &* 4)
                        let v_value124: Float = load(v_arrayidx61, Float.self)
                        let v_value125: Float = load(watchTableBase + 25684, Float.self)
                        let v_mul62: Float = v_value125 * v_sub60
                        let v_add63: Float = v_value124 + v_mul62
                        let v_arrayidx64: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add40) &* 4)
                        let v_value129: Float = load(v_arrayidx64, Float.self)
                        let v_add65: Float = v_value129 + v_sub60
                        let v_arrayidx66: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add41) &* 4)
                        store(v_arrayidx66, Float(v_add65))
                        let v_value133: Float = load(watchTableBase + 25688, Float.self)
                        let v_sub67: Int32 = v_add38 &- 1
                        let v_arrayidx68: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub67) &* 4)
                        let v_value136: Float = load(v_arrayidx68, Float.self)
                        let v_sub69: Int32 = v_sub39 &- 1
                        let v_arrayidx70: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub69) &* 4)
                        let v_value139: Float = load(v_arrayidx70, Float.self)
                        let v_sub71: Float = v_value136 - v_value139
                        let v_mul72: Float = v_value133 * v_sub71
                        let v_value142: Float = load(watchTableBase + 25688, Float.self)
                        let v_arrayidx73: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add38) &* 4)
                        let v_value144: Float = load(v_arrayidx73, Float.self)
                        let v_arrayidx74: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub39) &* 4)
                        let v_value146: Float = load(v_arrayidx74, Float.self)
                        let v_add75: Float = v_value144 + v_value146
                        let v_mul76: Float = v_value142 * v_add75
                        let v_sub77: Float = v_add52 - v_mul76
                        let v_add78: Float = v_add52 + v_mul76
                        let v_add79: Float = v_add63 + v_mul72
                        let v_sub80: Float = v_add63 - v_mul72
                        let v_sub81: Int32 = v_i_0 &- 2
                        let v_arrayidx82: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub81) &* 4)
                        let v_value155: Float = load(v_arrayidx82, Float.self)
                        let v_mul83: Float = v_value155 * v_sub77
                        let v_sub84: Int32 = v_i_0 &- 1
                        let v_arrayidx85: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub84) &* 4)
                        let v_value159: Float = load(v_arrayidx85, Float.self)
                        let v_mul86: Float = v_value159 * v_add79
                        let v_sub87: Float = v_mul83 - v_mul86
                        let v_sub88: Int32 = v_add42 &- 1
                        let v_arrayidx89: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub88) &* 4)
                        store(v_arrayidx89, Float(v_sub87))
                        let v_sub90: Int32 = v_i_0 &- 2
                        let v_arrayidx91: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub90) &* 4)
                        let v_value167: Float = load(v_arrayidx91, Float.self)
                        let v_mul92: Float = v_value167 * v_add79
                        let v_sub93: Int32 = v_i_0 &- 1
                        let v_arrayidx94: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub93) &* 4)
                        let v_value171: Float = load(v_arrayidx94, Float.self)
                        let v_mul95: Float = v_value171 * v_sub77
                        let v_add96: Float = v_mul92 + v_mul95
                        let v_arrayidx97: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add42) &* 4)
                        store(v_arrayidx97, Float(v_add96))
                        let v_sub98: Int32 = v_i_0 &- 2
                        let v_arrayidx99: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub98) &* 4)
                        let v_value178: Float = load(v_arrayidx99, Float.self)
                        let v_mul100: Float = v_value178 * v_add78
                        let v_sub101: Int32 = v_i_0 &- 1
                        let v_arrayidx102: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub101) &* 4)
                        let v_value182: Float = load(v_arrayidx102, Float.self)
                        let v_mul103: Float = v_value182 * v_sub80
                        let v_sub104: Float = v_mul100 - v_mul103
                        let v_sub105: Int32 = v_add43 &- 1
                        let v_arrayidx106: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub105) &* 4)
                        store(v_arrayidx106, Float(v_sub104))
                        let v_sub107: Int32 = v_i_0 &- 2
                        let v_arrayidx108: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub107) &* 4)
                        let v_value190: Float = load(v_arrayidx108, Float.self)
                        let v_mul109: Float = v_value190 * v_sub80
                        let v_sub110: Int32 = v_i_0 &- 1
                        let v_arrayidx111: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub110) &* 4)
                        let v_value194: Float = load(v_arrayidx111, Float.self)
                        let v_mul112: Float = v_value194 * v_add78
                        let v_add113: Float = v_mul109 + v_mul112
                        let v_arrayidx114: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add43) &* 4)
                        store(v_arrayidx114, Float(v_add113))
                        v_add116 = v_i_0 &+ 2
                        (v_t8_0, v_t9_0, v_t10_0, v_t7_0, v_t6_0, v_t5_1, v_i_0) = (v_add41, v_add42, v_add43, v_add40, v_sub39, v_add38, v_add116)
                        continue loop7
                    } else {
                        break loop7
                    }
                }
                v_add118 = v_t1_1 &+ v_ido
                v_inc120 = v_k_1 &+ 1
                (v_t1_1, v_k_1) = (v_add118, v_inc120)
                continue loop5
            } else {
                break loop5
            }
        }
    }
    return
}

func watch_dradb4(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int32, _ v_ch: Int32, _ v_wa1: Int32, _ v_wa2: Int32, _ v_wa3: Int32) -> Void {
    var v_add146: Int32 = 0
    var v_add148: Int32 = 0
    var v_add158: Int32 = 0
    var v_add191: Int32 = 0
    var v_add192: Int32 = 0
    var v_add193: Int32 = 0
    var v_add28: Int32 = 0
    var v_add29: Int32 = 0
    var v_add38: Int32 = 0
    var v_add39: Int32 = 0
    var v_add43: Int32 = 0
    var v_add44: Int32 = 0
    var v_add47: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc150: Int32 = 0
    var v_inc195: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_mul: Int32 = 0
    var v_shl: Int32 = 0
    var v_shl1: Int32 = 0
    var v_shl155: Int32 = 0
    var v_shl37: Int32 = 0
    var v_sub156: Int32 = 0
    var v_sub45: Int32 = 0
    var v_sub46: Int32 = 0
    var v_t1_0: Int32 = 0
    var v_t1_1: Int32 = 0
    var v_t1_2: Int32 = 0
    var v_t2_0: Int32 = 0
    var v_t3_0: Int32 = 0
    var v_t3_1: Int32 = 0
    var v_t3_2: Int32 = 0
    var v_t4_0: Int32 = 0
    var v_t4_1: Int32 = 0
    var v_t5_0: Int32 = 0
    var v_t7_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_mul = v_l1 &* v_ido
            v_shl = v_ido << 2
            v_shl1 = v_ido << 1
            (v_t3_0, v_t1_0, v_k_0) = (0, 0, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_k_0 < v_l1
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // for.body
            let v_add: Int32 = v_t3_0 &+ v_shl1
            let v_sub: Int32 = v_add &- 1
            let v_arrayidx: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            let v_value26: Float = load(v_arrayidx, Float.self)
            let v_sub2: Int32 = v_add &- 1
            let v_arrayidx3: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub2) &* 4)
            let v_value29: Float = load(v_arrayidx3, Float.self)
            let v_add4: Float = v_value26 + v_value29
            let v_arrayidx5: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
            let v_value32: Float = load(v_arrayidx5, Float.self)
            let v_arrayidx6: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
            let v_value34: Float = load(v_arrayidx6, Float.self)
            let v_add7: Float = v_value32 + v_value34
            let v_arrayidx8: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_0) &* 4)
            let v_value37: Float = load(v_arrayidx8, Float.self)
            let v_add9: Int32 = v_add &+ v_shl1
            let v_sub10: Int32 = v_add9 &- 1
            let v_arrayidx11: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub10) &* 4)
            let v_value41: Float = load(v_arrayidx11, Float.self)
            let v_sub12: Float = v_value37 - v_value41
            let v_arrayidx13: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_0) &* 4)
            let v_value44: Float = load(v_arrayidx13, Float.self)
            let v_sub14: Int32 = v_add9 &- 1
            let v_arrayidx15: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub14) &* 4)
            let v_value47: Float = load(v_arrayidx15, Float.self)
            let v_add16: Float = v_value44 + v_value47
            let v_add17: Float = v_add16 + v_add4
            let v_arrayidx18: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t1_0) &* 4)
            store(v_arrayidx18, Float(v_add17))
            let v_sub19: Float = v_sub12 - v_add7
            let v_add20: Int32 = v_t1_0 &+ v_mul
            let v_arrayidx21: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add20) &* 4)
            store(v_arrayidx21, Float(v_sub19))
            let v_sub22: Float = v_add16 - v_add4
            let v_add23: Int32 = v_add20 &+ v_mul
            let v_arrayidx24: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add23) &* 4)
            store(v_arrayidx24, Float(v_sub22))
            let v_add25: Float = v_sub12 + v_add7
            let v_add26: Int32 = v_add23 &+ v_mul
            let v_arrayidx27: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add26) &* 4)
            store(v_arrayidx27, Float(v_add25))
            v_add28 = v_t1_0 &+ v_ido
            v_add29 = v_t3_0 &+ v_shl
            v_inc = v_k_0 &+ 1
            (v_t3_0, v_t1_0, v_k_0) = (v_add29, v_add28, v_inc)
            block = 1
            continue
        case 3: // for.end
            let v_cmp30: Bool = v_ido < 2
            if v_cmp30 {
                block = 14
                continue
            }
            block = 4
            continue
        case 4: // if.end
            let v_cmp31: Bool = v_ido == 2
            if v_cmp31 {
                block = 11
                continue
            }
            (v_t1_1, v_k_1) = (0, 0)
            block = 5
            continue
        case 5: // for.cond34
            let v_cmp35: Bool = v_k_1 < v_l1
            if v_cmp35 {
                block = 6
                continue
            }
            block = 10
            continue
        case 6: // for.body36
            v_shl37 = v_t1_1 << 2
            v_add38 = v_shl37 &+ v_shl1
            v_add39 = v_add38 &+ v_shl1
            (v_t7_0, v_t5_0, v_t4_0, v_t3_1, v_t2_0, v_i_0) = (v_t1_1, v_add39, v_add38, v_add38, v_shl37, 2)
            block = 7
            continue
        case 7: // for.cond40
            let v_cmp41: Bool = v_i_0 < v_ido
            if v_cmp41 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // for.body42
            v_add43 = v_t2_0 &+ 2
            v_add44 = v_t3_1 &+ 2
            v_sub45 = v_t4_0 &- 2
            v_sub46 = v_t5_0 &- 2
            v_add47 = v_t7_0 &+ 2
            let v_arrayidx48: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add43) &* 4)
            let v_value103: Float = load(v_arrayidx48, Float.self)
            let v_arrayidx49: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub46) &* 4)
            let v_value105: Float = load(v_arrayidx49, Float.self)
            let v_add50: Float = v_value103 + v_value105
            let v_arrayidx51: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add43) &* 4)
            let v_value108: Float = load(v_arrayidx51, Float.self)
            let v_arrayidx52: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub46) &* 4)
            let v_value110: Float = load(v_arrayidx52, Float.self)
            let v_sub53: Float = v_value108 - v_value110
            let v_arrayidx54: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add44) &* 4)
            let v_value113: Float = load(v_arrayidx54, Float.self)
            let v_arrayidx55: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub45) &* 4)
            let v_value115: Float = load(v_arrayidx55, Float.self)
            let v_sub56: Float = v_value113 - v_value115
            let v_arrayidx57: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add44) &* 4)
            let v_value118: Float = load(v_arrayidx57, Float.self)
            let v_arrayidx58: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub45) &* 4)
            let v_value120: Float = load(v_arrayidx58, Float.self)
            let v_add59: Float = v_value118 + v_value120
            let v_sub60: Int32 = v_add43 &- 1
            let v_arrayidx61: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub60) &* 4)
            let v_value124: Float = load(v_arrayidx61, Float.self)
            let v_sub62: Int32 = v_sub46 &- 1
            let v_arrayidx63: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub62) &* 4)
            let v_value127: Float = load(v_arrayidx63, Float.self)
            let v_sub64: Float = v_value124 - v_value127
            let v_sub65: Int32 = v_add43 &- 1
            let v_arrayidx66: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub65) &* 4)
            let v_value131: Float = load(v_arrayidx66, Float.self)
            let v_sub67: Int32 = v_sub46 &- 1
            let v_arrayidx68: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub67) &* 4)
            let v_value134: Float = load(v_arrayidx68, Float.self)
            let v_add69: Float = v_value131 + v_value134
            let v_sub70: Int32 = v_add44 &- 1
            let v_arrayidx71: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub70) &* 4)
            let v_value138: Float = load(v_arrayidx71, Float.self)
            let v_sub72: Int32 = v_sub45 &- 1
            let v_arrayidx73: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub72) &* 4)
            let v_value141: Float = load(v_arrayidx73, Float.self)
            let v_sub74: Float = v_value138 - v_value141
            let v_sub75: Int32 = v_add44 &- 1
            let v_arrayidx76: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub75) &* 4)
            let v_value145: Float = load(v_arrayidx76, Float.self)
            let v_sub77: Int32 = v_sub45 &- 1
            let v_arrayidx78: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub77) &* 4)
            let v_value148: Float = load(v_arrayidx78, Float.self)
            let v_add79: Float = v_value145 + v_value148
            let v_add80: Float = v_add69 + v_add79
            let v_sub81: Int32 = v_add47 &- 1
            let v_arrayidx82: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub81) &* 4)
            store(v_arrayidx82, Float(v_add80))
            let v_sub83: Float = v_add69 - v_add79
            let v_add84: Float = v_sub53 + v_sub56
            let v_arrayidx85: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add47) &* 4)
            store(v_arrayidx85, Float(v_add84))
            let v_sub86: Float = v_sub53 - v_sub56
            let v_sub87: Float = v_sub64 - v_add59
            let v_add88: Float = v_sub64 + v_add59
            let v_add89: Float = v_add50 + v_sub74
            let v_sub90: Float = v_add50 - v_sub74
            let v_sub91: Int32 = v_i_0 &- 2
            let v_arrayidx92: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub91) &* 4)
            let v_value165: Float = load(v_arrayidx92, Float.self)
            let v_mul93: Float = v_value165 * v_sub87
            let v_sub94: Int32 = v_i_0 &- 1
            let v_arrayidx95: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub94) &* 4)
            let v_value169: Float = load(v_arrayidx95, Float.self)
            let v_mul96: Float = v_value169 * v_add89
            let v_sub97: Float = v_mul93 - v_mul96
            let v_add98: Int32 = v_add47 &+ v_mul
            let v_sub99: Int32 = v_add98 &- 1
            let v_arrayidx100: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub99) &* 4)
            store(v_arrayidx100, Float(v_sub97))
            let v_sub101: Int32 = v_i_0 &- 2
            let v_arrayidx102: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub101) &* 4)
            let v_value178: Float = load(v_arrayidx102, Float.self)
            let v_mul103: Float = v_value178 * v_add89
            let v_sub104: Int32 = v_i_0 &- 1
            let v_arrayidx105: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub104) &* 4)
            let v_value182: Float = load(v_arrayidx105, Float.self)
            let v_mul106: Float = v_value182 * v_sub87
            let v_add107: Float = v_mul103 + v_mul106
            let v_arrayidx108: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add98) &* 4)
            store(v_arrayidx108, Float(v_add107))
            let v_sub109: Int32 = v_i_0 &- 2
            let v_arrayidx110: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub109) &* 4)
            let v_value189: Float = load(v_arrayidx110, Float.self)
            let v_mul111: Float = v_value189 * v_sub83
            let v_sub112: Int32 = v_i_0 &- 1
            let v_arrayidx113: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub112) &* 4)
            let v_value193: Float = load(v_arrayidx113, Float.self)
            let v_mul114: Float = v_value193 * v_sub86
            let v_sub115: Float = v_mul111 - v_mul114
            let v_add116: Int32 = v_add98 &+ v_mul
            let v_sub117: Int32 = v_add116 &- 1
            let v_arrayidx118: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub117) &* 4)
            store(v_arrayidx118, Float(v_sub115))
            let v_sub119: Int32 = v_i_0 &- 2
            let v_arrayidx120: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub119) &* 4)
            let v_value202: Float = load(v_arrayidx120, Float.self)
            let v_mul121: Float = v_value202 * v_sub86
            let v_sub122: Int32 = v_i_0 &- 1
            let v_arrayidx123: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub122) &* 4)
            let v_value206: Float = load(v_arrayidx123, Float.self)
            let v_mul124: Float = v_value206 * v_sub83
            let v_add125: Float = v_mul121 + v_mul124
            let v_arrayidx126: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add116) &* 4)
            store(v_arrayidx126, Float(v_add125))
            let v_sub127: Int32 = v_i_0 &- 2
            let v_arrayidx128: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub127) &* 4)
            let v_value213: Float = load(v_arrayidx128, Float.self)
            let v_mul129: Float = v_value213 * v_add88
            let v_sub130: Int32 = v_i_0 &- 1
            let v_arrayidx131: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub130) &* 4)
            let v_value217: Float = load(v_arrayidx131, Float.self)
            let v_mul132: Float = v_value217 * v_sub90
            let v_sub133: Float = v_mul129 - v_mul132
            let v_add134: Int32 = v_add116 &+ v_mul
            let v_sub135: Int32 = v_add134 &- 1
            let v_arrayidx136: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub135) &* 4)
            store(v_arrayidx136, Float(v_sub133))
            let v_sub137: Int32 = v_i_0 &- 2
            let v_arrayidx138: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub137) &* 4)
            let v_value226: Float = load(v_arrayidx138, Float.self)
            let v_mul139: Float = v_value226 * v_sub90
            let v_sub140: Int32 = v_i_0 &- 1
            let v_arrayidx141: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub140) &* 4)
            let v_value230: Float = load(v_arrayidx141, Float.self)
            let v_mul142: Float = v_value230 * v_add88
            let v_add143: Float = v_mul139 + v_mul142
            let v_arrayidx144: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add134) &* 4)
            store(v_arrayidx144, Float(v_add143))
            v_add146 = v_i_0 &+ 2
            (v_t7_0, v_t5_0, v_t4_0, v_t3_1, v_t2_0, v_i_0) = (v_add47, v_sub46, v_sub45, v_add44, v_add43, v_add146)
            block = 7
            continue
        case 9: // for.end147
            v_add148 = v_t1_1 &+ v_ido
            v_inc150 = v_k_1 &+ 1
            (v_t1_1, v_k_1) = (v_add148, v_inc150)
            block = 5
            continue
        case 10: // for.end151
            let v_rem: Int32 = v_ido % 2
            let v_cmp152: Bool = v_rem == 1
            if v_cmp152 {
                block = 14
                continue
            }
            block = 11
            continue
        case 11: // L105
            v_shl155 = v_ido << 2
            v_sub156 = v_ido &- 1
            let v_shl157: Int32 = v_ido << 1
            v_add158 = v_ido &+ v_shl157
            (v_t4_1, v_t3_2, v_t1_2, v_k_2) = (v_add158, v_sub156, v_ido, 0)
            block = 12
            continue
        case 12: // for.cond159
            let v_cmp160: Bool = v_k_2 < v_l1
            if v_cmp160 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // for.body161
            let v_arrayidx162: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_2) &* 4)
            let v_value258: Float = load(v_arrayidx162, Float.self)
            let v_arrayidx163: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t4_1) &* 4)
            let v_value260: Float = load(v_arrayidx163, Float.self)
            let v_add164: Float = v_value258 + v_value260
            let v_arrayidx165: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t4_1) &* 4)
            let v_value263: Float = load(v_arrayidx165, Float.self)
            let v_arrayidx166: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_2) &* 4)
            let v_value265: Float = load(v_arrayidx166, Float.self)
            let v_sub167: Float = v_value263 - v_value265
            let v_sub168: Int32 = v_t1_2 &- 1
            let v_arrayidx169: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub168) &* 4)
            let v_value269: Float = load(v_arrayidx169, Float.self)
            let v_sub170: Int32 = v_t4_1 &- 1
            let v_arrayidx171: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub170) &* 4)
            let v_value272: Float = load(v_arrayidx171, Float.self)
            let v_sub172: Float = v_value269 - v_value272
            let v_sub173: Int32 = v_t1_2 &- 1
            let v_arrayidx174: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub173) &* 4)
            let v_value276: Float = load(v_arrayidx174, Float.self)
            let v_sub175: Int32 = v_t4_1 &- 1
            let v_arrayidx176: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub175) &* 4)
            let v_value279: Float = load(v_arrayidx176, Float.self)
            let v_add177: Float = v_value276 + v_value279
            let v_add178: Float = v_add177 + v_add177
            let v_arrayidx179: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_2) &* 4)
            store(v_arrayidx179, Float(v_add178))
            let v_value284: Float = load(watchTableBase + 25680, Float.self)
            let v_sub180: Float = v_sub172 - v_add164
            let v_mul181: Float = v_value284 * v_sub180
            let v_add182: Int32 = v_t3_2 &+ v_mul
            let v_arrayidx183: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add182) &* 4)
            store(v_arrayidx183, Float(v_mul181))
            let v_add184: Float = v_sub167 + v_sub167
            let v_add185: Int32 = v_add182 &+ v_mul
            let v_arrayidx186: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add185) &* 4)
            store(v_arrayidx186, Float(v_add184))
            let v_value294: Float = load(watchTableBase + 25680, Float.self)
            let v_fneg: Float = -(v_value294)
            let v_add187: Float = v_sub172 + v_add164
            let v_mul188: Float = v_fneg * v_add187
            let v_add189: Int32 = v_add185 &+ v_mul
            let v_arrayidx190: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add189) &* 4)
            store(v_arrayidx190, Float(v_mul188))
            v_add191 = v_t3_2 &+ v_ido
            v_add192 = v_t1_2 &+ v_shl155
            v_add193 = v_t4_1 &+ v_shl155
            v_inc195 = v_k_2 &+ 1
            (v_t4_1, v_t3_2, v_t1_2, v_k_2) = (v_add193, v_add191, v_add192, v_inc195)
            block = 12
            continue
        case 14: // for.end196
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_dradbg(_ v_ido: Int32, _ v_ip: Int32, _ v_l1: Int32, _ v_idl1: Int32, _ v_cc: Int32, _ v_c1: Int32, _ v_c2: Int32, _ v_ch: Int32, _ v_ch2: Int32, _ v_wa: Int32) -> Void {
    var v_add124: Int32 = 0
    var v_add126: Int32 = 0
    var v_add127: Int32 = 0
    var v_add128: Int32 = 0
    var v_add140: Int32 = 0
    var v_add143: Int32 = 0
    var v_add148: Int32 = 0
    var v_add149: Int32 = 0
    var v_add150: Int32 = 0
    var v_add17: Int32 = 0
    var v_add178: Int32 = 0
    var v_add179: Int32 = 0
    var v_add18: Int32 = 0
    var v_add180: Int32 = 0
    var v_add181: Int32 = 0
    var v_add186: Int32 = 0
    var v_add198: Int32 = 0
    var v_add205: Float = 0
    var v_add231: Int32 = 0
    var v_add238: Float = 0
    var v_add268: Int32 = 0
    var v_add288: Int32 = 0
    var v_add302: Int32 = 0
    var v_add303: Int32 = 0
    var v_add32: Int32 = 0
    var v_add323: Int32 = 0
    var v_add33: Int32 = 0
    var v_add333: Int32 = 0
    var v_add334: Int32 = 0
    var v_add358: Int32 = 0
    var v_add360: Int32 = 0
    var v_add361: Int32 = 0
    var v_add373: Int32 = 0
    var v_add379: Int32 = 0
    var v_add380: Int32 = 0
    var v_add407: Int32 = 0
    var v_add408: Int32 = 0
    var v_add413: Int32 = 0
    var v_add435: Int32 = 0
    var v_add442: Int32 = 0
    var v_add459: Int32 = 0
    var v_add46: Int32 = 0
    var v_add460: Int32 = 0
    var v_add465: Int32 = 0
    var v_add466: Int32 = 0
    var v_add492: Int32 = 0
    var v_add497: Int32 = 0
    var v_add508: Int32 = 0
    var v_add509: Int32 = 0
    var v_add518: Int32 = 0
    var v_add519: Int32 = 0
    var v_add542: Int32 = 0
    var v_add544: Int32 = 0
    var v_add62: Int32 = 0
    var v_add63: Int32 = 0
    var v_add64: Int32 = 0
    var v_add68: Int32 = 0
    var v_add85: Int32 = 0
    var v_add88: Int32 = 0
    var v_add97: Int32 = 0
    var v_add98: Int32 = 0
    var v_add99: Int32 = 0
    var v_ai1_0: Float = 0
    var v_ai2_0: Float = 0
    var v_ar1_0: Float = 0
    var v_ar2_0: Float = 0
    var v_conv3: Float = 0
    var v_conv5: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_i_6: Int32 = 0
    var v_i_7: Int32 = 0
    var v_idij_0: Int32 = 0
    var v_idij_1: Int32 = 0
    var v_ik_0: Int32 = 0
    var v_ik_1: Int32 = 0
    var v_ik_2: Int32 = 0
    var v_ik_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc130: Int32 = 0
    var v_inc133: Int32 = 0
    var v_inc15: Int32 = 0
    var v_inc16: Int32 = 0
    var v_inc183: Int32 = 0
    var v_inc189: Int32 = 0
    var v_inc20: Int32 = 0
    var v_inc210: Int32 = 0
    var v_inc212: Int32 = 0
    var v_inc216: Int32 = 0
    var v_inc218: Int32 = 0
    var v_inc221: Int32 = 0
    var v_inc224: Int32 = 0
    var v_inc243: Int32 = 0
    var v_inc246: Int32 = 0
    var v_inc249: Int32 = 0
    var v_inc252: Int32 = 0
    var v_inc256: Int32 = 0
    var v_inc259: Int32 = 0
    var v_inc262: Int32 = 0
    var v_inc273: Int32 = 0
    var v_inc278: Int32 = 0
    var v_inc281: Int32 = 0
    var v_inc305: Int32 = 0
    var v_inc308: Int32 = 0
    var v_inc35: Int32 = 0
    var v_inc363: Int32 = 0
    var v_inc366: Int32 = 0
    var v_inc37: Int32 = 0
    var v_inc39: Int32 = 0
    var v_inc410: Int32 = 0
    var v_inc416: Int32 = 0
    var v_inc429: Int32 = 0
    var v_inc444: Int32 = 0
    var v_inc447: Int32 = 0
    var v_inc494: Int32 = 0
    var v_inc500: Int32 = 0
    var v_inc546: Int32 = 0
    var v_inc549: Int32 = 0
    var v_inc66: Int32 = 0
    var v_inc70: Int32 = 0
    var v_is_0: Int32 = 0
    var v_is_1: Int32 = 0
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
    var v_k_10: Int32 = 0
    var v_k_2: Int32 = 0
    var v_k_3: Int32 = 0
    var v_k_4: Int32 = 0
    var v_k_5: Int32 = 0
    var v_k_6: Int32 = 0
    var v_k_7: Int32 = 0
    var v_k_8: Int32 = 0
    var v_k_9: Int32 = 0
    var v_l_0: Int32 = 0
    var v_mul: Int32 = 0
    var v_mul1: Int32 = 0
    var v_mul135: Int32 = 0
    var v_mul191: Int32 = 0
    var v_mul193: Int32 = 0
    var v_mul283: Int32 = 0
    var v_mul318: Int32 = 0
    var v_mul368: Int32 = 0
    var v_mul41: Int32 = 0
    var v_mul80: Int32 = 0
    var v_shl: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr6: Int32 = 0
    var v_sub100: Int32 = 0
    var v_sub141: Int32 = 0
    var v_sub151: Int32 = 0
    var v_sub199: Int32 = 0
    var v_sub202: Float = 0
    var v_sub226: Int32 = 0
    var v_sub232: Int32 = 0
    var v_sub235: Float = 0
    var v_sub289: Int32 = 0
    var v_sub324: Int32 = 0
    var v_sub374: Int32 = 0
    var v_sub454: Int32 = 0
    var v_sub47: Int32 = 0
    var v_sub503: Int32 = 0
    var v_sub86: Int32 = 0
    var v_t1_0: Int32 = 0
    var v_t1_1: Int32 = 0
    var v_t1_10: Int32 = 0
    var v_t1_11: Int32 = 0
    var v_t1_12: Int32 = 0
    var v_t1_2: Int32 = 0
    var v_t1_3: Int32 = 0
    var v_t1_4: Int32 = 0
    var v_t1_5: Int32 = 0
    var v_t1_6: Int32 = 0
    var v_t1_7: Int32 = 0
    var v_t1_8: Int32 = 0
    var v_t1_9: Int32 = 0
    var v_t11_0: Int32 = 0
    var v_t11_1: Int32 = 0
    var v_t11_2: Int32 = 0
    var v_t12_0: Int32 = 0
    var v_t12_1: Int32 = 0
    var v_t2_0: Int32 = 0
    var v_t2_1: Int32 = 0
    var v_t2_10: Int32 = 0
    var v_t2_11: Int32 = 0
    var v_t2_12: Int32 = 0
    var v_t2_2: Int32 = 0
    var v_t2_3: Int32 = 0
    var v_t2_4: Int32 = 0
    var v_t2_5: Int32 = 0
    var v_t2_6: Int32 = 0
    var v_t2_7: Int32 = 0
    var v_t2_8: Int32 = 0
    var v_t2_9: Int32 = 0
    var v_t3_0: Int32 = 0
    var v_t3_1: Int32 = 0
    var v_t3_2: Int32 = 0
    var v_t3_3: Int32 = 0
    var v_t3_4: Int32 = 0
    var v_t3_5: Int32 = 0
    var v_t3_6: Int32 = 0
    var v_t3_7: Int32 = 0
    var v_t3_8: Int32 = 0
    var v_t3_9: Int32 = 0
    var v_t4_0: Int32 = 0
    var v_t4_1: Int32 = 0
    var v_t4_2: Int32 = 0
    var v_t4_3: Int32 = 0
    var v_t4_4: Int32 = 0
    var v_t4_5: Int32 = 0
    var v_t4_6: Int32 = 0
    var v_t4_7: Int32 = 0
    var v_t4_8: Int32 = 0
    var v_t5_0: Int32 = 0
    var v_t5_1: Int32 = 0
    var v_t5_2: Int32 = 0
    var v_t5_3: Int32 = 0
    var v_t5_4: Int32 = 0
    var v_t5_5: Int32 = 0
    var v_t5_6: Int32 = 0
    var v_t6_0: Int32 = 0
    var v_t6_1: Int32 = 0
    var v_t6_2: Int32 = 0
    var v_t6_3: Int32 = 0
    var v_t6_4: Int32 = 0
    var v_t6_5: Int32 = 0
    var v_t6_6: Int32 = 0
    var v_t7_0: Int32 = 0
    var v_t7_1: Int32 = 0
    var v_t7_2: Int32 = 0
    var v_t7_3: Int32 = 0
    var v_t8_0: Int32 = 0
    var v_t8_1: Int32 = 0
    var v_t8_2: Int32 = 0
    var v_t9_0: Int32 = 0
    var v_t9_1: Int32 = 0
    v_mul = v_ip &* v_ido
    v_mul1 = v_l1 &* v_ido
    let v_value12: Float = load(watchTableBase + 25692, Float.self)
    let v_conv: Float = Float(v_ip)
    let v_div: Float = v_value12 / v_conv
    let v_conv2: Double = Double(v_div)
    let v_value16: Double = watch_llvm_cos_f64(v_conv2)
    v_conv3 = Float(v_value16)
    let v_conv4: Double = Double(v_div)
    let v_value20: Double = watch_llvm_sin_f64(v_conv4)
    v_conv5 = Float(v_value20)
    let v_sub: Int32 = v_ido &- 1
    v_shr = v_sub >> 1
    let v_add: Int32 = v_ip &+ 1
    v_shr6 = v_add >> 1
    let v_cmp: Bool = v_ido < v_l1
    if v_cmp {
        (v_t1_1, v_i_1) = (0, 0)
        loop5: while true {
            let v_cmp23: Bool = v_i_1 < v_ido
            if v_cmp23 {
                (v_t3_1, v_t2_1, v_k_1) = (v_t1_1, v_t1_1, 0)
                loop6: while true {
                    let v_cmp27: Bool = v_k_1 < v_l1
                    if v_cmp27 {
                        let v_arrayidx30: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_1) &* 4)
                        let v_value76: Float = load(v_arrayidx30, Float.self)
                        let v_arrayidx31: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t2_1) &* 4)
                        store(v_arrayidx31, Float(v_value76))
                        v_add32 = v_t2_1 &+ v_ido
                        v_add33 = v_t3_1 &+ v_mul
                        v_inc35 = v_k_1 &+ 1
                        (v_t3_1, v_t2_1, v_k_1) = (v_add33, v_add32, v_inc35)
                        continue loop6
                    } else {
                        break loop6
                    }
                }
                v_inc37 = v_t1_1 &+ 1
                v_inc39 = v_i_1 &+ 1
                (v_t1_1, v_i_1) = (v_inc37, v_inc39)
                continue loop5
            } else {
                break loop5
            }
        }
    } else {
        (v_t2_0, v_t1_0, v_k_0) = (0, 0, 0)
        loop1: while true {
            let v_cmp8: Bool = v_k_0 < v_l1
            if v_cmp8 {
                (v_t4_0, v_t3_0, v_i_0) = (v_t2_0, v_t1_0, 0)
                loop2: while true {
                    let v_cmp11: Bool = v_i_0 < v_ido
                    if v_cmp11 {
                        let v_arrayidx: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t4_0) &* 4)
                        let v_value53: Float = load(v_arrayidx, Float.self)
                        let v_arrayidx14: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_0) &* 4)
                        store(v_arrayidx14, Float(v_value53))
                        v_inc = v_t3_0 &+ 1
                        v_inc15 = v_t4_0 &+ 1
                        v_inc16 = v_i_0 &+ 1
                        (v_t4_0, v_t3_0, v_i_0) = (v_inc15, v_inc, v_inc16)
                        continue loop2
                    } else {
                        break loop2
                    }
                }
                v_add17 = v_t1_0 &+ v_ido
                v_add18 = v_t2_0 &+ v_mul
                v_inc20 = v_k_0 &+ 1
                (v_t2_0, v_t1_0, v_k_0) = (v_add18, v_add17, v_inc20)
                continue loop1
            } else {
                break loop1
            }
        }
    }
    v_mul41 = v_ip &* v_mul1
    v_shl = v_ido << 1
    (v_t5_0, v_t2_2, v_t1_2, v_j_0) = (v_shl, v_mul41, 0, 1)
    loop10: while true {
        let v_cmp43: Bool = v_j_0 < v_shr6
        if v_cmp43 {
            v_add46 = v_t1_2 &+ v_mul1
            v_sub47 = v_t2_2 &- v_mul1
            (v_t4_1, v_t6_0, v_t3_2, v_k_2) = (v_sub47, v_t5_0, v_add46, 0)
            loop12: while true {
                let v_cmp49: Bool = v_k_2 < v_l1
                if v_cmp49 {
                    let v_sub52: Int32 = v_t6_0 &- 1
                    let v_arrayidx53: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub52) &* 4)
                    let v_value113: Float = load(v_arrayidx53, Float.self)
                    let v_sub54: Int32 = v_t6_0 &- 1
                    let v_arrayidx55: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub54) &* 4)
                    let v_value116: Float = load(v_arrayidx55, Float.self)
                    let v_add56: Float = v_value113 + v_value116
                    let v_arrayidx57: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_2) &* 4)
                    store(v_arrayidx57, Float(v_add56))
                    let v_arrayidx58: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t6_0) &* 4)
                    let v_value121: Float = load(v_arrayidx58, Float.self)
                    let v_arrayidx59: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t6_0) &* 4)
                    let v_value123: Float = load(v_arrayidx59, Float.self)
                    let v_add60: Float = v_value121 + v_value123
                    let v_arrayidx61: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t4_1) &* 4)
                    store(v_arrayidx61, Float(v_add60))
                    v_add62 = v_t3_2 &+ v_ido
                    v_add63 = v_t4_1 &+ v_ido
                    v_add64 = v_t6_0 &+ v_mul
                    v_inc66 = v_k_2 &+ 1
                    (v_t4_1, v_t6_0, v_t3_2, v_k_2) = (v_add63, v_add64, v_add62, v_inc66)
                    continue loop12
                } else {
                    break loop12
                }
            }
            v_add68 = v_t5_0 &+ v_shl
            v_inc70 = v_j_0 &+ 1
            (v_t5_0, v_t2_2, v_t1_2, v_j_0) = (v_add68, v_sub47, v_add46, v_inc70)
            continue loop10
        } else {
            break loop10
        }
    }
    let v_cmp72: Bool = v_ido == 1
    if v_cmp72 {
    } else {
        let v_cmp76: Bool = v_shr < v_l1
        if v_cmp76 {
            v_mul135 = v_ip &* v_mul1
            (v_t7_1, v_t2_4, v_t1_4, v_j_2) = (0, v_mul135, 0, 1)
            loop26: while true {
                let v_cmp137: Bool = v_j_2 < v_shr6
                if v_cmp137 {
                    v_add140 = v_t1_4 &+ v_mul1
                    v_sub141 = v_t2_4 &- v_mul1
                    let v_shl142: Int32 = v_ido << 1
                    v_add143 = v_t7_1 &+ v_shl142
                    (v_t4_3, v_t8_1, v_t9_1, v_t3_4, v_i_3) = (v_sub141, v_add143, v_add143, v_add140, 2)
                    loop28: while true {
                        let v_cmp145: Bool = v_i_3 < v_ido
                        if v_cmp145 {
                            v_add148 = v_t3_4 &+ 2
                            v_add149 = v_t4_3 &+ 2
                            v_add150 = v_t8_1 &+ 2
                            v_sub151 = v_t9_1 &- 2
                            (v_t5_2, v_t6_2, v_t11_1, v_t12_0, v_k_4) = (v_add148, v_add149, v_add150, v_sub151, 0)
                            loop30: while true {
                                let v_cmp153: Bool = v_k_4 < v_l1
                                if v_cmp153 {
                                    let v_sub156: Int32 = v_t11_1 &- 1
                                    let v_arrayidx157: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub156) &* 4)
                                    let v_value266: Float = load(v_arrayidx157, Float.self)
                                    let v_sub158: Int32 = v_t12_0 &- 1
                                    let v_arrayidx159: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub158) &* 4)
                                    let v_value269: Float = load(v_arrayidx159, Float.self)
                                    let v_add160: Float = v_value266 + v_value269
                                    let v_sub161: Int32 = v_t5_2 &- 1
                                    let v_arrayidx162: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub161) &* 4)
                                    store(v_arrayidx162, Float(v_add160))
                                    let v_sub163: Int32 = v_t11_1 &- 1
                                    let v_arrayidx164: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub163) &* 4)
                                    let v_value276: Float = load(v_arrayidx164, Float.self)
                                    let v_sub165: Int32 = v_t12_0 &- 1
                                    let v_arrayidx166: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub165) &* 4)
                                    let v_value279: Float = load(v_arrayidx166, Float.self)
                                    let v_sub167: Float = v_value276 - v_value279
                                    let v_sub168: Int32 = v_t6_2 &- 1
                                    let v_arrayidx169: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub168) &* 4)
                                    store(v_arrayidx169, Float(v_sub167))
                                    let v_arrayidx170: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t11_1) &* 4)
                                    let v_value285: Float = load(v_arrayidx170, Float.self)
                                    let v_arrayidx171: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t12_0) &* 4)
                                    let v_value287: Float = load(v_arrayidx171, Float.self)
                                    let v_sub172: Float = v_value285 - v_value287
                                    let v_arrayidx173: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t5_2) &* 4)
                                    store(v_arrayidx173, Float(v_sub172))
                                    let v_arrayidx174: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t11_1) &* 4)
                                    let v_value292: Float = load(v_arrayidx174, Float.self)
                                    let v_arrayidx175: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t12_0) &* 4)
                                    let v_value294: Float = load(v_arrayidx175, Float.self)
                                    let v_add176: Float = v_value292 + v_value294
                                    let v_arrayidx177: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t6_2) &* 4)
                                    store(v_arrayidx177, Float(v_add176))
                                    v_add178 = v_t5_2 &+ v_ido
                                    v_add179 = v_t6_2 &+ v_ido
                                    v_add180 = v_t11_1 &+ v_mul
                                    v_add181 = v_t12_0 &+ v_mul
                                    v_inc183 = v_k_4 &+ 1
                                    (v_t5_2, v_t6_2, v_t11_1, v_t12_0, v_k_4) = (v_add178, v_add179, v_add180, v_add181, v_inc183)
                                    continue loop30
                                } else {
                                    break loop30
                                }
                            }
                            v_add186 = v_i_3 &+ 2
                            (v_t4_3, v_t8_1, v_t9_1, v_t3_4, v_i_3) = (v_add149, v_add150, v_sub151, v_add148, v_add186)
                            continue loop28
                        } else {
                            break loop28
                        }
                    }
                    v_inc189 = v_j_2 &+ 1
                    (v_t7_1, v_t2_4, v_t1_4, v_j_2) = (v_add143, v_sub141, v_add140, v_inc189)
                    continue loop26
                } else {
                    break loop26
                }
            }
        } else {
            v_mul80 = v_ip &* v_mul1
            (v_t7_0, v_t2_3, v_t1_3, v_j_1) = (0, v_mul80, 0, 1)
            loop18: while true {
                let v_cmp82: Bool = v_j_1 < v_shr6
                if v_cmp82 {
                    v_add85 = v_t1_3 &+ v_mul1
                    v_sub86 = v_t2_3 &- v_mul1
                    let v_shl87: Int32 = v_ido << 1
                    v_add88 = v_t7_0 &+ v_shl87
                    (v_t4_2, v_t8_0, v_t3_3, v_k_3) = (v_sub86, v_add88, v_add85, 0)
                    loop20: while true {
                        let v_cmp90: Bool = v_k_3 < v_l1
                        if v_cmp90 {
                            (v_t5_1, v_t6_1, v_t9_0, v_t11_0, v_i_2) = (v_t3_3, v_t4_2, v_t8_0, v_t8_0, 2)
                            loop21: while true {
                                let v_cmp94: Bool = v_i_2 < v_ido
                                if v_cmp94 {
                                    v_add97 = v_t5_1 &+ 2
                                    v_add98 = v_t6_1 &+ 2
                                    v_add99 = v_t9_0 &+ 2
                                    v_sub100 = v_t11_0 &- 2
                                    let v_sub101: Int32 = v_add99 &- 1
                                    let v_arrayidx102: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub101) &* 4)
                                    let v_value182: Float = load(v_arrayidx102, Float.self)
                                    let v_sub103: Int32 = v_sub100 &- 1
                                    let v_arrayidx104: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub103) &* 4)
                                    let v_value185: Float = load(v_arrayidx104, Float.self)
                                    let v_add105: Float = v_value182 + v_value185
                                    let v_sub106: Int32 = v_add97 &- 1
                                    let v_arrayidx107: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub106) &* 4)
                                    store(v_arrayidx107, Float(v_add105))
                                    let v_sub108: Int32 = v_add99 &- 1
                                    let v_arrayidx109: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub108) &* 4)
                                    let v_value192: Float = load(v_arrayidx109, Float.self)
                                    let v_sub110: Int32 = v_sub100 &- 1
                                    let v_arrayidx111: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub110) &* 4)
                                    let v_value195: Float = load(v_arrayidx111, Float.self)
                                    let v_sub112: Float = v_value192 - v_value195
                                    let v_sub113: Int32 = v_add98 &- 1
                                    let v_arrayidx114: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub113) &* 4)
                                    store(v_arrayidx114, Float(v_sub112))
                                    let v_arrayidx115: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add99) &* 4)
                                    let v_value201: Float = load(v_arrayidx115, Float.self)
                                    let v_arrayidx116: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub100) &* 4)
                                    let v_value203: Float = load(v_arrayidx116, Float.self)
                                    let v_sub117: Float = v_value201 - v_value203
                                    let v_arrayidx118: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add97) &* 4)
                                    store(v_arrayidx118, Float(v_sub117))
                                    let v_arrayidx119: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add99) &* 4)
                                    let v_value208: Float = load(v_arrayidx119, Float.self)
                                    let v_arrayidx120: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub100) &* 4)
                                    let v_value210: Float = load(v_arrayidx120, Float.self)
                                    let v_add121: Float = v_value208 + v_value210
                                    let v_arrayidx122: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add98) &* 4)
                                    store(v_arrayidx122, Float(v_add121))
                                    v_add124 = v_i_2 &+ 2
                                    (v_t5_1, v_t6_1, v_t9_0, v_t11_0, v_i_2) = (v_add97, v_add98, v_add99, v_sub100, v_add124)
                                    continue loop21
                                } else {
                                    break loop21
                                }
                            }
                            v_add126 = v_t3_3 &+ v_ido
                            v_add127 = v_t4_2 &+ v_ido
                            v_add128 = v_t8_0 &+ v_mul
                            v_inc130 = v_k_3 &+ 1
                            (v_t4_2, v_t8_0, v_t3_3, v_k_3) = (v_add127, v_add128, v_add126, v_inc130)
                            continue loop20
                        } else {
                            break loop20
                        }
                    }
                    v_inc133 = v_j_1 &+ 1
                    (v_t7_0, v_t2_3, v_t1_3, v_j_1) = (v_add88, v_sub86, v_add85, v_inc133)
                    continue loop18
                } else {
                    break loop18
                }
            }
        }
    }
    v_mul191 = v_ip &* v_idl1
    let v_sub192: Int32 = v_ip &- 1
    v_mul193 = v_sub192 &* v_idl1
    (v_t2_5, v_ai1_0, v_ar1_0, v_t1_5, v_l_0) = (v_mul191, Float(bitPattern: 0), Float(bitPattern: 1065353216), 0, 1)
    loop35: while true {
        let v_cmp195: Bool = v_l_0 < v_shr6
        if v_cmp195 {
            v_add198 = v_t1_5 &+ v_idl1
            v_sub199 = v_t2_5 &- v_idl1
            let v_mul200: Float = v_conv3 * v_ar1_0
            let v_mul201: Float = v_conv5 * v_ai1_0
            v_sub202 = v_mul200 - v_mul201
            let v_mul203: Float = v_conv3 * v_ai1_0
            let v_mul204: Float = v_conv5 * v_ar1_0
            v_add205 = v_mul203 + v_mul204
            (v_t4_4, v_t5_3, v_t6_3, v_t7_2, v_t8_2, v_ik_0) = (v_add198, v_sub199, 0, v_idl1, v_mul193, 0)
            loop37: while true {
                let v_cmp207: Bool = v_ik_0 < v_idl1
                if v_cmp207 {
                    v_inc210 = v_t6_3 &+ 1
                    let v_arrayidx211: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t6_3) &* 4)
                    let v_value344: Float = load(v_arrayidx211, Float.self)
                    v_inc212 = v_t7_2 &+ 1
                    let v_arrayidx213: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t7_2) &* 4)
                    let v_value346: Float = load(v_arrayidx213, Float.self)
                    let v_mul214: Float = v_sub202 * v_value346
                    let v_add215: Float = v_value344 + v_mul214
                    v_inc216 = v_t4_4 &+ 1
                    let v_arrayidx217: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t4_4) &* 4)
                    store(v_arrayidx217, Float(v_add215))
                    v_inc218 = v_t8_2 &+ 1
                    let v_arrayidx219: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t8_2) &* 4)
                    let v_value352: Float = load(v_arrayidx219, Float.self)
                    let v_mul220: Float = v_add205 * v_value352
                    v_inc221 = v_t5_3 &+ 1
                    let v_arrayidx222: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t5_3) &* 4)
                    store(v_arrayidx222, Float(v_mul220))
                    v_inc224 = v_ik_0 &+ 1
                    (v_t4_4, v_t5_3, v_t6_3, v_t7_2, v_t8_2, v_ik_0) = (v_inc216, v_inc221, v_inc210, v_inc212, v_inc218, v_inc224)
                    continue loop37
                } else {
                    break loop37
                }
            }
            v_sub226 = v_mul191 &- v_idl1
            (v_t6_4, v_t7_3, v_ai2_0, v_ar2_0, v_j_3) = (v_idl1, v_sub226, v_add205, v_sub202, 2)
            loop40: while true {
                let v_cmp228: Bool = v_j_3 < v_shr6
                if v_cmp228 {
                    v_add231 = v_t6_4 &+ v_idl1
                    v_sub232 = v_t7_3 &- v_idl1
                    let v_mul233: Float = v_sub202 * v_ar2_0
                    let v_mul234: Float = v_add205 * v_ai2_0
                    v_sub235 = v_mul233 - v_mul234
                    let v_mul236: Float = v_sub202 * v_ai2_0
                    let v_mul237: Float = v_add205 * v_ar2_0
                    v_add238 = v_mul236 + v_mul237
                    (v_t4_5, v_t5_4, v_t11_2, v_t12_1, v_ik_1) = (v_add198, v_sub199, v_add231, v_sub232, 0)
                    loop42: while true {
                        let v_cmp240: Bool = v_ik_1 < v_idl1
                        if v_cmp240 {
                            v_inc243 = v_t11_2 &+ 1
                            let v_arrayidx244: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t11_2) &* 4)
                            let v_value394: Float = load(v_arrayidx244, Float.self)
                            let v_mul245: Float = v_sub235 * v_value394
                            v_inc246 = v_t4_5 &+ 1
                            let v_arrayidx247: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t4_5) &* 4)
                            let v_value397: Float = load(v_arrayidx247, Float.self)
                            let v_add248: Float = v_value397 + v_mul245
                            store(v_arrayidx247, Float(v_add248))
                            v_inc249 = v_t12_1 &+ 1
                            let v_arrayidx250: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t12_1) &* 4)
                            let v_value401: Float = load(v_arrayidx250, Float.self)
                            let v_mul251: Float = v_add238 * v_value401
                            v_inc252 = v_t5_4 &+ 1
                            let v_arrayidx253: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t5_4) &* 4)
                            let v_value404: Float = load(v_arrayidx253, Float.self)
                            let v_add254: Float = v_value404 + v_mul251
                            store(v_arrayidx253, Float(v_add254))
                            v_inc256 = v_ik_1 &+ 1
                            (v_t4_5, v_t5_4, v_t11_2, v_t12_1, v_ik_1) = (v_inc246, v_inc252, v_inc243, v_inc249, v_inc256)
                            continue loop42
                        } else {
                            break loop42
                        }
                    }
                    v_inc259 = v_j_3 &+ 1
                    (v_t6_4, v_t7_3, v_ai2_0, v_ar2_0, v_j_3) = (v_add231, v_sub232, v_add238, v_sub235, v_inc259)
                    continue loop40
                } else {
                    break loop40
                }
            }
            v_inc262 = v_l_0 &+ 1
            (v_t2_5, v_ai1_0, v_ar1_0, v_t1_5, v_l_0) = (v_sub199, v_add205, v_sub202, v_add198, v_inc262)
            continue loop35
        } else {
            (v_t1_6, v_j_4) = (0, 1)
            break loop35
        }
    }
    loop46: while true {
        let v_cmp265: Bool = v_j_4 < v_shr6
        if v_cmp265 {
            v_add268 = v_t1_6 &+ v_idl1
            (v_t2_6, v_ik_2) = (v_add268, 0)
            loop48: while true {
                let v_cmp270: Bool = v_ik_2 < v_idl1
                if v_cmp270 {
                    v_inc273 = v_t2_6 &+ 1
                    let v_arrayidx274: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t2_6) &* 4)
                    let v_value429: Float = load(v_arrayidx274, Float.self)
                    let v_arrayidx275: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_ik_2) &* 4)
                    let v_value431: Float = load(v_arrayidx275, Float.self)
                    let v_add276: Float = v_value431 + v_value429
                    store(v_arrayidx275, Float(v_add276))
                    v_inc278 = v_ik_2 &+ 1
                    (v_t2_6, v_ik_2) = (v_inc273, v_inc278)
                    continue loop48
                } else {
                    break loop48
                }
            }
            v_inc281 = v_j_4 &+ 1
            (v_t1_6, v_j_4) = (v_add268, v_inc281)
            continue loop46
        } else {
            break loop46
        }
    }
    v_mul283 = v_ip &* v_mul1
    (v_t2_7, v_t1_7, v_j_5) = (v_mul283, 0, 1)
    loop52: while true {
        let v_cmp285: Bool = v_j_5 < v_shr6
        if v_cmp285 {
            v_add288 = v_t1_7 &+ v_mul1
            v_sub289 = v_t2_7 &- v_mul1
            (v_t4_6, v_t3_5, v_k_5) = (v_sub289, v_add288, 0)
            loop54: while true {
                let v_cmp291: Bool = v_k_5 < v_l1
                if v_cmp291 {
                    let v_arrayidx294: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t3_5) &* 4)
                    let v_value462: Float = load(v_arrayidx294, Float.self)
                    let v_arrayidx295: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t4_6) &* 4)
                    let v_value464: Float = load(v_arrayidx295, Float.self)
                    let v_sub296: Float = v_value462 - v_value464
                    let v_arrayidx297: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_5) &* 4)
                    store(v_arrayidx297, Float(v_sub296))
                    let v_arrayidx298: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t3_5) &* 4)
                    let v_value469: Float = load(v_arrayidx298, Float.self)
                    let v_arrayidx299: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t4_6) &* 4)
                    let v_value471: Float = load(v_arrayidx299, Float.self)
                    let v_add300: Float = v_value469 + v_value471
                    let v_arrayidx301: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t4_6) &* 4)
                    store(v_arrayidx301, Float(v_add300))
                    v_add302 = v_t3_5 &+ v_ido
                    v_add303 = v_t4_6 &+ v_ido
                    v_inc305 = v_k_5 &+ 1
                    (v_t4_6, v_t3_5, v_k_5) = (v_add303, v_add302, v_inc305)
                    continue loop54
                } else {
                    break loop54
                }
            }
            v_inc308 = v_j_5 &+ 1
            (v_t2_7, v_t1_7, v_j_5) = (v_sub289, v_add288, v_inc308)
            continue loop52
        } else {
            break loop52
        }
    }
    let v_cond: Bool = v_ido == 1
    if v_cond {
    } else {
        let v_cmp314: Bool = v_shr < v_l1
        if v_cmp314 {
            v_mul368 = v_ip &* v_mul1
            (v_t2_9, v_t1_9, v_j_7) = (v_mul368, 0, 1)
            loop68: while true {
                let v_cmp370: Bool = v_j_7 < v_shr6
                if v_cmp370 {
                    v_add373 = v_t1_9 &+ v_mul1
                    v_sub374 = v_t2_9 &- v_mul1
                    (v_t4_8, v_t3_7, v_i_5) = (v_sub374, v_add373, 2)
                    loop70: while true {
                        let v_cmp376: Bool = v_i_5 < v_ido
                        if v_cmp376 {
                            v_add379 = v_t3_7 &+ 2
                            v_add380 = v_t4_8 &+ 2
                            (v_t5_6, v_t6_6, v_k_7) = (v_add379, v_add380, 0)
                            loop72: while true {
                                let v_cmp382: Bool = v_k_7 < v_l1
                                if v_cmp382 {
                                    let v_sub385: Int32 = v_t5_6 &- 1
                                    let v_arrayidx386: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub385) &* 4)
                                    let v_value595: Float = load(v_arrayidx386, Float.self)
                                    let v_arrayidx387: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t6_6) &* 4)
                                    let v_value597: Float = load(v_arrayidx387, Float.self)
                                    let v_sub388: Float = v_value595 - v_value597
                                    let v_sub389: Int32 = v_t5_6 &- 1
                                    let v_arrayidx390: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub389) &* 4)
                                    store(v_arrayidx390, Float(v_sub388))
                                    let v_sub391: Int32 = v_t5_6 &- 1
                                    let v_arrayidx392: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub391) &* 4)
                                    let v_value604: Float = load(v_arrayidx392, Float.self)
                                    let v_arrayidx393: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t6_6) &* 4)
                                    let v_value606: Float = load(v_arrayidx393, Float.self)
                                    let v_add394: Float = v_value604 + v_value606
                                    let v_sub395: Int32 = v_t6_6 &- 1
                                    let v_arrayidx396: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub395) &* 4)
                                    store(v_arrayidx396, Float(v_add394))
                                    let v_arrayidx397: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t5_6) &* 4)
                                    let v_value612: Float = load(v_arrayidx397, Float.self)
                                    let v_sub398: Int32 = v_t6_6 &- 1
                                    let v_arrayidx399: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub398) &* 4)
                                    let v_value615: Float = load(v_arrayidx399, Float.self)
                                    let v_add400: Float = v_value612 + v_value615
                                    let v_arrayidx401: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t5_6) &* 4)
                                    store(v_arrayidx401, Float(v_add400))
                                    let v_arrayidx402: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t5_6) &* 4)
                                    let v_value620: Float = load(v_arrayidx402, Float.self)
                                    let v_sub403: Int32 = v_t6_6 &- 1
                                    let v_arrayidx404: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub403) &* 4)
                                    let v_value623: Float = load(v_arrayidx404, Float.self)
                                    let v_sub405: Float = v_value620 - v_value623
                                    let v_arrayidx406: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t6_6) &* 4)
                                    store(v_arrayidx406, Float(v_sub405))
                                    v_add407 = v_t5_6 &+ v_ido
                                    v_add408 = v_t6_6 &+ v_ido
                                    v_inc410 = v_k_7 &+ 1
                                    (v_t5_6, v_t6_6, v_k_7) = (v_add407, v_add408, v_inc410)
                                    continue loop72
                                } else {
                                    break loop72
                                }
                            }
                            v_add413 = v_i_5 &+ 2
                            (v_t4_8, v_t3_7, v_i_5) = (v_add380, v_add379, v_add413)
                            continue loop70
                        } else {
                            break loop70
                        }
                    }
                    v_inc416 = v_j_7 &+ 1
                    (v_t2_9, v_t1_9, v_j_7) = (v_sub374, v_add373, v_inc416)
                    continue loop68
                } else {
                    break loop68
                }
            }
        } else {
            v_mul318 = v_ip &* v_mul1
            (v_t2_8, v_t1_8, v_j_6) = (v_mul318, 0, 1)
            loop60: while true {
                let v_cmp320: Bool = v_j_6 < v_shr6
                if v_cmp320 {
                    v_add323 = v_t1_8 &+ v_mul1
                    v_sub324 = v_t2_8 &- v_mul1
                    (v_t4_7, v_t3_6, v_k_6) = (v_sub324, v_add323, 0)
                    loop62: while true {
                        let v_cmp326: Bool = v_k_6 < v_l1
                        if v_cmp326 {
                            (v_t5_5, v_t6_5, v_i_4) = (v_t3_6, v_t4_7, 2)
                            loop63: while true {
                                let v_cmp330: Bool = v_i_4 < v_ido
                                if v_cmp330 {
                                    v_add333 = v_t5_5 &+ 2
                                    v_add334 = v_t6_5 &+ 2
                                    let v_sub335: Int32 = v_add333 &- 1
                                    let v_arrayidx336: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub335) &* 4)
                                    let v_value522: Float = load(v_arrayidx336, Float.self)
                                    let v_arrayidx337: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add334) &* 4)
                                    let v_value524: Float = load(v_arrayidx337, Float.self)
                                    let v_sub338: Float = v_value522 - v_value524
                                    let v_sub339: Int32 = v_add333 &- 1
                                    let v_arrayidx340: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub339) &* 4)
                                    store(v_arrayidx340, Float(v_sub338))
                                    let v_sub341: Int32 = v_add333 &- 1
                                    let v_arrayidx342: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub341) &* 4)
                                    let v_value531: Float = load(v_arrayidx342, Float.self)
                                    let v_arrayidx343: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add334) &* 4)
                                    let v_value533: Float = load(v_arrayidx343, Float.self)
                                    let v_add344: Float = v_value531 + v_value533
                                    let v_sub345: Int32 = v_add334 &- 1
                                    let v_arrayidx346: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub345) &* 4)
                                    store(v_arrayidx346, Float(v_add344))
                                    let v_arrayidx347: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add333) &* 4)
                                    let v_value539: Float = load(v_arrayidx347, Float.self)
                                    let v_sub348: Int32 = v_add334 &- 1
                                    let v_arrayidx349: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub348) &* 4)
                                    let v_value542: Float = load(v_arrayidx349, Float.self)
                                    let v_add350: Float = v_value539 + v_value542
                                    let v_arrayidx351: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add333) &* 4)
                                    store(v_arrayidx351, Float(v_add350))
                                    let v_arrayidx352: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add333) &* 4)
                                    let v_value547: Float = load(v_arrayidx352, Float.self)
                                    let v_sub353: Int32 = v_add334 &- 1
                                    let v_arrayidx354: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub353) &* 4)
                                    let v_value550: Float = load(v_arrayidx354, Float.self)
                                    let v_sub355: Float = v_value547 - v_value550
                                    let v_arrayidx356: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add334) &* 4)
                                    store(v_arrayidx356, Float(v_sub355))
                                    v_add358 = v_i_4 &+ 2
                                    (v_t5_5, v_t6_5, v_i_4) = (v_add333, v_add334, v_add358)
                                    continue loop63
                                } else {
                                    break loop63
                                }
                            }
                            v_add360 = v_t3_6 &+ v_ido
                            v_add361 = v_t4_7 &+ v_ido
                            v_inc363 = v_k_6 &+ 1
                            (v_t4_7, v_t3_6, v_k_6) = (v_add361, v_add360, v_inc363)
                            continue loop62
                        } else {
                            break loop62
                        }
                    }
                    v_inc366 = v_j_6 &+ 1
                    (v_t2_8, v_t1_8, v_j_6) = (v_sub324, v_add323, v_inc366)
                    continue loop60
                } else {
                    break loop60
                }
            }
        }
        let v_cmp418: Bool = v_ido == 1
        if v_cmp418 {
        } else {
            v_ik_3 = 0
            loop77: while true {
                let v_cmp423: Bool = v_ik_3 < v_idl1
                if v_cmp423 {
                    let v_arrayidx426: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_ik_3) &* 4)
                    let v_value640: Float = load(v_arrayidx426, Float.self)
                    let v_arrayidx427: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_ik_3) &* 4)
                    store(v_arrayidx427, Float(v_value640))
                    v_inc429 = v_ik_3 &+ 1
                    v_ik_3 = v_inc429
                    continue loop77
                } else {
                    (v_t1_10, v_j_8) = (0, 1)
                    break loop77
                }
            }
            loop79: while true {
                let v_cmp432: Bool = v_j_8 < v_ip
                if v_cmp432 {
                    v_add435 = v_t1_10 &+ v_mul1
                    (v_t2_10, v_k_8) = (v_add435, 0)
                    loop81: while true {
                        let v_cmp437: Bool = v_k_8 < v_l1
                        if v_cmp437 {
                            let v_arrayidx440: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t2_10) &* 4)
                            let v_value663: Float = load(v_arrayidx440, Float.self)
                            let v_arrayidx441: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t2_10) &* 4)
                            store(v_arrayidx441, Float(v_value663))
                            v_add442 = v_t2_10 &+ v_ido
                            v_inc444 = v_k_8 &+ 1
                            (v_t2_10, v_k_8) = (v_add442, v_inc444)
                            continue loop81
                        } else {
                            break loop81
                        }
                    }
                    v_inc447 = v_j_8 &+ 1
                    (v_t1_10, v_j_8) = (v_add435, v_inc447)
                    continue loop79
                } else {
                    break loop79
                }
            }
            let v_cmp449: Bool = v_shr > v_l1
            if v_cmp449 {
                let v_sub502: Int32 = 0 &- v_ido
                v_sub503 = v_sub502 &- 1
                (v_t1_12, v_is_1, v_j_10) = (0, v_sub503, 1)
                loop95: while true {
                    let v_cmp505: Bool = v_j_10 < v_ip
                    if v_cmp505 {
                        v_add508 = v_is_1 &+ v_ido
                        v_add509 = v_t1_12 &+ v_mul1
                        (v_t2_12, v_k_10) = (v_add509, 0)
                        loop97: while true {
                            let v_cmp511: Bool = v_k_10 < v_l1
                            if v_cmp511 {
                                (v_t3_9, v_i_7, v_idij_1) = (v_t2_12, 2, v_add508)
                                loop98: while true {
                                    let v_cmp515: Bool = v_i_7 < v_ido
                                    if v_cmp515 {
                                        v_add518 = v_idij_1 &+ 2
                                        v_add519 = v_t3_9 &+ 2
                                        let v_sub520: Int32 = v_add518 &- 1
                                        let v_arrayidx521: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub520) &* 4)
                                        let v_value776: Float = load(v_arrayidx521, Float.self)
                                        let v_sub522: Int32 = v_add519 &- 1
                                        let v_arrayidx523: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub522) &* 4)
                                        let v_value779: Float = load(v_arrayidx523, Float.self)
                                        let v_mul524: Float = v_value776 * v_value779
                                        let v_arrayidx525: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add518) &* 4)
                                        let v_value782: Float = load(v_arrayidx525, Float.self)
                                        let v_arrayidx526: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add519) &* 4)
                                        let v_value784: Float = load(v_arrayidx526, Float.self)
                                        let v_mul527: Float = v_value782 * v_value784
                                        let v_sub528: Float = v_mul524 - v_mul527
                                        let v_sub529: Int32 = v_add519 &- 1
                                        let v_arrayidx530: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub529) &* 4)
                                        store(v_arrayidx530, Float(v_sub528))
                                        let v_sub531: Int32 = v_add518 &- 1
                                        let v_arrayidx532: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub531) &* 4)
                                        let v_value792: Float = load(v_arrayidx532, Float.self)
                                        let v_arrayidx533: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add519) &* 4)
                                        let v_value794: Float = load(v_arrayidx533, Float.self)
                                        let v_mul534: Float = v_value792 * v_value794
                                        let v_arrayidx535: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add518) &* 4)
                                        let v_value797: Float = load(v_arrayidx535, Float.self)
                                        let v_sub536: Int32 = v_add519 &- 1
                                        let v_arrayidx537: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub536) &* 4)
                                        let v_value800: Float = load(v_arrayidx537, Float.self)
                                        let v_mul538: Float = v_value797 * v_value800
                                        let v_add539: Float = v_mul534 + v_mul538
                                        let v_arrayidx540: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add519) &* 4)
                                        store(v_arrayidx540, Float(v_add539))
                                        v_add542 = v_i_7 &+ 2
                                        (v_t3_9, v_i_7, v_idij_1) = (v_add519, v_add542, v_add518)
                                        continue loop98
                                    } else {
                                        break loop98
                                    }
                                }
                                v_add544 = v_t2_12 &+ v_ido
                                v_inc546 = v_k_10 &+ 1
                                (v_t2_12, v_k_10) = (v_add544, v_inc546)
                                continue loop97
                            } else {
                                break loop97
                            }
                        }
                        v_inc549 = v_j_10 &+ 1
                        (v_t1_12, v_is_1, v_j_10) = (v_add509, v_add508, v_inc549)
                        continue loop95
                    } else {
                        break loop95
                    }
                }
            } else {
                let v_sub453: Int32 = 0 &- v_ido
                v_sub454 = v_sub453 &- 1
                (v_t1_11, v_is_0, v_j_9) = (0, v_sub454, 1)
                loop86: while true {
                    let v_cmp456: Bool = v_j_9 < v_ip
                    if v_cmp456 {
                        v_add459 = v_is_0 &+ v_ido
                        v_add460 = v_t1_11 &+ v_mul1
                        (v_t2_11, v_i_6, v_idij_0) = (v_add460, 2, v_add459)
                        loop88: while true {
                            let v_cmp462: Bool = v_i_6 < v_ido
                            if v_cmp462 {
                                v_add465 = v_t2_11 &+ 2
                                v_add466 = v_idij_0 &+ 2
                                (v_t3_8, v_k_9) = (v_add465, 0)
                                loop90: while true {
                                    let v_cmp468: Bool = v_k_9 < v_l1
                                    if v_cmp468 {
                                        let v_sub471: Int32 = v_add466 &- 1
                                        let v_arrayidx472: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub471) &* 4)
                                        let v_value709: Float = load(v_arrayidx472, Float.self)
                                        let v_sub473: Int32 = v_t3_8 &- 1
                                        let v_arrayidx474: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub473) &* 4)
                                        let v_value712: Float = load(v_arrayidx474, Float.self)
                                        let v_mul475: Float = v_value709 * v_value712
                                        let v_arrayidx476: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add466) &* 4)
                                        let v_value715: Float = load(v_arrayidx476, Float.self)
                                        let v_arrayidx477: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_8) &* 4)
                                        let v_value717: Float = load(v_arrayidx477, Float.self)
                                        let v_mul478: Float = v_value715 * v_value717
                                        let v_sub479: Float = v_mul475 - v_mul478
                                        let v_sub480: Int32 = v_t3_8 &- 1
                                        let v_arrayidx481: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub480) &* 4)
                                        store(v_arrayidx481, Float(v_sub479))
                                        let v_sub482: Int32 = v_add466 &- 1
                                        let v_arrayidx483: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub482) &* 4)
                                        let v_value725: Float = load(v_arrayidx483, Float.self)
                                        let v_arrayidx484: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_8) &* 4)
                                        let v_value727: Float = load(v_arrayidx484, Float.self)
                                        let v_mul485: Float = v_value725 * v_value727
                                        let v_arrayidx486: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add466) &* 4)
                                        let v_value730: Float = load(v_arrayidx486, Float.self)
                                        let v_sub487: Int32 = v_t3_8 &- 1
                                        let v_arrayidx488: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub487) &* 4)
                                        let v_value733: Float = load(v_arrayidx488, Float.self)
                                        let v_mul489: Float = v_value730 * v_value733
                                        let v_add490: Float = v_mul485 + v_mul489
                                        let v_arrayidx491: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t3_8) &* 4)
                                        store(v_arrayidx491, Float(v_add490))
                                        v_add492 = v_t3_8 &+ v_ido
                                        v_inc494 = v_k_9 &+ 1
                                        (v_t3_8, v_k_9) = (v_add492, v_inc494)
                                        continue loop90
                                    } else {
                                        break loop90
                                    }
                                }
                                v_add497 = v_i_6 &+ 2
                                (v_t2_11, v_i_6, v_idij_0) = (v_add465, v_add497, v_add466)
                                continue loop88
                            } else {
                                break loop88
                            }
                        }
                        v_inc500 = v_j_9 &+ 1
                        (v_t1_11, v_is_0, v_j_9) = (v_add460, v_add459, v_inc500)
                        continue loop86
                    } else {
                        break loop86
                    }
                }
            }
        }
    }
    return
}

func watch_dradf2(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int32, _ v_ch: Int32, _ v_wa1: Int32) -> Void {
    var v_add10: Int32 = 0
    var v_add11: Int32 = 0
    var v_add21: Int32 = 0
    var v_add22: Int32 = 0
    var v_add26: Int32 = 0
    var v_add28: Int32 = 0
    var v_add29: Int32 = 0
    var v_add67: Int32 = 0
    var v_add69: Int32 = 0
    var v_add70: Int32 = 0
    var v_add78: Int32 = 0
    var v_add88: Int32 = 0
    var v_add89: Int32 = 0
    var v_add90: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc72: Int32 = 0
    var v_inc92: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_mul: Int32 = 0
    var v_shl: Int32 = 0
    var v_sub27: Int32 = 0
    var v_sub77: Int32 = 0
    var v_t1_0: Int32 = 0
    var v_t1_1: Int32 = 0
    var v_t1_2: Int32 = 0
    var v_t2_0: Int32 = 0
    var v_t2_1: Int32 = 0
    var v_t2_2: Int32 = 0
    var v_t3_0: Int32 = 0
    var v_t3_1: Int32 = 0
    var v_t4_0: Int32 = 0
    var v_t5_0: Int32 = 0
    var v_t6_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_mul = v_l1 &* v_ido
            v_shl = v_ido << 1
            (v_k_0, v_t1_0, v_t2_0) = (0, 0, v_mul)
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_k_0 < v_l1
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // for.body
            let v_arrayidx: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_0) &* 4)
            let v_value21: Float = load(v_arrayidx, Float.self)
            let v_arrayidx1: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
            let v_value23: Float = load(v_arrayidx1, Float.self)
            let v_add: Float = v_value21 + v_value23
            let v_shl2: Int32 = v_t1_0 << 1
            let v_arrayidx3: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_shl2) &* 4)
            store(v_arrayidx3, Float(v_add))
            let v_arrayidx4: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_0) &* 4)
            let v_value29: Float = load(v_arrayidx4, Float.self)
            let v_arrayidx5: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
            let v_value31: Float = load(v_arrayidx5, Float.self)
            let v_sub: Float = v_value29 - v_value31
            let v_shl6: Int32 = v_t1_0 << 1
            let v_add7: Int32 = v_shl6 &+ v_shl
            let v_sub8: Int32 = v_add7 &- 1
            let v_arrayidx9: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub8) &* 4)
            store(v_arrayidx9, Float(v_sub))
            v_add10 = v_t1_0 &+ v_ido
            v_add11 = v_t2_0 &+ v_ido
            v_inc = v_k_0 &+ 1
            (v_k_0, v_t1_0, v_t2_0) = (v_inc, v_add10, v_add11)
            block = 1
            continue
        case 3: // for.end
            let v_cmp12: Bool = v_ido < 2
            if v_cmp12 {
                block = 14
                continue
            }
            block = 4
            continue
        case 4: // if.end
            let v_cmp13: Bool = v_ido == 2
            if v_cmp13 {
                block = 11
                continue
            }
            (v_k_1, v_t1_1, v_t2_1) = (0, 0, v_mul)
            block = 5
            continue
        case 5: // for.cond16
            let v_cmp17: Bool = v_k_1 < v_l1
            if v_cmp17 {
                block = 6
                continue
            }
            block = 10
            continue
        case 6: // for.body18
            let v_shl19: Int32 = v_t1_1 << 1
            let v_shl20: Int32 = v_ido << 1
            v_add21 = v_shl19 &+ v_shl20
            v_add22 = v_t1_1 &+ v_t1_1
            (v_i_0, v_t3_0, v_t4_0, v_t5_0, v_t6_0) = (2, v_t2_1, v_add21, v_t1_1, v_add22)
            block = 7
            continue
        case 7: // for.cond23
            let v_cmp24: Bool = v_i_0 < v_ido
            if v_cmp24 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // for.body25
            v_add26 = v_t3_0 &+ 2
            v_sub27 = v_t4_0 &- 2
            v_add28 = v_t5_0 &+ 2
            v_add29 = v_t6_0 &+ 2
            let v_sub30: Int32 = v_i_0 &- 2
            let v_arrayidx31: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub30) &* 4)
            let v_value79: Float = load(v_arrayidx31, Float.self)
            let v_sub32: Int32 = v_add26 &- 1
            let v_arrayidx33: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub32) &* 4)
            let v_value82: Float = load(v_arrayidx33, Float.self)
            let v_mul34: Float = v_value79 * v_value82
            let v_sub35: Int32 = v_i_0 &- 1
            let v_arrayidx36: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub35) &* 4)
            let v_value86: Float = load(v_arrayidx36, Float.self)
            let v_arrayidx37: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add26) &* 4)
            let v_value88: Float = load(v_arrayidx37, Float.self)
            let v_mul38: Float = v_value86 * v_value88
            let v_add39: Float = v_mul34 + v_mul38
            let v_sub40: Int32 = v_i_0 &- 2
            let v_arrayidx41: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub40) &* 4)
            let v_value93: Float = load(v_arrayidx41, Float.self)
            let v_arrayidx42: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add26) &* 4)
            let v_value95: Float = load(v_arrayidx42, Float.self)
            let v_mul43: Float = v_value93 * v_value95
            let v_sub44: Int32 = v_i_0 &- 1
            let v_arrayidx45: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub44) &* 4)
            let v_value99: Float = load(v_arrayidx45, Float.self)
            let v_sub46: Int32 = v_add26 &- 1
            let v_arrayidx47: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub46) &* 4)
            let v_value102: Float = load(v_arrayidx47, Float.self)
            let v_mul48: Float = v_value99 * v_value102
            let v_sub49: Float = v_mul43 - v_mul48
            let v_arrayidx50: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add28) &* 4)
            let v_value106: Float = load(v_arrayidx50, Float.self)
            let v_add51: Float = v_value106 + v_sub49
            let v_arrayidx52: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add29) &* 4)
            store(v_arrayidx52, Float(v_add51))
            let v_arrayidx53: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add28) &* 4)
            let v_value111: Float = load(v_arrayidx53, Float.self)
            let v_sub54: Float = v_sub49 - v_value111
            let v_arrayidx55: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub27) &* 4)
            store(v_arrayidx55, Float(v_sub54))
            let v_sub56: Int32 = v_add28 &- 1
            let v_arrayidx57: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub56) &* 4)
            let v_value117: Float = load(v_arrayidx57, Float.self)
            let v_add58: Float = v_value117 + v_add39
            let v_sub59: Int32 = v_add29 &- 1
            let v_arrayidx60: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub59) &* 4)
            store(v_arrayidx60, Float(v_add58))
            let v_sub61: Int32 = v_add28 &- 1
            let v_arrayidx62: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub61) &* 4)
            let v_value124: Float = load(v_arrayidx62, Float.self)
            let v_sub63: Float = v_value124 - v_add39
            let v_sub64: Int32 = v_sub27 &- 1
            let v_arrayidx65: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub64) &* 4)
            store(v_arrayidx65, Float(v_sub63))
            v_add67 = v_i_0 &+ 2
            (v_i_0, v_t3_0, v_t4_0, v_t5_0, v_t6_0) = (v_add67, v_add26, v_sub27, v_add28, v_add29)
            block = 7
            continue
        case 9: // for.end68
            v_add69 = v_t1_1 &+ v_ido
            v_add70 = v_t2_1 &+ v_ido
            v_inc72 = v_k_1 &+ 1
            (v_k_1, v_t1_1, v_t2_1) = (v_inc72, v_add69, v_add70)
            block = 5
            continue
        case 10: // for.end73
            let v_rem: Int32 = v_ido % 2
            let v_cmp74: Bool = v_rem == 1
            if v_cmp74 {
                block = 14
                continue
            }
            block = 11
            continue
        case 11: // L105
            v_sub77 = v_ido &- 1
            v_add78 = v_sub77 &+ v_mul
            (v_k_2, v_t1_2, v_t2_2, v_t3_1) = (0, v_ido, v_add78, v_sub77)
            block = 12
            continue
        case 12: // for.cond79
            let v_cmp80: Bool = v_k_2 < v_l1
            if v_cmp80 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // for.body81
            let v_arrayidx82: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_2) &* 4)
            let v_value150: Float = load(v_arrayidx82, Float.self)
            let v_fneg: Float = -(v_value150)
            let v_arrayidx83: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t1_2) &* 4)
            store(v_arrayidx83, Float(v_fneg))
            let v_arrayidx84: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_1) &* 4)
            let v_value155: Float = load(v_arrayidx84, Float.self)
            let v_sub85: Int32 = v_t1_2 &- 1
            let v_arrayidx86: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub85) &* 4)
            store(v_arrayidx86, Float(v_value155))
            let v_shl87: Int32 = v_ido << 1
            v_add88 = v_t1_2 &+ v_shl87
            v_add89 = v_t2_2 &+ v_ido
            v_add90 = v_t3_1 &+ v_ido
            v_inc92 = v_k_2 &+ 1
            (v_k_2, v_t1_2, v_t2_2, v_t3_1) = (v_inc92, v_add88, v_add89, v_add90)
            block = 12
            continue
        case 14: // for.end93
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_dradf4(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int32, _ v_ch: Int32, _ v_wa1: Int32, _ v_wa2: Int32, _ v_wa3: Int32) -> Void {
    var v_add: Int32 = 0
    var v_add147: Int32 = 0
    var v_add149: Int32 = 0
    var v_add158: Int32 = 0
    var v_add192: Int32 = 0
    var v_add193: Int32 = 0
    var v_add194: Int32 = 0
    var v_add195: Int32 = 0
    var v_add25: Int32 = 0
    var v_add26: Int32 = 0
    var v_add27: Int32 = 0
    var v_add28: Int32 = 0
    var v_add38: Int32 = 0
    var v_add42: Int32 = 0
    var v_add43: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc151: Int32 = 0
    var v_inc197: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_mul: Int32 = 0
    var v_shl: Int32 = 0
    var v_shl159: Int32 = 0
    var v_shl160: Int32 = 0
    var v_shl36: Int32 = 0
    var v_shl37: Int32 = 0
    var v_sub156: Int32 = 0
    var v_sub44: Int32 = 0
    var v_t1_0: Int32 = 0
    var v_t1_1: Int32 = 0
    var v_t1_2: Int32 = 0
    var v_t2_0: Int32 = 0
    var v_t2_1: Int32 = 0
    var v_t2_2: Int32 = 0
    var v_t3_0: Int32 = 0
    var v_t4_0: Int32 = 0
    var v_t4_1: Int32 = 0
    var v_t4_2: Int32 = 0
    var v_t5_0: Int32 = 0
    var v_t6_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_mul = v_l1 &* v_ido
            v_shl = v_mul << 1
            let v_shl1: Int32 = v_mul << 1
            v_add = v_mul &+ v_shl1
            (v_t4_0, v_t3_0, v_t2_0, v_t1_0, v_k_0) = (v_shl, 0, v_add, v_mul, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_k_0 < v_l1
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // for.body
            let v_arrayidx: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_0) &* 4)
            let v_value29: Float = load(v_arrayidx, Float.self)
            let v_arrayidx2: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
            let v_value31: Float = load(v_arrayidx2, Float.self)
            let v_add3: Float = v_value29 + v_value31
            let v_arrayidx4: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_0) &* 4)
            let v_value34: Float = load(v_arrayidx4, Float.self)
            let v_arrayidx5: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t4_0) &* 4)
            let v_value36: Float = load(v_arrayidx5, Float.self)
            let v_add6: Float = v_value34 + v_value36
            let v_add7: Float = v_add3 + v_add6
            let v_shl8: Int32 = v_t3_0 << 2
            let v_arrayidx9: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_shl8) &* 4)
            store(v_arrayidx9, Float(v_add7))
            let v_sub: Float = v_add6 - v_add3
            let v_shl10: Int32 = v_ido << 2
            let v_add11: Int32 = v_shl10 &+ v_shl8
            let v_sub12: Int32 = v_add11 &- 1
            let v_arrayidx13: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub12) &* 4)
            store(v_arrayidx13, Float(v_sub))
            let v_arrayidx14: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t3_0) &* 4)
            let v_value49: Float = load(v_arrayidx14, Float.self)
            let v_arrayidx15: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t4_0) &* 4)
            let v_value51: Float = load(v_arrayidx15, Float.self)
            let v_sub16: Float = v_value49 - v_value51
            let v_shl17: Int32 = v_ido << 1
            let v_add18: Int32 = v_shl8 &+ v_shl17
            let v_sub19: Int32 = v_add18 &- 1
            let v_arrayidx20: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub19) &* 4)
            store(v_arrayidx20, Float(v_sub16))
            let v_arrayidx21: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
            let v_value59: Float = load(v_arrayidx21, Float.self)
            let v_arrayidx22: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_0) &* 4)
            let v_value61: Float = load(v_arrayidx22, Float.self)
            let v_sub23: Float = v_value59 - v_value61
            let v_arrayidx24: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add18) &* 4)
            store(v_arrayidx24, Float(v_sub23))
            v_add25 = v_t1_0 &+ v_ido
            v_add26 = v_t2_0 &+ v_ido
            v_add27 = v_t3_0 &+ v_ido
            v_add28 = v_t4_0 &+ v_ido
            v_inc = v_k_0 &+ 1
            (v_t4_0, v_t3_0, v_t2_0, v_t1_0, v_k_0) = (v_add28, v_add27, v_add26, v_add25, v_inc)
            block = 1
            continue
        case 3: // for.end
            let v_cmp29: Bool = v_ido < 2
            if v_cmp29 {
                block = 14
                continue
            }
            block = 4
            continue
        case 4: // if.end
            let v_cmp30: Bool = v_ido == 2
            if v_cmp30 {
                block = 11
                continue
            }
            (v_t1_1, v_k_1) = (0, 0)
            block = 5
            continue
        case 5: // for.cond33
            let v_cmp34: Bool = v_k_1 < v_l1
            if v_cmp34 {
                block = 6
                continue
            }
            block = 10
            continue
        case 6: // for.body35
            v_shl36 = v_t1_1 << 2
            v_shl37 = v_ido << 1
            v_add38 = v_shl37 &+ v_shl36
            (v_t5_0, v_t4_1, v_t2_1, v_i_0) = (v_add38, v_shl36, v_t1_1, 2)
            block = 7
            continue
        case 7: // for.cond39
            let v_cmp40: Bool = v_i_0 < v_ido
            if v_cmp40 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // for.body41
            v_add42 = v_t2_1 &+ 2
            v_add43 = v_t4_1 &+ 2
            v_sub44 = v_t5_0 &- 2
            let v_add45: Int32 = v_add42 &+ v_mul
            let v_sub46: Int32 = v_i_0 &- 2
            let v_arrayidx47: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub46) &* 4)
            let v_value102: Float = load(v_arrayidx47, Float.self)
            let v_sub48: Int32 = v_add45 &- 1
            let v_arrayidx49: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub48) &* 4)
            let v_value105: Float = load(v_arrayidx49, Float.self)
            let v_mul50: Float = v_value102 * v_value105
            let v_sub51: Int32 = v_i_0 &- 1
            let v_arrayidx52: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub51) &* 4)
            let v_value109: Float = load(v_arrayidx52, Float.self)
            let v_arrayidx53: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add45) &* 4)
            let v_value111: Float = load(v_arrayidx53, Float.self)
            let v_mul54: Float = v_value109 * v_value111
            let v_add55: Float = v_mul50 + v_mul54
            let v_sub56: Int32 = v_i_0 &- 2
            let v_arrayidx57: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub56) &* 4)
            let v_value116: Float = load(v_arrayidx57, Float.self)
            let v_arrayidx58: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add45) &* 4)
            let v_value118: Float = load(v_arrayidx58, Float.self)
            let v_mul59: Float = v_value116 * v_value118
            let v_sub60: Int32 = v_i_0 &- 1
            let v_arrayidx61: Int32 = (v_wa1) &+ (Int32(truncatingIfNeeded: v_sub60) &* 4)
            let v_value122: Float = load(v_arrayidx61, Float.self)
            let v_sub62: Int32 = v_add45 &- 1
            let v_arrayidx63: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub62) &* 4)
            let v_value125: Float = load(v_arrayidx63, Float.self)
            let v_mul64: Float = v_value122 * v_value125
            let v_sub65: Float = v_mul59 - v_mul64
            let v_add66: Int32 = v_add45 &+ v_mul
            let v_sub67: Int32 = v_i_0 &- 2
            let v_arrayidx68: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub67) &* 4)
            let v_value131: Float = load(v_arrayidx68, Float.self)
            let v_sub69: Int32 = v_add66 &- 1
            let v_arrayidx70: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub69) &* 4)
            let v_value134: Float = load(v_arrayidx70, Float.self)
            let v_mul71: Float = v_value131 * v_value134
            let v_sub72: Int32 = v_i_0 &- 1
            let v_arrayidx73: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub72) &* 4)
            let v_value138: Float = load(v_arrayidx73, Float.self)
            let v_arrayidx74: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add66) &* 4)
            let v_value140: Float = load(v_arrayidx74, Float.self)
            let v_mul75: Float = v_value138 * v_value140
            let v_add76: Float = v_mul71 + v_mul75
            let v_sub77: Int32 = v_i_0 &- 2
            let v_arrayidx78: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub77) &* 4)
            let v_value145: Float = load(v_arrayidx78, Float.self)
            let v_arrayidx79: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add66) &* 4)
            let v_value147: Float = load(v_arrayidx79, Float.self)
            let v_mul80: Float = v_value145 * v_value147
            let v_sub81: Int32 = v_i_0 &- 1
            let v_arrayidx82: Int32 = (v_wa2) &+ (Int32(truncatingIfNeeded: v_sub81) &* 4)
            let v_value151: Float = load(v_arrayidx82, Float.self)
            let v_sub83: Int32 = v_add66 &- 1
            let v_arrayidx84: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub83) &* 4)
            let v_value154: Float = load(v_arrayidx84, Float.self)
            let v_mul85: Float = v_value151 * v_value154
            let v_sub86: Float = v_mul80 - v_mul85
            let v_add87: Int32 = v_add66 &+ v_mul
            let v_sub88: Int32 = v_i_0 &- 2
            let v_arrayidx89: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub88) &* 4)
            let v_value160: Float = load(v_arrayidx89, Float.self)
            let v_sub90: Int32 = v_add87 &- 1
            let v_arrayidx91: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub90) &* 4)
            let v_value163: Float = load(v_arrayidx91, Float.self)
            let v_mul92: Float = v_value160 * v_value163
            let v_sub93: Int32 = v_i_0 &- 1
            let v_arrayidx94: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub93) &* 4)
            let v_value167: Float = load(v_arrayidx94, Float.self)
            let v_arrayidx95: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add87) &* 4)
            let v_value169: Float = load(v_arrayidx95, Float.self)
            let v_mul96: Float = v_value167 * v_value169
            let v_add97: Float = v_mul92 + v_mul96
            let v_sub98: Int32 = v_i_0 &- 2
            let v_arrayidx99: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub98) &* 4)
            let v_value174: Float = load(v_arrayidx99, Float.self)
            let v_arrayidx100: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add87) &* 4)
            let v_value176: Float = load(v_arrayidx100, Float.self)
            let v_mul101: Float = v_value174 * v_value176
            let v_sub102: Int32 = v_i_0 &- 1
            let v_arrayidx103: Int32 = (v_wa3) &+ (Int32(truncatingIfNeeded: v_sub102) &* 4)
            let v_value180: Float = load(v_arrayidx103, Float.self)
            let v_sub104: Int32 = v_add87 &- 1
            let v_arrayidx105: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub104) &* 4)
            let v_value183: Float = load(v_arrayidx105, Float.self)
            let v_mul106: Float = v_value180 * v_value183
            let v_sub107: Float = v_mul101 - v_mul106
            let v_add108: Float = v_add55 + v_add97
            let v_sub109: Float = v_add97 - v_add55
            let v_add110: Float = v_sub65 + v_sub107
            let v_sub111: Float = v_sub65 - v_sub107
            let v_arrayidx112: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add42) &* 4)
            let v_value191: Float = load(v_arrayidx112, Float.self)
            let v_add113: Float = v_value191 + v_sub86
            let v_arrayidx114: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add42) &* 4)
            let v_value194: Float = load(v_arrayidx114, Float.self)
            let v_sub115: Float = v_value194 - v_sub86
            let v_sub116: Int32 = v_add42 &- 1
            let v_arrayidx117: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub116) &* 4)
            let v_value198: Float = load(v_arrayidx117, Float.self)
            let v_add118: Float = v_value198 + v_add76
            let v_sub119: Int32 = v_add42 &- 1
            let v_arrayidx120: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub119) &* 4)
            let v_value202: Float = load(v_arrayidx120, Float.self)
            let v_sub121: Float = v_value202 - v_add76
            let v_add122: Float = v_add108 + v_add118
            let v_sub123: Int32 = v_add43 &- 1
            let v_arrayidx124: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub123) &* 4)
            store(v_arrayidx124, Float(v_add122))
            let v_add125: Float = v_add110 + v_add113
            let v_arrayidx126: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add43) &* 4)
            store(v_arrayidx126, Float(v_add125))
            let v_sub127: Float = v_sub121 - v_sub111
            let v_sub128: Int32 = v_sub44 &- 1
            let v_arrayidx129: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub128) &* 4)
            store(v_arrayidx129, Float(v_sub127))
            let v_sub130: Float = v_sub109 - v_sub115
            let v_arrayidx131: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub44) &* 4)
            store(v_arrayidx131, Float(v_sub130))
            let v_add132: Float = v_sub111 + v_sub121
            let v_add133: Int32 = v_add43 &+ v_shl37
            let v_sub134: Int32 = v_add133 &- 1
            let v_arrayidx135: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub134) &* 4)
            store(v_arrayidx135, Float(v_add132))
            let v_add136: Float = v_sub109 + v_sub115
            let v_add137: Int32 = v_add43 &+ v_shl37
            let v_arrayidx138: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add137) &* 4)
            store(v_arrayidx138, Float(v_add136))
            let v_sub139: Float = v_add118 - v_add108
            let v_add140: Int32 = v_sub44 &+ v_shl37
            let v_sub141: Int32 = v_add140 &- 1
            let v_arrayidx142: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub141) &* 4)
            store(v_arrayidx142, Float(v_sub139))
            let v_sub143: Float = v_add110 - v_add113
            let v_add144: Int32 = v_sub44 &+ v_shl37
            let v_arrayidx145: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add144) &* 4)
            store(v_arrayidx145, Float(v_sub143))
            v_add147 = v_i_0 &+ 2
            (v_t5_0, v_t4_1, v_t2_1, v_i_0) = (v_sub44, v_add43, v_add42, v_add147)
            block = 7
            continue
        case 9: // for.end148
            v_add149 = v_t1_1 &+ v_ido
            v_inc151 = v_k_1 &+ 1
            (v_t1_1, v_k_1) = (v_add149, v_inc151)
            block = 5
            continue
        case 10: // for.end152
            let v_and: Int32 = v_ido & 1
            let v_tobool: Bool = v_and != 0
            if v_tobool {
                block = 14
                continue
            }
            block = 11
            continue
        case 11: // L105
            let v_add155: Int32 = v_mul &+ v_ido
            v_sub156 = v_add155 &- 1
            let v_shl157: Int32 = v_mul << 1
            v_add158 = v_sub156 &+ v_shl157
            v_shl159 = v_ido << 2
            v_shl160 = v_ido << 1
            (v_t6_0, v_t4_2, v_t2_2, v_t1_2, v_k_2) = (v_ido, v_ido, v_add158, v_sub156, 0)
            block = 12
            continue
        case 12: // for.cond161
            let v_cmp162: Bool = v_k_2 < v_l1
            if v_cmp162 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // for.body163
            let v_value262: Float = load(watchTableBase + 25672, Float.self)
            let v_fneg: Float = -(v_value262)
            let v_arrayidx164: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_2) &* 4)
            let v_value265: Float = load(v_arrayidx164, Float.self)
            let v_arrayidx165: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_2) &* 4)
            let v_value267: Float = load(v_arrayidx165, Float.self)
            let v_add166: Float = v_value265 + v_value267
            let v_mul167: Float = v_fneg * v_add166
            let v_value270: Float = load(watchTableBase + 25672, Float.self)
            let v_arrayidx168: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t1_2) &* 4)
            let v_value272: Float = load(v_arrayidx168, Float.self)
            let v_arrayidx169: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_2) &* 4)
            let v_value274: Float = load(v_arrayidx169, Float.self)
            let v_sub170: Float = v_value272 - v_value274
            let v_mul171: Float = v_value270 * v_sub170
            let v_sub172: Int32 = v_t6_0 &- 1
            let v_arrayidx173: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub172) &* 4)
            let v_value279: Float = load(v_arrayidx173, Float.self)
            let v_add174: Float = v_mul171 + v_value279
            let v_sub175: Int32 = v_t4_2 &- 1
            let v_arrayidx176: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub175) &* 4)
            store(v_arrayidx176, Float(v_add174))
            let v_sub177: Int32 = v_t6_0 &- 1
            let v_arrayidx178: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub177) &* 4)
            let v_value286: Float = load(v_arrayidx178, Float.self)
            let v_sub179: Float = v_value286 - v_mul171
            let v_add180: Int32 = v_t4_2 &+ v_shl160
            let v_sub181: Int32 = v_add180 &- 1
            let v_arrayidx182: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub181) &* 4)
            store(v_arrayidx182, Float(v_sub179))
            let v_add183: Int32 = v_t1_2 &+ v_mul
            let v_arrayidx184: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add183) &* 4)
            let v_value294: Float = load(v_arrayidx184, Float.self)
            let v_sub185: Float = v_mul167 - v_value294
            let v_arrayidx186: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t4_2) &* 4)
            store(v_arrayidx186, Float(v_sub185))
            let v_add187: Int32 = v_t1_2 &+ v_mul
            let v_arrayidx188: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add187) &* 4)
            let v_value300: Float = load(v_arrayidx188, Float.self)
            let v_add189: Float = v_mul167 + v_value300
            let v_add190: Int32 = v_t4_2 &+ v_shl160
            let v_arrayidx191: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add190) &* 4)
            store(v_arrayidx191, Float(v_add189))
            v_add192 = v_t1_2 &+ v_ido
            v_add193 = v_t2_2 &+ v_ido
            v_add194 = v_t4_2 &+ v_shl159
            v_add195 = v_t6_0 &+ v_ido
            v_inc197 = v_k_2 &+ 1
            (v_t6_0, v_t4_2, v_t2_2, v_t1_2, v_k_2) = (v_add195, v_add194, v_add193, v_add192, v_inc197)
            block = 12
            continue
        case 14: // for.end198
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_dradfg(_ v_ido: Int32, _ v_ip: Int32, _ v_l1: Int32, _ v_idl1: Int32, _ v_cc: Int32, _ v_c1: Int32, _ v_c2: Int32, _ v_ch: Int32, _ v_ch2: Int32, _ v_wa: Int32) -> Void {
    var v_add121: Int32 = 0
    var v_add126: Int32 = 0
    var v_add140: Int32 = 0
    var v_add146: Int32 = 0
    var v_add147: Int32 = 0
    var v_add15: Int32 = 0
    var v_add154: Int32 = 0
    var v_add155: Int32 = 0
    var v_add182: Int32 = 0
    var v_add192: Int32 = 0
    var v_add202: Int32 = 0
    var v_add203: Int32 = 0
    var v_add22: Int32 = 0
    var v_add227: Int32 = 0
    var v_add229: Int32 = 0
    var v_add230: Int32 = 0
    var v_add252: Int32 = 0
    var v_add260: Int32 = 0
    var v_add261: Int32 = 0
    var v_add283: Int32 = 0
    var v_add290: Float = 0
    var v_add316: Int32 = 0
    var v_add323: Float = 0
    var v_add353: Int32 = 0
    var v_add37: Int32 = 0
    var v_add38: Int32 = 0
    var v_add387: Int32 = 0
    var v_add388: Int32 = 0
    var v_add40: Int32 = 0
    var v_add402: Int32 = 0
    var v_add403: Int32 = 0
    var v_add415: Int32 = 0
    var v_add416: Int32 = 0
    var v_add427: Int32 = 0
    var v_add428: Int32 = 0
    var v_add429: Int32 = 0
    var v_add450: Int32 = 0
    var v_add451: Int32 = 0
    var v_add452: Int32 = 0
    var v_add46: Int32 = 0
    var v_add498: Int32 = 0
    var v_add500: Int32 = 0
    var v_add501: Int32 = 0
    var v_add502: Int32 = 0
    var v_add503: Int32 = 0
    var v_add51: Int32 = 0
    var v_add516: Int32 = 0
    var v_add517: Int32 = 0
    var v_add518: Int32 = 0
    var v_add52: Int32 = 0
    var v_add526: Int32 = 0
    var v_add527: Int32 = 0
    var v_add528: Int32 = 0
    var v_add555: Int32 = 0
    var v_add556: Int32 = 0
    var v_add557: Int32 = 0
    var v_add558: Int32 = 0
    var v_add563: Int32 = 0
    var v_add75: Int32 = 0
    var v_add87: Int32 = 0
    var v_add89: Int32 = 0
    var v_add94: Int32 = 0
    var v_add95: Int32 = 0
    var v_ai1_0: Float = 0
    var v_ai2_0: Float = 0
    var v_ar1_0: Float = 0
    var v_ar2_0: Float = 0
    var v_conv2: Float = 0
    var v_conv4: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_i_6: Int32 = 0
    var v_i_7: Int32 = 0
    var v_idij_0: Int32 = 0
    var v_idij_1: Int32 = 0
    var v_ik_0: Int32 = 0
    var v_ik_1: Int32 = 0
    var v_ik_2: Int32 = 0
    var v_ik_3: Int32 = 0
    var v_ik_4: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc123: Int32 = 0
    var v_inc129: Int32 = 0
    var v_inc179: Int32 = 0
    var v_inc185: Int32 = 0
    var v_inc232: Int32 = 0
    var v_inc235: Int32 = 0
    var v_inc24: Int32 = 0
    var v_inc245: Int32 = 0
    var v_inc27: Int32 = 0
    var v_inc271: Int32 = 0
    var v_inc274: Int32 = 0
    var v_inc296: Int32 = 0
    var v_inc300: Int32 = 0
    var v_inc302: Int32 = 0
    var v_inc305: Int32 = 0
    var v_inc308: Int32 = 0
    var v_inc328: Int32 = 0
    var v_inc331: Int32 = 0
    var v_inc334: Int32 = 0
    var v_inc337: Int32 = 0
    var v_inc341: Int32 = 0
    var v_inc344: Int32 = 0
    var v_inc347: Int32 = 0
    var v_inc358: Int32 = 0
    var v_inc363: Int32 = 0
    var v_inc366: Int32 = 0
    var v_inc380: Int32 = 0
    var v_inc382: Int32 = 0
    var v_inc385: Int32 = 0
    var v_inc390: Int32 = 0
    var v_inc405: Int32 = 0
    var v_inc408: Int32 = 0
    var v_inc431: Int32 = 0
    var v_inc434: Int32 = 0
    var v_inc505: Int32 = 0
    var v_inc508: Int32 = 0
    var v_inc560: Int32 = 0
    var v_inc566: Int32 = 0
    var v_inc78: Int32 = 0
    var v_inc81: Int32 = 0
    var v_is_0: Int32 = 0
    var v_is_1: Int32 = 0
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
    var v_k_10: Int32 = 0
    var v_k_2: Int32 = 0
    var v_k_3: Int32 = 0
    var v_k_4: Int32 = 0
    var v_k_5: Int32 = 0
    var v_k_6: Int32 = 0
    var v_k_7: Int32 = 0
    var v_k_8: Int32 = 0
    var v_k_9: Int32 = 0
    var v_l_0: Int32 = 0
    var v_mul: Int32 = 0
    var v_mul132: Int32 = 0
    var v_mul247: Int32 = 0
    var v_mul276: Int32 = 0
    var v_mul278: Int32 = 0
    var v_mul311: Int32 = 0
    var v_mul410: Int32 = 0
    var v_mul445: Int32 = 0
    var v_mul511: Int32 = 0
    var v_mul6: Int32 = 0
    var v_shl: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr5: Int32 = 0
    var v_sub141: Int32 = 0
    var v_sub148: Int32 = 0
    var v_sub149: Int32 = 0
    var v_sub193: Int32 = 0
    var v_sub253: Int32 = 0
    var v_sub254: Int32 = 0
    var v_sub255: Int32 = 0
    var v_sub284: Int32 = 0
    var v_sub287: Float = 0
    var v_sub29: Int32 = 0
    var v_sub317: Int32 = 0
    var v_sub320: Float = 0
    var v_sub417: Int32 = 0
    var v_sub444: Int32 = 0
    var v_sub45: Int32 = 0
    var v_sub453: Int32 = 0
    var v_sub510: Int32 = 0
    var v_sub519: Int32 = 0
    var v_sub525: Int32 = 0
    var v_sub88: Int32 = 0
    var v_t1_0: Int32 = 0
    var v_t1_1: Int32 = 0
    var v_t1_10: Int32 = 0
    var v_t1_11: Int32 = 0
    var v_t1_12: Int32 = 0
    var v_t1_2: Int32 = 0
    var v_t1_3: Int32 = 0
    var v_t1_4: Int32 = 0
    var v_t1_5: Int32 = 0
    var v_t1_6: Int32 = 0
    var v_t1_7: Int32 = 0
    var v_t1_8: Int32 = 0
    var v_t1_9: Int32 = 0
    var v_t2_0: Int32 = 0
    var v_t2_1: Int32 = 0
    var v_t2_2: Int32 = 0
    var v_t2_3: Int32 = 0
    var v_t2_4: Int32 = 0
    var v_t2_5: Int32 = 0
    var v_t2_6: Int32 = 0
    var v_t2_7: Int32 = 0
    var v_t2_8: Int32 = 0
    var v_t2_9: Int32 = 0
    var v_t3_0: Int32 = 0
    var v_t3_1: Int32 = 0
    var v_t3_2: Int32 = 0
    var v_t3_3: Int32 = 0
    var v_t3_4: Int32 = 0
    var v_t3_5: Int32 = 0
    var v_t3_6: Int32 = 0
    var v_t3_7: Int32 = 0
    var v_t3_8: Int32 = 0
    var v_t4_0: Int32 = 0
    var v_t4_1: Int32 = 0
    var v_t4_2: Int32 = 0
    var v_t4_3: Int32 = 0
    var v_t4_4: Int32 = 0
    var v_t4_5: Int32 = 0
    var v_t4_6: Int32 = 0
    var v_t4_7: Int32 = 0
    var v_t4_8: Int32 = 0
    var v_t5_0: Int32 = 0
    var v_t5_1: Int32 = 0
    var v_t5_2: Int32 = 0
    var v_t5_3: Int32 = 0
    var v_t5_4: Int32 = 0
    var v_t5_5: Int32 = 0
    var v_t5_6: Int32 = 0
    var v_t6_0: Int32 = 0
    var v_t6_1: Int32 = 0
    var v_t6_2: Int32 = 0
    var v_t6_3: Int32 = 0
    var v_t6_4: Int32 = 0
    var v_t6_5: Int32 = 0
    var v_t6_6: Int32 = 0
    var v_t7_0: Int32 = 0
    var v_t7_1: Int32 = 0
    var v_t7_2: Int32 = 0
    var v_t7_3: Int32 = 0
    var v_t7_4: Int32 = 0
    var v_t8_0: Int32 = 0
    var v_t8_1: Int32 = 0
    var v_t8_2: Int32 = 0
    var v_t9_0: Int32 = 0
    var v_t9_1: Int32 = 0
    var v_t9_2: Int32 = 0
    let v_value10: Float = load(watchTableBase + 25676, Float.self)
    let v_conv: Float = Float(v_ip)
    let v_div: Float = v_value10 / v_conv
    let v_conv1: Double = Double(v_div)
    let v_value14: Double = watch_llvm_cos_f64(v_conv1)
    v_conv2 = Float(v_value14)
    let v_conv3: Double = Double(v_div)
    let v_value18: Double = watch_llvm_sin_f64(v_conv3)
    v_conv4 = Float(v_value18)
    let v_add: Int32 = v_ip &+ 1
    v_shr = v_add >> 1
    let v_sub: Int32 = v_ido &- 1
    v_shr5 = v_sub >> 1
    v_mul = v_l1 &* v_ido
    v_mul6 = v_ip &* v_ido
    let v_cmp: Bool = v_ido == 1
    if v_cmp {
    } else {
        v_ik_0 = 0
        loop1: while true {
            let v_cmp8: Bool = v_ik_0 < v_idl1
            if v_cmp8 {
                let v_arrayidx: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_ik_0) &* 4)
                let v_value39: Float = load(v_arrayidx, Float.self)
                let v_arrayidx10: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_ik_0) &* 4)
                store(v_arrayidx10, Float(v_value39))
                v_inc = v_ik_0 &+ 1
                v_ik_0 = v_inc
                continue loop1
            } else {
                (v_t1_0, v_j_0) = (0, 1)
                break loop1
            }
        }
        loop3: while true {
            let v_cmp12: Bool = v_j_0 < v_ip
            if v_cmp12 {
                v_add15 = v_t1_0 &+ v_mul
                (v_t2_0, v_k_0) = (v_add15, 0)
                loop5: while true {
                    let v_cmp17: Bool = v_k_0 < v_l1
                    if v_cmp17 {
                        let v_arrayidx20: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
                        let v_value62: Float = load(v_arrayidx20, Float.self)
                        let v_arrayidx21: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t2_0) &* 4)
                        store(v_arrayidx21, Float(v_value62))
                        v_add22 = v_t2_0 &+ v_ido
                        v_inc24 = v_k_0 &+ 1
                        (v_t2_0, v_k_0) = (v_add22, v_inc24)
                        continue loop5
                    } else {
                        break loop5
                    }
                }
                v_inc27 = v_j_0 &+ 1
                (v_t1_0, v_j_0) = (v_add15, v_inc27)
                continue loop3
            } else {
                break loop3
            }
        }
        v_sub29 = 0 &- v_ido
        let v_cmp30: Bool = v_shr5 > v_l1
        if v_cmp30 {
            (v_t1_1, v_is_0, v_j_1) = (0, v_sub29, 1)
            loop9: while true {
                let v_cmp34: Bool = v_j_1 < v_ip
                if v_cmp34 {
                    v_add37 = v_t1_1 &+ v_mul
                    v_add38 = v_is_0 &+ v_ido
                    let v_sub39: Int32 = 0 &- v_ido
                    v_add40 = v_sub39 &+ v_add37
                    (v_t2_1, v_k_1) = (v_add40, 0)
                    loop11: while true {
                        let v_cmp42: Bool = v_k_1 < v_l1
                        if v_cmp42 {
                            v_sub45 = v_add38 &- 1
                            v_add46 = v_t2_1 &+ v_ido
                            (v_t3_0, v_i_0, v_idij_0) = (v_add46, 2, v_sub45)
                            loop13: while true {
                                let v_cmp48: Bool = v_i_0 < v_ido
                                if v_cmp48 {
                                    v_add51 = v_idij_0 &+ 2
                                    v_add52 = v_t3_0 &+ 2
                                    let v_sub53: Int32 = v_add51 &- 1
                                    let v_arrayidx54: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub53) &* 4)
                                    let v_value109: Float = load(v_arrayidx54, Float.self)
                                    let v_sub55: Int32 = v_add52 &- 1
                                    let v_arrayidx56: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub55) &* 4)
                                    let v_value112: Float = load(v_arrayidx56, Float.self)
                                    let v_mul57: Float = v_value109 * v_value112
                                    let v_arrayidx58: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add51) &* 4)
                                    let v_value115: Float = load(v_arrayidx58, Float.self)
                                    let v_arrayidx59: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add52) &* 4)
                                    let v_value117: Float = load(v_arrayidx59, Float.self)
                                    let v_mul60: Float = v_value115 * v_value117
                                    let v_add61: Float = v_mul57 + v_mul60
                                    let v_sub62: Int32 = v_add52 &- 1
                                    let v_arrayidx63: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub62) &* 4)
                                    store(v_arrayidx63, Float(v_add61))
                                    let v_sub64: Int32 = v_add51 &- 1
                                    let v_arrayidx65: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub64) &* 4)
                                    let v_value125: Float = load(v_arrayidx65, Float.self)
                                    let v_arrayidx66: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add52) &* 4)
                                    let v_value127: Float = load(v_arrayidx66, Float.self)
                                    let v_mul67: Float = v_value125 * v_value127
                                    let v_arrayidx68: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add51) &* 4)
                                    let v_value130: Float = load(v_arrayidx68, Float.self)
                                    let v_sub69: Int32 = v_add52 &- 1
                                    let v_arrayidx70: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub69) &* 4)
                                    let v_value133: Float = load(v_arrayidx70, Float.self)
                                    let v_mul71: Float = v_value130 * v_value133
                                    let v_sub72: Float = v_mul67 - v_mul71
                                    let v_arrayidx73: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add52) &* 4)
                                    store(v_arrayidx73, Float(v_sub72))
                                    v_add75 = v_i_0 &+ 2
                                    (v_t3_0, v_i_0, v_idij_0) = (v_add52, v_add75, v_add51)
                                    continue loop13
                                } else {
                                    break loop13
                                }
                            }
                            v_inc78 = v_k_1 &+ 1
                            (v_t2_1, v_k_1) = (v_add46, v_inc78)
                            continue loop11
                        } else {
                            break loop11
                        }
                    }
                    v_inc81 = v_j_1 &+ 1
                    (v_t1_1, v_is_0, v_j_1) = (v_add37, v_add38, v_inc81)
                    continue loop9
                } else {
                    break loop9
                }
            }
        } else {
            (v_t1_2, v_is_1, v_j_2) = (0, v_sub29, 1)
            loop17: while true {
                let v_cmp84: Bool = v_j_2 < v_ip
                if v_cmp84 {
                    v_add87 = v_is_1 &+ v_ido
                    v_sub88 = v_add87 &- 1
                    v_add89 = v_t1_2 &+ v_mul
                    (v_t2_2, v_i_1, v_idij_1) = (v_add89, 2, v_sub88)
                    loop19: while true {
                        let v_cmp91: Bool = v_i_1 < v_ido
                        if v_cmp91 {
                            v_add94 = v_idij_1 &+ 2
                            v_add95 = v_t2_2 &+ 2
                            (v_t3_1, v_k_2) = (v_add95, 0)
                            loop21: while true {
                                let v_cmp97: Bool = v_k_2 < v_l1
                                if v_cmp97 {
                                    let v_sub100: Int32 = v_add94 &- 1
                                    let v_arrayidx101: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub100) &* 4)
                                    let v_value175: Float = load(v_arrayidx101, Float.self)
                                    let v_sub102: Int32 = v_t3_1 &- 1
                                    let v_arrayidx103: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub102) &* 4)
                                    let v_value178: Float = load(v_arrayidx103, Float.self)
                                    let v_mul104: Float = v_value175 * v_value178
                                    let v_arrayidx105: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add94) &* 4)
                                    let v_value181: Float = load(v_arrayidx105, Float.self)
                                    let v_arrayidx106: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t3_1) &* 4)
                                    let v_value183: Float = load(v_arrayidx106, Float.self)
                                    let v_mul107: Float = v_value181 * v_value183
                                    let v_add108: Float = v_mul104 + v_mul107
                                    let v_sub109: Int32 = v_t3_1 &- 1
                                    let v_arrayidx110: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub109) &* 4)
                                    store(v_arrayidx110, Float(v_add108))
                                    let v_sub111: Int32 = v_add94 &- 1
                                    let v_arrayidx112: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub111) &* 4)
                                    let v_value191: Float = load(v_arrayidx112, Float.self)
                                    let v_arrayidx113: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_t3_1) &* 4)
                                    let v_value193: Float = load(v_arrayidx113, Float.self)
                                    let v_mul114: Float = v_value191 * v_value193
                                    let v_arrayidx115: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add94) &* 4)
                                    let v_value196: Float = load(v_arrayidx115, Float.self)
                                    let v_sub116: Int32 = v_t3_1 &- 1
                                    let v_arrayidx117: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub116) &* 4)
                                    let v_value199: Float = load(v_arrayidx117, Float.self)
                                    let v_mul118: Float = v_value196 * v_value199
                                    let v_sub119: Float = v_mul114 - v_mul118
                                    let v_arrayidx120: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_1) &* 4)
                                    store(v_arrayidx120, Float(v_sub119))
                                    v_add121 = v_t3_1 &+ v_ido
                                    v_inc123 = v_k_2 &+ 1
                                    (v_t3_1, v_k_2) = (v_add121, v_inc123)
                                    continue loop21
                                } else {
                                    break loop21
                                }
                            }
                            v_add126 = v_i_1 &+ 2
                            (v_t2_2, v_i_1, v_idij_1) = (v_add95, v_add126, v_add94)
                            continue loop19
                        } else {
                            break loop19
                        }
                    }
                    v_inc129 = v_j_2 &+ 1
                    (v_t1_2, v_is_1, v_j_2) = (v_add89, v_add87, v_inc129)
                    continue loop17
                } else {
                    break loop17
                }
            }
        }
        v_mul132 = v_ip &* v_mul
        let v_cmp133: Bool = v_shr5 < v_l1
        if v_cmp133 {
            (v_t2_3, v_t1_3, v_j_3) = (v_mul132, 0, 1)
            loop26: while true {
                let v_cmp137: Bool = v_j_3 < v_shr
                if v_cmp137 {
                    v_add140 = v_t1_3 &+ v_mul
                    v_sub141 = v_t2_3 &- v_mul
                    (v_t4_0, v_t3_2, v_i_2) = (v_sub141, v_add140, 2)
                    loop28: while true {
                        let v_cmp143: Bool = v_i_2 < v_ido
                        if v_cmp143 {
                            v_add146 = v_t3_2 &+ 2
                            v_add147 = v_t4_0 &+ 2
                            v_sub148 = v_add146 &- v_ido
                            v_sub149 = v_add147 &- v_ido
                            (v_t5_0, v_t6_0, v_k_3) = (v_sub148, v_sub149, 0)
                            loop30: while true {
                                let v_cmp151: Bool = v_k_3 < v_l1
                                if v_cmp151 {
                                    v_add154 = v_t5_0 &+ v_ido
                                    v_add155 = v_t6_0 &+ v_ido
                                    let v_sub156: Int32 = v_add154 &- 1
                                    let v_arrayidx157: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub156) &* 4)
                                    let v_value249: Float = load(v_arrayidx157, Float.self)
                                    let v_sub158: Int32 = v_add155 &- 1
                                    let v_arrayidx159: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub158) &* 4)
                                    let v_value252: Float = load(v_arrayidx159, Float.self)
                                    let v_add160: Float = v_value249 + v_value252
                                    let v_sub161: Int32 = v_add154 &- 1
                                    let v_arrayidx162: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub161) &* 4)
                                    store(v_arrayidx162, Float(v_add160))
                                    let v_arrayidx163: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add154) &* 4)
                                    let v_value258: Float = load(v_arrayidx163, Float.self)
                                    let v_arrayidx164: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add155) &* 4)
                                    let v_value260: Float = load(v_arrayidx164, Float.self)
                                    let v_sub165: Float = v_value258 - v_value260
                                    let v_sub166: Int32 = v_add155 &- 1
                                    let v_arrayidx167: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub166) &* 4)
                                    store(v_arrayidx167, Float(v_sub165))
                                    let v_arrayidx168: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add154) &* 4)
                                    let v_value266: Float = load(v_arrayidx168, Float.self)
                                    let v_arrayidx169: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add155) &* 4)
                                    let v_value268: Float = load(v_arrayidx169, Float.self)
                                    let v_add170: Float = v_value266 + v_value268
                                    let v_arrayidx171: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add154) &* 4)
                                    store(v_arrayidx171, Float(v_add170))
                                    let v_sub172: Int32 = v_add155 &- 1
                                    let v_arrayidx173: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub172) &* 4)
                                    let v_value274: Float = load(v_arrayidx173, Float.self)
                                    let v_sub174: Int32 = v_add154 &- 1
                                    let v_arrayidx175: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub174) &* 4)
                                    let v_value277: Float = load(v_arrayidx175, Float.self)
                                    let v_sub176: Float = v_value274 - v_value277
                                    let v_arrayidx177: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add155) &* 4)
                                    store(v_arrayidx177, Float(v_sub176))
                                    v_inc179 = v_k_3 &+ 1
                                    (v_t5_0, v_t6_0, v_k_3) = (v_add154, v_add155, v_inc179)
                                    continue loop30
                                } else {
                                    break loop30
                                }
                            }
                            v_add182 = v_i_2 &+ 2
                            (v_t4_0, v_t3_2, v_i_2) = (v_add147, v_add146, v_add182)
                            continue loop28
                        } else {
                            break loop28
                        }
                    }
                    v_inc185 = v_j_3 &+ 1
                    (v_t2_3, v_t1_3, v_j_3) = (v_sub141, v_add140, v_inc185)
                    continue loop26
                } else {
                    break loop26
                }
            }
        } else {
            (v_t2_4, v_t1_4, v_j_4) = (v_mul132, 0, 1)
            loop34: while true {
                let v_cmp189: Bool = v_j_4 < v_shr
                if v_cmp189 {
                    v_add192 = v_t1_4 &+ v_mul
                    v_sub193 = v_t2_4 &- v_mul
                    (v_t4_1, v_t3_3, v_k_4) = (v_sub193, v_add192, 0)
                    loop36: while true {
                        let v_cmp195: Bool = v_k_4 < v_l1
                        if v_cmp195 {
                            (v_t5_1, v_t6_1, v_i_3) = (v_t3_3, v_t4_1, 2)
                            loop37: while true {
                                let v_cmp199: Bool = v_i_3 < v_ido
                                if v_cmp199 {
                                    v_add202 = v_t5_1 &+ 2
                                    v_add203 = v_t6_1 &+ 2
                                    let v_sub204: Int32 = v_add202 &- 1
                                    let v_arrayidx205: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub204) &* 4)
                                    let v_value317: Float = load(v_arrayidx205, Float.self)
                                    let v_sub206: Int32 = v_add203 &- 1
                                    let v_arrayidx207: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub206) &* 4)
                                    let v_value320: Float = load(v_arrayidx207, Float.self)
                                    let v_add208: Float = v_value317 + v_value320
                                    let v_sub209: Int32 = v_add202 &- 1
                                    let v_arrayidx210: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub209) &* 4)
                                    store(v_arrayidx210, Float(v_add208))
                                    let v_arrayidx211: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add202) &* 4)
                                    let v_value326: Float = load(v_arrayidx211, Float.self)
                                    let v_arrayidx212: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add203) &* 4)
                                    let v_value328: Float = load(v_arrayidx212, Float.self)
                                    let v_sub213: Float = v_value326 - v_value328
                                    let v_sub214: Int32 = v_add203 &- 1
                                    let v_arrayidx215: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_sub214) &* 4)
                                    store(v_arrayidx215, Float(v_sub213))
                                    let v_arrayidx216: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add202) &* 4)
                                    let v_value334: Float = load(v_arrayidx216, Float.self)
                                    let v_arrayidx217: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add203) &* 4)
                                    let v_value336: Float = load(v_arrayidx217, Float.self)
                                    let v_add218: Float = v_value334 + v_value336
                                    let v_arrayidx219: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add202) &* 4)
                                    store(v_arrayidx219, Float(v_add218))
                                    let v_sub220: Int32 = v_add203 &- 1
                                    let v_arrayidx221: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub220) &* 4)
                                    let v_value342: Float = load(v_arrayidx221, Float.self)
                                    let v_sub222: Int32 = v_add202 &- 1
                                    let v_arrayidx223: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub222) &* 4)
                                    let v_value345: Float = load(v_arrayidx223, Float.self)
                                    let v_sub224: Float = v_value342 - v_value345
                                    let v_arrayidx225: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add203) &* 4)
                                    store(v_arrayidx225, Float(v_sub224))
                                    v_add227 = v_i_3 &+ 2
                                    (v_t5_1, v_t6_1, v_i_3) = (v_add202, v_add203, v_add227)
                                    continue loop37
                                } else {
                                    break loop37
                                }
                            }
                            v_add229 = v_t3_3 &+ v_ido
                            v_add230 = v_t4_1 &+ v_ido
                            v_inc232 = v_k_4 &+ 1
                            (v_t4_1, v_t3_3, v_k_4) = (v_add230, v_add229, v_inc232)
                            continue loop36
                        } else {
                            break loop36
                        }
                    }
                    v_inc235 = v_j_4 &+ 1
                    (v_t2_4, v_t1_4, v_j_4) = (v_sub193, v_add192, v_inc235)
                    continue loop34
                } else {
                    break loop34
                }
            }
        }
    }
    v_ik_1 = 0
    loop42: while true {
        let v_cmp239: Bool = v_ik_1 < v_idl1
        if v_cmp239 {
            let v_arrayidx242: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_ik_1) &* 4)
            let v_value361: Float = load(v_arrayidx242, Float.self)
            let v_arrayidx243: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_ik_1) &* 4)
            store(v_arrayidx243, Float(v_value361))
            v_inc245 = v_ik_1 &+ 1
            v_ik_1 = v_inc245
            continue loop42
        } else {
            break loop42
        }
    }
    v_mul247 = v_ip &* v_idl1
    (v_t2_5, v_t1_5, v_j_5) = (v_mul247, 0, 1)
    loop45: while true {
        let v_cmp249: Bool = v_j_5 < v_shr
        if v_cmp249 {
            v_add252 = v_t1_5 &+ v_mul
            v_sub253 = v_t2_5 &- v_mul
            v_sub254 = v_add252 &- v_ido
            v_sub255 = v_sub253 &- v_ido
            (v_t4_2, v_t3_4, v_k_5) = (v_sub255, v_sub254, 0)
            loop47: while true {
                let v_cmp257: Bool = v_k_5 < v_l1
                if v_cmp257 {
                    v_add260 = v_t3_4 &+ v_ido
                    v_add261 = v_t4_2 &+ v_ido
                    let v_arrayidx262: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add260) &* 4)
                    let v_value393: Float = load(v_arrayidx262, Float.self)
                    let v_arrayidx263: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add261) &* 4)
                    let v_value395: Float = load(v_arrayidx263, Float.self)
                    let v_add264: Float = v_value393 + v_value395
                    let v_arrayidx265: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add260) &* 4)
                    store(v_arrayidx265, Float(v_add264))
                    let v_arrayidx266: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add261) &* 4)
                    let v_value400: Float = load(v_arrayidx266, Float.self)
                    let v_arrayidx267: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add260) &* 4)
                    let v_value402: Float = load(v_arrayidx267, Float.self)
                    let v_sub268: Float = v_value400 - v_value402
                    let v_arrayidx269: Int32 = (v_c1) &+ (Int32(truncatingIfNeeded: v_add261) &* 4)
                    store(v_arrayidx269, Float(v_sub268))
                    v_inc271 = v_k_5 &+ 1
                    (v_t4_2, v_t3_4, v_k_5) = (v_add261, v_add260, v_inc271)
                    continue loop47
                } else {
                    break loop47
                }
            }
            v_inc274 = v_j_5 &+ 1
            (v_t2_5, v_t1_5, v_j_5) = (v_sub253, v_add252, v_inc274)
            continue loop45
        } else {
            break loop45
        }
    }
    v_mul276 = v_ip &* v_idl1
    let v_sub277: Int32 = v_ip &- 1
    v_mul278 = v_sub277 &* v_idl1
    (v_ai1_0, v_ar1_0, v_t2_6, v_t1_6, v_l_0) = (Float(bitPattern: 0), Float(bitPattern: 1065353216), v_mul276, 0, 1)
    loop51: while true {
        let v_cmp280: Bool = v_l_0 < v_shr
        if v_cmp280 {
            v_add283 = v_t1_6 &+ v_idl1
            v_sub284 = v_t2_6 &- v_idl1
            let v_mul285: Float = v_conv2 * v_ar1_0
            let v_mul286: Float = v_conv4 * v_ai1_0
            v_sub287 = v_mul285 - v_mul286
            let v_mul288: Float = v_conv2 * v_ai1_0
            let v_mul289: Float = v_conv4 * v_ar1_0
            v_add290 = v_mul288 + v_mul289
            (v_t5_2, v_t6_2, v_t7_0, v_t4_3, v_ik_2) = (v_sub284, v_mul278, v_idl1, v_add283, 0)
            loop53: while true {
                let v_cmp292: Bool = v_ik_2 < v_idl1
                if v_cmp292 {
                    let v_arrayidx295: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_ik_2) &* 4)
                    let v_value449: Float = load(v_arrayidx295, Float.self)
                    v_inc296 = v_t7_0 &+ 1
                    let v_arrayidx297: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t7_0) &* 4)
                    let v_value451: Float = load(v_arrayidx297, Float.self)
                    let v_mul298: Float = v_sub287 * v_value451
                    let v_add299: Float = v_value449 + v_mul298
                    v_inc300 = v_t4_3 &+ 1
                    let v_arrayidx301: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t4_3) &* 4)
                    store(v_arrayidx301, Float(v_add299))
                    v_inc302 = v_t6_2 &+ 1
                    let v_arrayidx303: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t6_2) &* 4)
                    let v_value457: Float = load(v_arrayidx303, Float.self)
                    let v_mul304: Float = v_add290 * v_value457
                    v_inc305 = v_t5_2 &+ 1
                    let v_arrayidx306: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t5_2) &* 4)
                    store(v_arrayidx306, Float(v_mul304))
                    v_inc308 = v_ik_2 &+ 1
                    (v_t5_2, v_t6_2, v_t7_0, v_t4_3, v_ik_2) = (v_inc305, v_inc302, v_inc296, v_inc300, v_inc308)
                    continue loop53
                } else {
                    break loop53
                }
            }
            let v_sub310: Int32 = v_ip &- 1
            v_mul311 = v_sub310 &* v_idl1
            (v_t5_3, v_t4_4, v_ai2_0, v_ar2_0, v_j_6) = (v_mul311, v_idl1, v_add290, v_sub287, 2)
            loop56: while true {
                let v_cmp313: Bool = v_j_6 < v_shr
                if v_cmp313 {
                    v_add316 = v_t4_4 &+ v_idl1
                    v_sub317 = v_t5_3 &- v_idl1
                    let v_mul318: Float = v_sub287 * v_ar2_0
                    let v_mul319: Float = v_add290 * v_ai2_0
                    v_sub320 = v_mul318 - v_mul319
                    let v_mul321: Float = v_sub287 * v_ai2_0
                    let v_mul322: Float = v_add290 * v_ar2_0
                    v_add323 = v_mul321 + v_mul322
                    (v_t6_3, v_t7_1, v_t8_0, v_t9_0, v_ik_3) = (v_add283, v_sub284, v_add316, v_sub317, 0)
                    loop58: while true {
                        let v_cmp325: Bool = v_ik_3 < v_idl1
                        if v_cmp325 {
                            v_inc328 = v_t8_0 &+ 1
                            let v_arrayidx329: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t8_0) &* 4)
                            let v_value500: Float = load(v_arrayidx329, Float.self)
                            let v_mul330: Float = v_sub320 * v_value500
                            v_inc331 = v_t6_3 &+ 1
                            let v_arrayidx332: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t6_3) &* 4)
                            let v_value503: Float = load(v_arrayidx332, Float.self)
                            let v_add333: Float = v_value503 + v_mul330
                            store(v_arrayidx332, Float(v_add333))
                            v_inc334 = v_t9_0 &+ 1
                            let v_arrayidx335: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t9_0) &* 4)
                            let v_value507: Float = load(v_arrayidx335, Float.self)
                            let v_mul336: Float = v_add323 * v_value507
                            v_inc337 = v_t7_1 &+ 1
                            let v_arrayidx338: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_t7_1) &* 4)
                            let v_value510: Float = load(v_arrayidx338, Float.self)
                            let v_add339: Float = v_value510 + v_mul336
                            store(v_arrayidx338, Float(v_add339))
                            v_inc341 = v_ik_3 &+ 1
                            (v_t6_3, v_t7_1, v_t8_0, v_t9_0, v_ik_3) = (v_inc331, v_inc337, v_inc328, v_inc334, v_inc341)
                            continue loop58
                        } else {
                            break loop58
                        }
                    }
                    v_inc344 = v_j_6 &+ 1
                    (v_t5_3, v_t4_4, v_ai2_0, v_ar2_0, v_j_6) = (v_sub317, v_add316, v_add323, v_sub320, v_inc344)
                    continue loop56
                } else {
                    break loop56
                }
            }
            v_inc347 = v_l_0 &+ 1
            (v_ai1_0, v_ar1_0, v_t2_6, v_t1_6, v_l_0) = (v_add290, v_sub287, v_sub284, v_add283, v_inc347)
            continue loop51
        } else {
            (v_t1_7, v_j_7) = (0, 1)
            break loop51
        }
    }
    loop62: while true {
        let v_cmp350: Bool = v_j_7 < v_shr
        if v_cmp350 {
            v_add353 = v_t1_7 &+ v_idl1
            (v_t2_7, v_ik_4) = (v_add353, 0)
            loop64: while true {
                let v_cmp355: Bool = v_ik_4 < v_idl1
                if v_cmp355 {
                    v_inc358 = v_t2_7 &+ 1
                    let v_arrayidx359: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_t2_7) &* 4)
                    let v_value535: Float = load(v_arrayidx359, Float.self)
                    let v_arrayidx360: Int32 = (v_ch2) &+ (Int32(truncatingIfNeeded: v_ik_4) &* 4)
                    let v_value537: Float = load(v_arrayidx360, Float.self)
                    let v_add361: Float = v_value537 + v_value535
                    store(v_arrayidx360, Float(v_add361))
                    v_inc363 = v_ik_4 &+ 1
                    (v_t2_7, v_ik_4) = (v_inc358, v_inc363)
                    continue loop64
                } else {
                    break loop64
                }
            }
            v_inc366 = v_j_7 &+ 1
            (v_t1_7, v_j_7) = (v_add353, v_inc366)
            continue loop62
        } else {
            break loop62
        }
    }
    let v_cmp368: Bool = v_ido < v_l1
    if v_cmp368 {
        v_i_5 = 0
        loop72: while true {
            let v_cmp393: Bool = v_i_5 < v_ido
            if v_cmp393 {
                (v_t2_9, v_t1_9, v_k_7) = (v_i_5, v_i_5, 0)
                loop73: while true {
                    let v_cmp397: Bool = v_k_7 < v_l1
                    if v_cmp397 {
                        let v_arrayidx400: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t1_9) &* 4)
                        let v_value588: Float = load(v_arrayidx400, Float.self)
                        let v_arrayidx401: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t2_9) &* 4)
                        store(v_arrayidx401, Float(v_value588))
                        v_add402 = v_t1_9 &+ v_ido
                        v_add403 = v_t2_9 &+ v_mul6
                        v_inc405 = v_k_7 &+ 1
                        (v_t2_9, v_t1_9, v_k_7) = (v_add403, v_add402, v_inc405)
                        continue loop73
                    } else {
                        break loop73
                    }
                }
                v_inc408 = v_i_5 &+ 1
                v_i_5 = v_inc408
                continue loop72
            } else {
                break loop72
            }
        }
    } else {
        (v_t2_8, v_t1_8, v_k_6) = (0, 0, 0)
        loop68: while true {
            let v_cmp373: Bool = v_k_6 < v_l1
            if v_cmp373 {
                (v_t4_5, v_t3_5, v_i_4) = (v_t2_8, v_t1_8, 0)
                loop69: while true {
                    let v_cmp377: Bool = v_i_4 < v_ido
                    if v_cmp377 {
                        v_inc380 = v_t3_5 &+ 1
                        let v_arrayidx381: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t3_5) &* 4)
                        let v_value567: Float = load(v_arrayidx381, Float.self)
                        v_inc382 = v_t4_5 &+ 1
                        let v_arrayidx383: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t4_5) &* 4)
                        store(v_arrayidx383, Float(v_value567))
                        v_inc385 = v_i_4 &+ 1
                        (v_t4_5, v_t3_5, v_i_4) = (v_inc382, v_inc380, v_inc385)
                        continue loop69
                    } else {
                        break loop69
                    }
                }
                v_add387 = v_t1_8 &+ v_ido
                v_add388 = v_t2_8 &+ v_mul6
                v_inc390 = v_k_6 &+ 1
                (v_t2_8, v_t1_8, v_k_6) = (v_add388, v_add387, v_inc390)
                continue loop68
            } else {
                break loop68
            }
        }
    }
    v_shl = v_ido << 1
    v_mul410 = v_ip &* v_mul
    (v_t4_6, v_t3_6, v_t1_10, v_j_8) = (v_mul410, 0, 0, 1)
    loop77: while true {
        let v_cmp412: Bool = v_j_8 < v_shr
        if v_cmp412 {
            v_add415 = v_t1_10 &+ v_shl
            v_add416 = v_t3_6 &+ v_mul
            v_sub417 = v_t4_6 &- v_mul
            (v_t5_4, v_t6_4, v_t7_2, v_k_8) = (v_add415, v_add416, v_sub417, 0)
            loop79: while true {
                let v_cmp419: Bool = v_k_8 < v_l1
                if v_cmp419 {
                    let v_arrayidx422: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t6_4) &* 4)
                    let v_value624: Float = load(v_arrayidx422, Float.self)
                    let v_sub423: Int32 = v_t5_4 &- 1
                    let v_arrayidx424: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub423) &* 4)
                    store(v_arrayidx424, Float(v_value624))
                    let v_arrayidx425: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t7_2) &* 4)
                    let v_value629: Float = load(v_arrayidx425, Float.self)
                    let v_arrayidx426: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t5_4) &* 4)
                    store(v_arrayidx426, Float(v_value629))
                    v_add427 = v_t5_4 &+ v_mul6
                    v_add428 = v_t6_4 &+ v_ido
                    v_add429 = v_t7_2 &+ v_ido
                    v_inc431 = v_k_8 &+ 1
                    (v_t5_4, v_t6_4, v_t7_2, v_k_8) = (v_add427, v_add428, v_add429, v_inc431)
                    continue loop79
                } else {
                    break loop79
                }
            }
            v_inc434 = v_j_8 &+ 1
            (v_t4_6, v_t3_6, v_t1_10, v_j_8) = (v_sub417, v_add416, v_add415, v_inc434)
            continue loop77
        } else {
            break loop77
        }
    }
    let v_cmp436: Bool = v_ido == 1
    if v_cmp436 {
    } else {
        let v_cmp440: Bool = v_shr5 < v_l1
        if v_cmp440 {
            v_sub510 = 0 &- v_ido
            v_mul511 = v_ip &* v_mul
            (v_t5_6, v_t4_8, v_t3_8, v_t1_12, v_j_10) = (v_mul511, 0, 0, v_sub510, 1)
            loop93: while true {
                let v_cmp513: Bool = v_j_10 < v_shr
                if v_cmp513 {
                    v_add516 = v_t1_12 &+ v_shl
                    v_add517 = v_t3_8 &+ v_shl
                    v_add518 = v_t4_8 &+ v_mul
                    v_sub519 = v_t5_6 &- v_mul
                    v_i_7 = 2
                    loop95: while true {
                        let v_cmp521: Bool = v_i_7 < v_ido
                        if v_cmp521 {
                            let v_add524: Int32 = v_ido &+ v_add516
                            v_sub525 = v_add524 &- v_i_7
                            v_add526 = v_i_7 &+ v_add517
                            v_add527 = v_i_7 &+ v_add518
                            v_add528 = v_i_7 &+ v_sub519
                            (v_t6_6, v_t7_4, v_t8_2, v_t9_2, v_k_10) = (v_sub525, v_add526, v_add527, v_add528, 0)
                            loop97: while true {
                                let v_cmp530: Bool = v_k_10 < v_l1
                                if v_cmp530 {
                                    let v_sub533: Int32 = v_t8_2 &- 1
                                    let v_arrayidx534: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub533) &* 4)
                                    let v_value779: Float = load(v_arrayidx534, Float.self)
                                    let v_sub535: Int32 = v_t9_2 &- 1
                                    let v_arrayidx536: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub535) &* 4)
                                    let v_value782: Float = load(v_arrayidx536, Float.self)
                                    let v_add537: Float = v_value779 + v_value782
                                    let v_sub538: Int32 = v_t7_4 &- 1
                                    let v_arrayidx539: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub538) &* 4)
                                    store(v_arrayidx539, Float(v_add537))
                                    let v_sub540: Int32 = v_t8_2 &- 1
                                    let v_arrayidx541: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub540) &* 4)
                                    let v_value789: Float = load(v_arrayidx541, Float.self)
                                    let v_sub542: Int32 = v_t9_2 &- 1
                                    let v_arrayidx543: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub542) &* 4)
                                    let v_value792: Float = load(v_arrayidx543, Float.self)
                                    let v_sub544: Float = v_value789 - v_value792
                                    let v_sub545: Int32 = v_t6_6 &- 1
                                    let v_arrayidx546: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub545) &* 4)
                                    store(v_arrayidx546, Float(v_sub544))
                                    let v_arrayidx547: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t8_2) &* 4)
                                    let v_value798: Float = load(v_arrayidx547, Float.self)
                                    let v_arrayidx548: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t9_2) &* 4)
                                    let v_value800: Float = load(v_arrayidx548, Float.self)
                                    let v_add549: Float = v_value798 + v_value800
                                    let v_arrayidx550: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t7_4) &* 4)
                                    store(v_arrayidx550, Float(v_add549))
                                    let v_arrayidx551: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t9_2) &* 4)
                                    let v_value805: Float = load(v_arrayidx551, Float.self)
                                    let v_arrayidx552: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_t8_2) &* 4)
                                    let v_value807: Float = load(v_arrayidx552, Float.self)
                                    let v_sub553: Float = v_value805 - v_value807
                                    let v_arrayidx554: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_t6_6) &* 4)
                                    store(v_arrayidx554, Float(v_sub553))
                                    v_add555 = v_t6_6 &+ v_mul6
                                    v_add556 = v_t7_4 &+ v_mul6
                                    v_add557 = v_t8_2 &+ v_ido
                                    v_add558 = v_t9_2 &+ v_ido
                                    v_inc560 = v_k_10 &+ 1
                                    (v_t6_6, v_t7_4, v_t8_2, v_t9_2, v_k_10) = (v_add555, v_add556, v_add557, v_add558, v_inc560)
                                    continue loop97
                                } else {
                                    break loop97
                                }
                            }
                            v_add563 = v_i_7 &+ 2
                            v_i_7 = v_add563
                            continue loop95
                        } else {
                            break loop95
                        }
                    }
                    v_inc566 = v_j_10 &+ 1
                    (v_t5_6, v_t4_8, v_t3_8, v_t1_12, v_j_10) = (v_sub519, v_add518, v_add517, v_add516, v_inc566)
                    continue loop93
                } else {
                    break loop93
                }
            }
        } else {
            v_sub444 = 0 &- v_ido
            v_mul445 = v_ip &* v_mul
            (v_t5_5, v_t4_7, v_t3_7, v_t1_11, v_j_9) = (v_mul445, 0, 0, v_sub444, 1)
            loop85: while true {
                let v_cmp447: Bool = v_j_9 < v_shr
                if v_cmp447 {
                    v_add450 = v_t1_11 &+ v_shl
                    v_add451 = v_t3_7 &+ v_shl
                    v_add452 = v_t4_7 &+ v_mul
                    v_sub453 = v_t5_5 &- v_mul
                    (v_t6_5, v_t7_3, v_t8_1, v_t9_1, v_k_9) = (v_add450, v_add451, v_add452, v_sub453, 0)
                    loop87: while true {
                        let v_cmp455: Bool = v_k_9 < v_l1
                        if v_cmp455 {
                            v_i_6 = 2
                            loop88: while true {
                                let v_cmp459: Bool = v_i_6 < v_ido
                                if v_cmp459 {
                                    let v_sub462: Int32 = v_ido &- v_i_6
                                    let v_add463: Int32 = v_i_6 &+ v_t8_1
                                    let v_sub464: Int32 = v_add463 &- 1
                                    let v_arrayidx465: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub464) &* 4)
                                    let v_value685: Float = load(v_arrayidx465, Float.self)
                                    let v_add466: Int32 = v_i_6 &+ v_t9_1
                                    let v_sub467: Int32 = v_add466 &- 1
                                    let v_arrayidx468: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub467) &* 4)
                                    let v_value689: Float = load(v_arrayidx468, Float.self)
                                    let v_add469: Float = v_value685 + v_value689
                                    let v_add470: Int32 = v_i_6 &+ v_t7_3
                                    let v_sub471: Int32 = v_add470 &- 1
                                    let v_arrayidx472: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub471) &* 4)
                                    store(v_arrayidx472, Float(v_add469))
                                    let v_add473: Int32 = v_i_6 &+ v_t8_1
                                    let v_sub474: Int32 = v_add473 &- 1
                                    let v_arrayidx475: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub474) &* 4)
                                    let v_value698: Float = load(v_arrayidx475, Float.self)
                                    let v_add476: Int32 = v_i_6 &+ v_t9_1
                                    let v_sub477: Int32 = v_add476 &- 1
                                    let v_arrayidx478: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_sub477) &* 4)
                                    let v_value702: Float = load(v_arrayidx478, Float.self)
                                    let v_sub479: Float = v_value698 - v_value702
                                    let v_add480: Int32 = v_sub462 &+ v_t6_5
                                    let v_sub481: Int32 = v_add480 &- 1
                                    let v_arrayidx482: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_sub481) &* 4)
                                    store(v_arrayidx482, Float(v_sub479))
                                    let v_add483: Int32 = v_i_6 &+ v_t8_1
                                    let v_arrayidx484: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add483) &* 4)
                                    let v_value710: Float = load(v_arrayidx484, Float.self)
                                    let v_add485: Int32 = v_i_6 &+ v_t9_1
                                    let v_arrayidx486: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add485) &* 4)
                                    let v_value713: Float = load(v_arrayidx486, Float.self)
                                    let v_add487: Float = v_value710 + v_value713
                                    let v_add488: Int32 = v_i_6 &+ v_t7_3
                                    let v_arrayidx489: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add488) &* 4)
                                    store(v_arrayidx489, Float(v_add487))
                                    let v_add490: Int32 = v_i_6 &+ v_t9_1
                                    let v_arrayidx491: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add490) &* 4)
                                    let v_value720: Float = load(v_arrayidx491, Float.self)
                                    let v_add492: Int32 = v_i_6 &+ v_t8_1
                                    let v_arrayidx493: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_add492) &* 4)
                                    let v_value723: Float = load(v_arrayidx493, Float.self)
                                    let v_sub494: Float = v_value720 - v_value723
                                    let v_add495: Int32 = v_sub462 &+ v_t6_5
                                    let v_arrayidx496: Int32 = (v_cc) &+ (Int32(truncatingIfNeeded: v_add495) &* 4)
                                    store(v_arrayidx496, Float(v_sub494))
                                    v_add498 = v_i_6 &+ 2
                                    v_i_6 = v_add498
                                    continue loop88
                                } else {
                                    break loop88
                                }
                            }
                            v_add500 = v_t6_5 &+ v_mul6
                            v_add501 = v_t7_3 &+ v_mul6
                            v_add502 = v_t8_1 &+ v_ido
                            v_add503 = v_t9_1 &+ v_ido
                            v_inc505 = v_k_9 &+ 1
                            (v_t6_5, v_t7_3, v_t8_1, v_t9_1, v_k_9) = (v_add500, v_add501, v_add502, v_add503, v_inc505)
                            continue loop87
                        } else {
                            break loop87
                        }
                    }
                    v_inc508 = v_j_9 &+ 1
                    (v_t5_5, v_t4_7, v_t3_7, v_t1_11, v_j_9) = (v_sub453, v_add452, v_add451, v_add450, v_inc508)
                    continue loop85
                } else {
                    break loop85
                }
            }
        }
    }
    return
}

func watch_drft_backward(_ v_l: Int32, _ v_data: Int32) -> Void {
    let v_n: Int32 = (v_l)
    let v_value3: Int32 = load(v_n, Int32.self)
    let v_cmp: Bool = v_value3 == 1
    if v_cmp {
    } else {
        let v_n1: Int32 = (v_l)
        let v_value10: Int32 = load(v_n1, Int32.self)
        let v_trigcache: Int32 = (v_l) &+ (4)
        let v_value12: Int32 = load(v_trigcache, Int32.self)
        let v_trigcache2: Int32 = (v_l) &+ (4)
        let v_value14: Int32 = load(v_trigcache2, Int32.self)
        let v_n3: Int32 = (v_l)
        let v_value16: Int32 = load(v_n3, Int32.self)
        let v_add_ptr: Int32 = (v_value14) &+ (Int32(truncatingIfNeeded: v_value16) &* 4)
        let v_splitcache: Int32 = (v_l) &+ (8)
        let v_value19: Int32 = load(v_splitcache, Int32.self)
        watch_drftb1(v_value10, v_data, v_value12, v_add_ptr, v_value19)
    }
    return
}

func watch_drft_clear(_ v_l: Int32) -> Void {
    let v_tobool: Bool = v_l != 0
    if v_tobool {
        let v_trigcache: Int32 = (v_l) &+ (4)
        let v_value7: Int32 = load(v_trigcache, Int32.self)
        let v_tobool1: Bool = v_value7 != 0
        if v_tobool1 {
            let v_trigcache3: Int32 = (v_l) &+ (4)
            let v_value13: Int32 = load(v_trigcache3, Int32.self)
            watch_free(v_value13)
        } else {
        }
        let v_splitcache: Int32 = (v_l) &+ (8)
        let v_value18: Int32 = load(v_splitcache, Int32.self)
        let v_tobool4: Bool = v_value18 != 0
        if v_tobool4 {
            let v_splitcache6: Int32 = (v_l) &+ (8)
            let v_value24: Int32 = load(v_splitcache6, Int32.self)
            watch_free(v_value24)
        } else {
        }
        watch_llvm_memset_p0_i32(v_l, 0, 12, false)
    } else {
    }
    return
}

func watch_drft_forward(_ v_l: Int32, _ v_data: Int32) -> Void {
    let v_n: Int32 = (v_l)
    let v_value3: Int32 = load(v_n, Int32.self)
    let v_cmp: Bool = v_value3 == 1
    if v_cmp {
    } else {
        let v_n1: Int32 = (v_l)
        let v_value10: Int32 = load(v_n1, Int32.self)
        let v_trigcache: Int32 = (v_l) &+ (4)
        let v_value12: Int32 = load(v_trigcache, Int32.self)
        let v_trigcache2: Int32 = (v_l) &+ (4)
        let v_value14: Int32 = load(v_trigcache2, Int32.self)
        let v_n3: Int32 = (v_l)
        let v_value16: Int32 = load(v_n3, Int32.self)
        let v_add_ptr: Int32 = (v_value14) &+ (Int32(truncatingIfNeeded: v_value16) &* 4)
        let v_splitcache: Int32 = (v_l) &+ (8)
        let v_value19: Int32 = load(v_splitcache, Int32.self)
        watch_drftf1(v_value10, v_data, v_value12, v_add_ptr, v_value19)
    }
    return
}

func watch_drft_init(_ v_l: Int32, _ v_n: Int32) -> Void {
    let v_n1: Int32 = (v_l)
    store(v_n1, Int32(v_n))
    let v_mul: Int32 = 3 &* v_n
    let v_call: Int32 = watch_calloc(v_mul, 4)
    let v_trigcache: Int32 = (v_l) &+ (4)
    store(v_trigcache, Int32(v_call))
    let v_call2: Int32 = watch_calloc(32, 4)
    let v_splitcache: Int32 = (v_l) &+ (8)
    store(v_splitcache, Int32(v_call2))
    let v_trigcache3: Int32 = (v_l) &+ (4)
    let v_value13: Int32 = load(v_trigcache3, Int32.self)
    let v_splitcache4: Int32 = (v_l) &+ (8)
    let v_value15: Int32 = load(v_splitcache4, Int32.self)
    watch_fdrffti(v_n, v_value13, v_value15)
    return
}

func watch_drftb1(_ v_n: Int32, _ v_c: Int32, _ v_ch: Int32, _ v_wa: Int32, _ v_ifac: Int32) -> Void {
    var v_add35: Int32 = 0
    var v_add4: Int32 = 0
    var v_add5: Int32 = 0
    var v_add63: Int32 = 0
    var v_div: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc73: Int32 = 0
    var v_iw_0: Int32 = 0
    var v_k1_0: Int32 = 0
    var v_l1_0: Int32 = 0
    var v_mul: Int32 = 0
    var v_mul2: Int32 = 0
    var v_na_0: Int32 = 0
    var v_na_2: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_sub: Int32 = 0
    var v_sub31: Int32 = 0
    var v_sub48: Int32 = 0
    var v_value25: Int32 = 0
    var v_value6: Int32 = 0
    let v_arrayidx: Int32 = (v_ifac) &+ (4)
    v_value6 = load(v_arrayidx, Int32.self)
    (v_na_0, v_iw_0, v_l1_0, v_k1_0) = (0, 1, 1, 0)
    loop1: while true {
        let v_cmp: Bool = v_k1_0 < v_value6
        if v_cmp {
            let v_add: Int32 = v_k1_0 &+ 2
            let v_arrayidx1: Int32 = (v_ifac) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
            v_value25 = load(v_arrayidx1, Int32.self)
            v_mul = v_value25 &* v_l1_0
            v_div = v_n / v_mul
            v_mul2 = v_div &* v_l1_0
            switch v_value25 {
            case 4:
                v_add4 = v_iw_0 &+ v_div
                v_add5 = v_add4 &+ v_div
                let v_cmp6: Bool = v_na_0 != 0
                if v_cmp6 {
                    let v_add_ptr: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr8: Int32 = (v_add_ptr) &+ (-4)
                    let v_add_ptr9: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add4) &* 4)
                    let v_add_ptr10: Int32 = (v_add_ptr9) &+ (-4)
                    let v_add_ptr11: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add5) &* 4)
                    let v_add_ptr12: Int32 = (v_add_ptr11) &+ (-4)
                    watch_dradb4(v_div, v_l1_0, v_ch, v_c, v_add_ptr8, v_add_ptr10, v_add_ptr12)
                } else {
                    let v_add_ptr13: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr14: Int32 = (v_add_ptr13) &+ (-4)
                    let v_add_ptr15: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add4) &* 4)
                    let v_add_ptr16: Int32 = (v_add_ptr15) &+ (-4)
                    let v_add_ptr17: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add5) &* 4)
                    let v_add_ptr18: Int32 = (v_add_ptr17) &+ (-4)
                    watch_dradb4(v_div, v_l1_0, v_c, v_ch, v_add_ptr14, v_add_ptr16, v_add_ptr18)
                }
                v_sub = 1 &- v_na_0
                v_na_2 = v_sub
            case 2:
                let v_cmp23: Bool = v_na_0 != 0
                if v_cmp23 {
                    let v_add_ptr25: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr26: Int32 = (v_add_ptr25) &+ (-4)
                    watch_dradb2(v_div, v_l1_0, v_ch, v_c, v_add_ptr26)
                } else {
                    let v_add_ptr28: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr29: Int32 = (v_add_ptr28) &+ (-4)
                    watch_dradb2(v_div, v_l1_0, v_c, v_ch, v_add_ptr29)
                }
                v_sub31 = 1 &- v_na_0
                v_na_2 = v_sub31
            case 3:
                v_add35 = v_iw_0 &+ v_div
                let v_cmp36: Bool = v_na_0 != 0
                if v_cmp36 {
                    let v_add_ptr38: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr39: Int32 = (v_add_ptr38) &+ (-4)
                    let v_add_ptr40: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add35) &* 4)
                    let v_add_ptr41: Int32 = (v_add_ptr40) &+ (-4)
                    watch_dradb3(v_div, v_l1_0, v_ch, v_c, v_add_ptr39, v_add_ptr41)
                } else {
                    let v_add_ptr43: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr44: Int32 = (v_add_ptr43) &+ (-4)
                    let v_add_ptr45: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add35) &* 4)
                    let v_add_ptr46: Int32 = (v_add_ptr45) &+ (-4)
                    watch_dradb3(v_div, v_l1_0, v_c, v_ch, v_add_ptr44, v_add_ptr46)
                }
                v_sub48 = 1 &- v_na_0
                v_na_2 = v_sub48
            default:
                let v_cmp49: Bool = v_na_0 != 0
                if v_cmp49 {
                    let v_add_ptr51: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr52: Int32 = (v_add_ptr51) &+ (-4)
                    watch_dradbg(v_div, v_value25, v_l1_0, v_mul2, v_ch, v_ch, v_ch, v_c, v_c, v_add_ptr52)
                } else {
                    let v_add_ptr54: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_iw_0) &* 4)
                    let v_add_ptr55: Int32 = (v_add_ptr54) &+ (-4)
                    watch_dradbg(v_div, v_value25, v_l1_0, v_mul2, v_c, v_c, v_c, v_ch, v_ch, v_add_ptr55)
                }
                let v_cmp57: Bool = v_div == 1
                let v_sub59: Int32 = 1 &- v_na_0
                v_spec_select = v_cmp57 ? v_sub59 : v_na_0
                v_na_2 = v_spec_select
            }
            let v_sub61: Int32 = v_value25 &- 1
            let v_mul62: Int32 = v_sub61 &* v_div
            v_add63 = v_iw_0 &+ v_mul62
            v_inc = v_k1_0 &+ 1
            (v_na_0, v_iw_0, v_l1_0, v_k1_0) = (v_na_2, v_add63, v_mul, v_inc)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_cmp64: Bool = v_na_0 == 0
    if v_cmp64 {
    } else {
        v_i_0 = 0
        loop21: while true {
            let v_cmp68: Bool = v_i_0 < v_n
            if v_cmp68 {
                let v_arrayidx70: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value127: Float = load(v_arrayidx70, Float.self)
                let v_arrayidx71: Int32 = (v_c) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                store(v_arrayidx71, Float(v_value127))
                v_inc73 = v_i_0 &+ 1
                v_i_0 = v_inc73
                continue loop21
            } else {
                break loop21
            }
        }
    }
    return
}

func watch_drftf1(_ v_n: Int32, _ v_c: Int32, _ v_ch: Int32, _ v_wa: Int32, _ v_ifac: Int32) -> Void {
    var v_add8: Int32 = 0
    var v_add9: Int32 = 0
    var v_div: Int32 = 0
    var v_div2: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc54: Int32 = 0
    var v_iw_0: Int32 = 0
    var v_k1_0: Int32 = 0
    var v_l2_0: Int32 = 0
    var v_mul: Int32 = 0
    var v_na_0: Int32 = 0
    var v_na_2: Int32 = 0
    var v_sub5: Int32 = 0
    var v_sub6: Int32 = 0
    var v_value26: Int32 = 0
    var v_value6: Int32 = 0
    let v_arrayidx: Int32 = (v_ifac) &+ (4)
    v_value6 = load(v_arrayidx, Int32.self)
    (v_iw_0, v_na_0, v_l2_0, v_k1_0) = (v_n, 1, v_n, 0)
    loop1: while true {
        let v_cmp: Bool = v_k1_0 < v_value6
        if v_cmp {
            let v_sub: Int32 = v_value6 &- v_k1_0
            let v_add: Int32 = v_sub &+ 1
            let v_arrayidx1: Int32 = (v_ifac) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
            v_value26 = load(v_arrayidx1, Int32.self)
            v_div = v_l2_0 / v_value26
            v_div2 = v_n / v_l2_0
            v_mul = v_div2 &* v_div
            let v_sub3: Int32 = v_value26 &- 1
            let v_mul4: Int32 = v_sub3 &* v_div2
            v_sub5 = v_iw_0 &- v_mul4
            v_sub6 = 1 &- v_na_0
            switch v_value26 {
            case 4:
                v_add8 = v_sub5 &+ v_div2
                v_add9 = v_add8 &+ v_div2
                let v_cmp10: Bool = v_sub6 != 0
                if v_cmp10 {
                    let v_add_ptr: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub5) &* 4)
                    let v_add_ptr12: Int32 = (v_add_ptr) &+ (-4)
                    let v_add_ptr13: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add8) &* 4)
                    let v_add_ptr14: Int32 = (v_add_ptr13) &+ (-4)
                    let v_add_ptr15: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add9) &* 4)
                    let v_add_ptr16: Int32 = (v_add_ptr15) &+ (-4)
                    watch_dradf4(v_div2, v_div, v_ch, v_c, v_add_ptr12, v_add_ptr14, v_add_ptr16)
                    v_na_2 = v_sub6
                } else {
                    let v_add_ptr17: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub5) &* 4)
                    let v_add_ptr18: Int32 = (v_add_ptr17) &+ (-4)
                    let v_add_ptr19: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add8) &* 4)
                    let v_add_ptr20: Int32 = (v_add_ptr19) &+ (-4)
                    let v_add_ptr21: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_add9) &* 4)
                    let v_add_ptr22: Int32 = (v_add_ptr21) &+ (-4)
                    watch_dradf4(v_div2, v_div, v_c, v_ch, v_add_ptr18, v_add_ptr20, v_add_ptr22)
                    v_na_2 = v_sub6
                }
            case 2:
                let v_cmp27: Bool = v_sub6 != 0
                if v_cmp27 {
                    let v_add_ptr32: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub5) &* 4)
                    let v_add_ptr33: Int32 = (v_add_ptr32) &+ (-4)
                    watch_dradf2(v_div2, v_div, v_ch, v_c, v_add_ptr33)
                    v_na_2 = v_sub6
                } else {
                    let v_add_ptr30: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub5) &* 4)
                    let v_add_ptr31: Int32 = (v_add_ptr30) &+ (-4)
                    watch_dradf2(v_div2, v_div, v_c, v_ch, v_add_ptr31)
                    v_na_2 = v_sub6
                }
            default:
                let v_cmp34: Bool = v_div2 == 1
                let v_sub36: Int32 = 1 &- v_sub6
                let v_spec_select: Int32 = v_cmp34 ? v_sub36 : v_sub6
                let v_cmp38: Bool = v_spec_select != 0
                if v_cmp38 {
                    let v_add_ptr43: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub5) &* 4)
                    let v_add_ptr44: Int32 = (v_add_ptr43) &+ (-4)
                    watch_dradfg(v_div2, v_value26, v_div, v_mul, v_ch, v_ch, v_ch, v_c, v_c, v_add_ptr44)
                    v_na_2 = 0
                } else {
                    let v_add_ptr41: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_sub5) &* 4)
                    let v_add_ptr42: Int32 = (v_add_ptr41) &+ (-4)
                    watch_dradfg(v_div2, v_value26, v_div, v_mul, v_c, v_c, v_c, v_ch, v_ch, v_add_ptr42)
                    v_na_2 = 1
                }
            }
            v_inc = v_k1_0 &+ 1
            (v_iw_0, v_na_0, v_l2_0, v_k1_0) = (v_sub5, v_na_2, v_div, v_inc)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_cmp45: Bool = v_na_0 == 1
    if v_cmp45 {
    } else {
        v_i_0 = 0
        loop14: while true {
            let v_cmp49: Bool = v_i_0 < v_n
            if v_cmp49 {
                let v_arrayidx51: Int32 = (v_ch) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value99: Float = load(v_arrayidx51, Float.self)
                let v_arrayidx52: Int32 = (v_c) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                store(v_arrayidx52, Float(v_value99))
                v_inc54 = v_i_0 &+ 1
                v_i_0 = v_inc54
                continue loop14
            } else {
                break loop14
            }
        }
    }
    return
}

func watch_drfti1(_ v_n: Int32, _ v_wa: Int32, _ v_ifac: Int32) -> Void {
    var v_add: Int32 = 0
    var v_add45: Int32 = 0
    var v_add52: Float = 0
    var v_add63: Int32 = 0
    var v_add65: Int32 = 0
    var v_div: Int32 = 0
    var v_div26: Float = 0
    var v_div39: Int32 = 0
    var v_fi_0: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_ii_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc19: Int32 = 0
    var v_inc4: Int32 = 0
    var v_inc60: Int32 = 0
    var v_inc67: Int32 = 0
    var v_inc70: Int32 = 0
    var v_is_0: Int32 = 0
    var v_is_1: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_k1_0: Int32 = 0
    var v_l1_0: Int32 = 0
    var v_ld_0: Int32 = 0
    var v_mul38: Int32 = 0
    var v_mul47: Float = 0
    var v_nf_0: Int32 = 0
    var v_nf_1: Int32 = 0
    var v_nl_0: Int32 = 0
    var v_nl_1: Int32 = 0
    var v_ntry_0: Int32 = 0
    var v_ntry_1: Int32 = 0
    var v_sub27: Int32 = 0
    var v_sub40: Int32 = 0
    var v_value20: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            (v_j_0, v_ntry_0, v_nl_0, v_nf_0) = (-1, 0, v_n, 0)
            block = 1
            continue
        case 1: // L101
            v_inc = v_j_0 &+ 1
            let v_cmp: Bool = v_inc < 4
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // if.then
            let v_arrayidx: Int32 = (watchTableBase + 25696) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
            v_value20 = load(v_arrayidx, Int32.self)
            v_ntry_1 = v_value20
            block = 4
            continue
        case 3: // if.else
            v_add = v_ntry_0 &+ 2
            v_ntry_1 = v_add
            block = 4
            continue
        case 4: // if.end
            (v_nl_1, v_nf_1) = (v_nl_0, v_nf_0)
            block = 5
            continue
        case 5: // L104
            v_div = v_nl_1 / v_ntry_1
            let v_mul: Int32 = v_ntry_1 &* v_div
            let v_sub: Int32 = v_nl_1 &- v_mul
            let v_cmp1: Bool = v_sub != 0
            if v_cmp1 {
                (v_j_0, v_ntry_0, v_nl_0, v_nf_0) = (v_inc, v_ntry_1, v_nl_1, v_nf_1)
                block = 1
                continue
            }
            block = 6
            continue
        case 6: // if.end3
            v_inc4 = v_nf_1 &+ 1
            let v_add5: Int32 = v_inc4 &+ 1
            let v_arrayidx6: Int32 = (v_ifac) &+ (Int32(truncatingIfNeeded: v_add5) &* 4)
            store(v_arrayidx6, Int32(v_ntry_1))
            let v_cmp7: Bool = v_ntry_1 != 2
            let v_cmp10: Bool = v_inc4 == 1
            let v_or_cond: Bool = v_cmp7 || v_cmp10
            if v_or_cond {
                block = 10
                continue
            }
            v_i_0 = 1
            block = 7
            continue
        case 7: // for.cond
            let v_cmp13: Bool = v_i_0 < v_inc4
            if v_cmp13 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // for.body
            let v_sub14: Int32 = v_inc4 &- v_i_0
            let v_add15: Int32 = v_sub14 &+ 1
            let v_arrayidx16: Int32 = (v_ifac) &+ (Int32(truncatingIfNeeded: v_add15) &* 4)
            let v_value51: Int32 = load(v_arrayidx16, Int32.self)
            let v_add17: Int32 = v_add15 &+ 1
            let v_arrayidx18: Int32 = (v_ifac) &+ (Int32(truncatingIfNeeded: v_add17) &* 4)
            store(v_arrayidx18, Int32(v_value51))
            v_inc19 = v_i_0 &+ 1
            v_i_0 = v_inc19
            block = 7
            continue
        case 9: // for.end
            let v_arrayidx20: Int32 = (v_ifac) &+ (8)
            store(v_arrayidx20, Int32(2))
            block = 10
            continue
        case 10: // L107
            let v_cmp21: Bool = v_div != 1
            if v_cmp21 {
                (v_nl_1, v_nf_1) = (v_div, v_inc4)
                block = 5
                continue
            }
            block = 11
            continue
        case 11: // if.end23
            let v_arrayidx24: Int32 = (v_ifac)
            store(v_arrayidx24, Int32(v_n))
            let v_arrayidx25: Int32 = (v_ifac) &+ (4)
            store(v_arrayidx25, Int32(v_inc4))
            let v_value66: Float = load(watchTableBase + 25712, Float.self)
            let v_conv: Float = Float(v_n)
            v_div26 = v_value66 / v_conv
            v_sub27 = v_inc4 &- 1
            let v_cmp28: Bool = v_sub27 == 0
            if v_cmp28 {
                block = 20
                continue
            }
            (v_l1_0, v_is_0, v_k1_0) = (1, 0, 0)
            block = 12
            continue
        case 12: // for.cond32
            let v_cmp33: Bool = v_k1_0 < v_sub27
            if v_cmp33 {
                block = 13
                continue
            }
            block = 20
            continue
        case 13: // for.body35
            let v_add36: Int32 = v_k1_0 &+ 2
            let v_arrayidx37: Int32 = (v_ifac) &+ (Int32(truncatingIfNeeded: v_add36) &* 4)
            let v_value86: Int32 = load(v_arrayidx37, Int32.self)
            v_mul38 = v_l1_0 &* v_value86
            v_div39 = v_n / v_mul38
            v_sub40 = v_value86 &- 1
            (v_ld_0, v_is_1, v_j_1) = (0, v_is_0, 0)
            block = 14
            continue
        case 14: // for.cond41
            let v_cmp42: Bool = v_j_1 < v_sub40
            if v_cmp42 {
                block = 15
                continue
            }
            block = 19
            continue
        case 15: // for.body44
            v_add45 = v_ld_0 &+ v_l1_0
            let v_conv46: Float = Float(v_add45)
            v_mul47 = v_conv46 * v_div26
            (v_ii_0, v_i_1, v_fi_0) = (2, v_is_1, Float(bitPattern: 0))
            block = 16
            continue
        case 16: // for.cond48
            let v_cmp49: Bool = v_ii_0 < v_div39
            if v_cmp49 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // for.body51
            v_add52 = v_fi_0 + Float(bitPattern: 1065353216)
            let v_mul53: Float = v_add52 * v_mul47
            let v_conv54: Double = Double(v_mul53)
            let v_value115: Double = watch_llvm_cos_f64(v_conv54)
            let v_conv55: Float = Float(v_value115)
            let v_inc56: Int32 = v_i_1 &+ 1
            let v_arrayidx57: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx57, Float(v_conv55))
            let v_conv58: Double = Double(v_mul53)
            let v_value122: Double = watch_llvm_sin_f64(v_conv58)
            let v_conv59: Float = Float(v_value122)
            v_inc60 = v_inc56 &+ 1
            let v_arrayidx61: Int32 = (v_wa) &+ (Int32(truncatingIfNeeded: v_inc56) &* 4)
            store(v_arrayidx61, Float(v_conv59))
            v_add63 = v_ii_0 &+ 2
            (v_ii_0, v_i_1, v_fi_0) = (v_add63, v_inc60, v_add52)
            block = 16
            continue
        case 18: // for.end64
            v_add65 = v_is_1 &+ v_div39
            v_inc67 = v_j_1 &+ 1
            (v_ld_0, v_is_1, v_j_1) = (v_add45, v_add65, v_inc67)
            block = 14
            continue
        case 19: // for.inc69
            v_inc70 = v_k1_0 &+ 1
            (v_l1_0, v_is_0, v_k1_0) = (v_mul38, v_is_1, v_inc70)
            block = 12
            continue
        case 20: // for.end71
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_fdrffti(_ v_n: Int32, _ v_wsave: Int32, _ v_ifac: Int32) -> Void {
    let v_cmp: Bool = v_n == 1
    if v_cmp {
    } else {
        let v_add_ptr: Int32 = (v_wsave) &+ (Int32(truncatingIfNeeded: v_n) &* 4)
        watch_drfti1(v_n, v_add_ptr, v_ifac)
    }
    return
}

#endif
