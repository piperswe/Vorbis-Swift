// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/sharedbook.c
extension Kernel {
    func port__book_maptype1_quantvals(_ v_b: Int64) throws -> Int64 {
        var v_acc_0: Int64 = 0
        var v_acc1_0: Int64 = 0
        var v_acc1_1: Int64 = 0
        var v_dec: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc49: Int64 = 0
        var v_mul: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_spec_select: Int64 = 0
        var v_vals_1: Int64 = 0
        var v_vals_2: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_entries: Int64 = try displaced(v_b, 8)
                let v_value2: Int64 = try load(v_entries, Int64.self)
                let v_cmp: Bool = v_value2 < 1
                if v_cmp {
                    v_retval_0 = 0
                    block = 14
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_entries1: Int64 = try displaced(v_b, 8)
                let v_value9: Int64 = try load(v_entries1, Int64.self)
                let v_conv: Float = Float(v_value9)
                let v_conv2: Double = Double(v_conv)
                let v_dim: Int64 = try displaced(v_b, 0)
                let v_value13: Int64 = try load(v_dim, Int64.self)
                let v_conv3: Float = Float(v_value13)
                let v_div: Float = Float(bitPattern: 1065353216) / v_conv3
                let v_conv4: Double = Double(v_div)
                let v_call: Double = try port_pow(v_conv2, v_conv4)
                let v_value19: Double = try port_llvm_floor_f64(v_call)
                let v_conv5: Int64 = truncateInteger(v_value19, Int64.self)
                let v_cmp6: Bool = v_conv5 < 1
                v_spec_select = v_cmp6 ? 1 : v_conv5
                v_vals_1 = v_spec_select
                block = 2
                continue
            case 2: // while.body
                (v_acc_0, v_acc1_0, v_i_0) = (1, 1, 0)
                block = 3
                continue
            case 3: // for.cond
                let v_conv10: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_dim11: Int64 = try displaced(v_b, 0)
                let v_value40: Int64 = try load(v_dim11, Int64.self)
                let v_cmp12: Bool = v_conv10 < v_value40
                if v_cmp12 {
                    block = 4
                    continue
                }
                block = 6
                continue
            case 4: // for.body
                let v_entries14: Int64 = try displaced(v_b, 8)
                let v_value46: Int64 = try load(v_entries14, Int64.self)
                let v_div15: Int64 = try signedDivision(v_value46, v_vals_1, remainder: false)
                let v_cmp16: Bool = v_div15 < v_acc_0
                if v_cmp16 {
                    block = 6
                    continue
                }
                block = 5
                continue
            case 5: // if.end19
                v_mul = v_acc_0 &* v_vals_1
                let v_add: Int64 = v_vals_1 &+ 1
                let v_div20: Int64 = try signedDivision(9223372036854775807, v_add, remainder: false)
                let v_cmp21: Bool = v_div20 < v_acc1_0
                let v_add24: Int64 = v_vals_1 &+ 1
                let v_mul25: Int64 = v_acc1_0 &* v_add24
                v_acc1_1 = v_cmp21 ? 9223372036854775807 : v_mul25
                v_inc = v_i_0 &+ 1
                (v_acc_0, v_acc1_0, v_i_0) = (v_mul, v_acc1_1, v_inc)
                block = 3
                continue
            case 6: // for.end
                let v_conv27: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_dim28: Int64 = try displaced(v_b, 0)
                let v_value58: Int64 = try load(v_dim28, Int64.self)
                let v_cmp29: Bool = v_conv27 >= v_value58
                if v_cmp29 {
                    block = 7
                    continue
                }
                block = 9
                continue
            case 7: // land.lhs.true
                let v_entries31: Int64 = try displaced(v_b, 8)
                let v_value64: Int64 = try load(v_entries31, Int64.self)
                let v_cmp32: Bool = v_acc_0 <= v_value64
                if v_cmp32 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // land.lhs.true34
                let v_entries35: Int64 = try displaced(v_b, 8)
                let v_value69: Int64 = try load(v_entries35, Int64.self)
                let v_cmp36: Bool = v_acc1_0 > v_value69
                if v_cmp36 {
                    v_retval_0 = v_vals_1
                    block = 14
                    continue
                }
                block = 9
                continue
            case 9: // if.else39
                let v_conv40: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_dim41: Int64 = try displaced(v_b, 0)
                let v_value74: Int64 = try load(v_dim41, Int64.self)
                let v_cmp42: Bool = v_conv40 < v_value74
                if v_cmp42 {
                    block = 11
                    continue
                }
                block = 10
                continue
            case 10: // lor.lhs.false
                let v_entries44: Int64 = try displaced(v_b, 8)
                let v_value80: Int64 = try load(v_entries44, Int64.self)
                let v_cmp45: Bool = v_acc_0 > v_value80
                if v_cmp45 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // if.then47
                v_dec = v_vals_1 &+ -1
                v_vals_2 = v_dec
                block = 13
                continue
            case 12: // if.else48
                v_inc49 = v_vals_1 &+ 1
                v_vals_2 = v_inc49
                block = 13
                continue
            case 13: // if.end51
                v_vals_1 = v_vals_2
                block = 2
                continue
            case 14: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port__book_unquantize(_ v_b: Int64, _ v_n: Int32, _ v_sparsemap: Int64) throws -> Int64 {
        var v_call: Float = 0
        var v_call3: Float = 0
        var v_call4: Int64 = 0
        var v_conv31: Float = 0
        var v_conv7: Int32 = 0
        var v_conv88: Float = 0
        var v_count_0: Int64 = 0
        var v_count_1: Int64 = 0
        var v_count_2: Int64 = 0
        var v_count_3: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc108: Int64 = 0
        var v_inc110: Int64 = 0
        var v_inc113: Int64 = 0
        var v_inc48: Int64 = 0
        var v_inc51: Int64 = 0
        var v_indexdiv_0: Int32 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_k_0: Int64 = 0
        var v_k_1: Int64 = 0
        var v_last_0: Float = 0
        var v_last_1: Float = 0
        var v_last68_0: Float = 0
        var v_last68_1: Float = 0
        var v_mul47: Int32 = 0
        var v_retval_0: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_maptype: Int64 = try displaced(v_b, 24)
                let v_value4: Int32 = try load(v_maptype, Int32.self)
                let v_cmp: Bool = v_value4 == 1
                if v_cmp {
                    block = 2
                    continue
                }
                block = 1
                continue
            case 1: // lor.lhs.false
                let v_maptype1: Int64 = try displaced(v_b, 24)
                let v_value11: Int32 = try load(v_maptype1, Int32.self)
                let v_cmp2: Bool = v_value11 == 2
                if v_cmp2 {
                    block = 2
                    continue
                }
                v_retval_0 = 0
                block = 26
                continue
            case 2: // if.then
                let v_q_min: Int64 = try displaced(v_b, 32)
                let v_value16: Int64 = try load(v_q_min, Int64.self)
                v_call = try port__float32_unpack(v_value16)
                let v_q_delta: Int64 = try displaced(v_b, 40)
                let v_value20: Int64 = try load(v_q_delta, Int64.self)
                v_call3 = try port__float32_unpack(v_value20)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_dim: Int64 = try displaced(v_b, 0)
                let v_value24: Int64 = try load(v_dim, Int64.self)
                let v_mul: Int64 = v_conv &* v_value24
                v_call4 = try port_calloc(v_mul, 4)
                let v_maptype5: Int64 = try displaced(v_b, 24)
                let v_value29: Int32 = try load(v_maptype5, Int32.self)
                switch v_value29 {
                case 1:
                    block = 3
                    continue
                case 2:
                    (v_count_2, v_j_1) = (0, 0)
                    block = 15
                    continue
                default:
                    v_retval_0 = v_call4
                    block = 26
                    continue
                }
            case 3: // sw.bb
                let v_call6: Int64 = try port__book_maptype1_quantvals(v_b)
                v_conv7 = Int32(truncatingIfNeeded: v_call6)
                (v_count_0, v_j_0) = (0, 0)
                block = 4
                continue
            case 4: // for.cond
                let v_entries: Int64 = try displaced(v_b, 8)
                let v_value44: Int64 = try load(v_entries, Int64.self)
                let v_cmp8: Bool = v_j_0 < v_value44
                if v_cmp8 {
                    block = 5
                    continue
                }
                v_retval_0 = v_call4
                block = 26
                continue
            case 5: // for.body
                let v_magicptr: Int64 = Int64(truncatingIfNeeded: v_sparsemap)
                let v_cond: Bool = v_magicptr == 0
                if v_cond {
                    block = 7
                    continue
                }
                block = 6
                continue
            case 6: // land.lhs.true
                let v_lengthlist: Int64 = try displaced(v_b, 16)
                let v_value54: Int64 = try load(v_lengthlist, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_j_0), 1)))
                let v_value56: Int8 = try load(v_arrayidx, Int8.self)
                let v_conv10: Int32 = Int32(truncatingIfNeeded: v_value56)
                let v_tobool11: Bool = v_conv10 == 0
                let v_tobool13: Bool = v_sparsemap != 0
                let v_or_cond: Bool = v_tobool11 && v_tobool13
                if v_or_cond {
                    v_count_1 = v_count_0
                    block = 14
                    continue
                }
                block = 7
                continue
            case 7: // if.then14
                (v_k_0, v_last_0, v_indexdiv_0) = (0, Float(bitPattern: 0), 1)
                block = 8
                continue
            case 8: // for.cond15
                let v_dim16: Int64 = try displaced(v_b, 0)
                let v_value72: Int64 = try load(v_dim16, Int64.self)
                let v_cmp17: Bool = v_k_0 < v_value72
                if v_cmp17 {
                    block = 9
                    continue
                }
                block = 13
                continue
            case 9: // for.body19
                let v_conv20: Int64 = Int64(truncatingIfNeeded: v_indexdiv_0)
                let v_div: Int64 = try signedDivision(v_j_0, v_conv20, remainder: false)
                let v_conv21: Int64 = Int64(truncatingIfNeeded: v_conv7)
                let v_rem: Int64 = try signedDivision(v_div, v_conv21, remainder: true)
                let v_conv22: Int32 = Int32(truncatingIfNeeded: v_rem)
                let v_quantlist: Int64 = try displaced(v_b, 56)
                let v_value83: Int64 = try load(v_quantlist, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv22)
                let v_arrayidx23: Int64 = try displaced(v_value83, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value86: Int64 = try load(v_arrayidx23, Int64.self)
                let v_conv24: Float = Float(v_value86)
                let v_conv25: Double = Double(v_conv24)
                let v_value89: Double = try port_llvm_fabs_f64(v_conv25)
                let v_conv26: Double = Double(v_call3)
                let v_mul27: Double = v_value89 * v_conv26
                let v_conv28: Double = Double(v_call)
                let v_add: Double = v_mul27 + v_conv28
                let v_conv29: Double = Double(v_last_0)
                let v_add30: Double = v_add + v_conv29
                v_conv31 = Float(v_add30)
                let v_q_sequencep: Int64 = try displaced(v_b, 52)
                let v_value99: Int32 = try load(v_q_sequencep, Int32.self)
                let v_tobool32: Bool = v_value99 != 0
                v_last_1 = v_tobool32 ? v_conv31 : v_last_0
                let v_tobool34: Bool = v_sparsemap != 0
                if v_tobool34 {
                    block = 10
                    continue
                }
                block = 11
                continue
            case 10: // if.then35
                let v_arrayidx36: Int64 = try displaced(v_sparsemap, addOffset(0, scaled(Int64(v_count_0), 4)))
                let v_value106: Int32 = try load(v_arrayidx36, Int32.self)
                let v_conv37: Int64 = Int64(truncatingIfNeeded: v_value106)
                let v_dim38: Int64 = try displaced(v_b, 0)
                let v_value109: Int64 = try load(v_dim38, Int64.self)
                let v_mul39: Int64 = v_conv37 &* v_value109
                let v_add40: Int64 = v_mul39 &+ v_k_0
                let v_arrayidx41: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_add40), 4)))
                try store(v_arrayidx41, Float(v_conv31))
                block = 12
                continue
            case 11: // if.else
                let v_dim42: Int64 = try displaced(v_b, 0)
                let v_value116: Int64 = try load(v_dim42, Int64.self)
                let v_mul43: Int64 = v_count_0 &* v_value116
                let v_add44: Int64 = v_mul43 &+ v_k_0
                let v_arrayidx45: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_add44), 4)))
                try store(v_arrayidx45, Float(v_conv31))
                block = 12
                continue
            case 12: // if.end46
                v_mul47 = v_indexdiv_0 &* v_conv7
                v_inc = v_k_0 &+ 1
                (v_k_0, v_last_0, v_indexdiv_0) = (v_inc, v_last_1, v_mul47)
                block = 8
                continue
            case 13: // for.end
                v_inc48 = v_count_0 &+ 1
                v_count_1 = v_inc48
                block = 14
                continue
            case 14: // for.inc50
                v_inc51 = v_j_0 &+ 1
                (v_count_0, v_j_0) = (v_count_1, v_inc51)
                block = 4
                continue
            case 15: // for.cond54
                let v_entries55: Int64 = try displaced(v_b, 8)
                let v_value132: Int64 = try load(v_entries55, Int64.self)
                let v_cmp56: Bool = v_j_1 < v_value132
                if v_cmp56 {
                    block = 16
                    continue
                }
                v_retval_0 = v_call4
                block = 26
                continue
            case 16: // for.body58
                let v_magicptr63: Int64 = Int64(truncatingIfNeeded: v_sparsemap)
                let v_cond65: Bool = v_magicptr63 == 0
                if v_cond65 {
                    block = 18
                    continue
                }
                block = 17
                continue
            case 17: // land.lhs.true60
                let v_lengthlist61: Int64 = try displaced(v_b, 16)
                let v_value142: Int64 = try load(v_lengthlist61, Int64.self)
                let v_arrayidx62: Int64 = try displaced(v_value142, addOffset(0, scaled(Int64(v_j_1), 1)))
                let v_value144: Int8 = try load(v_arrayidx62, Int8.self)
                let v_conv63: Int32 = Int32(truncatingIfNeeded: v_value144)
                let v_tobool64: Bool = v_conv63 == 0
                let v_tobool66: Bool = v_sparsemap != 0
                let v_or_cond64: Bool = v_tobool64 && v_tobool66
                if v_or_cond64 {
                    v_count_3 = v_count_2
                    block = 25
                    continue
                }
                block = 18
                continue
            case 18: // if.then67
                (v_k_1, v_last68_0) = (0, Float(bitPattern: 0))
                block = 19
                continue
            case 19: // for.cond69
                let v_dim70: Int64 = try displaced(v_b, 0)
                let v_value158: Int64 = try load(v_dim70, Int64.self)
                let v_cmp71: Bool = v_k_1 < v_value158
                if v_cmp71 {
                    block = 20
                    continue
                }
                block = 24
                continue
            case 20: // for.body73
                let v_quantlist75: Int64 = try displaced(v_b, 56)
                let v_value164: Int64 = try load(v_quantlist75, Int64.self)
                let v_dim76: Int64 = try displaced(v_b, 0)
                let v_value166: Int64 = try load(v_dim76, Int64.self)
                let v_mul77: Int64 = v_j_1 &* v_value166
                let v_add78: Int64 = v_mul77 &+ v_k_1
                let v_arrayidx79: Int64 = try displaced(v_value164, addOffset(0, scaled(Int64(v_add78), 8)))
                let v_value170: Int64 = try load(v_arrayidx79, Int64.self)
                let v_conv80: Float = Float(v_value170)
                let v_conv81: Double = Double(v_conv80)
                let v_value173: Double = try port_llvm_fabs_f64(v_conv81)
                let v_conv82: Double = Double(v_call3)
                let v_mul83: Double = v_value173 * v_conv82
                let v_conv84: Double = Double(v_call)
                let v_add85: Double = v_mul83 + v_conv84
                let v_conv86: Double = Double(v_last68_0)
                let v_add87: Double = v_add85 + v_conv86
                v_conv88 = Float(v_add87)
                let v_q_sequencep89: Int64 = try displaced(v_b, 52)
                let v_value182: Int32 = try load(v_q_sequencep89, Int32.self)
                let v_tobool90: Bool = v_value182 != 0
                v_last68_1 = v_tobool90 ? v_conv88 : v_last68_0
                let v_tobool93: Bool = v_sparsemap != 0
                if v_tobool93 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // if.then94
                let v_arrayidx95: Int64 = try displaced(v_sparsemap, addOffset(0, scaled(Int64(v_count_2), 4)))
                let v_value189: Int32 = try load(v_arrayidx95, Int32.self)
                let v_conv96: Int64 = Int64(truncatingIfNeeded: v_value189)
                let v_dim97: Int64 = try displaced(v_b, 0)
                let v_value192: Int64 = try load(v_dim97, Int64.self)
                let v_mul98: Int64 = v_conv96 &* v_value192
                let v_add99: Int64 = v_mul98 &+ v_k_1
                let v_arrayidx100: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_add99), 4)))
                try store(v_arrayidx100, Float(v_conv88))
                block = 23
                continue
            case 22: // if.else101
                let v_dim102: Int64 = try displaced(v_b, 0)
                let v_value199: Int64 = try load(v_dim102, Int64.self)
                let v_mul103: Int64 = v_count_2 &* v_value199
                let v_add104: Int64 = v_mul103 &+ v_k_1
                let v_arrayidx105: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_add104), 4)))
                try store(v_arrayidx105, Float(v_conv88))
                block = 23
                continue
            case 23: // for.inc107
                v_inc108 = v_k_1 &+ 1
                (v_k_1, v_last68_0) = (v_inc108, v_last68_1)
                block = 19
                continue
            case 24: // for.end109
                v_inc110 = v_count_2 &+ 1
                v_count_3 = v_inc110
                block = 25
                continue
            case 25: // for.inc112
                v_inc113 = v_j_1 &+ 1
                (v_count_2, v_j_1) = (v_count_3, v_inc113)
                block = 15
                continue
            case 26: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__float32_pack(_ v_val: Float) throws -> Int64 {
        let v_cmp: Bool = v_val < Float(bitPattern: 0)
        let v_fneg: Float = -(v_val)
        let v_sign_0: Int32 = v_cmp ? -2147483648 : 0
        let v_val_addr_0: Float = v_cmp ? v_fneg : v_val
        let v_conv: Double = Double(v_val_addr_0)
        let v_call: Double = try port_log(v_conv)
        let v_call1: Double = try port_log(Double(bitPattern: 4611686018427387904))
        let v_div: Double = v_call / v_call1
        let v_add: Double = v_div + Double(bitPattern: 4562254508917369340)
        let v_value11: Double = try port_llvm_floor_f64(v_add)
        let v_conv2: Int64 = truncateInteger(v_value11, Int64.self)
        let v_conv3: Double = Double(v_val_addr_0)
        let v_sub: Int64 = 20 &- v_conv2
        let v_conv4: Int32 = Int32(truncatingIfNeeded: v_sub)
        let v_call5: Double = try port_ldexp(v_conv3, v_conv4)
        let v_value19: Double = try port_llvm_rint_f64(v_call5)
        let v_conv6: Int64 = truncateInteger(v_value19, Int64.self)
        let v_add7: Int64 = v_conv2 &+ 768
        let v_shl: Int64 = v_add7 << 21
        let v_conv8: Int64 = Int64(truncatingIfNeeded: v_sign_0)
        let v_or: Int64 = v_conv8 | v_shl
        let v_or9: Int64 = v_or | v_conv6
        return v_or9
    }

    func port__float32_unpack(_ v_val: Int64) throws -> Float {
        let v_and: Int64 = v_val & 2097151
        let v_conv: Double = Double(v_and)
        let v_and1: Int64 = v_val & 2147483648
        let v_conv2: Int32 = Int32(truncatingIfNeeded: v_and1)
        let v_and3: Int64 = v_val & 2145386496
        let v_shr: Int64 = v_and3 >> 21
        let v_tobool: Bool = v_conv2 != 0
        let v_fneg: Double = -(v_conv)
        let v_mant_0: Double = v_tobool ? v_fneg : v_conv
        let v_sub: Int64 = v_shr &- 20
        let v_sub4: Int64 = v_sub &- 768
        let v_cmp: Bool = v_sub4 > 63
        let v_exp_0: Int64 = v_cmp ? 63 : v_sub4
        let v_cmp8: Bool = v_exp_0 < -63
        let v_exp_1: Int64 = v_cmp8 ? -63 : v_exp_0
        let v_conv12: Int32 = Int32(truncatingIfNeeded: v_exp_1)
        let v_call: Double = try port_ldexp(v_mant_0, v_conv12)
        let v_conv13: Float = Float(v_call)
        return v_conv13
    }

    func port__make_words(_ v_l: Int64, _ v_n: Int64, _ v_sparsecount: Int64) throws -> Int64 {
        var v_add: Int64 = 0
        var v_call: Int64 = 0
        var v_conv: Int64 = 0
        var v_count_0: Int64 = 0
        var v_count_2: Int64 = 0
        var v_count_3: Int64 = 0
        var v_count_5: Int64 = 0
        var v_dec: Int64 = 0
        var v_entry3_0: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc103: Int64 = 0
        var v_inc107: Int64 = 0
        var v_inc111: Int64 = 0
        var v_inc45: Int64 = 0
        var v_inc55: Int64 = 0
        var v_inc77: Int64 = 0
        var v_inc96: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_j_2: Int64 = 0
        var v_marker: Int64 = 0
        var v_or: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_spec_select: Int64 = 0
        var v_temp_0: Int32 = 0
        var v_value32: Int32 = 0
        var v_value91: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_marker = try allocate(scaled(Int64(1), 132))
                stack.append(v_marker)
                let v_tobool: Bool = v_sparsecount != 0
                let v_sparsecount_n: Int64 = v_tobool ? v_sparsecount : v_n
                let v_mul: Int64 = v_sparsecount_n &* 4
                v_call = try port_malloc(v_mul)
                let v_arraydecay: Int64 = try displaced(v_marker, 0)
                try port_llvm_memset_p0_i64(v_arraydecay, 0, 132, false)
                (v_count_0, v_i_0) = (0, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_i_0 < v_n
                if v_cmp {
                    block = 2
                    continue
                }
                block = 18
                continue
            case 2: // for.body
                let v_arrayidx: Int64 = try displaced(v_l, addOffset(0, scaled(Int64(v_i_0), 1)))
                let v_value25: Int8 = try load(v_arrayidx, Int8.self)
                v_conv = Int64(truncatingIfNeeded: v_value25)
                let v_cmp1: Bool = v_conv > 0
                if v_cmp1 {
                    block = 3
                    continue
                }
                block = 16
                continue
            case 3: // if.then
                let v_arrayidx4: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_conv), 4)))
                v_value32 = try load(v_arrayidx4, Int32.self)
                let v_cmp5: Bool = v_conv < 32
                let v_sh_prom: Int32 = Int32(truncatingIfNeeded: v_conv)
                let v_shr: Int32 = Int32(bitPattern: UInt32(bitPattern: v_value32) >> v_sh_prom)
                let v_tobool7: Bool = v_shr != 0
                let v_or_cond: Bool = v_cmp5 ? v_tobool7 : false
                if v_or_cond {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // if.then8
                try port_free(v_call)
                v_retval_0 = 0
                block = 32
                continue
            case 5: // if.end
                v_inc = v_count_0 &+ 1
                let v_arrayidx9: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_count_0), 4)))
                try store(v_arrayidx9, Int32(v_value32))
                v_j_0 = v_conv
                block = 6
                continue
            case 6: // for.cond10
                let v_cmp11: Bool = v_j_0 > 0
                if v_cmp11 {
                    block = 7
                    continue
                }
                block = 12
                continue
            case 7: // for.body13
                let v_arrayidx14: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_j_0), 4)))
                let v_value58: Int32 = try load(v_arrayidx14, Int32.self)
                let v_and: Int32 = v_value58 & 1
                let v_tobool15: Bool = v_and != 0
                if v_tobool15 {
                    block = 8
                    continue
                }
                block = 11
                continue
            case 8: // if.then16
                let v_cmp17: Bool = v_j_0 == 1
                if v_cmp17 {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then19
                let v_arrayidx20: Int64 = try displaced(v_marker, 4)
                let v_value68: Int32 = try load(v_arrayidx20, Int32.self)
                let v_inc21: Int32 = v_value68 &+ 1
                try store(v_arrayidx20, Int32(v_inc21))
                block = 12
                continue
            case 10: // if.else
                let v_sub: Int64 = v_j_0 &- 1
                let v_arrayidx22: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_sub), 4)))
                let v_value74: Int32 = try load(v_arrayidx22, Int32.self)
                let v_shl: Int32 = v_value74 << 1
                let v_arrayidx23: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_j_0), 4)))
                try store(v_arrayidx23, Int32(v_shl))
                block = 12
                continue
            case 11: // if.end25
                let v_arrayidx26: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_j_0), 4)))
                let v_value80: Int32 = try load(v_arrayidx26, Int32.self)
                let v_inc27: Int32 = v_value80 &+ 1
                try store(v_arrayidx26, Int32(v_inc27))
                v_dec = v_j_0 &+ -1
                v_j_0 = v_dec
                block = 6
                continue
            case 12: // for.end
                v_add = v_conv &+ 1
                (v_j_1, v_entry3_0) = (v_add, v_value32)
                block = 13
                continue
            case 13: // for.cond28
                let v_cmp29: Bool = v_j_1 < 33
                if v_cmp29 {
                    block = 14
                    continue
                }
                v_count_2 = v_inc
                block = 17
                continue
            case 14: // for.body31
                let v_arrayidx32: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_j_1), 4)))
                let v_value96: Int32 = try load(v_arrayidx32, Int32.self)
                let v_shr33: Int32 = Int32(bitPattern: UInt32(bitPattern: v_value96) >> 1)
                let v_cmp34: Bool = v_shr33 == v_entry3_0
                if v_cmp34 {
                    block = 15
                    continue
                }
                v_count_2 = v_inc
                block = 17
                continue
            case 15: // if.then36
                let v_arrayidx37: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_j_1), 4)))
                v_value91 = try load(v_arrayidx37, Int32.self)
                let v_sub38: Int64 = v_j_1 &- 1
                let v_arrayidx39: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_sub38), 4)))
                let v_value103: Int32 = try load(v_arrayidx39, Int32.self)
                let v_shl40: Int32 = v_value103 << 1
                let v_arrayidx41: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_j_1), 4)))
                try store(v_arrayidx41, Int32(v_shl40))
                v_inc45 = v_j_1 &+ 1
                (v_j_1, v_entry3_0) = (v_inc45, v_value91)
                block = 13
                continue
            case 16: // if.else47
                let v_cmp48: Bool = v_sparsecount == 0
                let v_inc51: Int64 = v_count_0 &+ 1
                v_spec_select = v_cmp48 ? v_inc51 : v_count_0
                v_count_2 = v_spec_select
                block = 17
                continue
            case 17: // for.inc54
                v_inc55 = v_i_0 &+ 1
                (v_count_0, v_i_0) = (v_count_2, v_inc55)
                block = 1
                continue
            case 18: // for.end56
                let v_cmp57: Bool = v_count_0 == 1
                let v_arrayidx60: Int64 = try displaced(v_marker, 8)
                let v_value115: Int32 = try load(v_arrayidx60, Int32.self)
                let v_cmp61: Bool = v_value115 == 2
                let v_or_cond54: Bool = v_cmp57 ? v_cmp61 : false
                if v_or_cond54 {
                    block = 23
                    continue
                }
                v_i_1 = 1
                block = 19
                continue
            case 19: // for.cond64
                let v_cmp65: Bool = v_i_1 < 33
                if v_cmp65 {
                    block = 20
                    continue
                }
                block = 23
                continue
            case 20: // for.body67
                let v_arrayidx68: Int64 = try displaced(v_marker, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value128: Int32 = try load(v_arrayidx68, Int32.self)
                let v_conv69: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value128))
                let v_sub70: Int64 = 32 &- v_i_1
                let v_shr71: Int64 = Int64(bitPattern: UInt64(bitPattern: 4294967295) >> v_sub70)
                let v_and72: Int64 = v_conv69 & v_shr71
                let v_tobool73: Bool = v_and72 != 0
                if v_tobool73 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // if.then74
                try port_free(v_call)
                v_retval_0 = 0
                block = 32
                continue
            case 22: // for.inc76
                v_inc77 = v_i_1 &+ 1
                v_i_1 = v_inc77
                block = 19
                continue
            case 23: // if.end79
                (v_count_3, v_i_2) = (0, 0)
                block = 24
                continue
            case 24: // for.cond80
                let v_cmp81: Bool = v_i_2 < v_n
                if v_cmp81 {
                    (v_j_2, v_temp_0) = (0, 0)
                    block = 25
                    continue
                }
                v_retval_0 = v_call
                block = 32
                continue
            case 25: // for.cond84
                let v_arrayidx85: Int64 = try displaced(v_l, addOffset(0, scaled(Int64(v_i_2), 1)))
                let v_value155: Int8 = try load(v_arrayidx85, Int8.self)
                let v_conv86: Int64 = Int64(truncatingIfNeeded: v_value155)
                let v_cmp87: Bool = v_j_2 < v_conv86
                if v_cmp87 {
                    block = 26
                    continue
                }
                block = 27
                continue
            case 26: // for.body89
                let v_shl90: Int32 = v_temp_0 << 1
                let v_arrayidx91: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_count_3), 4)))
                let v_value162: Int32 = try load(v_arrayidx91, Int32.self)
                let v_sh_prom92: Int32 = Int32(truncatingIfNeeded: v_j_2)
                let v_shr93: Int32 = Int32(bitPattern: UInt32(bitPattern: v_value162) >> v_sh_prom92)
                let v_and94: Int32 = v_shr93 & 1
                v_or = v_shl90 | v_and94
                v_inc96 = v_j_2 &+ 1
                (v_j_2, v_temp_0) = (v_inc96, v_or)
                block = 25
                continue
            case 27: // for.end97
                let v_tobool98: Bool = v_sparsecount != 0
                if v_tobool98 {
                    block = 28
                    continue
                }
                block = 30
                continue
            case 28: // if.then99
                let v_arrayidx100: Int64 = try displaced(v_l, addOffset(0, scaled(Int64(v_i_2), 1)))
                let v_value172: Int8 = try load(v_arrayidx100, Int8.self)
                let v_tobool101: Bool = v_value172 != 0
                if v_tobool101 {
                    block = 29
                    continue
                }
                v_count_5 = v_count_3
                block = 31
                continue
            case 29: // if.then102
                v_inc103 = v_count_3 &+ 1
                let v_arrayidx104: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_count_3), 4)))
                try store(v_arrayidx104, Int32(v_temp_0))
                v_count_5 = v_inc103
                block = 31
                continue
            case 30: // if.else106
                v_inc107 = v_count_3 &+ 1
                let v_arrayidx108: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_count_3), 4)))
                try store(v_arrayidx108, Int32(v_temp_0))
                v_count_5 = v_inc107
                block = 31
                continue
            case 31: // for.inc110
                v_inc111 = v_i_2 &+ 1
                (v_count_3, v_i_2) = (v_count_5, v_inc111)
                block = 24
                continue
            case 32: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_ov_ilog(_ v_v: Int32) throws -> Int32 {
        var v_inc: Int32 = 0
        var v_ret_0: Int32 = 0
        var v_shr: Int32 = 0
        var v_v_addr_0: Int32 = 0
        (v_v_addr_0, v_ret_0) = (v_v, 0)
        loop1: while true {
            let v_tobool: Bool = v_v_addr_0 != 0
            if v_tobool {
                v_shr = Int32(bitPattern: UInt32(bitPattern: v_v_addr_0) >> 1)
                v_inc = v_ret_0 &+ 1
                (v_v_addr_0, v_ret_0) = (v_shr, v_inc)
                continue loop1
            } else {
                break loop1
            }
        }
        return v_ret_0
    }

    func port_sort32a(_ v_a: Int64, _ v_b: Int64) throws -> Int32 {
        let v_value2: Int64 = try load(v_a, Int64.self)
        let v_value3: Int32 = try load(v_value2, Int32.self)
        let v_value4: Int64 = try load(v_b, Int64.self)
        let v_value5: Int32 = try load(v_value4, Int32.self)
        let v_cmp: Bool = UInt32(bitPattern: v_value3) > UInt32(bitPattern: v_value5)
        let v_conv: Int32 = v_cmp ? 1 : 0
        let v_value8: Int64 = try load(v_a, Int64.self)
        let v_value9: Int32 = try load(v_value8, Int32.self)
        let v_value10: Int64 = try load(v_b, Int64.self)
        let v_value11: Int32 = try load(v_value10, Int32.self)
        let v_cmp1: Bool = UInt32(bitPattern: v_value9) < UInt32(bitPattern: v_value11)
        let v_conv2: Int32 = v_cmp1 ? 1 : 0
        let v_sub: Int32 = v_conv &- v_conv2
        return v_sub
    }

    @_spi(Port) public func port_vorbis_book_clear(_ v_b: Int64) throws -> Void {
        residueEncodingBooks.removeValue(forKey: v_b)
        let v_valuelist: Int64 = try displaced(v_b, 32)
        let v_value2: Int64 = try load(v_valuelist, Int64.self)
        let v_tobool: Bool = v_value2 != 0
        if v_tobool {
            let v_valuelist1: Int64 = try displaced(v_b, 32)
            let v_value9: Int64 = try load(v_valuelist1, Int64.self)
            try port_free(v_value9)
        } else {
        }
        let v_codelist: Int64 = try displaced(v_b, 40)
        let v_value14: Int64 = try load(v_codelist, Int64.self)
        let v_tobool2: Bool = v_value14 != 0
        if v_tobool2 {
            let v_codelist4: Int64 = try displaced(v_b, 40)
            let v_value20: Int64 = try load(v_codelist4, Int64.self)
            try port_free(v_value20)
        } else {
        }
        let v_dec_index: Int64 = try displaced(v_b, 48)
        let v_value24: Int64 = try load(v_dec_index, Int64.self)
        let v_tobool6: Bool = v_value24 != 0
        if v_tobool6 {
            let v_dec_index8: Int64 = try displaced(v_b, 48)
            let v_value30: Int64 = try load(v_dec_index8, Int64.self)
            try port_free(v_value30)
        } else {
        }
        let v_dec_codelengths: Int64 = try displaced(v_b, 56)
        let v_value34: Int64 = try load(v_dec_codelengths, Int64.self)
        let v_tobool10: Bool = v_value34 != 0
        if v_tobool10 {
            let v_dec_codelengths12: Int64 = try displaced(v_b, 56)
            let v_value40: Int64 = try load(v_dec_codelengths12, Int64.self)
            try port_free(v_value40)
        } else {
        }
        let v_dec_firsttable: Int64 = try displaced(v_b, 64)
        let v_value44: Int64 = try load(v_dec_firsttable, Int64.self)
        let v_tobool14: Bool = v_value44 != 0
        if v_tobool14 {
            let v_dec_firsttable16: Int64 = try displaced(v_b, 64)
            let v_value50: Int64 = try load(v_dec_firsttable16, Int64.self)
            try port_free(v_value50)
        } else {
        }
        try port_llvm_memset_p0_i64(v_b, 0, 96, false)
        return
    }

    @_spi(Port) public func port_vorbis_book_codelen(_ v_book: Int64, _ v_entry1: Int32) throws -> Int64 {
        var v_conv: Int64 = 0
        var v_retval_0: Int64 = 0
        let v_c: Int64 = try displaced(v_book, 24)
        let v_value3: Int64 = try load(v_c, Int64.self)
        let v_tobool: Bool = v_value3 != 0
        if v_tobool {
            let v_c2: Int64 = try displaced(v_book, 24)
            let v_value10: Int64 = try load(v_c2, Int64.self)
            let v_lengthlist: Int64 = try displaced(v_value10, 16)
            let v_value12: Int64 = try load(v_lengthlist, Int64.self)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_entry1)
            let v_arrayidx: Int64 = try displaced(v_value12, addOffset(0, scaled(Int64(v_idxprom), 1)))
            let v_value15: Int8 = try load(v_arrayidx, Int8.self)
            v_conv = Int64(truncatingIfNeeded: v_value15)
            v_retval_0 = v_conv
        } else {
            v_retval_0 = -1
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_book_codeword(_ v_book: Int64, _ v_entry1: Int32) throws -> Int64 {
        var v_conv: Int64 = 0
        var v_retval_0: Int64 = 0
        let v_c: Int64 = try displaced(v_book, 24)
        let v_value3: Int64 = try load(v_c, Int64.self)
        let v_tobool: Bool = v_value3 != 0
        if v_tobool {
            let v_codelist: Int64 = try displaced(v_book, 40)
            let v_value10: Int64 = try load(v_codelist, Int64.self)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_entry1)
            let v_arrayidx: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom), 4)))
            let v_value13: Int32 = try load(v_arrayidx, Int32.self)
            v_conv = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value13))
            v_retval_0 = v_conv
        } else {
            v_retval_0 = -1
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_book_init_decode(_ v_c: Int64, _ v_s: Int64) throws -> Int32 {
        if let result = try initializeDecodingCodebook(v_c, v_s) { return result }
        var v_call: Int64 = 0
        var v_call183: Int32 = 0
        var v_conv213: Int32 = 0
        var v_hi_0: Int64 = 0
        var v_hi_1: Int64 = 0
        var v_hi_2: Int64 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_i_6: Int32 = 0
        var v_i_7: Int32 = 0
        var v_inc114: Int32 = 0
        var v_inc135: Int32 = 0
        var v_inc204: Int32 = 0
        var v_inc208: Int32 = 0
        var v_inc237: Int64 = 0
        var v_inc249: Int64 = 0
        var v_inc271: Int32 = 0
        var v_inc33: Int32 = 0
        var v_inc5: Int32 = 0
        var v_inc51: Int32 = 0
        var v_inc65: Int32 = 0
        var v_inc85: Int32 = 0
        var v_inc92: Int32 = 0
        var v_j_0: Int32 = 0
        var v_lo_0: Int64 = 0
        var v_lo_1: Int64 = 0
        var v_lo_2: Int64 = 0
        var v_n_0: Int32 = 0
        var v_n_2: Int32 = 0
        var v_n_3: Int32 = 0
        var v_n_4: Int32 = 0
        var v_n_5: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_shl: Int32 = 0
        var v_shl220: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_value52: Int64 = 0
        var v_value83: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                try port_llvm_memset_p0_i64(v_c, 0, 96, false)
                (v_n_0, v_i_0) = (0, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_entries: Int64 = try displaced(v_s, 8)
                let v_value14: Int64 = try load(v_entries, Int64.self)
                let v_cmp: Bool = v_conv < v_value14
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // for.body
                let v_lengthlist: Int64 = try displaced(v_s, 16)
                let v_value19: Int64 = try load(v_lengthlist, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_value19, addOffset(0, scaled(Int64(v_idxprom), 1)))
                let v_value22: Int8 = try load(v_arrayidx, Int8.self)
                let v_conv2: Int32 = Int32(truncatingIfNeeded: v_value22)
                let v_cmp3: Bool = v_conv2 > 0
                let v_inc: Int32 = v_n_0 &+ 1
                v_spec_select = v_cmp3 ? v_inc : v_n_0
                v_inc5 = v_i_0 &+ 1
                (v_n_0, v_i_0) = (v_spec_select, v_inc5)
                block = 1
                continue
            case 3: // for.end
                let v_entries6: Int64 = try displaced(v_s, 8)
                let v_value28: Int64 = try load(v_entries6, Int64.self)
                let v_entries7: Int64 = try displaced(v_c, 8)
                try store(v_entries7, Int64(v_value28))
                let v_conv8: Int64 = Int64(truncatingIfNeeded: v_n_0)
                let v_used_entries: Int64 = try displaced(v_c, 16)
                try store(v_used_entries, Int64(v_conv8))
                let v_dim: Int64 = try displaced(v_s, 0)
                let v_value35: Int64 = try load(v_dim, Int64.self)
                let v_dim9: Int64 = try displaced(v_c, 0)
                try store(v_dim9, Int64(v_value35))
                let v_cmp10: Bool = v_n_0 > 0
                if v_cmp10 {
                    block = 4
                    continue
                }
                v_retval_0 = 0
                block = 50
                continue
            case 4: // if.then12
                let v_lengthlist13: Int64 = try displaced(v_s, 16)
                let v_value43: Int64 = try load(v_lengthlist13, Int64.self)
                let v_entries14: Int64 = try displaced(v_s, 8)
                let v_value45: Int64 = try load(v_entries14, Int64.self)
                let v_used_entries15: Int64 = try displaced(v_c, 16)
                let v_value47: Int64 = try load(v_used_entries15, Int64.self)
                v_call = try makeCodewords(v_value43, v_value45, v_value47)
                let v_conv16: Int64 = Int64(truncatingIfNeeded: v_n_0)
                let v_mul: Int64 = 8 &* v_conv16
                v_value52 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value52)
                let v_cmp17: Bool = v_call == 0
                if v_cmp17 {
                    block = 49
                    continue
                }
                v_i_1 = 0
                block = 5
                continue
            case 5: // for.cond21
                let v_cmp22: Bool = v_i_1 < v_n_0
                if v_cmp22 {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // for.body24
                let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx26: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                let v_value65: Int32 = try load(v_arrayidx26, Int32.self)
                let v_call27: Int32 = try port_bitreverse_73(v_value65)
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx29: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom28), 4)))
                try store(v_arrayidx29, Int32(v_call27))
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_add_ptr: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_idxprom30: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx31: Int64 = try displaced(v_value52, addOffset(0, scaled(Int64(v_idxprom30), 8)))
                try store(v_arrayidx31, Int64(v_add_ptr))
                v_inc33 = v_i_1 &+ 1
                v_i_1 = v_inc33
                block = 5
                continue
            case 7: // for.end34
                let v_conv35: Int64 = Int64(truncatingIfNeeded: v_n_0)
                try port_qsort(v_value52, v_conv35, 8, -143)
                let v_conv36: Int64 = Int64(truncatingIfNeeded: v_n_0)
                let v_mul37: Int64 = v_conv36 &* 4
                v_value83 = try allocate(scaled(Int64(v_mul37), 1))
                stack.append(v_value83)
                let v_conv38: Int64 = Int64(truncatingIfNeeded: v_n_0)
                let v_mul39: Int64 = v_conv38 &* 4
                let v_call40: Int64 = try port_malloc(v_mul39)
                let v_codelist: Int64 = try displaced(v_c, 40)
                try store(v_codelist, Int64(v_call40))
                v_i_2 = 0
                block = 8
                continue
            case 8: // for.cond41
                let v_cmp42: Bool = v_i_2 < v_n_0
                if v_cmp42 {
                    block = 9
                    continue
                }
                v_i_3 = 0
                block = 10
                continue
            case 9: // for.body44
                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx46: Int64 = try displaced(v_value52, addOffset(0, scaled(Int64(v_idxprom45), 8)))
                let v_value100: Int64 = try load(v_arrayidx46, Int64.self)
                let v_sub_ptr_lhs_cast: Int64 = Int64(truncatingIfNeeded: v_value100)
                let v_sub_ptr_rhs_cast: Int64 = Int64(truncatingIfNeeded: v_call)
                let v_sub_ptr_sub: Int64 = v_sub_ptr_lhs_cast &- v_sub_ptr_rhs_cast
                let v_sub_ptr_div: Int64 = try signedDivision(v_sub_ptr_sub, 4, remainder: false)
                let v_conv47: Int32 = Int32(truncatingIfNeeded: v_sub_ptr_div)
                let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_conv47)
                let v_arrayidx49: Int64 = try displaced(v_value83, addOffset(0, scaled(Int64(v_idxprom48), 4)))
                try store(v_arrayidx49, Int32(v_i_2))
                v_inc51 = v_i_2 &+ 1
                v_i_2 = v_inc51
                block = 8
                continue
            case 10: // for.cond53
                let v_cmp54: Bool = v_i_3 < v_n_0
                if v_cmp54 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // for.body56
                let v_idxprom57: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx58: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom57), 4)))
                let v_value118: Int32 = try load(v_arrayidx58, Int32.self)
                let v_codelist59: Int64 = try displaced(v_c, 40)
                let v_value120: Int64 = try load(v_codelist59, Int64.self)
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx61: Int64 = try displaced(v_value83, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                let v_value123: Int32 = try load(v_arrayidx61, Int32.self)
                let v_idxprom62: Int64 = Int64(truncatingIfNeeded: v_value123)
                let v_arrayidx63: Int64 = try displaced(v_value120, addOffset(0, scaled(Int64(v_idxprom62), 4)))
                try store(v_arrayidx63, Int32(v_value118))
                v_inc65 = v_i_3 &+ 1
                v_i_3 = v_inc65
                block = 10
                continue
            case 12: // for.end66
                try port_free(v_call)
                let v_call67: Int64 = try port__book_unquantize(v_s, v_n_0, v_value83)
                let v_valuelist: Int64 = try displaced(v_c, 32)
                try store(v_valuelist, Int64(v_call67))
                let v_conv68: Int64 = Int64(truncatingIfNeeded: v_n_0)
                let v_mul69: Int64 = v_conv68 &* 4
                let v_call70: Int64 = try port_malloc(v_mul69)
                let v_dec_index: Int64 = try displaced(v_c, 48)
                try store(v_dec_index, Int64(v_call70))
                (v_n_2, v_i_4) = (0, 0)
                block = 13
                continue
            case 13: // for.cond71
                let v_conv72: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_entries73: Int64 = try displaced(v_s, 8)
                let v_value148: Int64 = try load(v_entries73, Int64.self)
                let v_cmp74: Bool = v_conv72 < v_value148
                if v_cmp74 {
                    block = 14
                    continue
                }
                block = 17
                continue
            case 14: // for.body76
                let v_lengthlist77: Int64 = try displaced(v_s, 16)
                let v_value154: Int64 = try load(v_lengthlist77, Int64.self)
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx79: Int64 = try displaced(v_value154, addOffset(0, scaled(Int64(v_idxprom78), 1)))
                let v_value157: Int8 = try load(v_arrayidx79, Int8.self)
                let v_conv80: Int32 = Int32(truncatingIfNeeded: v_value157)
                let v_cmp81: Bool = v_conv80 > 0
                if v_cmp81 {
                    block = 15
                    continue
                }
                v_n_3 = v_n_2
                block = 16
                continue
            case 15: // if.then83
                let v_dec_index84: Int64 = try displaced(v_c, 48)
                let v_value163: Int64 = try load(v_dec_index84, Int64.self)
                v_inc85 = v_n_2 &+ 1
                let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_n_2)
                let v_arrayidx87: Int64 = try displaced(v_value83, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                let v_value167: Int32 = try load(v_arrayidx87, Int32.self)
                let v_idxprom88: Int64 = Int64(truncatingIfNeeded: v_value167)
                let v_arrayidx89: Int64 = try displaced(v_value163, addOffset(0, scaled(Int64(v_idxprom88), 4)))
                try store(v_arrayidx89, Int32(v_i_4))
                v_n_3 = v_inc85
                block = 16
                continue
            case 16: // for.inc91
                v_inc92 = v_i_4 &+ 1
                (v_n_2, v_i_4) = (v_n_3, v_inc92)
                block = 13
                continue
            case 17: // for.end93
                let v_conv94: Int64 = Int64(truncatingIfNeeded: v_n_2)
                let v_mul95: Int64 = v_conv94 &* 1
                let v_call96: Int64 = try port_malloc(v_mul95)
                let v_dec_codelengths: Int64 = try displaced(v_c, 56)
                try store(v_dec_codelengths, Int64(v_call96))
                let v_dec_maxlength: Int64 = try displaced(v_c, 76)
                try store(v_dec_maxlength, Int32(0))
                (v_n_4, v_i_5) = (0, 0)
                block = 18
                continue
            case 18: // for.cond97
                let v_conv98: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_entries99: Int64 = try displaced(v_s, 8)
                let v_value189: Int64 = try load(v_entries99, Int64.self)
                let v_cmp100: Bool = v_conv98 < v_value189
                if v_cmp100 {
                    block = 19
                    continue
                }
                block = 23
                continue
            case 19: // for.body102
                let v_lengthlist103: Int64 = try displaced(v_s, 16)
                let v_value195: Int64 = try load(v_lengthlist103, Int64.self)
                let v_idxprom104: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx105: Int64 = try displaced(v_value195, addOffset(0, scaled(Int64(v_idxprom104), 1)))
                let v_value198: Int8 = try load(v_arrayidx105, Int8.self)
                let v_conv106: Int32 = Int32(truncatingIfNeeded: v_value198)
                let v_cmp107: Bool = v_conv106 > 0
                if v_cmp107 {
                    block = 20
                    continue
                }
                v_n_5 = v_n_4
                block = 22
                continue
            case 20: // if.then109
                let v_lengthlist110: Int64 = try displaced(v_s, 16)
                let v_value204: Int64 = try load(v_lengthlist110, Int64.self)
                let v_idxprom111: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx112: Int64 = try displaced(v_value204, addOffset(0, scaled(Int64(v_idxprom111), 1)))
                let v_value207: Int8 = try load(v_arrayidx112, Int8.self)
                let v_dec_codelengths113: Int64 = try displaced(v_c, 56)
                let v_value209: Int64 = try load(v_dec_codelengths113, Int64.self)
                v_inc114 = v_n_4 &+ 1
                let v_idxprom115: Int64 = Int64(truncatingIfNeeded: v_n_4)
                let v_arrayidx116: Int64 = try displaced(v_value83, addOffset(0, scaled(Int64(v_idxprom115), 4)))
                let v_value213: Int32 = try load(v_arrayidx116, Int32.self)
                let v_idxprom117: Int64 = Int64(truncatingIfNeeded: v_value213)
                let v_arrayidx118: Int64 = try displaced(v_value209, addOffset(0, scaled(Int64(v_idxprom117), 1)))
                try store(v_arrayidx118, Int8(v_value207))
                let v_lengthlist119: Int64 = try displaced(v_s, 16)
                let v_value218: Int64 = try load(v_lengthlist119, Int64.self)
                let v_idxprom120: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx121: Int64 = try displaced(v_value218, addOffset(0, scaled(Int64(v_idxprom120), 1)))
                let v_value221: Int8 = try load(v_arrayidx121, Int8.self)
                let v_conv122: Int32 = Int32(truncatingIfNeeded: v_value221)
                let v_dec_maxlength123: Int64 = try displaced(v_c, 76)
                let v_value224: Int32 = try load(v_dec_maxlength123, Int32.self)
                let v_cmp124: Bool = v_conv122 > v_value224
                if v_cmp124 {
                    block = 21
                    continue
                }
                v_n_5 = v_inc114
                block = 22
                continue
            case 21: // if.then126
                let v_lengthlist127: Int64 = try displaced(v_s, 16)
                let v_value229: Int64 = try load(v_lengthlist127, Int64.self)
                let v_idxprom128: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx129: Int64 = try displaced(v_value229, addOffset(0, scaled(Int64(v_idxprom128), 1)))
                let v_value232: Int8 = try load(v_arrayidx129, Int8.self)
                let v_conv130: Int32 = Int32(truncatingIfNeeded: v_value232)
                let v_dec_maxlength131: Int64 = try displaced(v_c, 76)
                try store(v_dec_maxlength131, Int32(v_conv130))
                v_n_5 = v_inc114
                block = 22
                continue
            case 22: // for.inc134
                v_inc135 = v_i_5 &+ 1
                (v_n_4, v_i_5) = (v_n_5, v_inc135)
                block = 18
                continue
            case 23: // for.end136
                let v_cmp137: Bool = v_n_4 == 1
                if v_cmp137 {
                    block = 24
                    continue
                }
                block = 26
                continue
            case 24: // land.lhs.true
                let v_dec_maxlength139: Int64 = try displaced(v_c, 76)
                let v_value243: Int32 = try load(v_dec_maxlength139, Int32.self)
                let v_cmp140: Bool = v_value243 == 1
                if v_cmp140 {
                    block = 25
                    continue
                }
                block = 26
                continue
            case 25: // if.then142
                let v_dec_firsttablen: Int64 = try displaced(v_c, 72)
                try store(v_dec_firsttablen, Int32(1))
                let v_call143: Int64 = try port_calloc(2, 4)
                let v_dec_firsttable: Int64 = try displaced(v_c, 64)
                try store(v_dec_firsttable, Int64(v_call143))
                let v_dec_firsttable144: Int64 = try displaced(v_c, 64)
                let v_value254: Int64 = try load(v_dec_firsttable144, Int64.self)
                let v_arrayidx145: Int64 = try displaced(v_value254, 4)
                try store(v_arrayidx145, Int32(1))
                let v_dec_firsttable146: Int64 = try displaced(v_c, 64)
                let v_value258: Int64 = try load(v_dec_firsttable146, Int64.self)
                let v_arrayidx147: Int64 = try displaced(v_value258, 0)
                try store(v_arrayidx147, Int32(1))
                v_retval_0 = 0
                block = 50
                continue
            case 26: // if.else
                let v_used_entries148: Int64 = try displaced(v_c, 16)
                let v_value263: Int64 = try load(v_used_entries148, Int64.self)
                let v_conv149: Int32 = Int32(truncatingIfNeeded: v_value263)
                let v_call150: Int32 = try port_ov_ilog(v_conv149)
                let v_sub: Int32 = v_call150 &- 4
                let v_dec_firsttablen151: Int64 = try displaced(v_c, 72)
                try store(v_dec_firsttablen151, Int32(v_sub))
                let v_dec_firsttablen152: Int64 = try displaced(v_c, 72)
                let v_value271: Int32 = try load(v_dec_firsttablen152, Int32.self)
                let v_cmp153: Bool = v_value271 < 5
                if v_cmp153 {
                    block = 27
                    continue
                }
                block = 28
                continue
            case 27: // if.then155
                let v_dec_firsttablen156: Int64 = try displaced(v_c, 72)
                try store(v_dec_firsttablen156, Int32(5))
                block = 28
                continue
            case 28: // if.end157
                let v_dec_firsttablen158: Int64 = try displaced(v_c, 72)
                let v_value280: Int32 = try load(v_dec_firsttablen158, Int32.self)
                let v_cmp159: Bool = v_value280 > 8
                if v_cmp159 {
                    block = 29
                    continue
                }
                block = 30
                continue
            case 29: // if.then161
                let v_dec_firsttablen162: Int64 = try displaced(v_c, 72)
                try store(v_dec_firsttablen162, Int32(8))
                block = 30
                continue
            case 30: // if.end163
                let v_dec_firsttablen164: Int64 = try displaced(v_c, 72)
                let v_value289: Int32 = try load(v_dec_firsttablen164, Int32.self)
                v_shl = 1 << v_value289
                let v_conv165: Int64 = Int64(truncatingIfNeeded: v_shl)
                let v_call166: Int64 = try port_calloc(v_conv165, 4)
                let v_dec_firsttable167: Int64 = try displaced(v_c, 64)
                try store(v_dec_firsttable167, Int64(v_call166))
                v_i_6 = 0
                block = 31
                continue
            case 31: // for.cond168
                let v_cmp169: Bool = v_i_6 < v_n_4
                if v_cmp169 {
                    block = 32
                    continue
                }
                block = 37
                continue
            case 32: // for.body171
                let v_dec_codelengths172: Int64 = try displaced(v_c, 56)
                let v_value305: Int64 = try load(v_dec_codelengths172, Int64.self)
                let v_idxprom173: Int64 = Int64(truncatingIfNeeded: v_i_6)
                let v_arrayidx174: Int64 = try displaced(v_value305, addOffset(0, scaled(Int64(v_idxprom173), 1)))
                let v_value308: Int8 = try load(v_arrayidx174, Int8.self)
                let v_conv175: Int32 = Int32(truncatingIfNeeded: v_value308)
                let v_dec_firsttablen176: Int64 = try displaced(v_c, 72)
                let v_value311: Int32 = try load(v_dec_firsttablen176, Int32.self)
                let v_cmp177: Bool = v_conv175 <= v_value311
                if v_cmp177 {
                    block = 33
                    continue
                }
                block = 36
                continue
            case 33: // if.then179
                let v_codelist180: Int64 = try displaced(v_c, 40)
                let v_value316: Int64 = try load(v_codelist180, Int64.self)
                let v_idxprom181: Int64 = Int64(truncatingIfNeeded: v_i_6)
                let v_arrayidx182: Int64 = try displaced(v_value316, addOffset(0, scaled(Int64(v_idxprom181), 4)))
                let v_value319: Int32 = try load(v_arrayidx182, Int32.self)
                v_call183 = try port_bitreverse_73(v_value319)
                v_j_0 = 0
                block = 34
                continue
            case 34: // for.cond184
                let v_dec_firsttablen185: Int64 = try displaced(v_c, 72)
                let v_value327: Int32 = try load(v_dec_firsttablen185, Int32.self)
                let v_dec_codelengths186: Int64 = try displaced(v_c, 56)
                let v_value329: Int64 = try load(v_dec_codelengths186, Int64.self)
                let v_idxprom187: Int64 = Int64(truncatingIfNeeded: v_i_6)
                let v_arrayidx188: Int64 = try displaced(v_value329, addOffset(0, scaled(Int64(v_idxprom187), 1)))
                let v_value332: Int8 = try load(v_arrayidx188, Int8.self)
                let v_conv189: Int32 = Int32(truncatingIfNeeded: v_value332)
                let v_sub190: Int32 = v_value327 &- v_conv189
                let v_shl191: Int32 = 1 << v_sub190
                let v_cmp192: Bool = v_j_0 < v_shl191
                if v_cmp192 {
                    block = 35
                    continue
                }
                block = 36
                continue
            case 35: // for.body194
                let v_add: Int32 = v_i_6 &+ 1
                let v_dec_firsttable195: Int64 = try displaced(v_c, 64)
                let v_value340: Int64 = try load(v_dec_firsttable195, Int64.self)
                let v_dec_codelengths196: Int64 = try displaced(v_c, 56)
                let v_value342: Int64 = try load(v_dec_codelengths196, Int64.self)
                let v_idxprom197: Int64 = Int64(truncatingIfNeeded: v_i_6)
                let v_arrayidx198: Int64 = try displaced(v_value342, addOffset(0, scaled(Int64(v_idxprom197), 1)))
                let v_value345: Int8 = try load(v_arrayidx198, Int8.self)
                let v_conv199: Int32 = Int32(truncatingIfNeeded: v_value345)
                let v_shl200: Int32 = v_j_0 << v_conv199
                let v_or: Int32 = v_call183 | v_shl200
                let v_idxprom201: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_or))
                let v_arrayidx202: Int64 = try displaced(v_value340, addOffset(0, scaled(Int64(v_idxprom201), 4)))
                try store(v_arrayidx202, Int32(v_add))
                v_inc204 = v_j_0 &+ 1
                v_j_0 = v_inc204
                block = 34
                continue
            case 36: // for.inc207
                v_inc208 = v_i_6 &+ 1
                v_i_6 = v_inc208
                block = 31
                continue
            case 37: // for.end209
                let v_dec_firsttablen210: Int64 = try displaced(v_c, 72)
                let v_value355: Int32 = try load(v_dec_firsttablen210, Int32.self)
                let v_sub211: Int32 = 31 &- v_value355
                let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_sub211))
                let v_shl212: Int64 = 4294967294 << v_sh_prom
                v_conv213 = Int32(truncatingIfNeeded: v_shl212)
                (v_i_7, v_lo_0, v_hi_0) = (0, 0, 0)
                block = 38
                continue
            case 38: // for.cond214
                let v_cmp215: Bool = v_i_7 < v_shl
                if v_cmp215 {
                    block = 39
                    continue
                }
                v_retval_0 = 0
                block = 50
                continue
            case 39: // for.body217
                let v_dec_firsttablen218: Int64 = try displaced(v_c, 72)
                let v_value373: Int32 = try load(v_dec_firsttablen218, Int32.self)
                let v_sub219: Int32 = 32 &- v_value373
                v_shl220 = v_i_7 << v_sub219
                let v_dec_firsttable221: Int64 = try displaced(v_c, 64)
                let v_value377: Int64 = try load(v_dec_firsttable221, Int64.self)
                let v_call222: Int32 = try port_bitreverse_73(v_shl220)
                let v_idxprom223: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call222))
                let v_arrayidx224: Int64 = try displaced(v_value377, addOffset(0, scaled(Int64(v_idxprom223), 4)))
                let v_value381: Int32 = try load(v_arrayidx224, Int32.self)
                let v_cmp225: Bool = v_value381 == 0
                if v_cmp225 {
                    v_lo_1 = v_lo_0
                    block = 40
                    continue
                }
                (v_lo_2, v_hi_2) = (v_lo_0, v_hi_0)
                block = 48
                continue
            case 40: // while.cond
                let v_add228: Int64 = v_lo_1 &+ 1
                let v_conv229: Int64 = Int64(truncatingIfNeeded: v_n_4)
                let v_cmp230: Bool = v_add228 < v_conv229
                if v_cmp230 {
                    block = 41
                    continue
                }
                block = 43
                continue
            case 41: // land.rhs
                let v_codelist232: Int64 = try displaced(v_c, 40)
                let v_value395: Int64 = try load(v_codelist232, Int64.self)
                let v_add233: Int64 = v_lo_1 &+ 1
                let v_arrayidx234: Int64 = try displaced(v_value395, addOffset(0, scaled(Int64(v_add233), 4)))
                let v_value398: Int32 = try load(v_arrayidx234, Int32.self)
                let v_cmp235: Bool = UInt32(bitPattern: v_value398) <= UInt32(bitPattern: v_shl220)
                if v_cmp235 {
                    block = 42
                    continue
                }
                block = 43
                continue
            case 42: // while.body
                v_inc237 = v_lo_1 &+ 1
                v_lo_1 = v_inc237
                block = 40
                continue
            case 43: // while.end
                v_hi_1 = v_hi_0
                block = 44
                continue
            case 44: // while.cond238
                let v_conv239: Int64 = Int64(truncatingIfNeeded: v_n_4)
                let v_cmp240: Bool = v_hi_1 < v_conv239
                if v_cmp240 {
                    block = 45
                    continue
                }
                block = 47
                continue
            case 45: // land.rhs242
                let v_codelist243: Int64 = try displaced(v_c, 40)
                let v_value413: Int64 = try load(v_codelist243, Int64.self)
                let v_arrayidx244: Int64 = try displaced(v_value413, addOffset(0, scaled(Int64(v_hi_1), 4)))
                let v_value415: Int32 = try load(v_arrayidx244, Int32.self)
                let v_and: Int32 = v_value415 & v_conv213
                let v_cmp245: Bool = UInt32(bitPattern: v_shl220) >= UInt32(bitPattern: v_and)
                if v_cmp245 {
                    block = 46
                    continue
                }
                block = 47
                continue
            case 46: // while.body248
                v_inc249 = v_hi_1 &+ 1
                v_hi_1 = v_inc249
                block = 44
                continue
            case 47: // while.end250
                let v_conv251: Int64 = Int64(truncatingIfNeeded: v_n_4)
                let v_sub252: Int64 = v_conv251 &- v_hi_1
                let v_cmp253: Bool = UInt64(bitPattern: v_lo_1) > UInt64(bitPattern: 32767)
                let v_spec_select136: Int64 = v_cmp253 ? 32767 : v_lo_1
                let v_cmp257: Bool = UInt64(bitPattern: v_sub252) > UInt64(bitPattern: 32767)
                let v_hival_0: Int64 = v_cmp257 ? 32767 : v_sub252
                let v_shl261: Int64 = v_spec_select136 << 15
                let v_or262: Int64 = 2147483648 | v_shl261
                let v_or263: Int64 = v_or262 | v_hival_0
                let v_conv264: Int32 = Int32(truncatingIfNeeded: v_or263)
                let v_dec_firsttable265: Int64 = try displaced(v_c, 64)
                let v_value431: Int64 = try load(v_dec_firsttable265, Int64.self)
                let v_call266: Int32 = try port_bitreverse_73(v_shl220)
                let v_idxprom267: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call266))
                let v_arrayidx268: Int64 = try displaced(v_value431, addOffset(0, scaled(Int64(v_idxprom267), 4)))
                try store(v_arrayidx268, Int32(v_conv264))
                (v_lo_2, v_hi_2) = (v_lo_1, v_hi_1)
                block = 48
                continue
            case 48: // for.inc270
                v_inc271 = v_i_7 &+ 1
                (v_i_7, v_lo_0, v_hi_0) = (v_inc271, v_lo_2, v_hi_2)
                block = 38
                continue
            case 49: // err_out
                try port_vorbis_book_clear(v_c)
                v_retval_0 = -1
                block = 50
                continue
            case 50: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_book_init_encode(_ v_c: Int64, _ v_s: Int64) throws -> Int32 {
        try port_llvm_memset_p0_i64(v_c, 0, 96, false)
        let v_c1: Int64 = try displaced(v_c, 24)
        try store(v_c1, Int64(v_s))
        let v_entries: Int64 = try displaced(v_s, 8)
        let v_value7: Int64 = try load(v_entries, Int64.self)
        let v_entries2: Int64 = try displaced(v_c, 8)
        try store(v_entries2, Int64(v_value7))
        let v_entries3: Int64 = try displaced(v_s, 8)
        let v_value11: Int64 = try load(v_entries3, Int64.self)
        let v_used_entries: Int64 = try displaced(v_c, 16)
        try store(v_used_entries, Int64(v_value11))
        let v_dim: Int64 = try displaced(v_s, 0)
        let v_value15: Int64 = try load(v_dim, Int64.self)
        let v_dim4: Int64 = try displaced(v_c, 0)
        try store(v_dim4, Int64(v_value15))
        let v_lengthlist: Int64 = try displaced(v_s, 16)
        let v_value19: Int64 = try load(v_lengthlist, Int64.self)
        let v_entries5: Int64 = try displaced(v_s, 8)
        let v_value21: Int64 = try load(v_entries5, Int64.self)
        let v_call: Int64 = try makeCodewords(v_value19, v_value21, 0)
        let v_codelist: Int64 = try displaced(v_c, 40)
        try store(v_codelist, Int64(v_call))
        let v_call6: Int64 = try port__book_maptype1_quantvals(v_s)
        let v_conv: Int32 = Int32(truncatingIfNeeded: v_call6)
        let v_quantvals: Int64 = try displaced(v_c, 80)
        try store(v_quantvals, Int32(v_conv))
        let v_q_min: Int64 = try displaced(v_s, 32)
        let v_value32: Int64 = try load(v_q_min, Int64.self)
        let v_call7: Float = try port__float32_unpack(v_value32)
        let v_conv8: Double = Double(v_call7)
        let v_value36: Double = try port_llvm_rint_f64(v_conv8)
        let v_conv9: Int32 = truncateInteger(v_value36, Int32.self)
        let v_minval: Int64 = try displaced(v_c, 84)
        try store(v_minval, Int32(v_conv9))
        let v_q_delta: Int64 = try displaced(v_s, 40)
        let v_value42: Int64 = try load(v_q_delta, Int64.self)
        let v_call10: Float = try port__float32_unpack(v_value42)
        let v_conv11: Double = Double(v_call10)
        let v_value45: Double = try port_llvm_rint_f64(v_conv11)
        let v_conv12: Int32 = truncateInteger(v_value45, Int32.self)
        let v_delta: Int64 = try displaced(v_c, 88)
        try store(v_delta, Int32(v_conv12))
        return 0
    }

    @_spi(Port) public func port_vorbis_staticbook_destroy(_ v_b: Int64) throws -> Void {
        let v_allocedp: Int64 = try displaced(v_b, 64)
        let v_value2: Int32 = try load(v_allocedp, Int32.self)
        let v_tobool: Bool = v_value2 != 0
        if v_tobool {
            let v_quantlist: Int64 = try displaced(v_b, 56)
            let v_value9: Int64 = try load(v_quantlist, Int64.self)
            let v_tobool1: Bool = v_value9 != 0
            if v_tobool1 {
                let v_quantlist3: Int64 = try displaced(v_b, 56)
                let v_value15: Int64 = try load(v_quantlist3, Int64.self)
                try port_free(v_value15)
            } else {
            }
            let v_lengthlist: Int64 = try displaced(v_b, 16)
            let v_value20: Int64 = try load(v_lengthlist, Int64.self)
            let v_tobool4: Bool = v_value20 != 0
            if v_tobool4 {
                let v_lengthlist6: Int64 = try displaced(v_b, 16)
                let v_value26: Int64 = try load(v_lengthlist6, Int64.self)
                try port_free(v_value26)
            } else {
            }
            try port_llvm_memset_p0_i64(v_b, 0, 72, false)
            try port_free(v_b)
        } else {
        }
        return
    }
}
