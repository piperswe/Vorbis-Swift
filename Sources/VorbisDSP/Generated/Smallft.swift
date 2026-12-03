// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/smallft.c
extension Kernel {
    func port_dradb2(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int64, _ v_ch: Int64, _ v_wa1: Int64) throws -> Void {
        var v_add119: Int32 = 0
        var v_add121: Int32 = 0
        var v_add15: Int32 = 0
        var v_add25: Int32 = 0
        var v_add26: Int32 = 0
        var v_add30: Int32 = 0
        var v_add31: Int32 = 0
        var v_add33: Int32 = 0
        var v_add87: Int32 = 0
        var v_add89: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc123: Int32 = 0
        var v_inc92: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_mul: Int32 = 0
        var v_shl16: Int32 = 0
        var v_shl90: Int32 = 0
        var v_sub: Int32 = 0
        var v_sub32: Int32 = 0
        var v_sub97: Int32 = 0
        var v_sub98: Int32 = 0
        var v_t1_0: Int32 = 0
        var v_t1_1: Int32 = 0
        var v_t1_2: Int32 = 0
        var v_t2_0: Int32 = 0
        var v_t2_1: Int32 = 0
        var v_t2_2: Int32 = 0
        var v_t3_0: Int32 = 0
        var v_t4_0: Int32 = 0
        var v_t5_0: Int32 = 0
        var v_t6_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_mul = v_l1 &* v_ido
                let v_shl: Int32 = v_ido << 1
                v_sub = v_shl &- 1
                (v_t1_0, v_t2_0, v_k_0) = (0, 0, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_k_0 < v_l1
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // for.body
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                let v_arrayidx: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value23: Float = try load(v_arrayidx, Float.self)
                let v_add: Int32 = v_sub &+ v_t2_0
                let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx2: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom1), 4)))
                let v_value27: Float = try load(v_arrayidx2, Float.self)
                let v_add3: Float = v_value23 + v_value27
                let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_t1_0)
                let v_arrayidx5: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom4), 4)))
                try store(v_arrayidx5, Float(v_add3))
                let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                let v_arrayidx7: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                let v_value34: Float = try load(v_arrayidx7, Float.self)
                let v_add8: Int32 = v_sub &+ v_t2_0
                let v_idxprom9: Int64 = Int64(truncatingIfNeeded: v_add8)
                let v_arrayidx10: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom9), 4)))
                let v_value38: Float = try load(v_arrayidx10, Float.self)
                let v_sub11: Float = v_value34 - v_value38
                let v_add12: Int32 = v_t1_0 &+ v_mul
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_add12)
                let v_arrayidx14: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                try store(v_arrayidx14, Float(v_sub11))
                v_add15 = v_t1_0 &+ v_ido
                v_shl16 = v_add15 << 1
                v_inc = v_k_0 &+ 1
                (v_t1_0, v_t2_0, v_k_0) = (v_add15, v_shl16, v_inc)
                block = 1
                continue
            case 3: // for.end
                let v_cmp17: Bool = v_ido < 2
                if v_cmp17 {
                    block = 14
                    continue
                }
                block = 4
                continue
            case 4: // if.end
                let v_cmp18: Bool = v_ido == 2
                if v_cmp18 {
                    block = 11
                    continue
                }
                (v_t1_1, v_t2_1, v_k_1) = (0, 0, 0)
                block = 5
                continue
            case 5: // for.cond21
                let v_cmp22: Bool = v_k_1 < v_l1
                if v_cmp22 {
                    block = 6
                    continue
                }
                block = 10
                continue
            case 6: // for.body23
                let v_shl24: Int32 = v_ido << 1
                v_add25 = v_t2_1 &+ v_shl24
                v_add26 = v_mul &+ v_t1_1
                (v_t3_0, v_t4_0, v_t5_0, v_t6_0, v_i_0) = (v_t1_1, v_t2_1, v_add25, v_add26, 2)
                block = 7
                continue
            case 7: // for.cond27
                let v_cmp28: Bool = v_i_0 < v_ido
                if v_cmp28 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // for.body29
                v_add30 = v_t3_0 &+ 2
                v_add31 = v_t4_0 &+ 2
                v_sub32 = v_t5_0 &- 2
                v_add33 = v_t6_0 &+ 2
                let v_sub34: Int32 = v_add31 &- 1
                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_sub34)
                let v_arrayidx36: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom35), 4)))
                let v_value85: Float = try load(v_arrayidx36, Float.self)
                let v_sub37: Int32 = v_sub32 &- 1
                let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_sub37)
                let v_arrayidx39: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom38), 4)))
                let v_value89: Float = try load(v_arrayidx39, Float.self)
                let v_add40: Float = v_value85 + v_value89
                let v_sub41: Int32 = v_add30 &- 1
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_sub41)
                let v_arrayidx43: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                try store(v_arrayidx43, Float(v_add40))
                let v_sub44: Int32 = v_add31 &- 1
                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_sub44)
                let v_arrayidx46: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom45), 4)))
                let v_value98: Float = try load(v_arrayidx46, Float.self)
                let v_sub47: Int32 = v_sub32 &- 1
                let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_sub47)
                let v_arrayidx49: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom48), 4)))
                let v_value102: Float = try load(v_arrayidx49, Float.self)
                let v_sub50: Float = v_value98 - v_value102
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_add31)
                let v_arrayidx52: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom51), 4)))
                let v_value106: Float = try load(v_arrayidx52, Float.self)
                let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_sub32)
                let v_arrayidx54: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom53), 4)))
                let v_value109: Float = try load(v_arrayidx54, Float.self)
                let v_sub55: Float = v_value106 - v_value109
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_add30)
                let v_arrayidx57: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom56), 4)))
                try store(v_arrayidx57, Float(v_sub55))
                let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_add31)
                let v_arrayidx59: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom58), 4)))
                let v_value116: Float = try load(v_arrayidx59, Float.self)
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_sub32)
                let v_arrayidx61: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                let v_value119: Float = try load(v_arrayidx61, Float.self)
                let v_add62: Float = v_value116 + v_value119
                let v_sub63: Int32 = v_i_0 &- 2
                let v_idxprom64: Int64 = Int64(truncatingIfNeeded: v_sub63)
                let v_arrayidx65: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom64), 4)))
                let v_value124: Float = try load(v_arrayidx65, Float.self)
                let v_mul66: Float = v_value124 * v_sub50
                let v_sub67: Int32 = v_i_0 &- 1
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_sub67)
                let v_arrayidx69: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom68), 4)))
                let v_value129: Float = try load(v_arrayidx69, Float.self)
                let v_mul70: Float = v_value129 * v_add62
                let v_sub71: Float = v_mul66 - v_mul70
                let v_sub72: Int32 = v_add33 &- 1
                let v_idxprom73: Int64 = Int64(truncatingIfNeeded: v_sub72)
                let v_arrayidx74: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom73), 4)))
                try store(v_arrayidx74, Float(v_sub71))
                let v_sub75: Int32 = v_i_0 &- 2
                let v_idxprom76: Int64 = Int64(truncatingIfNeeded: v_sub75)
                let v_arrayidx77: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom76), 4)))
                let v_value139: Float = try load(v_arrayidx77, Float.self)
                let v_mul78: Float = v_value139 * v_add62
                let v_sub79: Int32 = v_i_0 &- 1
                let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_sub79)
                let v_arrayidx81: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                let v_value144: Float = try load(v_arrayidx81, Float.self)
                let v_mul82: Float = v_value144 * v_sub50
                let v_add83: Float = v_mul78 + v_mul82
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_add33)
                let v_arrayidx85: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom84), 4)))
                try store(v_arrayidx85, Float(v_add83))
                v_add87 = v_i_0 &+ 2
                (v_t3_0, v_t4_0, v_t5_0, v_t6_0, v_i_0) = (v_add30, v_add31, v_sub32, v_add33, v_add87)
                block = 7
                continue
            case 9: // for.end88
                v_add89 = v_t1_1 &+ v_ido
                v_shl90 = v_add89 << 1
                v_inc92 = v_k_1 &+ 1
                (v_t1_1, v_t2_1, v_k_1) = (v_add89, v_shl90, v_inc92)
                block = 5
                continue
            case 10: // for.end93
                let v_rem: Int32 = try signedDivision(v_ido, 2, remainder: true)
                let v_cmp94: Bool = v_rem == 1
                if v_cmp94 {
                    block = 14
                    continue
                }
                block = 11
                continue
            case 11: // L105
                v_sub97 = v_ido &- 1
                v_sub98 = v_ido &- 1
                (v_t1_2, v_t2_2, v_k_2) = (v_sub97, v_sub98, 0)
                block = 12
                continue
            case 12: // for.cond99
                let v_cmp100: Bool = v_k_2 < v_l1
                if v_cmp100 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // for.body101
                let v_idxprom102: Int64 = Int64(truncatingIfNeeded: v_t2_2)
                let v_arrayidx103: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom102), 4)))
                let v_value170: Float = try load(v_arrayidx103, Float.self)
                let v_idxprom104: Int64 = Int64(truncatingIfNeeded: v_t2_2)
                let v_arrayidx105: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom104), 4)))
                let v_value173: Float = try load(v_arrayidx105, Float.self)
                let v_add106: Float = v_value170 + v_value173
                let v_idxprom107: Int64 = Int64(truncatingIfNeeded: v_t1_2)
                let v_arrayidx108: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom107), 4)))
                try store(v_arrayidx108, Float(v_add106))
                let v_add109: Int32 = v_t2_2 &+ 1
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_add109)
                let v_arrayidx111: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                let v_value181: Float = try load(v_arrayidx111, Float.self)
                let v_add112: Int32 = v_t2_2 &+ 1
                let v_idxprom113: Int64 = Int64(truncatingIfNeeded: v_add112)
                let v_arrayidx114: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom113), 4)))
                let v_value185: Float = try load(v_arrayidx114, Float.self)
                let v_add115: Float = v_value181 + v_value185
                let v_fneg: Float = -(v_add115)
                let v_add116: Int32 = v_t1_2 &+ v_mul
                let v_idxprom117: Int64 = Int64(truncatingIfNeeded: v_add116)
                let v_arrayidx118: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom117), 4)))
                try store(v_arrayidx118, Float(v_fneg))
                v_add119 = v_t1_2 &+ v_ido
                let v_shl120: Int32 = v_ido << 1
                v_add121 = v_t2_2 &+ v_shl120
                v_inc123 = v_k_2 &+ 1
                (v_t1_2, v_t2_2, v_k_2) = (v_add119, v_add121, v_inc123)
                block = 12
                continue
            case 14: // for.end124
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_dradb3(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int64, _ v_ch: Int64, _ v_wa1: Int64, _ v_wa2: Int64) throws -> Void {
        var v_add: Int32 = 0
        var v_add150: Int32 = 0
        var v_add152: Int32 = 0
        var v_add30: Int32 = 0
        var v_add31: Int32 = 0
        var v_add32: Int32 = 0
        var v_add39: Int32 = 0
        var v_add40: Int32 = 0
        var v_add41: Int32 = 0
        var v_add42: Int32 = 0
        var v_add46: Int32 = 0
        var v_add48: Int32 = 0
        var v_add49: Int32 = 0
        var v_add50: Int32 = 0
        var v_add51: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc154: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_mul: Int32 = 0
        var v_shl: Int32 = 0
        var v_shl1: Int32 = 0
        var v_shl34: Int32 = 0
        var v_sub47: Int32 = 0
        var v_t1_0: Int32 = 0
        var v_t1_1: Int32 = 0
        var v_t10_0: Int32 = 0
        var v_t3_0: Int32 = 0
        var v_t5_0: Int32 = 0
        var v_t5_1: Int32 = 0
        var v_t6_0: Int32 = 0
        var v_t7_0: Int32 = 0
        var v_t8_0: Int32 = 0
        var v_t9_0: Int32 = 0
        v_mul = v_l1 &* v_ido
        v_shl = v_mul << 1
        v_shl1 = v_ido << 1
        let v_shl2: Int32 = v_ido << 1
        v_add = v_ido &+ v_shl2
        (v_t5_0, v_t3_0, v_t1_0, v_k_0) = (0, v_shl1, 0, 0)
        loop1: while true {
            let v_cmp: Bool = v_k_0 < v_l1
            if v_cmp {
                let v_sub: Int32 = v_t3_0 &- 1
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_sub)
                let v_arrayidx: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value29: Float = try load(v_arrayidx, Float.self)
                let v_sub3: Int32 = v_t3_0 &- 1
                let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_sub3)
                let v_arrayidx5: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom4), 4)))
                let v_value33: Float = try load(v_arrayidx5, Float.self)
                let v_add6: Float = v_value29 + v_value33
                let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_t5_0)
                let v_arrayidx8: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom7), 4)))
                let v_value37: Float = try load(v_arrayidx8, Float.self)
                let v_value38: Float = try load((tableBase + 25900), Float.self)
                let v_mul9: Float = v_value38 * v_add6
                let v_add10: Float = v_value37 + v_mul9
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_t5_0)
                let v_arrayidx12: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom11), 4)))
                let v_value43: Float = try load(v_arrayidx12, Float.self)
                let v_add13: Float = v_value43 + v_add6
                let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_t1_0)
                let v_arrayidx15: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom14), 4)))
                try store(v_arrayidx15, Float(v_add13))
                let v_value48: Float = try load((tableBase + 25904), Float.self)
                let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_t3_0)
                let v_arrayidx17: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                let v_value51: Float = try load(v_arrayidx17, Float.self)
                let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_t3_0)
                let v_arrayidx19: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom18), 4)))
                let v_value54: Float = try load(v_arrayidx19, Float.self)
                let v_add20: Float = v_value51 + v_value54
                let v_mul21: Float = v_value48 * v_add20
                let v_sub22: Float = v_add10 - v_mul21
                let v_add23: Int32 = v_t1_0 &+ v_mul
                let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_add23)
                let v_arrayidx25: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom24), 4)))
                try store(v_arrayidx25, Float(v_sub22))
                let v_add26: Float = v_add10 + v_mul21
                let v_add27: Int32 = v_t1_0 &+ v_shl
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_add27)
                let v_arrayidx29: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom28), 4)))
                try store(v_arrayidx29, Float(v_add26))
                v_add30 = v_t1_0 &+ v_ido
                v_add31 = v_t3_0 &+ v_add
                v_add32 = v_t5_0 &+ v_add
                v_inc = v_k_0 &+ 1
                (v_t5_0, v_t3_0, v_t1_0, v_k_0) = (v_add32, v_add31, v_add30, v_inc)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_cmp33: Bool = v_ido == 1
        if v_cmp33 {
        } else {
            v_shl34 = v_ido << 1
            (v_t1_1, v_k_1) = (0, 0)
            loop5: while true {
                let v_cmp36: Bool = v_k_1 < v_l1
                if v_cmp36 {
                    let v_shl38: Int32 = v_t1_1 << 1
                    v_add39 = v_t1_1 &+ v_shl38
                    v_add40 = v_add39 &+ v_shl34
                    v_add41 = v_t1_1 &+ v_mul
                    v_add42 = v_add41 &+ v_mul
                    (v_t8_0, v_t9_0, v_t10_0, v_t7_0, v_t6_0, v_t5_1, v_i_0) = (v_t1_1, v_add41, v_add42, v_add39, v_add40, v_add40, 2)
                    loop7: while true {
                        let v_cmp44: Bool = v_i_0 < v_ido
                        if v_cmp44 {
                            v_add46 = v_t5_1 &+ 2
                            v_sub47 = v_t6_0 &- 2
                            v_add48 = v_t7_0 &+ 2
                            v_add49 = v_t8_0 &+ 2
                            v_add50 = v_t9_0 &+ 2
                            v_add51 = v_t10_0 &+ 2
                            let v_sub52: Int32 = v_add46 &- 1
                            let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_sub52)
                            let v_arrayidx54: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom53), 4)))
                            let v_value110: Float = try load(v_arrayidx54, Float.self)
                            let v_sub55: Int32 = v_sub47 &- 1
                            let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_sub55)
                            let v_arrayidx57: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom56), 4)))
                            let v_value114: Float = try load(v_arrayidx57, Float.self)
                            let v_add58: Float = v_value110 + v_value114
                            let v_sub59: Int32 = v_add48 &- 1
                            let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_sub59)
                            let v_arrayidx61: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                            let v_value119: Float = try load(v_arrayidx61, Float.self)
                            let v_value120: Float = try load((tableBase + 25900), Float.self)
                            let v_mul62: Float = v_value120 * v_add58
                            let v_add63: Float = v_value119 + v_mul62
                            let v_sub64: Int32 = v_add48 &- 1
                            let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_sub64)
                            let v_arrayidx66: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                            let v_value126: Float = try load(v_arrayidx66, Float.self)
                            let v_add67: Float = v_value126 + v_add58
                            let v_sub68: Int32 = v_add49 &- 1
                            let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_sub68)
                            let v_arrayidx70: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom69), 4)))
                            try store(v_arrayidx70, Float(v_add67))
                            let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_add46)
                            let v_arrayidx72: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom71), 4)))
                            let v_value134: Float = try load(v_arrayidx72, Float.self)
                            let v_idxprom73: Int64 = Int64(truncatingIfNeeded: v_sub47)
                            let v_arrayidx74: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom73), 4)))
                            let v_value137: Float = try load(v_arrayidx74, Float.self)
                            let v_sub75: Float = v_value134 - v_value137
                            let v_idxprom76: Int64 = Int64(truncatingIfNeeded: v_add48)
                            let v_arrayidx77: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom76), 4)))
                            let v_value141: Float = try load(v_arrayidx77, Float.self)
                            let v_value142: Float = try load((tableBase + 25900), Float.self)
                            let v_mul78: Float = v_value142 * v_sub75
                            let v_add79: Float = v_value141 + v_mul78
                            let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_add48)
                            let v_arrayidx81: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                            let v_value147: Float = try load(v_arrayidx81, Float.self)
                            let v_add82: Float = v_value147 + v_sub75
                            let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_add49)
                            let v_arrayidx84: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                            try store(v_arrayidx84, Float(v_add82))
                            let v_value152: Float = try load((tableBase + 25904), Float.self)
                            let v_sub85: Int32 = v_add46 &- 1
                            let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_sub85)
                            let v_arrayidx87: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                            let v_value156: Float = try load(v_arrayidx87, Float.self)
                            let v_sub88: Int32 = v_sub47 &- 1
                            let v_idxprom89: Int64 = Int64(truncatingIfNeeded: v_sub88)
                            let v_arrayidx90: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom89), 4)))
                            let v_value160: Float = try load(v_arrayidx90, Float.self)
                            let v_sub91: Float = v_value156 - v_value160
                            let v_mul92: Float = v_value152 * v_sub91
                            let v_value163: Float = try load((tableBase + 25904), Float.self)
                            let v_idxprom93: Int64 = Int64(truncatingIfNeeded: v_add46)
                            let v_arrayidx94: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom93), 4)))
                            let v_value166: Float = try load(v_arrayidx94, Float.self)
                            let v_idxprom95: Int64 = Int64(truncatingIfNeeded: v_sub47)
                            let v_arrayidx96: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom95), 4)))
                            let v_value169: Float = try load(v_arrayidx96, Float.self)
                            let v_add97: Float = v_value166 + v_value169
                            let v_mul98: Float = v_value163 * v_add97
                            let v_sub99: Float = v_add63 - v_mul98
                            let v_add100: Float = v_add63 + v_mul98
                            let v_add101: Float = v_add79 + v_mul92
                            let v_sub102: Float = v_add79 - v_mul92
                            let v_sub103: Int32 = v_i_0 &- 2
                            let v_idxprom104: Int64 = Int64(truncatingIfNeeded: v_sub103)
                            let v_arrayidx105: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom104), 4)))
                            let v_value179: Float = try load(v_arrayidx105, Float.self)
                            let v_mul106: Float = v_value179 * v_sub99
                            let v_sub107: Int32 = v_i_0 &- 1
                            let v_idxprom108: Int64 = Int64(truncatingIfNeeded: v_sub107)
                            let v_arrayidx109: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom108), 4)))
                            let v_value184: Float = try load(v_arrayidx109, Float.self)
                            let v_mul110: Float = v_value184 * v_add101
                            let v_sub111: Float = v_mul106 - v_mul110
                            let v_sub112: Int32 = v_add50 &- 1
                            let v_idxprom113: Int64 = Int64(truncatingIfNeeded: v_sub112)
                            let v_arrayidx114: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom113), 4)))
                            try store(v_arrayidx114, Float(v_sub111))
                            let v_sub115: Int32 = v_i_0 &- 2
                            let v_idxprom116: Int64 = Int64(truncatingIfNeeded: v_sub115)
                            let v_arrayidx117: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom116), 4)))
                            let v_value194: Float = try load(v_arrayidx117, Float.self)
                            let v_mul118: Float = v_value194 * v_add101
                            let v_sub119: Int32 = v_i_0 &- 1
                            let v_idxprom120: Int64 = Int64(truncatingIfNeeded: v_sub119)
                            let v_arrayidx121: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom120), 4)))
                            let v_value199: Float = try load(v_arrayidx121, Float.self)
                            let v_mul122: Float = v_value199 * v_sub99
                            let v_add123: Float = v_mul118 + v_mul122
                            let v_idxprom124: Int64 = Int64(truncatingIfNeeded: v_add50)
                            let v_arrayidx125: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom124), 4)))
                            try store(v_arrayidx125, Float(v_add123))
                            let v_sub126: Int32 = v_i_0 &- 2
                            let v_idxprom127: Int64 = Int64(truncatingIfNeeded: v_sub126)
                            let v_arrayidx128: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom127), 4)))
                            let v_value208: Float = try load(v_arrayidx128, Float.self)
                            let v_mul129: Float = v_value208 * v_add100
                            let v_sub130: Int32 = v_i_0 &- 1
                            let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_sub130)
                            let v_arrayidx132: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom131), 4)))
                            let v_value213: Float = try load(v_arrayidx132, Float.self)
                            let v_mul133: Float = v_value213 * v_sub102
                            let v_sub134: Float = v_mul129 - v_mul133
                            let v_sub135: Int32 = v_add51 &- 1
                            let v_idxprom136: Int64 = Int64(truncatingIfNeeded: v_sub135)
                            let v_arrayidx137: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom136), 4)))
                            try store(v_arrayidx137, Float(v_sub134))
                            let v_sub138: Int32 = v_i_0 &- 2
                            let v_idxprom139: Int64 = Int64(truncatingIfNeeded: v_sub138)
                            let v_arrayidx140: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom139), 4)))
                            let v_value223: Float = try load(v_arrayidx140, Float.self)
                            let v_mul141: Float = v_value223 * v_sub102
                            let v_sub142: Int32 = v_i_0 &- 1
                            let v_idxprom143: Int64 = Int64(truncatingIfNeeded: v_sub142)
                            let v_arrayidx144: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom143), 4)))
                            let v_value228: Float = try load(v_arrayidx144, Float.self)
                            let v_mul145: Float = v_value228 * v_add100
                            let v_add146: Float = v_mul141 + v_mul145
                            let v_idxprom147: Int64 = Int64(truncatingIfNeeded: v_add51)
                            let v_arrayidx148: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom147), 4)))
                            try store(v_arrayidx148, Float(v_add146))
                            v_add150 = v_i_0 &+ 2
                            (v_t8_0, v_t9_0, v_t10_0, v_t7_0, v_t6_0, v_t5_1, v_i_0) = (v_add49, v_add50, v_add51, v_add48, v_sub47, v_add46, v_add150)
                            continue loop7
                        } else {
                            break loop7
                        }
                    }
                    v_add152 = v_t1_1 &+ v_ido
                    v_inc154 = v_k_1 &+ 1
                    (v_t1_1, v_k_1) = (v_add152, v_inc154)
                    continue loop5
                } else {
                    break loop5
                }
            }
        }
        return
    }

    func port_dradb4(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int64, _ v_ch: Int64, _ v_wa1: Int64, _ v_wa2: Int64, _ v_wa3: Int64) throws -> Void {
        var v_add193: Int32 = 0
        var v_add195: Int32 = 0
        var v_add205: Int32 = 0
        var v_add250: Int32 = 0
        var v_add251: Int32 = 0
        var v_add252: Int32 = 0
        var v_add39: Int32 = 0
        var v_add40: Int32 = 0
        var v_add49: Int32 = 0
        var v_add50: Int32 = 0
        var v_add54: Int32 = 0
        var v_add55: Int32 = 0
        var v_add58: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc197: Int32 = 0
        var v_inc254: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_mul: Int32 = 0
        var v_shl: Int32 = 0
        var v_shl1: Int32 = 0
        var v_shl202: Int32 = 0
        var v_shl48: Int32 = 0
        var v_sub203: Int32 = 0
        var v_sub56: Int32 = 0
        var v_sub57: Int32 = 0
        var v_t1_0: Int32 = 0
        var v_t1_1: Int32 = 0
        var v_t1_2: Int32 = 0
        var v_t2_0: Int32 = 0
        var v_t3_0: Int32 = 0
        var v_t3_1: Int32 = 0
        var v_t3_2: Int32 = 0
        var v_t4_0: Int32 = 0
        var v_t4_1: Int32 = 0
        var v_t5_0: Int32 = 0
        var v_t7_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_mul = v_l1 &* v_ido
                v_shl = v_ido << 2
                v_shl1 = v_ido << 1
                (v_t3_0, v_t1_0, v_k_0) = (0, 0, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_k_0 < v_l1
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // for.body
                let v_add: Int32 = v_t3_0 &+ v_shl1
                let v_sub: Int32 = v_add &- 1
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_sub)
                let v_arrayidx: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value27: Float = try load(v_arrayidx, Float.self)
                let v_sub2: Int32 = v_add &- 1
                let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_sub2)
                let v_arrayidx4: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom3), 4)))
                let v_value31: Float = try load(v_arrayidx4, Float.self)
                let v_add5: Float = v_value27 + v_value31
                let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx7: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                let v_value35: Float = try load(v_arrayidx7, Float.self)
                let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx9: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom8), 4)))
                let v_value38: Float = try load(v_arrayidx9, Float.self)
                let v_add10: Float = v_value35 + v_value38
                let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_t3_0)
                let v_arrayidx12: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom11), 4)))
                let v_value42: Float = try load(v_arrayidx12, Float.self)
                let v_add13: Int32 = v_add &+ v_shl1
                let v_sub14: Int32 = v_add13 &- 1
                let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_sub14)
                let v_arrayidx16: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom15), 4)))
                let v_value47: Float = try load(v_arrayidx16, Float.self)
                let v_sub17: Float = v_value42 - v_value47
                let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_t3_0)
                let v_arrayidx19: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom18), 4)))
                let v_value51: Float = try load(v_arrayidx19, Float.self)
                let v_sub20: Int32 = v_add13 &- 1
                let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_sub20)
                let v_arrayidx22: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom21), 4)))
                let v_value55: Float = try load(v_arrayidx22, Float.self)
                let v_add23: Float = v_value51 + v_value55
                let v_add24: Float = v_add23 + v_add5
                let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_t1_0)
                let v_arrayidx26: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                try store(v_arrayidx26, Float(v_add24))
                let v_sub27: Float = v_sub17 - v_add10
                let v_add28: Int32 = v_t1_0 &+ v_mul
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_add28)
                let v_arrayidx30: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                try store(v_arrayidx30, Float(v_sub27))
                let v_sub31: Float = v_add23 - v_add5
                let v_add32: Int32 = v_add28 &+ v_mul
                let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_add32)
                let v_arrayidx34: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom33), 4)))
                try store(v_arrayidx34, Float(v_sub31))
                let v_add35: Float = v_sub17 + v_add10
                let v_add36: Int32 = v_add32 &+ v_mul
                let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_add36)
                let v_arrayidx38: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom37), 4)))
                try store(v_arrayidx38, Float(v_add35))
                v_add39 = v_t1_0 &+ v_ido
                v_add40 = v_t3_0 &+ v_shl
                v_inc = v_k_0 &+ 1
                (v_t3_0, v_t1_0, v_k_0) = (v_add40, v_add39, v_inc)
                block = 1
                continue
            case 3: // for.end
                let v_cmp41: Bool = v_ido < 2
                if v_cmp41 {
                    block = 14
                    continue
                }
                block = 4
                continue
            case 4: // if.end
                let v_cmp42: Bool = v_ido == 2
                if v_cmp42 {
                    block = 11
                    continue
                }
                (v_t1_1, v_k_1) = (0, 0)
                block = 5
                continue
            case 5: // for.cond45
                let v_cmp46: Bool = v_k_1 < v_l1
                if v_cmp46 {
                    block = 6
                    continue
                }
                block = 10
                continue
            case 6: // for.body47
                v_shl48 = v_t1_1 << 2
                v_add49 = v_shl48 &+ v_shl1
                v_add50 = v_add49 &+ v_shl1
                (v_t7_0, v_t5_0, v_t4_0, v_t3_1, v_t2_0, v_i_0) = (v_t1_1, v_add50, v_add49, v_add49, v_shl48, 2)
                block = 7
                continue
            case 7: // for.cond51
                let v_cmp52: Bool = v_i_0 < v_ido
                if v_cmp52 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // for.body53
                v_add54 = v_t2_0 &+ 2
                v_add55 = v_t3_1 &+ 2
                v_sub56 = v_t4_0 &- 2
                v_sub57 = v_t5_0 &- 2
                v_add58 = v_t7_0 &+ 2
                let v_idxprom59: Int64 = Int64(truncatingIfNeeded: v_add54)
                let v_arrayidx60: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom59), 4)))
                let v_value116: Float = try load(v_arrayidx60, Float.self)
                let v_idxprom61: Int64 = Int64(truncatingIfNeeded: v_sub57)
                let v_arrayidx62: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom61), 4)))
                let v_value119: Float = try load(v_arrayidx62, Float.self)
                let v_add63: Float = v_value116 + v_value119
                let v_idxprom64: Int64 = Int64(truncatingIfNeeded: v_add54)
                let v_arrayidx65: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom64), 4)))
                let v_value123: Float = try load(v_arrayidx65, Float.self)
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_sub57)
                let v_arrayidx67: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                let v_value126: Float = try load(v_arrayidx67, Float.self)
                let v_sub68: Float = v_value123 - v_value126
                let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_add55)
                let v_arrayidx70: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom69), 4)))
                let v_value130: Float = try load(v_arrayidx70, Float.self)
                let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_sub56)
                let v_arrayidx72: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom71), 4)))
                let v_value133: Float = try load(v_arrayidx72, Float.self)
                let v_sub73: Float = v_value130 - v_value133
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_add55)
                let v_arrayidx75: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                let v_value137: Float = try load(v_arrayidx75, Float.self)
                let v_idxprom76: Int64 = Int64(truncatingIfNeeded: v_sub56)
                let v_arrayidx77: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom76), 4)))
                let v_value140: Float = try load(v_arrayidx77, Float.self)
                let v_add78: Float = v_value137 + v_value140
                let v_sub79: Int32 = v_add54 &- 1
                let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_sub79)
                let v_arrayidx81: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                let v_value145: Float = try load(v_arrayidx81, Float.self)
                let v_sub82: Int32 = v_sub57 &- 1
                let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_sub82)
                let v_arrayidx84: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                let v_value149: Float = try load(v_arrayidx84, Float.self)
                let v_sub85: Float = v_value145 - v_value149
                let v_sub86: Int32 = v_add54 &- 1
                let v_idxprom87: Int64 = Int64(truncatingIfNeeded: v_sub86)
                let v_arrayidx88: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom87), 4)))
                let v_value154: Float = try load(v_arrayidx88, Float.self)
                let v_sub89: Int32 = v_sub57 &- 1
                let v_idxprom90: Int64 = Int64(truncatingIfNeeded: v_sub89)
                let v_arrayidx91: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom90), 4)))
                let v_value158: Float = try load(v_arrayidx91, Float.self)
                let v_add92: Float = v_value154 + v_value158
                let v_sub93: Int32 = v_add55 &- 1
                let v_idxprom94: Int64 = Int64(truncatingIfNeeded: v_sub93)
                let v_arrayidx95: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom94), 4)))
                let v_value163: Float = try load(v_arrayidx95, Float.self)
                let v_sub96: Int32 = v_sub56 &- 1
                let v_idxprom97: Int64 = Int64(truncatingIfNeeded: v_sub96)
                let v_arrayidx98: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom97), 4)))
                let v_value167: Float = try load(v_arrayidx98, Float.self)
                let v_sub99: Float = v_value163 - v_value167
                let v_sub100: Int32 = v_add55 &- 1
                let v_idxprom101: Int64 = Int64(truncatingIfNeeded: v_sub100)
                let v_arrayidx102: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom101), 4)))
                let v_value172: Float = try load(v_arrayidx102, Float.self)
                let v_sub103: Int32 = v_sub56 &- 1
                let v_idxprom104: Int64 = Int64(truncatingIfNeeded: v_sub103)
                let v_arrayidx105: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom104), 4)))
                let v_value176: Float = try load(v_arrayidx105, Float.self)
                let v_add106: Float = v_value172 + v_value176
                let v_add107: Float = v_add92 + v_add106
                let v_sub108: Int32 = v_add58 &- 1
                let v_idxprom109: Int64 = Int64(truncatingIfNeeded: v_sub108)
                let v_arrayidx110: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom109), 4)))
                try store(v_arrayidx110, Float(v_add107))
                let v_sub111: Float = v_add92 - v_add106
                let v_add112: Float = v_sub68 + v_sub73
                let v_idxprom113: Int64 = Int64(truncatingIfNeeded: v_add58)
                let v_arrayidx114: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom113), 4)))
                try store(v_arrayidx114, Float(v_add112))
                let v_sub115: Float = v_sub68 - v_sub73
                let v_sub116: Float = v_sub85 - v_add78
                let v_add117: Float = v_sub85 + v_add78
                let v_add118: Float = v_add63 + v_sub99
                let v_sub119: Float = v_add63 - v_sub99
                let v_sub120: Int32 = v_i_0 &- 2
                let v_idxprom121: Int64 = Int64(truncatingIfNeeded: v_sub120)
                let v_arrayidx122: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom121), 4)))
                let v_value196: Float = try load(v_arrayidx122, Float.self)
                let v_mul123: Float = v_value196 * v_sub116
                let v_sub124: Int32 = v_i_0 &- 1
                let v_idxprom125: Int64 = Int64(truncatingIfNeeded: v_sub124)
                let v_arrayidx126: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom125), 4)))
                let v_value201: Float = try load(v_arrayidx126, Float.self)
                let v_mul127: Float = v_value201 * v_add118
                let v_sub128: Float = v_mul123 - v_mul127
                let v_add129: Int32 = v_add58 &+ v_mul
                let v_sub130: Int32 = v_add129 &- 1
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_sub130)
                let v_arrayidx132: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom131), 4)))
                try store(v_arrayidx132, Float(v_sub128))
                let v_sub133: Int32 = v_i_0 &- 2
                let v_idxprom134: Int64 = Int64(truncatingIfNeeded: v_sub133)
                let v_arrayidx135: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom134), 4)))
                let v_value212: Float = try load(v_arrayidx135, Float.self)
                let v_mul136: Float = v_value212 * v_add118
                let v_sub137: Int32 = v_i_0 &- 1
                let v_idxprom138: Int64 = Int64(truncatingIfNeeded: v_sub137)
                let v_arrayidx139: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom138), 4)))
                let v_value217: Float = try load(v_arrayidx139, Float.self)
                let v_mul140: Float = v_value217 * v_sub116
                let v_add141: Float = v_mul136 + v_mul140
                let v_idxprom142: Int64 = Int64(truncatingIfNeeded: v_add129)
                let v_arrayidx143: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom142), 4)))
                try store(v_arrayidx143, Float(v_add141))
                let v_sub144: Int32 = v_i_0 &- 2
                let v_idxprom145: Int64 = Int64(truncatingIfNeeded: v_sub144)
                let v_arrayidx146: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom145), 4)))
                let v_value226: Float = try load(v_arrayidx146, Float.self)
                let v_mul147: Float = v_value226 * v_sub111
                let v_sub148: Int32 = v_i_0 &- 1
                let v_idxprom149: Int64 = Int64(truncatingIfNeeded: v_sub148)
                let v_arrayidx150: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom149), 4)))
                let v_value231: Float = try load(v_arrayidx150, Float.self)
                let v_mul151: Float = v_value231 * v_sub115
                let v_sub152: Float = v_mul147 - v_mul151
                let v_add153: Int32 = v_add129 &+ v_mul
                let v_sub154: Int32 = v_add153 &- 1
                let v_idxprom155: Int64 = Int64(truncatingIfNeeded: v_sub154)
                let v_arrayidx156: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom155), 4)))
                try store(v_arrayidx156, Float(v_sub152))
                let v_sub157: Int32 = v_i_0 &- 2
                let v_idxprom158: Int64 = Int64(truncatingIfNeeded: v_sub157)
                let v_arrayidx159: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom158), 4)))
                let v_value242: Float = try load(v_arrayidx159, Float.self)
                let v_mul160: Float = v_value242 * v_sub115
                let v_sub161: Int32 = v_i_0 &- 1
                let v_idxprom162: Int64 = Int64(truncatingIfNeeded: v_sub161)
                let v_arrayidx163: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom162), 4)))
                let v_value247: Float = try load(v_arrayidx163, Float.self)
                let v_mul164: Float = v_value247 * v_sub111
                let v_add165: Float = v_mul160 + v_mul164
                let v_idxprom166: Int64 = Int64(truncatingIfNeeded: v_add153)
                let v_arrayidx167: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom166), 4)))
                try store(v_arrayidx167, Float(v_add165))
                let v_sub168: Int32 = v_i_0 &- 2
                let v_idxprom169: Int64 = Int64(truncatingIfNeeded: v_sub168)
                let v_arrayidx170: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom169), 4)))
                let v_value256: Float = try load(v_arrayidx170, Float.self)
                let v_mul171: Float = v_value256 * v_add117
                let v_sub172: Int32 = v_i_0 &- 1
                let v_idxprom173: Int64 = Int64(truncatingIfNeeded: v_sub172)
                let v_arrayidx174: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom173), 4)))
                let v_value261: Float = try load(v_arrayidx174, Float.self)
                let v_mul175: Float = v_value261 * v_sub119
                let v_sub176: Float = v_mul171 - v_mul175
                let v_add177: Int32 = v_add153 &+ v_mul
                let v_sub178: Int32 = v_add177 &- 1
                let v_idxprom179: Int64 = Int64(truncatingIfNeeded: v_sub178)
                let v_arrayidx180: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom179), 4)))
                try store(v_arrayidx180, Float(v_sub176))
                let v_sub181: Int32 = v_i_0 &- 2
                let v_idxprom182: Int64 = Int64(truncatingIfNeeded: v_sub181)
                let v_arrayidx183: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom182), 4)))
                let v_value272: Float = try load(v_arrayidx183, Float.self)
                let v_mul184: Float = v_value272 * v_sub119
                let v_sub185: Int32 = v_i_0 &- 1
                let v_idxprom186: Int64 = Int64(truncatingIfNeeded: v_sub185)
                let v_arrayidx187: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom186), 4)))
                let v_value277: Float = try load(v_arrayidx187, Float.self)
                let v_mul188: Float = v_value277 * v_add117
                let v_add189: Float = v_mul184 + v_mul188
                let v_idxprom190: Int64 = Int64(truncatingIfNeeded: v_add177)
                let v_arrayidx191: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom190), 4)))
                try store(v_arrayidx191, Float(v_add189))
                v_add193 = v_i_0 &+ 2
                (v_t7_0, v_t5_0, v_t4_0, v_t3_1, v_t2_0, v_i_0) = (v_add58, v_sub57, v_sub56, v_add55, v_add54, v_add193)
                block = 7
                continue
            case 9: // for.end194
                v_add195 = v_t1_1 &+ v_ido
                v_inc197 = v_k_1 &+ 1
                (v_t1_1, v_k_1) = (v_add195, v_inc197)
                block = 5
                continue
            case 10: // for.end198
                let v_rem: Int32 = try signedDivision(v_ido, 2, remainder: true)
                let v_cmp199: Bool = v_rem == 1
                if v_cmp199 {
                    block = 14
                    continue
                }
                block = 11
                continue
            case 11: // L105
                v_shl202 = v_ido << 2
                v_sub203 = v_ido &- 1
                let v_shl204: Int32 = v_ido << 1
                v_add205 = v_ido &+ v_shl204
                (v_t4_1, v_t3_2, v_t1_2, v_k_2) = (v_add205, v_sub203, v_ido, 0)
                block = 12
                continue
            case 12: // for.cond206
                let v_cmp207: Bool = v_k_2 < v_l1
                if v_cmp207 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // for.body208
                let v_idxprom209: Int64 = Int64(truncatingIfNeeded: v_t1_2)
                let v_arrayidx210: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom209), 4)))
                let v_value307: Float = try load(v_arrayidx210, Float.self)
                let v_idxprom211: Int64 = Int64(truncatingIfNeeded: v_t4_1)
                let v_arrayidx212: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom211), 4)))
                let v_value310: Float = try load(v_arrayidx212, Float.self)
                let v_add213: Float = v_value307 + v_value310
                let v_idxprom214: Int64 = Int64(truncatingIfNeeded: v_t4_1)
                let v_arrayidx215: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom214), 4)))
                let v_value314: Float = try load(v_arrayidx215, Float.self)
                let v_idxprom216: Int64 = Int64(truncatingIfNeeded: v_t1_2)
                let v_arrayidx217: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom216), 4)))
                let v_value317: Float = try load(v_arrayidx217, Float.self)
                let v_sub218: Float = v_value314 - v_value317
                let v_sub219: Int32 = v_t1_2 &- 1
                let v_idxprom220: Int64 = Int64(truncatingIfNeeded: v_sub219)
                let v_arrayidx221: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom220), 4)))
                let v_value322: Float = try load(v_arrayidx221, Float.self)
                let v_sub222: Int32 = v_t4_1 &- 1
                let v_idxprom223: Int64 = Int64(truncatingIfNeeded: v_sub222)
                let v_arrayidx224: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom223), 4)))
                let v_value326: Float = try load(v_arrayidx224, Float.self)
                let v_sub225: Float = v_value322 - v_value326
                let v_sub226: Int32 = v_t1_2 &- 1
                let v_idxprom227: Int64 = Int64(truncatingIfNeeded: v_sub226)
                let v_arrayidx228: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom227), 4)))
                let v_value331: Float = try load(v_arrayidx228, Float.self)
                let v_sub229: Int32 = v_t4_1 &- 1
                let v_idxprom230: Int64 = Int64(truncatingIfNeeded: v_sub229)
                let v_arrayidx231: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom230), 4)))
                let v_value335: Float = try load(v_arrayidx231, Float.self)
                let v_add232: Float = v_value331 + v_value335
                let v_add233: Float = v_add232 + v_add232
                let v_idxprom234: Int64 = Int64(truncatingIfNeeded: v_t3_2)
                let v_arrayidx235: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom234), 4)))
                try store(v_arrayidx235, Float(v_add233))
                let v_value341: Float = try load((tableBase + 25896), Float.self)
                let v_sub236: Float = v_sub225 - v_add213
                let v_mul237: Float = v_value341 * v_sub236
                let v_add238: Int32 = v_t3_2 &+ v_mul
                let v_idxprom239: Int64 = Int64(truncatingIfNeeded: v_add238)
                let v_arrayidx240: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom239), 4)))
                try store(v_arrayidx240, Float(v_mul237))
                let v_add241: Float = v_sub218 + v_sub218
                let v_add242: Int32 = v_add238 &+ v_mul
                let v_idxprom243: Int64 = Int64(truncatingIfNeeded: v_add242)
                let v_arrayidx244: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom243), 4)))
                try store(v_arrayidx244, Float(v_add241))
                let v_value353: Float = try load((tableBase + 25896), Float.self)
                let v_fneg: Float = -(v_value353)
                let v_add245: Float = v_sub225 + v_add213
                let v_mul246: Float = v_fneg * v_add245
                let v_add247: Int32 = v_add242 &+ v_mul
                let v_idxprom248: Int64 = Int64(truncatingIfNeeded: v_add247)
                let v_arrayidx249: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom248), 4)))
                try store(v_arrayidx249, Float(v_mul246))
                v_add250 = v_t3_2 &+ v_ido
                v_add251 = v_t1_2 &+ v_shl202
                v_add252 = v_t4_1 &+ v_shl202
                v_inc254 = v_k_2 &+ 1
                (v_t4_1, v_t3_2, v_t1_2, v_k_2) = (v_add252, v_add250, v_add251, v_inc254)
                block = 12
                continue
            case 14: // for.end255
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_dradbg(_ v_ido: Int32, _ v_ip: Int32, _ v_l1: Int32, _ v_idl1: Int32, _ v_cc: Int64, _ v_c1: Int64, _ v_c2: Int64, _ v_ch: Int64, _ v_ch2: Int64, _ v_wa: Int64) throws -> Void {
        var v_add107: Int32 = 0
        var v_add108: Int32 = 0
        var v_add109: Int32 = 0
        var v_add146: Int32 = 0
        var v_add148: Int32 = 0
        var v_add149: Int32 = 0
        var v_add150: Int32 = 0
        var v_add162: Int32 = 0
        var v_add165: Int32 = 0
        var v_add170: Int32 = 0
        var v_add171: Int32 = 0
        var v_add172: Int32 = 0
        var v_add19: Int32 = 0
        var v_add20: Int32 = 0
        var v_add212: Int32 = 0
        var v_add213: Int32 = 0
        var v_add214: Int32 = 0
        var v_add215: Int32 = 0
        var v_add220: Int32 = 0
        var v_add232: Int32 = 0
        var v_add239: Float = 0
        var v_add270: Int32 = 0
        var v_add277: Float = 0
        var v_add311: Int32 = 0
        var v_add333: Int32 = 0
        var v_add353: Int32 = 0
        var v_add354: Int32 = 0
        var v_add36: Int32 = 0
        var v_add37: Int32 = 0
        var v_add374: Int32 = 0
        var v_add384: Int32 = 0
        var v_add385: Int32 = 0
        var v_add421: Int32 = 0
        var v_add423: Int32 = 0
        var v_add424: Int32 = 0
        var v_add436: Int32 = 0
        var v_add442: Int32 = 0
        var v_add443: Int32 = 0
        var v_add482: Int32 = 0
        var v_add483: Int32 = 0
        var v_add488: Int32 = 0
        var v_add50: Int32 = 0
        var v_add512: Int32 = 0
        var v_add521: Int32 = 0
        var v_add538: Int32 = 0
        var v_add539: Int32 = 0
        var v_add544: Int32 = 0
        var v_add545: Int32 = 0
        var v_add581: Int32 = 0
        var v_add586: Int32 = 0
        var v_add597: Int32 = 0
        var v_add598: Int32 = 0
        var v_add607: Int32 = 0
        var v_add608: Int32 = 0
        var v_add641: Int32 = 0
        var v_add643: Int32 = 0
        var v_add72: Int32 = 0
        var v_add73: Int32 = 0
        var v_add74: Int32 = 0
        var v_add78: Int32 = 0
        var v_add95: Int32 = 0
        var v_add98: Int32 = 0
        var v_ai1_0: Float = 0
        var v_ai2_0: Float = 0
        var v_ar1_0: Float = 0
        var v_ar2_0: Float = 0
        var v_conv3: Float = 0
        var v_conv6: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_i_6: Int32 = 0
        var v_i_7: Int32 = 0
        var v_idij_0: Int32 = 0
        var v_idij_1: Int32 = 0
        var v_ik_0: Int32 = 0
        var v_ik_1: Int32 = 0
        var v_ik_2: Int32 = 0
        var v_ik_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc152: Int32 = 0
        var v_inc155: Int32 = 0
        var v_inc17: Int32 = 0
        var v_inc18: Int32 = 0
        var v_inc217: Int32 = 0
        var v_inc22: Int32 = 0
        var v_inc223: Int32 = 0
        var v_inc244: Int32 = 0
        var v_inc247: Int32 = 0
        var v_inc252: Int32 = 0
        var v_inc255: Int32 = 0
        var v_inc259: Int32 = 0
        var v_inc263: Int32 = 0
        var v_inc282: Int32 = 0
        var v_inc286: Int32 = 0
        var v_inc290: Int32 = 0
        var v_inc294: Int32 = 0
        var v_inc299: Int32 = 0
        var v_inc302: Int32 = 0
        var v_inc305: Int32 = 0
        var v_inc316: Int32 = 0
        var v_inc323: Int32 = 0
        var v_inc326: Int32 = 0
        var v_inc356: Int32 = 0
        var v_inc359: Int32 = 0
        var v_inc39: Int32 = 0
        var v_inc41: Int32 = 0
        var v_inc426: Int32 = 0
        var v_inc429: Int32 = 0
        var v_inc43: Int32 = 0
        var v_inc485: Int32 = 0
        var v_inc491: Int32 = 0
        var v_inc506: Int32 = 0
        var v_inc523: Int32 = 0
        var v_inc526: Int32 = 0
        var v_inc583: Int32 = 0
        var v_inc589: Int32 = 0
        var v_inc645: Int32 = 0
        var v_inc648: Int32 = 0
        var v_inc76: Int32 = 0
        var v_inc80: Int32 = 0
        var v_is_0: Int32 = 0
        var v_is_1: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_10: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_j_4: Int32 = 0
        var v_j_5: Int32 = 0
        var v_j_6: Int32 = 0
        var v_j_7: Int32 = 0
        var v_j_8: Int32 = 0
        var v_j_9: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_10: Int32 = 0
        var v_k_2: Int32 = 0
        var v_k_3: Int32 = 0
        var v_k_4: Int32 = 0
        var v_k_5: Int32 = 0
        var v_k_6: Int32 = 0
        var v_k_7: Int32 = 0
        var v_k_8: Int32 = 0
        var v_k_9: Int32 = 0
        var v_l_0: Int32 = 0
        var v_mul: Int32 = 0
        var v_mul1: Int32 = 0
        var v_mul157: Int32 = 0
        var v_mul225: Int32 = 0
        var v_mul227: Int32 = 0
        var v_mul328: Int32 = 0
        var v_mul369: Int32 = 0
        var v_mul431: Int32 = 0
        var v_mul45: Int32 = 0
        var v_mul90: Int32 = 0
        var v_shl: Int32 = 0
        var v_shr: Int32 = 0
        var v_shr7: Int32 = 0
        var v_sub110: Int32 = 0
        var v_sub163: Int32 = 0
        var v_sub173: Int32 = 0
        var v_sub233: Int32 = 0
        var v_sub236: Float = 0
        var v_sub265: Int32 = 0
        var v_sub271: Int32 = 0
        var v_sub274: Float = 0
        var v_sub334: Int32 = 0
        var v_sub375: Int32 = 0
        var v_sub437: Int32 = 0
        var v_sub51: Int32 = 0
        var v_sub533: Int32 = 0
        var v_sub592: Int32 = 0
        var v_sub96: Int32 = 0
        var v_t1_0: Int32 = 0
        var v_t1_1: Int32 = 0
        var v_t1_10: Int32 = 0
        var v_t1_11: Int32 = 0
        var v_t1_12: Int32 = 0
        var v_t1_2: Int32 = 0
        var v_t1_3: Int32 = 0
        var v_t1_4: Int32 = 0
        var v_t1_5: Int32 = 0
        var v_t1_6: Int32 = 0
        var v_t1_7: Int32 = 0
        var v_t1_8: Int32 = 0
        var v_t1_9: Int32 = 0
        var v_t11_0: Int32 = 0
        var v_t11_1: Int32 = 0
        var v_t11_2: Int32 = 0
        var v_t12_0: Int32 = 0
        var v_t12_1: Int32 = 0
        var v_t2_0: Int32 = 0
        var v_t2_1: Int32 = 0
        var v_t2_10: Int32 = 0
        var v_t2_11: Int32 = 0
        var v_t2_12: Int32 = 0
        var v_t2_2: Int32 = 0
        var v_t2_3: Int32 = 0
        var v_t2_4: Int32 = 0
        var v_t2_5: Int32 = 0
        var v_t2_6: Int32 = 0
        var v_t2_7: Int32 = 0
        var v_t2_8: Int32 = 0
        var v_t2_9: Int32 = 0
        var v_t3_0: Int32 = 0
        var v_t3_1: Int32 = 0
        var v_t3_2: Int32 = 0
        var v_t3_3: Int32 = 0
        var v_t3_4: Int32 = 0
        var v_t3_5: Int32 = 0
        var v_t3_6: Int32 = 0
        var v_t3_7: Int32 = 0
        var v_t3_8: Int32 = 0
        var v_t3_9: Int32 = 0
        var v_t4_0: Int32 = 0
        var v_t4_1: Int32 = 0
        var v_t4_2: Int32 = 0
        var v_t4_3: Int32 = 0
        var v_t4_4: Int32 = 0
        var v_t4_5: Int32 = 0
        var v_t4_6: Int32 = 0
        var v_t4_7: Int32 = 0
        var v_t4_8: Int32 = 0
        var v_t5_0: Int32 = 0
        var v_t5_1: Int32 = 0
        var v_t5_2: Int32 = 0
        var v_t5_3: Int32 = 0
        var v_t5_4: Int32 = 0
        var v_t5_5: Int32 = 0
        var v_t5_6: Int32 = 0
        var v_t6_0: Int32 = 0
        var v_t6_1: Int32 = 0
        var v_t6_2: Int32 = 0
        var v_t6_3: Int32 = 0
        var v_t6_4: Int32 = 0
        var v_t6_5: Int32 = 0
        var v_t6_6: Int32 = 0
        var v_t7_0: Int32 = 0
        var v_t7_1: Int32 = 0
        var v_t7_2: Int32 = 0
        var v_t7_3: Int32 = 0
        var v_t8_0: Int32 = 0
        var v_t8_1: Int32 = 0
        var v_t8_2: Int32 = 0
        var v_t9_0: Int32 = 0
        var v_t9_1: Int32 = 0
        v_mul = v_ip &* v_ido
        v_mul1 = v_l1 &* v_ido
        let v_value12: Float = try load((tableBase + 25908), Float.self)
        let v_conv: Float = Float(v_ip)
        let v_div: Float = v_value12 / v_conv
        let v_conv2: Double = Double(v_div)
        let v_call: Double = try port_cos(v_conv2)
        v_conv3 = Float(v_call)
        let v_conv4: Double = Double(v_div)
        let v_call5: Double = try port_sin(v_conv4)
        v_conv6 = Float(v_call5)
        let v_sub: Int32 = v_ido &- 1
        v_shr = v_sub >> 1
        let v_add: Int32 = v_ip &+ 1
        v_shr7 = v_add >> 1
        let v_cmp: Bool = v_ido < v_l1
        if v_cmp {
            (v_t1_1, v_i_1) = (0, 0)
            loop5: while true {
                let v_cmp25: Bool = v_i_1 < v_ido
                if v_cmp25 {
                    (v_t3_1, v_t2_1, v_k_1) = (v_t1_1, v_t1_1, 0)
                    loop6: while true {
                        let v_cmp29: Bool = v_k_1 < v_l1
                        if v_cmp29 {
                            let v_idxprom32: Int64 = Int64(truncatingIfNeeded: v_t3_1)
                            let v_arrayidx33: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom32), 4)))
                            let v_value79: Float = try load(v_arrayidx33, Float.self)
                            let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_t2_1)
                            let v_arrayidx35: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                            try store(v_arrayidx35, Float(v_value79))
                            v_add36 = v_t2_1 &+ v_ido
                            v_add37 = v_t3_1 &+ v_mul
                            v_inc39 = v_k_1 &+ 1
                            (v_t3_1, v_t2_1, v_k_1) = (v_add37, v_add36, v_inc39)
                            continue loop6
                        } else {
                            break loop6
                        }
                    }
                    v_inc41 = v_t1_1 &+ 1
                    v_inc43 = v_i_1 &+ 1
                    (v_t1_1, v_i_1) = (v_inc41, v_inc43)
                    continue loop5
                } else {
                    break loop5
                }
            }
        } else {
            (v_t2_0, v_t1_0, v_k_0) = (0, 0, 0)
            loop1: while true {
                let v_cmp9: Bool = v_k_0 < v_l1
                if v_cmp9 {
                    (v_t4_0, v_t3_0, v_i_0) = (v_t2_0, v_t1_0, 0)
                    loop2: while true {
                        let v_cmp12: Bool = v_i_0 < v_ido
                        if v_cmp12 {
                            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_t4_0)
                            let v_arrayidx: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom), 4)))
                            let v_value54: Float = try load(v_arrayidx, Float.self)
                            let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_t3_0)
                            let v_arrayidx16: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom15), 4)))
                            try store(v_arrayidx16, Float(v_value54))
                            v_inc = v_t3_0 &+ 1
                            v_inc17 = v_t4_0 &+ 1
                            v_inc18 = v_i_0 &+ 1
                            (v_t4_0, v_t3_0, v_i_0) = (v_inc17, v_inc, v_inc18)
                            continue loop2
                        } else {
                            break loop2
                        }
                    }
                    v_add19 = v_t1_0 &+ v_ido
                    v_add20 = v_t2_0 &+ v_mul
                    v_inc22 = v_k_0 &+ 1
                    (v_t2_0, v_t1_0, v_k_0) = (v_add20, v_add19, v_inc22)
                    continue loop1
                } else {
                    break loop1
                }
            }
        }
        v_mul45 = v_ip &* v_mul1
        v_shl = v_ido << 1
        (v_t5_0, v_t2_2, v_t1_2, v_j_0) = (v_shl, v_mul45, 0, 1)
        loop10: while true {
            let v_cmp47: Bool = v_j_0 < v_shr7
            if v_cmp47 {
                v_add50 = v_t1_2 &+ v_mul1
                v_sub51 = v_t2_2 &- v_mul1
                (v_t4_1, v_t6_0, v_t3_2, v_k_2) = (v_sub51, v_t5_0, v_add50, 0)
                loop12: while true {
                    let v_cmp53: Bool = v_k_2 < v_l1
                    if v_cmp53 {
                        let v_sub56: Int32 = v_t6_0 &- 1
                        let v_idxprom57: Int64 = Int64(truncatingIfNeeded: v_sub56)
                        let v_arrayidx58: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom57), 4)))
                        let v_value118: Float = try load(v_arrayidx58, Float.self)
                        let v_sub59: Int32 = v_t6_0 &- 1
                        let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_sub59)
                        let v_arrayidx61: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                        let v_value122: Float = try load(v_arrayidx61, Float.self)
                        let v_add62: Float = v_value118 + v_value122
                        let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_t3_2)
                        let v_arrayidx64: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom63), 4)))
                        try store(v_arrayidx64, Float(v_add62))
                        let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_t6_0)
                        let v_arrayidx66: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                        let v_value129: Float = try load(v_arrayidx66, Float.self)
                        let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_t6_0)
                        let v_arrayidx68: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom67), 4)))
                        let v_value132: Float = try load(v_arrayidx68, Float.self)
                        let v_add69: Float = v_value129 + v_value132
                        let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_t4_1)
                        let v_arrayidx71: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom70), 4)))
                        try store(v_arrayidx71, Float(v_add69))
                        v_add72 = v_t3_2 &+ v_ido
                        v_add73 = v_t4_1 &+ v_ido
                        v_add74 = v_t6_0 &+ v_mul
                        v_inc76 = v_k_2 &+ 1
                        (v_t4_1, v_t6_0, v_t3_2, v_k_2) = (v_add73, v_add74, v_add72, v_inc76)
                        continue loop12
                    } else {
                        break loop12
                    }
                }
                v_add78 = v_t5_0 &+ v_shl
                v_inc80 = v_j_0 &+ 1
                (v_t5_0, v_t2_2, v_t1_2, v_j_0) = (v_add78, v_sub51, v_add50, v_inc80)
                continue loop10
            } else {
                break loop10
            }
        }
        let v_cmp82: Bool = v_ido == 1
        if v_cmp82 {
        } else {
            let v_cmp86: Bool = v_shr < v_l1
            if v_cmp86 {
                v_mul157 = v_ip &* v_mul1
                (v_t7_1, v_t2_4, v_t1_4, v_j_2) = (0, v_mul157, 0, 1)
                loop26: while true {
                    let v_cmp159: Bool = v_j_2 < v_shr7
                    if v_cmp159 {
                        v_add162 = v_t1_4 &+ v_mul1
                        v_sub163 = v_t2_4 &- v_mul1
                        let v_shl164: Int32 = v_ido << 1
                        v_add165 = v_t7_1 &+ v_shl164
                        (v_t4_3, v_t8_1, v_t9_1, v_t3_4, v_i_3) = (v_sub163, v_add165, v_add165, v_add162, 2)
                        loop28: while true {
                            let v_cmp167: Bool = v_i_3 < v_ido
                            if v_cmp167 {
                                v_add170 = v_t3_4 &+ 2
                                v_add171 = v_t4_3 &+ 2
                                v_add172 = v_t8_1 &+ 2
                                v_sub173 = v_t9_1 &- 2
                                (v_t5_2, v_t6_2, v_t11_1, v_t12_0, v_k_4) = (v_add170, v_add171, v_add172, v_sub173, 0)
                                loop30: while true {
                                    let v_cmp175: Bool = v_k_4 < v_l1
                                    if v_cmp175 {
                                        let v_sub178: Int32 = v_t11_1 &- 1
                                        let v_idxprom179: Int64 = Int64(truncatingIfNeeded: v_sub178)
                                        let v_arrayidx180: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom179), 4)))
                                        let v_value289: Float = try load(v_arrayidx180, Float.self)
                                        let v_sub181: Int32 = v_t12_0 &- 1
                                        let v_idxprom182: Int64 = Int64(truncatingIfNeeded: v_sub181)
                                        let v_arrayidx183: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom182), 4)))
                                        let v_value293: Float = try load(v_arrayidx183, Float.self)
                                        let v_add184: Float = v_value289 + v_value293
                                        let v_sub185: Int32 = v_t5_2 &- 1
                                        let v_idxprom186: Int64 = Int64(truncatingIfNeeded: v_sub185)
                                        let v_arrayidx187: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom186), 4)))
                                        try store(v_arrayidx187, Float(v_add184))
                                        let v_sub188: Int32 = v_t11_1 &- 1
                                        let v_idxprom189: Int64 = Int64(truncatingIfNeeded: v_sub188)
                                        let v_arrayidx190: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom189), 4)))
                                        let v_value302: Float = try load(v_arrayidx190, Float.self)
                                        let v_sub191: Int32 = v_t12_0 &- 1
                                        let v_idxprom192: Int64 = Int64(truncatingIfNeeded: v_sub191)
                                        let v_arrayidx193: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom192), 4)))
                                        let v_value306: Float = try load(v_arrayidx193, Float.self)
                                        let v_sub194: Float = v_value302 - v_value306
                                        let v_sub195: Int32 = v_t6_2 &- 1
                                        let v_idxprom196: Int64 = Int64(truncatingIfNeeded: v_sub195)
                                        let v_arrayidx197: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom196), 4)))
                                        try store(v_arrayidx197, Float(v_sub194))
                                        let v_idxprom198: Int64 = Int64(truncatingIfNeeded: v_t11_1)
                                        let v_arrayidx199: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom198), 4)))
                                        let v_value314: Float = try load(v_arrayidx199, Float.self)
                                        let v_idxprom200: Int64 = Int64(truncatingIfNeeded: v_t12_0)
                                        let v_arrayidx201: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom200), 4)))
                                        let v_value317: Float = try load(v_arrayidx201, Float.self)
                                        let v_sub202: Float = v_value314 - v_value317
                                        let v_idxprom203: Int64 = Int64(truncatingIfNeeded: v_t5_2)
                                        let v_arrayidx204: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom203), 4)))
                                        try store(v_arrayidx204, Float(v_sub202))
                                        let v_idxprom205: Int64 = Int64(truncatingIfNeeded: v_t11_1)
                                        let v_arrayidx206: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom205), 4)))
                                        let v_value324: Float = try load(v_arrayidx206, Float.self)
                                        let v_idxprom207: Int64 = Int64(truncatingIfNeeded: v_t12_0)
                                        let v_arrayidx208: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom207), 4)))
                                        let v_value327: Float = try load(v_arrayidx208, Float.self)
                                        let v_add209: Float = v_value324 + v_value327
                                        let v_idxprom210: Int64 = Int64(truncatingIfNeeded: v_t6_2)
                                        let v_arrayidx211: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom210), 4)))
                                        try store(v_arrayidx211, Float(v_add209))
                                        v_add212 = v_t5_2 &+ v_ido
                                        v_add213 = v_t6_2 &+ v_ido
                                        v_add214 = v_t11_1 &+ v_mul
                                        v_add215 = v_t12_0 &+ v_mul
                                        v_inc217 = v_k_4 &+ 1
                                        (v_t5_2, v_t6_2, v_t11_1, v_t12_0, v_k_4) = (v_add212, v_add213, v_add214, v_add215, v_inc217)
                                        continue loop30
                                    } else {
                                        break loop30
                                    }
                                }
                                v_add220 = v_i_3 &+ 2
                                (v_t4_3, v_t8_1, v_t9_1, v_t3_4, v_i_3) = (v_add171, v_add172, v_sub173, v_add170, v_add220)
                                continue loop28
                            } else {
                                break loop28
                            }
                        }
                        v_inc223 = v_j_2 &+ 1
                        (v_t7_1, v_t2_4, v_t1_4, v_j_2) = (v_add165, v_sub163, v_add162, v_inc223)
                        continue loop26
                    } else {
                        break loop26
                    }
                }
            } else {
                v_mul90 = v_ip &* v_mul1
                (v_t7_0, v_t2_3, v_t1_3, v_j_1) = (0, v_mul90, 0, 1)
                loop18: while true {
                    let v_cmp92: Bool = v_j_1 < v_shr7
                    if v_cmp92 {
                        v_add95 = v_t1_3 &+ v_mul1
                        v_sub96 = v_t2_3 &- v_mul1
                        let v_shl97: Int32 = v_ido << 1
                        v_add98 = v_t7_0 &+ v_shl97
                        (v_t4_2, v_t8_0, v_t3_3, v_k_3) = (v_sub96, v_add98, v_add95, 0)
                        loop20: while true {
                            let v_cmp100: Bool = v_k_3 < v_l1
                            if v_cmp100 {
                                (v_t5_1, v_t6_1, v_t9_0, v_t11_0, v_i_2) = (v_t3_3, v_t4_2, v_t8_0, v_t8_0, 2)
                                loop21: while true {
                                    let v_cmp104: Bool = v_i_2 < v_ido
                                    if v_cmp104 {
                                        v_add107 = v_t5_1 &+ 2
                                        v_add108 = v_t6_1 &+ 2
                                        v_add109 = v_t9_0 &+ 2
                                        v_sub110 = v_t11_0 &- 2
                                        let v_sub111: Int32 = v_add109 &- 1
                                        let v_idxprom112: Int64 = Int64(truncatingIfNeeded: v_sub111)
                                        let v_arrayidx113: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom112), 4)))
                                        let v_value193: Float = try load(v_arrayidx113, Float.self)
                                        let v_sub114: Int32 = v_sub110 &- 1
                                        let v_idxprom115: Int64 = Int64(truncatingIfNeeded: v_sub114)
                                        let v_arrayidx116: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom115), 4)))
                                        let v_value197: Float = try load(v_arrayidx116, Float.self)
                                        let v_add117: Float = v_value193 + v_value197
                                        let v_sub118: Int32 = v_add107 &- 1
                                        let v_idxprom119: Int64 = Int64(truncatingIfNeeded: v_sub118)
                                        let v_arrayidx120: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom119), 4)))
                                        try store(v_arrayidx120, Float(v_add117))
                                        let v_sub121: Int32 = v_add109 &- 1
                                        let v_idxprom122: Int64 = Int64(truncatingIfNeeded: v_sub121)
                                        let v_arrayidx123: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom122), 4)))
                                        let v_value206: Float = try load(v_arrayidx123, Float.self)
                                        let v_sub124: Int32 = v_sub110 &- 1
                                        let v_idxprom125: Int64 = Int64(truncatingIfNeeded: v_sub124)
                                        let v_arrayidx126: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom125), 4)))
                                        let v_value210: Float = try load(v_arrayidx126, Float.self)
                                        let v_sub127: Float = v_value206 - v_value210
                                        let v_sub128: Int32 = v_add108 &- 1
                                        let v_idxprom129: Int64 = Int64(truncatingIfNeeded: v_sub128)
                                        let v_arrayidx130: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom129), 4)))
                                        try store(v_arrayidx130, Float(v_sub127))
                                        let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_add109)
                                        let v_arrayidx132: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom131), 4)))
                                        let v_value218: Float = try load(v_arrayidx132, Float.self)
                                        let v_idxprom133: Int64 = Int64(truncatingIfNeeded: v_sub110)
                                        let v_arrayidx134: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom133), 4)))
                                        let v_value221: Float = try load(v_arrayidx134, Float.self)
                                        let v_sub135: Float = v_value218 - v_value221
                                        let v_idxprom136: Int64 = Int64(truncatingIfNeeded: v_add107)
                                        let v_arrayidx137: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom136), 4)))
                                        try store(v_arrayidx137, Float(v_sub135))
                                        let v_idxprom138: Int64 = Int64(truncatingIfNeeded: v_add109)
                                        let v_arrayidx139: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom138), 4)))
                                        let v_value228: Float = try load(v_arrayidx139, Float.self)
                                        let v_idxprom140: Int64 = Int64(truncatingIfNeeded: v_sub110)
                                        let v_arrayidx141: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom140), 4)))
                                        let v_value231: Float = try load(v_arrayidx141, Float.self)
                                        let v_add142: Float = v_value228 + v_value231
                                        let v_idxprom143: Int64 = Int64(truncatingIfNeeded: v_add108)
                                        let v_arrayidx144: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom143), 4)))
                                        try store(v_arrayidx144, Float(v_add142))
                                        v_add146 = v_i_2 &+ 2
                                        (v_t5_1, v_t6_1, v_t9_0, v_t11_0, v_i_2) = (v_add107, v_add108, v_add109, v_sub110, v_add146)
                                        continue loop21
                                    } else {
                                        break loop21
                                    }
                                }
                                v_add148 = v_t3_3 &+ v_ido
                                v_add149 = v_t4_2 &+ v_ido
                                v_add150 = v_t8_0 &+ v_mul
                                v_inc152 = v_k_3 &+ 1
                                (v_t4_2, v_t8_0, v_t3_3, v_k_3) = (v_add149, v_add150, v_add148, v_inc152)
                                continue loop20
                            } else {
                                break loop20
                            }
                        }
                        v_inc155 = v_j_1 &+ 1
                        (v_t7_0, v_t2_3, v_t1_3, v_j_1) = (v_add98, v_sub96, v_add95, v_inc155)
                        continue loop18
                    } else {
                        break loop18
                    }
                }
            }
        }
        v_mul225 = v_ip &* v_idl1
        let v_sub226: Int32 = v_ip &- 1
        v_mul227 = v_sub226 &* v_idl1
        (v_t2_5, v_ai1_0, v_ar1_0, v_t1_5, v_l_0) = (v_mul225, Float(bitPattern: 0), Float(bitPattern: 1065353216), 0, 1)
        loop35: while true {
            let v_cmp229: Bool = v_l_0 < v_shr7
            if v_cmp229 {
                v_add232 = v_t1_5 &+ v_idl1
                v_sub233 = v_t2_5 &- v_idl1
                let v_mul234: Float = v_conv3 * v_ar1_0
                let v_mul235: Float = v_conv6 * v_ai1_0
                v_sub236 = v_mul234 - v_mul235
                let v_mul237: Float = v_conv3 * v_ai1_0
                let v_mul238: Float = v_conv6 * v_ar1_0
                v_add239 = v_mul237 + v_mul238
                (v_t4_4, v_t5_3, v_t6_3, v_t7_2, v_t8_2, v_ik_0) = (v_add232, v_sub233, 0, v_idl1, v_mul227, 0)
                loop37: while true {
                    let v_cmp241: Bool = v_ik_0 < v_idl1
                    if v_cmp241 {
                        v_inc244 = v_t6_3 &+ 1
                        let v_idxprom245: Int64 = Int64(truncatingIfNeeded: v_t6_3)
                        let v_arrayidx246: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom245), 4)))
                        let v_value379: Float = try load(v_arrayidx246, Float.self)
                        v_inc247 = v_t7_2 &+ 1
                        let v_idxprom248: Int64 = Int64(truncatingIfNeeded: v_t7_2)
                        let v_arrayidx249: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom248), 4)))
                        let v_value382: Float = try load(v_arrayidx249, Float.self)
                        let v_mul250: Float = v_sub236 * v_value382
                        let v_add251: Float = v_value379 + v_mul250
                        v_inc252 = v_t4_4 &+ 1
                        let v_idxprom253: Int64 = Int64(truncatingIfNeeded: v_t4_4)
                        let v_arrayidx254: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom253), 4)))
                        try store(v_arrayidx254, Float(v_add251))
                        v_inc255 = v_t8_2 &+ 1
                        let v_idxprom256: Int64 = Int64(truncatingIfNeeded: v_t8_2)
                        let v_arrayidx257: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom256), 4)))
                        let v_value390: Float = try load(v_arrayidx257, Float.self)
                        let v_mul258: Float = v_add239 * v_value390
                        v_inc259 = v_t5_3 &+ 1
                        let v_idxprom260: Int64 = Int64(truncatingIfNeeded: v_t5_3)
                        let v_arrayidx261: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom260), 4)))
                        try store(v_arrayidx261, Float(v_mul258))
                        v_inc263 = v_ik_0 &+ 1
                        (v_t4_4, v_t5_3, v_t6_3, v_t7_2, v_t8_2, v_ik_0) = (v_inc252, v_inc259, v_inc244, v_inc247, v_inc255, v_inc263)
                        continue loop37
                    } else {
                        break loop37
                    }
                }
                v_sub265 = v_mul225 &- v_idl1
                (v_t6_4, v_t7_3, v_ai2_0, v_ar2_0, v_j_3) = (v_idl1, v_sub265, v_add239, v_sub236, 2)
                loop40: while true {
                    let v_cmp267: Bool = v_j_3 < v_shr7
                    if v_cmp267 {
                        v_add270 = v_t6_4 &+ v_idl1
                        v_sub271 = v_t7_3 &- v_idl1
                        let v_mul272: Float = v_sub236 * v_ar2_0
                        let v_mul273: Float = v_add239 * v_ai2_0
                        v_sub274 = v_mul272 - v_mul273
                        let v_mul275: Float = v_sub236 * v_ai2_0
                        let v_mul276: Float = v_add239 * v_ar2_0
                        v_add277 = v_mul275 + v_mul276
                        (v_t4_5, v_t5_4, v_t11_2, v_t12_1, v_ik_1) = (v_add232, v_sub233, v_add270, v_sub271, 0)
                        loop42: while true {
                            let v_cmp279: Bool = v_ik_1 < v_idl1
                            if v_cmp279 {
                                v_inc282 = v_t11_2 &+ 1
                                let v_idxprom283: Int64 = Int64(truncatingIfNeeded: v_t11_2)
                                let v_arrayidx284: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom283), 4)))
                                let v_value434: Float = try load(v_arrayidx284, Float.self)
                                let v_mul285: Float = v_sub274 * v_value434
                                v_inc286 = v_t4_5 &+ 1
                                let v_idxprom287: Int64 = Int64(truncatingIfNeeded: v_t4_5)
                                let v_arrayidx288: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom287), 4)))
                                let v_value438: Float = try load(v_arrayidx288, Float.self)
                                let v_add289: Float = v_value438 + v_mul285
                                try store(v_arrayidx288, Float(v_add289))
                                v_inc290 = v_t12_1 &+ 1
                                let v_idxprom291: Int64 = Int64(truncatingIfNeeded: v_t12_1)
                                let v_arrayidx292: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom291), 4)))
                                let v_value443: Float = try load(v_arrayidx292, Float.self)
                                let v_mul293: Float = v_add277 * v_value443
                                v_inc294 = v_t5_4 &+ 1
                                let v_idxprom295: Int64 = Int64(truncatingIfNeeded: v_t5_4)
                                let v_arrayidx296: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom295), 4)))
                                let v_value447: Float = try load(v_arrayidx296, Float.self)
                                let v_add297: Float = v_value447 + v_mul293
                                try store(v_arrayidx296, Float(v_add297))
                                v_inc299 = v_ik_1 &+ 1
                                (v_t4_5, v_t5_4, v_t11_2, v_t12_1, v_ik_1) = (v_inc286, v_inc294, v_inc282, v_inc290, v_inc299)
                                continue loop42
                            } else {
                                break loop42
                            }
                        }
                        v_inc302 = v_j_3 &+ 1
                        (v_t6_4, v_t7_3, v_ai2_0, v_ar2_0, v_j_3) = (v_add270, v_sub271, v_add277, v_sub274, v_inc302)
                        continue loop40
                    } else {
                        break loop40
                    }
                }
                v_inc305 = v_l_0 &+ 1
                (v_t2_5, v_ai1_0, v_ar1_0, v_t1_5, v_l_0) = (v_sub233, v_add239, v_sub236, v_add232, v_inc305)
                continue loop35
            } else {
                (v_t1_6, v_j_4) = (0, 1)
                break loop35
            }
        }
        loop46: while true {
            let v_cmp308: Bool = v_j_4 < v_shr7
            if v_cmp308 {
                v_add311 = v_t1_6 &+ v_idl1
                (v_t2_6, v_ik_2) = (v_add311, 0)
                loop48: while true {
                    let v_cmp313: Bool = v_ik_2 < v_idl1
                    if v_cmp313 {
                        v_inc316 = v_t2_6 &+ 1
                        let v_idxprom317: Int64 = Int64(truncatingIfNeeded: v_t2_6)
                        let v_arrayidx318: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom317), 4)))
                        let v_value473: Float = try load(v_arrayidx318, Float.self)
                        let v_idxprom319: Int64 = Int64(truncatingIfNeeded: v_ik_2)
                        let v_arrayidx320: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom319), 4)))
                        let v_value476: Float = try load(v_arrayidx320, Float.self)
                        let v_add321: Float = v_value476 + v_value473
                        try store(v_arrayidx320, Float(v_add321))
                        v_inc323 = v_ik_2 &+ 1
                        (v_t2_6, v_ik_2) = (v_inc316, v_inc323)
                        continue loop48
                    } else {
                        break loop48
                    }
                }
                v_inc326 = v_j_4 &+ 1
                (v_t1_6, v_j_4) = (v_add311, v_inc326)
                continue loop46
            } else {
                break loop46
            }
        }
        v_mul328 = v_ip &* v_mul1
        (v_t2_7, v_t1_7, v_j_5) = (v_mul328, 0, 1)
        loop52: while true {
            let v_cmp330: Bool = v_j_5 < v_shr7
            if v_cmp330 {
                v_add333 = v_t1_7 &+ v_mul1
                v_sub334 = v_t2_7 &- v_mul1
                (v_t4_6, v_t3_5, v_k_5) = (v_sub334, v_add333, 0)
                loop54: while true {
                    let v_cmp336: Bool = v_k_5 < v_l1
                    if v_cmp336 {
                        let v_idxprom339: Int64 = Int64(truncatingIfNeeded: v_t3_5)
                        let v_arrayidx340: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom339), 4)))
                        let v_value508: Float = try load(v_arrayidx340, Float.self)
                        let v_idxprom341: Int64 = Int64(truncatingIfNeeded: v_t4_6)
                        let v_arrayidx342: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom341), 4)))
                        let v_value511: Float = try load(v_arrayidx342, Float.self)
                        let v_sub343: Float = v_value508 - v_value511
                        let v_idxprom344: Int64 = Int64(truncatingIfNeeded: v_t3_5)
                        let v_arrayidx345: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom344), 4)))
                        try store(v_arrayidx345, Float(v_sub343))
                        let v_idxprom346: Int64 = Int64(truncatingIfNeeded: v_t3_5)
                        let v_arrayidx347: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom346), 4)))
                        let v_value518: Float = try load(v_arrayidx347, Float.self)
                        let v_idxprom348: Int64 = Int64(truncatingIfNeeded: v_t4_6)
                        let v_arrayidx349: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom348), 4)))
                        let v_value521: Float = try load(v_arrayidx349, Float.self)
                        let v_add350: Float = v_value518 + v_value521
                        let v_idxprom351: Int64 = Int64(truncatingIfNeeded: v_t4_6)
                        let v_arrayidx352: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom351), 4)))
                        try store(v_arrayidx352, Float(v_add350))
                        v_add353 = v_t3_5 &+ v_ido
                        v_add354 = v_t4_6 &+ v_ido
                        v_inc356 = v_k_5 &+ 1
                        (v_t4_6, v_t3_5, v_k_5) = (v_add354, v_add353, v_inc356)
                        continue loop54
                    } else {
                        break loop54
                    }
                }
                v_inc359 = v_j_5 &+ 1
                (v_t2_7, v_t1_7, v_j_5) = (v_sub334, v_add333, v_inc359)
                continue loop52
            } else {
                break loop52
            }
        }
        let v_cond: Bool = v_ido == 1
        if v_cond {
        } else {
            let v_cmp365: Bool = v_shr < v_l1
            if v_cmp365 {
                v_mul431 = v_ip &* v_mul1
                (v_t2_9, v_t1_9, v_j_7) = (v_mul431, 0, 1)
                loop68: while true {
                    let v_cmp433: Bool = v_j_7 < v_shr7
                    if v_cmp433 {
                        v_add436 = v_t1_9 &+ v_mul1
                        v_sub437 = v_t2_9 &- v_mul1
                        (v_t4_8, v_t3_7, v_i_5) = (v_sub437, v_add436, 2)
                        loop70: while true {
                            let v_cmp439: Bool = v_i_5 < v_ido
                            if v_cmp439 {
                                v_add442 = v_t3_7 &+ 2
                                v_add443 = v_t4_8 &+ 2
                                (v_t5_6, v_t6_6, v_k_7) = (v_add442, v_add443, 0)
                                loop72: while true {
                                    let v_cmp445: Bool = v_k_7 < v_l1
                                    if v_cmp445 {
                                        let v_sub448: Int32 = v_t5_6 &- 1
                                        let v_idxprom449: Int64 = Int64(truncatingIfNeeded: v_sub448)
                                        let v_arrayidx450: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom449), 4)))
                                        let v_value659: Float = try load(v_arrayidx450, Float.self)
                                        let v_idxprom451: Int64 = Int64(truncatingIfNeeded: v_t6_6)
                                        let v_arrayidx452: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom451), 4)))
                                        let v_value662: Float = try load(v_arrayidx452, Float.self)
                                        let v_sub453: Float = v_value659 - v_value662
                                        let v_sub454: Int32 = v_t5_6 &- 1
                                        let v_idxprom455: Int64 = Int64(truncatingIfNeeded: v_sub454)
                                        let v_arrayidx456: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom455), 4)))
                                        try store(v_arrayidx456, Float(v_sub453))
                                        let v_sub457: Int32 = v_t5_6 &- 1
                                        let v_idxprom458: Int64 = Int64(truncatingIfNeeded: v_sub457)
                                        let v_arrayidx459: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom458), 4)))
                                        let v_value671: Float = try load(v_arrayidx459, Float.self)
                                        let v_idxprom460: Int64 = Int64(truncatingIfNeeded: v_t6_6)
                                        let v_arrayidx461: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom460), 4)))
                                        let v_value674: Float = try load(v_arrayidx461, Float.self)
                                        let v_add462: Float = v_value671 + v_value674
                                        let v_sub463: Int32 = v_t6_6 &- 1
                                        let v_idxprom464: Int64 = Int64(truncatingIfNeeded: v_sub463)
                                        let v_arrayidx465: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom464), 4)))
                                        try store(v_arrayidx465, Float(v_add462))
                                        let v_idxprom466: Int64 = Int64(truncatingIfNeeded: v_t5_6)
                                        let v_arrayidx467: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom466), 4)))
                                        let v_value682: Float = try load(v_arrayidx467, Float.self)
                                        let v_sub468: Int32 = v_t6_6 &- 1
                                        let v_idxprom469: Int64 = Int64(truncatingIfNeeded: v_sub468)
                                        let v_arrayidx470: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom469), 4)))
                                        let v_value686: Float = try load(v_arrayidx470, Float.self)
                                        let v_add471: Float = v_value682 + v_value686
                                        let v_idxprom472: Int64 = Int64(truncatingIfNeeded: v_t5_6)
                                        let v_arrayidx473: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom472), 4)))
                                        try store(v_arrayidx473, Float(v_add471))
                                        let v_idxprom474: Int64 = Int64(truncatingIfNeeded: v_t5_6)
                                        let v_arrayidx475: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom474), 4)))
                                        let v_value693: Float = try load(v_arrayidx475, Float.self)
                                        let v_sub476: Int32 = v_t6_6 &- 1
                                        let v_idxprom477: Int64 = Int64(truncatingIfNeeded: v_sub476)
                                        let v_arrayidx478: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom477), 4)))
                                        let v_value697: Float = try load(v_arrayidx478, Float.self)
                                        let v_sub479: Float = v_value693 - v_value697
                                        let v_idxprom480: Int64 = Int64(truncatingIfNeeded: v_t6_6)
                                        let v_arrayidx481: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom480), 4)))
                                        try store(v_arrayidx481, Float(v_sub479))
                                        v_add482 = v_t5_6 &+ v_ido
                                        v_add483 = v_t6_6 &+ v_ido
                                        v_inc485 = v_k_7 &+ 1
                                        (v_t5_6, v_t6_6, v_k_7) = (v_add482, v_add483, v_inc485)
                                        continue loop72
                                    } else {
                                        break loop72
                                    }
                                }
                                v_add488 = v_i_5 &+ 2
                                (v_t4_8, v_t3_7, v_i_5) = (v_add443, v_add442, v_add488)
                                continue loop70
                            } else {
                                break loop70
                            }
                        }
                        v_inc491 = v_j_7 &+ 1
                        (v_t2_9, v_t1_9, v_j_7) = (v_sub437, v_add436, v_inc491)
                        continue loop68
                    } else {
                        break loop68
                    }
                }
            } else {
                v_mul369 = v_ip &* v_mul1
                (v_t2_8, v_t1_8, v_j_6) = (v_mul369, 0, 1)
                loop60: while true {
                    let v_cmp371: Bool = v_j_6 < v_shr7
                    if v_cmp371 {
                        v_add374 = v_t1_8 &+ v_mul1
                        v_sub375 = v_t2_8 &- v_mul1
                        (v_t4_7, v_t3_6, v_k_6) = (v_sub375, v_add374, 0)
                        loop62: while true {
                            let v_cmp377: Bool = v_k_6 < v_l1
                            if v_cmp377 {
                                (v_t5_5, v_t6_5, v_i_4) = (v_t3_6, v_t4_7, 2)
                                loop63: while true {
                                    let v_cmp381: Bool = v_i_4 < v_ido
                                    if v_cmp381 {
                                        v_add384 = v_t5_5 &+ 2
                                        v_add385 = v_t6_5 &+ 2
                                        let v_sub386: Int32 = v_add384 &- 1
                                        let v_idxprom387: Int64 = Int64(truncatingIfNeeded: v_sub386)
                                        let v_arrayidx388: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom387), 4)))
                                        let v_value574: Float = try load(v_arrayidx388, Float.self)
                                        let v_idxprom389: Int64 = Int64(truncatingIfNeeded: v_add385)
                                        let v_arrayidx390: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom389), 4)))
                                        let v_value577: Float = try load(v_arrayidx390, Float.self)
                                        let v_sub391: Float = v_value574 - v_value577
                                        let v_sub392: Int32 = v_add384 &- 1
                                        let v_idxprom393: Int64 = Int64(truncatingIfNeeded: v_sub392)
                                        let v_arrayidx394: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom393), 4)))
                                        try store(v_arrayidx394, Float(v_sub391))
                                        let v_sub395: Int32 = v_add384 &- 1
                                        let v_idxprom396: Int64 = Int64(truncatingIfNeeded: v_sub395)
                                        let v_arrayidx397: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom396), 4)))
                                        let v_value586: Float = try load(v_arrayidx397, Float.self)
                                        let v_idxprom398: Int64 = Int64(truncatingIfNeeded: v_add385)
                                        let v_arrayidx399: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom398), 4)))
                                        let v_value589: Float = try load(v_arrayidx399, Float.self)
                                        let v_add400: Float = v_value586 + v_value589
                                        let v_sub401: Int32 = v_add385 &- 1
                                        let v_idxprom402: Int64 = Int64(truncatingIfNeeded: v_sub401)
                                        let v_arrayidx403: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom402), 4)))
                                        try store(v_arrayidx403, Float(v_add400))
                                        let v_idxprom404: Int64 = Int64(truncatingIfNeeded: v_add384)
                                        let v_arrayidx405: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom404), 4)))
                                        let v_value597: Float = try load(v_arrayidx405, Float.self)
                                        let v_sub406: Int32 = v_add385 &- 1
                                        let v_idxprom407: Int64 = Int64(truncatingIfNeeded: v_sub406)
                                        let v_arrayidx408: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom407), 4)))
                                        let v_value601: Float = try load(v_arrayidx408, Float.self)
                                        let v_add409: Float = v_value597 + v_value601
                                        let v_idxprom410: Int64 = Int64(truncatingIfNeeded: v_add384)
                                        let v_arrayidx411: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom410), 4)))
                                        try store(v_arrayidx411, Float(v_add409))
                                        let v_idxprom412: Int64 = Int64(truncatingIfNeeded: v_add384)
                                        let v_arrayidx413: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom412), 4)))
                                        let v_value608: Float = try load(v_arrayidx413, Float.self)
                                        let v_sub414: Int32 = v_add385 &- 1
                                        let v_idxprom415: Int64 = Int64(truncatingIfNeeded: v_sub414)
                                        let v_arrayidx416: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom415), 4)))
                                        let v_value612: Float = try load(v_arrayidx416, Float.self)
                                        let v_sub417: Float = v_value608 - v_value612
                                        let v_idxprom418: Int64 = Int64(truncatingIfNeeded: v_add385)
                                        let v_arrayidx419: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom418), 4)))
                                        try store(v_arrayidx419, Float(v_sub417))
                                        v_add421 = v_i_4 &+ 2
                                        (v_t5_5, v_t6_5, v_i_4) = (v_add384, v_add385, v_add421)
                                        continue loop63
                                    } else {
                                        break loop63
                                    }
                                }
                                v_add423 = v_t3_6 &+ v_ido
                                v_add424 = v_t4_7 &+ v_ido
                                v_inc426 = v_k_6 &+ 1
                                (v_t4_7, v_t3_6, v_k_6) = (v_add424, v_add423, v_inc426)
                                continue loop62
                            } else {
                                break loop62
                            }
                        }
                        v_inc429 = v_j_6 &+ 1
                        (v_t2_8, v_t1_8, v_j_6) = (v_sub375, v_add374, v_inc429)
                        continue loop60
                    } else {
                        break loop60
                    }
                }
            }
            let v_cmp493: Bool = v_ido == 1
            if v_cmp493 {
            } else {
                v_ik_3 = 0
                loop77: while true {
                    let v_cmp498: Bool = v_ik_3 < v_idl1
                    if v_cmp498 {
                        let v_idxprom501: Int64 = Int64(truncatingIfNeeded: v_ik_3)
                        let v_arrayidx502: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom501), 4)))
                        let v_value716: Float = try load(v_arrayidx502, Float.self)
                        let v_idxprom503: Int64 = Int64(truncatingIfNeeded: v_ik_3)
                        let v_arrayidx504: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom503), 4)))
                        try store(v_arrayidx504, Float(v_value716))
                        v_inc506 = v_ik_3 &+ 1
                        v_ik_3 = v_inc506
                        continue loop77
                    } else {
                        (v_t1_10, v_j_8) = (0, 1)
                        break loop77
                    }
                }
                loop79: while true {
                    let v_cmp509: Bool = v_j_8 < v_ip
                    if v_cmp509 {
                        v_add512 = v_t1_10 &+ v_mul1
                        (v_t2_10, v_k_8) = (v_add512, 0)
                        loop81: while true {
                            let v_cmp514: Bool = v_k_8 < v_l1
                            if v_cmp514 {
                                let v_idxprom517: Int64 = Int64(truncatingIfNeeded: v_t2_10)
                                let v_arrayidx518: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom517), 4)))
                                let v_value741: Float = try load(v_arrayidx518, Float.self)
                                let v_idxprom519: Int64 = Int64(truncatingIfNeeded: v_t2_10)
                                let v_arrayidx520: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom519), 4)))
                                try store(v_arrayidx520, Float(v_value741))
                                v_add521 = v_t2_10 &+ v_ido
                                v_inc523 = v_k_8 &+ 1
                                (v_t2_10, v_k_8) = (v_add521, v_inc523)
                                continue loop81
                            } else {
                                break loop81
                            }
                        }
                        v_inc526 = v_j_8 &+ 1
                        (v_t1_10, v_j_8) = (v_add512, v_inc526)
                        continue loop79
                    } else {
                        break loop79
                    }
                }
                let v_cmp528: Bool = v_shr > v_l1
                if v_cmp528 {
                    let v_sub591: Int32 = 0 &- v_ido
                    v_sub592 = v_sub591 &- 1
                    (v_t1_12, v_is_1, v_j_10) = (0, v_sub592, 1)
                    loop95: while true {
                        let v_cmp594: Bool = v_j_10 < v_ip
                        if v_cmp594 {
                            v_add597 = v_is_1 &+ v_ido
                            v_add598 = v_t1_12 &+ v_mul1
                            (v_t2_12, v_k_10) = (v_add598, 0)
                            loop97: while true {
                                let v_cmp600: Bool = v_k_10 < v_l1
                                if v_cmp600 {
                                    (v_t3_9, v_i_7, v_idij_1) = (v_t2_12, 2, v_add597)
                                    loop98: while true {
                                        let v_cmp604: Bool = v_i_7 < v_ido
                                        if v_cmp604 {
                                            v_add607 = v_idij_1 &+ 2
                                            v_add608 = v_t3_9 &+ 2
                                            let v_sub609: Int32 = v_add607 &- 1
                                            let v_idxprom610: Int64 = Int64(truncatingIfNeeded: v_sub609)
                                            let v_arrayidx611: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom610), 4)))
                                            let v_value866: Float = try load(v_arrayidx611, Float.self)
                                            let v_sub612: Int32 = v_add608 &- 1
                                            let v_idxprom613: Int64 = Int64(truncatingIfNeeded: v_sub612)
                                            let v_arrayidx614: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom613), 4)))
                                            let v_value870: Float = try load(v_arrayidx614, Float.self)
                                            let v_mul615: Float = v_value866 * v_value870
                                            let v_idxprom616: Int64 = Int64(truncatingIfNeeded: v_add607)
                                            let v_arrayidx617: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom616), 4)))
                                            let v_value874: Float = try load(v_arrayidx617, Float.self)
                                            let v_idxprom618: Int64 = Int64(truncatingIfNeeded: v_add608)
                                            let v_arrayidx619: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom618), 4)))
                                            let v_value877: Float = try load(v_arrayidx619, Float.self)
                                            let v_mul620: Float = v_value874 * v_value877
                                            let v_sub621: Float = v_mul615 - v_mul620
                                            let v_sub622: Int32 = v_add608 &- 1
                                            let v_idxprom623: Int64 = Int64(truncatingIfNeeded: v_sub622)
                                            let v_arrayidx624: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom623), 4)))
                                            try store(v_arrayidx624, Float(v_sub621))
                                            let v_sub625: Int32 = v_add607 &- 1
                                            let v_idxprom626: Int64 = Int64(truncatingIfNeeded: v_sub625)
                                            let v_arrayidx627: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom626), 4)))
                                            let v_value887: Float = try load(v_arrayidx627, Float.self)
                                            let v_idxprom628: Int64 = Int64(truncatingIfNeeded: v_add608)
                                            let v_arrayidx629: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom628), 4)))
                                            let v_value890: Float = try load(v_arrayidx629, Float.self)
                                            let v_mul630: Float = v_value887 * v_value890
                                            let v_idxprom631: Int64 = Int64(truncatingIfNeeded: v_add607)
                                            let v_arrayidx632: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom631), 4)))
                                            let v_value894: Float = try load(v_arrayidx632, Float.self)
                                            let v_sub633: Int32 = v_add608 &- 1
                                            let v_idxprom634: Int64 = Int64(truncatingIfNeeded: v_sub633)
                                            let v_arrayidx635: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom634), 4)))
                                            let v_value898: Float = try load(v_arrayidx635, Float.self)
                                            let v_mul636: Float = v_value894 * v_value898
                                            let v_add637: Float = v_mul630 + v_mul636
                                            let v_idxprom638: Int64 = Int64(truncatingIfNeeded: v_add608)
                                            let v_arrayidx639: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom638), 4)))
                                            try store(v_arrayidx639, Float(v_add637))
                                            v_add641 = v_i_7 &+ 2
                                            (v_t3_9, v_i_7, v_idij_1) = (v_add608, v_add641, v_add607)
                                            continue loop98
                                        } else {
                                            break loop98
                                        }
                                    }
                                    v_add643 = v_t2_12 &+ v_ido
                                    v_inc645 = v_k_10 &+ 1
                                    (v_t2_12, v_k_10) = (v_add643, v_inc645)
                                    continue loop97
                                } else {
                                    break loop97
                                }
                            }
                            v_inc648 = v_j_10 &+ 1
                            (v_t1_12, v_is_1, v_j_10) = (v_add598, v_add597, v_inc648)
                            continue loop95
                        } else {
                            break loop95
                        }
                    }
                } else {
                    let v_sub532: Int32 = 0 &- v_ido
                    v_sub533 = v_sub532 &- 1
                    (v_t1_11, v_is_0, v_j_9) = (0, v_sub533, 1)
                    loop86: while true {
                        let v_cmp535: Bool = v_j_9 < v_ip
                        if v_cmp535 {
                            v_add538 = v_is_0 &+ v_ido
                            v_add539 = v_t1_11 &+ v_mul1
                            (v_t2_11, v_i_6, v_idij_0) = (v_add539, 2, v_add538)
                            loop88: while true {
                                let v_cmp541: Bool = v_i_6 < v_ido
                                if v_cmp541 {
                                    v_add544 = v_t2_11 &+ 2
                                    v_add545 = v_idij_0 &+ 2
                                    (v_t3_8, v_k_9) = (v_add544, 0)
                                    loop90: while true {
                                        let v_cmp547: Bool = v_k_9 < v_l1
                                        if v_cmp547 {
                                            let v_sub550: Int32 = v_add545 &- 1
                                            let v_idxprom551: Int64 = Int64(truncatingIfNeeded: v_sub550)
                                            let v_arrayidx552: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom551), 4)))
                                            let v_value789: Float = try load(v_arrayidx552, Float.self)
                                            let v_sub553: Int32 = v_t3_8 &- 1
                                            let v_idxprom554: Int64 = Int64(truncatingIfNeeded: v_sub553)
                                            let v_arrayidx555: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom554), 4)))
                                            let v_value793: Float = try load(v_arrayidx555, Float.self)
                                            let v_mul556: Float = v_value789 * v_value793
                                            let v_idxprom557: Int64 = Int64(truncatingIfNeeded: v_add545)
                                            let v_arrayidx558: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom557), 4)))
                                            let v_value797: Float = try load(v_arrayidx558, Float.self)
                                            let v_idxprom559: Int64 = Int64(truncatingIfNeeded: v_t3_8)
                                            let v_arrayidx560: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom559), 4)))
                                            let v_value800: Float = try load(v_arrayidx560, Float.self)
                                            let v_mul561: Float = v_value797 * v_value800
                                            let v_sub562: Float = v_mul556 - v_mul561
                                            let v_sub563: Int32 = v_t3_8 &- 1
                                            let v_idxprom564: Int64 = Int64(truncatingIfNeeded: v_sub563)
                                            let v_arrayidx565: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom564), 4)))
                                            try store(v_arrayidx565, Float(v_sub562))
                                            let v_sub566: Int32 = v_add545 &- 1
                                            let v_idxprom567: Int64 = Int64(truncatingIfNeeded: v_sub566)
                                            let v_arrayidx568: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom567), 4)))
                                            let v_value810: Float = try load(v_arrayidx568, Float.self)
                                            let v_idxprom569: Int64 = Int64(truncatingIfNeeded: v_t3_8)
                                            let v_arrayidx570: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom569), 4)))
                                            let v_value813: Float = try load(v_arrayidx570, Float.self)
                                            let v_mul571: Float = v_value810 * v_value813
                                            let v_idxprom572: Int64 = Int64(truncatingIfNeeded: v_add545)
                                            let v_arrayidx573: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom572), 4)))
                                            let v_value817: Float = try load(v_arrayidx573, Float.self)
                                            let v_sub574: Int32 = v_t3_8 &- 1
                                            let v_idxprom575: Int64 = Int64(truncatingIfNeeded: v_sub574)
                                            let v_arrayidx576: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom575), 4)))
                                            let v_value821: Float = try load(v_arrayidx576, Float.self)
                                            let v_mul577: Float = v_value817 * v_value821
                                            let v_add578: Float = v_mul571 + v_mul577
                                            let v_idxprom579: Int64 = Int64(truncatingIfNeeded: v_t3_8)
                                            let v_arrayidx580: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom579), 4)))
                                            try store(v_arrayidx580, Float(v_add578))
                                            v_add581 = v_t3_8 &+ v_ido
                                            v_inc583 = v_k_9 &+ 1
                                            (v_t3_8, v_k_9) = (v_add581, v_inc583)
                                            continue loop90
                                        } else {
                                            break loop90
                                        }
                                    }
                                    v_add586 = v_i_6 &+ 2
                                    (v_t2_11, v_i_6, v_idij_0) = (v_add544, v_add586, v_add545)
                                    continue loop88
                                } else {
                                    break loop88
                                }
                            }
                            v_inc589 = v_j_9 &+ 1
                            (v_t1_11, v_is_0, v_j_9) = (v_add539, v_add538, v_inc589)
                            continue loop86
                        } else {
                            break loop86
                        }
                    }
                }
            }
        }
        return
    }

    func port_dradf2(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int64, _ v_ch: Int64, _ v_wa1: Int64) throws -> Void {
        var v_add113: Int32 = 0
        var v_add114: Int32 = 0
        var v_add115: Int32 = 0
        var v_add15: Int32 = 0
        var v_add16: Int32 = 0
        var v_add26: Int32 = 0
        var v_add27: Int32 = 0
        var v_add31: Int32 = 0
        var v_add33: Int32 = 0
        var v_add34: Int32 = 0
        var v_add88: Int32 = 0
        var v_add90: Int32 = 0
        var v_add91: Int32 = 0
        var v_add99: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc117: Int32 = 0
        var v_inc93: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_mul: Int32 = 0
        var v_shl: Int32 = 0
        var v_sub32: Int32 = 0
        var v_sub98: Int32 = 0
        var v_t1_0: Int32 = 0
        var v_t1_1: Int32 = 0
        var v_t1_2: Int32 = 0
        var v_t2_0: Int32 = 0
        var v_t2_1: Int32 = 0
        var v_t2_2: Int32 = 0
        var v_t3_0: Int32 = 0
        var v_t3_1: Int32 = 0
        var v_t4_0: Int32 = 0
        var v_t5_0: Int32 = 0
        var v_t6_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_mul = v_l1 &* v_ido
                v_shl = v_ido << 1
                (v_k_0, v_t1_0, v_t2_0) = (0, 0, v_mul)
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_k_0 < v_l1
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // for.body
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_t1_0)
                let v_arrayidx: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value22: Float = try load(v_arrayidx, Float.self)
                let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                let v_arrayidx2: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom1), 4)))
                let v_value25: Float = try load(v_arrayidx2, Float.self)
                let v_add: Float = v_value22 + v_value25
                let v_shl3: Int32 = v_t1_0 << 1
                let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_shl3)
                let v_arrayidx5: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom4), 4)))
                try store(v_arrayidx5, Float(v_add))
                let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_t1_0)
                let v_arrayidx7: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                let v_value33: Float = try load(v_arrayidx7, Float.self)
                let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                let v_arrayidx9: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom8), 4)))
                let v_value36: Float = try load(v_arrayidx9, Float.self)
                let v_sub: Float = v_value33 - v_value36
                let v_shl10: Int32 = v_t1_0 << 1
                let v_add11: Int32 = v_shl10 &+ v_shl
                let v_sub12: Int32 = v_add11 &- 1
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_sub12)
                let v_arrayidx14: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                try store(v_arrayidx14, Float(v_sub))
                v_add15 = v_t1_0 &+ v_ido
                v_add16 = v_t2_0 &+ v_ido
                v_inc = v_k_0 &+ 1
                (v_k_0, v_t1_0, v_t2_0) = (v_inc, v_add15, v_add16)
                block = 1
                continue
            case 3: // for.end
                let v_cmp17: Bool = v_ido < 2
                if v_cmp17 {
                    block = 14
                    continue
                }
                block = 4
                continue
            case 4: // if.end
                let v_cmp18: Bool = v_ido == 2
                if v_cmp18 {
                    block = 11
                    continue
                }
                (v_k_1, v_t1_1, v_t2_1) = (0, 0, v_mul)
                block = 5
                continue
            case 5: // for.cond21
                let v_cmp22: Bool = v_k_1 < v_l1
                if v_cmp22 {
                    block = 6
                    continue
                }
                block = 10
                continue
            case 6: // for.body23
                let v_shl24: Int32 = v_t1_1 << 1
                let v_shl25: Int32 = v_ido << 1
                v_add26 = v_shl24 &+ v_shl25
                v_add27 = v_t1_1 &+ v_t1_1
                (v_i_0, v_t3_0, v_t4_0, v_t5_0, v_t6_0) = (2, v_t2_1, v_add26, v_t1_1, v_add27)
                block = 7
                continue
            case 7: // for.cond28
                let v_cmp29: Bool = v_i_0 < v_ido
                if v_cmp29 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // for.body30
                v_add31 = v_t3_0 &+ 2
                v_sub32 = v_t4_0 &- 2
                v_add33 = v_t5_0 &+ 2
                v_add34 = v_t6_0 &+ 2
                let v_sub35: Int32 = v_i_0 &- 2
                let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_sub35)
                let v_arrayidx37: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom36), 4)))
                let v_value86: Float = try load(v_arrayidx37, Float.self)
                let v_sub38: Int32 = v_add31 &- 1
                let v_idxprom39: Int64 = Int64(truncatingIfNeeded: v_sub38)
                let v_arrayidx40: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom39), 4)))
                let v_value90: Float = try load(v_arrayidx40, Float.self)
                let v_mul41: Float = v_value86 * v_value90
                let v_sub42: Int32 = v_i_0 &- 1
                let v_idxprom43: Int64 = Int64(truncatingIfNeeded: v_sub42)
                let v_arrayidx44: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom43), 4)))
                let v_value95: Float = try load(v_arrayidx44, Float.self)
                let v_idxprom45: Int64 = Int64(truncatingIfNeeded: v_add31)
                let v_arrayidx46: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom45), 4)))
                let v_value98: Float = try load(v_arrayidx46, Float.self)
                let v_mul47: Float = v_value95 * v_value98
                let v_add48: Float = v_mul41 + v_mul47
                let v_sub49: Int32 = v_i_0 &- 2
                let v_idxprom50: Int64 = Int64(truncatingIfNeeded: v_sub49)
                let v_arrayidx51: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom50), 4)))
                let v_value104: Float = try load(v_arrayidx51, Float.self)
                let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_add31)
                let v_arrayidx53: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom52), 4)))
                let v_value107: Float = try load(v_arrayidx53, Float.self)
                let v_mul54: Float = v_value104 * v_value107
                let v_sub55: Int32 = v_i_0 &- 1
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_sub55)
                let v_arrayidx57: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom56), 4)))
                let v_value112: Float = try load(v_arrayidx57, Float.self)
                let v_sub58: Int32 = v_add31 &- 1
                let v_idxprom59: Int64 = Int64(truncatingIfNeeded: v_sub58)
                let v_arrayidx60: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom59), 4)))
                let v_value116: Float = try load(v_arrayidx60, Float.self)
                let v_mul61: Float = v_value112 * v_value116
                let v_sub62: Float = v_mul54 - v_mul61
                let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_add33)
                let v_arrayidx64: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom63), 4)))
                let v_value121: Float = try load(v_arrayidx64, Float.self)
                let v_add65: Float = v_value121 + v_sub62
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_add34)
                let v_arrayidx67: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                try store(v_arrayidx67, Float(v_add65))
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_add33)
                let v_arrayidx69: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom68), 4)))
                let v_value128: Float = try load(v_arrayidx69, Float.self)
                let v_sub70: Float = v_sub62 - v_value128
                let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_sub32)
                let v_arrayidx72: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom71), 4)))
                try store(v_arrayidx72, Float(v_sub70))
                let v_sub73: Int32 = v_add33 &- 1
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_sub73)
                let v_arrayidx75: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                let v_value136: Float = try load(v_arrayidx75, Float.self)
                let v_add76: Float = v_value136 + v_add48
                let v_sub77: Int32 = v_add34 &- 1
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_sub77)
                let v_arrayidx79: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom78), 4)))
                try store(v_arrayidx79, Float(v_add76))
                let v_sub80: Int32 = v_add33 &- 1
                let v_idxprom81: Int64 = Int64(truncatingIfNeeded: v_sub80)
                let v_arrayidx82: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom81), 4)))
                let v_value145: Float = try load(v_arrayidx82, Float.self)
                let v_sub83: Float = v_value145 - v_add48
                let v_sub84: Int32 = v_sub32 &- 1
                let v_idxprom85: Int64 = Int64(truncatingIfNeeded: v_sub84)
                let v_arrayidx86: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom85), 4)))
                try store(v_arrayidx86, Float(v_sub83))
                v_add88 = v_i_0 &+ 2
                (v_i_0, v_t3_0, v_t4_0, v_t5_0, v_t6_0) = (v_add88, v_add31, v_sub32, v_add33, v_add34)
                block = 7
                continue
            case 9: // for.end89
                v_add90 = v_t1_1 &+ v_ido
                v_add91 = v_t2_1 &+ v_ido
                v_inc93 = v_k_1 &+ 1
                (v_k_1, v_t1_1, v_t2_1) = (v_inc93, v_add90, v_add91)
                block = 5
                continue
            case 10: // for.end94
                let v_rem: Int32 = try signedDivision(v_ido, 2, remainder: true)
                let v_cmp95: Bool = v_rem == 1
                if v_cmp95 {
                    block = 14
                    continue
                }
                block = 11
                continue
            case 11: // L105
                v_sub98 = v_ido &- 1
                v_add99 = v_sub98 &+ v_mul
                (v_k_2, v_t1_2, v_t2_2, v_t3_1) = (0, v_ido, v_add99, v_sub98)
                block = 12
                continue
            case 12: // for.cond100
                let v_cmp101: Bool = v_k_2 < v_l1
                if v_cmp101 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // for.body102
                let v_idxprom103: Int64 = Int64(truncatingIfNeeded: v_t2_2)
                let v_arrayidx104: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom103), 4)))
                let v_value173: Float = try load(v_arrayidx104, Float.self)
                let v_fneg: Float = -(v_value173)
                let v_idxprom105: Int64 = Int64(truncatingIfNeeded: v_t1_2)
                let v_arrayidx106: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom105), 4)))
                try store(v_arrayidx106, Float(v_fneg))
                let v_idxprom107: Int64 = Int64(truncatingIfNeeded: v_t3_1)
                let v_arrayidx108: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom107), 4)))
                let v_value180: Float = try load(v_arrayidx108, Float.self)
                let v_sub109: Int32 = v_t1_2 &- 1
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_sub109)
                let v_arrayidx111: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                try store(v_arrayidx111, Float(v_value180))
                let v_shl112: Int32 = v_ido << 1
                v_add113 = v_t1_2 &+ v_shl112
                v_add114 = v_t2_2 &+ v_ido
                v_add115 = v_t3_1 &+ v_ido
                v_inc117 = v_k_2 &+ 1
                (v_k_2, v_t1_2, v_t2_2, v_t3_1) = (v_inc117, v_add113, v_add114, v_add115)
                block = 12
                continue
            case 14: // for.end118
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_dradf4(_ v_ido: Int32, _ v_l1: Int32, _ v_cc: Int64, _ v_ch: Int64, _ v_wa1: Int64, _ v_wa2: Int64, _ v_wa3: Int64) throws -> Void {
        var v_add: Int32 = 0
        var v_add194: Int32 = 0
        var v_add196: Int32 = 0
        var v_add205: Int32 = 0
        var v_add251: Int32 = 0
        var v_add252: Int32 = 0
        var v_add253: Int32 = 0
        var v_add254: Int32 = 0
        var v_add36: Int32 = 0
        var v_add37: Int32 = 0
        var v_add38: Int32 = 0
        var v_add39: Int32 = 0
        var v_add49: Int32 = 0
        var v_add53: Int32 = 0
        var v_add54: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc198: Int32 = 0
        var v_inc256: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_mul: Int32 = 0
        var v_shl: Int32 = 0
        var v_shl206: Int32 = 0
        var v_shl207: Int32 = 0
        var v_shl47: Int32 = 0
        var v_shl48: Int32 = 0
        var v_sub203: Int32 = 0
        var v_sub55: Int32 = 0
        var v_t1_0: Int32 = 0
        var v_t1_1: Int32 = 0
        var v_t1_2: Int32 = 0
        var v_t2_0: Int32 = 0
        var v_t2_1: Int32 = 0
        var v_t2_2: Int32 = 0
        var v_t3_0: Int32 = 0
        var v_t4_0: Int32 = 0
        var v_t4_1: Int32 = 0
        var v_t4_2: Int32 = 0
        var v_t5_0: Int32 = 0
        var v_t6_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_mul = v_l1 &* v_ido
                v_shl = v_mul << 1
                let v_shl1: Int32 = v_mul << 1
                v_add = v_mul &+ v_shl1
                (v_t4_0, v_t3_0, v_t2_0, v_t1_0, v_k_0) = (v_shl, 0, v_add, v_mul, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_k_0 < v_l1
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // for.body
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_t1_0)
                let v_arrayidx: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value30: Float = try load(v_arrayidx, Float.self)
                let v_idxprom2: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                let v_arrayidx3: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom2), 4)))
                let v_value33: Float = try load(v_arrayidx3, Float.self)
                let v_add4: Float = v_value30 + v_value33
                let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_t3_0)
                let v_arrayidx6: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom5), 4)))
                let v_value37: Float = try load(v_arrayidx6, Float.self)
                let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_t4_0)
                let v_arrayidx8: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom7), 4)))
                let v_value40: Float = try load(v_arrayidx8, Float.self)
                let v_add9: Float = v_value37 + v_value40
                let v_add10: Float = v_add4 + v_add9
                let v_shl11: Int32 = v_t3_0 << 2
                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_shl11)
                let v_arrayidx13: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom12), 4)))
                try store(v_arrayidx13, Float(v_add10))
                let v_sub: Float = v_add9 - v_add4
                let v_shl14: Int32 = v_ido << 2
                let v_add15: Int32 = v_shl14 &+ v_shl11
                let v_sub16: Int32 = v_add15 &- 1
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_sub16)
                let v_arrayidx18: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                try store(v_arrayidx18, Float(v_sub))
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_t3_0)
                let v_arrayidx20: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom19), 4)))
                let v_value56: Float = try load(v_arrayidx20, Float.self)
                let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_t4_0)
                let v_arrayidx22: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom21), 4)))
                let v_value59: Float = try load(v_arrayidx22, Float.self)
                let v_sub23: Float = v_value56 - v_value59
                let v_shl24: Int32 = v_ido << 1
                let v_add25: Int32 = v_shl11 &+ v_shl24
                let v_sub26: Int32 = v_add25 &- 1
                let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_sub26)
                let v_arrayidx28: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom27), 4)))
                try store(v_arrayidx28, Float(v_sub23))
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                let v_arrayidx30: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                let v_value69: Float = try load(v_arrayidx30, Float.self)
                let v_idxprom31: Int64 = Int64(truncatingIfNeeded: v_t1_0)
                let v_arrayidx32: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom31), 4)))
                let v_value72: Float = try load(v_arrayidx32, Float.self)
                let v_sub33: Float = v_value69 - v_value72
                let v_idxprom34: Int64 = Int64(truncatingIfNeeded: v_add25)
                let v_arrayidx35: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom34), 4)))
                try store(v_arrayidx35, Float(v_sub33))
                v_add36 = v_t1_0 &+ v_ido
                v_add37 = v_t2_0 &+ v_ido
                v_add38 = v_t3_0 &+ v_ido
                v_add39 = v_t4_0 &+ v_ido
                v_inc = v_k_0 &+ 1
                (v_t4_0, v_t3_0, v_t2_0, v_t1_0, v_k_0) = (v_add39, v_add38, v_add37, v_add36, v_inc)
                block = 1
                continue
            case 3: // for.end
                let v_cmp40: Bool = v_ido < 2
                if v_cmp40 {
                    block = 14
                    continue
                }
                block = 4
                continue
            case 4: // if.end
                let v_cmp41: Bool = v_ido == 2
                if v_cmp41 {
                    block = 11
                    continue
                }
                (v_t1_1, v_k_1) = (0, 0)
                block = 5
                continue
            case 5: // for.cond44
                let v_cmp45: Bool = v_k_1 < v_l1
                if v_cmp45 {
                    block = 6
                    continue
                }
                block = 10
                continue
            case 6: // for.body46
                v_shl47 = v_t1_1 << 2
                v_shl48 = v_ido << 1
                v_add49 = v_shl48 &+ v_shl47
                (v_t5_0, v_t4_1, v_t2_1, v_i_0) = (v_add49, v_shl47, v_t1_1, 2)
                block = 7
                continue
            case 7: // for.cond50
                let v_cmp51: Bool = v_i_0 < v_ido
                if v_cmp51 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // for.body52
                v_add53 = v_t2_1 &+ 2
                v_add54 = v_t4_1 &+ 2
                v_sub55 = v_t5_0 &- 2
                let v_add56: Int32 = v_add53 &+ v_mul
                let v_sub57: Int32 = v_i_0 &- 2
                let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_sub57)
                let v_arrayidx59: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom58), 4)))
                let v_value115: Float = try load(v_arrayidx59, Float.self)
                let v_sub60: Int32 = v_add56 &- 1
                let v_idxprom61: Int64 = Int64(truncatingIfNeeded: v_sub60)
                let v_arrayidx62: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom61), 4)))
                let v_value119: Float = try load(v_arrayidx62, Float.self)
                let v_mul63: Float = v_value115 * v_value119
                let v_sub64: Int32 = v_i_0 &- 1
                let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_sub64)
                let v_arrayidx66: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                let v_value124: Float = try load(v_arrayidx66, Float.self)
                let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_add56)
                let v_arrayidx68: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom67), 4)))
                let v_value127: Float = try load(v_arrayidx68, Float.self)
                let v_mul69: Float = v_value124 * v_value127
                let v_add70: Float = v_mul63 + v_mul69
                let v_sub71: Int32 = v_i_0 &- 2
                let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_sub71)
                let v_arrayidx73: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom72), 4)))
                let v_value133: Float = try load(v_arrayidx73, Float.self)
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_add56)
                let v_arrayidx75: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                let v_value136: Float = try load(v_arrayidx75, Float.self)
                let v_mul76: Float = v_value133 * v_value136
                let v_sub77: Int32 = v_i_0 &- 1
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_sub77)
                let v_arrayidx79: Int64 = try displaced(v_wa1, addOffset(0, scaled(Int64(v_idxprom78), 4)))
                let v_value141: Float = try load(v_arrayidx79, Float.self)
                let v_sub80: Int32 = v_add56 &- 1
                let v_idxprom81: Int64 = Int64(truncatingIfNeeded: v_sub80)
                let v_arrayidx82: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom81), 4)))
                let v_value145: Float = try load(v_arrayidx82, Float.self)
                let v_mul83: Float = v_value141 * v_value145
                let v_sub84: Float = v_mul76 - v_mul83
                let v_add85: Int32 = v_add56 &+ v_mul
                let v_sub86: Int32 = v_i_0 &- 2
                let v_idxprom87: Int64 = Int64(truncatingIfNeeded: v_sub86)
                let v_arrayidx88: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom87), 4)))
                let v_value152: Float = try load(v_arrayidx88, Float.self)
                let v_sub89: Int32 = v_add85 &- 1
                let v_idxprom90: Int64 = Int64(truncatingIfNeeded: v_sub89)
                let v_arrayidx91: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom90), 4)))
                let v_value156: Float = try load(v_arrayidx91, Float.self)
                let v_mul92: Float = v_value152 * v_value156
                let v_sub93: Int32 = v_i_0 &- 1
                let v_idxprom94: Int64 = Int64(truncatingIfNeeded: v_sub93)
                let v_arrayidx95: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom94), 4)))
                let v_value161: Float = try load(v_arrayidx95, Float.self)
                let v_idxprom96: Int64 = Int64(truncatingIfNeeded: v_add85)
                let v_arrayidx97: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom96), 4)))
                let v_value164: Float = try load(v_arrayidx97, Float.self)
                let v_mul98: Float = v_value161 * v_value164
                let v_add99: Float = v_mul92 + v_mul98
                let v_sub100: Int32 = v_i_0 &- 2
                let v_idxprom101: Int64 = Int64(truncatingIfNeeded: v_sub100)
                let v_arrayidx102: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom101), 4)))
                let v_value170: Float = try load(v_arrayidx102, Float.self)
                let v_idxprom103: Int64 = Int64(truncatingIfNeeded: v_add85)
                let v_arrayidx104: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom103), 4)))
                let v_value173: Float = try load(v_arrayidx104, Float.self)
                let v_mul105: Float = v_value170 * v_value173
                let v_sub106: Int32 = v_i_0 &- 1
                let v_idxprom107: Int64 = Int64(truncatingIfNeeded: v_sub106)
                let v_arrayidx108: Int64 = try displaced(v_wa2, addOffset(0, scaled(Int64(v_idxprom107), 4)))
                let v_value178: Float = try load(v_arrayidx108, Float.self)
                let v_sub109: Int32 = v_add85 &- 1
                let v_idxprom110: Int64 = Int64(truncatingIfNeeded: v_sub109)
                let v_arrayidx111: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom110), 4)))
                let v_value182: Float = try load(v_arrayidx111, Float.self)
                let v_mul112: Float = v_value178 * v_value182
                let v_sub113: Float = v_mul105 - v_mul112
                let v_add114: Int32 = v_add85 &+ v_mul
                let v_sub115: Int32 = v_i_0 &- 2
                let v_idxprom116: Int64 = Int64(truncatingIfNeeded: v_sub115)
                let v_arrayidx117: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom116), 4)))
                let v_value189: Float = try load(v_arrayidx117, Float.self)
                let v_sub118: Int32 = v_add114 &- 1
                let v_idxprom119: Int64 = Int64(truncatingIfNeeded: v_sub118)
                let v_arrayidx120: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom119), 4)))
                let v_value193: Float = try load(v_arrayidx120, Float.self)
                let v_mul121: Float = v_value189 * v_value193
                let v_sub122: Int32 = v_i_0 &- 1
                let v_idxprom123: Int64 = Int64(truncatingIfNeeded: v_sub122)
                let v_arrayidx124: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom123), 4)))
                let v_value198: Float = try load(v_arrayidx124, Float.self)
                let v_idxprom125: Int64 = Int64(truncatingIfNeeded: v_add114)
                let v_arrayidx126: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom125), 4)))
                let v_value201: Float = try load(v_arrayidx126, Float.self)
                let v_mul127: Float = v_value198 * v_value201
                let v_add128: Float = v_mul121 + v_mul127
                let v_sub129: Int32 = v_i_0 &- 2
                let v_idxprom130: Int64 = Int64(truncatingIfNeeded: v_sub129)
                let v_arrayidx131: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom130), 4)))
                let v_value207: Float = try load(v_arrayidx131, Float.self)
                let v_idxprom132: Int64 = Int64(truncatingIfNeeded: v_add114)
                let v_arrayidx133: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom132), 4)))
                let v_value210: Float = try load(v_arrayidx133, Float.self)
                let v_mul134: Float = v_value207 * v_value210
                let v_sub135: Int32 = v_i_0 &- 1
                let v_idxprom136: Int64 = Int64(truncatingIfNeeded: v_sub135)
                let v_arrayidx137: Int64 = try displaced(v_wa3, addOffset(0, scaled(Int64(v_idxprom136), 4)))
                let v_value215: Float = try load(v_arrayidx137, Float.self)
                let v_sub138: Int32 = v_add114 &- 1
                let v_idxprom139: Int64 = Int64(truncatingIfNeeded: v_sub138)
                let v_arrayidx140: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom139), 4)))
                let v_value219: Float = try load(v_arrayidx140, Float.self)
                let v_mul141: Float = v_value215 * v_value219
                let v_sub142: Float = v_mul134 - v_mul141
                let v_add143: Float = v_add70 + v_add128
                let v_sub144: Float = v_add128 - v_add70
                let v_add145: Float = v_sub84 + v_sub142
                let v_sub146: Float = v_sub84 - v_sub142
                let v_idxprom147: Int64 = Int64(truncatingIfNeeded: v_add53)
                let v_arrayidx148: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom147), 4)))
                let v_value228: Float = try load(v_arrayidx148, Float.self)
                let v_add149: Float = v_value228 + v_sub113
                let v_idxprom150: Int64 = Int64(truncatingIfNeeded: v_add53)
                let v_arrayidx151: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom150), 4)))
                let v_value232: Float = try load(v_arrayidx151, Float.self)
                let v_sub152: Float = v_value232 - v_sub113
                let v_sub153: Int32 = v_add53 &- 1
                let v_idxprom154: Int64 = Int64(truncatingIfNeeded: v_sub153)
                let v_arrayidx155: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom154), 4)))
                let v_value237: Float = try load(v_arrayidx155, Float.self)
                let v_add156: Float = v_value237 + v_add99
                let v_sub157: Int32 = v_add53 &- 1
                let v_idxprom158: Int64 = Int64(truncatingIfNeeded: v_sub157)
                let v_arrayidx159: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom158), 4)))
                let v_value242: Float = try load(v_arrayidx159, Float.self)
                let v_sub160: Float = v_value242 - v_add99
                let v_add161: Float = v_add143 + v_add156
                let v_sub162: Int32 = v_add54 &- 1
                let v_idxprom163: Int64 = Int64(truncatingIfNeeded: v_sub162)
                let v_arrayidx164: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom163), 4)))
                try store(v_arrayidx164, Float(v_add161))
                let v_add165: Float = v_add145 + v_add149
                let v_idxprom166: Int64 = Int64(truncatingIfNeeded: v_add54)
                let v_arrayidx167: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom166), 4)))
                try store(v_arrayidx167, Float(v_add165))
                let v_sub168: Float = v_sub160 - v_sub146
                let v_sub169: Int32 = v_sub55 &- 1
                let v_idxprom170: Int64 = Int64(truncatingIfNeeded: v_sub169)
                let v_arrayidx171: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom170), 4)))
                try store(v_arrayidx171, Float(v_sub168))
                let v_sub172: Float = v_sub144 - v_sub152
                let v_idxprom173: Int64 = Int64(truncatingIfNeeded: v_sub55)
                let v_arrayidx174: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom173), 4)))
                try store(v_arrayidx174, Float(v_sub172))
                let v_add175: Float = v_sub146 + v_sub160
                let v_add176: Int32 = v_add54 &+ v_shl48
                let v_sub177: Int32 = v_add176 &- 1
                let v_idxprom178: Int64 = Int64(truncatingIfNeeded: v_sub177)
                let v_arrayidx179: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom178), 4)))
                try store(v_arrayidx179, Float(v_add175))
                let v_add180: Float = v_sub144 + v_sub152
                let v_add181: Int32 = v_add54 &+ v_shl48
                let v_idxprom182: Int64 = Int64(truncatingIfNeeded: v_add181)
                let v_arrayidx183: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom182), 4)))
                try store(v_arrayidx183, Float(v_add180))
                let v_sub184: Float = v_add156 - v_add143
                let v_add185: Int32 = v_sub55 &+ v_shl48
                let v_sub186: Int32 = v_add185 &- 1
                let v_idxprom187: Int64 = Int64(truncatingIfNeeded: v_sub186)
                let v_arrayidx188: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom187), 4)))
                try store(v_arrayidx188, Float(v_sub184))
                let v_sub189: Float = v_add145 - v_add149
                let v_add190: Int32 = v_sub55 &+ v_shl48
                let v_idxprom191: Int64 = Int64(truncatingIfNeeded: v_add190)
                let v_arrayidx192: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom191), 4)))
                try store(v_arrayidx192, Float(v_sub189))
                v_add194 = v_i_0 &+ 2
                (v_t5_0, v_t4_1, v_t2_1, v_i_0) = (v_sub55, v_add54, v_add53, v_add194)
                block = 7
                continue
            case 9: // for.end195
                v_add196 = v_t1_1 &+ v_ido
                v_inc198 = v_k_1 &+ 1
                (v_t1_1, v_k_1) = (v_add196, v_inc198)
                block = 5
                continue
            case 10: // for.end199
                let v_and: Int32 = v_ido & 1
                let v_tobool: Bool = v_and != 0
                if v_tobool {
                    block = 14
                    continue
                }
                block = 11
                continue
            case 11: // L105
                let v_add202: Int32 = v_mul &+ v_ido
                v_sub203 = v_add202 &- 1
                let v_shl204: Int32 = v_mul << 1
                v_add205 = v_sub203 &+ v_shl204
                v_shl206 = v_ido << 2
                v_shl207 = v_ido << 1
                (v_t6_0, v_t4_2, v_t2_2, v_t1_2, v_k_2) = (v_ido, v_ido, v_add205, v_sub203, 0)
                block = 12
                continue
            case 12: // for.cond208
                let v_cmp209: Bool = v_k_2 < v_l1
                if v_cmp209 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // for.body210
                let v_value310: Float = try load((tableBase + 25888), Float.self)
                let v_fneg: Float = -(v_value310)
                let v_idxprom211: Int64 = Int64(truncatingIfNeeded: v_t1_2)
                let v_arrayidx212: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom211), 4)))
                let v_value314: Float = try load(v_arrayidx212, Float.self)
                let v_idxprom213: Int64 = Int64(truncatingIfNeeded: v_t2_2)
                let v_arrayidx214: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom213), 4)))
                let v_value317: Float = try load(v_arrayidx214, Float.self)
                let v_add215: Float = v_value314 + v_value317
                let v_mul216: Float = v_fneg * v_add215
                let v_value320: Float = try load((tableBase + 25888), Float.self)
                let v_idxprom217: Int64 = Int64(truncatingIfNeeded: v_t1_2)
                let v_arrayidx218: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom217), 4)))
                let v_value323: Float = try load(v_arrayidx218, Float.self)
                let v_idxprom219: Int64 = Int64(truncatingIfNeeded: v_t2_2)
                let v_arrayidx220: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom219), 4)))
                let v_value326: Float = try load(v_arrayidx220, Float.self)
                let v_sub221: Float = v_value323 - v_value326
                let v_mul222: Float = v_value320 * v_sub221
                let v_sub223: Int32 = v_t6_0 &- 1
                let v_idxprom224: Int64 = Int64(truncatingIfNeeded: v_sub223)
                let v_arrayidx225: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom224), 4)))
                let v_value332: Float = try load(v_arrayidx225, Float.self)
                let v_add226: Float = v_mul222 + v_value332
                let v_sub227: Int32 = v_t4_2 &- 1
                let v_idxprom228: Int64 = Int64(truncatingIfNeeded: v_sub227)
                let v_arrayidx229: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom228), 4)))
                try store(v_arrayidx229, Float(v_add226))
                let v_sub230: Int32 = v_t6_0 &- 1
                let v_idxprom231: Int64 = Int64(truncatingIfNeeded: v_sub230)
                let v_arrayidx232: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom231), 4)))
                let v_value341: Float = try load(v_arrayidx232, Float.self)
                let v_sub233: Float = v_value341 - v_mul222
                let v_add234: Int32 = v_t4_2 &+ v_shl207
                let v_sub235: Int32 = v_add234 &- 1
                let v_idxprom236: Int64 = Int64(truncatingIfNeeded: v_sub235)
                let v_arrayidx237: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom236), 4)))
                try store(v_arrayidx237, Float(v_sub233))
                let v_add238: Int32 = v_t1_2 &+ v_mul
                let v_idxprom239: Int64 = Int64(truncatingIfNeeded: v_add238)
                let v_arrayidx240: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom239), 4)))
                let v_value351: Float = try load(v_arrayidx240, Float.self)
                let v_sub241: Float = v_mul216 - v_value351
                let v_idxprom242: Int64 = Int64(truncatingIfNeeded: v_t4_2)
                let v_arrayidx243: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom242), 4)))
                try store(v_arrayidx243, Float(v_sub241))
                let v_add244: Int32 = v_t1_2 &+ v_mul
                let v_idxprom245: Int64 = Int64(truncatingIfNeeded: v_add244)
                let v_arrayidx246: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom245), 4)))
                let v_value359: Float = try load(v_arrayidx246, Float.self)
                let v_add247: Float = v_mul216 + v_value359
                let v_add248: Int32 = v_t4_2 &+ v_shl207
                let v_idxprom249: Int64 = Int64(truncatingIfNeeded: v_add248)
                let v_arrayidx250: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom249), 4)))
                try store(v_arrayidx250, Float(v_add247))
                v_add251 = v_t1_2 &+ v_ido
                v_add252 = v_t2_2 &+ v_ido
                v_add253 = v_t4_2 &+ v_shl206
                v_add254 = v_t6_0 &+ v_ido
                v_inc256 = v_k_2 &+ 1
                (v_t6_0, v_t4_2, v_t2_2, v_t1_2, v_k_2) = (v_add254, v_add253, v_add252, v_add251, v_inc256)
                block = 12
                continue
            case 14: // for.end257
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_dradfg(_ v_ido: Int32, _ v_ip: Int32, _ v_l1: Int32, _ v_idl1: Int32, _ v_cc: Int64, _ v_c1: Int64, _ v_c2: Int64, _ v_ch: Int64, _ v_ch2: Int64, _ v_wa: Int64) throws -> Void {
        var v_add101: Int32 = 0
        var v_add103: Int32 = 0
        var v_add108: Int32 = 0
        var v_add109: Int32 = 0
        var v_add145: Int32 = 0
        var v_add150: Int32 = 0
        var v_add164: Int32 = 0
        var v_add17: Int32 = 0
        var v_add170: Int32 = 0
        var v_add171: Int32 = 0
        var v_add178: Int32 = 0
        var v_add179: Int32 = 0
        var v_add218: Int32 = 0
        var v_add228: Int32 = 0
        var v_add238: Int32 = 0
        var v_add239: Int32 = 0
        var v_add26: Int32 = 0
        var v_add275: Int32 = 0
        var v_add277: Int32 = 0
        var v_add278: Int32 = 0
        var v_add302: Int32 = 0
        var v_add310: Int32 = 0
        var v_add311: Int32 = 0
        var v_add339: Int32 = 0
        var v_add346: Float = 0
        var v_add377: Int32 = 0
        var v_add384: Float = 0
        var v_add41: Int32 = 0
        var v_add418: Int32 = 0
        var v_add42: Int32 = 0
        var v_add44: Int32 = 0
        var v_add456: Int32 = 0
        var v_add457: Int32 = 0
        var v_add473: Int32 = 0
        var v_add474: Int32 = 0
        var v_add486: Int32 = 0
        var v_add487: Int32 = 0
        var v_add50: Int32 = 0
        var v_add502: Int32 = 0
        var v_add503: Int32 = 0
        var v_add504: Int32 = 0
        var v_add525: Int32 = 0
        var v_add526: Int32 = 0
        var v_add527: Int32 = 0
        var v_add55: Int32 = 0
        var v_add56: Int32 = 0
        var v_add585: Int32 = 0
        var v_add587: Int32 = 0
        var v_add588: Int32 = 0
        var v_add589: Int32 = 0
        var v_add590: Int32 = 0
        var v_add603: Int32 = 0
        var v_add604: Int32 = 0
        var v_add605: Int32 = 0
        var v_add613: Int32 = 0
        var v_add614: Int32 = 0
        var v_add615: Int32 = 0
        var v_add654: Int32 = 0
        var v_add655: Int32 = 0
        var v_add656: Int32 = 0
        var v_add657: Int32 = 0
        var v_add662: Int32 = 0
        var v_add89: Int32 = 0
        var v_ai1_0: Float = 0
        var v_ai2_0: Float = 0
        var v_ar1_0: Float = 0
        var v_ar2_0: Float = 0
        var v_conv2: Float = 0
        var v_conv5: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_i_6: Int32 = 0
        var v_i_7: Int32 = 0
        var v_idij_0: Int32 = 0
        var v_idij_1: Int32 = 0
        var v_ik_0: Int32 = 0
        var v_ik_1: Int32 = 0
        var v_ik_2: Int32 = 0
        var v_ik_3: Int32 = 0
        var v_ik_4: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc147: Int32 = 0
        var v_inc153: Int32 = 0
        var v_inc215: Int32 = 0
        var v_inc221: Int32 = 0
        var v_inc28: Int32 = 0
        var v_inc280: Int32 = 0
        var v_inc283: Int32 = 0
        var v_inc295: Int32 = 0
        var v_inc31: Int32 = 0
        var v_inc327: Int32 = 0
        var v_inc330: Int32 = 0
        var v_inc353: Int32 = 0
        var v_inc358: Int32 = 0
        var v_inc361: Int32 = 0
        var v_inc365: Int32 = 0
        var v_inc369: Int32 = 0
        var v_inc389: Int32 = 0
        var v_inc393: Int32 = 0
        var v_inc397: Int32 = 0
        var v_inc401: Int32 = 0
        var v_inc406: Int32 = 0
        var v_inc409: Int32 = 0
        var v_inc412: Int32 = 0
        var v_inc423: Int32 = 0
        var v_inc430: Int32 = 0
        var v_inc433: Int32 = 0
        var v_inc447: Int32 = 0
        var v_inc450: Int32 = 0
        var v_inc454: Int32 = 0
        var v_inc459: Int32 = 0
        var v_inc476: Int32 = 0
        var v_inc479: Int32 = 0
        var v_inc506: Int32 = 0
        var v_inc509: Int32 = 0
        var v_inc592: Int32 = 0
        var v_inc595: Int32 = 0
        var v_inc659: Int32 = 0
        var v_inc665: Int32 = 0
        var v_inc92: Int32 = 0
        var v_inc95: Int32 = 0
        var v_is_0: Int32 = 0
        var v_is_1: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_10: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_j_4: Int32 = 0
        var v_j_5: Int32 = 0
        var v_j_6: Int32 = 0
        var v_j_7: Int32 = 0
        var v_j_8: Int32 = 0
        var v_j_9: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_10: Int32 = 0
        var v_k_2: Int32 = 0
        var v_k_3: Int32 = 0
        var v_k_4: Int32 = 0
        var v_k_5: Int32 = 0
        var v_k_6: Int32 = 0
        var v_k_7: Int32 = 0
        var v_k_8: Int32 = 0
        var v_k_9: Int32 = 0
        var v_l_0: Int32 = 0
        var v_mul: Int32 = 0
        var v_mul156: Int32 = 0
        var v_mul297: Int32 = 0
        var v_mul332: Int32 = 0
        var v_mul334: Int32 = 0
        var v_mul372: Int32 = 0
        var v_mul481: Int32 = 0
        var v_mul520: Int32 = 0
        var v_mul598: Int32 = 0
        var v_mul7: Int32 = 0
        var v_shl: Int32 = 0
        var v_shr: Int32 = 0
        var v_shr6: Int32 = 0
        var v_sub102: Int32 = 0
        var v_sub165: Int32 = 0
        var v_sub172: Int32 = 0
        var v_sub173: Int32 = 0
        var v_sub229: Int32 = 0
        var v_sub303: Int32 = 0
        var v_sub304: Int32 = 0
        var v_sub305: Int32 = 0
        var v_sub33: Int32 = 0
        var v_sub340: Int32 = 0
        var v_sub343: Float = 0
        var v_sub378: Int32 = 0
        var v_sub381: Float = 0
        var v_sub488: Int32 = 0
        var v_sub49: Int32 = 0
        var v_sub519: Int32 = 0
        var v_sub528: Int32 = 0
        var v_sub597: Int32 = 0
        var v_sub606: Int32 = 0
        var v_sub612: Int32 = 0
        var v_t1_0: Int32 = 0
        var v_t1_1: Int32 = 0
        var v_t1_10: Int32 = 0
        var v_t1_11: Int32 = 0
        var v_t1_12: Int32 = 0
        var v_t1_2: Int32 = 0
        var v_t1_3: Int32 = 0
        var v_t1_4: Int32 = 0
        var v_t1_5: Int32 = 0
        var v_t1_6: Int32 = 0
        var v_t1_7: Int32 = 0
        var v_t1_8: Int32 = 0
        var v_t1_9: Int32 = 0
        var v_t2_0: Int32 = 0
        var v_t2_1: Int32 = 0
        var v_t2_2: Int32 = 0
        var v_t2_3: Int32 = 0
        var v_t2_4: Int32 = 0
        var v_t2_5: Int32 = 0
        var v_t2_6: Int32 = 0
        var v_t2_7: Int32 = 0
        var v_t2_8: Int32 = 0
        var v_t2_9: Int32 = 0
        var v_t3_0: Int32 = 0
        var v_t3_1: Int32 = 0
        var v_t3_2: Int32 = 0
        var v_t3_3: Int32 = 0
        var v_t3_4: Int32 = 0
        var v_t3_5: Int32 = 0
        var v_t3_6: Int32 = 0
        var v_t3_7: Int32 = 0
        var v_t3_8: Int32 = 0
        var v_t4_0: Int32 = 0
        var v_t4_1: Int32 = 0
        var v_t4_2: Int32 = 0
        var v_t4_3: Int32 = 0
        var v_t4_4: Int32 = 0
        var v_t4_5: Int32 = 0
        var v_t4_6: Int32 = 0
        var v_t4_7: Int32 = 0
        var v_t4_8: Int32 = 0
        var v_t5_0: Int32 = 0
        var v_t5_1: Int32 = 0
        var v_t5_2: Int32 = 0
        var v_t5_3: Int32 = 0
        var v_t5_4: Int32 = 0
        var v_t5_5: Int32 = 0
        var v_t5_6: Int32 = 0
        var v_t6_0: Int32 = 0
        var v_t6_1: Int32 = 0
        var v_t6_2: Int32 = 0
        var v_t6_3: Int32 = 0
        var v_t6_4: Int32 = 0
        var v_t6_5: Int32 = 0
        var v_t6_6: Int32 = 0
        var v_t7_0: Int32 = 0
        var v_t7_1: Int32 = 0
        var v_t7_2: Int32 = 0
        var v_t7_3: Int32 = 0
        var v_t7_4: Int32 = 0
        var v_t8_0: Int32 = 0
        var v_t8_1: Int32 = 0
        var v_t8_2: Int32 = 0
        var v_t9_0: Int32 = 0
        var v_t9_1: Int32 = 0
        var v_t9_2: Int32 = 0
        let v_value10: Float = try load((tableBase + 25892), Float.self)
        let v_conv: Float = Float(v_ip)
        let v_div: Float = v_value10 / v_conv
        let v_conv1: Double = Double(v_div)
        let v_call: Double = try port_cos(v_conv1)
        v_conv2 = Float(v_call)
        let v_conv3: Double = Double(v_div)
        let v_call4: Double = try port_sin(v_conv3)
        v_conv5 = Float(v_call4)
        let v_add: Int32 = v_ip &+ 1
        v_shr = v_add >> 1
        let v_sub: Int32 = v_ido &- 1
        v_shr6 = v_sub >> 1
        v_mul = v_l1 &* v_ido
        v_mul7 = v_ip &* v_ido
        let v_cmp: Bool = v_ido == 1
        if v_cmp {
        } else {
            v_ik_0 = 0
            loop1: while true {
                let v_cmp9: Bool = v_ik_0 < v_idl1
                if v_cmp9 {
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_ik_0)
                    let v_arrayidx: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom), 4)))
                    let v_value40: Float = try load(v_arrayidx, Float.self)
                    let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_ik_0)
                    let v_arrayidx12: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom11), 4)))
                    try store(v_arrayidx12, Float(v_value40))
                    v_inc = v_ik_0 &+ 1
                    v_ik_0 = v_inc
                    continue loop1
                } else {
                    (v_t1_0, v_j_0) = (0, 1)
                    break loop1
                }
            }
            loop3: while true {
                let v_cmp14: Bool = v_j_0 < v_ip
                if v_cmp14 {
                    v_add17 = v_t1_0 &+ v_mul
                    (v_t2_0, v_k_0) = (v_add17, 0)
                    loop5: while true {
                        let v_cmp19: Bool = v_k_0 < v_l1
                        if v_cmp19 {
                            let v_idxprom22: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                            let v_arrayidx23: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom22), 4)))
                            let v_value65: Float = try load(v_arrayidx23, Float.self)
                            let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_t2_0)
                            let v_arrayidx25: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom24), 4)))
                            try store(v_arrayidx25, Float(v_value65))
                            v_add26 = v_t2_0 &+ v_ido
                            v_inc28 = v_k_0 &+ 1
                            (v_t2_0, v_k_0) = (v_add26, v_inc28)
                            continue loop5
                        } else {
                            break loop5
                        }
                    }
                    v_inc31 = v_j_0 &+ 1
                    (v_t1_0, v_j_0) = (v_add17, v_inc31)
                    continue loop3
                } else {
                    break loop3
                }
            }
            v_sub33 = 0 &- v_ido
            let v_cmp34: Bool = v_shr6 > v_l1
            if v_cmp34 {
                (v_t1_1, v_is_0, v_j_1) = (0, v_sub33, 1)
                loop9: while true {
                    let v_cmp38: Bool = v_j_1 < v_ip
                    if v_cmp38 {
                        v_add41 = v_t1_1 &+ v_mul
                        v_add42 = v_is_0 &+ v_ido
                        let v_sub43: Int32 = 0 &- v_ido
                        v_add44 = v_sub43 &+ v_add41
                        (v_t2_1, v_k_1) = (v_add44, 0)
                        loop11: while true {
                            let v_cmp46: Bool = v_k_1 < v_l1
                            if v_cmp46 {
                                v_sub49 = v_add42 &- 1
                                v_add50 = v_t2_1 &+ v_ido
                                (v_t3_0, v_i_0, v_idij_0) = (v_add50, 2, v_sub49)
                                loop13: while true {
                                    let v_cmp52: Bool = v_i_0 < v_ido
                                    if v_cmp52 {
                                        v_add55 = v_idij_0 &+ 2
                                        v_add56 = v_t3_0 &+ 2
                                        let v_sub57: Int32 = v_add55 &- 1
                                        let v_idxprom58: Int64 = Int64(truncatingIfNeeded: v_sub57)
                                        let v_arrayidx59: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom58), 4)))
                                        let v_value114: Float = try load(v_arrayidx59, Float.self)
                                        let v_sub60: Int32 = v_add56 &- 1
                                        let v_idxprom61: Int64 = Int64(truncatingIfNeeded: v_sub60)
                                        let v_arrayidx62: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom61), 4)))
                                        let v_value118: Float = try load(v_arrayidx62, Float.self)
                                        let v_mul63: Float = v_value114 * v_value118
                                        let v_idxprom64: Int64 = Int64(truncatingIfNeeded: v_add55)
                                        let v_arrayidx65: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom64), 4)))
                                        let v_value122: Float = try load(v_arrayidx65, Float.self)
                                        let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_add56)
                                        let v_arrayidx67: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                                        let v_value125: Float = try load(v_arrayidx67, Float.self)
                                        let v_mul68: Float = v_value122 * v_value125
                                        let v_add69: Float = v_mul63 + v_mul68
                                        let v_sub70: Int32 = v_add56 &- 1
                                        let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_sub70)
                                        let v_arrayidx72: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom71), 4)))
                                        try store(v_arrayidx72, Float(v_add69))
                                        let v_sub73: Int32 = v_add55 &- 1
                                        let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_sub73)
                                        let v_arrayidx75: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                                        let v_value135: Float = try load(v_arrayidx75, Float.self)
                                        let v_idxprom76: Int64 = Int64(truncatingIfNeeded: v_add56)
                                        let v_arrayidx77: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom76), 4)))
                                        let v_value138: Float = try load(v_arrayidx77, Float.self)
                                        let v_mul78: Float = v_value135 * v_value138
                                        let v_idxprom79: Int64 = Int64(truncatingIfNeeded: v_add55)
                                        let v_arrayidx80: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom79), 4)))
                                        let v_value142: Float = try load(v_arrayidx80, Float.self)
                                        let v_sub81: Int32 = v_add56 &- 1
                                        let v_idxprom82: Int64 = Int64(truncatingIfNeeded: v_sub81)
                                        let v_arrayidx83: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom82), 4)))
                                        let v_value146: Float = try load(v_arrayidx83, Float.self)
                                        let v_mul84: Float = v_value142 * v_value146
                                        let v_sub85: Float = v_mul78 - v_mul84
                                        let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_add56)
                                        let v_arrayidx87: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                                        try store(v_arrayidx87, Float(v_sub85))
                                        v_add89 = v_i_0 &+ 2
                                        (v_t3_0, v_i_0, v_idij_0) = (v_add56, v_add89, v_add55)
                                        continue loop13
                                    } else {
                                        break loop13
                                    }
                                }
                                v_inc92 = v_k_1 &+ 1
                                (v_t2_1, v_k_1) = (v_add50, v_inc92)
                                continue loop11
                            } else {
                                break loop11
                            }
                        }
                        v_inc95 = v_j_1 &+ 1
                        (v_t1_1, v_is_0, v_j_1) = (v_add41, v_add42, v_inc95)
                        continue loop9
                    } else {
                        break loop9
                    }
                }
            } else {
                (v_t1_2, v_is_1, v_j_2) = (0, v_sub33, 1)
                loop17: while true {
                    let v_cmp98: Bool = v_j_2 < v_ip
                    if v_cmp98 {
                        v_add101 = v_is_1 &+ v_ido
                        v_sub102 = v_add101 &- 1
                        v_add103 = v_t1_2 &+ v_mul
                        (v_t2_2, v_i_1, v_idij_1) = (v_add103, 2, v_sub102)
                        loop19: while true {
                            let v_cmp105: Bool = v_i_1 < v_ido
                            if v_cmp105 {
                                v_add108 = v_idij_1 &+ 2
                                v_add109 = v_t2_2 &+ 2
                                (v_t3_1, v_k_2) = (v_add109, 0)
                                loop21: while true {
                                    let v_cmp111: Bool = v_k_2 < v_l1
                                    if v_cmp111 {
                                        let v_sub114: Int32 = v_add108 &- 1
                                        let v_idxprom115: Int64 = Int64(truncatingIfNeeded: v_sub114)
                                        let v_arrayidx116: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom115), 4)))
                                        let v_value190: Float = try load(v_arrayidx116, Float.self)
                                        let v_sub117: Int32 = v_t3_1 &- 1
                                        let v_idxprom118: Int64 = Int64(truncatingIfNeeded: v_sub117)
                                        let v_arrayidx119: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom118), 4)))
                                        let v_value194: Float = try load(v_arrayidx119, Float.self)
                                        let v_mul120: Float = v_value190 * v_value194
                                        let v_idxprom121: Int64 = Int64(truncatingIfNeeded: v_add108)
                                        let v_arrayidx122: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom121), 4)))
                                        let v_value198: Float = try load(v_arrayidx122, Float.self)
                                        let v_idxprom123: Int64 = Int64(truncatingIfNeeded: v_t3_1)
                                        let v_arrayidx124: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom123), 4)))
                                        let v_value201: Float = try load(v_arrayidx124, Float.self)
                                        let v_mul125: Float = v_value198 * v_value201
                                        let v_add126: Float = v_mul120 + v_mul125
                                        let v_sub127: Int32 = v_t3_1 &- 1
                                        let v_idxprom128: Int64 = Int64(truncatingIfNeeded: v_sub127)
                                        let v_arrayidx129: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom128), 4)))
                                        try store(v_arrayidx129, Float(v_add126))
                                        let v_sub130: Int32 = v_add108 &- 1
                                        let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_sub130)
                                        let v_arrayidx132: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom131), 4)))
                                        let v_value211: Float = try load(v_arrayidx132, Float.self)
                                        let v_idxprom133: Int64 = Int64(truncatingIfNeeded: v_t3_1)
                                        let v_arrayidx134: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom133), 4)))
                                        let v_value214: Float = try load(v_arrayidx134, Float.self)
                                        let v_mul135: Float = v_value211 * v_value214
                                        let v_idxprom136: Int64 = Int64(truncatingIfNeeded: v_add108)
                                        let v_arrayidx137: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom136), 4)))
                                        let v_value218: Float = try load(v_arrayidx137, Float.self)
                                        let v_sub138: Int32 = v_t3_1 &- 1
                                        let v_idxprom139: Int64 = Int64(truncatingIfNeeded: v_sub138)
                                        let v_arrayidx140: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom139), 4)))
                                        let v_value222: Float = try load(v_arrayidx140, Float.self)
                                        let v_mul141: Float = v_value218 * v_value222
                                        let v_sub142: Float = v_mul135 - v_mul141
                                        let v_idxprom143: Int64 = Int64(truncatingIfNeeded: v_t3_1)
                                        let v_arrayidx144: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom143), 4)))
                                        try store(v_arrayidx144, Float(v_sub142))
                                        v_add145 = v_t3_1 &+ v_ido
                                        v_inc147 = v_k_2 &+ 1
                                        (v_t3_1, v_k_2) = (v_add145, v_inc147)
                                        continue loop21
                                    } else {
                                        break loop21
                                    }
                                }
                                v_add150 = v_i_1 &+ 2
                                (v_t2_2, v_i_1, v_idij_1) = (v_add109, v_add150, v_add108)
                                continue loop19
                            } else {
                                break loop19
                            }
                        }
                        v_inc153 = v_j_2 &+ 1
                        (v_t1_2, v_is_1, v_j_2) = (v_add103, v_add101, v_inc153)
                        continue loop17
                    } else {
                        break loop17
                    }
                }
            }
            v_mul156 = v_ip &* v_mul
            let v_cmp157: Bool = v_shr6 < v_l1
            if v_cmp157 {
                (v_t2_3, v_t1_3, v_j_3) = (v_mul156, 0, 1)
                loop26: while true {
                    let v_cmp161: Bool = v_j_3 < v_shr
                    if v_cmp161 {
                        v_add164 = v_t1_3 &+ v_mul
                        v_sub165 = v_t2_3 &- v_mul
                        (v_t4_0, v_t3_2, v_i_2) = (v_sub165, v_add164, 2)
                        loop28: while true {
                            let v_cmp167: Bool = v_i_2 < v_ido
                            if v_cmp167 {
                                v_add170 = v_t3_2 &+ 2
                                v_add171 = v_t4_0 &+ 2
                                v_sub172 = v_add170 &- v_ido
                                v_sub173 = v_add171 &- v_ido
                                (v_t5_0, v_t6_0, v_k_3) = (v_sub172, v_sub173, 0)
                                loop30: while true {
                                    let v_cmp175: Bool = v_k_3 < v_l1
                                    if v_cmp175 {
                                        v_add178 = v_t5_0 &+ v_ido
                                        v_add179 = v_t6_0 &+ v_ido
                                        let v_sub180: Int32 = v_add178 &- 1
                                        let v_idxprom181: Int64 = Int64(truncatingIfNeeded: v_sub180)
                                        let v_arrayidx182: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom181), 4)))
                                        let v_value274: Float = try load(v_arrayidx182, Float.self)
                                        let v_sub183: Int32 = v_add179 &- 1
                                        let v_idxprom184: Int64 = Int64(truncatingIfNeeded: v_sub183)
                                        let v_arrayidx185: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom184), 4)))
                                        let v_value278: Float = try load(v_arrayidx185, Float.self)
                                        let v_add186: Float = v_value274 + v_value278
                                        let v_sub187: Int32 = v_add178 &- 1
                                        let v_idxprom188: Int64 = Int64(truncatingIfNeeded: v_sub187)
                                        let v_arrayidx189: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom188), 4)))
                                        try store(v_arrayidx189, Float(v_add186))
                                        let v_idxprom190: Int64 = Int64(truncatingIfNeeded: v_add178)
                                        let v_arrayidx191: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom190), 4)))
                                        let v_value286: Float = try load(v_arrayidx191, Float.self)
                                        let v_idxprom192: Int64 = Int64(truncatingIfNeeded: v_add179)
                                        let v_arrayidx193: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom192), 4)))
                                        let v_value289: Float = try load(v_arrayidx193, Float.self)
                                        let v_sub194: Float = v_value286 - v_value289
                                        let v_sub195: Int32 = v_add179 &- 1
                                        let v_idxprom196: Int64 = Int64(truncatingIfNeeded: v_sub195)
                                        let v_arrayidx197: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom196), 4)))
                                        try store(v_arrayidx197, Float(v_sub194))
                                        let v_idxprom198: Int64 = Int64(truncatingIfNeeded: v_add178)
                                        let v_arrayidx199: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom198), 4)))
                                        let v_value297: Float = try load(v_arrayidx199, Float.self)
                                        let v_idxprom200: Int64 = Int64(truncatingIfNeeded: v_add179)
                                        let v_arrayidx201: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom200), 4)))
                                        let v_value300: Float = try load(v_arrayidx201, Float.self)
                                        let v_add202: Float = v_value297 + v_value300
                                        let v_idxprom203: Int64 = Int64(truncatingIfNeeded: v_add178)
                                        let v_arrayidx204: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom203), 4)))
                                        try store(v_arrayidx204, Float(v_add202))
                                        let v_sub205: Int32 = v_add179 &- 1
                                        let v_idxprom206: Int64 = Int64(truncatingIfNeeded: v_sub205)
                                        let v_arrayidx207: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom206), 4)))
                                        let v_value308: Float = try load(v_arrayidx207, Float.self)
                                        let v_sub208: Int32 = v_add178 &- 1
                                        let v_idxprom209: Int64 = Int64(truncatingIfNeeded: v_sub208)
                                        let v_arrayidx210: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom209), 4)))
                                        let v_value312: Float = try load(v_arrayidx210, Float.self)
                                        let v_sub211: Float = v_value308 - v_value312
                                        let v_idxprom212: Int64 = Int64(truncatingIfNeeded: v_add179)
                                        let v_arrayidx213: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom212), 4)))
                                        try store(v_arrayidx213, Float(v_sub211))
                                        v_inc215 = v_k_3 &+ 1
                                        (v_t5_0, v_t6_0, v_k_3) = (v_add178, v_add179, v_inc215)
                                        continue loop30
                                    } else {
                                        break loop30
                                    }
                                }
                                v_add218 = v_i_2 &+ 2
                                (v_t4_0, v_t3_2, v_i_2) = (v_add171, v_add170, v_add218)
                                continue loop28
                            } else {
                                break loop28
                            }
                        }
                        v_inc221 = v_j_3 &+ 1
                        (v_t2_3, v_t1_3, v_j_3) = (v_sub165, v_add164, v_inc221)
                        continue loop26
                    } else {
                        break loop26
                    }
                }
            } else {
                (v_t2_4, v_t1_4, v_j_4) = (v_mul156, 0, 1)
                loop34: while true {
                    let v_cmp225: Bool = v_j_4 < v_shr
                    if v_cmp225 {
                        v_add228 = v_t1_4 &+ v_mul
                        v_sub229 = v_t2_4 &- v_mul
                        (v_t4_1, v_t3_3, v_k_4) = (v_sub229, v_add228, 0)
                        loop36: while true {
                            let v_cmp231: Bool = v_k_4 < v_l1
                            if v_cmp231 {
                                (v_t5_1, v_t6_1, v_i_3) = (v_t3_3, v_t4_1, 2)
                                loop37: while true {
                                    let v_cmp235: Bool = v_i_3 < v_ido
                                    if v_cmp235 {
                                        v_add238 = v_t5_1 &+ 2
                                        v_add239 = v_t6_1 &+ 2
                                        let v_sub240: Int32 = v_add238 &- 1
                                        let v_idxprom241: Int64 = Int64(truncatingIfNeeded: v_sub240)
                                        let v_arrayidx242: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom241), 4)))
                                        let v_value354: Float = try load(v_arrayidx242, Float.self)
                                        let v_sub243: Int32 = v_add239 &- 1
                                        let v_idxprom244: Int64 = Int64(truncatingIfNeeded: v_sub243)
                                        let v_arrayidx245: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom244), 4)))
                                        let v_value358: Float = try load(v_arrayidx245, Float.self)
                                        let v_add246: Float = v_value354 + v_value358
                                        let v_sub247: Int32 = v_add238 &- 1
                                        let v_idxprom248: Int64 = Int64(truncatingIfNeeded: v_sub247)
                                        let v_arrayidx249: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom248), 4)))
                                        try store(v_arrayidx249, Float(v_add246))
                                        let v_idxprom250: Int64 = Int64(truncatingIfNeeded: v_add238)
                                        let v_arrayidx251: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom250), 4)))
                                        let v_value366: Float = try load(v_arrayidx251, Float.self)
                                        let v_idxprom252: Int64 = Int64(truncatingIfNeeded: v_add239)
                                        let v_arrayidx253: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom252), 4)))
                                        let v_value369: Float = try load(v_arrayidx253, Float.self)
                                        let v_sub254: Float = v_value366 - v_value369
                                        let v_sub255: Int32 = v_add239 &- 1
                                        let v_idxprom256: Int64 = Int64(truncatingIfNeeded: v_sub255)
                                        let v_arrayidx257: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom256), 4)))
                                        try store(v_arrayidx257, Float(v_sub254))
                                        let v_idxprom258: Int64 = Int64(truncatingIfNeeded: v_add238)
                                        let v_arrayidx259: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom258), 4)))
                                        let v_value377: Float = try load(v_arrayidx259, Float.self)
                                        let v_idxprom260: Int64 = Int64(truncatingIfNeeded: v_add239)
                                        let v_arrayidx261: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom260), 4)))
                                        let v_value380: Float = try load(v_arrayidx261, Float.self)
                                        let v_add262: Float = v_value377 + v_value380
                                        let v_idxprom263: Int64 = Int64(truncatingIfNeeded: v_add238)
                                        let v_arrayidx264: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom263), 4)))
                                        try store(v_arrayidx264, Float(v_add262))
                                        let v_sub265: Int32 = v_add239 &- 1
                                        let v_idxprom266: Int64 = Int64(truncatingIfNeeded: v_sub265)
                                        let v_arrayidx267: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom266), 4)))
                                        let v_value388: Float = try load(v_arrayidx267, Float.self)
                                        let v_sub268: Int32 = v_add238 &- 1
                                        let v_idxprom269: Int64 = Int64(truncatingIfNeeded: v_sub268)
                                        let v_arrayidx270: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom269), 4)))
                                        let v_value392: Float = try load(v_arrayidx270, Float.self)
                                        let v_sub271: Float = v_value388 - v_value392
                                        let v_idxprom272: Int64 = Int64(truncatingIfNeeded: v_add239)
                                        let v_arrayidx273: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom272), 4)))
                                        try store(v_arrayidx273, Float(v_sub271))
                                        v_add275 = v_i_3 &+ 2
                                        (v_t5_1, v_t6_1, v_i_3) = (v_add238, v_add239, v_add275)
                                        continue loop37
                                    } else {
                                        break loop37
                                    }
                                }
                                v_add277 = v_t3_3 &+ v_ido
                                v_add278 = v_t4_1 &+ v_ido
                                v_inc280 = v_k_4 &+ 1
                                (v_t4_1, v_t3_3, v_k_4) = (v_add278, v_add277, v_inc280)
                                continue loop36
                            } else {
                                break loop36
                            }
                        }
                        v_inc283 = v_j_4 &+ 1
                        (v_t2_4, v_t1_4, v_j_4) = (v_sub229, v_add228, v_inc283)
                        continue loop34
                    } else {
                        break loop34
                    }
                }
            }
        }
        v_ik_1 = 0
        loop42: while true {
            let v_cmp287: Bool = v_ik_1 < v_idl1
            if v_cmp287 {
                let v_idxprom290: Int64 = Int64(truncatingIfNeeded: v_ik_1)
                let v_arrayidx291: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom290), 4)))
                let v_value410: Float = try load(v_arrayidx291, Float.self)
                let v_idxprom292: Int64 = Int64(truncatingIfNeeded: v_ik_1)
                let v_arrayidx293: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom292), 4)))
                try store(v_arrayidx293, Float(v_value410))
                v_inc295 = v_ik_1 &+ 1
                v_ik_1 = v_inc295
                continue loop42
            } else {
                break loop42
            }
        }
        v_mul297 = v_ip &* v_idl1
        (v_t2_5, v_t1_5, v_j_5) = (v_mul297, 0, 1)
        loop45: while true {
            let v_cmp299: Bool = v_j_5 < v_shr
            if v_cmp299 {
                v_add302 = v_t1_5 &+ v_mul
                v_sub303 = v_t2_5 &- v_mul
                v_sub304 = v_add302 &- v_ido
                v_sub305 = v_sub303 &- v_ido
                (v_t4_2, v_t3_4, v_k_5) = (v_sub305, v_sub304, 0)
                loop47: while true {
                    let v_cmp307: Bool = v_k_5 < v_l1
                    if v_cmp307 {
                        v_add310 = v_t3_4 &+ v_ido
                        v_add311 = v_t4_2 &+ v_ido
                        let v_idxprom312: Int64 = Int64(truncatingIfNeeded: v_add310)
                        let v_arrayidx313: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom312), 4)))
                        let v_value444: Float = try load(v_arrayidx313, Float.self)
                        let v_idxprom314: Int64 = Int64(truncatingIfNeeded: v_add311)
                        let v_arrayidx315: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom314), 4)))
                        let v_value447: Float = try load(v_arrayidx315, Float.self)
                        let v_add316: Float = v_value444 + v_value447
                        let v_idxprom317: Int64 = Int64(truncatingIfNeeded: v_add310)
                        let v_arrayidx318: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom317), 4)))
                        try store(v_arrayidx318, Float(v_add316))
                        let v_idxprom319: Int64 = Int64(truncatingIfNeeded: v_add311)
                        let v_arrayidx320: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom319), 4)))
                        let v_value454: Float = try load(v_arrayidx320, Float.self)
                        let v_idxprom321: Int64 = Int64(truncatingIfNeeded: v_add310)
                        let v_arrayidx322: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom321), 4)))
                        let v_value457: Float = try load(v_arrayidx322, Float.self)
                        let v_sub323: Float = v_value454 - v_value457
                        let v_idxprom324: Int64 = Int64(truncatingIfNeeded: v_add311)
                        let v_arrayidx325: Int64 = try displaced(v_c1, addOffset(0, scaled(Int64(v_idxprom324), 4)))
                        try store(v_arrayidx325, Float(v_sub323))
                        v_inc327 = v_k_5 &+ 1
                        (v_t4_2, v_t3_4, v_k_5) = (v_add311, v_add310, v_inc327)
                        continue loop47
                    } else {
                        break loop47
                    }
                }
                v_inc330 = v_j_5 &+ 1
                (v_t2_5, v_t1_5, v_j_5) = (v_sub303, v_add302, v_inc330)
                continue loop45
            } else {
                break loop45
            }
        }
        v_mul332 = v_ip &* v_idl1
        let v_sub333: Int32 = v_ip &- 1
        v_mul334 = v_sub333 &* v_idl1
        (v_ai1_0, v_ar1_0, v_t2_6, v_t1_6, v_l_0) = (Float(bitPattern: 0), Float(bitPattern: 1065353216), v_mul332, 0, 1)
        loop51: while true {
            let v_cmp336: Bool = v_l_0 < v_shr
            if v_cmp336 {
                v_add339 = v_t1_6 &+ v_idl1
                v_sub340 = v_t2_6 &- v_idl1
                let v_mul341: Float = v_conv2 * v_ar1_0
                let v_mul342: Float = v_conv5 * v_ai1_0
                v_sub343 = v_mul341 - v_mul342
                let v_mul344: Float = v_conv2 * v_ai1_0
                let v_mul345: Float = v_conv5 * v_ar1_0
                v_add346 = v_mul344 + v_mul345
                (v_t5_2, v_t6_2, v_t7_0, v_t4_3, v_ik_2) = (v_sub340, v_mul334, v_idl1, v_add339, 0)
                loop53: while true {
                    let v_cmp348: Bool = v_ik_2 < v_idl1
                    if v_cmp348 {
                        let v_idxprom351: Int64 = Int64(truncatingIfNeeded: v_ik_2)
                        let v_arrayidx352: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom351), 4)))
                        let v_value506: Float = try load(v_arrayidx352, Float.self)
                        v_inc353 = v_t7_0 &+ 1
                        let v_idxprom354: Int64 = Int64(truncatingIfNeeded: v_t7_0)
                        let v_arrayidx355: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom354), 4)))
                        let v_value509: Float = try load(v_arrayidx355, Float.self)
                        let v_mul356: Float = v_sub343 * v_value509
                        let v_add357: Float = v_value506 + v_mul356
                        v_inc358 = v_t4_3 &+ 1
                        let v_idxprom359: Int64 = Int64(truncatingIfNeeded: v_t4_3)
                        let v_arrayidx360: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom359), 4)))
                        try store(v_arrayidx360, Float(v_add357))
                        v_inc361 = v_t6_2 &+ 1
                        let v_idxprom362: Int64 = Int64(truncatingIfNeeded: v_t6_2)
                        let v_arrayidx363: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom362), 4)))
                        let v_value517: Float = try load(v_arrayidx363, Float.self)
                        let v_mul364: Float = v_add346 * v_value517
                        v_inc365 = v_t5_2 &+ 1
                        let v_idxprom366: Int64 = Int64(truncatingIfNeeded: v_t5_2)
                        let v_arrayidx367: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom366), 4)))
                        try store(v_arrayidx367, Float(v_mul364))
                        v_inc369 = v_ik_2 &+ 1
                        (v_t5_2, v_t6_2, v_t7_0, v_t4_3, v_ik_2) = (v_inc365, v_inc361, v_inc353, v_inc358, v_inc369)
                        continue loop53
                    } else {
                        break loop53
                    }
                }
                let v_sub371: Int32 = v_ip &- 1
                v_mul372 = v_sub371 &* v_idl1
                (v_t5_3, v_t4_4, v_ai2_0, v_ar2_0, v_j_6) = (v_mul372, v_idl1, v_add346, v_sub343, 2)
                loop56: while true {
                    let v_cmp374: Bool = v_j_6 < v_shr
                    if v_cmp374 {
                        v_add377 = v_t4_4 &+ v_idl1
                        v_sub378 = v_t5_3 &- v_idl1
                        let v_mul379: Float = v_sub343 * v_ar2_0
                        let v_mul380: Float = v_add346 * v_ai2_0
                        v_sub381 = v_mul379 - v_mul380
                        let v_mul382: Float = v_sub343 * v_ai2_0
                        let v_mul383: Float = v_add346 * v_ar2_0
                        v_add384 = v_mul382 + v_mul383
                        (v_t6_3, v_t7_1, v_t8_0, v_t9_0, v_ik_3) = (v_add339, v_sub340, v_add377, v_sub378, 0)
                        loop58: while true {
                            let v_cmp386: Bool = v_ik_3 < v_idl1
                            if v_cmp386 {
                                v_inc389 = v_t8_0 &+ 1
                                let v_idxprom390: Int64 = Int64(truncatingIfNeeded: v_t8_0)
                                let v_arrayidx391: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom390), 4)))
                                let v_value562: Float = try load(v_arrayidx391, Float.self)
                                let v_mul392: Float = v_sub381 * v_value562
                                v_inc393 = v_t6_3 &+ 1
                                let v_idxprom394: Int64 = Int64(truncatingIfNeeded: v_t6_3)
                                let v_arrayidx395: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom394), 4)))
                                let v_value566: Float = try load(v_arrayidx395, Float.self)
                                let v_add396: Float = v_value566 + v_mul392
                                try store(v_arrayidx395, Float(v_add396))
                                v_inc397 = v_t9_0 &+ 1
                                let v_idxprom398: Int64 = Int64(truncatingIfNeeded: v_t9_0)
                                let v_arrayidx399: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom398), 4)))
                                let v_value571: Float = try load(v_arrayidx399, Float.self)
                                let v_mul400: Float = v_add384 * v_value571
                                v_inc401 = v_t7_1 &+ 1
                                let v_idxprom402: Int64 = Int64(truncatingIfNeeded: v_t7_1)
                                let v_arrayidx403: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom402), 4)))
                                let v_value575: Float = try load(v_arrayidx403, Float.self)
                                let v_add404: Float = v_value575 + v_mul400
                                try store(v_arrayidx403, Float(v_add404))
                                v_inc406 = v_ik_3 &+ 1
                                (v_t6_3, v_t7_1, v_t8_0, v_t9_0, v_ik_3) = (v_inc393, v_inc401, v_inc389, v_inc397, v_inc406)
                                continue loop58
                            } else {
                                break loop58
                            }
                        }
                        v_inc409 = v_j_6 &+ 1
                        (v_t5_3, v_t4_4, v_ai2_0, v_ar2_0, v_j_6) = (v_sub378, v_add377, v_add384, v_sub381, v_inc409)
                        continue loop56
                    } else {
                        break loop56
                    }
                }
                v_inc412 = v_l_0 &+ 1
                (v_ai1_0, v_ar1_0, v_t2_6, v_t1_6, v_l_0) = (v_add346, v_sub343, v_sub340, v_add339, v_inc412)
                continue loop51
            } else {
                (v_t1_7, v_j_7) = (0, 1)
                break loop51
            }
        }
        loop62: while true {
            let v_cmp415: Bool = v_j_7 < v_shr
            if v_cmp415 {
                v_add418 = v_t1_7 &+ v_idl1
                (v_t2_7, v_ik_4) = (v_add418, 0)
                loop64: while true {
                    let v_cmp420: Bool = v_ik_4 < v_idl1
                    if v_cmp420 {
                        v_inc423 = v_t2_7 &+ 1
                        let v_idxprom424: Int64 = Int64(truncatingIfNeeded: v_t2_7)
                        let v_arrayidx425: Int64 = try displaced(v_c2, addOffset(0, scaled(Int64(v_idxprom424), 4)))
                        let v_value601: Float = try load(v_arrayidx425, Float.self)
                        let v_idxprom426: Int64 = Int64(truncatingIfNeeded: v_ik_4)
                        let v_arrayidx427: Int64 = try displaced(v_ch2, addOffset(0, scaled(Int64(v_idxprom426), 4)))
                        let v_value604: Float = try load(v_arrayidx427, Float.self)
                        let v_add428: Float = v_value604 + v_value601
                        try store(v_arrayidx427, Float(v_add428))
                        v_inc430 = v_ik_4 &+ 1
                        (v_t2_7, v_ik_4) = (v_inc423, v_inc430)
                        continue loop64
                    } else {
                        break loop64
                    }
                }
                v_inc433 = v_j_7 &+ 1
                (v_t1_7, v_j_7) = (v_add418, v_inc433)
                continue loop62
            } else {
                break loop62
            }
        }
        let v_cmp435: Bool = v_ido < v_l1
        if v_cmp435 {
            v_i_5 = 0
            loop72: while true {
                let v_cmp462: Bool = v_i_5 < v_ido
                if v_cmp462 {
                    (v_t2_9, v_t1_9, v_k_7) = (v_i_5, v_i_5, 0)
                    loop73: while true {
                        let v_cmp466: Bool = v_k_7 < v_l1
                        if v_cmp466 {
                            let v_idxprom469: Int64 = Int64(truncatingIfNeeded: v_t1_9)
                            let v_arrayidx470: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom469), 4)))
                            let v_value658: Float = try load(v_arrayidx470, Float.self)
                            let v_idxprom471: Int64 = Int64(truncatingIfNeeded: v_t2_9)
                            let v_arrayidx472: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom471), 4)))
                            try store(v_arrayidx472, Float(v_value658))
                            v_add473 = v_t1_9 &+ v_ido
                            v_add474 = v_t2_9 &+ v_mul7
                            v_inc476 = v_k_7 &+ 1
                            (v_t2_9, v_t1_9, v_k_7) = (v_add474, v_add473, v_inc476)
                            continue loop73
                        } else {
                            break loop73
                        }
                    }
                    v_inc479 = v_i_5 &+ 1
                    v_i_5 = v_inc479
                    continue loop72
                } else {
                    break loop72
                }
            }
        } else {
            (v_t2_8, v_t1_8, v_k_6) = (0, 0, 0)
            loop68: while true {
                let v_cmp440: Bool = v_k_6 < v_l1
                if v_cmp440 {
                    (v_t4_5, v_t3_5, v_i_4) = (v_t2_8, v_t1_8, 0)
                    loop69: while true {
                        let v_cmp444: Bool = v_i_4 < v_ido
                        if v_cmp444 {
                            v_inc447 = v_t3_5 &+ 1
                            let v_idxprom448: Int64 = Int64(truncatingIfNeeded: v_t3_5)
                            let v_arrayidx449: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom448), 4)))
                            let v_value635: Float = try load(v_arrayidx449, Float.self)
                            v_inc450 = v_t4_5 &+ 1
                            let v_idxprom451: Int64 = Int64(truncatingIfNeeded: v_t4_5)
                            let v_arrayidx452: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom451), 4)))
                            try store(v_arrayidx452, Float(v_value635))
                            v_inc454 = v_i_4 &+ 1
                            (v_t4_5, v_t3_5, v_i_4) = (v_inc450, v_inc447, v_inc454)
                            continue loop69
                        } else {
                            break loop69
                        }
                    }
                    v_add456 = v_t1_8 &+ v_ido
                    v_add457 = v_t2_8 &+ v_mul7
                    v_inc459 = v_k_6 &+ 1
                    (v_t2_8, v_t1_8, v_k_6) = (v_add457, v_add456, v_inc459)
                    continue loop68
                } else {
                    break loop68
                }
            }
        }
        v_shl = v_ido << 1
        v_mul481 = v_ip &* v_mul
        (v_t4_6, v_t3_6, v_t1_10, v_j_8) = (v_mul481, 0, 0, 1)
        loop77: while true {
            let v_cmp483: Bool = v_j_8 < v_shr
            if v_cmp483 {
                v_add486 = v_t1_10 &+ v_shl
                v_add487 = v_t3_6 &+ v_mul
                v_sub488 = v_t4_6 &- v_mul
                (v_t5_4, v_t6_4, v_t7_2, v_k_8) = (v_add486, v_add487, v_sub488, 0)
                loop79: while true {
                    let v_cmp490: Bool = v_k_8 < v_l1
                    if v_cmp490 {
                        let v_idxprom493: Int64 = Int64(truncatingIfNeeded: v_t6_4)
                        let v_arrayidx494: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom493), 4)))
                        let v_value696: Float = try load(v_arrayidx494, Float.self)
                        let v_sub495: Int32 = v_t5_4 &- 1
                        let v_idxprom496: Int64 = Int64(truncatingIfNeeded: v_sub495)
                        let v_arrayidx497: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom496), 4)))
                        try store(v_arrayidx497, Float(v_value696))
                        let v_idxprom498: Int64 = Int64(truncatingIfNeeded: v_t7_2)
                        let v_arrayidx499: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom498), 4)))
                        let v_value703: Float = try load(v_arrayidx499, Float.self)
                        let v_idxprom500: Int64 = Int64(truncatingIfNeeded: v_t5_4)
                        let v_arrayidx501: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom500), 4)))
                        try store(v_arrayidx501, Float(v_value703))
                        v_add502 = v_t5_4 &+ v_mul7
                        v_add503 = v_t6_4 &+ v_ido
                        v_add504 = v_t7_2 &+ v_ido
                        v_inc506 = v_k_8 &+ 1
                        (v_t5_4, v_t6_4, v_t7_2, v_k_8) = (v_add502, v_add503, v_add504, v_inc506)
                        continue loop79
                    } else {
                        break loop79
                    }
                }
                v_inc509 = v_j_8 &+ 1
                (v_t4_6, v_t3_6, v_t1_10, v_j_8) = (v_sub488, v_add487, v_add486, v_inc509)
                continue loop77
            } else {
                break loop77
            }
        }
        let v_cmp511: Bool = v_ido == 1
        if v_cmp511 {
        } else {
            let v_cmp515: Bool = v_shr6 < v_l1
            if v_cmp515 {
                v_sub597 = 0 &- v_ido
                v_mul598 = v_ip &* v_mul
                (v_t5_6, v_t4_8, v_t3_8, v_t1_12, v_j_10) = (v_mul598, 0, 0, v_sub597, 1)
                loop93: while true {
                    let v_cmp600: Bool = v_j_10 < v_shr
                    if v_cmp600 {
                        v_add603 = v_t1_12 &+ v_shl
                        v_add604 = v_t3_8 &+ v_shl
                        v_add605 = v_t4_8 &+ v_mul
                        v_sub606 = v_t5_6 &- v_mul
                        v_i_7 = 2
                        loop95: while true {
                            let v_cmp608: Bool = v_i_7 < v_ido
                            if v_cmp608 {
                                let v_add611: Int32 = v_ido &+ v_add603
                                v_sub612 = v_add611 &- v_i_7
                                v_add613 = v_i_7 &+ v_add604
                                v_add614 = v_i_7 &+ v_add605
                                v_add615 = v_i_7 &+ v_sub606
                                (v_t6_6, v_t7_4, v_t8_2, v_t9_2, v_k_10) = (v_sub612, v_add613, v_add614, v_add615, 0)
                                loop97: while true {
                                    let v_cmp617: Bool = v_k_10 < v_l1
                                    if v_cmp617 {
                                        let v_sub620: Int32 = v_t8_2 &- 1
                                        let v_idxprom621: Int64 = Int64(truncatingIfNeeded: v_sub620)
                                        let v_arrayidx622: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom621), 4)))
                                        let v_value867: Float = try load(v_arrayidx622, Float.self)
                                        let v_sub623: Int32 = v_t9_2 &- 1
                                        let v_idxprom624: Int64 = Int64(truncatingIfNeeded: v_sub623)
                                        let v_arrayidx625: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom624), 4)))
                                        let v_value871: Float = try load(v_arrayidx625, Float.self)
                                        let v_add626: Float = v_value867 + v_value871
                                        let v_sub627: Int32 = v_t7_4 &- 1
                                        let v_idxprom628: Int64 = Int64(truncatingIfNeeded: v_sub627)
                                        let v_arrayidx629: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom628), 4)))
                                        try store(v_arrayidx629, Float(v_add626))
                                        let v_sub630: Int32 = v_t8_2 &- 1
                                        let v_idxprom631: Int64 = Int64(truncatingIfNeeded: v_sub630)
                                        let v_arrayidx632: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom631), 4)))
                                        let v_value880: Float = try load(v_arrayidx632, Float.self)
                                        let v_sub633: Int32 = v_t9_2 &- 1
                                        let v_idxprom634: Int64 = Int64(truncatingIfNeeded: v_sub633)
                                        let v_arrayidx635: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom634), 4)))
                                        let v_value884: Float = try load(v_arrayidx635, Float.self)
                                        let v_sub636: Float = v_value880 - v_value884
                                        let v_sub637: Int32 = v_t6_6 &- 1
                                        let v_idxprom638: Int64 = Int64(truncatingIfNeeded: v_sub637)
                                        let v_arrayidx639: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom638), 4)))
                                        try store(v_arrayidx639, Float(v_sub636))
                                        let v_idxprom640: Int64 = Int64(truncatingIfNeeded: v_t8_2)
                                        let v_arrayidx641: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom640), 4)))
                                        let v_value892: Float = try load(v_arrayidx641, Float.self)
                                        let v_idxprom642: Int64 = Int64(truncatingIfNeeded: v_t9_2)
                                        let v_arrayidx643: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom642), 4)))
                                        let v_value895: Float = try load(v_arrayidx643, Float.self)
                                        let v_add644: Float = v_value892 + v_value895
                                        let v_idxprom645: Int64 = Int64(truncatingIfNeeded: v_t7_4)
                                        let v_arrayidx646: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom645), 4)))
                                        try store(v_arrayidx646, Float(v_add644))
                                        let v_idxprom647: Int64 = Int64(truncatingIfNeeded: v_t9_2)
                                        let v_arrayidx648: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom647), 4)))
                                        let v_value902: Float = try load(v_arrayidx648, Float.self)
                                        let v_idxprom649: Int64 = Int64(truncatingIfNeeded: v_t8_2)
                                        let v_arrayidx650: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom649), 4)))
                                        let v_value905: Float = try load(v_arrayidx650, Float.self)
                                        let v_sub651: Float = v_value902 - v_value905
                                        let v_idxprom652: Int64 = Int64(truncatingIfNeeded: v_t6_6)
                                        let v_arrayidx653: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom652), 4)))
                                        try store(v_arrayidx653, Float(v_sub651))
                                        v_add654 = v_t6_6 &+ v_mul7
                                        v_add655 = v_t7_4 &+ v_mul7
                                        v_add656 = v_t8_2 &+ v_ido
                                        v_add657 = v_t9_2 &+ v_ido
                                        v_inc659 = v_k_10 &+ 1
                                        (v_t6_6, v_t7_4, v_t8_2, v_t9_2, v_k_10) = (v_add654, v_add655, v_add656, v_add657, v_inc659)
                                        continue loop97
                                    } else {
                                        break loop97
                                    }
                                }
                                v_add662 = v_i_7 &+ 2
                                v_i_7 = v_add662
                                continue loop95
                            } else {
                                break loop95
                            }
                        }
                        v_inc665 = v_j_10 &+ 1
                        (v_t5_6, v_t4_8, v_t3_8, v_t1_12, v_j_10) = (v_sub606, v_add605, v_add604, v_add603, v_inc665)
                        continue loop93
                    } else {
                        break loop93
                    }
                }
            } else {
                v_sub519 = 0 &- v_ido
                v_mul520 = v_ip &* v_mul
                (v_t5_5, v_t4_7, v_t3_7, v_t1_11, v_j_9) = (v_mul520, 0, 0, v_sub519, 1)
                loop85: while true {
                    let v_cmp522: Bool = v_j_9 < v_shr
                    if v_cmp522 {
                        v_add525 = v_t1_11 &+ v_shl
                        v_add526 = v_t3_7 &+ v_shl
                        v_add527 = v_t4_7 &+ v_mul
                        v_sub528 = v_t5_5 &- v_mul
                        (v_t6_5, v_t7_3, v_t8_1, v_t9_1, v_k_9) = (v_add525, v_add526, v_add527, v_sub528, 0)
                        loop87: while true {
                            let v_cmp530: Bool = v_k_9 < v_l1
                            if v_cmp530 {
                                v_i_6 = 2
                                loop88: while true {
                                    let v_cmp534: Bool = v_i_6 < v_ido
                                    if v_cmp534 {
                                        let v_sub537: Int32 = v_ido &- v_i_6
                                        let v_add538: Int32 = v_i_6 &+ v_t8_1
                                        let v_sub539: Int32 = v_add538 &- 1
                                        let v_idxprom540: Int64 = Int64(truncatingIfNeeded: v_sub539)
                                        let v_arrayidx541: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom540), 4)))
                                        let v_value761: Float = try load(v_arrayidx541, Float.self)
                                        let v_add542: Int32 = v_i_6 &+ v_t9_1
                                        let v_sub543: Int32 = v_add542 &- 1
                                        let v_idxprom544: Int64 = Int64(truncatingIfNeeded: v_sub543)
                                        let v_arrayidx545: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom544), 4)))
                                        let v_value766: Float = try load(v_arrayidx545, Float.self)
                                        let v_add546: Float = v_value761 + v_value766
                                        let v_add547: Int32 = v_i_6 &+ v_t7_3
                                        let v_sub548: Int32 = v_add547 &- 1
                                        let v_idxprom549: Int64 = Int64(truncatingIfNeeded: v_sub548)
                                        let v_arrayidx550: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom549), 4)))
                                        try store(v_arrayidx550, Float(v_add546))
                                        let v_add551: Int32 = v_i_6 &+ v_t8_1
                                        let v_sub552: Int32 = v_add551 &- 1
                                        let v_idxprom553: Int64 = Int64(truncatingIfNeeded: v_sub552)
                                        let v_arrayidx554: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom553), 4)))
                                        let v_value777: Float = try load(v_arrayidx554, Float.self)
                                        let v_add555: Int32 = v_i_6 &+ v_t9_1
                                        let v_sub556: Int32 = v_add555 &- 1
                                        let v_idxprom557: Int64 = Int64(truncatingIfNeeded: v_sub556)
                                        let v_arrayidx558: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom557), 4)))
                                        let v_value782: Float = try load(v_arrayidx558, Float.self)
                                        let v_sub559: Float = v_value777 - v_value782
                                        let v_add560: Int32 = v_sub537 &+ v_t6_5
                                        let v_sub561: Int32 = v_add560 &- 1
                                        let v_idxprom562: Int64 = Int64(truncatingIfNeeded: v_sub561)
                                        let v_arrayidx563: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom562), 4)))
                                        try store(v_arrayidx563, Float(v_sub559))
                                        let v_add564: Int32 = v_i_6 &+ v_t8_1
                                        let v_idxprom565: Int64 = Int64(truncatingIfNeeded: v_add564)
                                        let v_arrayidx566: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom565), 4)))
                                        let v_value792: Float = try load(v_arrayidx566, Float.self)
                                        let v_add567: Int32 = v_i_6 &+ v_t9_1
                                        let v_idxprom568: Int64 = Int64(truncatingIfNeeded: v_add567)
                                        let v_arrayidx569: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom568), 4)))
                                        let v_value796: Float = try load(v_arrayidx569, Float.self)
                                        let v_add570: Float = v_value792 + v_value796
                                        let v_add571: Int32 = v_i_6 &+ v_t7_3
                                        let v_idxprom572: Int64 = Int64(truncatingIfNeeded: v_add571)
                                        let v_arrayidx573: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom572), 4)))
                                        try store(v_arrayidx573, Float(v_add570))
                                        let v_add574: Int32 = v_i_6 &+ v_t9_1
                                        let v_idxprom575: Int64 = Int64(truncatingIfNeeded: v_add574)
                                        let v_arrayidx576: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom575), 4)))
                                        let v_value805: Float = try load(v_arrayidx576, Float.self)
                                        let v_add577: Int32 = v_i_6 &+ v_t8_1
                                        let v_idxprom578: Int64 = Int64(truncatingIfNeeded: v_add577)
                                        let v_arrayidx579: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom578), 4)))
                                        let v_value809: Float = try load(v_arrayidx579, Float.self)
                                        let v_sub580: Float = v_value805 - v_value809
                                        let v_add581: Int32 = v_sub537 &+ v_t6_5
                                        let v_idxprom582: Int64 = Int64(truncatingIfNeeded: v_add581)
                                        let v_arrayidx583: Int64 = try displaced(v_cc, addOffset(0, scaled(Int64(v_idxprom582), 4)))
                                        try store(v_arrayidx583, Float(v_sub580))
                                        v_add585 = v_i_6 &+ 2
                                        v_i_6 = v_add585
                                        continue loop88
                                    } else {
                                        break loop88
                                    }
                                }
                                v_add587 = v_t6_5 &+ v_mul7
                                v_add588 = v_t7_3 &+ v_mul7
                                v_add589 = v_t8_1 &+ v_ido
                                v_add590 = v_t9_1 &+ v_ido
                                v_inc592 = v_k_9 &+ 1
                                (v_t6_5, v_t7_3, v_t8_1, v_t9_1, v_k_9) = (v_add587, v_add588, v_add589, v_add590, v_inc592)
                                continue loop87
                            } else {
                                break loop87
                            }
                        }
                        v_inc595 = v_j_9 &+ 1
                        (v_t5_5, v_t4_7, v_t3_7, v_t1_11, v_j_9) = (v_sub528, v_add527, v_add526, v_add525, v_inc595)
                        continue loop85
                    } else {
                        break loop85
                    }
                }
            }
        }
        return
    }

    func port_drft_backward(_ v_l: Int64, _ v_data: Int64) throws -> Void {
        let v_n: Int64 = try displaced(v_l, 0)
        let v_value3: Int32 = try load(v_n, Int32.self)
        let v_cmp: Bool = v_value3 == 1
        if v_cmp {
        } else {
            let v_n1: Int64 = try displaced(v_l, 0)
            let v_value10: Int32 = try load(v_n1, Int32.self)
            let v_trigcache: Int64 = try displaced(v_l, 8)
            let v_value12: Int64 = try load(v_trigcache, Int64.self)
            let v_trigcache2: Int64 = try displaced(v_l, 8)
            let v_value14: Int64 = try load(v_trigcache2, Int64.self)
            let v_n3: Int64 = try displaced(v_l, 0)
            let v_value16: Int32 = try load(v_n3, Int32.self)
            let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value16)
            let v_add_ptr: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idx_ext), 4)))
            let v_splitcache: Int64 = try displaced(v_l, 16)
            let v_value20: Int64 = try load(v_splitcache, Int64.self)
            try port_drftb1(v_value10, v_data, v_value12, v_add_ptr, v_value20)
        }
        return
    }

    func port_drft_clear(_ v_l: Int64) throws -> Void {
        let v_tobool: Bool = v_l != 0
        if v_tobool {
            let v_trigcache: Int64 = try displaced(v_l, 8)
            let v_value7: Int64 = try load(v_trigcache, Int64.self)
            let v_tobool1: Bool = v_value7 != 0
            if v_tobool1 {
                let v_trigcache3: Int64 = try displaced(v_l, 8)
                let v_value13: Int64 = try load(v_trigcache3, Int64.self)
                try port_free(v_value13)
            } else {
            }
            let v_splitcache: Int64 = try displaced(v_l, 16)
            let v_value18: Int64 = try load(v_splitcache, Int64.self)
            let v_tobool4: Bool = v_value18 != 0
            if v_tobool4 {
                let v_splitcache6: Int64 = try displaced(v_l, 16)
                let v_value24: Int64 = try load(v_splitcache6, Int64.self)
                try port_free(v_value24)
            } else {
            }
            try port_llvm_memset_p0_i64(v_l, 0, 24, false)
        } else {
        }
        return
    }

    func port_drft_forward(_ v_l: Int64, _ v_data: Int64) throws -> Void {
        let v_n: Int64 = try displaced(v_l, 0)
        let v_value3: Int32 = try load(v_n, Int32.self)
        let v_cmp: Bool = v_value3 == 1
        if v_cmp {
        } else {
            let v_n1: Int64 = try displaced(v_l, 0)
            let v_value10: Int32 = try load(v_n1, Int32.self)
            let v_trigcache: Int64 = try displaced(v_l, 8)
            let v_value12: Int64 = try load(v_trigcache, Int64.self)
            let v_trigcache2: Int64 = try displaced(v_l, 8)
            let v_value14: Int64 = try load(v_trigcache2, Int64.self)
            let v_n3: Int64 = try displaced(v_l, 0)
            let v_value16: Int32 = try load(v_n3, Int32.self)
            let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value16)
            let v_add_ptr: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_idx_ext), 4)))
            let v_splitcache: Int64 = try displaced(v_l, 16)
            let v_value20: Int64 = try load(v_splitcache, Int64.self)
            try port_drftf1(v_value10, v_data, v_value12, v_add_ptr, v_value20)
        }
        return
    }

    func port_drft_init(_ v_l: Int64, _ v_n: Int32) throws -> Void {
        let v_n1: Int64 = try displaced(v_l, 0)
        try store(v_n1, Int32(v_n))
        let v_mul: Int32 = 3 &* v_n
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_mul)
        let v_call: Int64 = try port_calloc(v_conv, 4)
        let v_trigcache: Int64 = try displaced(v_l, 8)
        try store(v_trigcache, Int64(v_call))
        let v_call2: Int64 = try port_calloc(32, 4)
        let v_splitcache: Int64 = try displaced(v_l, 16)
        try store(v_splitcache, Int64(v_call2))
        let v_trigcache3: Int64 = try displaced(v_l, 8)
        let v_value14: Int64 = try load(v_trigcache3, Int64.self)
        let v_splitcache4: Int64 = try displaced(v_l, 16)
        let v_value16: Int64 = try load(v_splitcache4, Int64.self)
        try port_fdrffti(v_n, v_value14, v_value16)
        return
    }

    func port_drftb1(_ v_n: Int32, _ v_c: Int64, _ v_ch: Int64, _ v_wa: Int64, _ v_ifac: Int64) throws -> Void {
        var v_add4: Int32 = 0
        var v_add42: Int32 = 0
        var v_add5: Int32 = 0
        var v_add76: Int32 = 0
        var v_div: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc88: Int32 = 0
        var v_iw_0: Int32 = 0
        var v_k1_0: Int32 = 0
        var v_l1_0: Int32 = 0
        var v_mul: Int32 = 0
        var v_mul2: Int32 = 0
        var v_na_0: Int32 = 0
        var v_na_2: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_sub: Int32 = 0
        var v_sub38: Int32 = 0
        var v_sub59: Int32 = 0
        var v_value26: Int32 = 0
        var v_value6: Int32 = 0
        let v_arrayidx: Int64 = try displaced(v_ifac, 4)
        v_value6 = try load(v_arrayidx, Int32.self)
        (v_na_0, v_iw_0, v_l1_0, v_k1_0) = (0, 1, 1, 0)
        loop1: while true {
            let v_cmp: Bool = v_k1_0 < v_value6
            if v_cmp {
                let v_add: Int32 = v_k1_0 &+ 2
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx1: Int64 = try displaced(v_ifac, addOffset(0, scaled(Int64(v_idxprom), 4)))
                v_value26 = try load(v_arrayidx1, Int32.self)
                v_mul = v_value26 &* v_l1_0
                v_div = try signedDivision(v_n, v_mul, remainder: false)
                v_mul2 = v_div &* v_l1_0
                switch v_value26 {
                case 4:
                    v_add4 = v_iw_0 &+ v_div
                    v_add5 = v_add4 &+ v_div
                    let v_cmp6: Bool = v_na_0 != 0
                    if v_cmp6 {
                        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                        let v_add_ptr8: Int64 = try displaced(v_add_ptr, -4)
                        let v_idx_ext9: Int64 = Int64(truncatingIfNeeded: v_add4)
                        let v_add_ptr10: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext9), 4)))
                        let v_add_ptr11: Int64 = try displaced(v_add_ptr10, -4)
                        let v_idx_ext12: Int64 = Int64(truncatingIfNeeded: v_add5)
                        let v_add_ptr13: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext12), 4)))
                        let v_add_ptr14: Int64 = try displaced(v_add_ptr13, -4)
                        try port_dradb4(v_div, v_l1_0, v_ch, v_c, v_add_ptr8, v_add_ptr11, v_add_ptr14)
                    } else {
                        let v_idx_ext15: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr16: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext15), 4)))
                        let v_add_ptr17: Int64 = try displaced(v_add_ptr16, -4)
                        let v_idx_ext18: Int64 = Int64(truncatingIfNeeded: v_add4)
                        let v_add_ptr19: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext18), 4)))
                        let v_add_ptr20: Int64 = try displaced(v_add_ptr19, -4)
                        let v_idx_ext21: Int64 = Int64(truncatingIfNeeded: v_add5)
                        let v_add_ptr22: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext21), 4)))
                        let v_add_ptr23: Int64 = try displaced(v_add_ptr22, -4)
                        try port_dradb4(v_div, v_l1_0, v_c, v_ch, v_add_ptr17, v_add_ptr20, v_add_ptr23)
                    }
                    v_sub = 1 &- v_na_0
                    v_na_2 = v_sub
                case 2:
                    let v_cmp28: Bool = v_na_0 != 0
                    if v_cmp28 {
                        let v_idx_ext30: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr31: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext30), 4)))
                        let v_add_ptr32: Int64 = try displaced(v_add_ptr31, -4)
                        try port_dradb2(v_div, v_l1_0, v_ch, v_c, v_add_ptr32)
                    } else {
                        let v_idx_ext34: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr35: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext34), 4)))
                        let v_add_ptr36: Int64 = try displaced(v_add_ptr35, -4)
                        try port_dradb2(v_div, v_l1_0, v_c, v_ch, v_add_ptr36)
                    }
                    v_sub38 = 1 &- v_na_0
                    v_na_2 = v_sub38
                case 3:
                    v_add42 = v_iw_0 &+ v_div
                    let v_cmp43: Bool = v_na_0 != 0
                    if v_cmp43 {
                        let v_idx_ext45: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr46: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext45), 4)))
                        let v_add_ptr47: Int64 = try displaced(v_add_ptr46, -4)
                        let v_idx_ext48: Int64 = Int64(truncatingIfNeeded: v_add42)
                        let v_add_ptr49: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext48), 4)))
                        let v_add_ptr50: Int64 = try displaced(v_add_ptr49, -4)
                        try port_dradb3(v_div, v_l1_0, v_ch, v_c, v_add_ptr47, v_add_ptr50)
                    } else {
                        let v_idx_ext52: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr53: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext52), 4)))
                        let v_add_ptr54: Int64 = try displaced(v_add_ptr53, -4)
                        let v_idx_ext55: Int64 = Int64(truncatingIfNeeded: v_add42)
                        let v_add_ptr56: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext55), 4)))
                        let v_add_ptr57: Int64 = try displaced(v_add_ptr56, -4)
                        try port_dradb3(v_div, v_l1_0, v_c, v_ch, v_add_ptr54, v_add_ptr57)
                    }
                    v_sub59 = 1 &- v_na_0
                    v_na_2 = v_sub59
                default:
                    let v_cmp60: Bool = v_na_0 != 0
                    if v_cmp60 {
                        let v_idx_ext62: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr63: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext62), 4)))
                        let v_add_ptr64: Int64 = try displaced(v_add_ptr63, -4)
                        try port_dradbg(v_div, v_value26, v_l1_0, v_mul2, v_ch, v_ch, v_ch, v_c, v_c, v_add_ptr64)
                    } else {
                        let v_idx_ext66: Int64 = Int64(truncatingIfNeeded: v_iw_0)
                        let v_add_ptr67: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext66), 4)))
                        let v_add_ptr68: Int64 = try displaced(v_add_ptr67, -4)
                        try port_dradbg(v_div, v_value26, v_l1_0, v_mul2, v_c, v_c, v_c, v_ch, v_ch, v_add_ptr68)
                    }
                    let v_cmp70: Bool = v_div == 1
                    let v_sub72: Int32 = 1 &- v_na_0
                    v_spec_select = v_cmp70 ? v_sub72 : v_na_0
                    v_na_2 = v_spec_select
                }
                let v_sub74: Int32 = v_value26 &- 1
                let v_mul75: Int32 = v_sub74 &* v_div
                v_add76 = v_iw_0 &+ v_mul75
                v_inc = v_k1_0 &+ 1
                (v_na_0, v_iw_0, v_l1_0, v_k1_0) = (v_na_2, v_add76, v_mul, v_inc)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_cmp77: Bool = v_na_0 == 0
        if v_cmp77 {
        } else {
            v_i_0 = 0
            loop21: while true {
                let v_cmp81: Bool = v_i_0 < v_n
                if v_cmp81 {
                    let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx84: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom83), 4)))
                    let v_value143: Float = try load(v_arrayidx84, Float.self)
                    let v_idxprom85: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx86: Int64 = try displaced(v_c, addOffset(0, scaled(Int64(v_idxprom85), 4)))
                    try store(v_arrayidx86, Float(v_value143))
                    v_inc88 = v_i_0 &+ 1
                    v_i_0 = v_inc88
                    continue loop21
                } else {
                    break loop21
                }
            }
        }
        return
    }

    func port_drftf1(_ v_n: Int32, _ v_c: Int64, _ v_ch: Int64, _ v_wa: Int64, _ v_ifac: Int64) throws -> Void {
        var v_add8: Int32 = 0
        var v_add9: Int32 = 0
        var v_div: Int32 = 0
        var v_div2: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc65: Int32 = 0
        var v_iw_0: Int32 = 0
        var v_k1_0: Int32 = 0
        var v_l2_0: Int32 = 0
        var v_mul: Int32 = 0
        var v_na_0: Int32 = 0
        var v_na_2: Int32 = 0
        var v_sub5: Int32 = 0
        var v_sub6: Int32 = 0
        var v_value27: Int32 = 0
        var v_value6: Int32 = 0
        let v_arrayidx: Int64 = try displaced(v_ifac, 4)
        v_value6 = try load(v_arrayidx, Int32.self)
        (v_iw_0, v_na_0, v_l2_0, v_k1_0) = (v_n, 1, v_n, 0)
        loop1: while true {
            let v_cmp: Bool = v_k1_0 < v_value6
            if v_cmp {
                let v_sub: Int32 = v_value6 &- v_k1_0
                let v_add: Int32 = v_sub &+ 1
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx1: Int64 = try displaced(v_ifac, addOffset(0, scaled(Int64(v_idxprom), 4)))
                v_value27 = try load(v_arrayidx1, Int32.self)
                v_div = try signedDivision(v_l2_0, v_value27, remainder: false)
                v_div2 = try signedDivision(v_n, v_l2_0, remainder: false)
                v_mul = v_div2 &* v_div
                let v_sub3: Int32 = v_value27 &- 1
                let v_mul4: Int32 = v_sub3 &* v_div2
                v_sub5 = v_iw_0 &- v_mul4
                v_sub6 = 1 &- v_na_0
                switch v_value27 {
                case 4:
                    v_add8 = v_sub5 &+ v_div2
                    v_add9 = v_add8 &+ v_div2
                    let v_cmp10: Bool = v_sub6 != 0
                    if v_cmp10 {
                        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_sub5)
                        let v_add_ptr: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                        let v_add_ptr12: Int64 = try displaced(v_add_ptr, -4)
                        let v_idx_ext13: Int64 = Int64(truncatingIfNeeded: v_add8)
                        let v_add_ptr14: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext13), 4)))
                        let v_add_ptr15: Int64 = try displaced(v_add_ptr14, -4)
                        let v_idx_ext16: Int64 = Int64(truncatingIfNeeded: v_add9)
                        let v_add_ptr17: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext16), 4)))
                        let v_add_ptr18: Int64 = try displaced(v_add_ptr17, -4)
                        try port_dradf4(v_div2, v_div, v_ch, v_c, v_add_ptr12, v_add_ptr15, v_add_ptr18)
                        v_na_2 = v_sub6
                    } else {
                        let v_idx_ext19: Int64 = Int64(truncatingIfNeeded: v_sub5)
                        let v_add_ptr20: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext19), 4)))
                        let v_add_ptr21: Int64 = try displaced(v_add_ptr20, -4)
                        let v_idx_ext22: Int64 = Int64(truncatingIfNeeded: v_add8)
                        let v_add_ptr23: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext22), 4)))
                        let v_add_ptr24: Int64 = try displaced(v_add_ptr23, -4)
                        let v_idx_ext25: Int64 = Int64(truncatingIfNeeded: v_add9)
                        let v_add_ptr26: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext25), 4)))
                        let v_add_ptr27: Int64 = try displaced(v_add_ptr26, -4)
                        try port_dradf4(v_div2, v_div, v_c, v_ch, v_add_ptr21, v_add_ptr24, v_add_ptr27)
                        v_na_2 = v_sub6
                    }
                case 2:
                    let v_cmp32: Bool = v_sub6 != 0
                    if v_cmp32 {
                        let v_idx_ext38: Int64 = Int64(truncatingIfNeeded: v_sub5)
                        let v_add_ptr39: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext38), 4)))
                        let v_add_ptr40: Int64 = try displaced(v_add_ptr39, -4)
                        try port_dradf2(v_div2, v_div, v_ch, v_c, v_add_ptr40)
                        v_na_2 = v_sub6
                    } else {
                        let v_idx_ext35: Int64 = Int64(truncatingIfNeeded: v_sub5)
                        let v_add_ptr36: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext35), 4)))
                        let v_add_ptr37: Int64 = try displaced(v_add_ptr36, -4)
                        try port_dradf2(v_div2, v_div, v_c, v_ch, v_add_ptr37)
                        v_na_2 = v_sub6
                    }
                default:
                    let v_cmp41: Bool = v_div2 == 1
                    let v_sub43: Int32 = 1 &- v_sub6
                    let v_spec_select: Int32 = v_cmp41 ? v_sub43 : v_sub6
                    let v_cmp45: Bool = v_spec_select != 0
                    if v_cmp45 {
                        let v_idx_ext51: Int64 = Int64(truncatingIfNeeded: v_sub5)
                        let v_add_ptr52: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext51), 4)))
                        let v_add_ptr53: Int64 = try displaced(v_add_ptr52, -4)
                        try port_dradfg(v_div2, v_value27, v_div, v_mul, v_ch, v_ch, v_ch, v_c, v_c, v_add_ptr53)
                        v_na_2 = 0
                    } else {
                        let v_idx_ext48: Int64 = Int64(truncatingIfNeeded: v_sub5)
                        let v_add_ptr49: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idx_ext48), 4)))
                        let v_add_ptr50: Int64 = try displaced(v_add_ptr49, -4)
                        try port_dradfg(v_div2, v_value27, v_div, v_mul, v_c, v_c, v_c, v_ch, v_ch, v_add_ptr50)
                        v_na_2 = 1
                    }
                }
                v_inc = v_k1_0 &+ 1
                (v_iw_0, v_na_0, v_l2_0, v_k1_0) = (v_sub5, v_na_2, v_div, v_inc)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_cmp54: Bool = v_na_0 == 1
        if v_cmp54 {
        } else {
            v_i_0 = 0
            loop14: while true {
                let v_cmp58: Bool = v_i_0 < v_n
                if v_cmp58 {
                    let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx61: Int64 = try displaced(v_ch, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                    let v_value111: Float = try load(v_arrayidx61, Float.self)
                    let v_idxprom62: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx63: Int64 = try displaced(v_c, addOffset(0, scaled(Int64(v_idxprom62), 4)))
                    try store(v_arrayidx63, Float(v_value111))
                    v_inc65 = v_i_0 &+ 1
                    v_i_0 = v_inc65
                    continue loop14
                } else {
                    break loop14
                }
            }
        }
        return
    }

    func port_drfti1(_ v_n: Int32, _ v_wa: Int64, _ v_ifac: Int64) throws -> Void {
        var v_add: Int32 = 0
        var v_add49: Int32 = 0
        var v_add56: Float = 0
        var v_add70: Int32 = 0
        var v_add72: Int32 = 0
        var v_div: Int32 = 0
        var v_div29: Float = 0
        var v_div43: Int32 = 0
        var v_fi_0: Float = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_ii_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc22: Int32 = 0
        var v_inc4: Int32 = 0
        var v_inc66: Int32 = 0
        var v_inc74: Int32 = 0
        var v_inc77: Int32 = 0
        var v_is_0: Int32 = 0
        var v_is_1: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_k1_0: Int32 = 0
        var v_l1_0: Int32 = 0
        var v_ld_0: Int32 = 0
        var v_mul42: Int32 = 0
        var v_mul51: Float = 0
        var v_nf_0: Int32 = 0
        var v_nf_1: Int32 = 0
        var v_nl_0: Int32 = 0
        var v_nl_1: Int32 = 0
        var v_ntry_0: Int32 = 0
        var v_ntry_1: Int32 = 0
        var v_sub30: Int32 = 0
        var v_sub44: Int32 = 0
        var v_value21: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                (v_j_0, v_ntry_0, v_nl_0, v_nf_0) = (-1, 0, v_n, 0)
                block = 1
                continue
            case 1: // L101
                v_inc = v_j_0 &+ 1
                let v_cmp: Bool = v_inc < 4
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // if.then
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_inc)
                let v_arrayidx: Int64 = try displaced((tableBase + 25920), addOffset(0, scaled(Int64(v_idxprom), 4)))
                v_value21 = try load(v_arrayidx, Int32.self)
                v_ntry_1 = v_value21
                block = 4
                continue
            case 3: // if.else
                v_add = v_ntry_0 &+ 2
                v_ntry_1 = v_add
                block = 4
                continue
            case 4: // if.end
                (v_nl_1, v_nf_1) = (v_nl_0, v_nf_0)
                block = 5
                continue
            case 5: // L104
                v_div = try signedDivision(v_nl_1, v_ntry_1, remainder: false)
                let v_mul: Int32 = v_ntry_1 &* v_div
                let v_sub: Int32 = v_nl_1 &- v_mul
                let v_cmp1: Bool = v_sub != 0
                if v_cmp1 {
                    (v_j_0, v_ntry_0, v_nl_0, v_nf_0) = (v_inc, v_ntry_1, v_nl_1, v_nf_1)
                    block = 1
                    continue
                }
                block = 6
                continue
            case 6: // if.end3
                v_inc4 = v_nf_1 &+ 1
                let v_add5: Int32 = v_inc4 &+ 1
                let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_add5)
                let v_arrayidx7: Int64 = try displaced(v_ifac, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                try store(v_arrayidx7, Int32(v_ntry_1))
                let v_cmp8: Bool = v_ntry_1 != 2
                let v_cmp11: Bool = v_inc4 == 1
                let v_or_cond: Bool = v_cmp8 || v_cmp11
                if v_or_cond {
                    block = 10
                    continue
                }
                v_i_0 = 1
                block = 7
                continue
            case 7: // for.cond
                let v_cmp14: Bool = v_i_0 < v_inc4
                if v_cmp14 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // for.body
                let v_sub15: Int32 = v_inc4 &- v_i_0
                let v_add16: Int32 = v_sub15 &+ 1
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_add16)
                let v_arrayidx18: Int64 = try displaced(v_ifac, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                let v_value54: Int32 = try load(v_arrayidx18, Int32.self)
                let v_add19: Int32 = v_add16 &+ 1
                let v_idxprom20: Int64 = Int64(truncatingIfNeeded: v_add19)
                let v_arrayidx21: Int64 = try displaced(v_ifac, addOffset(0, scaled(Int64(v_idxprom20), 4)))
                try store(v_arrayidx21, Int32(v_value54))
                v_inc22 = v_i_0 &+ 1
                v_i_0 = v_inc22
                block = 7
                continue
            case 9: // for.end
                let v_arrayidx23: Int64 = try displaced(v_ifac, 8)
                try store(v_arrayidx23, Int32(2))
                block = 10
                continue
            case 10: // L107
                let v_cmp24: Bool = v_div != 1
                if v_cmp24 {
                    (v_nl_1, v_nf_1) = (v_div, v_inc4)
                    block = 5
                    continue
                }
                block = 11
                continue
            case 11: // if.end26
                let v_arrayidx27: Int64 = try displaced(v_ifac, 0)
                try store(v_arrayidx27, Int32(v_n))
                let v_arrayidx28: Int64 = try displaced(v_ifac, 4)
                try store(v_arrayidx28, Int32(v_inc4))
                let v_value70: Float = try load((tableBase + 25936), Float.self)
                let v_conv: Float = Float(v_n)
                v_div29 = v_value70 / v_conv
                v_sub30 = v_inc4 &- 1
                let v_cmp31: Bool = v_sub30 == 0
                if v_cmp31 {
                    block = 20
                    continue
                }
                (v_l1_0, v_is_0, v_k1_0) = (1, 0, 0)
                block = 12
                continue
            case 12: // for.cond35
                let v_cmp36: Bool = v_k1_0 < v_sub30
                if v_cmp36 {
                    block = 13
                    continue
                }
                block = 20
                continue
            case 13: // for.body38
                let v_add39: Int32 = v_k1_0 &+ 2
                let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_add39)
                let v_arrayidx41: Int64 = try displaced(v_ifac, addOffset(0, scaled(Int64(v_idxprom40), 4)))
                let v_value91: Int32 = try load(v_arrayidx41, Int32.self)
                v_mul42 = v_l1_0 &* v_value91
                v_div43 = try signedDivision(v_n, v_mul42, remainder: false)
                v_sub44 = v_value91 &- 1
                (v_ld_0, v_is_1, v_j_1) = (0, v_is_0, 0)
                block = 14
                continue
            case 14: // for.cond45
                let v_cmp46: Bool = v_j_1 < v_sub44
                if v_cmp46 {
                    block = 15
                    continue
                }
                block = 19
                continue
            case 15: // for.body48
                v_add49 = v_ld_0 &+ v_l1_0
                let v_conv50: Float = Float(v_add49)
                v_mul51 = v_conv50 * v_div29
                (v_ii_0, v_i_1, v_fi_0) = (2, v_is_1, Float(bitPattern: 0))
                block = 16
                continue
            case 16: // for.cond52
                let v_cmp53: Bool = v_ii_0 < v_div43
                if v_cmp53 {
                    block = 17
                    continue
                }
                block = 18
                continue
            case 17: // for.body55
                v_add56 = v_fi_0 + Float(bitPattern: 1065353216)
                let v_mul57: Float = v_add56 * v_mul51
                let v_conv58: Double = Double(v_mul57)
                let v_call: Double = try port_cos(v_conv58)
                let v_conv59: Float = Float(v_call)
                let v_inc60: Int32 = v_i_1 &+ 1
                let v_idxprom61: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx62: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom61), 4)))
                try store(v_arrayidx62, Float(v_conv59))
                let v_conv63: Double = Double(v_mul57)
                let v_call64: Double = try port_sin(v_conv63)
                let v_conv65: Float = Float(v_call64)
                v_inc66 = v_inc60 &+ 1
                let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_inc60)
                let v_arrayidx68: Int64 = try displaced(v_wa, addOffset(0, scaled(Int64(v_idxprom67), 4)))
                try store(v_arrayidx68, Float(v_conv65))
                v_add70 = v_ii_0 &+ 2
                (v_ii_0, v_i_1, v_fi_0) = (v_add70, v_inc66, v_add56)
                block = 16
                continue
            case 18: // for.end71
                v_add72 = v_is_1 &+ v_div43
                v_inc74 = v_j_1 &+ 1
                (v_ld_0, v_is_1, v_j_1) = (v_add49, v_add72, v_inc74)
                block = 14
                continue
            case 19: // for.inc76
                v_inc77 = v_k1_0 &+ 1
                (v_l1_0, v_is_0, v_k1_0) = (v_mul42, v_is_1, v_inc77)
                block = 12
                continue
            case 20: // for.end78
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_fdrffti(_ v_n: Int32, _ v_wsave: Int64, _ v_ifac: Int64) throws -> Void {
        let v_cmp: Bool = v_n == 1
        if v_cmp {
        } else {
            let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_n)
            let v_add_ptr: Int64 = try displaced(v_wsave, addOffset(0, scaled(Int64(v_idx_ext), 4)))
            try port_drfti1(v_n, v_add_ptr, v_ifac)
        }
        return
    }
}
