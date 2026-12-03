// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__vorbis_apply_window(_ v_d: Int32, _ v_winno: Int32, _ v_blocksizes: Int32, _ v_lW: Int32, _ v_W: Int32, _ v_nW: Int32) -> Void {
    var v_add: Int32 = 0
    var v_add20: Int32 = 0
    var v_dec: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc28: Int32 = 0
    var v_inc29: Int32 = 0
    var v_inc40: Int32 = 0
    var v_inc47: Int32 = 0
    var v_p_0: Int32 = 0
    var v_p_1: Int32 = 0
    var v_sub: Int32 = 0
    var v_sub18: Int32 = 0
    var v_sub32: Int32 = 0
    var v_value13: Int32 = 0
    var v_value17: Int32 = 0
    var v_value19: Int32 = 0
    var v_value23: Int32 = 0
    let v_tobool: Bool = v_W != 0
    let v_lW_: Int32 = v_tobool ? v_lW : 0
    let v_tobool1: Bool = v_W != 0
    let v_cond5: Int32 = v_tobool1 ? v_nW : 0
    let v_arrayidx: Int32 = (v_winno) &+ (Int32(truncatingIfNeeded: v_lW_) &* 4)
    let v_value11: Int32 = load(v_arrayidx, Int32.self)
    let v_arrayidx6: Int32 = (watchTableBase + 514836) &+ (Int32(truncatingIfNeeded: v_value11) &* 4)
    v_value13 = load(v_arrayidx6, Int32.self)
    let v_arrayidx7: Int32 = (v_winno) &+ (Int32(truncatingIfNeeded: v_cond5) &* 4)
    let v_value15: Int32 = load(v_arrayidx7, Int32.self)
    let v_arrayidx8: Int32 = (watchTableBase + 514836) &+ (Int32(truncatingIfNeeded: v_value15) &* 4)
    v_value17 = load(v_arrayidx8, Int32.self)
    let v_arrayidx9: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_W) &* 4)
    v_value19 = load(v_arrayidx9, Int32.self)
    let v_arrayidx10: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_lW_) &* 4)
    let v_value21: Int32 = load(v_arrayidx10, Int32.self)
    let v_arrayidx11: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_cond5) &* 4)
    v_value23 = load(v_arrayidx11, Int32.self)
    let v_div: Int32 = v_value19 / 4
    let v_div12: Int32 = v_value21 / 4
    v_sub = v_div &- v_div12
    let v_div13: Int32 = v_value21 / 2
    v_add = v_sub &+ v_div13
    let v_div14: Int32 = v_value19 / 2
    let v_div15: Int32 = v_value19 / 4
    let v_add16: Int32 = v_div14 &+ v_div15
    let v_div17: Int32 = v_value23 / 4
    v_sub18 = v_add16 &- v_div17
    let v_div19: Int32 = v_value23 / 2
    v_add20 = v_sub18 &+ v_div19
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_sub
        if v_cmp {
            let v_arrayidx21: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx21, Float(Float(bitPattern: 0)))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            (v_i_1, v_p_0) = (v_i_0, 0)
            break loop1
        }
    }
    loop3: while true {
        let v_cmp23: Bool = v_i_1 < v_add
        if v_cmp23 {
            let v_arrayidx25: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_p_0) &* 4)
            let v_value57: Float = load(v_arrayidx25, Float.self)
            let v_arrayidx26: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value59: Float = load(v_arrayidx26, Float.self)
            let v_mul: Float = v_value59 * v_value57
            store(v_arrayidx26, Float(v_mul))
            v_inc28 = v_i_1 &+ 1
            v_inc29 = v_p_0 &+ 1
            (v_i_1, v_p_0) = (v_inc28, v_inc29)
            continue loop3
        } else {
            break loop3
        }
    }
    let v_div31: Int32 = v_value23 / 2
    v_sub32 = v_div31 &- 1
    (v_i_2, v_p_1) = (v_sub18, v_sub32)
    loop6: while true {
        let v_cmp34: Bool = v_i_2 < v_add20
        if v_cmp34 {
            let v_arrayidx36: Int32 = (v_value17) &+ (Int32(truncatingIfNeeded: v_p_1) &* 4)
            let v_value76: Float = load(v_arrayidx36, Float.self)
            let v_arrayidx37: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value78: Float = load(v_arrayidx37, Float.self)
            let v_mul38: Float = v_value78 * v_value76
            store(v_arrayidx37, Float(v_mul38))
            v_inc40 = v_i_2 &+ 1
            v_dec = v_p_1 &+ -1
            (v_i_2, v_p_1) = (v_inc40, v_dec)
            continue loop6
        } else {
            v_i_3 = v_i_2
            break loop6
        }
    }
    loop8: while true {
        let v_cmp43: Bool = v_i_3 < v_value19
        if v_cmp43 {
            let v_arrayidx45: Int32 = (v_d) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx45, Float(Float(bitPattern: 0)))
            v_inc47 = v_i_3 &+ 1
            v_i_3 = v_inc47
            continue loop8
        } else {
            break loop8
        }
    }
    return
}

func watch__vorbis_window_get(_ v_n: Int32) -> Int32 {
    let v_arrayidx: Int32 = (watchTableBase + 514836) &+ (Int32(truncatingIfNeeded: v_n) &* 4)
    let v_value2: Int32 = load(v_arrayidx, Int32.self)
    return v_value2
}

#endif
