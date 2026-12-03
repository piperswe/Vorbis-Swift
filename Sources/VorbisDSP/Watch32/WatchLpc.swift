// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
@_spi(Port) public func watch_vorbis_lpc_from_data(_ v_data: Int32, _ v_lpci: Int32, _ v_n: Int32, _ v_m: Int32) -> Float {
    var v_add12: Double = 0
    var v_add2: Int32 = 0
    var v_add6: Double = 0
    var v_d_0: Double = 0
    var v_damp_0: Double = 0
    var v_dec: Int32 = 0
    var v_div: Double = 0
    var v_error_0: Double = 0
    var v_fneg: Double = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc33: Int32 = 0
    var v_inc54: Int32 = 0
    var v_inc67: Int32 = 0
    var v_inc77: Int32 = 0
    var v_inc87: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_j_3: Int32 = 0
    var v_j_4: Int32 = 0
    var v_mul65: Double = 0
    var v_mul75: Double = 0
    var v_mul9: Double = 0
    var v_r_0: Double = 0
    var v_sub31: Double = 0
    var v_value6: Int32 = 0
    var v_value8: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_add: Int32 = v_m &+ 1
            let v_mul: Int32 = 8 &* v_add
            v_value6 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_mul1: Int32 = 8 &* v_m
            v_value8 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul1)))
            v_add2 = v_m &+ 1
            v_j_0 = v_add2
            block = 1
            continue
        case 1: // while.cond
            v_dec = v_j_0 &+ -1
            let v_tobool: Bool = v_j_0 != 0
            if v_tobool {
                (v_d_0, v_i_0) = (Double(bitPattern: 0), v_dec)
                block = 2
                continue
            }
            block = 5
            continue
        case 2: // for.cond
            let v_cmp: Bool = v_i_0 < v_n
            if v_cmp {
                block = 3
                continue
            }
            block = 4
            continue
        case 3: // for.body
            let v_arrayidx: Int32 = (v_data) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value28: Float = load(v_arrayidx, Float.self)
            let v_conv: Double = Double(v_value28)
            let v_sub: Int32 = v_i_0 &- v_dec
            let v_arrayidx3: Int32 = (v_data) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            let v_value32: Float = load(v_arrayidx3, Float.self)
            let v_conv4: Double = Double(v_value32)
            let v_mul5: Double = v_conv * v_conv4
            v_add6 = v_d_0 + v_mul5
            v_inc = v_i_0 &+ 1
            (v_d_0, v_i_0) = (v_add6, v_inc)
            block = 2
            continue
        case 4: // for.end
            let v_arrayidx7: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_dec) &* 8)
            store(v_arrayidx7, Double(v_d_0))
            v_j_0 = v_dec
            block = 1
            continue
        case 5: // while.end
            let v_arrayidx8: Int32 = (v_value6)
            let v_value40: Double = load(v_arrayidx8, Double.self)
            v_mul9 = v_value40 * Double(bitPattern: 4607182418800467768)
            let v_arrayidx10: Int32 = (v_value6)
            let v_value43: Double = load(v_arrayidx10, Double.self)
            let v_mul11: Double = Double(bitPattern: 4472406533629990549) * v_value43
            v_add12 = v_mul11 + Double(bitPattern: 4457293557087583675)
            (v_i_1, v_error_0) = (0, v_mul9)
            block = 6
            continue
        case 6: // for.cond13
            let v_cmp14: Bool = v_i_1 < v_m
            if v_cmp14 {
                block = 7
                continue
            }
            block = 17
            continue
        case 7: // for.body16
            let v_add17: Int32 = v_i_1 &+ 1
            let v_arrayidx18: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_add17) &* 8)
            let v_value59: Double = load(v_arrayidx18, Double.self)
            v_fneg = -(v_value59)
            let v_cmp19: Bool = v_error_0 < v_add12
            if v_cmp19 {
                block = 8
                continue
            }
            (v_j_1, v_r_0) = (0, v_fneg)
            block = 9
            continue
        case 8: // if.then
            let v_add_ptr: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_i_1) &* 8)
            let v_sub21: Int32 = v_m &- v_i_1
            let v_mul22: Int32 = v_sub21 &* 8
            watch_llvm_memset_p0_i32(v_add_ptr, 0, v_mul22, false)
            block = 17
            continue
        case 9: // for.cond23
            let v_cmp24: Bool = v_j_1 < v_i_1
            if v_cmp24 {
                block = 10
                continue
            }
            block = 11
            continue
        case 10: // for.body26
            let v_arrayidx27: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_j_1) &* 8)
            let v_value80: Double = load(v_arrayidx27, Double.self)
            let v_sub28: Int32 = v_i_1 &- v_j_1
            let v_arrayidx29: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_sub28) &* 8)
            let v_value83: Double = load(v_arrayidx29, Double.self)
            let v_mul30: Double = v_value80 * v_value83
            v_sub31 = v_r_0 - v_mul30
            v_inc33 = v_j_1 &+ 1
            (v_j_1, v_r_0) = (v_inc33, v_sub31)
            block = 9
            continue
        case 11: // for.end34
            v_div = v_r_0 / v_error_0
            let v_arrayidx35: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_i_1) &* 8)
            store(v_arrayidx35, Double(v_div))
            v_j_2 = 0
            block = 12
            continue
        case 12: // for.cond36
            let v_div37: Int32 = v_i_1 / 2
            let v_cmp38: Bool = v_j_2 < v_div37
            if v_cmp38 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // for.body40
            let v_arrayidx41: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_j_2) &* 8)
            let v_value99: Double = load(v_arrayidx41, Double.self)
            let v_sub42: Int32 = v_i_1 &- 1
            let v_sub43: Int32 = v_sub42 &- v_j_2
            let v_arrayidx44: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_sub43) &* 8)
            let v_value103: Double = load(v_arrayidx44, Double.self)
            let v_mul45: Double = v_div * v_value103
            let v_arrayidx46: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_j_2) &* 8)
            let v_value106: Double = load(v_arrayidx46, Double.self)
            let v_add47: Double = v_value106 + v_mul45
            store(v_arrayidx46, Double(v_add47))
            let v_mul48: Double = v_div * v_value99
            let v_sub49: Int32 = v_i_1 &- 1
            let v_sub50: Int32 = v_sub49 &- v_j_2
            let v_arrayidx51: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_sub50) &* 8)
            let v_value113: Double = load(v_arrayidx51, Double.self)
            let v_add52: Double = v_value113 + v_mul48
            store(v_arrayidx51, Double(v_add52))
            v_inc54 = v_j_2 &+ 1
            v_j_2 = v_inc54
            block = 12
            continue
        case 14: // for.end55
            let v_and: Int32 = v_i_1 & 1
            let v_tobool56: Bool = v_and != 0
            if v_tobool56 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then57
            let v_arrayidx58: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_j_2) &* 8)
            let v_value122: Double = load(v_arrayidx58, Double.self)
            let v_mul59: Double = v_value122 * v_div
            let v_arrayidx60: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_j_2) &* 8)
            let v_value125: Double = load(v_arrayidx60, Double.self)
            let v_add61: Double = v_value125 + v_mul59
            store(v_arrayidx60, Double(v_add61))
            block = 16
            continue
        case 16: // if.end62
            let v_mul63: Double = v_div * v_div
            let v_sub64: Double = Double(bitPattern: 4607182418800017408) - v_mul63
            v_mul65 = v_error_0 * v_sub64
            v_inc67 = v_i_1 &+ 1
            (v_i_1, v_error_0) = (v_inc67, v_mul65)
            block = 6
            continue
        case 17: // done
            (v_j_3, v_damp_0) = (0, Double(bitPattern: 4607092346807469998))
            block = 18
            continue
        case 18: // for.cond69
            let v_cmp70: Bool = v_j_3 < v_m
            if v_cmp70 {
                block = 19
                continue
            }
            v_j_4 = 0
            block = 20
            continue
        case 19: // for.body72
            let v_arrayidx73: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_j_3) &* 8)
            let v_value143: Double = load(v_arrayidx73, Double.self)
            let v_mul74: Double = v_value143 * v_damp_0
            store(v_arrayidx73, Double(v_mul74))
            v_mul75 = v_damp_0 * Double(bitPattern: 4607092346807469998)
            v_inc77 = v_j_3 &+ 1
            (v_j_3, v_damp_0) = (v_inc77, v_mul75)
            block = 18
            continue
        case 20: // for.cond79
            let v_cmp80: Bool = v_j_4 < v_m
            if v_cmp80 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // for.body82
            let v_arrayidx83: Int32 = (v_value8) &+ (Int32(truncatingIfNeeded: v_j_4) &* 8)
            let v_value154: Double = load(v_arrayidx83, Double.self)
            let v_conv84: Float = Float(v_value154)
            let v_arrayidx85: Int32 = (v_lpci) &+ (Int32(truncatingIfNeeded: v_j_4) &* 4)
            store(v_arrayidx85, Float(v_conv84))
            v_inc87 = v_j_4 &+ 1
            v_j_4 = v_inc87
            block = 20
            continue
        case 22: // for.end88
            let v_conv89: Float = Float(v_error_0)
            return v_conv89
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_lpc_predict(_ v_coeff: Int32, _ v_prime: Int32, _ v_m: Int32, _ v_data: Int32, _ v_n: Int32) -> Void {
    var v_dec: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc15: Int32 = 0
    var v_inc20: Int32 = 0
    var v_inc25: Int32 = 0
    var v_inc7: Int32 = 0
    var v_j_0: Int32 = 0
    var v_o_0: Int32 = 0
    var v_p_0: Int32 = 0
    var v_sub: Float = 0
    var v_value7: Int32 = 0
    var v_y_0: Float = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_add: Int32 = v_m &+ v_n
    let v_mul: Int32 = 4 &* v_add
    v_value7 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    let v_tobool: Bool = v_prime != 0
    if v_tobool {
        v_i_1 = 0
        loop3: while true {
            let v_cmp2: Bool = v_i_1 < v_m
            if v_cmp2 {
                let v_arrayidx4: Int32 = (v_prime) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                let v_value28: Float = load(v_arrayidx4, Float.self)
                let v_arrayidx5: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                store(v_arrayidx5, Float(v_value28))
                v_inc7 = v_i_1 &+ 1
                v_i_1 = v_inc7
                continue loop3
            } else {
                break loop3
            }
        }
    } else {
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_m
            if v_cmp {
                let v_arrayidx: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                store(v_arrayidx, Float(Float(bitPattern: 0)))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
    }
    v_i_2 = 0
    loop6: while true {
        let v_cmp10: Bool = v_i_2 < v_n
        if v_cmp10 {
            (v_j_0, v_o_0, v_p_0, v_y_0) = (0, v_i_2, v_m, Float(bitPattern: 0))
            loop7: while true {
                let v_cmp13: Bool = v_j_0 < v_m
                if v_cmp13 {
                    v_inc15 = v_o_0 &+ 1
                    let v_arrayidx16: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_o_0) &* 4)
                    let v_value53: Float = load(v_arrayidx16, Float.self)
                    v_dec = v_p_0 &+ -1
                    let v_arrayidx17: Int32 = (v_coeff) &+ (Int32(truncatingIfNeeded: v_dec) &* 4)
                    let v_value55: Float = load(v_arrayidx17, Float.self)
                    let v_mul18: Float = v_value53 * v_value55
                    v_sub = v_y_0 - v_mul18
                    v_inc20 = v_j_0 &+ 1
                    (v_j_0, v_o_0, v_p_0, v_y_0) = (v_inc20, v_inc15, v_dec, v_sub)
                    continue loop7
                } else {
                    break loop7
                }
            }
            let v_arrayidx22: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_o_0) &* 4)
            store(v_arrayidx22, Float(v_y_0))
            let v_arrayidx23: Int32 = (v_data) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx23, Float(v_y_0))
            v_inc25 = v_i_2 &+ 1
            v_i_2 = v_inc25
            continue loop6
        } else {
            break loop6
        }
    }
    return
}

#endif
