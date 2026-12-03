// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_Laguerre_With_Deflation(_ v_a: Int32, _ v_ord: Int32, _ v_r: Int32) -> Int32 {
    var v_add12: Double = 0
    var v_add14: Double = 0
    var v_add17: Double = 0
    var v_dec: Int32 = 0
    var v_dec73: Int32 = 0
    var v_dec76: Int32 = 0
    var v_defl_0: Int32 = 0
    var v_denom_0: Double = 0
    var v_denom_1: Double = 0
    var v_denom_2: Double = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_incdec_ptr: Int32 = 0
    var v_m_0: Int32 = 0
    var v_mul30: Double = 0
    var v_new_0: Double = 0
    var v_p_0: Double = 0
    var v_pp_0: Double = 0
    var v_ppp_0: Double = 0
    var v_retval_0: Int32 = 0
    var v_sub49: Double = 0
    var v_value34: Double = 0
    var v_value5: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_add: Int32 = v_ord &+ 1
            let v_mul: Int32 = 8 &* v_add
            v_value5 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            v_i_0 = 0
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_i_0 <= v_ord
            if v_cmp {
                block = 2
                continue
            }
            (v_m_0, v_defl_0) = (v_ord, v_value5)
            block = 3
            continue
        case 2: // for.body
            let v_arrayidx: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value16: Float = load(v_arrayidx, Float.self)
            let v_conv: Double = Double(v_value16)
            let v_arrayidx1: Int32 = (v_value5) &+ (Int32(truncatingIfNeeded: v_i_0) &* 8)
            store(v_arrayidx1, Double(v_conv))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 1
            continue
        case 3: // for.cond2
            let v_cmp3: Bool = v_m_0 > 0
            if v_cmp3 {
                v_new_0 = Double(bitPattern: 0)
                block = 4
                continue
            }
            v_retval_0 = 0
            block = 16
            continue
        case 4: // while.body
            let v_arrayidx6: Int32 = (v_defl_0) &+ (Int32(truncatingIfNeeded: v_m_0) &* 8)
            v_value34 = load(v_arrayidx6, Double.self)
            (v_i_1, v_p_0, v_pp_0, v_ppp_0) = (v_m_0, v_value34, Double(bitPattern: 0), Double(bitPattern: 0))
            block = 5
            continue
        case 5: // for.cond7
            let v_cmp8: Bool = v_i_1 > 0
            if v_cmp8 {
                block = 6
                continue
            }
            block = 7
            continue
        case 6: // for.body10
            let v_mul11: Double = v_new_0 * v_ppp_0
            v_add12 = v_mul11 + v_pp_0
            let v_mul13: Double = v_new_0 * v_pp_0
            v_add14 = v_mul13 + v_p_0
            let v_mul15: Double = v_new_0 * v_p_0
            let v_sub: Int32 = v_i_1 &- 1
            let v_arrayidx16: Int32 = (v_defl_0) &+ (Int32(truncatingIfNeeded: v_sub) &* 8)
            let v_value54: Double = load(v_arrayidx16, Double.self)
            v_add17 = v_mul15 + v_value54
            v_dec = v_i_1 &+ -1
            (v_i_1, v_p_0, v_pp_0, v_ppp_0) = (v_dec, v_add17, v_add14, v_add12)
            block = 5
            continue
        case 7: // for.end19
            let v_sub20: Int32 = v_m_0 &- 1
            let v_conv21: Double = Double(v_sub20)
            let v_sub22: Int32 = v_m_0 &- 1
            let v_conv23: Double = Double(v_sub22)
            let v_mul24: Double = v_conv23 * v_pp_0
            let v_mul25: Double = v_mul24 * v_pp_0
            let v_conv26: Double = Double(v_m_0)
            let v_mul27: Double = v_conv26 * v_p_0
            let v_mul28: Double = v_mul27 * v_ppp_0
            let v_sub29: Double = v_mul25 - v_mul28
            v_mul30 = v_conv21 * v_sub29
            let v_cmp31: Bool = v_mul30 < Double(bitPattern: 0)
            if v_cmp31 {
                v_retval_0 = -1
                block = 16
                continue
            }
            block = 8
            continue
        case 8: // if.end
            let v_cmp33: Bool = v_pp_0 > Double(bitPattern: 0)
            if v_cmp33 {
                block = 9
                continue
            }
            block = 10
            continue
        case 9: // if.then35
            let v_value74: Double = watch_llvm_sqrt_f64(v_mul30)
            let v_add36: Double = v_pp_0 + v_value74
            let v_cmp37: Bool = v_add36 < Double(bitPattern: 4517329193108106637)
            v_denom_0 = v_cmp37 ? Double(bitPattern: 4517329193108106637) : v_add36
            v_denom_2 = v_denom_0
            block = 11
            continue
        case 10: // if.else
            let v_value80: Double = watch_llvm_sqrt_f64(v_mul30)
            let v_sub41: Double = v_pp_0 - v_value80
            let v_cmp42: Bool = v_sub41 > Double(bitPattern: 13740701229962882445)
            v_denom_1 = v_cmp42 ? Double(bitPattern: 13740701229962882445) : v_sub41
            v_denom_2 = v_denom_1
            block = 11
            continue
        case 11: // if.end46
            let v_conv47: Double = Double(v_m_0)
            let v_mul48: Double = v_conv47 * v_p_0
            let v_div: Double = v_mul48 / v_denom_2
            v_sub49 = v_new_0 - v_div
            let v_cmp50: Bool = v_div < Double(bitPattern: 0)
            let v_mul53: Double = v_div * Double(bitPattern: 13830554455654793216)
            let v_delta_0: Double = v_cmp50 ? v_mul53 : v_div
            let v_div55: Double = v_delta_0 / v_sub49
            let v_value93: Double = watch_llvm_fabs_f64(v_div55)
            let v_cmp56: Bool = v_value93 < Double(bitPattern: 4442235333156365461)
            if v_cmp56 {
                block = 12
                continue
            }
            v_new_0 = v_sub49
            block = 4
            continue
        case 12: // while.end
            let v_conv60: Float = Float(v_sub49)
            let v_sub61: Int32 = v_m_0 &- 1
            let v_arrayidx62: Int32 = (v_r) &+ (Int32(truncatingIfNeeded: v_sub61) &* 4)
            store(v_arrayidx62, Float(v_conv60))
            v_i_2 = v_m_0
            block = 13
            continue
        case 13: // for.cond63
            let v_cmp64: Bool = v_i_2 > 0
            if v_cmp64 {
                block = 14
                continue
            }
            block = 15
            continue
        case 14: // for.body66
            let v_arrayidx67: Int32 = (v_defl_0) &+ (Int32(truncatingIfNeeded: v_i_2) &* 8)
            let v_value110: Double = load(v_arrayidx67, Double.self)
            let v_mul68: Double = v_sub49 * v_value110
            let v_sub69: Int32 = v_i_2 &- 1
            let v_arrayidx70: Int32 = (v_defl_0) &+ (Int32(truncatingIfNeeded: v_sub69) &* 8)
            let v_value114: Double = load(v_arrayidx70, Double.self)
            let v_add71: Double = v_value114 + v_mul68
            store(v_arrayidx70, Double(v_add71))
            v_dec73 = v_i_2 &+ -1
            v_i_2 = v_dec73
            block = 13
            continue
        case 15: // for.end74
            v_incdec_ptr = (v_defl_0) &+ (8)
            v_dec76 = v_m_0 &+ -1
            (v_m_0, v_defl_0) = (v_dec76, v_incdec_ptr)
            block = 3
            continue
        case 16: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_Newton_Raphson(_ v_a: Int32, _ v_ord: Int32, _ v_r: Int32) -> Int32 {
    var v_add: Double = 0
    var v_add19: Double = 0
    var v_add25: Double = 0
    var v_conv10: Double = 0
    var v_count_0: Int32 = 0
    var v_dec: Int32 = 0
    var v_error_0: Double = 0
    var v_error_1: Double = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc27: Int32 = 0
    var v_inc31: Int32 = 0
    var v_inc40: Int32 = 0
    var v_k_0: Int32 = 0
    var v_p_0: Double = 0
    var v_pp_0: Double = 0
    var v_retval_0: Int32 = 0
    var v_sub: Int32 = 0
    var v_value38: Double = 0
    var v_value4: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_mul: Int32 = v_ord &* 8
            v_value4 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            v_i_0 = 0
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_i_0 < v_ord
            if v_cmp {
                block = 2
                continue
            }
            (v_count_0, v_error_0) = (0, Double(bitPattern: 4607182418800017408))
            block = 3
            continue
        case 2: // for.body
            let v_arrayidx: Int32 = (v_r) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value15: Float = load(v_arrayidx, Float.self)
            let v_conv: Double = Double(v_value15)
            let v_arrayidx1: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_i_0) &* 8)
            store(v_arrayidx1, Double(v_conv))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 1
            continue
        case 3: // while.cond
            let v_cmp2: Bool = v_error_0 > Double(bitPattern: 4307583784117748259)
            if v_cmp2 {
                (v_error_1, v_i_1) = (Double(bitPattern: 0), 0)
                block = 4
                continue
            }
            v_i_2 = 0
            block = 11
            continue
        case 4: // for.cond4
            let v_cmp5: Bool = v_i_1 < v_ord
            if v_cmp5 {
                block = 5
                continue
            }
            block = 9
            continue
        case 5: // for.body7
            let v_arrayidx8: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_i_1) &* 8)
            v_value38 = load(v_arrayidx8, Double.self)
            let v_arrayidx9: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_ord) &* 4)
            let v_value40: Float = load(v_arrayidx9, Float.self)
            v_conv10 = Double(v_value40)
            v_sub = v_ord &- 1
            (v_k_0, v_pp_0, v_p_0) = (v_sub, Double(bitPattern: 0), v_conv10)
            block = 6
            continue
        case 6: // for.cond11
            let v_cmp12: Bool = v_k_0 >= 0
            if v_cmp12 {
                block = 7
                continue
            }
            block = 8
            continue
        case 7: // for.body14
            let v_mul15: Double = v_pp_0 * v_value38
            v_add = v_mul15 + v_p_0
            let v_mul16: Double = v_p_0 * v_value38
            let v_arrayidx17: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value57: Float = load(v_arrayidx17, Float.self)
            let v_conv18: Double = Double(v_value57)
            v_add19 = v_mul16 + v_conv18
            v_dec = v_k_0 &+ -1
            (v_k_0, v_pp_0, v_p_0) = (v_dec, v_add, v_add19)
            block = 6
            continue
        case 8: // for.end21
            let v_div: Double = v_p_0 / v_pp_0
            let v_arrayidx22: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_i_1) &* 8)
            let v_value62: Double = load(v_arrayidx22, Double.self)
            let v_sub23: Double = v_value62 - v_div
            store(v_arrayidx22, Double(v_sub23))
            let v_mul24: Double = v_div * v_div
            v_add25 = v_error_1 + v_mul24
            v_inc27 = v_i_1 &+ 1
            (v_error_1, v_i_1) = (v_add25, v_inc27)
            block = 4
            continue
        case 9: // for.end28
            let v_cmp29: Bool = v_count_0 > 40
            if v_cmp29 {
                v_retval_0 = -1
                block = 13
                continue
            }
            block = 10
            continue
        case 10: // if.end
            v_inc31 = v_count_0 &+ 1
            (v_count_0, v_error_0) = (v_inc31, v_error_1)
            block = 3
            continue
        case 11: // for.cond32
            let v_cmp33: Bool = v_i_2 < v_ord
            if v_cmp33 {
                block = 12
                continue
            }
            v_retval_0 = 0
            block = 13
            continue
        case 12: // for.body35
            let v_arrayidx36: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_i_2) &* 8)
            let v_value77: Double = load(v_arrayidx36, Double.self)
            let v_conv37: Float = Float(v_value77)
            let v_arrayidx38: Int32 = (v_r) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx38, Float(v_conv37))
            v_inc40 = v_i_2 &+ 1
            v_i_2 = v_inc40
            block = 11
            continue
        case 13: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_cheby(_ v_g: Int32, _ v_ord: Int32) -> Void {
    var v_dec: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_j_0: Int32 = 0
    let v_arrayidx: Int32 = (v_g)
    let v_value3: Float = load(v_arrayidx, Float.self)
    let v_mul: Float = v_value3 * Float(bitPattern: 1056964608)
    store(v_arrayidx, Float(v_mul))
    v_i_0 = 2
    loop1: while true {
        let v_cmp: Bool = v_i_0 <= v_ord
        if v_cmp {
            v_j_0 = v_ord
            loop2: while true {
                let v_cmp2: Bool = v_j_0 >= v_i_0
                if v_cmp2 {
                    let v_arrayidx4: Int32 = (v_g) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value22: Float = load(v_arrayidx4, Float.self)
                    let v_sub: Int32 = v_j_0 &- 2
                    let v_arrayidx5: Int32 = (v_g) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
                    let v_value25: Float = load(v_arrayidx5, Float.self)
                    let v_sub6: Float = v_value25 - v_value22
                    store(v_arrayidx5, Float(v_sub6))
                    let v_arrayidx7: Int32 = (v_g) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value29: Float = load(v_arrayidx7, Float.self)
                    let v_arrayidx8: Int32 = (v_g) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value31: Float = load(v_arrayidx8, Float.self)
                    let v_add: Float = v_value31 + v_value29
                    store(v_arrayidx8, Float(v_add))
                    v_dec = v_j_0 &+ -1
                    v_j_0 = v_dec
                    continue loop2
                } else {
                    break loop2
                }
            }
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_comp(_ v_a: Int32, _ v_b: Int32) -> Int32 {
    let v_value2: Float = load(v_a, Float.self)
    let v_value3: Float = load(v_b, Float.self)
    let v_cmp: Bool = v_value2 < v_value3
    let v_conv: Int32 = v_cmp ? 1 : 0
    let v_value6: Float = load(v_a, Float.self)
    let v_value7: Float = load(v_b, Float.self)
    let v_cmp1: Bool = v_value6 > v_value7
    let v_conv2: Int32 = v_cmp1 ? 1 : 0
    let v_sub: Int32 = v_conv &- v_conv2
    return v_sub
}

@_spi(Port) public func watch_vorbis_lpc_to_lsp(_ v_lpc: Int32, _ v_lsp: Int32, _ v_m: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_i_6: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc29: Int32 = 0
    var v_inc42: Int32 = 0
    var v_inc54: Int32 = 0
    var v_inc66: Int32 = 0
    var v_inc82: Int32 = 0
    var v_inc95: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shr10: Int32 = 0
    var v_shr9: Int32 = 0
    var v_value10: Int32 = 0
    var v_value13: Int32 = 0
    var v_value16: Int32 = 0
    var v_value7: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_add: Int32 = v_m &+ 1
    let v_shr: Int32 = v_add >> 1
    let v_add1: Int32 = v_shr &+ 1
    let v_mul: Int32 = 4 &* v_add1
    v_value7 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    let v_add2: Int32 = v_shr &+ 1
    let v_mul3: Int32 = 4 &* v_add2
    v_value10 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul3)))
    let v_add4: Int32 = v_shr &+ 1
    let v_mul5: Int32 = 4 &* v_add4
    v_value13 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul5)))
    let v_add6: Int32 = v_shr &+ 1
    let v_mul7: Int32 = 4 &* v_add6
    v_value16 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul7)))
    let v_add8: Int32 = v_m &+ 1
    v_shr9 = v_add8 >> 1
    v_shr10 = v_m >> 1
    let v_arrayidx: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_shr9) &* 4)
    store(v_arrayidx, Float(Float(bitPattern: 1065353216)))
    v_i_0 = 1
    loop1: while true {
        let v_cmp: Bool = v_i_0 <= v_shr9
        if v_cmp {
            let v_sub: Int32 = v_i_0 &- 1
            let v_arrayidx11: Int32 = (v_lpc) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            let v_value33: Float = load(v_arrayidx11, Float.self)
            let v_sub12: Int32 = v_m &- v_i_0
            let v_arrayidx13: Int32 = (v_lpc) &+ (Int32(truncatingIfNeeded: v_sub12) &* 4)
            let v_value36: Float = load(v_arrayidx13, Float.self)
            let v_add14: Float = v_value33 + v_value36
            let v_sub15: Int32 = v_shr9 &- v_i_0
            let v_arrayidx16: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_sub15) &* 4)
            store(v_arrayidx16, Float(v_add14))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_arrayidx17: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_shr10) &* 4)
    store(v_arrayidx17, Float(Float(bitPattern: 1065353216)))
    v_i_1 = 1
    loop4: while true {
        let v_cmp19: Bool = v_i_1 <= v_shr10
        if v_cmp19 {
            let v_sub21: Int32 = v_i_1 &- 1
            let v_arrayidx22: Int32 = (v_lpc) &+ (Int32(truncatingIfNeeded: v_sub21) &* 4)
            let v_value54: Float = load(v_arrayidx22, Float.self)
            let v_sub23: Int32 = v_m &- v_i_1
            let v_arrayidx24: Int32 = (v_lpc) &+ (Int32(truncatingIfNeeded: v_sub23) &* 4)
            let v_value57: Float = load(v_arrayidx24, Float.self)
            let v_sub25: Float = v_value54 - v_value57
            let v_sub26: Int32 = v_shr10 &- v_i_1
            let v_arrayidx27: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_sub26) &* 4)
            store(v_arrayidx27, Float(v_sub25))
            v_inc29 = v_i_1 &+ 1
            v_i_1 = v_inc29
            continue loop4
        } else {
            break loop4
        }
    }
    let v_cmp31: Bool = v_shr9 > v_shr10
    if v_cmp31 {
        v_i_2 = 2
        loop7: while true {
            let v_cmp33: Bool = v_i_2 <= v_shr10
            if v_cmp33 {
                let v_sub35: Int32 = v_shr10 &- v_i_2
                let v_add36: Int32 = v_sub35 &+ 2
                let v_arrayidx37: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_add36) &* 4)
                let v_value76: Float = load(v_arrayidx37, Float.self)
                let v_sub38: Int32 = v_shr10 &- v_i_2
                let v_arrayidx39: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_sub38) &* 4)
                let v_value79: Float = load(v_arrayidx39, Float.self)
                let v_add40: Float = v_value79 + v_value76
                store(v_arrayidx39, Float(v_add40))
                v_inc42 = v_i_2 &+ 1
                v_i_2 = v_inc42
                continue loop7
            } else {
                break loop7
            }
        }
    } else {
        v_i_3 = 1
        loop9: while true {
            let v_cmp45: Bool = v_i_3 <= v_shr9
            if v_cmp45 {
                let v_sub47: Int32 = v_shr9 &- v_i_3
                let v_add48: Int32 = v_sub47 &+ 1
                let v_arrayidx49: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_add48) &* 4)
                let v_value92: Float = load(v_arrayidx49, Float.self)
                let v_sub50: Int32 = v_shr9 &- v_i_3
                let v_arrayidx51: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_sub50) &* 4)
                let v_value95: Float = load(v_arrayidx51, Float.self)
                let v_sub52: Float = v_value95 - v_value92
                store(v_arrayidx51, Float(v_sub52))
                v_inc54 = v_i_3 &+ 1
                v_i_3 = v_inc54
                continue loop9
            } else {
                v_i_4 = 1
                break loop9
            }
        }
        loop11: while true {
            let v_cmp57: Bool = v_i_4 <= v_shr10
            if v_cmp57 {
                let v_sub59: Int32 = v_shr10 &- v_i_4
                let v_add60: Int32 = v_sub59 &+ 1
                let v_arrayidx61: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_add60) &* 4)
                let v_value107: Float = load(v_arrayidx61, Float.self)
                let v_sub62: Int32 = v_shr10 &- v_i_4
                let v_arrayidx63: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_sub62) &* 4)
                let v_value110: Float = load(v_arrayidx63, Float.self)
                let v_add64: Float = v_value110 + v_value107
                store(v_arrayidx63, Float(v_add64))
                v_inc66 = v_i_4 &+ 1
                v_i_4 = v_inc66
                continue loop11
            } else {
                break loop11
            }
        }
    }
    watch_cheby(v_value7, v_shr9)
    watch_cheby(v_value10, v_shr10)
    let v_call: Int32 = watch_Laguerre_With_Deflation(v_value7, v_shr9, v_value13)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        v_retval_0 = -1
    } else {
        let v_call68: Int32 = watch_Laguerre_With_Deflation(v_value10, v_shr10, v_value16)
        let v_tobool69: Bool = v_call68 != 0
        if v_tobool69 {
            v_retval_0 = -1
        } else {
            _ = watch_Newton_Raphson(v_value7, v_shr9, v_value13)
            _ = watch_Newton_Raphson(v_value10, v_shr10, v_value16)
            watch_qsort(v_value13, v_shr9, 4, Int32(truncatingIfNeeded: unsafeBitCast(watch_comp as @convention(c) (Int32, Int32) -> Int32, to: Int.self)))
            watch_qsort(v_value16, v_shr10, 4, Int32(truncatingIfNeeded: unsafeBitCast(watch_comp as @convention(c) (Int32, Int32) -> Int32, to: Int.self)))
            v_i_5 = 0
            loop16: while true {
                let v_cmp75: Bool = v_i_5 < v_shr9
                if v_cmp75 {
                    let v_arrayidx77: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
                    let v_value143: Float = load(v_arrayidx77, Float.self)
                    let v_conv: Double = Double(v_value143)
                    let v_value145: Double = watch_llvm_acos_f64(v_conv)
                    let v_conv78: Float = Float(v_value145)
                    let v_mul79: Int32 = v_i_5 &* 2
                    let v_arrayidx80: Int32 = (v_lsp) &+ (Int32(truncatingIfNeeded: v_mul79) &* 4)
                    store(v_arrayidx80, Float(v_conv78))
                    v_inc82 = v_i_5 &+ 1
                    v_i_5 = v_inc82
                    continue loop16
                } else {
                    v_i_6 = 0
                    break loop16
                }
            }
            loop18: while true {
                let v_cmp85: Bool = v_i_6 < v_shr10
                if v_cmp85 {
                    let v_arrayidx88: Int32 = (v_value16) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
                    let v_value158: Float = load(v_arrayidx88, Float.self)
                    let v_conv89: Double = Double(v_value158)
                    let v_value160: Double = watch_llvm_acos_f64(v_conv89)
                    let v_conv90: Float = Float(v_value160)
                    let v_mul91: Int32 = v_i_6 &* 2
                    let v_add92: Int32 = v_mul91 &+ 1
                    let v_arrayidx93: Int32 = (v_lsp) &+ (Int32(truncatingIfNeeded: v_add92) &* 4)
                    store(v_arrayidx93, Float(v_conv90))
                    v_inc95 = v_i_6 &+ 1
                    v_i_6 = v_inc95
                    continue loop18
                } else {
                    v_retval_0 = 0
                    break loop18
                }
            }
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_lsp_to_curve(_ v_curve: Int32, _ v_map: Int32, _ v_n: Int32, _ v_ln: Int32, _ v_lsp: Int32, _ v_m: Int32, _ v_amp: Float, _ v_ampoffset: Float) -> Void {
    var v_add: Int32 = 0
    var v_conv1: Float = 0
    var v_conv13: Float = 0
    var v_conv50: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc54: Int32 = 0
    var v_j_0: Int32 = 0
    var v_mul20: Float = 0
    var v_mul23: Float = 0
    var v_mul35: Float = 0
    var v_mul36: Float = 0
    var v_mul39: Float = 0
    var v_mul42: Float = 0
    var v_p_0: Float = 0
    var v_p_1: Float = 0
    var v_q_0: Float = 0
    var v_q_1: Float = 0
    var v_value38: Int32 = 0
    let v_conv: Double = Double(v_ln)
    let v_div: Double = Double(bitPattern: 4614256656552045848) / v_conv
    v_conv1 = Float(v_div)
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_m
        if v_cmp {
            let v_arrayidx: Int32 = (v_lsp) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value21: Float = load(v_arrayidx, Float.self)
            let v_conv3: Double = Double(v_value21)
            let v_value23: Double = watch_llvm_cos_f64(v_conv3)
            let v_mul: Double = Double(bitPattern: 4611686018427387904) * v_value23
            let v_conv4: Float = Float(v_mul)
            let v_arrayidx5: Int32 = (v_lsp) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx5, Float(v_conv4))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            v_i_1 = 0
            break loop1
        }
    }
    loop3: while true {
        let v_cmp6: Bool = v_i_1 < v_n
        if v_cmp6 {
            let v_arrayidx8: Int32 = (v_map) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            v_value38 = load(v_arrayidx8, Int32.self)
            let v_conv9: Float = Float(v_value38)
            let v_mul10: Float = v_conv1 * v_conv9
            let v_conv11: Double = Double(v_mul10)
            let v_value42: Double = watch_llvm_cos_f64(v_conv11)
            let v_mul12: Double = Double(bitPattern: 4611686018427387904) * v_value42
            v_conv13 = Float(v_mul12)
            (v_j_0, v_p_0, v_q_0) = (1, Float(bitPattern: 1056964608), Float(bitPattern: 1056964608))
            loop5: while true {
                let v_cmp15: Bool = v_j_0 < v_m
                if v_cmp15 {
                    let v_sub: Int32 = v_j_0 &- 1
                    let v_arrayidx18: Int32 = (v_lsp) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
                    let v_value59: Float = load(v_arrayidx18, Float.self)
                    let v_sub19: Float = v_conv13 - v_value59
                    v_mul20 = v_q_0 * v_sub19
                    let v_arrayidx21: Int32 = (v_lsp) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value62: Float = load(v_arrayidx21, Float.self)
                    let v_sub22: Float = v_conv13 - v_value62
                    v_mul23 = v_p_0 * v_sub22
                    v_add = v_j_0 &+ 2
                    (v_j_0, v_p_0, v_q_0) = (v_add, v_mul23, v_mul20)
                    continue loop5
                } else {
                    break loop5
                }
            }
            let v_cmp26: Bool = v_j_0 == v_m
            if v_cmp26 {
                let v_sub28: Int32 = v_j_0 &- 1
                let v_arrayidx29: Int32 = (v_lsp) &+ (Int32(truncatingIfNeeded: v_sub28) &* 4)
                let v_value71: Float = load(v_arrayidx29, Float.self)
                let v_sub30: Float = v_conv13 - v_value71
                let v_mul31: Float = v_q_0 * v_sub30
                let v_mul32: Float = v_conv13 * v_conv13
                let v_sub33: Float = Float(bitPattern: 1082130432) - v_mul32
                let v_mul34: Float = v_p_0 * v_sub33
                v_mul35 = v_p_0 * v_mul34
                v_mul36 = v_mul31 * v_mul31
                (v_p_1, v_q_1) = (v_mul35, v_mul36)
            } else {
                let v_sub37: Float = Float(bitPattern: 1073741824) - v_conv13
                let v_mul38: Float = v_p_0 * v_sub37
                v_mul39 = v_p_0 * v_mul38
                let v_add40: Float = Float(bitPattern: 1073741824) + v_conv13
                let v_mul41: Float = v_q_0 * v_add40
                v_mul42 = v_q_0 * v_mul41
                (v_p_1, v_q_1) = (v_mul39, v_mul42)
            }
            let v_conv43: Double = Double(v_amp)
            let v_add44: Float = v_p_1 + v_q_1
            let v_conv45: Double = Double(v_add44)
            let v_value93: Double = watch_llvm_sqrt_f64(v_conv45)
            let v_div46: Double = v_conv43 / v_value93
            let v_conv47: Double = Double(v_ampoffset)
            let v_sub48: Double = v_div46 - v_conv47
            let v_mul49: Double = v_sub48 * Double(bitPattern: 4592960357227560960)
            let v_value99: Double = watch_llvm_exp_f64(v_mul49)
            v_conv50 = Float(v_value99)
            let v_arrayidx51: Int32 = (v_curve) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value103: Float = load(v_arrayidx51, Float.self)
            let v_mul52: Float = v_value103 * v_conv50
            store(v_arrayidx51, Float(v_mul52))
            v_i_2 = v_i_1
            loop11: while true {
                v_inc54 = v_i_2 &+ 1
                let v_arrayidx55: Int32 = (v_map) &+ (Int32(truncatingIfNeeded: v_inc54) &* 4)
                let v_value110: Int32 = load(v_arrayidx55, Int32.self)
                let v_cmp56: Bool = v_value110 == v_value38
                if v_cmp56 {
                    let v_arrayidx59: Int32 = (v_curve) &+ (Int32(truncatingIfNeeded: v_inc54) &* 4)
                    let v_value114: Float = load(v_arrayidx59, Float.self)
                    let v_mul60: Float = v_value114 * v_conv50
                    store(v_arrayidx59, Float(v_mul60))
                    v_i_2 = v_inc54
                    continue loop11
                } else {
                    v_i_1 = v_inc54
                    break loop11
                }
            }
            continue loop3
        } else {
            break loop3
        }
    }
    return
}

#endif
