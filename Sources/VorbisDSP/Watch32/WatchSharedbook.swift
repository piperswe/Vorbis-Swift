// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__book_maptype1_quantvals(_ v_b: Int32) -> Int32 {
    var v_acc_0: Int32 = 0
    var v_acc1_0: Int32 = 0
    var v_acc1_1: Int32 = 0
    var v_dec: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc46: Int32 = 0
    var v_mul: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_vals_1: Int32 = 0
    var v_vals_2: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_entries: Int32 = (v_b) &+ (4)
            let v_value2: Int32 = load(v_entries, Int32.self)
            let v_cmp: Bool = v_value2 < 1
            if v_cmp {
                v_retval_0 = 0
                block = 14
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_entries1: Int32 = (v_b) &+ (4)
            let v_value9: Int32 = load(v_entries1, Int32.self)
            let v_conv: Float = Float(v_value9)
            let v_conv2: Double = Double(v_conv)
            let v_dim: Int32 = (v_b)
            let v_value13: Int32 = load(v_dim, Int32.self)
            let v_conv3: Float = Float(v_value13)
            let v_div: Float = Float(bitPattern: 1065353216) / v_conv3
            let v_conv4: Double = Double(v_div)
            let v_value17: Double = watch_llvm_pow_f64(v_conv2, v_conv4)
            let v_value19: Double = watch_llvm_floor_f64(v_value17)
            let v_conv5: Int32 = truncateInteger(v_value19, Int32.self)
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
            let v_dim10: Int32 = (v_b)
            let v_value39: Int32 = load(v_dim10, Int32.self)
            let v_cmp11: Bool = v_i_0 < v_value39
            if v_cmp11 {
                block = 4
                continue
            }
            block = 6
            continue
        case 4: // for.body
            let v_entries13: Int32 = (v_b) &+ (4)
            let v_value45: Int32 = load(v_entries13, Int32.self)
            let v_div14: Int32 = v_value45 / v_vals_1
            let v_cmp15: Bool = v_div14 < v_acc_0
            if v_cmp15 {
                block = 6
                continue
            }
            block = 5
            continue
        case 5: // if.end18
            v_mul = v_acc_0 &* v_vals_1
            let v_add: Int32 = v_vals_1 &+ 1
            let v_div19: Int32 = 2147483647 / v_add
            let v_cmp20: Bool = v_div19 < v_acc1_0
            let v_add23: Int32 = v_vals_1 &+ 1
            let v_mul24: Int32 = v_acc1_0 &* v_add23
            v_acc1_1 = v_cmp20 ? 2147483647 : v_mul24
            v_inc = v_i_0 &+ 1
            (v_acc_0, v_acc1_0, v_i_0) = (v_mul, v_acc1_1, v_inc)
            block = 3
            continue
        case 6: // for.end
            let v_dim26: Int32 = (v_b)
            let v_value56: Int32 = load(v_dim26, Int32.self)
            let v_cmp27: Bool = v_i_0 >= v_value56
            if v_cmp27 {
                block = 7
                continue
            }
            block = 9
            continue
        case 7: // land.lhs.true
            let v_entries29: Int32 = (v_b) &+ (4)
            let v_value62: Int32 = load(v_entries29, Int32.self)
            let v_cmp30: Bool = v_acc_0 <= v_value62
            if v_cmp30 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // land.lhs.true32
            let v_entries33: Int32 = (v_b) &+ (4)
            let v_value67: Int32 = load(v_entries33, Int32.self)
            let v_cmp34: Bool = v_acc1_0 > v_value67
            if v_cmp34 {
                v_retval_0 = v_vals_1
                block = 14
                continue
            }
            block = 9
            continue
        case 9: // if.else37
            let v_dim38: Int32 = (v_b)
            let v_value71: Int32 = load(v_dim38, Int32.self)
            let v_cmp39: Bool = v_i_0 < v_value71
            if v_cmp39 {
                block = 11
                continue
            }
            block = 10
            continue
        case 10: // lor.lhs.false
            let v_entries41: Int32 = (v_b) &+ (4)
            let v_value77: Int32 = load(v_entries41, Int32.self)
            let v_cmp42: Bool = v_acc_0 > v_value77
            if v_cmp42 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // if.then44
            v_dec = v_vals_1 &+ -1
            v_vals_2 = v_dec
            block = 13
            continue
        case 12: // if.else45
            v_inc46 = v_vals_1 &+ 1
            v_vals_2 = v_inc46
            block = 13
            continue
        case 13: // if.end48
            v_vals_1 = v_vals_2
            block = 2
            continue
        case 14: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch__book_unquantize(_ v_b: Int32, _ v_n: Int32, _ v_sparsemap: Int32) -> Int32 {
    var v_call: Float = 0
    var v_call3: Float = 0
    var v_call4: Int32 = 0
    var v_call6: Int32 = 0
    var v_conv25: Float = 0
    var v_conv81: Float = 0
    var v_count_0: Int32 = 0
    var v_count_1: Int32 = 0
    var v_count_2: Int32 = 0
    var v_count_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc100: Int32 = 0
    var v_inc102: Int32 = 0
    var v_inc105: Int32 = 0
    var v_inc41: Int32 = 0
    var v_inc44: Int32 = 0
    var v_indexdiv_0: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_last_0: Float = 0
    var v_last61_0: Float = 0
    var v_mul40: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Float = 0
    var v_spec_select65: Float = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_maptype: Int32 = (v_b) &+ (12)
            let v_value4: Int32 = load(v_maptype, Int32.self)
            let v_cmp: Bool = v_value4 == 1
            if v_cmp {
                block = 2
                continue
            }
            block = 1
            continue
        case 1: // lor.lhs.false
            let v_maptype1: Int32 = (v_b) &+ (12)
            let v_value11: Int32 = load(v_maptype1, Int32.self)
            let v_cmp2: Bool = v_value11 == 2
            if v_cmp2 {
                block = 2
                continue
            }
            v_retval_0 = 0
            block = 26
            continue
        case 2: // if.then
            let v_q_min: Int32 = (v_b) &+ (16)
            let v_value16: Int32 = load(v_q_min, Int32.self)
            v_call = watch__float32_unpack(v_value16)
            let v_q_delta: Int32 = (v_b) &+ (20)
            let v_value20: Int32 = load(v_q_delta, Int32.self)
            v_call3 = watch__float32_unpack(v_value20)
            let v_dim: Int32 = (v_b)
            let v_value23: Int32 = load(v_dim, Int32.self)
            let v_mul: Int32 = v_n &* v_value23
            v_call4 = watch_calloc(v_mul, 4)
            let v_maptype5: Int32 = (v_b) &+ (12)
            let v_value28: Int32 = load(v_maptype5, Int32.self)
            switch v_value28 {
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
            v_call6 = watch__book_maptype1_quantvals(v_b)
            (v_count_0, v_j_0) = (0, 0)
            block = 4
            continue
        case 4: // for.cond
            let v_entries: Int32 = (v_b) &+ (4)
            let v_value42: Int32 = load(v_entries, Int32.self)
            let v_cmp7: Bool = v_j_0 < v_value42
            if v_cmp7 {
                block = 5
                continue
            }
            v_retval_0 = v_call4
            block = 26
            continue
        case 5: // for.body
            let v_magicptr: Int32 = Int32(truncatingIfNeeded: v_sparsemap)
            let v_cond: Bool = v_magicptr == 0
            if v_cond {
                block = 7
                continue
            }
            block = 6
            continue
        case 6: // land.lhs.true
            let v_lengthlist: Int32 = (v_b) &+ (8)
            let v_value52: Int32 = load(v_lengthlist, Int32.self)
            let v_arrayidx: Int32 = (v_value52) &+ (Int32(truncatingIfNeeded: v_j_0) &* 1)
            let v_value54: Int8 = load(v_arrayidx, Int8.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value54)
            let v_tobool8: Bool = v_conv == 0
            let v_tobool10: Bool = v_sparsemap != 0
            let v_or_cond: Bool = v_tobool8 && v_tobool10
            if v_or_cond {
                v_count_1 = v_count_0
                block = 14
                continue
            }
            block = 7
            continue
        case 7: // if.then11
            (v_k_0, v_last_0, v_indexdiv_0) = (0, Float(bitPattern: 0), 1)
            block = 8
            continue
        case 8: // for.cond12
            let v_dim13: Int32 = (v_b)
            let v_value70: Int32 = load(v_dim13, Int32.self)
            let v_cmp14: Bool = v_k_0 < v_value70
            if v_cmp14 {
                block = 9
                continue
            }
            block = 13
            continue
        case 9: // for.body16
            let v_div: Int32 = v_j_0 / v_indexdiv_0
            let v_rem: Int32 = v_div % v_call6
            let v_quantlist: Int32 = (v_b) &+ (32)
            let v_value78: Int32 = load(v_quantlist, Int32.self)
            let v_arrayidx17: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_rem) &* 4)
            let v_value80: Int32 = load(v_arrayidx17, Int32.self)
            let v_conv18: Float = Float(v_value80)
            let v_conv19: Double = Double(v_conv18)
            let v_value83: Double = watch_llvm_fabs_f64(v_conv19)
            let v_conv20: Double = Double(v_call3)
            let v_mul21: Double = v_value83 * v_conv20
            let v_conv22: Double = Double(v_call)
            let v_add: Double = v_mul21 + v_conv22
            let v_conv23: Double = Double(v_last_0)
            let v_add24: Double = v_add + v_conv23
            v_conv25 = Float(v_add24)
            let v_q_sequencep: Int32 = (v_b) &+ (28)
            let v_value93: Int32 = load(v_q_sequencep, Int32.self)
            let v_tobool26: Bool = v_value93 != 0
            v_spec_select = v_tobool26 ? v_conv25 : v_last_0
            let v_tobool28: Bool = v_sparsemap != 0
            if v_tobool28 {
                block = 10
                continue
            }
            block = 11
            continue
        case 10: // if.then29
            let v_arrayidx30: Int32 = (v_sparsemap) &+ (Int32(truncatingIfNeeded: v_count_0) &* 4)
            let v_value100: Int32 = load(v_arrayidx30, Int32.self)
            let v_dim31: Int32 = (v_b)
            let v_value102: Int32 = load(v_dim31, Int32.self)
            let v_mul32: Int32 = v_value100 &* v_value102
            let v_add33: Int32 = v_mul32 &+ v_k_0
            let v_arrayidx34: Int32 = (v_call4) &+ (Int32(truncatingIfNeeded: v_add33) &* 4)
            store(v_arrayidx34, Float(v_conv25))
            block = 12
            continue
        case 11: // if.else
            let v_dim35: Int32 = (v_b)
            let v_value109: Int32 = load(v_dim35, Int32.self)
            let v_mul36: Int32 = v_count_0 &* v_value109
            let v_add37: Int32 = v_mul36 &+ v_k_0
            let v_arrayidx38: Int32 = (v_call4) &+ (Int32(truncatingIfNeeded: v_add37) &* 4)
            store(v_arrayidx38, Float(v_conv25))
            block = 12
            continue
        case 12: // if.end39
            v_mul40 = v_indexdiv_0 &* v_call6
            v_inc = v_k_0 &+ 1
            (v_k_0, v_last_0, v_indexdiv_0) = (v_inc, v_spec_select, v_mul40)
            block = 8
            continue
        case 13: // for.end
            v_inc41 = v_count_0 &+ 1
            v_count_1 = v_inc41
            block = 14
            continue
        case 14: // for.inc43
            v_inc44 = v_j_0 &+ 1
            (v_count_0, v_j_0) = (v_count_1, v_inc44)
            block = 4
            continue
        case 15: // for.cond47
            let v_entries48: Int32 = (v_b) &+ (4)
            let v_value125: Int32 = load(v_entries48, Int32.self)
            let v_cmp49: Bool = v_j_1 < v_value125
            if v_cmp49 {
                block = 16
                continue
            }
            v_retval_0 = v_call4
            block = 26
            continue
        case 16: // for.body51
            let v_magicptr63: Int32 = Int32(truncatingIfNeeded: v_sparsemap)
            let v_cond66: Bool = v_magicptr63 == 0
            if v_cond66 {
                block = 18
                continue
            }
            block = 17
            continue
        case 17: // land.lhs.true53
            let v_lengthlist54: Int32 = (v_b) &+ (8)
            let v_value135: Int32 = load(v_lengthlist54, Int32.self)
            let v_arrayidx55: Int32 = (v_value135) &+ (Int32(truncatingIfNeeded: v_j_1) &* 1)
            let v_value137: Int8 = load(v_arrayidx55, Int8.self)
            let v_conv56: Int32 = Int32(truncatingIfNeeded: v_value137)
            let v_tobool57: Bool = v_conv56 == 0
            let v_tobool59: Bool = v_sparsemap != 0
            let v_or_cond64: Bool = v_tobool57 && v_tobool59
            if v_or_cond64 {
                v_count_3 = v_count_2
                block = 25
                continue
            }
            block = 18
            continue
        case 18: // if.then60
            (v_k_1, v_last61_0) = (0, Float(bitPattern: 0))
            block = 19
            continue
        case 19: // for.cond62
            let v_dim63: Int32 = (v_b)
            let v_value151: Int32 = load(v_dim63, Int32.self)
            let v_cmp64: Bool = v_k_1 < v_value151
            if v_cmp64 {
                block = 20
                continue
            }
            block = 24
            continue
        case 20: // for.body66
            let v_quantlist68: Int32 = (v_b) &+ (32)
            let v_value157: Int32 = load(v_quantlist68, Int32.self)
            let v_dim69: Int32 = (v_b)
            let v_value159: Int32 = load(v_dim69, Int32.self)
            let v_mul70: Int32 = v_j_1 &* v_value159
            let v_add71: Int32 = v_mul70 &+ v_k_1
            let v_arrayidx72: Int32 = (v_value157) &+ (Int32(truncatingIfNeeded: v_add71) &* 4)
            let v_value163: Int32 = load(v_arrayidx72, Int32.self)
            let v_conv73: Float = Float(v_value163)
            let v_conv74: Double = Double(v_conv73)
            let v_value166: Double = watch_llvm_fabs_f64(v_conv74)
            let v_conv75: Double = Double(v_call3)
            let v_mul76: Double = v_value166 * v_conv75
            let v_conv77: Double = Double(v_call)
            let v_add78: Double = v_mul76 + v_conv77
            let v_conv79: Double = Double(v_last61_0)
            let v_add80: Double = v_add78 + v_conv79
            v_conv81 = Float(v_add80)
            let v_q_sequencep82: Int32 = (v_b) &+ (28)
            let v_value175: Int32 = load(v_q_sequencep82, Int32.self)
            let v_tobool83: Bool = v_value175 != 0
            v_spec_select65 = v_tobool83 ? v_conv81 : v_last61_0
            let v_tobool86: Bool = v_sparsemap != 0
            if v_tobool86 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // if.then87
            let v_arrayidx88: Int32 = (v_sparsemap) &+ (Int32(truncatingIfNeeded: v_count_2) &* 4)
            let v_value182: Int32 = load(v_arrayidx88, Int32.self)
            let v_dim89: Int32 = (v_b)
            let v_value184: Int32 = load(v_dim89, Int32.self)
            let v_mul90: Int32 = v_value182 &* v_value184
            let v_add91: Int32 = v_mul90 &+ v_k_1
            let v_arrayidx92: Int32 = (v_call4) &+ (Int32(truncatingIfNeeded: v_add91) &* 4)
            store(v_arrayidx92, Float(v_conv81))
            block = 23
            continue
        case 22: // if.else93
            let v_dim94: Int32 = (v_b)
            let v_value191: Int32 = load(v_dim94, Int32.self)
            let v_mul95: Int32 = v_count_2 &* v_value191
            let v_add96: Int32 = v_mul95 &+ v_k_1
            let v_arrayidx97: Int32 = (v_call4) &+ (Int32(truncatingIfNeeded: v_add96) &* 4)
            store(v_arrayidx97, Float(v_conv81))
            block = 23
            continue
        case 23: // for.inc99
            v_inc100 = v_k_1 &+ 1
            (v_k_1, v_last61_0) = (v_inc100, v_spec_select65)
            block = 19
            continue
        case 24: // for.end101
            v_inc102 = v_count_2 &+ 1
            v_count_3 = v_inc102
            block = 25
            continue
        case 25: // for.inc104
            v_inc105 = v_j_1 &+ 1
            (v_count_2, v_j_1) = (v_count_3, v_inc105)
            block = 15
            continue
        case 26: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__float32_pack(_ v_val: Float) -> Int32 {
    let v_cmp: Bool = v_val < Float(bitPattern: 0)
    let v_fneg: Float = -(v_val)
    let v_sign_0: Int32 = v_cmp ? -2147483648 : 0
    let v_val_addr_0: Float = v_cmp ? v_fneg : v_val
    let v_conv: Double = Double(v_val_addr_0)
    let v_value6: Double = watch_llvm_log_f64(v_conv)
    let v_value8: Double = watch_llvm_log_f64(Double(bitPattern: 4611686018427387904))
    let v_div: Double = v_value6 / v_value8
    let v_add: Double = v_div + Double(bitPattern: 4562254508917369340)
    let v_value11: Double = watch_llvm_floor_f64(v_add)
    let v_conv1: Int32 = truncateInteger(v_value11, Int32.self)
    let v_conv2: Double = Double(v_val_addr_0)
    let v_sub: Int32 = 20 &- v_conv1
    let v_call: Double = watch_ldexp(v_conv2, v_sub)
    let v_value18: Double = watch_llvm_rint_f64(v_call)
    let v_conv3: Int32 = truncateInteger(v_value18, Int32.self)
    let v_add4: Int32 = v_conv1 &+ 768
    let v_shl: Int32 = v_add4 << 21
    let v_or: Int32 = v_sign_0 | v_shl
    let v_or5: Int32 = v_or | v_conv3
    return v_or5
}

func watch__float32_unpack(_ v_val: Int32) -> Float {
    let v_and: Int32 = v_val & 2097151
    let v_conv: Double = Double(v_and)
    let v_and1: Int32 = v_val & -2147483648
    let v_and2: Int32 = v_val & 2145386496
    let v_shr: Int32 = v_and2 >> 21
    let v_tobool: Bool = v_and1 != 0
    let v_fneg: Double = -(v_conv)
    let v_spec_select: Double = v_tobool ? v_fneg : v_conv
    let v_sub: Int32 = v_shr &- 20
    let v_sub3: Int32 = v_sub &- 768
    let v_cmp: Bool = v_sub3 > 63
    let v_exp_0: Int32 = v_cmp ? 63 : v_sub3
    let v_cmp7: Bool = v_exp_0 < -63
    let v_exp_1: Int32 = v_cmp7 ? -63 : v_exp_0
    let v_call: Double = watch_ldexp(v_spec_select, v_exp_1)
    let v_conv11: Float = Float(v_call)
    return v_conv11
}

func watch__make_words(_ v_l: Int32, _ v_n: Int32, _ v_sparsecount: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_call: Int32 = 0
    var v_conv: Int32 = 0
    var v_count_0: Int32 = 0
    var v_count_2: Int32 = 0
    var v_count_3: Int32 = 0
    var v_count_5: Int32 = 0
    var v_dec: Int32 = 0
    var v_entry3_0: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc101: Int32 = 0
    var v_inc105: Int32 = 0
    var v_inc109: Int32 = 0
    var v_inc45: Int32 = 0
    var v_inc55: Int32 = 0
    var v_inc76: Int32 = 0
    var v_inc94: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_marker: Int32 = 0
    var v_or: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_temp_0: Int32 = 0
    var v_value32: Int32 = 0
    var v_value90: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_marker = Int32(truncatingIfNeeded: stack.allocate(132 * Int(1)))
            let v_tobool: Bool = v_sparsecount != 0
            let v_sparsecount_n: Int32 = v_tobool ? v_sparsecount : v_n
            let v_mul: Int32 = v_sparsecount_n &* 4
            v_call = watch_malloc(v_mul)
            let v_arraydecay: Int32 = (v_marker)
            watch_llvm_memset_p0_i32(v_arraydecay, 0, 132, false)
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
            let v_arrayidx: Int32 = (v_l) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1)
            let v_value25: Int8 = load(v_arrayidx, Int8.self)
            v_conv = Int32(truncatingIfNeeded: v_value25)
            let v_cmp1: Bool = v_conv > 0
            if v_cmp1 {
                block = 3
                continue
            }
            block = 16
            continue
        case 3: // if.then
            let v_arrayidx4: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_conv) &* 4)
            v_value32 = load(v_arrayidx4, Int32.self)
            let v_cmp5: Bool = v_conv < 32
            let v_shr: Int32 = Int32(bitPattern: UInt32(bitPattern: v_value32) >> v_conv)
            let v_tobool7: Bool = v_shr != 0
            let v_or_cond: Bool = v_cmp5 ? v_tobool7 : false
            if v_or_cond {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // if.then8
            watch_free(v_call)
            v_retval_0 = 0
            block = 32
            continue
        case 5: // if.end
            v_inc = v_count_0 &+ 1
            let v_arrayidx9: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_count_0) &* 4)
            store(v_arrayidx9, Int32(v_value32))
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
            let v_arrayidx14: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value57: Int32 = load(v_arrayidx14, Int32.self)
            let v_and: Int32 = v_value57 & 1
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
            let v_arrayidx20: Int32 = (v_marker) &+ (4)
            let v_value67: Int32 = load(v_arrayidx20, Int32.self)
            let v_inc21: Int32 = v_value67 &+ 1
            store(v_arrayidx20, Int32(v_inc21))
            block = 12
            continue
        case 10: // if.else
            let v_sub: Int32 = v_j_0 &- 1
            let v_arrayidx22: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            let v_value73: Int32 = load(v_arrayidx22, Int32.self)
            let v_shl: Int32 = v_value73 << 1
            let v_arrayidx23: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx23, Int32(v_shl))
            block = 12
            continue
        case 11: // if.end25
            let v_arrayidx26: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value79: Int32 = load(v_arrayidx26, Int32.self)
            let v_inc27: Int32 = v_value79 &+ 1
            store(v_arrayidx26, Int32(v_inc27))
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
            let v_arrayidx32: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value95: Int32 = load(v_arrayidx32, Int32.self)
            let v_shr33: Int32 = Int32(bitPattern: UInt32(bitPattern: v_value95) >> 1)
            let v_cmp34: Bool = v_shr33 == v_entry3_0
            if v_cmp34 {
                block = 15
                continue
            }
            v_count_2 = v_inc
            block = 17
            continue
        case 15: // if.then36
            let v_arrayidx37: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            v_value90 = load(v_arrayidx37, Int32.self)
            let v_sub38: Int32 = v_j_1 &- 1
            let v_arrayidx39: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_sub38) &* 4)
            let v_value102: Int32 = load(v_arrayidx39, Int32.self)
            let v_shl40: Int32 = v_value102 << 1
            let v_arrayidx41: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx41, Int32(v_shl40))
            v_inc45 = v_j_1 &+ 1
            (v_j_1, v_entry3_0) = (v_inc45, v_value90)
            block = 13
            continue
        case 16: // if.else47
            let v_cmp48: Bool = v_sparsecount == 0
            let v_inc51: Int32 = v_count_0 &+ 1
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
            let v_arrayidx60: Int32 = (v_marker) &+ (8)
            let v_value114: Int32 = load(v_arrayidx60, Int32.self)
            let v_cmp61: Bool = v_value114 == 2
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
            let v_arrayidx68: Int32 = (v_marker) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value127: Int32 = load(v_arrayidx68, Int32.self)
            let v_sub69: Int32 = 32 &- v_i_1
            let v_shr70: Int32 = Int32(bitPattern: UInt32(bitPattern: -1) >> v_sub69)
            let v_and71: Int32 = v_value127 & v_shr70
            let v_tobool72: Bool = v_and71 != 0
            if v_tobool72 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // if.then73
            watch_free(v_call)
            v_retval_0 = 0
            block = 32
            continue
        case 22: // for.inc75
            v_inc76 = v_i_1 &+ 1
            v_i_1 = v_inc76
            block = 19
            continue
        case 23: // if.end78
            (v_count_3, v_i_2) = (0, 0)
            block = 24
            continue
        case 24: // for.cond79
            let v_cmp80: Bool = v_i_2 < v_n
            if v_cmp80 {
                (v_j_2, v_temp_0) = (0, 0)
                block = 25
                continue
            }
            v_retval_0 = v_call
            block = 32
            continue
        case 25: // for.cond83
            let v_arrayidx84: Int32 = (v_l) &+ (Int32(truncatingIfNeeded: v_i_2) &* 1)
            let v_value153: Int8 = load(v_arrayidx84, Int8.self)
            let v_conv85: Int32 = Int32(truncatingIfNeeded: v_value153)
            let v_cmp86: Bool = v_j_2 < v_conv85
            if v_cmp86 {
                block = 26
                continue
            }
            block = 27
            continue
        case 26: // for.body88
            let v_shl89: Int32 = v_temp_0 << 1
            let v_arrayidx90: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_count_3) &* 4)
            let v_value160: Int32 = load(v_arrayidx90, Int32.self)
            let v_shr91: Int32 = Int32(bitPattern: UInt32(bitPattern: v_value160) >> v_j_2)
            let v_and92: Int32 = v_shr91 & 1
            v_or = v_shl89 | v_and92
            v_inc94 = v_j_2 &+ 1
            (v_j_2, v_temp_0) = (v_inc94, v_or)
            block = 25
            continue
        case 27: // for.end95
            let v_tobool96: Bool = v_sparsecount != 0
            if v_tobool96 {
                block = 28
                continue
            }
            block = 30
            continue
        case 28: // if.then97
            let v_arrayidx98: Int32 = (v_l) &+ (Int32(truncatingIfNeeded: v_i_2) &* 1)
            let v_value169: Int8 = load(v_arrayidx98, Int8.self)
            let v_tobool99: Bool = v_value169 != 0
            if v_tobool99 {
                block = 29
                continue
            }
            v_count_5 = v_count_3
            block = 31
            continue
        case 29: // if.then100
            v_inc101 = v_count_3 &+ 1
            let v_arrayidx102: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_count_3) &* 4)
            store(v_arrayidx102, Int32(v_temp_0))
            v_count_5 = v_inc101
            block = 31
            continue
        case 30: // if.else104
            v_inc105 = v_count_3 &+ 1
            let v_arrayidx106: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_count_3) &* 4)
            store(v_arrayidx106, Int32(v_temp_0))
            v_count_5 = v_inc105
            block = 31
            continue
        case 31: // for.inc108
            v_inc109 = v_i_2 &+ 1
            (v_count_3, v_i_2) = (v_count_5, v_inc109)
            block = 24
            continue
        case 32: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_ov_ilog(_ v_v: Int32) -> Int32 {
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

func watch_sort32a(_ v_a: Int32, _ v_b: Int32) -> Int32 {
    let v_value2: Int32 = load(v_a, Int32.self)
    let v_value3: Int32 = load(v_value2, Int32.self)
    let v_value4: Int32 = load(v_b, Int32.self)
    let v_value5: Int32 = load(v_value4, Int32.self)
    let v_cmp: Bool = UInt32(bitPattern: v_value3) > UInt32(bitPattern: v_value5)
    let v_conv: Int32 = v_cmp ? 1 : 0
    let v_value8: Int32 = load(v_a, Int32.self)
    let v_value9: Int32 = load(v_value8, Int32.self)
    let v_value10: Int32 = load(v_b, Int32.self)
    let v_value11: Int32 = load(v_value10, Int32.self)
    let v_cmp1: Bool = UInt32(bitPattern: v_value9) < UInt32(bitPattern: v_value11)
    let v_conv2: Int32 = v_cmp1 ? 1 : 0
    let v_sub: Int32 = v_conv &- v_conv2
    return v_sub
}

@_spi(Port) public func watch_vorbis_book_clear(_ v_b: Int32) -> Void {
    let v_valuelist: Int32 = (v_b) &+ (16)
    let v_value2: Int32 = load(v_valuelist, Int32.self)
    let v_tobool: Bool = v_value2 != 0
    if v_tobool {
        let v_valuelist1: Int32 = (v_b) &+ (16)
        let v_value9: Int32 = load(v_valuelist1, Int32.self)
        watch_free(v_value9)
    } else {
    }
    let v_codelist: Int32 = (v_b) &+ (20)
    let v_value14: Int32 = load(v_codelist, Int32.self)
    let v_tobool2: Bool = v_value14 != 0
    if v_tobool2 {
        let v_codelist4: Int32 = (v_b) &+ (20)
        let v_value20: Int32 = load(v_codelist4, Int32.self)
        watch_free(v_value20)
    } else {
    }
    let v_dec_index: Int32 = (v_b) &+ (24)
    let v_value24: Int32 = load(v_dec_index, Int32.self)
    let v_tobool6: Bool = v_value24 != 0
    if v_tobool6 {
        let v_dec_index8: Int32 = (v_b) &+ (24)
        let v_value30: Int32 = load(v_dec_index8, Int32.self)
        watch_free(v_value30)
    } else {
    }
    let v_dec_codelengths: Int32 = (v_b) &+ (28)
    let v_value34: Int32 = load(v_dec_codelengths, Int32.self)
    let v_tobool10: Bool = v_value34 != 0
    if v_tobool10 {
        let v_dec_codelengths12: Int32 = (v_b) &+ (28)
        let v_value40: Int32 = load(v_dec_codelengths12, Int32.self)
        watch_free(v_value40)
    } else {
    }
    let v_dec_firsttable: Int32 = (v_b) &+ (32)
    let v_value44: Int32 = load(v_dec_firsttable, Int32.self)
    let v_tobool14: Bool = v_value44 != 0
    if v_tobool14 {
        let v_dec_firsttable16: Int32 = (v_b) &+ (32)
        let v_value50: Int32 = load(v_dec_firsttable16, Int32.self)
        watch_free(v_value50)
    } else {
    }
    watch_llvm_memset_p0_i32(v_b, 0, 56, false)
    return
}

@_spi(Port) public func watch_vorbis_book_codelen(_ v_book: Int32, _ v_entry1: Int32) -> Int32 {
    var v_conv: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_c: Int32 = (v_book) &+ (12)
    let v_value3: Int32 = load(v_c, Int32.self)
    let v_tobool: Bool = v_value3 != 0
    if v_tobool {
        let v_c2: Int32 = (v_book) &+ (12)
        let v_value10: Int32 = load(v_c2, Int32.self)
        let v_lengthlist: Int32 = (v_value10) &+ (8)
        let v_value12: Int32 = load(v_lengthlist, Int32.self)
        let v_arrayidx: Int32 = (v_value12) &+ (Int32(truncatingIfNeeded: v_entry1) &* 1)
        let v_value14: Int8 = load(v_arrayidx, Int8.self)
        v_conv = Int32(truncatingIfNeeded: v_value14)
        v_retval_0 = v_conv
    } else {
        v_retval_0 = -1
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_book_codeword(_ v_book: Int32, _ v_entry1: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var v_value12: Int32 = 0
    let v_c: Int32 = (v_book) &+ (12)
    let v_value3: Int32 = load(v_c, Int32.self)
    let v_tobool: Bool = v_value3 != 0
    if v_tobool {
        let v_codelist: Int32 = (v_book) &+ (20)
        let v_value10: Int32 = load(v_codelist, Int32.self)
        let v_arrayidx: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_entry1) &* 4)
        v_value12 = load(v_arrayidx, Int32.self)
        v_retval_0 = v_value12
    } else {
        v_retval_0 = -1
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_book_init_decode(_ v_c: Int32, _ v_s: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call150: Int32 = 0
    var v_hi_0: Int32 = 0
    var v_hi_1: Int32 = 0
    var v_hi_2: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_i_6: Int32 = 0
    var v_i_7: Int32 = 0
    var v_inc106: Int32 = 0
    var v_inc168: Int32 = 0
    var v_inc172: Int32 = 0
    var v_inc198: Int32 = 0
    var v_inc209: Int32 = 0
    var v_inc228: Int32 = 0
    var v_inc26: Int32 = 0
    var v_inc3: Int32 = 0
    var v_inc38: Int32 = 0
    var v_inc49: Int32 = 0
    var v_inc66: Int32 = 0
    var v_inc71: Int32 = 0
    var v_inc89: Int32 = 0
    var v_j_0: Int32 = 0
    var v_lo_0: Int32 = 0
    var v_lo_1: Int32 = 0
    var v_lo_2: Int32 = 0
    var v_n_0: Int32 = 0
    var v_n_2: Int32 = 0
    var v_n_3: Int32 = 0
    var v_n_4: Int32 = 0
    var v_n_5: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shl: Int32 = 0
    var v_shl176: Int32 = 0
    var v_shl183: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_value48: Int32 = 0
    var v_value73: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            watch_llvm_memset_p0_i32(v_c, 0, 56, false)
            (v_n_0, v_i_0) = (0, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_entries: Int32 = (v_s) &+ (4)
            let v_value13: Int32 = load(v_entries, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value13
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // for.body
            let v_lengthlist: Int32 = (v_s) &+ (8)
            let v_value18: Int32 = load(v_lengthlist, Int32.self)
            let v_arrayidx: Int32 = (v_value18) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1)
            let v_value20: Int8 = load(v_arrayidx, Int8.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value20)
            let v_cmp1: Bool = v_conv > 0
            let v_inc: Int32 = v_n_0 &+ 1
            v_spec_select = v_cmp1 ? v_inc : v_n_0
            v_inc3 = v_i_0 &+ 1
            (v_n_0, v_i_0) = (v_spec_select, v_inc3)
            block = 1
            continue
        case 3: // for.end
            let v_entries4: Int32 = (v_s) &+ (4)
            let v_value26: Int32 = load(v_entries4, Int32.self)
            let v_entries5: Int32 = (v_c) &+ (4)
            store(v_entries5, Int32(v_value26))
            let v_used_entries: Int32 = (v_c) &+ (8)
            store(v_used_entries, Int32(v_n_0))
            let v_dim: Int32 = (v_s)
            let v_value32: Int32 = load(v_dim, Int32.self)
            let v_dim6: Int32 = (v_c)
            store(v_dim6, Int32(v_value32))
            let v_cmp7: Bool = v_n_0 > 0
            if v_cmp7 {
                block = 4
                continue
            }
            v_retval_0 = 0
            block = 50
            continue
        case 4: // if.then9
            let v_lengthlist10: Int32 = (v_s) &+ (8)
            let v_value40: Int32 = load(v_lengthlist10, Int32.self)
            let v_entries11: Int32 = (v_s) &+ (4)
            let v_value42: Int32 = load(v_entries11, Int32.self)
            let v_used_entries12: Int32 = (v_c) &+ (8)
            let v_value44: Int32 = load(v_used_entries12, Int32.self)
            v_call = watch__make_words(v_value40, v_value42, v_value44)
            let v_mul: Int32 = 4 &* v_n_0
            v_value48 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_cmp13: Bool = v_call == 0
            if v_cmp13 {
                block = 49
                continue
            }
            v_i_1 = 0
            block = 5
            continue
        case 5: // for.cond17
            let v_cmp18: Bool = v_i_1 < v_n_0
            if v_cmp18 {
                block = 6
                continue
            }
            block = 7
            continue
        case 6: // for.body20
            let v_arrayidx21: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value60: Int32 = load(v_arrayidx21, Int32.self)
            let v_call22: Int32 = watch_bitreverse_73(v_value60)
            let v_arrayidx23: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx23, Int32(v_call22))
            let v_add_ptr: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_arrayidx24: Int32 = (v_value48) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx24, Int32(v_add_ptr))
            v_inc26 = v_i_1 &+ 1
            v_i_1 = v_inc26
            block = 5
            continue
        case 7: // for.end27
            watch_qsort(v_value48, v_n_0, 4, Int32(truncatingIfNeeded: unsafeBitCast(watch_sort32a as @convention(c) (Int32, Int32) -> Int32, to: Int.self)))
            let v_mul28: Int32 = v_n_0 &* 4
            v_value73 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul28)))
            let v_mul29: Int32 = v_n_0 &* 4
            let v_call30: Int32 = watch_malloc(v_mul29)
            let v_codelist: Int32 = (v_c) &+ (20)
            store(v_codelist, Int32(v_call30))
            v_i_2 = 0
            block = 8
            continue
        case 8: // for.cond31
            let v_cmp32: Bool = v_i_2 < v_n_0
            if v_cmp32 {
                block = 9
                continue
            }
            v_i_3 = 0
            block = 10
            continue
        case 9: // for.body34
            let v_arrayidx35: Int32 = (v_value48) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value88: Int32 = load(v_arrayidx35, Int32.self)
            let v_sub_ptr_lhs_cast: Int32 = Int32(truncatingIfNeeded: v_value88)
            let v_sub_ptr_rhs_cast: Int32 = Int32(truncatingIfNeeded: v_call)
            let v_sub_ptr_sub: Int32 = v_sub_ptr_lhs_cast &- v_sub_ptr_rhs_cast
            let v_sub_ptr_div: Int32 = v_sub_ptr_sub / 4
            let v_arrayidx36: Int32 = (v_value73) &+ (Int32(truncatingIfNeeded: v_sub_ptr_div) &* 4)
            store(v_arrayidx36, Int32(v_i_2))
            v_inc38 = v_i_2 &+ 1
            v_i_2 = v_inc38
            block = 8
            continue
        case 10: // for.cond40
            let v_cmp41: Bool = v_i_3 < v_n_0
            if v_cmp41 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // for.body43
            let v_arrayidx44: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value103: Int32 = load(v_arrayidx44, Int32.self)
            let v_codelist45: Int32 = (v_c) &+ (20)
            let v_value105: Int32 = load(v_codelist45, Int32.self)
            let v_arrayidx46: Int32 = (v_value73) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value107: Int32 = load(v_arrayidx46, Int32.self)
            let v_arrayidx47: Int32 = (v_value105) &+ (Int32(truncatingIfNeeded: v_value107) &* 4)
            store(v_arrayidx47, Int32(v_value103))
            v_inc49 = v_i_3 &+ 1
            v_i_3 = v_inc49
            block = 10
            continue
        case 12: // for.end50
            watch_free(v_call)
            let v_call51: Int32 = watch__book_unquantize(v_s, v_n_0, v_value73)
            let v_valuelist: Int32 = (v_c) &+ (16)
            store(v_valuelist, Int32(v_call51))
            let v_mul52: Int32 = v_n_0 &* 4
            let v_call53: Int32 = watch_malloc(v_mul52)
            let v_dec_index: Int32 = (v_c) &+ (24)
            store(v_dec_index, Int32(v_call53))
            (v_n_2, v_i_4) = (0, 0)
            block = 13
            continue
        case 13: // for.cond54
            let v_entries55: Int32 = (v_s) &+ (4)
            let v_value129: Int32 = load(v_entries55, Int32.self)
            let v_cmp56: Bool = v_i_4 < v_value129
            if v_cmp56 {
                block = 14
                continue
            }
            block = 17
            continue
        case 14: // for.body58
            let v_lengthlist59: Int32 = (v_s) &+ (8)
            let v_value135: Int32 = load(v_lengthlist59, Int32.self)
            let v_arrayidx60: Int32 = (v_value135) &+ (Int32(truncatingIfNeeded: v_i_4) &* 1)
            let v_value137: Int8 = load(v_arrayidx60, Int8.self)
            let v_conv61: Int32 = Int32(truncatingIfNeeded: v_value137)
            let v_cmp62: Bool = v_conv61 > 0
            if v_cmp62 {
                block = 15
                continue
            }
            v_n_3 = v_n_2
            block = 16
            continue
        case 15: // if.then64
            let v_dec_index65: Int32 = (v_c) &+ (24)
            let v_value143: Int32 = load(v_dec_index65, Int32.self)
            v_inc66 = v_n_2 &+ 1
            let v_arrayidx67: Int32 = (v_value73) &+ (Int32(truncatingIfNeeded: v_n_2) &* 4)
            let v_value146: Int32 = load(v_arrayidx67, Int32.self)
            let v_arrayidx68: Int32 = (v_value143) &+ (Int32(truncatingIfNeeded: v_value146) &* 4)
            store(v_arrayidx68, Int32(v_i_4))
            v_n_3 = v_inc66
            block = 16
            continue
        case 16: // for.inc70
            v_inc71 = v_i_4 &+ 1
            (v_n_2, v_i_4) = (v_n_3, v_inc71)
            block = 13
            continue
        case 17: // for.end72
            let v_mul73: Int32 = v_n_2 &* 1
            let v_call74: Int32 = watch_malloc(v_mul73)
            let v_dec_codelengths: Int32 = (v_c) &+ (28)
            store(v_dec_codelengths, Int32(v_call74))
            let v_dec_maxlength: Int32 = (v_c) &+ (40)
            store(v_dec_maxlength, Int32(0))
            (v_n_4, v_i_5) = (0, 0)
            block = 18
            continue
        case 18: // for.cond75
            let v_entries76: Int32 = (v_s) &+ (4)
            let v_value165: Int32 = load(v_entries76, Int32.self)
            let v_cmp77: Bool = v_i_5 < v_value165
            if v_cmp77 {
                block = 19
                continue
            }
            block = 23
            continue
        case 19: // for.body79
            let v_lengthlist80: Int32 = (v_s) &+ (8)
            let v_value171: Int32 = load(v_lengthlist80, Int32.self)
            let v_arrayidx81: Int32 = (v_value171) &+ (Int32(truncatingIfNeeded: v_i_5) &* 1)
            let v_value173: Int8 = load(v_arrayidx81, Int8.self)
            let v_conv82: Int32 = Int32(truncatingIfNeeded: v_value173)
            let v_cmp83: Bool = v_conv82 > 0
            if v_cmp83 {
                block = 20
                continue
            }
            v_n_5 = v_n_4
            block = 22
            continue
        case 20: // if.then85
            let v_lengthlist86: Int32 = (v_s) &+ (8)
            let v_value179: Int32 = load(v_lengthlist86, Int32.self)
            let v_arrayidx87: Int32 = (v_value179) &+ (Int32(truncatingIfNeeded: v_i_5) &* 1)
            let v_value181: Int8 = load(v_arrayidx87, Int8.self)
            let v_dec_codelengths88: Int32 = (v_c) &+ (28)
            let v_value183: Int32 = load(v_dec_codelengths88, Int32.self)
            v_inc89 = v_n_4 &+ 1
            let v_arrayidx90: Int32 = (v_value73) &+ (Int32(truncatingIfNeeded: v_n_4) &* 4)
            let v_value186: Int32 = load(v_arrayidx90, Int32.self)
            let v_arrayidx91: Int32 = (v_value183) &+ (Int32(truncatingIfNeeded: v_value186) &* 1)
            store(v_arrayidx91, Int8(v_value181))
            let v_lengthlist92: Int32 = (v_s) &+ (8)
            let v_value190: Int32 = load(v_lengthlist92, Int32.self)
            let v_arrayidx93: Int32 = (v_value190) &+ (Int32(truncatingIfNeeded: v_i_5) &* 1)
            let v_value192: Int8 = load(v_arrayidx93, Int8.self)
            let v_conv94: Int32 = Int32(truncatingIfNeeded: v_value192)
            let v_dec_maxlength95: Int32 = (v_c) &+ (40)
            let v_value195: Int32 = load(v_dec_maxlength95, Int32.self)
            let v_cmp96: Bool = v_conv94 > v_value195
            if v_cmp96 {
                block = 21
                continue
            }
            v_n_5 = v_inc89
            block = 22
            continue
        case 21: // if.then98
            let v_lengthlist99: Int32 = (v_s) &+ (8)
            let v_value200: Int32 = load(v_lengthlist99, Int32.self)
            let v_arrayidx100: Int32 = (v_value200) &+ (Int32(truncatingIfNeeded: v_i_5) &* 1)
            let v_value202: Int8 = load(v_arrayidx100, Int8.self)
            let v_conv101: Int32 = Int32(truncatingIfNeeded: v_value202)
            let v_dec_maxlength102: Int32 = (v_c) &+ (40)
            store(v_dec_maxlength102, Int32(v_conv101))
            v_n_5 = v_inc89
            block = 22
            continue
        case 22: // for.inc105
            v_inc106 = v_i_5 &+ 1
            (v_n_4, v_i_5) = (v_n_5, v_inc106)
            block = 18
            continue
        case 23: // for.end107
            let v_cmp108: Bool = v_n_4 == 1
            if v_cmp108 {
                block = 24
                continue
            }
            block = 26
            continue
        case 24: // land.lhs.true
            let v_dec_maxlength110: Int32 = (v_c) &+ (40)
            let v_value213: Int32 = load(v_dec_maxlength110, Int32.self)
            let v_cmp111: Bool = v_value213 == 1
            if v_cmp111 {
                block = 25
                continue
            }
            block = 26
            continue
        case 25: // if.then113
            let v_dec_firsttablen: Int32 = (v_c) &+ (36)
            store(v_dec_firsttablen, Int32(1))
            let v_call114: Int32 = watch_calloc(2, 4)
            let v_dec_firsttable: Int32 = (v_c) &+ (32)
            store(v_dec_firsttable, Int32(v_call114))
            let v_dec_firsttable115: Int32 = (v_c) &+ (32)
            let v_value224: Int32 = load(v_dec_firsttable115, Int32.self)
            let v_arrayidx116: Int32 = (v_value224) &+ (4)
            store(v_arrayidx116, Int32(1))
            let v_dec_firsttable117: Int32 = (v_c) &+ (32)
            let v_value228: Int32 = load(v_dec_firsttable117, Int32.self)
            let v_arrayidx118: Int32 = (v_value228)
            store(v_arrayidx118, Int32(1))
            v_retval_0 = 0
            block = 50
            continue
        case 26: // if.else
            let v_used_entries119: Int32 = (v_c) &+ (8)
            let v_value233: Int32 = load(v_used_entries119, Int32.self)
            let v_call120: Int32 = watch_ov_ilog(v_value233)
            let v_sub: Int32 = v_call120 &- 4
            let v_dec_firsttablen121: Int32 = (v_c) &+ (36)
            store(v_dec_firsttablen121, Int32(v_sub))
            let v_dec_firsttablen122: Int32 = (v_c) &+ (36)
            let v_value240: Int32 = load(v_dec_firsttablen122, Int32.self)
            let v_cmp123: Bool = v_value240 < 5
            if v_cmp123 {
                block = 27
                continue
            }
            block = 28
            continue
        case 27: // if.then125
            let v_dec_firsttablen126: Int32 = (v_c) &+ (36)
            store(v_dec_firsttablen126, Int32(5))
            block = 28
            continue
        case 28: // if.end127
            let v_dec_firsttablen128: Int32 = (v_c) &+ (36)
            let v_value249: Int32 = load(v_dec_firsttablen128, Int32.self)
            let v_cmp129: Bool = v_value249 > 8
            if v_cmp129 {
                block = 29
                continue
            }
            block = 30
            continue
        case 29: // if.then131
            let v_dec_firsttablen132: Int32 = (v_c) &+ (36)
            store(v_dec_firsttablen132, Int32(8))
            block = 30
            continue
        case 30: // if.end133
            let v_dec_firsttablen134: Int32 = (v_c) &+ (36)
            let v_value258: Int32 = load(v_dec_firsttablen134, Int32.self)
            v_shl = 1 << v_value258
            let v_call135: Int32 = watch_calloc(v_shl, 4)
            let v_dec_firsttable136: Int32 = (v_c) &+ (32)
            store(v_dec_firsttable136, Int32(v_call135))
            v_i_6 = 0
            block = 31
            continue
        case 31: // for.cond137
            let v_cmp138: Bool = v_i_6 < v_n_4
            if v_cmp138 {
                block = 32
                continue
            }
            block = 37
            continue
        case 32: // for.body140
            let v_dec_codelengths141: Int32 = (v_c) &+ (28)
            let v_value273: Int32 = load(v_dec_codelengths141, Int32.self)
            let v_arrayidx142: Int32 = (v_value273) &+ (Int32(truncatingIfNeeded: v_i_6) &* 1)
            let v_value275: Int8 = load(v_arrayidx142, Int8.self)
            let v_conv143: Int32 = Int32(truncatingIfNeeded: v_value275)
            let v_dec_firsttablen144: Int32 = (v_c) &+ (36)
            let v_value278: Int32 = load(v_dec_firsttablen144, Int32.self)
            let v_cmp145: Bool = v_conv143 <= v_value278
            if v_cmp145 {
                block = 33
                continue
            }
            block = 36
            continue
        case 33: // if.then147
            let v_codelist148: Int32 = (v_c) &+ (20)
            let v_value283: Int32 = load(v_codelist148, Int32.self)
            let v_arrayidx149: Int32 = (v_value283) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
            let v_value285: Int32 = load(v_arrayidx149, Int32.self)
            v_call150 = watch_bitreverse_73(v_value285)
            v_j_0 = 0
            block = 34
            continue
        case 34: // for.cond151
            let v_dec_firsttablen152: Int32 = (v_c) &+ (36)
            let v_value293: Int32 = load(v_dec_firsttablen152, Int32.self)
            let v_dec_codelengths153: Int32 = (v_c) &+ (28)
            let v_value295: Int32 = load(v_dec_codelengths153, Int32.self)
            let v_arrayidx154: Int32 = (v_value295) &+ (Int32(truncatingIfNeeded: v_i_6) &* 1)
            let v_value297: Int8 = load(v_arrayidx154, Int8.self)
            let v_conv155: Int32 = Int32(truncatingIfNeeded: v_value297)
            let v_sub156: Int32 = v_value293 &- v_conv155
            let v_shl157: Int32 = 1 << v_sub156
            let v_cmp158: Bool = v_j_0 < v_shl157
            if v_cmp158 {
                block = 35
                continue
            }
            block = 36
            continue
        case 35: // for.body160
            let v_add: Int32 = v_i_6 &+ 1
            let v_dec_firsttable161: Int32 = (v_c) &+ (32)
            let v_value305: Int32 = load(v_dec_firsttable161, Int32.self)
            let v_dec_codelengths162: Int32 = (v_c) &+ (28)
            let v_value307: Int32 = load(v_dec_codelengths162, Int32.self)
            let v_arrayidx163: Int32 = (v_value307) &+ (Int32(truncatingIfNeeded: v_i_6) &* 1)
            let v_value309: Int8 = load(v_arrayidx163, Int8.self)
            let v_conv164: Int32 = Int32(truncatingIfNeeded: v_value309)
            let v_shl165: Int32 = v_j_0 << v_conv164
            let v_or: Int32 = v_call150 | v_shl165
            let v_arrayidx166: Int32 = (v_value305) &+ (Int32(truncatingIfNeeded: v_or) &* 4)
            store(v_arrayidx166, Int32(v_add))
            v_inc168 = v_j_0 &+ 1
            v_j_0 = v_inc168
            block = 34
            continue
        case 36: // for.inc171
            v_inc172 = v_i_6 &+ 1
            v_i_6 = v_inc172
            block = 31
            continue
        case 37: // for.end173
            let v_dec_firsttablen174: Int32 = (v_c) &+ (36)
            let v_value318: Int32 = load(v_dec_firsttablen174, Int32.self)
            let v_sub175: Int32 = 31 &- v_value318
            v_shl176 = -2 << v_sub175
            (v_i_7, v_lo_0, v_hi_0) = (0, 0, 0)
            block = 38
            continue
        case 38: // for.cond177
            let v_cmp178: Bool = v_i_7 < v_shl
            if v_cmp178 {
                block = 39
                continue
            }
            v_retval_0 = 0
            block = 50
            continue
        case 39: // for.body180
            let v_dec_firsttablen181: Int32 = (v_c) &+ (36)
            let v_value334: Int32 = load(v_dec_firsttablen181, Int32.self)
            let v_sub182: Int32 = 32 &- v_value334
            v_shl183 = v_i_7 << v_sub182
            let v_dec_firsttable184: Int32 = (v_c) &+ (32)
            let v_value338: Int32 = load(v_dec_firsttable184, Int32.self)
            let v_call185: Int32 = watch_bitreverse_73(v_shl183)
            let v_arrayidx186: Int32 = (v_value338) &+ (Int32(truncatingIfNeeded: v_call185) &* 4)
            let v_value341: Int32 = load(v_arrayidx186, Int32.self)
            let v_cmp187: Bool = v_value341 == 0
            if v_cmp187 {
                v_lo_1 = v_lo_0
                block = 40
                continue
            }
            (v_lo_2, v_hi_2) = (v_lo_0, v_hi_0)
            block = 48
            continue
        case 40: // while.cond
            let v_add190: Int32 = v_lo_1 &+ 1
            let v_cmp191: Bool = v_add190 < v_n_4
            if v_cmp191 {
                block = 41
                continue
            }
            block = 43
            continue
        case 41: // land.rhs
            let v_codelist193: Int32 = (v_c) &+ (20)
            let v_value354: Int32 = load(v_codelist193, Int32.self)
            let v_add194: Int32 = v_lo_1 &+ 1
            let v_arrayidx195: Int32 = (v_value354) &+ (Int32(truncatingIfNeeded: v_add194) &* 4)
            let v_value357: Int32 = load(v_arrayidx195, Int32.self)
            let v_cmp196: Bool = UInt32(bitPattern: v_value357) <= UInt32(bitPattern: v_shl183)
            if v_cmp196 {
                block = 42
                continue
            }
            block = 43
            continue
        case 42: // while.body
            v_inc198 = v_lo_1 &+ 1
            v_lo_1 = v_inc198
            block = 40
            continue
        case 43: // while.end
            v_hi_1 = v_hi_0
            block = 44
            continue
        case 44: // while.cond199
            let v_cmp200: Bool = v_hi_1 < v_n_4
            if v_cmp200 {
                block = 45
                continue
            }
            block = 47
            continue
        case 45: // land.rhs202
            let v_codelist203: Int32 = (v_c) &+ (20)
            let v_value371: Int32 = load(v_codelist203, Int32.self)
            let v_arrayidx204: Int32 = (v_value371) &+ (Int32(truncatingIfNeeded: v_hi_1) &* 4)
            let v_value373: Int32 = load(v_arrayidx204, Int32.self)
            let v_and: Int32 = v_value373 & v_shl176
            let v_cmp205: Bool = UInt32(bitPattern: v_shl183) >= UInt32(bitPattern: v_and)
            if v_cmp205 {
                block = 46
                continue
            }
            block = 47
            continue
        case 46: // while.body208
            v_inc209 = v_hi_1 &+ 1
            v_hi_1 = v_inc209
            block = 44
            continue
        case 47: // while.end210
            let v_sub211: Int32 = v_n_4 &- v_hi_1
            let v_cmp212: Bool = UInt32(bitPattern: v_lo_1) > UInt32(bitPattern: 32767)
            let v_spec_select136: Int32 = v_cmp212 ? 32767 : v_lo_1
            let v_cmp216: Bool = UInt32(bitPattern: v_sub211) > UInt32(bitPattern: 32767)
            let v_hival_0: Int32 = v_cmp216 ? 32767 : v_sub211
            let v_shl220: Int32 = v_spec_select136 << 15
            let v_or221: Int32 = -2147483648 | v_shl220
            let v_or222: Int32 = v_or221 | v_hival_0
            let v_dec_firsttable223: Int32 = (v_c) &+ (32)
            let v_value387: Int32 = load(v_dec_firsttable223, Int32.self)
            let v_call224: Int32 = watch_bitreverse_73(v_shl183)
            let v_arrayidx225: Int32 = (v_value387) &+ (Int32(truncatingIfNeeded: v_call224) &* 4)
            store(v_arrayidx225, Int32(v_or222))
            (v_lo_2, v_hi_2) = (v_lo_1, v_hi_1)
            block = 48
            continue
        case 48: // for.inc227
            v_inc228 = v_i_7 &+ 1
            (v_i_7, v_lo_0, v_hi_0) = (v_inc228, v_lo_2, v_hi_2)
            block = 38
            continue
        case 49: // err_out
            watch_vorbis_book_clear(v_c)
            v_retval_0 = -1
            block = 50
            continue
        case 50: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_book_init_encode(_ v_c: Int32, _ v_s: Int32) -> Int32 {
    watch_llvm_memset_p0_i32(v_c, 0, 56, false)
    let v_c1: Int32 = (v_c) &+ (12)
    store(v_c1, Int32(v_s))
    let v_entries: Int32 = (v_s) &+ (4)
    let v_value7: Int32 = load(v_entries, Int32.self)
    let v_entries2: Int32 = (v_c) &+ (4)
    store(v_entries2, Int32(v_value7))
    let v_entries3: Int32 = (v_s) &+ (4)
    let v_value11: Int32 = load(v_entries3, Int32.self)
    let v_used_entries: Int32 = (v_c) &+ (8)
    store(v_used_entries, Int32(v_value11))
    let v_dim: Int32 = (v_s)
    let v_value15: Int32 = load(v_dim, Int32.self)
    let v_dim4: Int32 = (v_c)
    store(v_dim4, Int32(v_value15))
    let v_lengthlist: Int32 = (v_s) &+ (8)
    let v_value19: Int32 = load(v_lengthlist, Int32.self)
    let v_entries5: Int32 = (v_s) &+ (4)
    let v_value21: Int32 = load(v_entries5, Int32.self)
    let v_call: Int32 = watch__make_words(v_value19, v_value21, 0)
    let v_codelist: Int32 = (v_c) &+ (20)
    store(v_codelist, Int32(v_call))
    let v_call6: Int32 = watch__book_maptype1_quantvals(v_s)
    let v_quantvals: Int32 = (v_c) &+ (44)
    store(v_quantvals, Int32(v_call6))
    let v_q_min: Int32 = (v_s) &+ (16)
    let v_value31: Int32 = load(v_q_min, Int32.self)
    let v_call7: Float = watch__float32_unpack(v_value31)
    let v_conv: Double = Double(v_call7)
    let v_value35: Double = watch_llvm_rint_f64(v_conv)
    let v_conv8: Int32 = truncateInteger(v_value35, Int32.self)
    let v_minval: Int32 = (v_c) &+ (48)
    store(v_minval, Int32(v_conv8))
    let v_q_delta: Int32 = (v_s) &+ (20)
    let v_value41: Int32 = load(v_q_delta, Int32.self)
    let v_call9: Float = watch__float32_unpack(v_value41)
    let v_conv10: Double = Double(v_call9)
    let v_value44: Double = watch_llvm_rint_f64(v_conv10)
    let v_conv11: Int32 = truncateInteger(v_value44, Int32.self)
    let v_delta: Int32 = (v_c) &+ (52)
    store(v_delta, Int32(v_conv11))
    return 0
}

@_spi(Port) public func watch_vorbis_staticbook_destroy(_ v_b: Int32) -> Void {
    let v_allocedp: Int32 = (v_b) &+ (36)
    let v_value2: Int32 = load(v_allocedp, Int32.self)
    let v_tobool: Bool = v_value2 != 0
    if v_tobool {
        let v_quantlist: Int32 = (v_b) &+ (32)
        let v_value9: Int32 = load(v_quantlist, Int32.self)
        let v_tobool1: Bool = v_value9 != 0
        if v_tobool1 {
            let v_quantlist3: Int32 = (v_b) &+ (32)
            let v_value15: Int32 = load(v_quantlist3, Int32.self)
            watch_free(v_value15)
        } else {
        }
        let v_lengthlist: Int32 = (v_b) &+ (8)
        let v_value20: Int32 = load(v_lengthlist, Int32.self)
        let v_tobool4: Bool = v_value20 != 0
        if v_tobool4 {
            let v_lengthlist6: Int32 = (v_b) &+ (8)
            let v_value26: Int32 = load(v_lengthlist6, Int32.self)
            watch_free(v_value26)
        } else {
        }
        watch_llvm_memset_p0_i32(v_b, 0, 40, false)
        watch_free(v_b)
    } else {
    }
    return
}

#endif
