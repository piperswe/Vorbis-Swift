// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/window.c
extension Kernel {
    func port__vorbis_apply_window(_ v_d: Int64, _ v_winno: Int64, _ v_blocksizes: Int64, _ v_lW: Int32, _ v_W: Int32, _ v_nW: Int32) throws -> Void {
        var v_add: Int64 = 0
        var v_add26: Int64 = 0
        var v_conv43: Int32 = 0
        var v_conv46: Int32 = 0
        var v_dec: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc40: Int32 = 0
        var v_inc41: Int32 = 0
        var v_inc58: Int32 = 0
        var v_inc68: Int32 = 0
        var v_p_0: Int32 = 0
        var v_p_1: Int32 = 0
        var v_sub: Int64 = 0
        var v_sub24: Int64 = 0
        var v_value15: Int64 = 0
        var v_value21: Int64 = 0
        var v_value24: Int64 = 0
        var v_value30: Int64 = 0
        let v_tobool: Bool = v_W != 0
        let v_lW_: Int32 = v_tobool ? v_lW : 0
        let v_tobool1: Bool = v_W != 0
        let v_cond5: Int32 = v_tobool1 ? v_nW : 0
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_lW_)
        let v_arrayidx: Int64 = try displaced(v_winno, addOffset(0, scaled(Int64(v_idxprom), 4)))
        let v_value12: Int32 = try load(v_arrayidx, Int32.self)
        let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_value12)
        let v_arrayidx7: Int64 = try displaced((tableBase + 591552), addOffset(0, scaled(Int64(v_idxprom6), 8)))
        v_value15 = try load(v_arrayidx7, Int64.self)
        let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_cond5)
        let v_arrayidx9: Int64 = try displaced(v_winno, addOffset(0, scaled(Int64(v_idxprom8), 4)))
        let v_value18: Int32 = try load(v_arrayidx9, Int32.self)
        let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_value18)
        let v_arrayidx11: Int64 = try displaced((tableBase + 591552), addOffset(0, scaled(Int64(v_idxprom10), 8)))
        v_value21 = try load(v_arrayidx11, Int64.self)
        let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_W)
        let v_arrayidx13: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_idxprom12), 8)))
        v_value24 = try load(v_arrayidx13, Int64.self)
        let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_lW_)
        let v_arrayidx15: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_idxprom14), 8)))
        let v_value27: Int64 = try load(v_arrayidx15, Int64.self)
        let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_cond5)
        let v_arrayidx17: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_idxprom16), 8)))
        v_value30 = try load(v_arrayidx17, Int64.self)
        let v_div: Int64 = try signedDivision(v_value24, 4, remainder: false)
        let v_div18: Int64 = try signedDivision(v_value27, 4, remainder: false)
        v_sub = v_div &- v_div18
        let v_div19: Int64 = try signedDivision(v_value27, 2, remainder: false)
        v_add = v_sub &+ v_div19
        let v_div20: Int64 = try signedDivision(v_value24, 2, remainder: false)
        let v_div21: Int64 = try signedDivision(v_value24, 4, remainder: false)
        let v_add22: Int64 = v_div20 &+ v_div21
        let v_div23: Int64 = try signedDivision(v_value30, 4, remainder: false)
        v_sub24 = v_add22 &- v_div23
        let v_div25: Int64 = try signedDivision(v_value30, 2, remainder: false)
        v_add26 = v_sub24 &+ v_div25
        v_i_0 = 0
        loop1: while true {
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_i_0)
            let v_cmp: Bool = v_conv < v_sub
            if v_cmp {
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx29: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom28), 4)))
                try store(v_arrayidx29, Float(Float(bitPattern: 0)))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                (v_i_1, v_p_0) = (v_i_0, 0)
                break loop1
            }
        }
        loop3: while true {
            let v_conv31: Int64 = Int64(truncatingIfNeeded: v_i_1)
            let v_cmp32: Bool = v_conv31 < v_add
            if v_cmp32 {
                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_p_0)
                let v_arrayidx36: Int64 = try displaced(v_value15, addOffset(0, scaled(Int64(v_idxprom35), 4)))
                let v_value68: Float = try load(v_arrayidx36, Float.self)
                let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx38: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom37), 4)))
                let v_value71: Float = try load(v_arrayidx38, Float.self)
                let v_mul: Float = v_value71 * v_value68
                try store(v_arrayidx38, Float(v_mul))
                v_inc40 = v_i_1 &+ 1
                v_inc41 = v_p_0 &+ 1
                (v_i_1, v_p_0) = (v_inc40, v_inc41)
                continue loop3
            } else {
                break loop3
            }
        }
        v_conv43 = Int32(truncatingIfNeeded: v_sub24)
        let v_div44: Int64 = try signedDivision(v_value30, 2, remainder: false)
        let v_sub45: Int64 = v_div44 &- 1
        v_conv46 = Int32(truncatingIfNeeded: v_sub45)
        (v_i_2, v_p_1) = (v_conv43, v_conv46)
        loop6: while true {
            let v_conv48: Int64 = Int64(truncatingIfNeeded: v_i_2)
            let v_cmp49: Bool = v_conv48 < v_add26
            if v_cmp49 {
                let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_p_1)
                let v_arrayidx53: Int64 = try displaced(v_value21, addOffset(0, scaled(Int64(v_idxprom52), 4)))
                let v_value92: Float = try load(v_arrayidx53, Float.self)
                let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx55: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom54), 4)))
                let v_value95: Float = try load(v_arrayidx55, Float.self)
                let v_mul56: Float = v_value95 * v_value92
                try store(v_arrayidx55, Float(v_mul56))
                v_inc58 = v_i_2 &+ 1
                v_dec = v_p_1 &+ -1
                (v_i_2, v_p_1) = (v_inc58, v_dec)
                continue loop6
            } else {
                v_i_3 = v_i_2
                break loop6
            }
        }
        loop8: while true {
            let v_conv61: Int64 = Int64(truncatingIfNeeded: v_i_3)
            let v_cmp62: Bool = v_conv61 < v_value24
            if v_cmp62 {
                let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx66: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                try store(v_arrayidx66, Float(Float(bitPattern: 0)))
                v_inc68 = v_i_3 &+ 1
                v_i_3 = v_inc68
                continue loop8
            } else {
                break loop8
            }
        }
        return
    }

    func port__vorbis_window_get(_ v_n: Int32) throws -> Int64 {
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_n)
        let v_arrayidx: Int64 = try displaced((tableBase + 591552), addOffset(0, scaled(Int64(v_idxprom), 8)))
        let v_value3: Int64 = try load(v_arrayidx, Int64.self)
        return v_value3
    }
}
