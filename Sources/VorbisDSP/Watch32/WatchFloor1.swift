// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_accumulate_fit(_ v_flr: Int32, _ v_mdct: Int32, _ v_x0: Int32, _ v_x1: Int32, _ v_a: Int32, _ v_n: Int32, _ v_info: Int32) -> Int32 {
    var v_add10: Int32 = 0
    var v_add12: Int32 = 0
    var v_add14: Int32 = 0
    var v_add15: Int32 = 0
    var v_add16: Int32 = 0
    var v_add18: Int32 = 0
    var v_add20: Int32 = 0
    var v_add22: Int32 = 0
    var v_add8: Int32 = 0
    var v_add9: Int32 = 0
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc23: Int32 = 0
    var v_inc26: Int32 = 0
    var v_na_0: Int32 = 0
    var v_na_2: Int32 = 0
    var v_nb_0: Int32 = 0
    var v_nb_2: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_x2a_0: Int32 = 0
    var v_x2a_2: Int32 = 0
    var v_x2b_0: Int32 = 0
    var v_x2b_2: Int32 = 0
    var v_xa_0: Int32 = 0
    var v_xa_2: Int32 = 0
    var v_xb_0: Int32 = 0
    var v_xb_2: Int32 = 0
    var v_xya_0: Int32 = 0
    var v_xya_2: Int32 = 0
    var v_xyb_0: Int32 = 0
    var v_xyb_2: Int32 = 0
    var v_y2a_0: Int32 = 0
    var v_y2a_2: Int32 = 0
    var v_y2b_0: Int32 = 0
    var v_y2b_2: Int32 = 0
    var v_ya_0: Int32 = 0
    var v_ya_2: Int32 = 0
    var v_yb_0: Int32 = 0
    var v_yb_2: Int32 = 0
    watch_llvm_memset_p0_i32(v_a, 0, 56, false)
    let v_x01: Int32 = (v_a)
    store(v_x01, Int32(v_x0))
    let v_x12: Int32 = (v_a) &+ (4)
    store(v_x12, Int32(v_x1))
    let v_cmp: Bool = v_x1 >= v_n
    let v_sub: Int32 = v_n &- 1
    v_spec_select = v_cmp ? v_sub : v_x1
    (v_i_0, v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0) = (v_x0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
    loop1: while true {
        let v_cmp3: Bool = v_i_0 <= v_spec_select
        if v_cmp3 {
            let v_add_ptr: Int32 = (v_flr) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_call = watch_vorbis_dBquant(v_add_ptr)
            let v_tobool: Bool = v_call != 0
            if v_tobool {
                let v_arrayidx: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value57: Float = load(v_arrayidx, Float.self)
                let v_twofitatten: Int32 = (v_info) &+ (1112)
                let v_value59: Float = load(v_twofitatten, Float.self)
                let v_add: Float = v_value57 + v_value59
                let v_arrayidx5: Int32 = (v_flr) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value62: Float = load(v_arrayidx5, Float.self)
                let v_cmp6: Bool = v_add >= v_value62
                if v_cmp6 {
                    v_add8 = v_xa_0 &+ v_i_0
                    v_add9 = v_ya_0 &+ v_call
                    let v_mul: Int32 = v_i_0 &* v_i_0
                    v_add10 = v_x2a_0 &+ v_mul
                    let v_mul11: Int32 = v_call &* v_call
                    v_add12 = v_y2a_0 &+ v_mul11
                    let v_mul13: Int32 = v_i_0 &* v_call
                    v_add14 = v_xya_0 &+ v_mul13
                    v_inc = v_na_0 &+ 1
                    (v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2) = (v_add8, v_add9, v_add10, v_add12, v_add14, v_inc, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0)
                } else {
                    v_add15 = v_xb_0 &+ v_i_0
                    v_add16 = v_yb_0 &+ v_call
                    let v_mul17: Int32 = v_i_0 &* v_i_0
                    v_add18 = v_x2b_0 &+ v_mul17
                    let v_mul19: Int32 = v_call &* v_call
                    v_add20 = v_y2b_0 &+ v_mul19
                    let v_mul21: Int32 = v_i_0 &* v_call
                    v_add22 = v_xyb_0 &+ v_mul21
                    v_inc23 = v_nb_0 &+ 1
                    (v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2) = (v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_add15, v_add16, v_add18, v_add20, v_add22, v_inc23)
                }
            } else {
                (v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2) = (v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0)
            }
            v_inc26 = v_i_0 &+ 1
            (v_i_0, v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0) = (v_inc26, v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_xa27: Int32 = (v_a) &+ (8)
    store(v_xa27, Int32(v_xa_0))
    let v_ya28: Int32 = (v_a) &+ (12)
    store(v_ya28, Int32(v_ya_0))
    let v_x2a29: Int32 = (v_a) &+ (16)
    store(v_x2a29, Int32(v_x2a_0))
    let v_y2a30: Int32 = (v_a) &+ (20)
    store(v_y2a30, Int32(v_y2a_0))
    let v_xya31: Int32 = (v_a) &+ (24)
    store(v_xya31, Int32(v_xya_0))
    let v_an: Int32 = (v_a) &+ (28)
    store(v_an, Int32(v_na_0))
    let v_xb32: Int32 = (v_a) &+ (32)
    store(v_xb32, Int32(v_xb_0))
    let v_yb33: Int32 = (v_a) &+ (36)
    store(v_yb33, Int32(v_yb_0))
    let v_x2b34: Int32 = (v_a) &+ (40)
    store(v_x2b34, Int32(v_x2b_0))
    let v_y2b35: Int32 = (v_a) &+ (44)
    store(v_y2b35, Int32(v_y2b_0))
    let v_xyb36: Int32 = (v_a) &+ (48)
    store(v_xyb36, Int32(v_xyb_0))
    let v_bn: Int32 = (v_a) &+ (52)
    store(v_bn, Int32(v_nb_0))
    return v_na_0
}

func watch_fit_line(_ v_a: Int32, _ v_fits: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_info: Int32) -> Int32 {
    var v_add20: Double = 0
    var v_add28: Double = 0
    var v_add36: Double = 0
    var v_add44: Double = 0
    var v_add52: Double = 0
    var v_add61: Double = 0
    var v_add65: Double = 0
    var v_add67: Double = 0
    var v_add70: Double = 0
    var v_add73: Double = 0
    var v_add76: Double = 0
    var v_add82: Double = 0
    var v_add84: Double = 0
    var v_add87: Double = 0
    var v_add93: Double = 0
    var v_bn_0: Double = 0
    var v_bn_1: Double = 0
    var v_bn_2: Double = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc77: Double = 0
    var v_inc94: Double = 0
    var v_retval_0: Int32 = 0
    var v_sub98: Double = 0
    var v_value11: Int32 = 0
    var v_value7: Int32 = 0
    var v_x2b_0: Double = 0
    var v_x2b_1: Double = 0
    var v_x2b_2: Double = 0
    var v_xb_0: Double = 0
    var v_xb_1: Double = 0
    var v_xb_2: Double = 0
    var v_xyb_0: Double = 0
    var v_xyb_1: Double = 0
    var v_xyb_2: Double = 0
    var v_y2b_0: Double = 0
    var v_y2b_1: Double = 0
    var v_yb_0: Double = 0
    var v_yb_1: Double = 0
    var v_yb_2: Double = 0
    let v_arrayidx: Int32 = (v_a)
    let v_x01: Int32 = (v_arrayidx)
    v_value7 = load(v_x01, Int32.self)
    let v_sub: Int32 = v_fits &- 1
    let v_arrayidx2: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_sub) &* 56)
    let v_x13: Int32 = (v_arrayidx2) &+ (4)
    v_value11 = load(v_x13, Int32.self)
    (v_bn_0, v_i_0, v_xyb_0, v_y2b_0, v_x2b_0, v_yb_0, v_xb_0) = (Double(bitPattern: 0), 0, Double(bitPattern: 0), Double(bitPattern: 0), Double(bitPattern: 0), Double(bitPattern: 0), Double(bitPattern: 0))
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_fits
        if v_cmp {
            let v_arrayidx4: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_bn5: Int32 = (v_arrayidx4) &+ (52)
            let v_value35: Int32 = load(v_bn5, Int32.self)
            let v_arrayidx6: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_an: Int32 = (v_arrayidx6) &+ (28)
            let v_value38: Int32 = load(v_an, Int32.self)
            let v_add: Int32 = v_value35 &+ v_value38
            let v_conv: Float = Float(v_add)
            let v_twofitweight: Int32 = (v_info) &+ (1108)
            let v_value42: Float = load(v_twofitweight, Float.self)
            let v_mul: Float = v_conv * v_value42
            let v_arrayidx7: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_an8: Int32 = (v_arrayidx7) &+ (28)
            let v_value46: Int32 = load(v_an8, Int32.self)
            let v_add9: Int32 = v_value46 &+ 1
            let v_conv10: Float = Float(v_add9)
            let v_div: Float = v_mul / v_conv10
            let v_conv11: Double = Double(v_div)
            let v_add12: Double = v_conv11 + Double(bitPattern: 4607182418800017408)
            let v_arrayidx13: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_xb14: Int32 = (v_arrayidx13) &+ (32)
            let v_value54: Int32 = load(v_xb14, Int32.self)
            let v_conv15: Double = Double(v_value54)
            let v_arrayidx16: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_xa: Int32 = (v_arrayidx16) &+ (8)
            let v_value58: Int32 = load(v_xa, Int32.self)
            let v_conv17: Double = Double(v_value58)
            let v_mul18: Double = v_conv17 * v_add12
            let v_add19: Double = v_conv15 + v_mul18
            v_add20 = v_xb_0 + v_add19
            let v_arrayidx21: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_yb22: Int32 = (v_arrayidx21) &+ (36)
            let v_value64: Int32 = load(v_yb22, Int32.self)
            let v_conv23: Double = Double(v_value64)
            let v_arrayidx24: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_ya: Int32 = (v_arrayidx24) &+ (12)
            let v_value68: Int32 = load(v_ya, Int32.self)
            let v_conv25: Double = Double(v_value68)
            let v_mul26: Double = v_conv25 * v_add12
            let v_add27: Double = v_conv23 + v_mul26
            v_add28 = v_yb_0 + v_add27
            let v_arrayidx29: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_x2b30: Int32 = (v_arrayidx29) &+ (40)
            let v_value74: Int32 = load(v_x2b30, Int32.self)
            let v_conv31: Double = Double(v_value74)
            let v_arrayidx32: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_x2a: Int32 = (v_arrayidx32) &+ (16)
            let v_value78: Int32 = load(v_x2a, Int32.self)
            let v_conv33: Double = Double(v_value78)
            let v_mul34: Double = v_conv33 * v_add12
            let v_add35: Double = v_conv31 + v_mul34
            v_add36 = v_x2b_0 + v_add35
            let v_arrayidx37: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_y2b38: Int32 = (v_arrayidx37) &+ (44)
            let v_value84: Int32 = load(v_y2b38, Int32.self)
            let v_conv39: Double = Double(v_value84)
            let v_arrayidx40: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_y2a: Int32 = (v_arrayidx40) &+ (20)
            let v_value88: Int32 = load(v_y2a, Int32.self)
            let v_conv41: Double = Double(v_value88)
            let v_mul42: Double = v_conv41 * v_add12
            let v_add43: Double = v_conv39 + v_mul42
            v_add44 = v_y2b_0 + v_add43
            let v_arrayidx45: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_xyb46: Int32 = (v_arrayidx45) &+ (48)
            let v_value94: Int32 = load(v_xyb46, Int32.self)
            let v_conv47: Double = Double(v_value94)
            let v_arrayidx48: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_xya: Int32 = (v_arrayidx48) &+ (24)
            let v_value98: Int32 = load(v_xya, Int32.self)
            let v_conv49: Double = Double(v_value98)
            let v_mul50: Double = v_conv49 * v_add12
            let v_add51: Double = v_conv47 + v_mul50
            v_add52 = v_xyb_0 + v_add51
            let v_arrayidx53: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_bn54: Int32 = (v_arrayidx53) &+ (52)
            let v_value104: Int32 = load(v_bn54, Int32.self)
            let v_conv55: Double = Double(v_value104)
            let v_arrayidx56: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_an57: Int32 = (v_arrayidx56) &+ (28)
            let v_value108: Int32 = load(v_an57, Int32.self)
            let v_conv58: Double = Double(v_value108)
            let v_mul59: Double = v_conv58 * v_add12
            let v_add60: Double = v_conv55 + v_mul59
            v_add61 = v_bn_0 + v_add60
            v_inc = v_i_0 &+ 1
            (v_bn_0, v_i_0, v_xyb_0, v_y2b_0, v_x2b_0, v_yb_0, v_xb_0) = (v_add61, v_inc, v_add52, v_add44, v_add36, v_add28, v_add20)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_value113: Int32 = load(v_y0, Int32.self)
    let v_cmp62: Bool = v_value113 >= 0
    if v_cmp62 {
        let v_conv64: Double = Double(v_value7)
        v_add65 = v_xb_0 + v_conv64
        let v_value120: Int32 = load(v_y0, Int32.self)
        let v_conv66: Double = Double(v_value120)
        v_add67 = v_yb_0 + v_conv66
        let v_mul68: Int32 = v_value7 &* v_value7
        let v_conv69: Double = Double(v_mul68)
        v_add70 = v_x2b_0 + v_conv69
        let v_value126: Int32 = load(v_y0, Int32.self)
        let v_value127: Int32 = load(v_y0, Int32.self)
        let v_mul71: Int32 = v_value126 &* v_value127
        let v_conv72: Double = Double(v_mul71)
        v_add73 = v_y2b_0 + v_conv72
        let v_value131: Int32 = load(v_y0, Int32.self)
        let v_mul74: Int32 = v_value131 &* v_value7
        let v_conv75: Double = Double(v_mul74)
        v_add76 = v_xyb_0 + v_conv75
        v_inc77 = v_bn_0 + Double(bitPattern: 4607182418800017408)
        (v_bn_1, v_xyb_1, v_y2b_1, v_x2b_1, v_yb_1, v_xb_1) = (v_inc77, v_add76, v_add73, v_add70, v_add67, v_add65)
    } else {
        (v_bn_1, v_xyb_1, v_y2b_1, v_x2b_1, v_yb_1, v_xb_1) = (v_bn_0, v_xyb_0, v_y2b_0, v_x2b_0, v_yb_0, v_xb_0)
    }
    let v_value143: Int32 = load(v_y1, Int32.self)
    let v_cmp78: Bool = v_value143 >= 0
    if v_cmp78 {
        let v_conv81: Double = Double(v_value11)
        v_add82 = v_xb_1 + v_conv81
        let v_value150: Int32 = load(v_y1, Int32.self)
        let v_conv83: Double = Double(v_value150)
        v_add84 = v_yb_1 + v_conv83
        let v_mul85: Int32 = v_value11 &* v_value11
        let v_conv86: Double = Double(v_mul85)
        v_add87 = v_x2b_1 + v_conv86
        let v_value156: Int32 = load(v_y1, Int32.self)
        let v_value157: Int32 = load(v_y1, Int32.self)
        let v_mul88: Int32 = v_value156 &* v_value157
        let v_conv89: Double = Double(v_mul88)
        let _: Double = v_y2b_1 + v_conv89
        let v_value161: Int32 = load(v_y1, Int32.self)
        let v_mul91: Int32 = v_value161 &* v_value11
        let v_conv92: Double = Double(v_mul91)
        v_add93 = v_xyb_1 + v_conv92
        v_inc94 = v_bn_1 + Double(bitPattern: 4607182418800017408)
        (v_bn_2, v_xyb_2, v_x2b_2, v_yb_2, v_xb_2) = (v_inc94, v_add93, v_add87, v_add84, v_add82)
    } else {
        (v_bn_2, v_xyb_2, v_x2b_2, v_yb_2, v_xb_2) = (v_bn_1, v_xyb_1, v_x2b_1, v_yb_1, v_xb_1)
    }
    let v_mul96: Double = v_bn_2 * v_x2b_2
    let v_mul97: Double = v_xb_2 * v_xb_2
    v_sub98 = v_mul96 - v_mul97
    let v_cmp99: Bool = v_sub98 > Double(bitPattern: 0)
    if v_cmp99 {
        let v_mul103: Double = v_yb_2 * v_x2b_2
        let v_mul104: Double = v_xyb_2 * v_xb_2
        let v_sub105: Double = v_mul103 - v_mul104
        let v_div106: Double = v_sub105 / v_sub98
        let v_mul107: Double = v_bn_2 * v_xyb_2
        let v_mul108: Double = v_xb_2 * v_yb_2
        let v_sub109: Double = v_mul107 - v_mul108
        let v_div110: Double = v_sub109 / v_sub98
        let v_conv111: Double = Double(v_value7)
        let v_mul112: Double = v_div110 * v_conv111
        let v_add113: Double = v_div106 + v_mul112
        let v_value190: Double = watch_llvm_rint_f64(v_add113)
        let v_conv114: Int32 = truncateInteger(v_value190, Int32.self)
        store(v_y0, Int32(v_conv114))
        let v_conv115: Double = Double(v_value11)
        let v_mul116: Double = v_div110 * v_conv115
        let v_add117: Double = v_div106 + v_mul116
        let v_value197: Double = watch_llvm_rint_f64(v_add117)
        let v_conv118: Int32 = truncateInteger(v_value197, Int32.self)
        store(v_y1, Int32(v_conv118))
        let v_value200: Int32 = load(v_y0, Int32.self)
        let v_cmp119: Bool = v_value200 > 1023
        if v_cmp119 {
            store(v_y0, Int32(1023))
        } else {
        }
        let v_value207: Int32 = load(v_y1, Int32.self)
        let v_cmp123: Bool = v_value207 > 1023
        if v_cmp123 {
            store(v_y1, Int32(1023))
        } else {
        }
        let v_value214: Int32 = load(v_y0, Int32.self)
        let v_cmp127: Bool = v_value214 < 0
        if v_cmp127 {
            store(v_y0, Int32(0))
        } else {
        }
        let v_value221: Int32 = load(v_y1, Int32.self)
        let v_cmp131: Bool = v_value221 < 0
        if v_cmp131 {
            store(v_y1, Int32(0))
            v_retval_0 = 0
        } else {
            v_retval_0 = 0
        }
    } else {
        store(v_y0, Int32(0))
        store(v_y1, Int32(0))
        v_retval_0 = 1
    }
    return v_retval_0
}

func watch_floor1_encode(_ v_opb: Int32, _ v_vb: Int32, _ v_look: Int32, _ v_post: Int32, _ v_ilogmask: Int32) -> Int32 {
    var v_add129: Int32 = 0
    var v_add163: Int32 = 0
    var v_and: Int32 = 0
    var v_and178: Int32 = 0
    var v_arraydecay: Int32 = 0
    var v_bookas: Int32 = 0
    var v_call: Int32 = 0
    var v_cond: Int32 = 0
    var v_cshift_0: Int32 = 0
    var v_cval_0: Int32 = 0
    var v_div: Int32 = 0
    var v_div171: Int32 = 0
    var v_hx_0: Int32 = 0
    var v_hx_1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc107: Int32 = 0
    var v_inc124: Int32 = 0
    var v_inc131: Int32 = 0
    var v_inc161: Int32 = 0
    var v_inc165: Int32 = 0
    var v_inc188: Int32 = 0
    var v_inc196: Int32 = 0
    var v_inc67: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_l_0: Int32 = 0
    var v_lx_0: Int32 = 0
    var v_lx_1: Int32 = 0
    var v_ly_0: Int32 = 0
    var v_ly_1: Int32 = 0
    var v_maxval: Int32 = 0
    var v_mul169: Int32 = 0
    var v_mul183: Int32 = 0
    var v_or128: Int32 = 0
    var v_out: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shl88: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr4: Int32 = 0
    var v_shr7: Int32 = 0
    var v_sub40: Int32 = 0
    var v_sub43: Int32 = 0
    var v_val_0: Int32 = 0
    var v_val41_0: Int32 = 0
    var v_val41_1: Int32 = 0
    var v_val41_2: Int32 = 0
    var v_value11: Int32 = 0
    var v_value17: Int32 = 0
    var v_value209: Int32 = 0
    var v_value21: Int32 = 0
    var v_value212: Int32 = 0
    var v_value215: Int32 = 0
    var v_value313: Int32 = 0
    var v_value368: Int32 = 0
    var v_value382: Int32 = 0
    var v_value80: Int32 = 0
    var v_value84: Int32 = 0
    var v_value9: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_out = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
            v_bookas = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            v_maxval = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            let v_vi: Int32 = (v_look) &+ (1296)
            v_value9 = load(v_vi, Int32.self)
            let v_posts1: Int32 = (v_look) &+ (1284)
            v_value11 = load(v_posts1, Int32.self)
            let v_vd: Int32 = (v_vb) &+ (64)
            let v_value13: Int32 = load(v_vd, Int32.self)
            let v_vi2: Int32 = (v_value13) &+ (4)
            let v_value15: Int32 = load(v_vi2, Int32.self)
            let v_codec_setup: Int32 = (v_value15) &+ (28)
            v_value17 = load(v_codec_setup, Int32.self)
            let v_book_param: Int32 = (v_value17) &+ (1824)
            v_arraydecay = (v_book_param)
            let v_fullbooks: Int32 = (v_value17) &+ (2848)
            v_value21 = load(v_fullbooks, Int32.self)
            let v_tobool: Bool = v_post != 0
            if v_tobool {
                v_i_0 = 0
                block = 1
                continue
            }
            block = 50
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_i_0 < v_value11
            if v_cmp {
                block = 2
                continue
            }
            block = 8
            continue
        case 2: // for.body
            let v_arrayidx: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value35: Int32 = load(v_arrayidx, Int32.self)
            v_and = v_value35 & 32767
            let v_mult: Int32 = (v_value9) &+ (832)
            let v_value38: Int32 = load(v_mult, Int32.self)
            switch v_value38 {
            case 1:
                block = 3
                continue
            case 2:
                block = 4
                continue
            case 3:
                block = 5
                continue
            case 4:
                block = 6
                continue
            default:
                v_val_0 = v_and
                block = 7
                continue
            }
        case 3: // sw.bb
            v_shr = v_and >> 2
            v_val_0 = v_shr
            block = 7
            continue
        case 4: // sw.bb3
            v_shr4 = v_and >> 3
            v_val_0 = v_shr4
            block = 7
            continue
        case 5: // sw.bb5
            v_div = v_and / 12
            v_val_0 = v_div
            block = 7
            continue
        case 6: // sw.bb6
            v_shr7 = v_and >> 4
            v_val_0 = v_shr7
            block = 7
            continue
        case 7: // sw.epilog
            let v_arrayidx8: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value54: Int32 = load(v_arrayidx8, Int32.self)
            let v_and9: Int32 = v_value54 & 32768
            let v_or: Int32 = v_val_0 | v_and9
            let v_arrayidx10: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx10, Int32(v_or))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 1
            continue
        case 8: // for.end
            let v_arrayidx11: Int32 = (v_post)
            let v_value61: Int32 = load(v_arrayidx11, Int32.self)
            let v_arrayidx12: Int32 = (v_out)
            store(v_arrayidx12, Int32(v_value61))
            let v_arrayidx13: Int32 = (v_post) &+ (4)
            let v_value65: Int32 = load(v_arrayidx13, Int32.self)
            let v_arrayidx14: Int32 = (v_out) &+ (4)
            store(v_arrayidx14, Int32(v_value65))
            v_i_1 = 2
            block = 9
            continue
        case 9: // for.cond15
            let v_cmp16: Bool = v_i_1 < v_value11
            if v_cmp16 {
                block = 10
                continue
            }
            block = 20
            continue
        case 10: // for.body17
            let v_loneighbor: Int32 = (v_look) &+ (1032)
            let v_sub: Int32 = v_i_1 &- 2
            let v_arrayidx18: Int32 = (v_loneighbor) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            v_value80 = load(v_arrayidx18, Int32.self)
            let v_hineighbor: Int32 = (v_look) &+ (780)
            let v_sub19: Int32 = v_i_1 &- 2
            let v_arrayidx20: Int32 = (v_hineighbor) &+ (Int32(truncatingIfNeeded: v_sub19) &* 4)
            v_value84 = load(v_arrayidx20, Int32.self)
            let v_postlist: Int32 = (v_value9) &+ (836)
            let v_arrayidx21: Int32 = (v_postlist) &+ (Int32(truncatingIfNeeded: v_value80) &* 4)
            let v_value87: Int32 = load(v_arrayidx21, Int32.self)
            let v_postlist22: Int32 = (v_value9) &+ (836)
            let v_arrayidx23: Int32 = (v_postlist22) &+ (Int32(truncatingIfNeeded: v_value84) &* 4)
            let v_value90: Int32 = load(v_arrayidx23, Int32.self)
            let v_arrayidx24: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_value80) &* 4)
            let v_value92: Int32 = load(v_arrayidx24, Int32.self)
            let v_arrayidx25: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_value84) &* 4)
            let v_value94: Int32 = load(v_arrayidx25, Int32.self)
            let v_postlist26: Int32 = (v_value9) &+ (836)
            let v_arrayidx27: Int32 = (v_postlist26) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value97: Int32 = load(v_arrayidx27, Int32.self)
            v_call = watch_render_point(v_value87, v_value90, v_value92, v_value94, v_value97)
            let v_arrayidx28: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value101: Int32 = load(v_arrayidx28, Int32.self)
            let v_and29: Int32 = v_value101 & 32768
            let v_tobool30: Bool = v_and29 != 0
            if v_tobool30 {
                block = 12
                continue
            }
            block = 11
            continue
        case 11: // lor.lhs.false
            let v_arrayidx31: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value108: Int32 = load(v_arrayidx31, Int32.self)
            let v_cmp32: Bool = v_call == v_value108
            if v_cmp32 {
                block = 12
                continue
            }
            block = 13
            continue
        case 12: // if.then33
            let v_or34: Int32 = v_call | 32768
            let v_arrayidx35: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx35, Int32(v_or34))
            let v_arrayidx36: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx36, Int32(0))
            block = 19
            continue
        case 13: // if.else
            let v_quant_q: Int32 = (v_look) &+ (1292)
            let v_value119: Int32 = load(v_quant_q, Int32.self)
            let v_sub37: Int32 = v_value119 &- v_call
            let v_cmp38: Bool = v_sub37 < v_call
            if v_cmp38 {
                block = 14
                continue
            }
            v_cond = v_call
            block = 15
            continue
        case 14: // cond.true
            let v_quant_q39: Int32 = (v_look) &+ (1292)
            let v_value126: Int32 = load(v_quant_q39, Int32.self)
            v_sub40 = v_value126 &- v_call
            v_cond = v_sub40
            block = 15
            continue
        case 15: // cond.end
            let v_arrayidx42: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value131: Int32 = load(v_arrayidx42, Int32.self)
            v_sub43 = v_value131 &- v_call
            let v_cmp44: Bool = v_sub43 < 0
            if v_cmp44 {
                block = 16
                continue
            }
            block = 17
            continue
        case 16: // if.then45
            let v_sub46: Int32 = 0 &- v_cond
            let v_cmp47: Bool = v_sub43 < v_sub46
            let v_sub49: Int32 = v_cond &- v_sub43
            let v_sub50: Int32 = v_sub49 &- 1
            let v_shl: Int32 = v_sub43 << 1
            let v_sub52: Int32 = -1 &- v_shl
            v_val41_0 = v_cmp47 ? v_sub50 : v_sub52
            v_val41_2 = v_val41_0
            block = 18
            continue
        case 17: // if.else53
            let v_cmp54: Bool = v_sub43 >= v_cond
            let v_add: Int32 = v_sub43 &+ v_cond
            let v_shl57: Int32 = v_sub43 << 1
            v_val41_1 = v_cmp54 ? v_add : v_shl57
            v_val41_2 = v_val41_1
            block = 18
            continue
        case 18: // if.end59
            let v_arrayidx60: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx60, Int32(v_val41_2))
            let v_arrayidx61: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_value80) &* 4)
            let v_value155: Int32 = load(v_arrayidx61, Int32.self)
            let v_and62: Int32 = v_value155 & 32767
            store(v_arrayidx61, Int32(v_and62))
            let v_arrayidx63: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_value84) &* 4)
            let v_value159: Int32 = load(v_arrayidx63, Int32.self)
            let v_and64: Int32 = v_value159 & 32767
            store(v_arrayidx63, Int32(v_and64))
            block = 19
            continue
        case 19: // for.inc66
            v_inc67 = v_i_1 &+ 1
            v_i_1 = v_inc67
            block = 9
            continue
        case 20: // for.end68
            watch_oggpack_write(v_opb, 1, 1)
            let v_frames: Int32 = (v_look) &+ (1308)
            let v_value167: Int32 = load(v_frames, Int32.self)
            let v_inc69: Int32 = v_value167 &+ 1
            store(v_frames, Int32(v_inc69))
            let v_quant_q70: Int32 = (v_look) &+ (1292)
            let v_value171: Int32 = load(v_quant_q70, Int32.self)
            let v_sub71: Int32 = v_value171 &- 1
            let v_call72: Int32 = watch_ov_ilog(v_sub71)
            let v_mul: Int32 = v_call72 &* 2
            let v_postbits: Int32 = (v_look) &+ (1304)
            let v_value177: Int32 = load(v_postbits, Int32.self)
            let v_add73: Int32 = v_value177 &+ v_mul
            store(v_postbits, Int32(v_add73))
            let v_arrayidx74: Int32 = (v_out)
            let v_value181: Int32 = load(v_arrayidx74, Int32.self)
            let v_quant_q75: Int32 = (v_look) &+ (1292)
            let v_value183: Int32 = load(v_quant_q75, Int32.self)
            let v_sub76: Int32 = v_value183 &- 1
            let v_call77: Int32 = watch_ov_ilog(v_sub76)
            watch_oggpack_write(v_opb, v_value181, v_call77)
            let v_arrayidx78: Int32 = (v_out) &+ (4)
            let v_value188: Int32 = load(v_arrayidx78, Int32.self)
            let v_quant_q79: Int32 = (v_look) &+ (1292)
            let v_value190: Int32 = load(v_quant_q79, Int32.self)
            let v_sub80: Int32 = v_value190 &- 1
            let v_call81: Int32 = watch_ov_ilog(v_sub80)
            watch_oggpack_write(v_opb, v_value188, v_call81)
            (v_j_0, v_i_2) = (2, 0)
            block = 21
            continue
        case 21: // for.cond82
            let v_partitions: Int32 = (v_value9)
            let v_value202: Int32 = load(v_partitions, Int32.self)
            let v_cmp83: Bool = v_i_2 < v_value202
            if v_cmp83 {
                block = 22
                continue
            }
            block = 43
            continue
        case 22: // for.body84
            let v_partitionclass: Int32 = (v_value9) &+ (4)
            let v_arrayidx85: Int32 = (v_partitionclass) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            v_value209 = load(v_arrayidx85, Int32.self)
            let v_class_dim: Int32 = (v_value9) &+ (128)
            let v_arrayidx86: Int32 = (v_class_dim) &+ (Int32(truncatingIfNeeded: v_value209) &* 4)
            v_value212 = load(v_arrayidx86, Int32.self)
            let v_class_subs: Int32 = (v_value9) &+ (192)
            let v_arrayidx87: Int32 = (v_class_subs) &+ (Int32(truncatingIfNeeded: v_value209) &* 4)
            v_value215 = load(v_arrayidx87, Int32.self)
            v_shl88 = 1 << v_value215
            watch_llvm_memset_p0_i32(v_bookas, 0, 32, false)
            let v_tobool89: Bool = v_value215 != 0
            if v_tobool89 {
                block = 23
                continue
            }
            block = 36
            continue
        case 23: // if.then90
            watch_llvm_memset_p0_i32(v_maxval, 0, 32, false)
            v_k_0 = 0
            block = 24
            continue
        case 24: // for.cond91
            let v_cmp92: Bool = v_k_0 < v_shl88
            if v_cmp92 {
                block = 25
                continue
            }
            (v_cval_0, v_cshift_0, v_k_1) = (0, 0, 0)
            block = 29
            continue
        case 25: // for.body93
            let v_class_subbook: Int32 = (v_value9) &+ (320)
            let v_arrayidx94: Int32 = (v_class_subbook) &+ (Int32(truncatingIfNeeded: v_value209) &* 32)
            let v_arrayidx95: Int32 = (v_arrayidx94) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value236: Int32 = load(v_arrayidx95, Int32.self)
            let v_cmp96: Bool = v_value236 < 0
            if v_cmp96 {
                block = 26
                continue
            }
            block = 27
            continue
        case 26: // if.then97
            let v_arrayidx98: Int32 = (v_maxval) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            store(v_arrayidx98, Int32(1))
            block = 28
            continue
        case 27: // if.else99
            let v_class_subbook100: Int32 = (v_value9) &+ (320)
            let v_arrayidx101: Int32 = (v_class_subbook100) &+ (Int32(truncatingIfNeeded: v_value209) &* 32)
            let v_arrayidx102: Int32 = (v_arrayidx101) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value247: Int32 = load(v_arrayidx102, Int32.self)
            let v_arrayidx103: Int32 = (v_arraydecay) &+ (Int32(truncatingIfNeeded: v_value247) &* 4)
            let v_value249: Int32 = load(v_arrayidx103, Int32.self)
            let v_entries: Int32 = (v_value249) &+ (4)
            let v_value251: Int32 = load(v_entries, Int32.self)
            let v_arrayidx104: Int32 = (v_maxval) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            store(v_arrayidx104, Int32(v_value251))
            block = 28
            continue
        case 28: // for.inc106
            v_inc107 = v_k_0 &+ 1
            v_k_0 = v_inc107
            block = 24
            continue
        case 29: // for.cond109
            let v_cmp110: Bool = v_k_1 < v_value212
            if v_cmp110 {
                v_l_0 = 0
                block = 30
                continue
            }
            block = 35
            continue
        case 30: // for.cond112
            let v_cmp113: Bool = v_l_0 < v_shl88
            if v_cmp113 {
                block = 31
                continue
            }
            block = 34
            continue
        case 31: // for.body114
            let v_add116: Int32 = v_j_0 &+ v_k_1
            let v_arrayidx117: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_add116) &* 4)
            let v_value275: Int32 = load(v_arrayidx117, Int32.self)
            let v_arrayidx118: Int32 = (v_maxval) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            let v_value277: Int32 = load(v_arrayidx118, Int32.self)
            let v_cmp119: Bool = v_value275 < v_value277
            if v_cmp119 {
                block = 32
                continue
            }
            block = 33
            continue
        case 32: // if.then120
            let v_arrayidx121: Int32 = (v_bookas) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
            store(v_arrayidx121, Int32(v_l_0))
            block = 34
            continue
        case 33: // for.inc123
            v_inc124 = v_l_0 &+ 1
            v_l_0 = v_inc124
            block = 30
            continue
        case 34: // for.end125
            let v_arrayidx126: Int32 = (v_bookas) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
            let v_value286: Int32 = load(v_arrayidx126, Int32.self)
            let v_shl127: Int32 = v_value286 << v_cshift_0
            v_or128 = v_cval_0 | v_shl127
            v_add129 = v_cshift_0 &+ v_value215
            v_inc131 = v_k_1 &+ 1
            (v_cval_0, v_cshift_0, v_k_1) = (v_or128, v_add129, v_inc131)
            block = 29
            continue
        case 35: // for.end132
            let v_class_book: Int32 = (v_value9) &+ (256)
            let v_arrayidx133: Int32 = (v_class_book) &+ (Int32(truncatingIfNeeded: v_value209) &* 4)
            let v_value291: Int32 = load(v_arrayidx133, Int32.self)
            let v_add_ptr: Int32 = (v_value21) &+ (Int32(truncatingIfNeeded: v_value291) &* 56)
            let v_call134: Int32 = watch_vorbis_book_encode(v_add_ptr, v_cval_0, v_opb)
            let v_phrasebits: Int32 = (v_look) &+ (1300)
            let v_value296: Int32 = load(v_phrasebits, Int32.self)
            let v_add135: Int32 = v_value296 &+ v_call134
            store(v_phrasebits, Int32(v_add135))
            block = 36
            continue
        case 36: // if.end136
            v_k_2 = 0
            block = 37
            continue
        case 37: // for.cond137
            let v_cmp138: Bool = v_k_2 < v_value212
            if v_cmp138 {
                block = 38
                continue
            }
            block = 42
            continue
        case 38: // for.body139
            let v_class_subbook140: Int32 = (v_value9) &+ (320)
            let v_arrayidx141: Int32 = (v_class_subbook140) &+ (Int32(truncatingIfNeeded: v_value209) &* 32)
            let v_arrayidx142: Int32 = (v_bookas) &+ (Int32(truncatingIfNeeded: v_k_2) &* 4)
            let v_value311: Int32 = load(v_arrayidx142, Int32.self)
            let v_arrayidx143: Int32 = (v_arrayidx141) &+ (Int32(truncatingIfNeeded: v_value311) &* 4)
            v_value313 = load(v_arrayidx143, Int32.self)
            let v_cmp144: Bool = v_value313 >= 0
            if v_cmp144 {
                block = 39
                continue
            }
            block = 41
            continue
        case 39: // if.then145
            let v_add146: Int32 = v_j_0 &+ v_k_2
            let v_arrayidx147: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_add146) &* 4)
            let v_value319: Int32 = load(v_arrayidx147, Int32.self)
            let v_add_ptr148: Int32 = (v_value21) &+ (Int32(truncatingIfNeeded: v_value313) &* 56)
            let v_entries149: Int32 = (v_add_ptr148) &+ (4)
            let v_value322: Int32 = load(v_entries149, Int32.self)
            let v_cmp150: Bool = v_value319 < v_value322
            if v_cmp150 {
                block = 40
                continue
            }
            block = 41
            continue
        case 40: // if.then151
            let v_add_ptr152: Int32 = (v_value21) &+ (Int32(truncatingIfNeeded: v_value313) &* 56)
            let v_add153: Int32 = v_j_0 &+ v_k_2
            let v_arrayidx154: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_add153) &* 4)
            let v_value329: Int32 = load(v_arrayidx154, Int32.self)
            let v_call155: Int32 = watch_vorbis_book_encode(v_add_ptr152, v_value329, v_opb)
            let v_postbits156: Int32 = (v_look) &+ (1304)
            let v_value332: Int32 = load(v_postbits156, Int32.self)
            let v_add157: Int32 = v_value332 &+ v_call155
            store(v_postbits156, Int32(v_add157))
            block = 41
            continue
        case 41: // for.inc160
            v_inc161 = v_k_2 &+ 1
            v_k_2 = v_inc161
            block = 37
            continue
        case 42: // for.end162
            v_add163 = v_j_0 &+ v_value212
            v_inc165 = v_i_2 &+ 1
            (v_j_0, v_i_2) = (v_add163, v_inc165)
            block = 21
            continue
        case 43: // for.end166
            let v_arrayidx167: Int32 = (v_post)
            let v_value339: Int32 = load(v_arrayidx167, Int32.self)
            let v_mult168: Int32 = (v_value9) &+ (832)
            let v_value341: Int32 = load(v_mult168, Int32.self)
            v_mul169 = v_value339 &* v_value341
            let v_blocksizes: Int32 = (v_value17)
            let v_W: Int32 = (v_vb) &+ (28)
            let v_value345: Int32 = load(v_W, Int32.self)
            let v_arrayidx170: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value345) &* 4)
            let v_value347: Int32 = load(v_arrayidx170, Int32.self)
            v_div171 = v_value347 / 2
            (v_j_1, v_hx_0, v_lx_0, v_ly_0) = (1, 0, 0, v_mul169)
            block = 44
            continue
        case 44: // for.cond172
            let v_posts173: Int32 = (v_look) &+ (1284)
            let v_value361: Int32 = load(v_posts173, Int32.self)
            let v_cmp174: Bool = v_j_1 < v_value361
            if v_cmp174 {
                block = 45
                continue
            }
            v_j_2 = v_hx_0
            block = 48
            continue
        case 45: // for.body175
            let v_forward_index: Int32 = (v_look) &+ (260)
            let v_arrayidx176: Int32 = (v_forward_index) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            v_value368 = load(v_arrayidx176, Int32.self)
            let v_arrayidx177: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_value368) &* 4)
            let v_value370: Int32 = load(v_arrayidx177, Int32.self)
            v_and178 = v_value370 & 32767
            let v_arrayidx179: Int32 = (v_post) &+ (Int32(truncatingIfNeeded: v_value368) &* 4)
            let v_value373: Int32 = load(v_arrayidx179, Int32.self)
            let v_cmp180: Bool = v_and178 == v_value373
            if v_cmp180 {
                block = 46
                continue
            }
            (v_hx_1, v_lx_1, v_ly_1) = (v_hx_0, v_lx_0, v_ly_0)
            block = 47
            continue
        case 46: // if.then181
            let v_mult182: Int32 = (v_value9) &+ (832)
            let v_value378: Int32 = load(v_mult182, Int32.self)
            v_mul183 = v_and178 &* v_value378
            let v_postlist184: Int32 = (v_value9) &+ (836)
            let v_arrayidx185: Int32 = (v_postlist184) &+ (Int32(truncatingIfNeeded: v_value368) &* 4)
            v_value382 = load(v_arrayidx185, Int32.self)
            watch_render_line0(v_div171, v_lx_0, v_value382, v_ly_0, v_mul183, v_ilogmask)
            (v_hx_1, v_lx_1, v_ly_1) = (v_value382, v_value382, v_mul183)
            block = 47
            continue
        case 47: // for.inc187
            v_inc188 = v_j_1 &+ 1
            (v_j_1, v_hx_0, v_lx_0, v_ly_0) = (v_inc188, v_hx_1, v_lx_1, v_ly_1)
            block = 44
            continue
        case 48: // for.cond190
            let v_pcmend: Int32 = (v_vb) &+ (36)
            let v_value391: Int32 = load(v_pcmend, Int32.self)
            let v_div191: Int32 = v_value391 / 2
            let v_cmp192: Bool = v_j_2 < v_div191
            if v_cmp192 {
                block = 49
                continue
            }
            v_retval_0 = 1
            block = 51
            continue
        case 49: // for.body193
            let v_arrayidx194: Int32 = (v_ilogmask) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            store(v_arrayidx194, Int32(v_ly_0))
            v_inc196 = v_j_2 &+ 1
            v_j_2 = v_inc196
            block = 48
            continue
        case 50: // if.else198
            watch_oggpack_write(v_opb, 0, 1)
            let v_pcmend199: Int32 = (v_vb) &+ (36)
            let v_value401: Int32 = load(v_pcmend199, Int32.self)
            let v_div200: Int32 = v_value401 / 2
            let v_mul201: Int32 = v_div200 &* 4
            watch_llvm_memset_p0_i32(v_ilogmask, 0, v_mul201, false)
            v_retval_0 = 0
            block = 51
            continue
        case 51: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_floor1_fit(_ v_vb: Int32, _ v_look: Int32, _ v_logmdct: Int32, _ v_logmask: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_add131: Int32 = 0
    var v_add41: Int32 = 0
    var v_call154: Int32 = 0
    var v_call184: Int32 = 0
    var v_call187: Int32 = 0
    var v_call72: Int32 = 0
    var v_call75: Int32 = 0
    var v_call86: Int32 = 0
    var v_call90: Int32 = 0
    var v_dec: Int32 = 0
    var v_fit_valueA: Int32 = 0
    var v_fit_valueB: Int32 = 0
    var v_fits: Int32 = 0
    var v_hineighbor: Int32 = 0
    var v_hy0: Int32 = 0
    var v_hy1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_i_6: Int32 = 0
    var v_i_7: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc142: Int32 = 0
    var v_inc15: Int32 = 0
    var v_inc152: Int32 = 0
    var v_inc197: Int32 = 0
    var v_inc22: Int32 = 0
    var v_inc29: Int32 = 0
    var v_inc43: Int32 = 0
    var v_inc8: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_loneighbor: Int32 = 0
    var v_ly0: Int32 = 0
    var v_ly1: Int32 = 0
    var v_memo: Int32 = 0
    var v_nonzero_0: Int32 = 0
    var v_nonzero_1: Int32 = 0
    var v_output_0: Int32 = 0
    var v_sub119: Int32 = 0
    var v_value133: Int32 = 0
    var v_value135: Int32 = 0
    var v_value137: Int32 = 0
    var v_value145: Int32 = 0
    var v_value148: Int32 = 0
    var v_value153: Int32 = 0
    var v_value156: Int32 = 0
    var v_value17: Int32 = 0
    var v_value19: Int32 = 0
    var v_value21: Int32 = 0
    var v_y0: Int32 = 0
    var v_y1: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_fits = Int32(truncatingIfNeeded: stack.allocate(3584 * Int(1)))
            v_fit_valueA = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
            v_fit_valueB = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
            v_loneighbor = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
            v_hineighbor = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
            v_memo = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
            v_y0 = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_y1 = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_ly0 = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_ly1 = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_hy0 = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_hy1 = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            let v_vi: Int32 = (v_look) &+ (1296)
            v_value17 = load(v_vi, Int32.self)
            let v_n1: Int32 = (v_look) &+ (1288)
            v_value19 = load(v_n1, Int32.self)
            let v_posts2: Int32 = (v_look) &+ (1284)
            v_value21 = load(v_posts2, Int32.self)
            v_i_0 = 0
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_i_0 < v_value21
            if v_cmp {
                block = 2
                continue
            }
            v_i_1 = 0
            block = 3
            continue
        case 2: // for.body
            let v_arrayidx: Int32 = (v_fit_valueA) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx, Int32(-200))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 1
            continue
        case 3: // for.cond3
            let v_cmp4: Bool = v_i_1 < v_value21
            if v_cmp4 {
                block = 4
                continue
            }
            v_i_2 = 0
            block = 5
            continue
        case 4: // for.body5
            let v_arrayidx6: Int32 = (v_fit_valueB) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx6, Int32(-200))
            v_inc8 = v_i_1 &+ 1
            v_i_1 = v_inc8
            block = 3
            continue
        case 5: // for.cond10
            let v_cmp11: Bool = v_i_2 < v_value21
            if v_cmp11 {
                block = 6
                continue
            }
            v_i_3 = 0
            block = 7
            continue
        case 6: // for.body12
            let v_arrayidx13: Int32 = (v_loneighbor) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx13, Int32(0))
            v_inc15 = v_i_2 &+ 1
            v_i_2 = v_inc15
            block = 5
            continue
        case 7: // for.cond17
            let v_cmp18: Bool = v_i_3 < v_value21
            if v_cmp18 {
                block = 8
                continue
            }
            v_i_4 = 0
            block = 9
            continue
        case 8: // for.body19
            let v_arrayidx20: Int32 = (v_hineighbor) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx20, Int32(1))
            v_inc22 = v_i_3 &+ 1
            v_i_3 = v_inc22
            block = 7
            continue
        case 9: // for.cond24
            let v_cmp25: Bool = v_i_4 < v_value21
            if v_cmp25 {
                block = 10
                continue
            }
            block = 11
            continue
        case 10: // for.body26
            let v_arrayidx27: Int32 = (v_memo) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx27, Int32(-1))
            v_inc29 = v_i_4 &+ 1
            v_i_4 = v_inc29
            block = 9
            continue
        case 11: // for.end30
            let v_cmp31: Bool = v_value21 == 0
            if v_cmp31 {
                block = 12
                continue
            }
            (v_nonzero_0, v_i_5) = (0, 0)
            block = 13
            continue
        case 12: // if.then
            let v_arraydecay: Int32 = (v_fits)
            let v_call: Int32 = watch_accumulate_fit(v_logmask, v_logmdct, 0, v_value19, v_arraydecay, v_value19, v_value17)
            v_add = 0 &+ v_call
            v_nonzero_1 = v_add
            block = 15
            continue
        case 13: // for.cond32
            let v_sub: Int32 = v_value21 &- 1
            let v_cmp33: Bool = v_i_5 < v_sub
            if v_cmp33 {
                block = 14
                continue
            }
            v_nonzero_1 = v_nonzero_0
            block = 15
            continue
        case 14: // for.body34
            let v_sorted_index: Int32 = (v_look)
            let v_arrayidx35: Int32 = (v_sorted_index) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value90: Int32 = load(v_arrayidx35, Int32.self)
            let v_sorted_index36: Int32 = (v_look)
            let v_add37: Int32 = v_i_5 &+ 1
            let v_arrayidx38: Int32 = (v_sorted_index36) &+ (Int32(truncatingIfNeeded: v_add37) &* 4)
            let v_value94: Int32 = load(v_arrayidx38, Int32.self)
            let v_arraydecay39: Int32 = (v_fits)
            let v_add_ptr: Int32 = (v_arraydecay39) &+ (Int32(truncatingIfNeeded: v_i_5) &* 56)
            let v_call40: Int32 = watch_accumulate_fit(v_logmask, v_logmdct, v_value90, v_value94, v_add_ptr, v_value19, v_value17)
            v_add41 = v_nonzero_0 &+ v_call40
            v_inc43 = v_i_5 &+ 1
            (v_nonzero_0, v_i_5) = (v_add41, v_inc43)
            block = 13
            continue
        case 15: // if.end
            let v_tobool: Bool = v_nonzero_1 != 0
            if v_tobool {
                block = 16
                continue
            }
            v_output_0 = 0
            block = 49
            continue
        case 16: // if.then45
            store(v_y0, Int32(-200))
            store(v_y1, Int32(-200))
            let v_arraydecay46: Int32 = (v_fits)
            let v_sub47: Int32 = v_value21 &- 1
            _ = watch_fit_line(v_arraydecay46, v_sub47, v_y0, v_y1, v_value17)
            let v_value110: Int32 = load(v_y0, Int32.self)
            let v_arrayidx49: Int32 = (v_fit_valueA)
            store(v_arrayidx49, Int32(v_value110))
            let v_value113: Int32 = load(v_y0, Int32.self)
            let v_arrayidx50: Int32 = (v_fit_valueB)
            store(v_arrayidx50, Int32(v_value113))
            let v_value116: Int32 = load(v_y1, Int32.self)
            let v_arrayidx51: Int32 = (v_fit_valueB) &+ (4)
            store(v_arrayidx51, Int32(v_value116))
            let v_value119: Int32 = load(v_y1, Int32.self)
            let v_arrayidx52: Int32 = (v_fit_valueA) &+ (4)
            store(v_arrayidx52, Int32(v_value119))
            v_i_6 = 2
            block = 17
            continue
        case 17: // for.cond53
            let v_cmp54: Bool = v_i_6 < v_value21
            if v_cmp54 {
                block = 18
                continue
            }
            block = 43
            continue
        case 18: // for.body55
            let v_reverse_index: Int32 = (v_look) &+ (520)
            let v_arrayidx56: Int32 = (v_reverse_index) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            v_value133 = load(v_arrayidx56, Int32.self)
            let v_arrayidx57: Int32 = (v_loneighbor) &+ (Int32(truncatingIfNeeded: v_value133) &* 4)
            v_value135 = load(v_arrayidx57, Int32.self)
            let v_arrayidx58: Int32 = (v_hineighbor) &+ (Int32(truncatingIfNeeded: v_value133) &* 4)
            v_value137 = load(v_arrayidx58, Int32.self)
            let v_arrayidx59: Int32 = (v_memo) &+ (Int32(truncatingIfNeeded: v_value135) &* 4)
            let v_value139: Int32 = load(v_arrayidx59, Int32.self)
            let v_cmp60: Bool = v_value139 != v_value137
            if v_cmp60 {
                block = 19
                continue
            }
            block = 42
            continue
        case 19: // if.then61
            let v_reverse_index62: Int32 = (v_look) &+ (520)
            let v_arrayidx63: Int32 = (v_reverse_index62) &+ (Int32(truncatingIfNeeded: v_value135) &* 4)
            v_value145 = load(v_arrayidx63, Int32.self)
            let v_reverse_index64: Int32 = (v_look) &+ (520)
            let v_arrayidx65: Int32 = (v_reverse_index64) &+ (Int32(truncatingIfNeeded: v_value137) &* 4)
            v_value148 = load(v_arrayidx65, Int32.self)
            let v_arrayidx66: Int32 = (v_memo) &+ (Int32(truncatingIfNeeded: v_value135) &* 4)
            store(v_arrayidx66, Int32(v_value137))
            let v_postlist: Int32 = (v_value17) &+ (836)
            let v_arrayidx67: Int32 = (v_postlist) &+ (Int32(truncatingIfNeeded: v_value135) &* 4)
            v_value153 = load(v_arrayidx67, Int32.self)
            let v_postlist68: Int32 = (v_value17) &+ (836)
            let v_arrayidx69: Int32 = (v_postlist68) &+ (Int32(truncatingIfNeeded: v_value137) &* 4)
            v_value156 = load(v_arrayidx69, Int32.self)
            let v_arraydecay70: Int32 = (v_fit_valueA)
            let v_arraydecay71: Int32 = (v_fit_valueB)
            v_call72 = watch_post_Y(v_arraydecay70, v_arraydecay71, v_value135)
            let v_arraydecay73: Int32 = (v_fit_valueA)
            let v_arraydecay74: Int32 = (v_fit_valueB)
            v_call75 = watch_post_Y(v_arraydecay73, v_arraydecay74, v_value137)
            let v_cmp76: Bool = v_call72 == -1
            let v_cmp77: Bool = v_call75 == -1
            let v_or_cond: Bool = v_cmp76 ? true : v_cmp77
            if v_or_cond {
                block = 20
                continue
            }
            block = 21
            continue
        case 20: // if.then78
            watch_exit(1)
            preconditionFailure("Unreachable reference branch")
        case 21: // if.end79
            let v_call80: Int32 = watch_inspect_error(v_value153, v_value156, v_call72, v_call75, v_logmask, v_logmdct, v_value17)
            let v_tobool81: Bool = v_call80 != 0
            if v_tobool81 {
                block = 22
                continue
            }
            block = 41
            continue
        case 22: // if.then82
            store(v_ly0, Int32(-200))
            store(v_ly1, Int32(-200))
            store(v_hy0, Int32(-200))
            store(v_hy1, Int32(-200))
            let v_arraydecay83: Int32 = (v_fits)
            let v_add_ptr84: Int32 = (v_arraydecay83) &+ (Int32(truncatingIfNeeded: v_value145) &* 56)
            let v_sub85: Int32 = v_value133 &- v_value145
            v_call86 = watch_fit_line(v_add_ptr84, v_sub85, v_ly0, v_ly1, v_value17)
            let v_arraydecay87: Int32 = (v_fits)
            let v_add_ptr88: Int32 = (v_arraydecay87) &+ (Int32(truncatingIfNeeded: v_value133) &* 56)
            let v_sub89: Int32 = v_value148 &- v_value133
            v_call90 = watch_fit_line(v_add_ptr88, v_sub89, v_hy0, v_hy1, v_value17)
            let v_tobool91: Bool = v_call86 != 0
            if v_tobool91 {
                block = 23
                continue
            }
            block = 24
            continue
        case 23: // if.then92
            store(v_ly0, Int32(v_call72))
            let v_value196: Int32 = load(v_hy0, Int32.self)
            store(v_ly1, Int32(v_value196))
            block = 24
            continue
        case 24: // if.end93
            let v_tobool94: Bool = v_call90 != 0
            if v_tobool94 {
                block = 25
                continue
            }
            block = 26
            continue
        case 25: // if.then95
            let v_value203: Int32 = load(v_ly1, Int32.self)
            store(v_hy0, Int32(v_value203))
            store(v_hy1, Int32(v_call75))
            block = 26
            continue
        case 26: // if.end96
            let v_tobool97: Bool = v_call86 != 0
            let v_tobool98: Bool = v_call90 != 0
            let v_or_cond124: Bool = v_tobool97 ? v_tobool98 : false
            if v_or_cond124 {
                block = 27
                continue
            }
            block = 28
            continue
        case 27: // if.then99
            let v_arrayidx100: Int32 = (v_fit_valueA) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            store(v_arrayidx100, Int32(-200))
            let v_arrayidx101: Int32 = (v_fit_valueB) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            store(v_arrayidx101, Int32(-200))
            block = 42
            continue
        case 28: // if.else102
            let v_value218: Int32 = load(v_ly0, Int32.self)
            let v_arrayidx103: Int32 = (v_fit_valueB) &+ (Int32(truncatingIfNeeded: v_value135) &* 4)
            store(v_arrayidx103, Int32(v_value218))
            let v_cmp104: Bool = v_value135 == 0
            if v_cmp104 {
                block = 29
                continue
            }
            block = 30
            continue
        case 29: // if.then105
            let v_value225: Int32 = load(v_ly0, Int32.self)
            let v_arrayidx106: Int32 = (v_fit_valueA) &+ (Int32(truncatingIfNeeded: v_value135) &* 4)
            store(v_arrayidx106, Int32(v_value225))
            block = 30
            continue
        case 30: // if.end107
            let v_value229: Int32 = load(v_ly1, Int32.self)
            let v_arrayidx108: Int32 = (v_fit_valueA) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            store(v_arrayidx108, Int32(v_value229))
            let v_value232: Int32 = load(v_hy0, Int32.self)
            let v_arrayidx109: Int32 = (v_fit_valueB) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            store(v_arrayidx109, Int32(v_value232))
            let v_value235: Int32 = load(v_hy1, Int32.self)
            let v_arrayidx110: Int32 = (v_fit_valueA) &+ (Int32(truncatingIfNeeded: v_value137) &* 4)
            store(v_arrayidx110, Int32(v_value235))
            let v_cmp111: Bool = v_value137 == 1
            if v_cmp111 {
                block = 31
                continue
            }
            block = 32
            continue
        case 31: // if.then112
            let v_value242: Int32 = load(v_hy1, Int32.self)
            let v_arrayidx113: Int32 = (v_fit_valueB) &+ (Int32(truncatingIfNeeded: v_value137) &* 4)
            store(v_arrayidx113, Int32(v_value242))
            block = 32
            continue
        case 32: // if.end114
            let v_value246: Int32 = load(v_ly1, Int32.self)
            let v_cmp115: Bool = v_value246 >= 0
            let v_value248: Int32 = load(v_hy0, Int32.self)
            let v_cmp117: Bool = v_value248 >= 0
            let v_or_cond125: Bool = v_cmp115 ? true : v_cmp117
            if v_or_cond125 {
                block = 33
                continue
            }
            block = 42
            continue
        case 33: // if.then118
            v_sub119 = v_value133 &- 1
            v_j_0 = v_sub119
            block = 34
            continue
        case 34: // for.cond120
            let v_cmp121: Bool = v_j_0 >= 0
            if v_cmp121 {
                block = 35
                continue
            }
            block = 37
            continue
        case 35: // for.body122
            let v_arrayidx123: Int32 = (v_hineighbor) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value264: Int32 = load(v_arrayidx123, Int32.self)
            let v_cmp124: Bool = v_value264 == v_value137
            if v_cmp124 {
                block = 36
                continue
            }
            block = 37
            continue
        case 36: // if.then125
            let v_arrayidx126: Int32 = (v_hineighbor) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx126, Int32(v_i_6))
            v_dec = v_j_0 &+ -1
            v_j_0 = v_dec
            block = 34
            continue
        case 37: // for.end130
            v_add131 = v_value133 &+ 1
            v_j_1 = v_add131
            block = 38
            continue
        case 38: // for.cond132
            let v_cmp133: Bool = v_j_1 < v_value21
            if v_cmp133 {
                block = 39
                continue
            }
            block = 42
            continue
        case 39: // for.body134
            let v_arrayidx135: Int32 = (v_loneighbor) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value280: Int32 = load(v_arrayidx135, Int32.self)
            let v_cmp136: Bool = v_value280 == v_value135
            if v_cmp136 {
                block = 40
                continue
            }
            block = 42
            continue
        case 40: // if.then137
            let v_arrayidx138: Int32 = (v_loneighbor) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx138, Int32(v_i_6))
            v_inc142 = v_j_1 &+ 1
            v_j_1 = v_inc142
            block = 38
            continue
        case 41: // if.else146
            let v_arrayidx147: Int32 = (v_fit_valueA) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            store(v_arrayidx147, Int32(-200))
            let v_arrayidx148: Int32 = (v_fit_valueB) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            store(v_arrayidx148, Int32(-200))
            block = 42
            continue
        case 42: // for.inc151
            v_inc152 = v_i_6 &+ 1
            v_i_6 = v_inc152
            block = 17
            continue
        case 43: // for.end153
            let v_mul: Int32 = 4 &* v_value21
            v_call154 = watch__vorbis_block_alloc(v_vb, v_mul)
            let v_arraydecay155: Int32 = (v_fit_valueA)
            let v_arraydecay156: Int32 = (v_fit_valueB)
            let v_call157: Int32 = watch_post_Y(v_arraydecay155, v_arraydecay156, 0)
            let v_arrayidx158: Int32 = (v_call154)
            store(v_arrayidx158, Int32(v_call157))
            let v_arraydecay159: Int32 = (v_fit_valueA)
            let v_arraydecay160: Int32 = (v_fit_valueB)
            let v_call161: Int32 = watch_post_Y(v_arraydecay159, v_arraydecay160, 1)
            let v_arrayidx162: Int32 = (v_call154) &+ (4)
            store(v_arrayidx162, Int32(v_call161))
            v_i_7 = 2
            block = 44
            continue
        case 44: // for.cond163
            let v_cmp164: Bool = v_i_7 < v_value21
            if v_cmp164 {
                block = 45
                continue
            }
            v_output_0 = v_call154
            block = 49
            continue
        case 45: // for.body165
            let v_loneighbor167: Int32 = (v_look) &+ (1032)
            let v_sub168: Int32 = v_i_7 &- 2
            let v_arrayidx169: Int32 = (v_loneighbor167) &+ (Int32(truncatingIfNeeded: v_sub168) &* 4)
            let v_value316: Int32 = load(v_arrayidx169, Int32.self)
            let v_hineighbor171: Int32 = (v_look) &+ (780)
            let v_sub172: Int32 = v_i_7 &- 2
            let v_arrayidx173: Int32 = (v_hineighbor171) &+ (Int32(truncatingIfNeeded: v_sub172) &* 4)
            let v_value320: Int32 = load(v_arrayidx173, Int32.self)
            let v_postlist174: Int32 = (v_value17) &+ (836)
            let v_arrayidx175: Int32 = (v_postlist174) &+ (Int32(truncatingIfNeeded: v_value316) &* 4)
            let v_value323: Int32 = load(v_arrayidx175, Int32.self)
            let v_postlist176: Int32 = (v_value17) &+ (836)
            let v_arrayidx177: Int32 = (v_postlist176) &+ (Int32(truncatingIfNeeded: v_value320) &* 4)
            let v_value326: Int32 = load(v_arrayidx177, Int32.self)
            let v_arrayidx179: Int32 = (v_call154) &+ (Int32(truncatingIfNeeded: v_value316) &* 4)
            let v_value328: Int32 = load(v_arrayidx179, Int32.self)
            let v_arrayidx181: Int32 = (v_call154) &+ (Int32(truncatingIfNeeded: v_value320) &* 4)
            let v_value330: Int32 = load(v_arrayidx181, Int32.self)
            let v_postlist182: Int32 = (v_value17) &+ (836)
            let v_arrayidx183: Int32 = (v_postlist182) &+ (Int32(truncatingIfNeeded: v_i_7) &* 4)
            let v_value333: Int32 = load(v_arrayidx183, Int32.self)
            v_call184 = watch_render_point(v_value323, v_value326, v_value328, v_value330, v_value333)
            let v_arraydecay185: Int32 = (v_fit_valueA)
            let v_arraydecay186: Int32 = (v_fit_valueB)
            v_call187 = watch_post_Y(v_arraydecay185, v_arraydecay186, v_i_7)
            let v_cmp188: Bool = v_call187 >= 0
            let v_cmp190: Bool = v_call184 != v_call187
            let v_or_cond126: Bool = v_cmp188 ? v_cmp190 : false
            if v_or_cond126 {
                block = 46
                continue
            }
            block = 47
            continue
        case 46: // if.then191
            let v_arrayidx192: Int32 = (v_call154) &+ (Int32(truncatingIfNeeded: v_i_7) &* 4)
            store(v_arrayidx192, Int32(v_call187))
            block = 48
            continue
        case 47: // if.else193
            let v_or: Int32 = v_call184 | 32768
            let v_arrayidx194: Int32 = (v_call154) &+ (Int32(truncatingIfNeeded: v_i_7) &* 4)
            store(v_arrayidx194, Int32(v_or))
            block = 48
            continue
        case 48: // for.inc196
            v_inc197 = v_i_7 &+ 1
            v_i_7 = v_inc197
            block = 44
            continue
        case 49: // if.end199
            return v_output_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_floor1_free_info(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_i, 0, 1120, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch_floor1_free_look(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_i, 0, 1312, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch_floor1_interpolate_fit(_ v_vb: Int32, _ v_look: Int32, _ v_A: Int32, _ v_B: Int32, _ v_del: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_output_0: Int32 = 0
    var v_value6: Int32 = 0
    let v_posts1: Int32 = (v_look) &+ (1284)
    v_value6 = load(v_posts1, Int32.self)
    let v_tobool: Bool = v_A != 0
    let v_tobool2: Bool = v_B != 0
    let v_or_cond: Bool = v_tobool && v_tobool2
    if v_or_cond {
        let v_mul: Int32 = 4 &* v_value6
        v_call = watch__vorbis_block_alloc(v_vb, v_mul)
        v_i_0 = 0
        loop2: while true {
            let v_cmp: Bool = v_i_0 < v_value6
            if v_cmp {
                let v_sub: Int32 = 65536 &- v_del
                let v_arrayidx: Int32 = (v_A) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value27: Int32 = load(v_arrayidx, Int32.self)
                let v_and: Int32 = v_value27 & 32767
                let v_mul3: Int32 = v_sub &* v_and
                let v_arrayidx4: Int32 = (v_B) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value31: Int32 = load(v_arrayidx4, Int32.self)
                let v_and5: Int32 = v_value31 & 32767
                let v_mul6: Int32 = v_del &* v_and5
                let v_add: Int32 = v_mul3 &+ v_mul6
                let v_add7: Int32 = v_add &+ 32768
                let v_shr: Int32 = v_add7 >> 16
                let v_arrayidx8: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                store(v_arrayidx8, Int32(v_shr))
                let v_arrayidx9: Int32 = (v_A) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value40: Int32 = load(v_arrayidx9, Int32.self)
                let v_and10: Int32 = v_value40 & 32768
                let v_tobool11: Bool = v_and10 != 0
                if v_tobool11 {
                    let v_arrayidx13: Int32 = (v_B) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value46: Int32 = load(v_arrayidx13, Int32.self)
                    let v_and14: Int32 = v_value46 & 32768
                    let v_tobool15: Bool = v_and14 != 0
                    if v_tobool15 {
                        let v_arrayidx17: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                        let v_value52: Int32 = load(v_arrayidx17, Int32.self)
                        let v_or: Int32 = v_value52 | 32768
                        store(v_arrayidx17, Int32(v_or))
                    } else {
                    }
                } else {
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop2
            } else {
                v_output_0 = v_call
                break loop2
            }
        }
    } else {
        v_output_0 = 0
    }
    return v_output_0
}

func watch_floor1_inverse1(_ v_vb: Int32, _ v_in: Int32) -> Int32 {
    var v_add41: Int32 = 0
    var v_call19: Int32 = 0
    var v_call2: Int32 = 0
    var v_call66: Int32 = 0
    var v_cval_0: Int32 = 0
    var v_cval_1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc111: Int32 = 0
    var v_inc43: Int32 = 0
    var v_j_0: Int32 = 0
    var v_k_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shl: Int32 = 0
    var v_shl70: Int32 = 0
    var v_shr: Int32 = 0
    var v_sub68: Int32 = 0
    var v_val_0: Int32 = 0
    var v_val_1: Int32 = 0
    var v_val_2: Int32 = 0
    var v_value11: Int32 = 0
    var v_value159: Int32 = 0
    var v_value3: Int32 = 0
    var v_value57: Int32 = 0
    var v_value60: Int32 = 0
    var v_value63: Int32 = 0
    var v_value94: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vi: Int32 = (v_in) &+ (1296)
            v_value3 = load(v_vi, Int32.self)
            let v_vd: Int32 = (v_vb) &+ (64)
            let v_value5: Int32 = load(v_vd, Int32.self)
            let v_vi1: Int32 = (v_value5) &+ (4)
            let v_value7: Int32 = load(v_vi1, Int32.self)
            let v_codec_setup: Int32 = (v_value7) &+ (28)
            let v_value9: Int32 = load(v_codec_setup, Int32.self)
            let v_fullbooks: Int32 = (v_value9) &+ (2848)
            v_value11 = load(v_fullbooks, Int32.self)
            let v_opb: Int32 = (v_vb) &+ (4)
            let v_call: Int32 = watch_oggpack_read(v_opb, 1)
            let v_cmp: Bool = v_call == 1
            if v_cmp {
                block = 1
                continue
            }
            v_retval_0 = 0
            block = 20
            continue
        case 1: // if.then
            let v_posts: Int32 = (v_in) &+ (1284)
            let v_value21: Int32 = load(v_posts, Int32.self)
            let v_mul: Int32 = v_value21 &* 4
            v_call2 = watch__vorbis_block_alloc(v_vb, v_mul)
            let v_opb3: Int32 = (v_vb) &+ (4)
            let v_quant_q: Int32 = (v_in) &+ (1292)
            let v_value27: Int32 = load(v_quant_q, Int32.self)
            let v_sub: Int32 = v_value27 &- 1
            let v_call4: Int32 = watch_ov_ilog(v_sub)
            let v_call5: Int32 = watch_oggpack_read(v_opb3, v_call4)
            let v_arrayidx: Int32 = (v_call2)
            store(v_arrayidx, Int32(v_call5))
            let v_opb6: Int32 = (v_vb) &+ (4)
            let v_quant_q7: Int32 = (v_in) &+ (1292)
            let v_value36: Int32 = load(v_quant_q7, Int32.self)
            let v_sub8: Int32 = v_value36 &- 1
            let v_call9: Int32 = watch_ov_ilog(v_sub8)
            let v_call10: Int32 = watch_oggpack_read(v_opb6, v_call9)
            let v_arrayidx11: Int32 = (v_call2) &+ (4)
            store(v_arrayidx11, Int32(v_call10))
            (v_j_0, v_i_0) = (2, 0)
            block = 2
            continue
        case 2: // for.cond
            let v_partitions: Int32 = (v_value3)
            let v_value50: Int32 = load(v_partitions, Int32.self)
            let v_cmp12: Bool = v_i_0 < v_value50
            if v_cmp12 {
                block = 3
                continue
            }
            v_i_1 = 2
            block = 12
            continue
        case 3: // for.body
            let v_partitionclass: Int32 = (v_value3) &+ (4)
            let v_arrayidx13: Int32 = (v_partitionclass) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value57 = load(v_arrayidx13, Int32.self)
            let v_class_dim: Int32 = (v_value3) &+ (128)
            let v_arrayidx14: Int32 = (v_class_dim) &+ (Int32(truncatingIfNeeded: v_value57) &* 4)
            v_value60 = load(v_arrayidx14, Int32.self)
            let v_class_subs: Int32 = (v_value3) &+ (192)
            let v_arrayidx15: Int32 = (v_class_subs) &+ (Int32(truncatingIfNeeded: v_value57) &* 4)
            v_value63 = load(v_arrayidx15, Int32.self)
            v_shl = 1 << v_value63
            let v_tobool: Bool = v_value63 != 0
            if v_tobool {
                block = 4
                continue
            }
            v_cval_0 = 0
            block = 5
            continue
        case 4: // if.then16
            let v_class_book: Int32 = (v_value3) &+ (256)
            let v_arrayidx17: Int32 = (v_class_book) &+ (Int32(truncatingIfNeeded: v_value57) &* 4)
            let v_value71: Int32 = load(v_arrayidx17, Int32.self)
            let v_add_ptr: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_value71) &* 56)
            let v_opb18: Int32 = (v_vb) &+ (4)
            v_call19 = watch_vorbis_book_decode(v_add_ptr, v_opb18)
            let v_cmp20: Bool = v_call19 == -1
            if v_cmp20 {
                v_retval_0 = 0
                block = 20
                continue
            }
            v_cval_0 = v_call19
            block = 5
            continue
        case 5: // if.end22
            (v_cval_1, v_k_0) = (v_cval_0, 0)
            block = 6
            continue
        case 6: // for.cond23
            let v_cmp24: Bool = v_k_0 < v_value60
            if v_cmp24 {
                block = 7
                continue
            }
            block = 11
            continue
        case 7: // for.body25
            let v_class_subbook: Int32 = (v_value3) &+ (320)
            let v_arrayidx26: Int32 = (v_class_subbook) &+ (Int32(truncatingIfNeeded: v_value57) &* 32)
            let v_sub27: Int32 = v_shl &- 1
            let v_and: Int32 = v_cval_1 & v_sub27
            let v_arrayidx28: Int32 = (v_arrayidx26) &+ (Int32(truncatingIfNeeded: v_and) &* 4)
            v_value94 = load(v_arrayidx28, Int32.self)
            v_shr = v_cval_1 >> v_value63
            let v_cmp29: Bool = v_value94 >= 0
            if v_cmp29 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // if.then30
            let v_add_ptr31: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_value94) &* 56)
            let v_opb32: Int32 = (v_vb) &+ (4)
            let v_call33: Int32 = watch_vorbis_book_decode(v_add_ptr31, v_opb32)
            let v_add: Int32 = v_j_0 &+ v_k_0
            let v_arrayidx34: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
            store(v_arrayidx34, Int32(v_call33))
            let v_cmp35: Bool = v_call33 == -1
            if v_cmp35 {
                v_retval_0 = 0
                block = 20
                continue
            }
            block = 10
            continue
        case 9: // if.else
            let v_add38: Int32 = v_j_0 &+ v_k_0
            let v_arrayidx39: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_add38) &* 4)
            store(v_arrayidx39, Int32(0))
            block = 10
            continue
        case 10: // for.inc
            v_inc = v_k_0 &+ 1
            (v_cval_1, v_k_0) = (v_shr, v_inc)
            block = 6
            continue
        case 11: // for.end
            v_add41 = v_j_0 &+ v_value60
            v_inc43 = v_i_0 &+ 1
            (v_j_0, v_i_0) = (v_add41, v_inc43)
            block = 2
            continue
        case 12: // for.cond45
            let v_posts46: Int32 = (v_in) &+ (1284)
            let v_value117: Int32 = load(v_posts46, Int32.self)
            let v_cmp47: Bool = v_i_1 < v_value117
            if v_cmp47 {
                block = 13
                continue
            }
            v_retval_0 = v_call2
            block = 20
            continue
        case 13: // for.body48
            let v_postlist: Int32 = (v_value3) &+ (836)
            let v_loneighbor: Int32 = (v_in) &+ (1032)
            let v_sub49: Int32 = v_i_1 &- 2
            let v_arrayidx50: Int32 = (v_loneighbor) &+ (Int32(truncatingIfNeeded: v_sub49) &* 4)
            let v_value125: Int32 = load(v_arrayidx50, Int32.self)
            let v_arrayidx51: Int32 = (v_postlist) &+ (Int32(truncatingIfNeeded: v_value125) &* 4)
            let v_value127: Int32 = load(v_arrayidx51, Int32.self)
            let v_postlist52: Int32 = (v_value3) &+ (836)
            let v_hineighbor: Int32 = (v_in) &+ (780)
            let v_sub53: Int32 = v_i_1 &- 2
            let v_arrayidx54: Int32 = (v_hineighbor) &+ (Int32(truncatingIfNeeded: v_sub53) &* 4)
            let v_value132: Int32 = load(v_arrayidx54, Int32.self)
            let v_arrayidx55: Int32 = (v_postlist52) &+ (Int32(truncatingIfNeeded: v_value132) &* 4)
            let v_value134: Int32 = load(v_arrayidx55, Int32.self)
            let v_loneighbor56: Int32 = (v_in) &+ (1032)
            let v_sub57: Int32 = v_i_1 &- 2
            let v_arrayidx58: Int32 = (v_loneighbor56) &+ (Int32(truncatingIfNeeded: v_sub57) &* 4)
            let v_value138: Int32 = load(v_arrayidx58, Int32.self)
            let v_arrayidx59: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_value138) &* 4)
            let v_value140: Int32 = load(v_arrayidx59, Int32.self)
            let v_hineighbor60: Int32 = (v_in) &+ (780)
            let v_sub61: Int32 = v_i_1 &- 2
            let v_arrayidx62: Int32 = (v_hineighbor60) &+ (Int32(truncatingIfNeeded: v_sub61) &* 4)
            let v_value144: Int32 = load(v_arrayidx62, Int32.self)
            let v_arrayidx63: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_value144) &* 4)
            let v_value146: Int32 = load(v_arrayidx63, Int32.self)
            let v_postlist64: Int32 = (v_value3) &+ (836)
            let v_arrayidx65: Int32 = (v_postlist64) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value149: Int32 = load(v_arrayidx65, Int32.self)
            v_call66 = watch_render_point(v_value127, v_value134, v_value140, v_value146, v_value149)
            let v_quant_q67: Int32 = (v_in) &+ (1292)
            let v_value153: Int32 = load(v_quant_q67, Int32.self)
            v_sub68 = v_value153 &- v_call66
            let v_cmp69: Bool = v_sub68 < v_call66
            let v_sub68_call66: Int32 = v_cmp69 ? v_sub68 : v_call66
            v_shl70 = v_sub68_call66 << 1
            let v_arrayidx71: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            v_value159 = load(v_arrayidx71, Int32.self)
            let v_tobool72: Bool = v_value159 != 0
            if v_tobool72 {
                block = 14
                continue
            }
            block = 18
            continue
        case 14: // if.then73
            let v_cmp74: Bool = v_value159 >= v_shl70
            if v_cmp74 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then75
            let v_cmp76: Bool = v_sub68 > v_call66
            let v_sub78: Int32 = v_value159 &- v_call66
            let v_sub80: Int32 = v_value159 &- v_sub68
            let v_sub81: Int32 = -1 &- v_sub80
            v_val_0 = v_cmp76 ? v_sub78 : v_sub81
            v_val_2 = v_val_0
            block = 17
            continue
        case 16: // if.else83
            let v_and84: Int32 = v_value159 & 1
            let v_tobool85: Bool = v_and84 != 0
            let v_add87: Int32 = v_value159 &+ 1
            let v_shr88: Int32 = v_add87 >> 1
            let v_sub89: Int32 = 0 &- v_shr88
            let v_shr91: Int32 = v_value159 >> 1
            v_val_1 = v_tobool85 ? v_sub89 : v_shr91
            v_val_2 = v_val_1
            block = 17
            continue
        case 17: // if.end93
            let v_add94: Int32 = v_val_2 &+ v_call66
            let v_and95: Int32 = v_add94 & 32767
            let v_arrayidx96: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx96, Int32(v_and95))
            let v_loneighbor97: Int32 = (v_in) &+ (1032)
            let v_sub98: Int32 = v_i_1 &- 2
            let v_arrayidx99: Int32 = (v_loneighbor97) &+ (Int32(truncatingIfNeeded: v_sub98) &* 4)
            let v_value191: Int32 = load(v_arrayidx99, Int32.self)
            let v_arrayidx100: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_value191) &* 4)
            let v_value193: Int32 = load(v_arrayidx100, Int32.self)
            let v_and101: Int32 = v_value193 & 32767
            store(v_arrayidx100, Int32(v_and101))
            let v_hineighbor102: Int32 = (v_in) &+ (780)
            let v_sub103: Int32 = v_i_1 &- 2
            let v_arrayidx104: Int32 = (v_hineighbor102) &+ (Int32(truncatingIfNeeded: v_sub103) &* 4)
            let v_value199: Int32 = load(v_arrayidx104, Int32.self)
            let v_arrayidx105: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_value199) &* 4)
            let v_value201: Int32 = load(v_arrayidx105, Int32.self)
            let v_and106: Int32 = v_value201 & 32767
            store(v_arrayidx105, Int32(v_and106))
            block = 19
            continue
        case 18: // if.else107
            let v_or: Int32 = v_call66 | 32768
            let v_arrayidx108: Int32 = (v_call2) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx108, Int32(v_or))
            block = 19
            continue
        case 19: // for.inc110
            v_inc111 = v_i_1 &+ 1
            v_i_1 = v_inc111
            block = 12
            continue
        case 20: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_floor1_inverse2(_ v_vb: Int32, _ v_in: Int32, _ v_memo: Int32, _ v_out: Int32) -> Int32 {
    var v_and: Int32 = 0
    var v_cond26: Int32 = 0
    var v_cond7: Int32 = 0
    var v_div: Int32 = 0
    var v_hx_0: Int32 = 0
    var v_hx_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc34: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_lx_0: Int32 = 0
    var v_lx_1: Int32 = 0
    var v_ly_0: Int32 = 0
    var v_ly_1: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value5: Int32 = 0
    var v_value51: Int32 = 0
    var v_value62: Int32 = 0
    let v_vi: Int32 = (v_in) &+ (1296)
    v_value5 = load(v_vi, Int32.self)
    let v_vd: Int32 = (v_vb) &+ (64)
    let v_value7: Int32 = load(v_vd, Int32.self)
    let v_vi1: Int32 = (v_value7) &+ (4)
    let v_value9: Int32 = load(v_vi1, Int32.self)
    let v_codec_setup: Int32 = (v_value9) &+ (28)
    let v_value11: Int32 = load(v_codec_setup, Int32.self)
    let v_blocksizes: Int32 = (v_value11)
    let v_W: Int32 = (v_vb) &+ (28)
    let v_value14: Int32 = load(v_W, Int32.self)
    let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value14) &* 4)
    let v_value16: Int32 = load(v_arrayidx, Int32.self)
    v_div = v_value16 / 2
    let v_tobool: Bool = v_memo != 0
    if v_tobool {
        let v_arrayidx2: Int32 = (v_memo)
        let v_value24: Int32 = load(v_arrayidx2, Int32.self)
        let v_mult: Int32 = (v_value5) &+ (832)
        let v_value26: Int32 = load(v_mult, Int32.self)
        let v_mul: Int32 = v_value24 &* v_value26
        let v_cmp: Bool = v_mul < 0
        let v_cmp3: Bool = v_mul > 255
        let v__mul: Int32 = v_cmp3 ? 255 : v_mul
        v_cond7 = v_cmp ? 0 : v__mul
        (v_j_0, v_hx_0, v_lx_0, v_ly_0) = (1, 0, 0, v_cond7)
        loop2: while true {
            let v_posts: Int32 = (v_in) &+ (1284)
            let v_value44: Int32 = load(v_posts, Int32.self)
            let v_cmp8: Bool = v_j_0 < v_value44
            if v_cmp8 {
                let v_forward_index: Int32 = (v_in) &+ (260)
                let v_arrayidx9: Int32 = (v_forward_index) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                v_value51 = load(v_arrayidx9, Int32.self)
                let v_arrayidx10: Int32 = (v_memo) &+ (Int32(truncatingIfNeeded: v_value51) &* 4)
                let v_value53: Int32 = load(v_arrayidx10, Int32.self)
                v_and = v_value53 & 32767
                let v_arrayidx11: Int32 = (v_memo) &+ (Int32(truncatingIfNeeded: v_value51) &* 4)
                let v_value56: Int32 = load(v_arrayidx11, Int32.self)
                let v_cmp12: Bool = v_and == v_value56
                if v_cmp12 {
                    let v_postlist: Int32 = (v_value5) &+ (836)
                    let v_arrayidx14: Int32 = (v_postlist) &+ (Int32(truncatingIfNeeded: v_value51) &* 4)
                    v_value62 = load(v_arrayidx14, Int32.self)
                    let v_mult15: Int32 = (v_value5) &+ (832)
                    let v_value64: Int32 = load(v_mult15, Int32.self)
                    let v_mul16: Int32 = v_and &* v_value64
                    let v_cmp17: Bool = v_mul16 < 0
                    let v_cmp20: Bool = v_mul16 > 255
                    let v__mul16: Int32 = v_cmp20 ? 255 : v_mul16
                    v_cond26 = v_cmp17 ? 0 : v__mul16
                    watch_render_line(v_div, v_lx_0, v_value62, v_ly_0, v_cond26, v_out)
                    (v_hx_1, v_lx_1, v_ly_1) = (v_value62, v_value62, v_cond26)
                } else {
                    (v_hx_1, v_lx_1, v_ly_1) = (v_hx_0, v_lx_0, v_ly_0)
                }
                v_inc = v_j_0 &+ 1
                (v_j_0, v_hx_0, v_lx_0, v_ly_0) = (v_inc, v_hx_1, v_lx_1, v_ly_1)
                continue loop2
            } else {
                v_j_1 = v_hx_0
                break loop2
            }
        }
        loop6: while true {
            let v_cmp28: Bool = v_j_1 < v_div
            if v_cmp28 {
                let v_arrayidx30: Int32 = (watchTableBase + 0) &+ (Int32(truncatingIfNeeded: v_ly_0) &* 4)
                let v_value81: Float = load(v_arrayidx30, Float.self)
                let v_arrayidx31: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                let v_value83: Float = load(v_arrayidx31, Float.self)
                let v_mul32: Float = v_value83 * v_value81
                store(v_arrayidx31, Float(v_mul32))
                v_inc34 = v_j_1 &+ 1
                v_j_1 = v_inc34
                continue loop6
            } else {
                v_retval_0 = 1
                break loop6
            }
        }
    } else {
        let v_mul37: Int32 = 4 &* v_div
        watch_llvm_memset_p0_i32(v_out, 0, v_mul37, false)
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_floor1_look(_ v_vd: Int32, _ v_in: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_add4: Int32 = 0
    var v_call: Int32 = 0
    var v_hi_0: Int32 = 0
    var v_hi_1: Int32 = 0
    var v_hx_0: Int32 = 0
    var v_hx_1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc11: Int32 = 0
    var v_inc22: Int32 = 0
    var v_inc31: Int32 = 0
    var v_inc42: Int32 = 0
    var v_inc71: Int32 = 0
    var v_inc76: Int32 = 0
    var v_j_0: Int32 = 0
    var v_lo_0: Int32 = 0
    var v_lo_1: Int32 = 0
    var v_lx_0: Int32 = 0
    var v_lx_1: Int32 = 0
    var v_n_0: Int32 = 0
    var v_sortpointer: Int32 = 0
    var v_value133: Int32 = 0
    var v_value137: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_sortpointer = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
    v_call = watch_calloc(1, 1312)
    let v_vi: Int32 = (v_call) &+ (1296)
    store(v_vi, Int32(v_in))
    let v_postlist: Int32 = (v_in) &+ (836)
    let v_arrayidx: Int32 = (v_postlist) &+ (4)
    let v_value9: Int32 = load(v_arrayidx, Int32.self)
    let v_n1: Int32 = (v_call) &+ (1288)
    store(v_n1, Int32(v_value9))
    (v_n_0, v_i_0) = (0, 0)
    loop1: while true {
        let v_partitions: Int32 = (v_in)
        let v_value21: Int32 = load(v_partitions, Int32.self)
        let v_cmp: Bool = v_i_0 < v_value21
        if v_cmp {
            let v_class_dim: Int32 = (v_in) &+ (128)
            let v_partitionclass: Int32 = (v_in) &+ (4)
            let v_arrayidx2: Int32 = (v_partitionclass) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value28: Int32 = load(v_arrayidx2, Int32.self)
            let v_arrayidx3: Int32 = (v_class_dim) &+ (Int32(truncatingIfNeeded: v_value28) &* 4)
            let v_value30: Int32 = load(v_arrayidx3, Int32.self)
            v_add = v_n_0 &+ v_value30
            v_inc = v_i_0 &+ 1
            (v_n_0, v_i_0) = (v_add, v_inc)
            continue loop1
        } else {
            break loop1
        }
    }
    v_add4 = v_n_0 &+ 2
    let v_posts: Int32 = (v_call) &+ (1284)
    store(v_posts, Int32(v_add4))
    v_i_1 = 0
    loop4: while true {
        let v_cmp6: Bool = v_i_1 < v_add4
        if v_cmp6 {
            let v_postlist8: Int32 = (v_in) &+ (836)
            let v_arraydecay: Int32 = (v_postlist8)
            let v_add_ptr: Int32 = (v_arraydecay) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_arrayidx9: Int32 = (v_sortpointer) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx9, Int32(v_add_ptr))
            v_inc11 = v_i_1 &+ 1
            v_i_1 = v_inc11
            continue loop4
        } else {
            break loop4
        }
    }
    let v_arraydecay13: Int32 = (v_sortpointer)
    watch_qsort(v_arraydecay13, v_add4, 4, Int32(truncatingIfNeeded: unsafeBitCast(watch_icomp as @convention(c) (Int32, Int32) -> Int32, to: Int.self)))
    v_i_2 = 0
    loop7: while true {
        let v_cmp15: Bool = v_i_2 < v_add4
        if v_cmp15 {
            let v_arrayidx17: Int32 = (v_sortpointer) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value62: Int32 = load(v_arrayidx17, Int32.self)
            let v_postlist18: Int32 = (v_in) &+ (836)
            let v_arraydecay19: Int32 = (v_postlist18)
            let v_sub_ptr_lhs_cast: Int32 = Int32(truncatingIfNeeded: v_value62)
            let v_sub_ptr_rhs_cast: Int32 = Int32(truncatingIfNeeded: v_arraydecay19)
            let v_sub_ptr_sub: Int32 = v_sub_ptr_lhs_cast &- v_sub_ptr_rhs_cast
            let v_sub_ptr_div: Int32 = v_sub_ptr_sub / 4
            let v_forward_index: Int32 = (v_call) &+ (260)
            let v_arrayidx20: Int32 = (v_forward_index) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx20, Int32(v_sub_ptr_div))
            v_inc22 = v_i_2 &+ 1
            v_i_2 = v_inc22
            continue loop7
        } else {
            v_i_3 = 0
            break loop7
        }
    }
    loop9: while true {
        let v_cmp25: Bool = v_i_3 < v_add4
        if v_cmp25 {
            let v_reverse_index: Int32 = (v_call) &+ (520)
            let v_forward_index27: Int32 = (v_call) &+ (260)
            let v_arrayidx28: Int32 = (v_forward_index27) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value82: Int32 = load(v_arrayidx28, Int32.self)
            let v_arrayidx29: Int32 = (v_reverse_index) &+ (Int32(truncatingIfNeeded: v_value82) &* 4)
            store(v_arrayidx29, Int32(v_i_3))
            v_inc31 = v_i_3 &+ 1
            v_i_3 = v_inc31
            continue loop9
        } else {
            v_i_4 = 0
            break loop9
        }
    }
    loop11: while true {
        let v_cmp34: Bool = v_i_4 < v_add4
        if v_cmp34 {
            let v_postlist36: Int32 = (v_in) &+ (836)
            let v_forward_index37: Int32 = (v_call) &+ (260)
            let v_arrayidx38: Int32 = (v_forward_index37) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value95: Int32 = load(v_arrayidx38, Int32.self)
            let v_arrayidx39: Int32 = (v_postlist36) &+ (Int32(truncatingIfNeeded: v_value95) &* 4)
            let v_value97: Int32 = load(v_arrayidx39, Int32.self)
            let v_sorted_index: Int32 = (v_call)
            let v_arrayidx40: Int32 = (v_sorted_index) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx40, Int32(v_value97))
            v_inc42 = v_i_4 &+ 1
            v_i_4 = v_inc42
            continue loop11
        } else {
            break loop11
        }
    }
    let v_mult: Int32 = (v_in) &+ (832)
    let v_value103: Int32 = load(v_mult, Int32.self)
    switch v_value103 {
    case 1:
        let v_quant_q: Int32 = (v_call) &+ (1292)
        store(v_quant_q, Int32(256))
    case 2:
        let v_quant_q45: Int32 = (v_call) &+ (1292)
        store(v_quant_q45, Int32(128))
    case 3:
        let v_quant_q47: Int32 = (v_call) &+ (1292)
        store(v_quant_q47, Int32(86))
    case 4:
        let v_quant_q49: Int32 = (v_call) &+ (1292)
        store(v_quant_q49, Int32(64))
    default:
        break
    }
    v_i_5 = 0
    loop19: while true {
        let v_sub: Int32 = v_add4 &- 2
        let v_cmp51: Bool = v_i_5 < v_sub
        if v_cmp51 {
            let v_n53: Int32 = (v_call) &+ (1288)
            v_value133 = load(v_n53, Int32.self)
            let v_postlist54: Int32 = (v_in) &+ (836)
            let v_add55: Int32 = v_i_5 &+ 2
            let v_arrayidx56: Int32 = (v_postlist54) &+ (Int32(truncatingIfNeeded: v_add55) &* 4)
            v_value137 = load(v_arrayidx56, Int32.self)
            (v_lo_0, v_hi_0, v_lx_0, v_hx_0, v_j_0) = (0, 1, 0, v_value133, 0)
            loop21: while true {
                let v_add58: Int32 = v_i_5 &+ 2
                let v_cmp59: Bool = v_j_0 < v_add58
                if v_cmp59 {
                    let v_postlist61: Int32 = (v_in) &+ (836)
                    let v_arrayidx62: Int32 = (v_postlist61) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value156: Int32 = load(v_arrayidx62, Int32.self)
                    let v_cmp63: Bool = v_value156 > v_lx_0
                    let v_cmp64: Bool = v_value156 < v_value137
                    let v_or_cond: Bool = v_cmp63 ? v_cmp64 : false
                    v_lo_1 = v_or_cond ? v_j_0 : v_lo_0
                    v_lx_1 = v_or_cond ? v_value156 : v_lx_0
                    let v_cmp65: Bool = v_value156 < v_hx_0
                    let v_cmp67: Bool = v_value156 > v_value137
                    let v_or_cond68: Bool = v_cmp65 ? v_cmp67 : false
                    v_hi_1 = v_or_cond68 ? v_j_0 : v_hi_0
                    v_hx_1 = v_or_cond68 ? v_value156 : v_hx_0
                    v_inc71 = v_j_0 &+ 1
                    (v_lo_0, v_hi_0, v_lx_0, v_hx_0, v_j_0) = (v_lo_1, v_hi_1, v_lx_1, v_hx_1, v_inc71)
                    continue loop21
                } else {
                    break loop21
                }
            }
            let v_loneighbor: Int32 = (v_call) &+ (1032)
            let v_arrayidx73: Int32 = (v_loneighbor) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            store(v_arrayidx73, Int32(v_lo_0))
            let v_hineighbor: Int32 = (v_call) &+ (780)
            let v_arrayidx74: Int32 = (v_hineighbor) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            store(v_arrayidx74, Int32(v_hi_0))
            v_inc76 = v_i_5 &+ 1
            v_i_5 = v_inc76
            continue loop19
        } else {
            break loop19
        }
    }
    return v_call
}

func watch_floor1_pack(_ v_i: Int32, _ v_opb: Int32) -> Void {
    var v_add44: Int32 = 0
    var v_call35: Int32 = 0
    var v_count_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc27: Int32 = 0
    var v_inc30: Int32 = 0
    var v_inc52: Int32 = 0
    var v_inc55: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_maxclass_0: Int32 = 0
    var v_maxclass_1: Int32 = 0
    var v_value35: Int32 = 0
    var v_value4: Int32 = 0
    let v_postlist: Int32 = (v_i) &+ (836)
    let v_arrayidx: Int32 = (v_postlist) &+ (4)
    v_value4 = load(v_arrayidx, Int32.self)
    let v_partitions: Int32 = (v_i)
    let v_value6: Int32 = load(v_partitions, Int32.self)
    watch_oggpack_write(v_opb, v_value6, 5)
    (v_j_0, v_maxclass_0) = (0, -1)
    loop1: while true {
        let v_partitions1: Int32 = (v_i)
        let v_value18: Int32 = load(v_partitions1, Int32.self)
        let v_cmp: Bool = v_j_0 < v_value18
        if v_cmp {
            let v_partitionclass: Int32 = (v_i) &+ (4)
            let v_arrayidx2: Int32 = (v_partitionclass) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value25: Int32 = load(v_arrayidx2, Int32.self)
            watch_oggpack_write(v_opb, v_value25, 4)
            let v_partitionclass3: Int32 = (v_i) &+ (4)
            let v_arrayidx4: Int32 = (v_partitionclass3) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value29: Int32 = load(v_arrayidx4, Int32.self)
            let v_cmp5: Bool = v_maxclass_0 < v_value29
            if v_cmp5 {
                let v_partitionclass6: Int32 = (v_i) &+ (4)
                let v_arrayidx7: Int32 = (v_partitionclass6) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                v_value35 = load(v_arrayidx7, Int32.self)
                v_maxclass_1 = v_value35
            } else {
                v_maxclass_1 = v_maxclass_0
            }
            v_inc = v_j_0 &+ 1
            (v_j_0, v_maxclass_0) = (v_inc, v_maxclass_1)
            continue loop1
        } else {
            v_j_1 = 0
            break loop1
        }
    }
    loop5: while true {
        let v_add: Int32 = v_maxclass_0 &+ 1
        let v_cmp9: Bool = v_j_1 < v_add
        if v_cmp9 {
            let v_class_dim: Int32 = (v_i) &+ (128)
            let v_arrayidx11: Int32 = (v_class_dim) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value48: Int32 = load(v_arrayidx11, Int32.self)
            let v_sub: Int32 = v_value48 &- 1
            watch_oggpack_write(v_opb, v_sub, 3)
            let v_class_subs: Int32 = (v_i) &+ (192)
            let v_arrayidx12: Int32 = (v_class_subs) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value53: Int32 = load(v_arrayidx12, Int32.self)
            watch_oggpack_write(v_opb, v_value53, 2)
            let v_class_subs13: Int32 = (v_i) &+ (192)
            let v_arrayidx14: Int32 = (v_class_subs13) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value57: Int32 = load(v_arrayidx14, Int32.self)
            let v_tobool: Bool = v_value57 != 0
            if v_tobool {
                let v_class_book: Int32 = (v_i) &+ (256)
                let v_arrayidx16: Int32 = (v_class_book) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                let v_value64: Int32 = load(v_arrayidx16, Int32.self)
                watch_oggpack_write(v_opb, v_value64, 8)
            } else {
            }
            v_k_0 = 0
            loop9: while true {
                let v_class_subs19: Int32 = (v_i) &+ (192)
                let v_arrayidx20: Int32 = (v_class_subs19) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                let v_value74: Int32 = load(v_arrayidx20, Int32.self)
                let v_shl: Int32 = 1 << v_value74
                let v_cmp21: Bool = v_k_0 < v_shl
                if v_cmp21 {
                    let v_class_subbook: Int32 = (v_i) &+ (320)
                    let v_arrayidx23: Int32 = (v_class_subbook) &+ (Int32(truncatingIfNeeded: v_j_1) &* 32)
                    let v_arrayidx24: Int32 = (v_arrayidx23) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                    let v_value81: Int32 = load(v_arrayidx24, Int32.self)
                    let v_add25: Int32 = v_value81 &+ 1
                    watch_oggpack_write(v_opb, v_add25, 8)
                    v_inc27 = v_k_0 &+ 1
                    v_k_0 = v_inc27
                    continue loop9
                } else {
                    break loop9
                }
            }
            v_inc30 = v_j_1 &+ 1
            v_j_1 = v_inc30
            continue loop5
        } else {
            break loop5
        }
    }
    let v_mult: Int32 = (v_i) &+ (832)
    let v_value87: Int32 = load(v_mult, Int32.self)
    let v_sub32: Int32 = v_value87 &- 1
    watch_oggpack_write(v_opb, v_sub32, 2)
    let v_sub33: Int32 = v_value4 &- 1
    let v_call: Int32 = watch_ov_ilog(v_sub33)
    watch_oggpack_write(v_opb, v_call, 4)
    let v_sub34: Int32 = v_value4 &- 1
    v_call35 = watch_ov_ilog(v_sub34)
    (v_count_0, v_k_1, v_j_2) = (0, 0, 0)
    loop13: while true {
        let v_partitions37: Int32 = (v_i)
        let v_value106: Int32 = load(v_partitions37, Int32.self)
        let v_cmp38: Bool = v_j_2 < v_value106
        if v_cmp38 {
            let v_class_dim40: Int32 = (v_i) &+ (128)
            let v_partitionclass41: Int32 = (v_i) &+ (4)
            let v_arrayidx42: Int32 = (v_partitionclass41) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value114: Int32 = load(v_arrayidx42, Int32.self)
            let v_arrayidx43: Int32 = (v_class_dim40) &+ (Int32(truncatingIfNeeded: v_value114) &* 4)
            let v_value116: Int32 = load(v_arrayidx43, Int32.self)
            v_add44 = v_count_0 &+ v_value116
            v_k_2 = v_k_1
            loop15: while true {
                let v_cmp46: Bool = v_k_2 < v_add44
                if v_cmp46 {
                    let v_postlist48: Int32 = (v_i) &+ (836)
                    let v_add49: Int32 = v_k_2 &+ 2
                    let v_arrayidx50: Int32 = (v_postlist48) &+ (Int32(truncatingIfNeeded: v_add49) &* 4)
                    let v_value126: Int32 = load(v_arrayidx50, Int32.self)
                    watch_oggpack_write(v_opb, v_value126, v_call35)
                    v_inc52 = v_k_2 &+ 1
                    v_k_2 = v_inc52
                    continue loop15
                } else {
                    break loop15
                }
            }
            v_inc55 = v_j_2 &+ 1
            (v_count_0, v_k_1, v_j_2) = (v_add44, v_k_2, v_inc55)
            continue loop13
        } else {
            break loop13
        }
    }
    return
}

func watch_floor1_unpack(_ v_vi: Int32, _ v_opb: Int32) -> Int32 {
    var v_add81: Int32 = 0
    var v_call: Int32 = 0
    var v_call69: Int32 = 0
    var v_count_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc101: Int32 = 0
    var v_inc115: Int32 = 0
    var v_inc130: Int32 = 0
    var v_inc62: Int32 = 0
    var v_inc65: Int32 = 0
    var v_inc98: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_j_3: Int32 = 0
    var v_j_4: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_maxclass_0: Int32 = 0
    var v_maxclass_1: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_sortpointer: Int32 = 0
    var v_value4: Int32 = 0
    var v_value44: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_sortpointer = Int32(truncatingIfNeeded: stack.allocate(260 * Int(1)))
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value4 = load(v_codec_setup, Int32.self)
            v_call = watch_calloc(1, 1120)
            let v_call1: Int32 = watch_oggpack_read(v_opb, 5)
            let v_partitions: Int32 = (v_call)
            store(v_partitions, Int32(v_call1))
            (v_maxclass_0, v_j_0) = (-1, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_partitions2: Int32 = (v_call)
            let v_value20: Int32 = load(v_partitions2, Int32.self)
            let v_cmp: Bool = v_j_0 < v_value20
            if v_cmp {
                block = 2
                continue
            }
            v_j_1 = 0
            block = 6
            continue
        case 2: // for.body
            let v_call3: Int32 = watch_oggpack_read(v_opb, 4)
            let v_partitionclass: Int32 = (v_call) &+ (4)
            let v_arrayidx: Int32 = (v_partitionclass) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx, Int32(v_call3))
            let v_partitionclass4: Int32 = (v_call) &+ (4)
            let v_arrayidx5: Int32 = (v_partitionclass4) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value31: Int32 = load(v_arrayidx5, Int32.self)
            let v_cmp6: Bool = v_value31 < 0
            if v_cmp6 {
                block = 31
                continue
            }
            block = 3
            continue
        case 3: // if.end
            let v_partitionclass7: Int32 = (v_call) &+ (4)
            let v_arrayidx8: Int32 = (v_partitionclass7) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value38: Int32 = load(v_arrayidx8, Int32.self)
            let v_cmp9: Bool = v_maxclass_0 < v_value38
            if v_cmp9 {
                block = 4
                continue
            }
            v_maxclass_1 = v_maxclass_0
            block = 5
            continue
        case 4: // if.then10
            let v_partitionclass11: Int32 = (v_call) &+ (4)
            let v_arrayidx12: Int32 = (v_partitionclass11) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            v_value44 = load(v_arrayidx12, Int32.self)
            v_maxclass_1 = v_value44
            block = 5
            continue
        case 5: // for.inc
            v_inc = v_j_0 &+ 1
            (v_maxclass_0, v_j_0) = (v_maxclass_1, v_inc)
            block = 1
            continue
        case 6: // for.cond14
            let v_add: Int32 = v_maxclass_0 &+ 1
            let v_cmp15: Bool = v_j_1 < v_add
            if v_cmp15 {
                block = 7
                continue
            }
            block = 17
            continue
        case 7: // for.body16
            let v_call17: Int32 = watch_oggpack_read(v_opb, 3)
            let v_add18: Int32 = v_call17 &+ 1
            let v_class_dim: Int32 = (v_call) &+ (128)
            let v_arrayidx19: Int32 = (v_class_dim) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx19, Int32(v_add18))
            let v_call20: Int32 = watch_oggpack_read(v_opb, 2)
            let v_class_subs: Int32 = (v_call) &+ (192)
            let v_arrayidx21: Int32 = (v_class_subs) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx21, Int32(v_call20))
            let v_class_subs22: Int32 = (v_call) &+ (192)
            let v_arrayidx23: Int32 = (v_class_subs22) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value66: Int32 = load(v_arrayidx23, Int32.self)
            let v_cmp24: Bool = v_value66 < 0
            if v_cmp24 {
                block = 31
                continue
            }
            block = 8
            continue
        case 8: // if.end26
            let v_class_subs27: Int32 = (v_call) &+ (192)
            let v_arrayidx28: Int32 = (v_class_subs27) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value72: Int32 = load(v_arrayidx28, Int32.self)
            let v_tobool: Bool = v_value72 != 0
            if v_tobool {
                block = 9
                continue
            }
            block = 10
            continue
        case 9: // if.then29
            let v_call30: Int32 = watch_oggpack_read(v_opb, 8)
            let v_class_book: Int32 = (v_call) &+ (256)
            let v_arrayidx31: Int32 = (v_class_book) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx31, Int32(v_call30))
            block = 10
            continue
        case 10: // if.end32
            let v_class_book33: Int32 = (v_call) &+ (256)
            let v_arrayidx34: Int32 = (v_class_book33) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value84: Int32 = load(v_arrayidx34, Int32.self)
            let v_cmp35: Bool = v_value84 < 0
            if v_cmp35 {
                block = 31
                continue
            }
            block = 11
            continue
        case 11: // lor.lhs.false
            let v_class_book36: Int32 = (v_call) &+ (256)
            let v_arrayidx37: Int32 = (v_class_book36) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value90: Int32 = load(v_arrayidx37, Int32.self)
            let v_books: Int32 = (v_value4) &+ (24)
            let v_value92: Int32 = load(v_books, Int32.self)
            let v_cmp38: Bool = v_value90 >= v_value92
            if v_cmp38 {
                block = 31
                continue
            }
            v_k_0 = 0
            block = 12
            continue
        case 12: // for.cond41
            let v_class_subs42: Int32 = (v_call) &+ (192)
            let v_arrayidx43: Int32 = (v_class_subs42) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value101: Int32 = load(v_arrayidx43, Int32.self)
            let v_shl: Int32 = 1 << v_value101
            let v_cmp44: Bool = v_k_0 < v_shl
            if v_cmp44 {
                block = 13
                continue
            }
            block = 16
            continue
        case 13: // for.body45
            let v_call46: Int32 = watch_oggpack_read(v_opb, 8)
            let v_sub: Int32 = v_call46 &- 1
            let v_class_subbook: Int32 = (v_call) &+ (320)
            let v_arrayidx47: Int32 = (v_class_subbook) &+ (Int32(truncatingIfNeeded: v_j_1) &* 32)
            let v_arrayidx48: Int32 = (v_arrayidx47) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            store(v_arrayidx48, Int32(v_sub))
            let v_class_subbook49: Int32 = (v_call) &+ (320)
            let v_arrayidx50: Int32 = (v_class_subbook49) &+ (Int32(truncatingIfNeeded: v_j_1) &* 32)
            let v_arrayidx51: Int32 = (v_arrayidx50) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value115: Int32 = load(v_arrayidx51, Int32.self)
            let v_cmp52: Bool = v_value115 < -1
            if v_cmp52 {
                block = 31
                continue
            }
            block = 14
            continue
        case 14: // lor.lhs.false53
            let v_class_subbook54: Int32 = (v_call) &+ (320)
            let v_arrayidx55: Int32 = (v_class_subbook54) &+ (Int32(truncatingIfNeeded: v_j_1) &* 32)
            let v_arrayidx56: Int32 = (v_arrayidx55) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value122: Int32 = load(v_arrayidx56, Int32.self)
            let v_books57: Int32 = (v_value4) &+ (24)
            let v_value124: Int32 = load(v_books57, Int32.self)
            let v_cmp58: Bool = v_value122 >= v_value124
            if v_cmp58 {
                block = 31
                continue
            }
            block = 15
            continue
        case 15: // for.inc61
            v_inc62 = v_k_0 &+ 1
            v_k_0 = v_inc62
            block = 12
            continue
        case 16: // for.inc64
            v_inc65 = v_j_1 &+ 1
            v_j_1 = v_inc65
            block = 6
            continue
        case 17: // for.end66
            let v_call67: Int32 = watch_oggpack_read(v_opb, 2)
            let v_add68: Int32 = v_call67 &+ 1
            let v_mult: Int32 = (v_call) &+ (832)
            store(v_mult, Int32(v_add68))
            v_call69 = watch_oggpack_read(v_opb, 4)
            let v_cmp70: Bool = v_call69 < 0
            if v_cmp70 {
                block = 31
                continue
            }
            (v_count_0, v_k_1, v_j_2) = (0, 0, 0)
            block = 18
            continue
        case 18: // for.cond73
            let v_partitions74: Int32 = (v_call)
            let v_value145: Int32 = load(v_partitions74, Int32.self)
            let v_cmp75: Bool = v_j_2 < v_value145
            if v_cmp75 {
                block = 19
                continue
            }
            block = 24
            continue
        case 19: // for.body76
            let v_class_dim77: Int32 = (v_call) &+ (128)
            let v_partitionclass78: Int32 = (v_call) &+ (4)
            let v_arrayidx79: Int32 = (v_partitionclass78) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value153: Int32 = load(v_arrayidx79, Int32.self)
            let v_arrayidx80: Int32 = (v_class_dim77) &+ (Int32(truncatingIfNeeded: v_value153) &* 4)
            let v_value155: Int32 = load(v_arrayidx80, Int32.self)
            v_add81 = v_count_0 &+ v_value155
            let v_cmp82: Bool = v_add81 > 63
            if v_cmp82 {
                block = 31
                continue
            }
            v_k_2 = v_k_1
            block = 20
            continue
        case 20: // for.cond85
            let v_cmp86: Bool = v_k_2 < v_add81
            if v_cmp86 {
                block = 21
                continue
            }
            block = 23
            continue
        case 21: // for.body87
            let v_call88: Int32 = watch_oggpack_read(v_opb, v_call69)
            let v_postlist: Int32 = (v_call) &+ (836)
            let v_add89: Int32 = v_k_2 &+ 2
            let v_arrayidx90: Int32 = (v_postlist) &+ (Int32(truncatingIfNeeded: v_add89) &* 4)
            store(v_arrayidx90, Int32(v_call88))
            let v_cmp91: Bool = v_call88 < 0
            let v_shl93: Int32 = 1 << v_call69
            let v_cmp94: Bool = v_call88 >= v_shl93
            let v_or_cond: Bool = v_cmp91 ? true : v_cmp94
            if v_or_cond {
                block = 31
                continue
            }
            block = 22
            continue
        case 22: // for.inc97
            v_inc98 = v_k_2 &+ 1
            v_k_2 = v_inc98
            block = 20
            continue
        case 23: // for.inc100
            v_inc101 = v_j_2 &+ 1
            (v_count_0, v_k_1, v_j_2) = (v_add81, v_k_2, v_inc101)
            block = 18
            continue
        case 24: // for.end102
            let v_postlist103: Int32 = (v_call) &+ (836)
            let v_arrayidx104: Int32 = (v_postlist103)
            store(v_arrayidx104, Int32(0))
            let v_shl105: Int32 = 1 << v_call69
            let v_postlist106: Int32 = (v_call) &+ (836)
            let v_arrayidx107: Int32 = (v_postlist106) &+ (4)
            store(v_arrayidx107, Int32(v_shl105))
            v_j_3 = 0
            block = 25
            continue
        case 25: // for.cond108
            let v_add109: Int32 = v_count_0 &+ 2
            let v_cmp110: Bool = v_j_3 < v_add109
            if v_cmp110 {
                block = 26
                continue
            }
            block = 27
            continue
        case 26: // for.body111
            let v_postlist112: Int32 = (v_call) &+ (836)
            let v_arraydecay: Int32 = (v_postlist112)
            let v_add_ptr: Int32 = (v_arraydecay) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_arrayidx113: Int32 = (v_sortpointer) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx113, Int32(v_add_ptr))
            v_inc115 = v_j_3 &+ 1
            v_j_3 = v_inc115
            block = 25
            continue
        case 27: // for.end116
            let v_arraydecay117: Int32 = (v_sortpointer)
            let v_add118: Int32 = v_count_0 &+ 2
            watch_qsort(v_arraydecay117, v_add118, 4, Int32(truncatingIfNeeded: unsafeBitCast(watch_icomp as @convention(c) (Int32, Int32) -> Int32, to: Int.self)))
            v_j_4 = 1
            block = 28
            continue
        case 28: // for.cond119
            let v_add120: Int32 = v_count_0 &+ 2
            let v_cmp121: Bool = v_j_4 < v_add120
            if v_cmp121 {
                block = 29
                continue
            }
            v_retval_0 = v_call
            block = 32
            continue
        case 29: // for.body122
            let v_sub123: Int32 = v_j_4 &- 1
            let v_arrayidx124: Int32 = (v_sortpointer) &+ (Int32(truncatingIfNeeded: v_sub123) &* 4)
            let v_value215: Int32 = load(v_arrayidx124, Int32.self)
            let v_value216: Int32 = load(v_value215, Int32.self)
            let v_arrayidx125: Int32 = (v_sortpointer) &+ (Int32(truncatingIfNeeded: v_j_4) &* 4)
            let v_value218: Int32 = load(v_arrayidx125, Int32.self)
            let v_value219: Int32 = load(v_value218, Int32.self)
            let v_cmp126: Bool = v_value216 == v_value219
            if v_cmp126 {
                block = 31
                continue
            }
            block = 30
            continue
        case 30: // for.inc129
            v_inc130 = v_j_4 &+ 1
            v_j_4 = v_inc130
            block = 28
            continue
        case 31: // err_out
            watch_floor1_free_info(v_call)
            v_retval_0 = 0
            block = 32
            continue
        case 32: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_icomp(_ v_a: Int32, _ v_b: Int32) -> Int32 {
    let v_value2: Int32 = load(v_a, Int32.self)
    let v_value3: Int32 = load(v_value2, Int32.self)
    let v_value4: Int32 = load(v_b, Int32.self)
    let v_value5: Int32 = load(v_value4, Int32.self)
    let v_sub: Int32 = v_value3 &- v_value5
    return v_sub
}

func watch_inspect_error(_ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_mask: Int32, _ v_mdct: Int32, _ v_info: Int32) -> Int32 {
    var v__: Int32 = 0
    var v_add38: Int32 = 0
    var v_call: Int32 = 0
    var v_call34: Int32 = 0
    var v_cond: Int32 = 0
    var v_div: Int32 = 0
    var v_err_0: Int32 = 0
    var v_err_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc22: Int32 = 0
    var v_inc39: Int32 = 0
    var v_mse_0: Int32 = 0
    var v_mul5: Int32 = 0
    var v_n_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_sub1: Int32 = 0
    var v_sub3: Int32 = 0
    var v_x_0: Int32 = 0
    var v_y_0: Int32 = 0
    var v_y_1: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_sub: Int32 = v_y1 &- v_y0
            v_sub1 = v_x1 &- v_x0
            let v_value9: Int32 = watch_llvm_abs_i32(v_sub, true)
            v_div = v_sub / v_sub1
            let v_cmp: Bool = v_sub < 0
            let v_sub2: Int32 = v_div &- 1
            let v_add: Int32 = v_div &+ 1
            v_cond = v_cmp ? v_sub2 : v_add
            let v_add_ptr: Int32 = (v_mask) &+ (Int32(truncatingIfNeeded: v_x0) &* 4)
            v_call = watch_vorbis_dBquant(v_add_ptr)
            let v_mul: Int32 = v_div &* v_sub1
            let v_value20: Int32 = watch_llvm_abs_i32(v_mul, true)
            v_sub3 = v_value9 &- v_value20
            let v_sub4: Int32 = v_y0 &- v_call
            v_mul5 = v_sub4 &* v_sub4
            v_inc = 0 &+ 1
            let v_arrayidx: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_x0) &* 4)
            let v_value26: Float = load(v_arrayidx, Float.self)
            let v_twofitatten: Int32 = (v_info) &+ (1112)
            let v_value28: Float = load(v_twofitatten, Float.self)
            let v_add6: Float = v_value26 + v_value28
            let v_arrayidx7: Int32 = (v_mask) &+ (Int32(truncatingIfNeeded: v_x0) &* 4)
            let v_value31: Float = load(v_arrayidx7, Float.self)
            let v_cmp8: Bool = v_add6 >= v_value31
            if v_cmp8 {
                block = 1
                continue
            }
            block = 3
            continue
        case 1: // if.then
            let v_conv: Float = Float(v_y0)
            let v_maxover: Int32 = (v_info) &+ (1096)
            let v_value39: Float = load(v_maxover, Float.self)
            let v_add9: Float = v_conv + v_value39
            let v_conv10: Float = Float(v_call)
            let v_cmp11: Bool = v_add9 < v_conv10
            if v_cmp11 {
                v_retval_0 = 1
                block = 12
                continue
            }
            block = 2
            continue
        case 2: // if.end
            let v_conv14: Float = Float(v_y0)
            let v_maxunder: Int32 = (v_info) &+ (1100)
            let v_value48: Float = load(v_maxunder, Float.self)
            let v_sub15: Float = v_conv14 - v_value48
            let v_conv16: Float = Float(v_call)
            let v_cmp17: Bool = v_sub15 > v_conv16
            if v_cmp17 {
                v_retval_0 = 1
                block = 12
                continue
            }
            block = 3
            continue
        case 3: // if.end21
            (v_x_0, v_y_0, v_err_0, v_mse_0, v_n_0) = (v_x0, v_y0, 0, v_mul5, v_inc)
            block = 4
            continue
        case 4: // while.cond
            v_inc22 = v_x_0 &+ 1
            let v_cmp23: Bool = v_inc22 < v_x1
            if v_cmp23 {
                block = 5
                continue
            }
            block = 9
            continue
        case 5: // while.body
            let v_add25: Int32 = v_err_0 &+ v_sub3
            let v_cmp26: Bool = v_add25 >= v_sub1
            let v_sub29: Int32 = v_add25 &- v_sub1
            let v_add30: Int32 = v_y_0 &+ v_cond
            let v_add31: Int32 = v_y_0 &+ v_div
            v_y_1 = v_cmp26 ? v_add30 : v_add31
            v_err_1 = v_cmp26 ? v_sub29 : v_add25
            let v_add_ptr33: Int32 = (v_mask) &+ (Int32(truncatingIfNeeded: v_inc22) &* 4)
            v_call34 = watch_vorbis_dBquant(v_add_ptr33)
            let v_sub35: Int32 = v_y_1 &- v_call34
            let v_sub36: Int32 = v_y_1 &- v_call34
            let v_mul37: Int32 = v_sub35 &* v_sub36
            v_add38 = v_mse_0 &+ v_mul37
            v_inc39 = v_n_0 &+ 1
            let v_arrayidx40: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_inc22) &* 4)
            let v_value81: Float = load(v_arrayidx40, Float.self)
            let v_twofitatten41: Int32 = (v_info) &+ (1112)
            let v_value83: Float = load(v_twofitatten41, Float.self)
            let v_add42: Float = v_value81 + v_value83
            let v_arrayidx43: Int32 = (v_mask) &+ (Int32(truncatingIfNeeded: v_inc22) &* 4)
            let v_value86: Float = load(v_arrayidx43, Float.self)
            let v_cmp44: Bool = v_add42 >= v_value86
            let v_tobool: Bool = v_call34 != 0
            let v_or_cond: Bool = v_cmp44 ? v_tobool : false
            if v_or_cond {
                block = 6
                continue
            }
            block = 8
            continue
        case 6: // if.then47
            let v_conv48: Float = Float(v_y_1)
            let v_maxover49: Int32 = (v_info) &+ (1096)
            let v_value94: Float = load(v_maxover49, Float.self)
            let v_add50: Float = v_conv48 + v_value94
            let v_conv51: Float = Float(v_call34)
            let v_cmp52: Bool = v_add50 < v_conv51
            if v_cmp52 {
                v_retval_0 = 1
                block = 12
                continue
            }
            block = 7
            continue
        case 7: // if.end55
            let v_conv56: Float = Float(v_y_1)
            let v_maxunder57: Int32 = (v_info) &+ (1100)
            let v_value102: Float = load(v_maxunder57, Float.self)
            let v_sub58: Float = v_conv56 - v_value102
            let v_conv59: Float = Float(v_call34)
            let v_cmp60: Bool = v_sub58 > v_conv59
            if v_cmp60 {
                v_retval_0 = 1
                block = 12
                continue
            }
            block = 8
            continue
        case 8: // if.end65
            (v_x_0, v_y_0, v_err_0, v_mse_0, v_n_0) = (v_inc22, v_y_1, v_err_1, v_add38, v_inc39)
            block = 4
            continue
        case 9: // while.end
            let v_maxover66: Int32 = (v_info) &+ (1096)
            let v_value109: Float = load(v_maxover66, Float.self)
            let v_maxover67: Int32 = (v_info) &+ (1096)
            let v_value111: Float = load(v_maxover67, Float.self)
            let v_mul68: Float = v_value109 * v_value111
            let v_conv69: Float = Float(v_n_0)
            let v_div70: Float = v_mul68 / v_conv69
            let v_maxerr: Int32 = (v_info) &+ (1104)
            let v_value116: Float = load(v_maxerr, Float.self)
            let v_cmp71: Bool = v_div70 > v_value116
            if v_cmp71 {
                v_retval_0 = 0
                block = 12
                continue
            }
            block = 10
            continue
        case 10: // if.end74
            let v_maxunder75: Int32 = (v_info) &+ (1100)
            let v_value121: Float = load(v_maxunder75, Float.self)
            let v_maxunder76: Int32 = (v_info) &+ (1100)
            let v_value123: Float = load(v_maxunder76, Float.self)
            let v_mul77: Float = v_value121 * v_value123
            let v_conv78: Float = Float(v_n_0)
            let v_div79: Float = v_mul77 / v_conv78
            let v_maxerr80: Int32 = (v_info) &+ (1104)
            let v_value128: Float = load(v_maxerr80, Float.self)
            let v_cmp81: Bool = v_div79 > v_value128
            if v_cmp81 {
                v_retval_0 = 0
                block = 12
                continue
            }
            block = 11
            continue
        case 11: // if.end84
            let v_div85: Int32 = v_mse_0 / v_n_0
            let v_conv86: Float = Float(v_div85)
            let v_maxerr87: Int32 = (v_info) &+ (1104)
            let v_value135: Float = load(v_maxerr87, Float.self)
            let v_cmp88: Bool = v_conv86 > v_value135
            v__ = v_cmp88 ? 1 : 0
            v_retval_0 = v__
            block = 12
            continue
        case 12: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_post_Y(_ v_A: Int32, _ v_B: Int32, _ v_pos: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_value11: Int32 = 0
    var v_value21: Int32 = 0
    let v_arrayidx: Int32 = (v_A) &+ (Int32(truncatingIfNeeded: v_pos) &* 4)
    let v_value4: Int32 = load(v_arrayidx, Int32.self)
    let v_cmp: Bool = v_value4 < 0
    if v_cmp {
        let v_arrayidx1: Int32 = (v_B) &+ (Int32(truncatingIfNeeded: v_pos) &* 4)
        v_value11 = load(v_arrayidx1, Int32.self)
        v_retval_0 = v_value11
    } else {
        let v_arrayidx2: Int32 = (v_B) &+ (Int32(truncatingIfNeeded: v_pos) &* 4)
        let v_value15: Int32 = load(v_arrayidx2, Int32.self)
        let v_cmp3: Bool = v_value15 < 0
        if v_cmp3 {
            let v_arrayidx5: Int32 = (v_A) &+ (Int32(truncatingIfNeeded: v_pos) &* 4)
            v_value21 = load(v_arrayidx5, Int32.self)
            v_retval_0 = v_value21
        } else {
            let v_arrayidx7: Int32 = (v_A) &+ (Int32(truncatingIfNeeded: v_pos) &* 4)
            let v_value24: Int32 = load(v_arrayidx7, Int32.self)
            let v_arrayidx8: Int32 = (v_B) &+ (Int32(truncatingIfNeeded: v_pos) &* 4)
            let v_value26: Int32 = load(v_arrayidx8, Int32.self)
            let v_add: Int32 = v_value24 &+ v_value26
            v_shr = v_add >> 1
            v_retval_0 = v_shr
        }
    }
    return v_retval_0
}

func watch_render_line(_ v_n: Int32, _ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_d: Int32) -> Void {
    var v_cond: Int32 = 0
    var v_div: Int32 = 0
    var v_err_0: Int32 = 0
    var v_err_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_n_addr_0: Int32 = 0
    var v_sub1: Int32 = 0
    var v_sub3: Int32 = 0
    var v_x_0: Int32 = 0
    var v_y_0: Int32 = 0
    var v_y_1: Int32 = 0
    let v_sub: Int32 = v_y1 &- v_y0
    v_sub1 = v_x1 &- v_x0
    let v_value8: Int32 = watch_llvm_abs_i32(v_sub, true)
    v_div = v_sub / v_sub1
    let v_cmp: Bool = v_sub < 0
    let v_sub2: Int32 = v_div &- 1
    let v_add: Int32 = v_div &+ 1
    v_cond = v_cmp ? v_sub2 : v_add
    let v_mul: Int32 = v_div &* v_sub1
    let v_value16: Int32 = watch_llvm_abs_i32(v_mul, true)
    v_sub3 = v_value8 &- v_value16
    let v_cmp4: Bool = v_n > v_x1
    v_n_addr_0 = v_cmp4 ? v_x1 : v_n
    let v_cmp5: Bool = v_x0 < v_n_addr_0
    if v_cmp5 {
        let v_arrayidx: Int32 = (watchTableBase + 0) &+ (Int32(truncatingIfNeeded: v_y0) &* 4)
        let v_value26: Float = load(v_arrayidx, Float.self)
        let v_arrayidx7: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_x0) &* 4)
        let v_value28: Float = load(v_arrayidx7, Float.self)
        let v_mul8: Float = v_value28 * v_value26
        store(v_arrayidx7, Float(v_mul8))
    } else {
    }
    (v_x_0, v_y_0, v_err_0) = (v_x0, v_y0, 0)
    loop3: while true {
        v_inc = v_x_0 &+ 1
        let v_cmp10: Bool = v_inc < v_n_addr_0
        if v_cmp10 {
            let v_add11: Int32 = v_err_0 &+ v_sub3
            let v_cmp12: Bool = v_add11 >= v_sub1
            let v_sub14: Int32 = v_add11 &- v_sub1
            let v_add15: Int32 = v_y_0 &+ v_cond
            let v_add16: Int32 = v_y_0 &+ v_div
            v_y_1 = v_cmp12 ? v_add15 : v_add16
            v_err_1 = v_cmp12 ? v_sub14 : v_add11
            let v_arrayidx18: Int32 = (watchTableBase + 0) &+ (Int32(truncatingIfNeeded: v_y_1) &* 4)
            let v_value50: Float = load(v_arrayidx18, Float.self)
            let v_arrayidx19: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
            let v_value52: Float = load(v_arrayidx19, Float.self)
            let v_mul20: Float = v_value52 * v_value50
            store(v_arrayidx19, Float(v_mul20))
            (v_x_0, v_y_0, v_err_0) = (v_inc, v_y_1, v_err_1)
            continue loop3
        } else {
            break loop3
        }
    }
    return
}

func watch_render_line0(_ v_n: Int32, _ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_d: Int32) -> Void {
    var v_cond: Int32 = 0
    var v_div: Int32 = 0
    var v_err_0: Int32 = 0
    var v_err_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_n_addr_0: Int32 = 0
    var v_sub1: Int32 = 0
    var v_sub3: Int32 = 0
    var v_x_0: Int32 = 0
    var v_y_0: Int32 = 0
    var v_y_1: Int32 = 0
    let v_sub: Int32 = v_y1 &- v_y0
    v_sub1 = v_x1 &- v_x0
    let v_value8: Int32 = watch_llvm_abs_i32(v_sub, true)
    v_div = v_sub / v_sub1
    let v_cmp: Bool = v_sub < 0
    let v_sub2: Int32 = v_div &- 1
    let v_add: Int32 = v_div &+ 1
    v_cond = v_cmp ? v_sub2 : v_add
    let v_mul: Int32 = v_div &* v_sub1
    let v_value16: Int32 = watch_llvm_abs_i32(v_mul, true)
    v_sub3 = v_value8 &- v_value16
    let v_cmp4: Bool = v_n > v_x1
    v_n_addr_0 = v_cmp4 ? v_x1 : v_n
    let v_cmp5: Bool = v_x0 < v_n_addr_0
    if v_cmp5 {
        let v_arrayidx: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_x0) &* 4)
        store(v_arrayidx, Int32(v_y0))
    } else {
    }
    (v_x_0, v_y_0, v_err_0) = (v_x0, v_y0, 0)
    loop3: while true {
        v_inc = v_x_0 &+ 1
        let v_cmp8: Bool = v_inc < v_n_addr_0
        if v_cmp8 {
            let v_add9: Int32 = v_err_0 &+ v_sub3
            let v_cmp10: Bool = v_add9 >= v_sub1
            let v_sub12: Int32 = v_add9 &- v_sub1
            let v_add13: Int32 = v_y_0 &+ v_cond
            let v_add14: Int32 = v_y_0 &+ v_div
            v_y_1 = v_cmp10 ? v_add13 : v_add14
            v_err_1 = v_cmp10 ? v_sub12 : v_add9
            let v_arrayidx16: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
            store(v_arrayidx16, Int32(v_y_1))
            (v_x_0, v_y_0, v_err_0) = (v_inc, v_y_1, v_err_1)
            continue loop3
        } else {
            break loop3
        }
    }
    return
}

func watch_render_point(_ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_x: Int32) -> Int32 {
    let v_and: Int32 = v_y0 & 32767
    let v_and1: Int32 = v_y1 & 32767
    let v_sub: Int32 = v_and1 &- v_and
    let v_sub2: Int32 = v_x1 &- v_x0
    let v_value9: Int32 = watch_llvm_abs_i32(v_sub, true)
    let v_sub3: Int32 = v_x &- v_x0
    let v_mul: Int32 = v_value9 &* v_sub3
    let v_div: Int32 = v_mul / v_sub2
    let v_cmp: Bool = v_sub < 0
    let v_sub4: Int32 = v_and &- v_div
    let v_add: Int32 = v_and &+ v_div
    let v_retval_0: Int32 = v_cmp ? v_sub4 : v_add
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_dBquant(_ v_x: Int32) -> Int32 {
    let v_value1: Float = load(v_x, Float.self)
    let v_mul: Float = v_value1 * Float(bitPattern: 1089080993)
    let v_add: Float = v_mul + Float(bitPattern: 1149231104)
    let v_conv: Int32 = truncateInteger(v_add, Int32.self)
    let v_cmp: Bool = v_conv > 1023
    let v_cmp2: Bool = v_conv < 0
    let v__conv: Int32 = v_cmp2 ? 0 : v_conv
    let v_retval_0: Int32 = v_cmp ? 1023 : v__conv
    return v_retval_0
}

#endif
