// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_floor0_free_info(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_i, 0, 96, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch_floor0_free_look(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        let v_linearmap: Int32 = (v_i) &+ (8)
        let v_value7: Int32 = load(v_linearmap, Int32.self)
        let v_tobool1: Bool = v_value7 != 0
        if v_tobool1 {
            let v_linearmap3: Int32 = (v_i) &+ (8)
            let v_value13: Int32 = load(v_linearmap3, Int32.self)
            let v_arrayidx: Int32 = (v_value13)
            let v_value15: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool4: Bool = v_value15 != 0
            if v_tobool4 {
                let v_linearmap6: Int32 = (v_i) &+ (8)
                let v_value21: Int32 = load(v_linearmap6, Int32.self)
                let v_arrayidx7: Int32 = (v_value21)
                let v_value23: Int32 = load(v_arrayidx7, Int32.self)
                watch_free(v_value23)
            } else {
            }
            let v_linearmap8: Int32 = (v_i) &+ (8)
            let v_value28: Int32 = load(v_linearmap8, Int32.self)
            let v_arrayidx9: Int32 = (v_value28) &+ (4)
            let v_value30: Int32 = load(v_arrayidx9, Int32.self)
            let v_tobool10: Bool = v_value30 != 0
            if v_tobool10 {
                let v_linearmap12: Int32 = (v_i) &+ (8)
                let v_value36: Int32 = load(v_linearmap12, Int32.self)
                let v_arrayidx13: Int32 = (v_value36) &+ (4)
                let v_value38: Int32 = load(v_arrayidx13, Int32.self)
                watch_free(v_value38)
            } else {
            }
            let v_linearmap15: Int32 = (v_i) &+ (8)
            let v_value42: Int32 = load(v_linearmap15, Int32.self)
            watch_free(v_value42)
        } else {
        }
        watch_llvm_memset_p0_i32(v_i, 0, 32, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch_floor0_inverse1(_ v_vb: Int32, _ v_i: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_call: Int32 = 0
    var v_call16: Int32 = 0
    var v_call6: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc36: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_k_0: Int32 = 0
    var v_last_0: Float = 0
    var v_mul: Float = 0
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    var v_value72: Float = 0
    let v_vi: Int32 = (v_i) &+ (20)
    v_value3 = load(v_vi, Int32.self)
    let v_opb: Int32 = (v_vb) &+ (4)
    let v_ampbits: Int32 = (v_value3) &+ (12)
    let v_value6: Int32 = load(v_ampbits, Int32.self)
    v_call = watch_oggpack_read(v_opb, v_value6)
    let v_cmp: Bool = v_call > 0
    if v_cmp {
        let v_ampbits1: Int32 = (v_value3) &+ (12)
        let v_value15: Int32 = load(v_ampbits1, Int32.self)
        let v_shl: Int32 = 1 << v_value15
        let v_sub: Int32 = v_shl &- 1
        let v_conv: Float = Float(v_call)
        let v_conv2: Float = Float(v_sub)
        let v_div: Float = v_conv / v_conv2
        let v_ampdB: Int32 = (v_value3) &+ (16)
        let v_value22: Int32 = load(v_ampdB, Int32.self)
        let v_conv3: Float = Float(v_value22)
        v_mul = v_div * v_conv3
        let v_opb4: Int32 = (v_vb) &+ (4)
        let v_numbooks: Int32 = (v_value3) &+ (20)
        let v_value27: Int32 = load(v_numbooks, Int32.self)
        let v_call5: Int32 = watch_ov_ilog(v_value27)
        v_call6 = watch_oggpack_read(v_opb4, v_call5)
        let v_cmp7: Bool = v_call6 != -1
        if v_cmp7 {
            let v_numbooks9: Int32 = (v_value3) &+ (20)
            let v_value35: Int32 = load(v_numbooks9, Int32.self)
            let v_cmp10: Bool = v_call6 < v_value35
            if v_cmp10 {
                let v_vd: Int32 = (v_vb) &+ (64)
                let v_value40: Int32 = load(v_vd, Int32.self)
                let v_vi13: Int32 = (v_value40) &+ (4)
                let v_value42: Int32 = load(v_vi13, Int32.self)
                let v_codec_setup: Int32 = (v_value42) &+ (28)
                let v_value44: Int32 = load(v_codec_setup, Int32.self)
                let v_fullbooks: Int32 = (v_value44) &+ (2848)
                let v_value46: Int32 = load(v_fullbooks, Int32.self)
                let v_books: Int32 = (v_value3) &+ (24)
                let v_arrayidx: Int32 = (v_books) &+ (Int32(truncatingIfNeeded: v_call6) &* 4)
                let v_value49: Int32 = load(v_arrayidx, Int32.self)
                v_add_ptr = (v_value46) &+ (Int32(truncatingIfNeeded: v_value49) &* 56)
                let v_m: Int32 = (v_i) &+ (4)
                let v_value52: Int32 = load(v_m, Int32.self)
                let v_dim: Int32 = (v_add_ptr)
                let v_value54: Int32 = load(v_dim, Int32.self)
                let v_add: Int32 = v_value52 &+ v_value54
                let v_add14: Int32 = v_add &+ 1
                let v_mul15: Int32 = 4 &* v_add14
                v_call16 = watch__vorbis_block_alloc(v_vb, v_mul15)
                let v_opb17: Int32 = (v_vb) &+ (4)
                let v_m18: Int32 = (v_i) &+ (4)
                let v_value62: Int32 = load(v_m18, Int32.self)
                let v_call19: Int32 = watch_vorbis_book_decodev_set(v_add_ptr, v_call16, v_opb17, v_value62)
                let v_cmp20: Bool = v_call19 == -1
                if v_cmp20 {
                    v_retval_0 = 0
                } else {
                    (v_j_0, v_last_0) = (0, Float(bitPattern: 0))
                    loop4: while true {
                        let v_m23: Int32 = (v_i) &+ (4)
                        let v_value74: Int32 = load(v_m23, Int32.self)
                        let v_cmp24: Bool = v_j_0 < v_value74
                        if v_cmp24 {
                            (v_k_0, v_j_1) = (0, v_j_0)
                            loop5: while true {
                                let v_m27: Int32 = (v_i) &+ (4)
                                let v_value84: Int32 = load(v_m27, Int32.self)
                                let v_cmp28: Bool = v_j_1 < v_value84
                                if v_cmp28 {
                                    let v_dim30: Int32 = (v_add_ptr)
                                    let v_value89: Int32 = load(v_dim30, Int32.self)
                                    let v_cmp31: Bool = v_k_0 < v_value89
                                    if v_cmp31 {
                                        let v_arrayidx34: Int32 = (v_call16) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                                        let v_value93: Float = load(v_arrayidx34, Float.self)
                                        let v_add35: Float = v_value93 + v_last_0
                                        store(v_arrayidx34, Float(v_add35))
                                        v_inc = v_k_0 &+ 1
                                        v_inc36 = v_j_1 &+ 1
                                        (v_k_0, v_j_1) = (v_inc, v_inc36)
                                        continue loop5
                                    } else {
                                        break loop5
                                    }
                                } else {
                                    break loop5
                                }
                            }
                            let v_sub37: Int32 = v_j_1 &- 1
                            let v_arrayidx38: Int32 = (v_call16) &+ (Int32(truncatingIfNeeded: v_sub37) &* 4)
                            v_value72 = load(v_arrayidx38, Float.self)
                            (v_j_0, v_last_0) = (v_j_1, v_value72)
                            continue loop4
                        } else {
                            break loop4
                        }
                    }
                    let v_m40: Int32 = (v_i) &+ (4)
                    let v_value101: Int32 = load(v_m40, Int32.self)
                    let v_arrayidx41: Int32 = (v_call16) &+ (Int32(truncatingIfNeeded: v_value101) &* 4)
                    store(v_arrayidx41, Float(v_mul))
                    v_retval_0 = v_call16
                }
            } else {
                v_retval_0 = 0
            }
        } else {
            v_retval_0 = 0
        }
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_floor0_inverse2(_ v_vb: Int32, _ v_i: Int32, _ v_memo: Int32, _ v_out: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var v_value5: Int32 = 0
    let v_vi: Int32 = (v_i) &+ (20)
    v_value5 = load(v_vi, Int32.self)
    watch_floor0_map_lazy_init(v_vb, v_value5, v_i)
    let v_tobool: Bool = v_memo != 0
    if v_tobool {
        let v_m: Int32 = (v_i) &+ (4)
        let v_value14: Int32 = load(v_m, Int32.self)
        let v_arrayidx: Int32 = (v_memo) &+ (Int32(truncatingIfNeeded: v_value14) &* 4)
        let v_value16: Float = load(v_arrayidx, Float.self)
        let v_linearmap: Int32 = (v_i) &+ (8)
        let v_value18: Int32 = load(v_linearmap, Int32.self)
        let v_W: Int32 = (v_vb) &+ (28)
        let v_value20: Int32 = load(v_W, Int32.self)
        let v_arrayidx1: Int32 = (v_value18) &+ (Int32(truncatingIfNeeded: v_value20) &* 4)
        let v_value22: Int32 = load(v_arrayidx1, Int32.self)
        let v_n: Int32 = (v_i) &+ (12)
        let v_W2: Int32 = (v_vb) &+ (28)
        let v_value25: Int32 = load(v_W2, Int32.self)
        let v_arrayidx3: Int32 = (v_n) &+ (Int32(truncatingIfNeeded: v_value25) &* 4)
        let v_value27: Int32 = load(v_arrayidx3, Int32.self)
        let v_ln: Int32 = (v_i)
        let v_value29: Int32 = load(v_ln, Int32.self)
        let v_m4: Int32 = (v_i) &+ (4)
        let v_value31: Int32 = load(v_m4, Int32.self)
        let v_ampdB: Int32 = (v_value5) &+ (16)
        let v_value33: Int32 = load(v_ampdB, Int32.self)
        let v_conv: Float = Float(v_value33)
        watch_vorbis_lsp_to_curve(v_out, v_value22, v_value27, v_value29, v_memo, v_value31, v_value16, v_conv)
        v_retval_0 = 1
    } else {
        let v_n5: Int32 = (v_i) &+ (12)
        let v_W6: Int32 = (v_vb) &+ (28)
        let v_value41: Int32 = load(v_W6, Int32.self)
        let v_arrayidx7: Int32 = (v_n5) &+ (Int32(truncatingIfNeeded: v_value41) &* 4)
        let v_value43: Int32 = load(v_arrayidx7, Int32.self)
        let v_mul: Int32 = 4 &* v_value43
        watch_llvm_memset_p0_i32(v_out, 0, v_mul, false)
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_floor0_look(_ v_vd: Int32, _ v_i: Int32) -> Int32 {
    let v_call: Int32 = watch_calloc(1, 32)
    let v_order: Int32 = (v_i)
    let v_value5: Int32 = load(v_order, Int32.self)
    let v_m: Int32 = (v_call) &+ (4)
    store(v_m, Int32(v_value5))
    let v_barkmap: Int32 = (v_i) &+ (8)
    let v_value9: Int32 = load(v_barkmap, Int32.self)
    let v_ln: Int32 = (v_call)
    store(v_ln, Int32(v_value9))
    let v_vi: Int32 = (v_call) &+ (20)
    store(v_vi, Int32(v_i))
    let v_call1: Int32 = watch_calloc(2, 4)
    let v_linearmap: Int32 = (v_call) &+ (8)
    store(v_linearmap, Int32(v_call1))
    return v_call
}

func watch_floor0_map_lazy_init(_ v_vb: Int32, _ v_infoX: Int32, _ v_look: Int32) -> Void {
    var v_conv27: Float = 0
    var v_conv74: Int32 = 0
    var v_div: Int32 = 0
    var v_inc: Int32 = 0
    var v_j_0: Int32 = 0
    var v_sub: Int32 = 0
    var v_val_0: Int32 = 0
    var v_value21: Int32 = 0
    let v_linearmap: Int32 = (v_look) &+ (8)
    let v_value4: Int32 = load(v_linearmap, Int32.self)
    let v_W: Int32 = (v_vb) &+ (28)
    let v_value6: Int32 = load(v_W, Int32.self)
    let v_arrayidx: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_value6) &* 4)
    let v_value8: Int32 = load(v_arrayidx, Int32.self)
    let v_tobool: Bool = v_value8 != 0
    if v_tobool {
    } else {
        let v_vd1: Int32 = (v_vb) &+ (64)
        let v_value15: Int32 = load(v_vd1, Int32.self)
        let v_vi2: Int32 = (v_value15) &+ (4)
        let v_value17: Int32 = load(v_vi2, Int32.self)
        let v_codec_setup: Int32 = (v_value17) &+ (28)
        let v_value19: Int32 = load(v_codec_setup, Int32.self)
        let v_W4: Int32 = (v_vb) &+ (28)
        v_value21 = load(v_W4, Int32.self)
        let v_blocksizes: Int32 = (v_value19)
        let v_arrayidx5: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value21) &* 4)
        let v_value24: Int32 = load(v_arrayidx5, Int32.self)
        v_div = v_value24 / 2
        let v_ln: Int32 = (v_look)
        let v_value27: Int32 = load(v_ln, Int32.self)
        let v_conv: Double = Double(v_value27)
        let v_rate: Int32 = (v_infoX) &+ (4)
        let v_value30: Int32 = load(v_rate, Int32.self)
        let v_conv6: Float = Float(v_value30)
        let v_div7: Float = v_conv6 / Float(bitPattern: 1073741824)
        let v_mul: Float = Float(bitPattern: 977403023) * v_div7
        let v_conv8: Double = Double(v_mul)
        let v_value35: Double = watch_llvm_atan_f64(v_conv8)
        let v_mul9: Double = Double(bitPattern: 4623564262659325952) * v_value35
        let v_rate10: Int32 = (v_infoX) &+ (4)
        let v_value39: Int32 = load(v_rate10, Int32.self)
        let v_conv11: Float = Float(v_value39)
        let v_div12: Float = v_conv11 / Float(bitPattern: 1073741824)
        let v_rate13: Int32 = (v_infoX) &+ (4)
        let v_value43: Int32 = load(v_rate13, Int32.self)
        let v_conv14: Float = Float(v_value43)
        let v_div15: Float = v_conv14 / Float(bitPattern: 1073741824)
        let v_mul16: Float = v_div12 * v_div15
        let v_mul17: Float = v_mul16 * Float(bitPattern: 849275374)
        let v_conv18: Double = Double(v_mul17)
        let v_value49: Double = watch_llvm_atan_f64(v_conv18)
        let v_mul19: Double = Double(bitPattern: 4612226450404147200) * v_value49
        let v_add: Double = v_mul9 + v_mul19
        let v_rate20: Int32 = (v_infoX) &+ (4)
        let v_value53: Int32 = load(v_rate20, Int32.self)
        let v_conv21: Float = Float(v_value53)
        let v_div22: Float = v_conv21 / Float(bitPattern: 1073741824)
        let v_mul23: Float = Float(bitPattern: 953267991) * v_div22
        let v_conv24: Double = Double(v_mul23)
        let v_add25: Double = v_add + v_conv24
        let v_div26: Double = v_conv / v_add25
        v_conv27 = Float(v_div26)
        let v_add28: Int32 = v_div &+ 1
        let v_mul29: Int32 = v_add28 &* 4
        let v_call: Int32 = watch_malloc(v_mul29)
        let v_linearmap30: Int32 = (v_look) &+ (8)
        let v_value66: Int32 = load(v_linearmap30, Int32.self)
        let v_arrayidx31: Int32 = (v_value66) &+ (Int32(truncatingIfNeeded: v_value21) &* 4)
        store(v_arrayidx31, Int32(v_call))
        v_j_0 = 0
        loop2: while true {
            let v_cmp: Bool = v_j_0 < v_div
            if v_cmp {
                let v_rate33: Int32 = (v_infoX) &+ (4)
                let v_value79: Int32 = load(v_rate33, Int32.self)
                let v_conv34: Float = Float(v_value79)
                let v_div35: Float = v_conv34 / Float(bitPattern: 1073741824)
                let v_conv36: Float = Float(v_div)
                let v_div37: Float = v_div35 / v_conv36
                let v_conv38: Float = Float(v_j_0)
                let v_mul39: Float = v_div37 * v_conv38
                let v_mul40: Float = Float(bitPattern: 977403023) * v_mul39
                let v_conv41: Double = Double(v_mul40)
                let v_value88: Double = watch_llvm_atan_f64(v_conv41)
                let v_mul42: Double = Double(bitPattern: 4623564262659325952) * v_value88
                let v_rate43: Int32 = (v_infoX) &+ (4)
                let v_value91: Int32 = load(v_rate43, Int32.self)
                let v_conv44: Float = Float(v_value91)
                let v_div45: Float = v_conv44 / Float(bitPattern: 1073741824)
                let v_conv46: Float = Float(v_div)
                let v_div47: Float = v_div45 / v_conv46
                let v_conv48: Float = Float(v_j_0)
                let v_mul49: Float = v_div47 * v_conv48
                let v_rate50: Int32 = (v_infoX) &+ (4)
                let v_value99: Int32 = load(v_rate50, Int32.self)
                let v_conv51: Float = Float(v_value99)
                let v_div52: Float = v_conv51 / Float(bitPattern: 1073741824)
                let v_conv53: Float = Float(v_div)
                let v_div54: Float = v_div52 / v_conv53
                let v_conv55: Float = Float(v_j_0)
                let v_mul56: Float = v_div54 * v_conv55
                let v_mul57: Float = v_mul49 * v_mul56
                let v_mul58: Float = v_mul57 * Float(bitPattern: 849275374)
                let v_conv59: Double = Double(v_mul58)
                let v_value109: Double = watch_llvm_atan_f64(v_conv59)
                let v_mul60: Double = Double(bitPattern: 4612226450404147200) * v_value109
                let v_add61: Double = v_mul42 + v_mul60
                let v_rate62: Int32 = (v_infoX) &+ (4)
                let v_value113: Int32 = load(v_rate62, Int32.self)
                let v_conv63: Float = Float(v_value113)
                let v_div64: Float = v_conv63 / Float(bitPattern: 1073741824)
                let v_conv65: Float = Float(v_div)
                let v_div66: Float = v_div64 / v_conv65
                let v_conv67: Float = Float(v_j_0)
                let v_mul68: Float = v_div66 * v_conv67
                let v_mul69: Float = Float(bitPattern: 953267991) * v_mul68
                let v_conv70: Double = Double(v_mul69)
                let v_add71: Double = v_add61 + v_conv70
                let v_conv72: Double = Double(v_conv27)
                let v_mul73: Double = v_add71 * v_conv72
                let v_value125: Double = watch_llvm_floor_f64(v_mul73)
                v_conv74 = truncateInteger(v_value125, Int32.self)
                let v_ln75: Int32 = (v_look)
                let v_value129: Int32 = load(v_ln75, Int32.self)
                let v_cmp76: Bool = v_conv74 >= v_value129
                if v_cmp76 {
                    let v_ln79: Int32 = (v_look)
                    let v_value134: Int32 = load(v_ln79, Int32.self)
                    v_sub = v_value134 &- 1
                    v_val_0 = v_sub
                } else {
                    v_val_0 = v_conv74
                }
                let v_linearmap80: Int32 = (v_look) &+ (8)
                let v_value139: Int32 = load(v_linearmap80, Int32.self)
                let v_arrayidx81: Int32 = (v_value139) &+ (Int32(truncatingIfNeeded: v_value21) &* 4)
                let v_value141: Int32 = load(v_arrayidx81, Int32.self)
                let v_arrayidx82: Int32 = (v_value141) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                store(v_arrayidx82, Int32(v_val_0))
                v_inc = v_j_0 &+ 1
                v_j_0 = v_inc
                continue loop2
            } else {
                break loop2
            }
        }
        let v_linearmap83: Int32 = (v_look) &+ (8)
        let v_value146: Int32 = load(v_linearmap83, Int32.self)
        let v_arrayidx84: Int32 = (v_value146) &+ (Int32(truncatingIfNeeded: v_value21) &* 4)
        let v_value148: Int32 = load(v_arrayidx84, Int32.self)
        let v_arrayidx85: Int32 = (v_value148) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
        store(v_arrayidx85, Int32(-1))
        let v_n86: Int32 = (v_look) &+ (12)
        let v_arrayidx87: Int32 = (v_n86) &+ (Int32(truncatingIfNeeded: v_value21) &* 4)
        store(v_arrayidx87, Int32(v_div))
    }
    return
}

func watch_floor0_unpack(_ v_vi: Int32, _ v_opb: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_inc: Int32 = 0
    var v_j_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value3: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value3 = load(v_codec_setup, Int32.self)
            v_call = watch_malloc(96)
            let v_call1: Int32 = watch_oggpack_read(v_opb, 8)
            let v_order: Int32 = (v_call)
            store(v_order, Int32(v_call1))
            let v_call2: Int32 = watch_oggpack_read(v_opb, 16)
            let v_rate: Int32 = (v_call) &+ (4)
            store(v_rate, Int32(v_call2))
            let v_call3: Int32 = watch_oggpack_read(v_opb, 16)
            let v_barkmap: Int32 = (v_call) &+ (8)
            store(v_barkmap, Int32(v_call3))
            let v_call4: Int32 = watch_oggpack_read(v_opb, 6)
            let v_ampbits: Int32 = (v_call) &+ (12)
            store(v_ampbits, Int32(v_call4))
            let v_call5: Int32 = watch_oggpack_read(v_opb, 8)
            let v_ampdB: Int32 = (v_call) &+ (16)
            store(v_ampdB, Int32(v_call5))
            let v_call6: Int32 = watch_oggpack_read(v_opb, 4)
            let v_add: Int32 = v_call6 &+ 1
            let v_numbooks: Int32 = (v_call) &+ (20)
            store(v_numbooks, Int32(v_add))
            let v_order7: Int32 = (v_call)
            let v_value27: Int32 = load(v_order7, Int32.self)
            let v_cmp: Bool = v_value27 < 1
            if v_cmp {
                block = 10
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_rate8: Int32 = (v_call) &+ (4)
            let v_value34: Int32 = load(v_rate8, Int32.self)
            let v_cmp9: Bool = v_value34 < 1
            if v_cmp9 {
                block = 10
                continue
            }
            block = 2
            continue
        case 2: // if.end11
            let v_barkmap12: Int32 = (v_call) &+ (8)
            let v_value39: Int32 = load(v_barkmap12, Int32.self)
            let v_cmp13: Bool = v_value39 < 1
            if v_cmp13 {
                block = 10
                continue
            }
            block = 3
            continue
        case 3: // if.end15
            let v_numbooks16: Int32 = (v_call) &+ (20)
            let v_value44: Int32 = load(v_numbooks16, Int32.self)
            let v_cmp17: Bool = v_value44 < 1
            if v_cmp17 {
                block = 10
                continue
            }
            v_j_0 = 0
            block = 4
            continue
        case 4: // for.cond
            let v_numbooks20: Int32 = (v_call) &+ (20)
            let v_value52: Int32 = load(v_numbooks20, Int32.self)
            let v_cmp21: Bool = v_j_0 < v_value52
            if v_cmp21 {
                block = 5
                continue
            }
            v_retval_0 = v_call
            block = 11
            continue
        case 5: // for.body
            let v_call22: Int32 = watch_oggpack_read(v_opb, 8)
            let v_books: Int32 = (v_call) &+ (24)
            let v_arrayidx: Int32 = (v_books) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx, Int32(v_call22))
            let v_books23: Int32 = (v_call) &+ (24)
            let v_arrayidx24: Int32 = (v_books23) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value63: Int32 = load(v_arrayidx24, Int32.self)
            let v_cmp25: Bool = v_value63 < 0
            if v_cmp25 {
                block = 10
                continue
            }
            block = 6
            continue
        case 6: // lor.lhs.false
            let v_books26: Int32 = (v_call) &+ (24)
            let v_arrayidx27: Int32 = (v_books26) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value69: Int32 = load(v_arrayidx27, Int32.self)
            let v_books28: Int32 = (v_value3) &+ (24)
            let v_value71: Int32 = load(v_books28, Int32.self)
            let v_cmp29: Bool = v_value69 >= v_value71
            if v_cmp29 {
                block = 10
                continue
            }
            block = 7
            continue
        case 7: // if.end31
            let v_book_param: Int32 = (v_value3) &+ (1824)
            let v_books32: Int32 = (v_call) &+ (24)
            let v_arrayidx33: Int32 = (v_books32) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value78: Int32 = load(v_arrayidx33, Int32.self)
            let v_arrayidx34: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_value78) &* 4)
            let v_value80: Int32 = load(v_arrayidx34, Int32.self)
            let v_maptype: Int32 = (v_value80) &+ (12)
            let v_value82: Int32 = load(v_maptype, Int32.self)
            let v_cmp35: Bool = v_value82 == 0
            if v_cmp35 {
                block = 10
                continue
            }
            block = 8
            continue
        case 8: // if.end37
            let v_book_param38: Int32 = (v_value3) &+ (1824)
            let v_books39: Int32 = (v_call) &+ (24)
            let v_arrayidx40: Int32 = (v_books39) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value89: Int32 = load(v_arrayidx40, Int32.self)
            let v_arrayidx41: Int32 = (v_book_param38) &+ (Int32(truncatingIfNeeded: v_value89) &* 4)
            let v_value91: Int32 = load(v_arrayidx41, Int32.self)
            let v_dim: Int32 = (v_value91)
            let v_value93: Int32 = load(v_dim, Int32.self)
            let v_cmp42: Bool = v_value93 < 1
            if v_cmp42 {
                block = 10
                continue
            }
            block = 9
            continue
        case 9: // for.inc
            v_inc = v_j_0 &+ 1
            v_j_0 = v_inc
            block = 4
            continue
        case 10: // err_out
            watch_floor0_free_info(v_call)
            v_retval_0 = 0
            block = 11
            continue
        case 11: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

#endif
