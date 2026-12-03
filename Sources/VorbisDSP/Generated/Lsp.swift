// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/lsp.c
extension Kernel {
    func port_Laguerre_With_Deflation(_ v_a: Int64, _ v_ord: Int32, _ v_r: Int64) throws -> Int32 {
        var v_add16: Double = 0
        var v_add18: Double = 0
        var v_add22: Double = 0
        var v_dec: Int32 = 0
        var v_dec82: Int32 = 0
        var v_dec85: Int32 = 0
        var v_defl_0: Int64 = 0
        var v_denom_0: Double = 0
        var v_denom_1: Double = 0
        var v_denom_2: Double = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_incdec_ptr: Int64 = 0
        var v_m_0: Int32 = 0
        var v_mul35: Double = 0
        var v_new_0: Double = 0
        var v_p_0: Double = 0
        var v_pp_0: Double = 0
        var v_ppp_0: Double = 0
        var v_retval_0: Int32 = 0
        var v_sub55: Double = 0
        var v_value38: Double = 0
        var v_value6: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_add: Int32 = v_ord &+ 1
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_mul: Int64 = 8 &* v_conv
                v_value6 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value6)
                v_i_0 = 0
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_i_0 <= v_ord
                if v_cmp {
                    block = 2
                    continue
                }
                (v_m_0, v_defl_0) = (v_ord, v_value6)
                block = 3
                continue
            case 2: // for.body
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value18: Float = try load(v_arrayidx, Float.self)
                let v_conv2: Double = Double(v_value18)
                let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx4: Int64 = try displaced(v_value6, addOffset(0, scaled(Int64(v_idxprom3), 8)))
                try store(v_arrayidx4, Double(v_conv2))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 3: // for.cond5
                let v_cmp6: Bool = v_m_0 > 0
                if v_cmp6 {
                    v_new_0 = Double(bitPattern: 0)
                    block = 4
                    continue
                }
                v_retval_0 = 0
                block = 16
                continue
            case 4: // while.body
                let v_idxprom9: Int64 = Int64(truncatingIfNeeded: v_m_0)
                let v_arrayidx10: Int64 = try displaced(v_defl_0, addOffset(0, scaled(Int64(v_idxprom9), 8)))
                v_value38 = try load(v_arrayidx10, Double.self)
                (v_i_1, v_p_0, v_pp_0, v_ppp_0) = (v_m_0, v_value38, Double(bitPattern: 0), Double(bitPattern: 0))
                block = 5
                continue
            case 5: // for.cond11
                let v_cmp12: Bool = v_i_1 > 0
                if v_cmp12 {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // for.body14
                let v_mul15: Double = v_new_0 * v_ppp_0
                v_add16 = v_mul15 + v_pp_0
                let v_mul17: Double = v_new_0 * v_pp_0
                v_add18 = v_mul17 + v_p_0
                let v_mul19: Double = v_new_0 * v_p_0
                let v_sub: Int32 = v_i_1 &- 1
                let v_idxprom20: Int64 = Int64(truncatingIfNeeded: v_sub)
                let v_arrayidx21: Int64 = try displaced(v_defl_0, addOffset(0, scaled(Int64(v_idxprom20), 8)))
                let v_value59: Double = try load(v_arrayidx21, Double.self)
                v_add22 = v_mul19 + v_value59
                v_dec = v_i_1 &+ -1
                (v_i_1, v_p_0, v_pp_0, v_ppp_0) = (v_dec, v_add22, v_add18, v_add16)
                block = 5
                continue
            case 7: // for.end24
                let v_sub25: Int32 = v_m_0 &- 1
                let v_conv26: Double = Double(v_sub25)
                let v_sub27: Int32 = v_m_0 &- 1
                let v_conv28: Double = Double(v_sub27)
                let v_mul29: Double = v_conv28 * v_pp_0
                let v_mul30: Double = v_mul29 * v_pp_0
                let v_conv31: Double = Double(v_m_0)
                let v_mul32: Double = v_conv31 * v_p_0
                let v_mul33: Double = v_mul32 * v_ppp_0
                let v_sub34: Double = v_mul30 - v_mul33
                v_mul35 = v_conv26 * v_sub34
                let v_cmp36: Bool = v_mul35 < Double(bitPattern: 0)
                if v_cmp36 {
                    v_retval_0 = -1
                    block = 16
                    continue
                }
                block = 8
                continue
            case 8: // if.end
                let v_cmp38: Bool = v_pp_0 > Double(bitPattern: 0)
                if v_cmp38 {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then40
                let v_call: Double = try port_sqrt(v_mul35)
                let v_add41: Double = v_pp_0 + v_call
                let v_cmp42: Bool = v_add41 < Double(bitPattern: 4517329193108106637)
                v_denom_0 = v_cmp42 ? Double(bitPattern: 4517329193108106637) : v_add41
                v_denom_2 = v_denom_0
                block = 11
                continue
            case 10: // if.else
                let v_call46: Double = try port_sqrt(v_mul35)
                let v_sub47: Double = v_pp_0 - v_call46
                let v_cmp48: Bool = v_sub47 > Double(bitPattern: 13740701229962882445)
                v_denom_1 = v_cmp48 ? Double(bitPattern: 13740701229962882445) : v_sub47
                v_denom_2 = v_denom_1
                block = 11
                continue
            case 11: // if.end52
                let v_conv53: Double = Double(v_m_0)
                let v_mul54: Double = v_conv53 * v_p_0
                let v_div: Double = v_mul54 / v_denom_2
                v_sub55 = v_new_0 - v_div
                let v_cmp56: Bool = v_div < Double(bitPattern: 0)
                let v_mul59: Double = v_div * Double(bitPattern: 13830554455654793216)
                let v_delta_0: Double = v_cmp56 ? v_mul59 : v_div
                let v_div61: Double = v_delta_0 / v_sub55
                let v_value98: Double = try port_llvm_fabs_f64(v_div61)
                let v_cmp62: Bool = v_value98 < Double(bitPattern: 4442235333156365461)
                if v_cmp62 {
                    block = 12
                    continue
                }
                v_new_0 = v_sub55
                block = 4
                continue
            case 12: // while.end
                let v_conv66: Float = Float(v_sub55)
                let v_sub67: Int32 = v_m_0 &- 1
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_sub67)
                let v_arrayidx69: Int64 = try displaced(v_r, addOffset(0, scaled(Int64(v_idxprom68), 4)))
                try store(v_arrayidx69, Float(v_conv66))
                v_i_2 = v_m_0
                block = 13
                continue
            case 13: // for.cond70
                let v_cmp71: Bool = v_i_2 > 0
                if v_cmp71 {
                    block = 14
                    continue
                }
                block = 15
                continue
            case 14: // for.body73
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx75: Int64 = try displaced(v_defl_0, addOffset(0, scaled(Int64(v_idxprom74), 8)))
                let v_value117: Double = try load(v_arrayidx75, Double.self)
                let v_mul76: Double = v_sub55 * v_value117
                let v_sub77: Int32 = v_i_2 &- 1
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_sub77)
                let v_arrayidx79: Int64 = try displaced(v_defl_0, addOffset(0, scaled(Int64(v_idxprom78), 8)))
                let v_value122: Double = try load(v_arrayidx79, Double.self)
                let v_add80: Double = v_value122 + v_mul76
                try store(v_arrayidx79, Double(v_add80))
                v_dec82 = v_i_2 &+ -1
                v_i_2 = v_dec82
                block = 13
                continue
            case 15: // for.end83
                v_incdec_ptr = try displaced(v_defl_0, 8)
                v_dec85 = v_m_0 &+ -1
                (v_m_0, v_defl_0) = (v_dec85, v_incdec_ptr)
                block = 3
                continue
            case 16: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_Newton_Raphson(_ v_a: Int64, _ v_ord: Int32, _ v_r: Int64) throws -> Int32 {
        var v_add: Double = 0
        var v_add25: Double = 0
        var v_add32: Double = 0
        var v_conv15: Double = 0
        var v_count_0: Int32 = 0
        var v_dec: Int32 = 0
        var v_error_0: Double = 0
        var v_error_1: Double = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc34: Int32 = 0
        var v_inc38: Int32 = 0
        var v_inc49: Int32 = 0
        var v_k_0: Int32 = 0
        var v_p_0: Double = 0
        var v_pp_0: Double = 0
        var v_retval_0: Int32 = 0
        var v_sub: Int32 = 0
        var v_value42: Double = 0
        var v_value5: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_ord)
                let v_mul: Int64 = v_conv &* 8
                v_value5 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value5)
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
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_r, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value17: Float = try load(v_arrayidx, Float.self)
                let v_conv2: Double = Double(v_value17)
                let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx4: Int64 = try displaced(v_value5, addOffset(0, scaled(Int64(v_idxprom3), 8)))
                try store(v_arrayidx4, Double(v_conv2))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 3: // while.cond
                let v_cmp5: Bool = v_error_0 > Double(bitPattern: 4307583784117748259)
                if v_cmp5 {
                    (v_error_1, v_i_1) = (Double(bitPattern: 0), 0)
                    block = 4
                    continue
                }
                v_i_2 = 0
                block = 11
                continue
            case 4: // for.cond7
                let v_cmp8: Bool = v_i_1 < v_ord
                if v_cmp8 {
                    block = 5
                    continue
                }
                block = 9
                continue
            case 5: // for.body10
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx12: Int64 = try displaced(v_value5, addOffset(0, scaled(Int64(v_idxprom11), 8)))
                v_value42 = try load(v_arrayidx12, Double.self)
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_ord)
                let v_arrayidx14: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                let v_value45: Float = try load(v_arrayidx14, Float.self)
                v_conv15 = Double(v_value45)
                v_sub = v_ord &- 1
                (v_k_0, v_pp_0, v_p_0) = (v_sub, Double(bitPattern: 0), v_conv15)
                block = 6
                continue
            case 6: // for.cond16
                let v_cmp17: Bool = v_k_0 >= 0
                if v_cmp17 {
                    block = 7
                    continue
                }
                block = 8
                continue
            case 7: // for.body19
                let v_mul20: Double = v_pp_0 * v_value42
                v_add = v_mul20 + v_p_0
                let v_mul21: Double = v_p_0 * v_value42
                let v_idxprom22: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx23: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom22), 4)))
                let v_value63: Float = try load(v_arrayidx23, Float.self)
                let v_conv24: Double = Double(v_value63)
                v_add25 = v_mul21 + v_conv24
                v_dec = v_k_0 &+ -1
                (v_k_0, v_pp_0, v_p_0) = (v_dec, v_add, v_add25)
                block = 6
                continue
            case 8: // for.end27
                let v_div: Double = v_p_0 / v_pp_0
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx29: Int64 = try displaced(v_value5, addOffset(0, scaled(Int64(v_idxprom28), 8)))
                let v_value69: Double = try load(v_arrayidx29, Double.self)
                let v_sub30: Double = v_value69 - v_div
                try store(v_arrayidx29, Double(v_sub30))
                let v_mul31: Double = v_div * v_div
                v_add32 = v_error_1 + v_mul31
                v_inc34 = v_i_1 &+ 1
                (v_error_1, v_i_1) = (v_add32, v_inc34)
                block = 4
                continue
            case 9: // for.end35
                let v_cmp36: Bool = v_count_0 > 40
                if v_cmp36 {
                    v_retval_0 = -1
                    block = 13
                    continue
                }
                block = 10
                continue
            case 10: // if.end
                v_inc38 = v_count_0 &+ 1
                (v_count_0, v_error_0) = (v_inc38, v_error_1)
                block = 3
                continue
            case 11: // for.cond39
                let v_cmp40: Bool = v_i_2 < v_ord
                if v_cmp40 {
                    block = 12
                    continue
                }
                v_retval_0 = 0
                block = 13
                continue
            case 12: // for.body42
                let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx44: Int64 = try displaced(v_value5, addOffset(0, scaled(Int64(v_idxprom43), 8)))
                let v_value85: Double = try load(v_arrayidx44, Double.self)
                let v_conv45: Float = Float(v_value85)
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx47: Int64 = try displaced(v_r, addOffset(0, scaled(Int64(v_idxprom46), 4)))
                try store(v_arrayidx47, Float(v_conv45))
                v_inc49 = v_i_2 &+ 1
                v_i_2 = v_inc49
                block = 11
                continue
            case 13: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_cheby(_ v_g: Int64, _ v_ord: Int32) throws -> Void {
        var v_dec: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_j_0: Int32 = 0
        let v_arrayidx: Int64 = try displaced(v_g, 0)
        let v_value3: Float = try load(v_arrayidx, Float.self)
        let v_mul: Float = v_value3 * Float(bitPattern: 1056964608)
        try store(v_arrayidx, Float(v_mul))
        v_i_0 = 2
        loop1: while true {
            let v_cmp: Bool = v_i_0 <= v_ord
            if v_cmp {
                v_j_0 = v_ord
                loop2: while true {
                    let v_cmp2: Bool = v_j_0 >= v_i_0
                    if v_cmp2 {
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx4: Int64 = try displaced(v_g, addOffset(0, scaled(Int64(v_idxprom), 4)))
                        let v_value23: Float = try load(v_arrayidx4, Float.self)
                        let v_sub: Int32 = v_j_0 &- 2
                        let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_sub)
                        let v_arrayidx6: Int64 = try displaced(v_g, addOffset(0, scaled(Int64(v_idxprom5), 4)))
                        let v_value27: Float = try load(v_arrayidx6, Float.self)
                        let v_sub7: Float = v_value27 - v_value23
                        try store(v_arrayidx6, Float(v_sub7))
                        let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx9: Int64 = try displaced(v_g, addOffset(0, scaled(Int64(v_idxprom8), 4)))
                        let v_value32: Float = try load(v_arrayidx9, Float.self)
                        let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx11: Int64 = try displaced(v_g, addOffset(0, scaled(Int64(v_idxprom10), 4)))
                        let v_value35: Float = try load(v_arrayidx11, Float.self)
                        let v_add: Float = v_value35 + v_value32
                        try store(v_arrayidx11, Float(v_add))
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

    func port_comp(_ v_a: Int64, _ v_b: Int64) throws -> Int32 {
        let v_value2: Float = try load(v_a, Float.self)
        let v_value3: Float = try load(v_b, Float.self)
        let v_cmp: Bool = v_value2 < v_value3
        let v_conv: Int32 = v_cmp ? 1 : 0
        let v_value6: Float = try load(v_a, Float.self)
        let v_value7: Float = try load(v_b, Float.self)
        let v_cmp1: Bool = v_value6 > v_value7
        let v_conv2: Int32 = v_cmp1 ? 1 : 0
        let v_sub: Int32 = v_conv &- v_conv2
        return v_sub
    }

    @_spi(Port) public func port_vorbis_lpc_to_lsp(_ v_lpc: Int64, _ v_lsp: Int64, _ v_m: Int32) throws -> Int32 {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_i_6: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc111: Int32 = 0
        var v_inc127: Int32 = 0
        var v_inc41: Int32 = 0
        var v_inc58: Int32 = 0
        var v_inc73: Int32 = 0
        var v_inc88: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_shr12: Int32 = 0
        var v_shr13: Int32 = 0
        var v_value12: Int64 = 0
        var v_value16: Int64 = 0
        var v_value20: Int64 = 0
        var v_value8: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_add: Int32 = v_m &+ 1
        let v_shr: Int32 = v_add >> 1
        let v_add1: Int32 = v_shr &+ 1
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_add1)
        let v_mul: Int64 = 4 &* v_conv
        v_value8 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value8)
        let v_add2: Int32 = v_shr &+ 1
        let v_conv3: Int64 = Int64(truncatingIfNeeded: v_add2)
        let v_mul4: Int64 = 4 &* v_conv3
        v_value12 = try allocate(scaled(Int64(v_mul4), 1))
        stack.append(v_value12)
        let v_add5: Int32 = v_shr &+ 1
        let v_conv6: Int64 = Int64(truncatingIfNeeded: v_add5)
        let v_mul7: Int64 = 4 &* v_conv6
        v_value16 = try allocate(scaled(Int64(v_mul7), 1))
        stack.append(v_value16)
        let v_add8: Int32 = v_shr &+ 1
        let v_conv9: Int64 = Int64(truncatingIfNeeded: v_add8)
        let v_mul10: Int64 = 4 &* v_conv9
        v_value20 = try allocate(scaled(Int64(v_mul10), 1))
        stack.append(v_value20)
        let v_add11: Int32 = v_m &+ 1
        v_shr12 = v_add11 >> 1
        v_shr13 = v_m >> 1
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_shr12)
        let v_arrayidx: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom), 4)))
        try store(v_arrayidx, Float(Float(bitPattern: 1065353216)))
        v_i_0 = 1
        loop1: while true {
            let v_cmp: Bool = v_i_0 <= v_shr12
            if v_cmp {
                let v_sub: Int32 = v_i_0 &- 1
                let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_sub)
                let v_arrayidx16: Int64 = try displaced(v_lpc, addOffset(0, scaled(Int64(v_idxprom15), 4)))
                let v_value39: Float = try load(v_arrayidx16, Float.self)
                let v_sub17: Int32 = v_m &- v_i_0
                let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_sub17)
                let v_arrayidx19: Int64 = try displaced(v_lpc, addOffset(0, scaled(Int64(v_idxprom18), 4)))
                let v_value43: Float = try load(v_arrayidx19, Float.self)
                let v_add20: Float = v_value39 + v_value43
                let v_sub21: Int32 = v_shr12 &- v_i_0
                let v_idxprom22: Int64 = Int64(truncatingIfNeeded: v_sub21)
                let v_arrayidx23: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom22), 4)))
                try store(v_arrayidx23, Float(v_add20))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_shr13)
        let v_arrayidx25: Int64 = try displaced(v_value12, addOffset(0, scaled(Int64(v_idxprom24), 4)))
        try store(v_arrayidx25, Float(Float(bitPattern: 1065353216)))
        v_i_1 = 1
        loop4: while true {
            let v_cmp27: Bool = v_i_1 <= v_shr13
            if v_cmp27 {
                let v_sub30: Int32 = v_i_1 &- 1
                let v_idxprom31: Int64 = Int64(truncatingIfNeeded: v_sub30)
                let v_arrayidx32: Int64 = try displaced(v_lpc, addOffset(0, scaled(Int64(v_idxprom31), 4)))
                let v_value64: Float = try load(v_arrayidx32, Float.self)
                let v_sub33: Int32 = v_m &- v_i_1
                let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_sub33)
                let v_arrayidx35: Int64 = try displaced(v_lpc, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                let v_value68: Float = try load(v_arrayidx35, Float.self)
                let v_sub36: Float = v_value64 - v_value68
                let v_sub37: Int32 = v_shr13 &- v_i_1
                let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_sub37)
                let v_arrayidx39: Int64 = try displaced(v_value12, addOffset(0, scaled(Int64(v_idxprom38), 4)))
                try store(v_arrayidx39, Float(v_sub36))
                v_inc41 = v_i_1 &+ 1
                v_i_1 = v_inc41
                continue loop4
            } else {
                break loop4
            }
        }
        let v_cmp43: Bool = v_shr12 > v_shr13
        if v_cmp43 {
            v_i_2 = 2
            loop7: while true {
                let v_cmp46: Bool = v_i_2 <= v_shr13
                if v_cmp46 {
                    let v_sub49: Int32 = v_shr13 &- v_i_2
                    let v_add50: Int32 = v_sub49 &+ 2
                    let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_add50)
                    let v_arrayidx52: Int64 = try displaced(v_value12, addOffset(0, scaled(Int64(v_idxprom51), 4)))
                    let v_value89: Float = try load(v_arrayidx52, Float.self)
                    let v_sub53: Int32 = v_shr13 &- v_i_2
                    let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_sub53)
                    let v_arrayidx55: Int64 = try displaced(v_value12, addOffset(0, scaled(Int64(v_idxprom54), 4)))
                    let v_value93: Float = try load(v_arrayidx55, Float.self)
                    let v_add56: Float = v_value93 + v_value89
                    try store(v_arrayidx55, Float(v_add56))
                    v_inc58 = v_i_2 &+ 1
                    v_i_2 = v_inc58
                    continue loop7
                } else {
                    break loop7
                }
            }
        } else {
            v_i_3 = 1
            loop9: while true {
                let v_cmp61: Bool = v_i_3 <= v_shr12
                if v_cmp61 {
                    let v_sub64: Int32 = v_shr12 &- v_i_3
                    let v_add65: Int32 = v_sub64 &+ 1
                    let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_add65)
                    let v_arrayidx67: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                    let v_value107: Float = try load(v_arrayidx67, Float.self)
                    let v_sub68: Int32 = v_shr12 &- v_i_3
                    let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_sub68)
                    let v_arrayidx70: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_idxprom69), 4)))
                    let v_value111: Float = try load(v_arrayidx70, Float.self)
                    let v_sub71: Float = v_value111 - v_value107
                    try store(v_arrayidx70, Float(v_sub71))
                    v_inc73 = v_i_3 &+ 1
                    v_i_3 = v_inc73
                    continue loop9
                } else {
                    v_i_4 = 1
                    break loop9
                }
            }
            loop11: while true {
                let v_cmp76: Bool = v_i_4 <= v_shr13
                if v_cmp76 {
                    let v_sub79: Int32 = v_shr13 &- v_i_4
                    let v_add80: Int32 = v_sub79 &+ 1
                    let v_idxprom81: Int64 = Int64(truncatingIfNeeded: v_add80)
                    let v_arrayidx82: Int64 = try displaced(v_value12, addOffset(0, scaled(Int64(v_idxprom81), 4)))
                    let v_value124: Float = try load(v_arrayidx82, Float.self)
                    let v_sub83: Int32 = v_shr13 &- v_i_4
                    let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_sub83)
                    let v_arrayidx85: Int64 = try displaced(v_value12, addOffset(0, scaled(Int64(v_idxprom84), 4)))
                    let v_value128: Float = try load(v_arrayidx85, Float.self)
                    let v_add86: Float = v_value128 + v_value124
                    try store(v_arrayidx85, Float(v_add86))
                    v_inc88 = v_i_4 &+ 1
                    v_i_4 = v_inc88
                    continue loop11
                } else {
                    break loop11
                }
            }
        }
        try port_cheby(v_value8, v_shr12)
        try port_cheby(v_value12, v_shr13)
        let v_call: Int32 = try port_Laguerre_With_Deflation(v_value8, v_shr12, v_value16)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            v_retval_0 = -1
        } else {
            let v_call90: Int32 = try port_Laguerre_With_Deflation(v_value12, v_shr13, v_value20)
            let v_tobool91: Bool = v_call90 != 0
            if v_tobool91 {
                v_retval_0 = -1
            } else {
                _ = try port_Newton_Raphson(v_value8, v_shr12, v_value16)
                _ = try port_Newton_Raphson(v_value12, v_shr13, v_value20)
                let v_conv96: Int64 = Int64(truncatingIfNeeded: v_shr12)
                try port_qsort(v_value16, v_conv96, 4, -103)
                let v_conv97: Int64 = Int64(truncatingIfNeeded: v_shr13)
                try port_qsort(v_value20, v_conv97, 4, -103)
                v_i_5 = 0
                loop16: while true {
                    let v_cmp99: Bool = v_i_5 < v_shr12
                    if v_cmp99 {
                        let v_idxprom102: Int64 = Int64(truncatingIfNeeded: v_i_5)
                        let v_arrayidx103: Int64 = try displaced(v_value16, addOffset(0, scaled(Int64(v_idxprom102), 4)))
                        let v_value164: Float = try load(v_arrayidx103, Float.self)
                        let v_conv104: Double = Double(v_value164)
                        let v_call105: Double = try port_acos(v_conv104)
                        let v_conv106: Float = Float(v_call105)
                        let v_mul107: Int32 = v_i_5 &* 2
                        let v_idxprom108: Int64 = Int64(truncatingIfNeeded: v_mul107)
                        let v_arrayidx109: Int64 = try displaced(v_lsp, addOffset(0, scaled(Int64(v_idxprom108), 4)))
                        try store(v_arrayidx109, Float(v_conv106))
                        v_inc111 = v_i_5 &+ 1
                        v_i_5 = v_inc111
                        continue loop16
                    } else {
                        v_i_6 = 0
                        break loop16
                    }
                }
                loop18: while true {
                    let v_cmp114: Bool = v_i_6 < v_shr13
                    if v_cmp114 {
                        let v_idxprom117: Int64 = Int64(truncatingIfNeeded: v_i_6)
                        let v_arrayidx118: Int64 = try displaced(v_value20, addOffset(0, scaled(Int64(v_idxprom117), 4)))
                        let v_value181: Float = try load(v_arrayidx118, Float.self)
                        let v_conv119: Double = Double(v_value181)
                        let v_call120: Double = try port_acos(v_conv119)
                        let v_conv121: Float = Float(v_call120)
                        let v_mul122: Int32 = v_i_6 &* 2
                        let v_add123: Int32 = v_mul122 &+ 1
                        let v_idxprom124: Int64 = Int64(truncatingIfNeeded: v_add123)
                        let v_arrayidx125: Int64 = try displaced(v_lsp, addOffset(0, scaled(Int64(v_idxprom124), 4)))
                        try store(v_arrayidx125, Float(v_conv121))
                        v_inc127 = v_i_6 &+ 1
                        v_i_6 = v_inc127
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

    @_spi(Port) public func port_vorbis_lsp_to_curve(_ v_curve: Int64, _ v_map: Int64, _ v_n: Int32, _ v_ln: Int32, _ v_lsp: Int64, _ v_m: Int32, _ v_amp: Float, _ v_ampoffset: Float) throws -> Void {
        var v_add: Int32 = 0
        var v_conv1: Float = 0
        var v_conv16: Float = 0
        var v_conv58: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc63: Int32 = 0
        var v_j_0: Int32 = 0
        var v_mul24: Float = 0
        var v_mul28: Float = 0
        var v_mul41: Float = 0
        var v_mul42: Float = 0
        var v_mul45: Float = 0
        var v_mul48: Float = 0
        var v_p_0: Float = 0
        var v_p_1: Float = 0
        var v_q_0: Float = 0
        var v_q_1: Float = 0
        var v_value41: Int32 = 0
        let v_conv: Double = Double(v_ln)
        let v_div: Double = Double(bitPattern: 4614256656552045848) / v_conv
        v_conv1 = Float(v_div)
        v_i_0 = 0
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_m
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_lsp, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value22: Float = try load(v_arrayidx, Float.self)
                let v_conv3: Double = Double(v_value22)
                let v_call: Double = try port_cos(v_conv3)
                let v_mul: Double = Double(bitPattern: 4611686018427387904) * v_call
                let v_conv4: Float = Float(v_mul)
                let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx6: Int64 = try displaced(v_lsp, addOffset(0, scaled(Int64(v_idxprom5), 4)))
                try store(v_arrayidx6, Float(v_conv4))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                v_i_1 = 0
                break loop1
            }
        }
        loop3: while true {
            let v_cmp7: Bool = v_i_1 < v_n
            if v_cmp7 {
                let v_idxprom9: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx10: Int64 = try displaced(v_map, addOffset(0, scaled(Int64(v_idxprom9), 4)))
                v_value41 = try load(v_arrayidx10, Int32.self)
                let v_conv11: Float = Float(v_value41)
                let v_mul12: Float = v_conv1 * v_conv11
                let v_conv13: Double = Double(v_mul12)
                let v_call14: Double = try port_cos(v_conv13)
                let v_mul15: Double = Double(bitPattern: 4611686018427387904) * v_call14
                v_conv16 = Float(v_mul15)
                (v_j_0, v_p_0, v_q_0) = (1, Float(bitPattern: 1056964608), Float(bitPattern: 1056964608))
                loop5: while true {
                    let v_cmp18: Bool = v_j_0 < v_m
                    if v_cmp18 {
                        let v_sub: Int32 = v_j_0 &- 1
                        let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_sub)
                        let v_arrayidx22: Int64 = try displaced(v_lsp, addOffset(0, scaled(Int64(v_idxprom21), 4)))
                        let v_value63: Float = try load(v_arrayidx22, Float.self)
                        let v_sub23: Float = v_conv16 - v_value63
                        v_mul24 = v_q_0 * v_sub23
                        let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx26: Int64 = try displaced(v_lsp, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                        let v_value67: Float = try load(v_arrayidx26, Float.self)
                        let v_sub27: Float = v_conv16 - v_value67
                        v_mul28 = v_p_0 * v_sub27
                        v_add = v_j_0 &+ 2
                        (v_j_0, v_p_0, v_q_0) = (v_add, v_mul28, v_mul24)
                        continue loop5
                    } else {
                        break loop5
                    }
                }
                let v_cmp31: Bool = v_j_0 == v_m
                if v_cmp31 {
                    let v_sub33: Int32 = v_j_0 &- 1
                    let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_sub33)
                    let v_arrayidx35: Int64 = try displaced(v_lsp, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                    let v_value77: Float = try load(v_arrayidx35, Float.self)
                    let v_sub36: Float = v_conv16 - v_value77
                    let v_mul37: Float = v_q_0 * v_sub36
                    let v_mul38: Float = v_conv16 * v_conv16
                    let v_sub39: Float = Float(bitPattern: 1082130432) - v_mul38
                    let v_mul40: Float = v_p_0 * v_sub39
                    v_mul41 = v_p_0 * v_mul40
                    v_mul42 = v_mul37 * v_mul37
                    (v_p_1, v_q_1) = (v_mul41, v_mul42)
                } else {
                    let v_sub43: Float = Float(bitPattern: 1073741824) - v_conv16
                    let v_mul44: Float = v_p_0 * v_sub43
                    v_mul45 = v_p_0 * v_mul44
                    let v_add46: Float = Float(bitPattern: 1073741824) + v_conv16
                    let v_mul47: Float = v_q_0 * v_add46
                    v_mul48 = v_q_0 * v_mul47
                    (v_p_1, v_q_1) = (v_mul45, v_mul48)
                }
                let v_conv49: Double = Double(v_amp)
                let v_add50: Float = v_p_1 + v_q_1
                let v_conv51: Double = Double(v_add50)
                let v_call52: Double = try port_sqrt(v_conv51)
                let v_div53: Double = v_conv49 / v_call52
                let v_conv54: Double = Double(v_ampoffset)
                let v_sub55: Double = v_div53 - v_conv54
                let v_mul56: Double = v_sub55 * Double(bitPattern: 4592960357227560960)
                let v_call57: Double = try port_exp(v_mul56)
                v_conv58 = Float(v_call57)
                let v_idxprom59: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx60: Int64 = try displaced(v_curve, addOffset(0, scaled(Int64(v_idxprom59), 4)))
                let v_value110: Float = try load(v_arrayidx60, Float.self)
                let v_mul61: Float = v_value110 * v_conv58
                try store(v_arrayidx60, Float(v_mul61))
                v_i_2 = v_i_1
                loop11: while true {
                    v_inc63 = v_i_2 &+ 1
                    let v_idxprom64: Int64 = Int64(truncatingIfNeeded: v_inc63)
                    let v_arrayidx65: Int64 = try displaced(v_map, addOffset(0, scaled(Int64(v_idxprom64), 4)))
                    let v_value118: Int32 = try load(v_arrayidx65, Int32.self)
                    let v_cmp66: Bool = v_value118 == v_value41
                    if v_cmp66 {
                        let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_inc63)
                        let v_arrayidx70: Int64 = try displaced(v_curve, addOffset(0, scaled(Int64(v_idxprom69), 4)))
                        let v_value123: Float = try load(v_arrayidx70, Float.self)
                        let v_mul71: Float = v_value123 * v_conv58
                        try store(v_arrayidx70, Float(v_mul71))
                        v_i_2 = v_inc63
                        continue loop11
                    } else {
                        v_i_1 = v_inc63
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
}
