// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/floor0.c
extension Kernel {
    func port_floor0_free_info(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_i, 0, 112, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port_floor0_free_look(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            let v_linearmap: Int64 = try displaced(v_i, 8)
            let v_value7: Int64 = try load(v_linearmap, Int64.self)
            let v_tobool1: Bool = v_value7 != 0
            if v_tobool1 {
                let v_linearmap3: Int64 = try displaced(v_i, 8)
                let v_value13: Int64 = try load(v_linearmap3, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value13, 0)
                let v_value15: Int64 = try load(v_arrayidx, Int64.self)
                let v_tobool4: Bool = v_value15 != 0
                if v_tobool4 {
                    let v_linearmap6: Int64 = try displaced(v_i, 8)
                    let v_value21: Int64 = try load(v_linearmap6, Int64.self)
                    let v_arrayidx7: Int64 = try displaced(v_value21, 0)
                    let v_value23: Int64 = try load(v_arrayidx7, Int64.self)
                    try port_free(v_value23)
                } else {
                }
                let v_linearmap8: Int64 = try displaced(v_i, 8)
                let v_value28: Int64 = try load(v_linearmap8, Int64.self)
                let v_arrayidx9: Int64 = try displaced(v_value28, 8)
                let v_value30: Int64 = try load(v_arrayidx9, Int64.self)
                let v_tobool10: Bool = v_value30 != 0
                if v_tobool10 {
                    let v_linearmap12: Int64 = try displaced(v_i, 8)
                    let v_value36: Int64 = try load(v_linearmap12, Int64.self)
                    let v_arrayidx13: Int64 = try displaced(v_value36, 8)
                    let v_value38: Int64 = try load(v_arrayidx13, Int64.self)
                    try port_free(v_value38)
                } else {
                }
                let v_linearmap15: Int64 = try displaced(v_i, 8)
                let v_value42: Int64 = try load(v_linearmap15, Int64.self)
                try port_free(v_value42)
            } else {
            }
            try port_llvm_memset_p0_i64(v_i, 0, 48, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port_floor0_inverse1(_ v_vb: Int64, _ v_i: Int64) throws -> Int64 {
        var v_add_ptr: Int64 = 0
        var v_call21: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv10: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc43: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_k_0: Int32 = 0
        var v_last_0: Float = 0
        var v_mul: Float = 0
        var v_retval_0: Int64 = 0
        var v_value3: Int64 = 0
        var v_value78: Float = 0
        let v_vi: Int64 = try displaced(v_i, 24)
        v_value3 = try load(v_vi, Int64.self)
        let v_opb: Int64 = try displaced(v_vb, 8)
        let v_ampbits: Int64 = try displaced(v_value3, 24)
        let v_value6: Int32 = try load(v_ampbits, Int32.self)
        let v_call: Int64 = try port_oggpack_read(v_opb, v_value6)
        v_conv = Int32(truncatingIfNeeded: v_call)
        let v_cmp: Bool = v_conv > 0
        if v_cmp {
            let v_ampbits2: Int64 = try displaced(v_value3, 24)
            let v_value16: Int32 = try load(v_ampbits2, Int32.self)
            let v_shl: Int32 = 1 << v_value16
            let v_sub: Int32 = v_shl &- 1
            let v_conv3: Int64 = Int64(truncatingIfNeeded: v_sub)
            let v_conv4: Float = Float(v_conv)
            let v_conv5: Float = Float(v_conv3)
            let v_div: Float = v_conv4 / v_conv5
            let v_ampdB: Int64 = try displaced(v_value3, 28)
            let v_value24: Int32 = try load(v_ampdB, Int32.self)
            let v_conv6: Float = Float(v_value24)
            v_mul = v_div * v_conv6
            let v_opb7: Int64 = try displaced(v_vb, 8)
            let v_numbooks: Int64 = try displaced(v_value3, 32)
            let v_value29: Int32 = try load(v_numbooks, Int32.self)
            let v_call8: Int32 = try port_ov_ilog(v_value29)
            let v_call9: Int64 = try port_oggpack_read(v_opb7, v_call8)
            v_conv10 = Int32(truncatingIfNeeded: v_call9)
            let v_cmp11: Bool = v_conv10 != -1
            if v_cmp11 {
                let v_numbooks13: Int64 = try displaced(v_value3, 32)
                let v_value38: Int32 = try load(v_numbooks13, Int32.self)
                let v_cmp14: Bool = v_conv10 < v_value38
                if v_cmp14 {
                    let v_vd: Int64 = try displaced(v_vb, 104)
                    let v_value43: Int64 = try load(v_vd, Int64.self)
                    let v_vi17: Int64 = try displaced(v_value43, 8)
                    let v_value45: Int64 = try load(v_vi17, Int64.self)
                    let v_codec_setup: Int64 = try displaced(v_value45, 48)
                    let v_value47: Int64 = try load(v_codec_setup, Int64.self)
                    let v_fullbooks: Int64 = try displaced(v_value47, 4904)
                    let v_value49: Int64 = try load(v_fullbooks, Int64.self)
                    let v_books: Int64 = try displaced(v_value3, 36)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv10)
                    let v_arrayidx: Int64 = try displaced(v_books, addOffset(0, scaled(Int64(v_idxprom), 4)))
                    let v_value53: Int32 = try load(v_arrayidx, Int32.self)
                    let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value53)
                    v_add_ptr = try displaced(v_value49, addOffset(0, scaled(Int64(v_idx_ext), 96)))
                    let v_m: Int64 = try displaced(v_i, 4)
                    let v_value57: Int32 = try load(v_m, Int32.self)
                    let v_conv18: Int64 = Int64(truncatingIfNeeded: v_value57)
                    let v_dim: Int64 = try displaced(v_add_ptr, 0)
                    let v_value60: Int64 = try load(v_dim, Int64.self)
                    let v_add: Int64 = v_conv18 &+ v_value60
                    let v_add19: Int64 = v_add &+ 1
                    let v_mul20: Int64 = 4 &* v_add19
                    v_call21 = try port__vorbis_block_alloc(v_vb, v_mul20)
                    let v_opb22: Int64 = try displaced(v_vb, 8)
                    let v_m23: Int64 = try displaced(v_i, 4)
                    let v_value68: Int32 = try load(v_m23, Int32.self)
                    let v_call24: Int64 = try port_vorbis_book_decodev_set(v_add_ptr, v_call21, v_opb22, v_value68)
                    let v_cmp25: Bool = v_call24 == -1
                    if v_cmp25 {
                        v_retval_0 = 0
                    } else {
                        (v_j_0, v_last_0) = (0, Float(bitPattern: 0))
                        loop4: while true {
                            let v_m28: Int64 = try displaced(v_i, 4)
                            let v_value80: Int32 = try load(v_m28, Int32.self)
                            let v_cmp29: Bool = v_j_0 < v_value80
                            if v_cmp29 {
                                (v_k_0, v_j_1) = (0, v_j_0)
                                loop5: while true {
                                    let v_m32: Int64 = try displaced(v_i, 4)
                                    let v_value90: Int32 = try load(v_m32, Int32.self)
                                    let v_cmp33: Bool = v_j_1 < v_value90
                                    if v_cmp33 {
                                        let v_conv35: Int64 = Int64(truncatingIfNeeded: v_k_0)
                                        let v_dim36: Int64 = try displaced(v_add_ptr, 0)
                                        let v_value96: Int64 = try load(v_dim36, Int64.self)
                                        let v_cmp37: Bool = v_conv35 < v_value96
                                        if v_cmp37 {
                                            let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_j_1)
                                            let v_arrayidx41: Int64 = try displaced(v_call21, addOffset(0, scaled(Int64(v_idxprom40), 4)))
                                            let v_value101: Float = try load(v_arrayidx41, Float.self)
                                            let v_add42: Float = v_value101 + v_last_0
                                            try store(v_arrayidx41, Float(v_add42))
                                            v_inc = v_k_0 &+ 1
                                            v_inc43 = v_j_1 &+ 1
                                            (v_k_0, v_j_1) = (v_inc, v_inc43)
                                            continue loop5
                                        } else {
                                            break loop5
                                        }
                                    } else {
                                        break loop5
                                    }
                                }
                                let v_sub44: Int32 = v_j_1 &- 1
                                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_sub44)
                                let v_arrayidx46: Int64 = try displaced(v_call21, addOffset(0, scaled(Int64(v_idxprom45), 4)))
                                v_value78 = try load(v_arrayidx46, Float.self)
                                (v_j_0, v_last_0) = (v_j_1, v_value78)
                                continue loop4
                            } else {
                                break loop4
                            }
                        }
                        let v_m48: Int64 = try displaced(v_i, 4)
                        let v_value110: Int32 = try load(v_m48, Int32.self)
                        let v_idxprom49: Int64 = Int64(truncatingIfNeeded: v_value110)
                        let v_arrayidx50: Int64 = try displaced(v_call21, addOffset(0, scaled(Int64(v_idxprom49), 4)))
                        try store(v_arrayidx50, Float(v_mul))
                        v_retval_0 = v_call21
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

    func port_floor0_inverse2(_ v_vb: Int64, _ v_i: Int64, _ v_memo: Int64, _ v_out: Int64) throws -> Int32 {
        var v_retval_0: Int32 = 0
        var v_value5: Int64 = 0
        let v_vi: Int64 = try displaced(v_i, 24)
        v_value5 = try load(v_vi, Int64.self)
        try port_floor0_map_lazy_init(v_vb, v_value5, v_i)
        let v_tobool: Bool = v_memo != 0
        if v_tobool {
            let v_m: Int64 = try displaced(v_i, 4)
            let v_value14: Int32 = try load(v_m, Int32.self)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_value14)
            let v_arrayidx: Int64 = try displaced(v_memo, addOffset(0, scaled(Int64(v_idxprom), 4)))
            let v_value17: Float = try load(v_arrayidx, Float.self)
            let v_linearmap: Int64 = try displaced(v_i, 8)
            let v_value19: Int64 = try load(v_linearmap, Int64.self)
            let v_W: Int64 = try displaced(v_vb, 56)
            let v_value21: Int64 = try load(v_W, Int64.self)
            let v_arrayidx1: Int64 = try displaced(v_value19, addOffset(0, scaled(Int64(v_value21), 8)))
            let v_value23: Int64 = try load(v_arrayidx1, Int64.self)
            let v_n: Int64 = try displaced(v_i, 16)
            let v_W2: Int64 = try displaced(v_vb, 56)
            let v_value26: Int64 = try load(v_W2, Int64.self)
            let v_arrayidx3: Int64 = try displaced(v_n, addOffset(0, scaled(Int64(v_value26), 4)))
            let v_value28: Int32 = try load(v_arrayidx3, Int32.self)
            let v_ln: Int64 = try displaced(v_i, 0)
            let v_value30: Int32 = try load(v_ln, Int32.self)
            let v_m4: Int64 = try displaced(v_i, 4)
            let v_value32: Int32 = try load(v_m4, Int32.self)
            let v_ampdB: Int64 = try displaced(v_value5, 28)
            let v_value34: Int32 = try load(v_ampdB, Int32.self)
            let v_conv: Float = Float(v_value34)
            try port_vorbis_lsp_to_curve(v_out, v_value23, v_value28, v_value30, v_memo, v_value32, v_value17, v_conv)
            v_retval_0 = 1
        } else {
            let v_n5: Int64 = try displaced(v_i, 16)
            let v_W6: Int64 = try displaced(v_vb, 56)
            let v_value42: Int64 = try load(v_W6, Int64.self)
            let v_arrayidx7: Int64 = try displaced(v_n5, addOffset(0, scaled(Int64(v_value42), 4)))
            let v_value44: Int32 = try load(v_arrayidx7, Int32.self)
            let v_conv8: Int64 = Int64(truncatingIfNeeded: v_value44)
            let v_mul: Int64 = 4 &* v_conv8
            try port_llvm_memset_p0_i64(v_out, 0, v_mul, false)
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_floor0_look(_ v_vd: Int64, _ v_i: Int64) throws -> Int64 {
        let v_call: Int64 = try port_calloc(1, 48)
        let v_order: Int64 = try displaced(v_i, 0)
        let v_value5: Int32 = try load(v_order, Int32.self)
        let v_m: Int64 = try displaced(v_call, 4)
        try store(v_m, Int32(v_value5))
        let v_barkmap: Int64 = try displaced(v_i, 16)
        let v_value9: Int64 = try load(v_barkmap, Int64.self)
        let v_conv: Int32 = Int32(truncatingIfNeeded: v_value9)
        let v_ln: Int64 = try displaced(v_call, 0)
        try store(v_ln, Int32(v_conv))
        let v_vi: Int64 = try displaced(v_call, 24)
        try store(v_vi, Int64(v_i))
        let v_call1: Int64 = try port_calloc(2, 8)
        let v_linearmap: Int64 = try displaced(v_call, 8)
        try store(v_linearmap, Int64(v_call1))
        return v_call
    }

    func port_floor0_map_lazy_init(_ v_vb: Int64, _ v_infoX: Int64, _ v_look: Int64) throws -> Void {
        var v_conv: Int32 = 0
        var v_conv30: Float = 0
        var v_conv6: Int32 = 0
        var v_conv82: Int32 = 0
        var v_inc: Int32 = 0
        var v_j_0: Int32 = 0
        var v_sub: Int32 = 0
        var v_val_0: Int32 = 0
        let v_linearmap: Int64 = try displaced(v_look, 8)
        let v_value4: Int64 = try load(v_linearmap, Int64.self)
        let v_W: Int64 = try displaced(v_vb, 56)
        let v_value6: Int64 = try load(v_W, Int64.self)
        let v_arrayidx: Int64 = try displaced(v_value4, addOffset(0, scaled(Int64(v_value6), 8)))
        let v_value8: Int64 = try load(v_arrayidx, Int64.self)
        let v_tobool: Bool = v_value8 != 0
        if v_tobool {
        } else {
            let v_vd1: Int64 = try displaced(v_vb, 104)
            let v_value15: Int64 = try load(v_vd1, Int64.self)
            let v_vi2: Int64 = try displaced(v_value15, 8)
            let v_value17: Int64 = try load(v_vi2, Int64.self)
            let v_codec_setup: Int64 = try displaced(v_value17, 48)
            let v_value19: Int64 = try load(v_codec_setup, Int64.self)
            let v_W4: Int64 = try displaced(v_vb, 56)
            let v_value21: Int64 = try load(v_W4, Int64.self)
            v_conv = Int32(truncatingIfNeeded: v_value21)
            let v_blocksizes: Int64 = try displaced(v_value19, 0)
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx5: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_idxprom), 8)))
            let v_value26: Int64 = try load(v_arrayidx5, Int64.self)
            let v_div: Int64 = try signedDivision(v_value26, 2, remainder: false)
            v_conv6 = Int32(truncatingIfNeeded: v_div)
            let v_ln: Int64 = try displaced(v_look, 0)
            let v_value30: Int32 = try load(v_ln, Int32.self)
            let v_conv7: Double = Double(v_value30)
            let v_rate: Int64 = try displaced(v_infoX, 8)
            let v_value33: Int64 = try load(v_rate, Int64.self)
            let v_conv8: Float = Float(v_value33)
            let v_div9: Float = v_conv8 / Float(bitPattern: 1073741824)
            let v_mul: Float = Float(bitPattern: 977403023) * v_div9
            let v_conv10: Double = Double(v_mul)
            let v_call: Double = try port_atan(v_conv10)
            let v_mul11: Double = Double(bitPattern: 4623564262659325952) * v_call
            let v_rate12: Int64 = try displaced(v_infoX, 8)
            let v_value42: Int64 = try load(v_rate12, Int64.self)
            let v_conv13: Float = Float(v_value42)
            let v_div14: Float = v_conv13 / Float(bitPattern: 1073741824)
            let v_rate15: Int64 = try displaced(v_infoX, 8)
            let v_value46: Int64 = try load(v_rate15, Int64.self)
            let v_conv16: Float = Float(v_value46)
            let v_div17: Float = v_conv16 / Float(bitPattern: 1073741824)
            let v_mul18: Float = v_div14 * v_div17
            let v_mul19: Float = v_mul18 * Float(bitPattern: 849275374)
            let v_conv20: Double = Double(v_mul19)
            let v_call21: Double = try port_atan(v_conv20)
            let v_mul22: Double = Double(bitPattern: 4612226450404147200) * v_call21
            let v_add: Double = v_mul11 + v_mul22
            let v_rate23: Int64 = try displaced(v_infoX, 8)
            let v_value56: Int64 = try load(v_rate23, Int64.self)
            let v_conv24: Float = Float(v_value56)
            let v_div25: Float = v_conv24 / Float(bitPattern: 1073741824)
            let v_mul26: Float = Float(bitPattern: 953267991) * v_div25
            let v_conv27: Double = Double(v_mul26)
            let v_add28: Double = v_add + v_conv27
            let v_div29: Double = v_conv7 / v_add28
            v_conv30 = Float(v_div29)
            let v_add31: Int32 = v_conv6 &+ 1
            let v_conv32: Int64 = Int64(truncatingIfNeeded: v_add31)
            let v_mul33: Int64 = v_conv32 &* 4
            let v_call34: Int64 = try port_malloc(v_mul33)
            let v_linearmap35: Int64 = try displaced(v_look, 8)
            let v_value70: Int64 = try load(v_linearmap35, Int64.self)
            let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx37: Int64 = try displaced(v_value70, addOffset(0, scaled(Int64(v_idxprom36), 8)))
            try store(v_arrayidx37, Int64(v_call34))
            v_j_0 = 0
            loop2: while true {
                let v_cmp: Bool = v_j_0 < v_conv6
                if v_cmp {
                    let v_rate39: Int64 = try displaced(v_infoX, 8)
                    let v_value84: Int64 = try load(v_rate39, Int64.self)
                    let v_conv40: Float = Float(v_value84)
                    let v_div41: Float = v_conv40 / Float(bitPattern: 1073741824)
                    let v_conv42: Float = Float(v_conv6)
                    let v_div43: Float = v_div41 / v_conv42
                    let v_conv44: Float = Float(v_j_0)
                    let v_mul45: Float = v_div43 * v_conv44
                    let v_mul46: Float = Float(bitPattern: 977403023) * v_mul45
                    let v_conv47: Double = Double(v_mul46)
                    let v_call48: Double = try port_atan(v_conv47)
                    let v_mul49: Double = Double(bitPattern: 4623564262659325952) * v_call48
                    let v_rate50: Int64 = try displaced(v_infoX, 8)
                    let v_value96: Int64 = try load(v_rate50, Int64.self)
                    let v_conv51: Float = Float(v_value96)
                    let v_div52: Float = v_conv51 / Float(bitPattern: 1073741824)
                    let v_conv53: Float = Float(v_conv6)
                    let v_div54: Float = v_div52 / v_conv53
                    let v_conv55: Float = Float(v_j_0)
                    let v_mul56: Float = v_div54 * v_conv55
                    let v_rate57: Int64 = try displaced(v_infoX, 8)
                    let v_value104: Int64 = try load(v_rate57, Int64.self)
                    let v_conv58: Float = Float(v_value104)
                    let v_div59: Float = v_conv58 / Float(bitPattern: 1073741824)
                    let v_conv60: Float = Float(v_conv6)
                    let v_div61: Float = v_div59 / v_conv60
                    let v_conv62: Float = Float(v_j_0)
                    let v_mul63: Float = v_div61 * v_conv62
                    let v_mul64: Float = v_mul56 * v_mul63
                    let v_mul65: Float = v_mul64 * Float(bitPattern: 849275374)
                    let v_conv66: Double = Double(v_mul65)
                    let v_call67: Double = try port_atan(v_conv66)
                    let v_mul68: Double = Double(bitPattern: 4612226450404147200) * v_call67
                    let v_add69: Double = v_mul49 + v_mul68
                    let v_rate70: Int64 = try displaced(v_infoX, 8)
                    let v_value118: Int64 = try load(v_rate70, Int64.self)
                    let v_conv71: Float = Float(v_value118)
                    let v_div72: Float = v_conv71 / Float(bitPattern: 1073741824)
                    let v_conv73: Float = Float(v_conv6)
                    let v_div74: Float = v_div72 / v_conv73
                    let v_conv75: Float = Float(v_j_0)
                    let v_mul76: Float = v_div74 * v_conv75
                    let v_mul77: Float = Float(bitPattern: 953267991) * v_mul76
                    let v_conv78: Double = Double(v_mul77)
                    let v_add79: Double = v_add69 + v_conv78
                    let v_conv80: Double = Double(v_conv30)
                    let v_mul81: Double = v_add79 * v_conv80
                    let v_value130: Double = try port_llvm_floor_f64(v_mul81)
                    v_conv82 = truncateInteger(v_value130, Int32.self)
                    let v_ln83: Int64 = try displaced(v_look, 0)
                    let v_value134: Int32 = try load(v_ln83, Int32.self)
                    let v_cmp84: Bool = v_conv82 >= v_value134
                    if v_cmp84 {
                        let v_ln87: Int64 = try displaced(v_look, 0)
                        let v_value139: Int32 = try load(v_ln87, Int32.self)
                        v_sub = v_value139 &- 1
                        v_val_0 = v_sub
                    } else {
                        v_val_0 = v_conv82
                    }
                    let v_linearmap88: Int64 = try displaced(v_look, 8)
                    let v_value144: Int64 = try load(v_linearmap88, Int64.self)
                    let v_idxprom89: Int64 = Int64(truncatingIfNeeded: v_conv)
                    let v_arrayidx90: Int64 = try displaced(v_value144, addOffset(0, scaled(Int64(v_idxprom89), 8)))
                    let v_value147: Int64 = try load(v_arrayidx90, Int64.self)
                    let v_idxprom91: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx92: Int64 = try displaced(v_value147, addOffset(0, scaled(Int64(v_idxprom91), 4)))
                    try store(v_arrayidx92, Int32(v_val_0))
                    v_inc = v_j_0 &+ 1
                    v_j_0 = v_inc
                    continue loop2
                } else {
                    break loop2
                }
            }
            let v_linearmap93: Int64 = try displaced(v_look, 8)
            let v_value153: Int64 = try load(v_linearmap93, Int64.self)
            let v_idxprom94: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx95: Int64 = try displaced(v_value153, addOffset(0, scaled(Int64(v_idxprom94), 8)))
            let v_value156: Int64 = try load(v_arrayidx95, Int64.self)
            let v_idxprom96: Int64 = Int64(truncatingIfNeeded: v_j_0)
            let v_arrayidx97: Int64 = try displaced(v_value156, addOffset(0, scaled(Int64(v_idxprom96), 4)))
            try store(v_arrayidx97, Int32(-1))
            let v_n98: Int64 = try displaced(v_look, 16)
            let v_idxprom99: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_arrayidx100: Int64 = try displaced(v_n98, addOffset(0, scaled(Int64(v_idxprom99), 4)))
            try store(v_arrayidx100, Int32(v_conv6))
        }
        return
    }

    func port_floor0_unpack(_ v_vi: Int64, _ v_opb: Int64) throws -> Int64 {
        var v_call: Int64 = 0
        var v_inc: Int32 = 0
        var v_j_0: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_value3: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value3 = try load(v_codec_setup, Int64.self)
                v_call = try port_malloc(112)
                let v_call1: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_call1)
                let v_order: Int64 = try displaced(v_call, 0)
                try store(v_order, Int32(v_conv))
                let v_call2: Int64 = try port_oggpack_read(v_opb, 16)
                let v_rate: Int64 = try displaced(v_call, 8)
                try store(v_rate, Int64(v_call2))
                let v_call3: Int64 = try port_oggpack_read(v_opb, 16)
                let v_barkmap: Int64 = try displaced(v_call, 16)
                try store(v_barkmap, Int64(v_call3))
                let v_call4: Int64 = try port_oggpack_read(v_opb, 6)
                let v_conv5: Int32 = Int32(truncatingIfNeeded: v_call4)
                let v_ampbits: Int64 = try displaced(v_call, 24)
                try store(v_ampbits, Int32(v_conv5))
                let v_call6: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv7: Int32 = Int32(truncatingIfNeeded: v_call6)
                let v_ampdB: Int64 = try displaced(v_call, 28)
                try store(v_ampdB, Int32(v_conv7))
                let v_call8: Int64 = try port_oggpack_read(v_opb, 4)
                let v_add: Int64 = v_call8 &+ 1
                let v_conv9: Int32 = Int32(truncatingIfNeeded: v_add)
                let v_numbooks: Int64 = try displaced(v_call, 32)
                try store(v_numbooks, Int32(v_conv9))
                let v_order10: Int64 = try displaced(v_call, 0)
                let v_value31: Int32 = try load(v_order10, Int32.self)
                let v_cmp: Bool = v_value31 < 1
                if v_cmp {
                    block = 10
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_rate12: Int64 = try displaced(v_call, 8)
                let v_value38: Int64 = try load(v_rate12, Int64.self)
                let v_cmp13: Bool = v_value38 < 1
                if v_cmp13 {
                    block = 10
                    continue
                }
                block = 2
                continue
            case 2: // if.end16
                let v_barkmap17: Int64 = try displaced(v_call, 16)
                let v_value43: Int64 = try load(v_barkmap17, Int64.self)
                let v_cmp18: Bool = v_value43 < 1
                if v_cmp18 {
                    block = 10
                    continue
                }
                block = 3
                continue
            case 3: // if.end21
                let v_numbooks22: Int64 = try displaced(v_call, 32)
                let v_value48: Int32 = try load(v_numbooks22, Int32.self)
                let v_cmp23: Bool = v_value48 < 1
                if v_cmp23 {
                    block = 10
                    continue
                }
                v_j_0 = 0
                block = 4
                continue
            case 4: // for.cond
                let v_numbooks27: Int64 = try displaced(v_call, 32)
                let v_value56: Int32 = try load(v_numbooks27, Int32.self)
                let v_cmp28: Bool = v_j_0 < v_value56
                if v_cmp28 {
                    block = 5
                    continue
                }
                v_retval_0 = v_call
                block = 11
                continue
            case 5: // for.body
                let v_call30: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv31: Int32 = Int32(truncatingIfNeeded: v_call30)
                let v_books: Int64 = try displaced(v_call, 36)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_books, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx, Int32(v_conv31))
                let v_books32: Int64 = try displaced(v_call, 36)
                let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx34: Int64 = try displaced(v_books32, addOffset(0, scaled(Int64(v_idxprom33), 4)))
                let v_value70: Int32 = try load(v_arrayidx34, Int32.self)
                let v_cmp35: Bool = v_value70 < 0
                if v_cmp35 {
                    block = 10
                    continue
                }
                block = 6
                continue
            case 6: // lor.lhs.false
                let v_books37: Int64 = try displaced(v_call, 36)
                let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx39: Int64 = try displaced(v_books37, addOffset(0, scaled(Int64(v_idxprom38), 4)))
                let v_value77: Int32 = try load(v_arrayidx39, Int32.self)
                let v_books40: Int64 = try displaced(v_value3, 32)
                let v_value79: Int32 = try load(v_books40, Int32.self)
                let v_cmp41: Bool = v_value77 >= v_value79
                if v_cmp41 {
                    block = 10
                    continue
                }
                block = 7
                continue
            case 7: // if.end44
                let v_book_param: Int64 = try displaced(v_value3, 2856)
                let v_books45: Int64 = try displaced(v_call, 36)
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx47: Int64 = try displaced(v_books45, addOffset(0, scaled(Int64(v_idxprom46), 4)))
                let v_value87: Int32 = try load(v_arrayidx47, Int32.self)
                let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_value87)
                let v_arrayidx49: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom48), 8)))
                let v_value90: Int64 = try load(v_arrayidx49, Int64.self)
                let v_maptype: Int64 = try displaced(v_value90, 24)
                let v_value92: Int32 = try load(v_maptype, Int32.self)
                let v_cmp50: Bool = v_value92 == 0
                if v_cmp50 {
                    block = 10
                    continue
                }
                block = 8
                continue
            case 8: // if.end53
                let v_book_param54: Int64 = try displaced(v_value3, 2856)
                let v_books55: Int64 = try displaced(v_call, 36)
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx57: Int64 = try displaced(v_books55, addOffset(0, scaled(Int64(v_idxprom56), 4)))
                let v_value100: Int32 = try load(v_arrayidx57, Int32.self)
                let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_value100)
                let v_arrayidx59: Int64 = try displaced(v_book_param54, addOffset(0, scaled(Int64(v_idxprom58), 8)))
                let v_value103: Int64 = try load(v_arrayidx59, Int64.self)
                let v_dim: Int64 = try displaced(v_value103, 0)
                let v_value105: Int64 = try load(v_dim, Int64.self)
                let v_cmp60: Bool = v_value105 < 1
                if v_cmp60 {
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
                try port_floor0_free_info(v_call)
                v_retval_0 = 0
                block = 11
                continue
            case 11: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }
}
