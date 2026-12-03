// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/lpc.c
extension Kernel {
    @_spi(Port) public func port_vorbis_lpc_from_data(_ v_data: Int64, _ v_lpci: Int64, _ v_n: Int32, _ v_m: Int32) throws -> Float {
        if let result = try fitLinearPrediction(v_data, v_lpci, count: v_n, order: v_m) { return result }
        var v_add10: Double = 0
        var v_add17: Double = 0
        var v_add3: Int32 = 0
        var v_d_0: Double = 0
        var v_damp_0: Double = 0
        var v_dec: Int32 = 0
        var v_div: Double = 0
        var v_error_0: Double = 0
        var v_fneg: Double = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc106: Int32 = 0
        var v_inc42: Int32 = 0
        var v_inc68: Int32 = 0
        var v_inc83: Int32 = 0
        var v_inc94: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_j_4: Int32 = 0
        var v_mul14: Double = 0
        var v_mul81: Double = 0
        var v_mul92: Double = 0
        var v_r_0: Double = 0
        var v_sub40: Double = 0
        var v_value10: Int64 = 0
        var v_value7: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_add: Int32 = v_m &+ 1
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_mul: Int64 = 8 &* v_conv
                v_value7 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value7)
                let v_conv1: Int64 = Int64(truncatingIfNeeded: v_m)
                let v_mul2: Int64 = 8 &* v_conv1
                v_value10 = try allocate(scaled(Int64(v_mul2), 1))
                stack.append(v_value10)
                v_add3 = v_m &+ 1
                v_j_0 = v_add3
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
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_data, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value31: Float = try load(v_arrayidx, Float.self)
                let v_conv5: Double = Double(v_value31)
                let v_sub: Int32 = v_i_0 &- v_dec
                let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_sub)
                let v_arrayidx7: Int64 = try displaced(v_data, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                let v_value36: Float = try load(v_arrayidx7, Float.self)
                let v_conv8: Double = Double(v_value36)
                let v_mul9: Double = v_conv5 * v_conv8
                v_add10 = v_d_0 + v_mul9
                v_inc = v_i_0 &+ 1
                (v_d_0, v_i_0) = (v_add10, v_inc)
                block = 2
                continue
            case 4: // for.end
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_dec)
                let v_arrayidx12: Int64 = try displaced(v_value7, addOffset(0, scaled(Int64(v_idxprom11), 8)))
                try store(v_arrayidx12, Double(v_d_0))
                v_j_0 = v_dec
                block = 1
                continue
            case 5: // while.end
                let v_arrayidx13: Int64 = try displaced(v_value7, 0)
                let v_value45: Double = try load(v_arrayidx13, Double.self)
                v_mul14 = v_value45 * Double(bitPattern: 4607182418800467768)
                let v_arrayidx15: Int64 = try displaced(v_value7, 0)
                let v_value48: Double = try load(v_arrayidx15, Double.self)
                let v_mul16: Double = Double(bitPattern: 4472406533629990549) * v_value48
                v_add17 = v_mul16 + Double(bitPattern: 4457293557087583675)
                (v_i_1, v_error_0) = (0, v_mul14)
                block = 6
                continue
            case 6: // for.cond18
                let v_cmp19: Bool = v_i_1 < v_m
                if v_cmp19 {
                    block = 7
                    continue
                }
                block = 17
                continue
            case 7: // for.body21
                let v_add22: Int32 = v_i_1 &+ 1
                let v_idxprom23: Int64 = Int64(truncatingIfNeeded: v_add22)
                let v_arrayidx24: Int64 = try displaced(v_value7, addOffset(0, scaled(Int64(v_idxprom23), 8)))
                let v_value65: Double = try load(v_arrayidx24, Double.self)
                v_fneg = -(v_value65)
                let v_cmp25: Bool = v_error_0 < v_add17
                if v_cmp25 {
                    block = 8
                    continue
                }
                (v_j_1, v_r_0) = (0, v_fneg)
                block = 9
                continue
            case 8: // if.then
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_add_ptr: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idx_ext), 8)))
                let v_sub27: Int32 = v_m &- v_i_1
                let v_conv28: Int64 = Int64(truncatingIfNeeded: v_sub27)
                let v_mul29: Int64 = v_conv28 &* 8
                try port_llvm_memset_p0_i64(v_add_ptr, 0, v_mul29, false)
                block = 17
                continue
            case 9: // for.cond30
                let v_cmp31: Bool = v_j_1 < v_i_1
                if v_cmp31 {
                    block = 10
                    continue
                }
                block = 11
                continue
            case 10: // for.body33
                let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx35: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom34), 8)))
                let v_value89: Double = try load(v_arrayidx35, Double.self)
                let v_sub36: Int32 = v_i_1 &- v_j_1
                let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_sub36)
                let v_arrayidx38: Int64 = try displaced(v_value7, addOffset(0, scaled(Int64(v_idxprom37), 8)))
                let v_value93: Double = try load(v_arrayidx38, Double.self)
                let v_mul39: Double = v_value89 * v_value93
                v_sub40 = v_r_0 - v_mul39
                v_inc42 = v_j_1 &+ 1
                (v_j_1, v_r_0) = (v_inc42, v_sub40)
                block = 9
                continue
            case 11: // for.end43
                v_div = v_r_0 / v_error_0
                let v_idxprom44: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx45: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom44), 8)))
                try store(v_arrayidx45, Double(v_div))
                v_j_2 = 0
                block = 12
                continue
            case 12: // for.cond46
                let v_div47: Int32 = try signedDivision(v_i_1, 2, remainder: false)
                let v_cmp48: Bool = v_j_2 < v_div47
                if v_cmp48 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // for.body50
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx52: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom51), 8)))
                let v_value111: Double = try load(v_arrayidx52, Double.self)
                let v_sub53: Int32 = v_i_1 &- 1
                let v_sub54: Int32 = v_sub53 &- v_j_2
                let v_idxprom55: Int64 = Int64(truncatingIfNeeded: v_sub54)
                let v_arrayidx56: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom55), 8)))
                let v_value116: Double = try load(v_arrayidx56, Double.self)
                let v_mul57: Double = v_div * v_value116
                let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx59: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom58), 8)))
                let v_value120: Double = try load(v_arrayidx59, Double.self)
                let v_add60: Double = v_value120 + v_mul57
                try store(v_arrayidx59, Double(v_add60))
                let v_mul61: Double = v_div * v_value111
                let v_sub62: Int32 = v_i_1 &- 1
                let v_sub63: Int32 = v_sub62 &- v_j_2
                let v_idxprom64: Int64 = Int64(truncatingIfNeeded: v_sub63)
                let v_arrayidx65: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom64), 8)))
                let v_value128: Double = try load(v_arrayidx65, Double.self)
                let v_add66: Double = v_value128 + v_mul61
                try store(v_arrayidx65, Double(v_add66))
                v_inc68 = v_j_2 &+ 1
                v_j_2 = v_inc68
                block = 12
                continue
            case 14: // for.end69
                let v_and: Int32 = v_i_1 & 1
                let v_tobool70: Bool = v_and != 0
                if v_tobool70 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then71
                let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx73: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom72), 8)))
                let v_value138: Double = try load(v_arrayidx73, Double.self)
                let v_mul74: Double = v_value138 * v_div
                let v_idxprom75: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx76: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom75), 8)))
                let v_value142: Double = try load(v_arrayidx76, Double.self)
                let v_add77: Double = v_value142 + v_mul74
                try store(v_arrayidx76, Double(v_add77))
                block = 16
                continue
            case 16: // if.end78
                let v_mul79: Double = v_div * v_div
                let v_sub80: Double = Double(bitPattern: 4607182418800017408) - v_mul79
                v_mul81 = v_error_0 * v_sub80
                v_inc83 = v_i_1 &+ 1
                (v_i_1, v_error_0) = (v_inc83, v_mul81)
                block = 6
                continue
            case 17: // done
                (v_j_3, v_damp_0) = (0, Double(bitPattern: 4607092346807469998))
                block = 18
                continue
            case 18: // for.cond85
                let v_cmp86: Bool = v_j_3 < v_m
                if v_cmp86 {
                    block = 19
                    continue
                }
                v_j_4 = 0
                block = 20
                continue
            case 19: // for.body88
                let v_idxprom89: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx90: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom89), 8)))
                let v_value161: Double = try load(v_arrayidx90, Double.self)
                let v_mul91: Double = v_value161 * v_damp_0
                try store(v_arrayidx90, Double(v_mul91))
                v_mul92 = v_damp_0 * Double(bitPattern: 4607092346807469998)
                v_inc94 = v_j_3 &+ 1
                (v_j_3, v_damp_0) = (v_inc94, v_mul92)
                block = 18
                continue
            case 20: // for.cond96
                let v_cmp97: Bool = v_j_4 < v_m
                if v_cmp97 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // for.body99
                let v_idxprom100: Int64 = Int64(truncatingIfNeeded: v_j_4)
                let v_arrayidx101: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idxprom100), 8)))
                let v_value173: Double = try load(v_arrayidx101, Double.self)
                let v_conv102: Float = Float(v_value173)
                let v_idxprom103: Int64 = Int64(truncatingIfNeeded: v_j_4)
                let v_arrayidx104: Int64 = try displaced(v_lpci, addOffset(0, scaled(Int64(v_idxprom103), 4)))
                try store(v_arrayidx104, Float(v_conv102))
                v_inc106 = v_j_4 &+ 1
                v_j_4 = v_inc106
                block = 20
                continue
            case 22: // for.end107
                let v_conv108: Float = Float(v_error_0)
                return v_conv108
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_lpc_predict(_ v_coeff: Int64, _ v_prime: Int64, _ v_m: Int32, _ v_data: Int64, _ v_n: Int64) throws -> Void {
        if try extrapolateLinearPrediction(v_coeff, v_prime, order: v_m, v_data, count: v_n) { return }
        var v_conv17: Int64 = 0
        var v_dec: Int64 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc11: Int64 = 0
        var v_inc23: Int64 = 0
        var v_inc28: Int64 = 0
        var v_inc33: Int64 = 0
        var v_j_0: Int64 = 0
        var v_o_0: Int64 = 0
        var v_p_0: Int64 = 0
        var v_sub: Float = 0
        var v_value8: Int64 = 0
        var v_y_0: Float = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_m)
        let v_add: Int64 = v_conv &+ v_n
        let v_mul: Int64 = 4 &* v_add
        v_value8 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value8)
        let v_tobool: Bool = v_prime != 0
        if v_tobool {
            v_i_1 = 0
            loop3: while true {
                let v_conv4: Int64 = Int64(truncatingIfNeeded: v_m)
                let v_cmp5: Bool = v_i_1 < v_conv4
                if v_cmp5 {
                    let v_arrayidx8: Int64 = try displaced(v_prime, addOffset(0, scaled(Int64(v_i_1), 4)))
                    let v_value31: Float = try load(v_arrayidx8, Float.self)
                    let v_arrayidx9: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_i_1), 4)))
                    try store(v_arrayidx9, Float(v_value31))
                    v_inc11 = v_i_1 &+ 1
                    v_i_1 = v_inc11
                    continue loop3
                } else {
                    break loop3
                }
            }
        } else {
            v_i_0 = 0
            loop1: while true {
                let v_conv1: Int64 = Int64(truncatingIfNeeded: v_m)
                let v_cmp: Bool = v_i_0 < v_conv1
                if v_cmp {
                    let v_arrayidx: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_i_0), 4)))
                    try store(v_arrayidx, Float(Float(bitPattern: 0)))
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
            let v_cmp14: Bool = v_i_2 < v_n
            if v_cmp14 {
                v_conv17 = Int64(truncatingIfNeeded: v_m)
                (v_j_0, v_o_0, v_p_0, v_y_0) = (0, v_i_2, v_conv17, Float(bitPattern: 0))
                loop8: while true {
                    let v_conv19: Int64 = Int64(truncatingIfNeeded: v_m)
                    let v_cmp20: Bool = v_j_0 < v_conv19
                    if v_cmp20 {
                        v_inc23 = v_o_0 &+ 1
                        let v_arrayidx24: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_o_0), 4)))
                        let v_value60: Float = try load(v_arrayidx24, Float.self)
                        v_dec = v_p_0 &+ -1
                        let v_arrayidx25: Int64 = try displaced(v_coeff, addOffset(0, scaled(Int64(v_dec), 4)))
                        let v_value62: Float = try load(v_arrayidx25, Float.self)
                        let v_mul26: Float = v_value60 * v_value62
                        v_sub = v_y_0 - v_mul26
                        v_inc28 = v_j_0 &+ 1
                        (v_j_0, v_o_0, v_p_0, v_y_0) = (v_inc28, v_inc23, v_dec, v_sub)
                        continue loop8
                    } else {
                        break loop8
                    }
                }
                let v_arrayidx30: Int64 = try displaced(v_value8, addOffset(0, scaled(Int64(v_o_0), 4)))
                try store(v_arrayidx30, Float(v_y_0))
                let v_arrayidx31: Int64 = try displaced(v_data, addOffset(0, scaled(Int64(v_i_2), 4)))
                try store(v_arrayidx31, Float(v_y_0))
                v_inc33 = v_i_2 &+ 1
                v_i_2 = v_inc33
                continue loop6
            } else {
                break loop6
            }
        }
        return
    }
}
