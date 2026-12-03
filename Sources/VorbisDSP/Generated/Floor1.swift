// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/floor1.c
extension Kernel {
    func port_accumulate_fit(_ v_flr: Int64, _ v_mdct: Int64, _ v_x0: Int32, _ v_x1: Int32, _ v_a: Int64, _ v_n: Int32, _ v_info: Int64) throws -> Int32 {
        var v_add14: Int32 = 0
        var v_add19: Int32 = 0
        var v_add28: Int32 = 0
        var v_add34: Int32 = 0
        var v_call: Int32 = 0
        var v_conv: Int64 = 0
        var v_conv13: Int32 = 0
        var v_conv17: Int32 = 0
        var v_conv24: Int32 = 0
        var v_conv27: Int32 = 0
        var v_conv32: Int32 = 0
        var v_conv39: Int32 = 0
        var v_i_0: Int64 = 0
        var v_inc: Int32 = 0
        var v_inc40: Int32 = 0
        var v_inc43: Int64 = 0
        var v_na_0: Int32 = 0
        var v_na_2: Int32 = 0
        var v_nb_0: Int32 = 0
        var v_nb_2: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_x2a_0: Int32 = 0
        var v_x2a_2: Int32 = 0
        var v_x2b_0: Int32 = 0
        var v_x2b_2: Int32 = 0
        var v_xa_0: Int32 = 0
        var v_xa_2: Int32 = 0
        var v_xb_0: Int32 = 0
        var v_xb_2: Int32 = 0
        var v_xya_0: Int32 = 0
        var v_xya_2: Int32 = 0
        var v_xyb_0: Int32 = 0
        var v_xyb_2: Int32 = 0
        var v_y2a_0: Int32 = 0
        var v_y2a_2: Int32 = 0
        var v_y2b_0: Int32 = 0
        var v_y2b_2: Int32 = 0
        var v_ya_0: Int32 = 0
        var v_ya_2: Int32 = 0
        var v_yb_0: Int32 = 0
        var v_yb_2: Int32 = 0
        try port_llvm_memset_p0_i64(v_a, 0, 56, false)
        let v_x01: Int64 = try displaced(v_a, 0)
        try store(v_x01, Int32(v_x0))
        let v_x12: Int64 = try displaced(v_a, 4)
        try store(v_x12, Int32(v_x1))
        let v_cmp: Bool = v_x1 >= v_n
        let v_sub: Int32 = v_n &- 1
        v_spec_select = v_cmp ? v_sub : v_x1
        v_conv = Int64(truncatingIfNeeded: v_x0)
        (v_i_0, v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0) = (v_conv, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
        loop1: while true {
            let v_conv3: Int64 = Int64(truncatingIfNeeded: v_spec_select)
            let v_cmp4: Bool = v_i_0 <= v_conv3
            if v_cmp4 {
                let v_add_ptr: Int64 = try displaced(v_flr, addOffset(0, scaled(Int64(v_i_0), 4)))
                v_call = try port_vorbis_dBquant(v_add_ptr)
                let v_tobool: Bool = v_call != 0
                if v_tobool {
                    let v_arrayidx: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_i_0), 4)))
                    let v_value59: Float = try load(v_arrayidx, Float.self)
                    let v_twofitatten: Int64 = try displaced(v_info, 1112)
                    let v_value61: Float = try load(v_twofitatten, Float.self)
                    let v_add: Float = v_value59 + v_value61
                    let v_arrayidx7: Int64 = try displaced(v_flr, addOffset(0, scaled(Int64(v_i_0), 4)))
                    let v_value64: Float = try load(v_arrayidx7, Float.self)
                    let v_cmp8: Bool = v_add >= v_value64
                    if v_cmp8 {
                        let v_conv11: Int64 = Int64(truncatingIfNeeded: v_xa_0)
                        let v_add12: Int64 = v_conv11 &+ v_i_0
                        v_conv13 = Int32(truncatingIfNeeded: v_add12)
                        v_add14 = v_ya_0 &+ v_call
                        let v_mul: Int64 = v_i_0 &* v_i_0
                        let v_conv15: Int64 = Int64(truncatingIfNeeded: v_x2a_0)
                        let v_add16: Int64 = v_conv15 &+ v_mul
                        v_conv17 = Int32(truncatingIfNeeded: v_add16)
                        let v_mul18: Int32 = v_call &* v_call
                        v_add19 = v_y2a_0 &+ v_mul18
                        let v_conv20: Int64 = Int64(truncatingIfNeeded: v_call)
                        let v_mul21: Int64 = v_i_0 &* v_conv20
                        let v_conv22: Int64 = Int64(truncatingIfNeeded: v_xya_0)
                        let v_add23: Int64 = v_conv22 &+ v_mul21
                        v_conv24 = Int32(truncatingIfNeeded: v_add23)
                        v_inc = v_na_0 &+ 1
                        (v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2) = (v_conv13, v_add14, v_conv17, v_add19, v_conv24, v_inc, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0)
                    } else {
                        let v_conv25: Int64 = Int64(truncatingIfNeeded: v_xb_0)
                        let v_add26: Int64 = v_conv25 &+ v_i_0
                        v_conv27 = Int32(truncatingIfNeeded: v_add26)
                        v_add28 = v_yb_0 &+ v_call
                        let v_mul29: Int64 = v_i_0 &* v_i_0
                        let v_conv30: Int64 = Int64(truncatingIfNeeded: v_x2b_0)
                        let v_add31: Int64 = v_conv30 &+ v_mul29
                        v_conv32 = Int32(truncatingIfNeeded: v_add31)
                        let v_mul33: Int32 = v_call &* v_call
                        v_add34 = v_y2b_0 &+ v_mul33
                        let v_conv35: Int64 = Int64(truncatingIfNeeded: v_call)
                        let v_mul36: Int64 = v_i_0 &* v_conv35
                        let v_conv37: Int64 = Int64(truncatingIfNeeded: v_xyb_0)
                        let v_add38: Int64 = v_conv37 &+ v_mul36
                        v_conv39 = Int32(truncatingIfNeeded: v_add38)
                        v_inc40 = v_nb_0 &+ 1
                        (v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2) = (v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_conv27, v_add28, v_conv32, v_add34, v_conv39, v_inc40)
                    }
                } else {
                    (v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2) = (v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0)
                }
                v_inc43 = v_i_0 &+ 1
                (v_i_0, v_xa_0, v_ya_0, v_x2a_0, v_y2a_0, v_xya_0, v_na_0, v_xb_0, v_yb_0, v_x2b_0, v_y2b_0, v_xyb_0, v_nb_0) = (v_inc43, v_xa_2, v_ya_2, v_x2a_2, v_y2a_2, v_xya_2, v_na_2, v_xb_2, v_yb_2, v_x2b_2, v_y2b_2, v_xyb_2, v_nb_2)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_xa44: Int64 = try displaced(v_a, 8)
        try store(v_xa44, Int32(v_xa_0))
        let v_ya45: Int64 = try displaced(v_a, 12)
        try store(v_ya45, Int32(v_ya_0))
        let v_x2a46: Int64 = try displaced(v_a, 16)
        try store(v_x2a46, Int32(v_x2a_0))
        let v_y2a47: Int64 = try displaced(v_a, 20)
        try store(v_y2a47, Int32(v_y2a_0))
        let v_xya48: Int64 = try displaced(v_a, 24)
        try store(v_xya48, Int32(v_xya_0))
        let v_an: Int64 = try displaced(v_a, 28)
        try store(v_an, Int32(v_na_0))
        let v_xb49: Int64 = try displaced(v_a, 32)
        try store(v_xb49, Int32(v_xb_0))
        let v_yb50: Int64 = try displaced(v_a, 36)
        try store(v_yb50, Int32(v_yb_0))
        let v_x2b51: Int64 = try displaced(v_a, 40)
        try store(v_x2b51, Int32(v_x2b_0))
        let v_y2b52: Int64 = try displaced(v_a, 44)
        try store(v_y2b52, Int32(v_y2b_0))
        let v_xyb53: Int64 = try displaced(v_a, 48)
        try store(v_xyb53, Int32(v_xyb_0))
        let v_bn: Int64 = try displaced(v_a, 52)
        try store(v_bn, Int32(v_nb_0))
        return v_na_0
    }

    func port_fit_line(_ v_a: Int64, _ v_fits: Int32, _ v_y0: Int64, _ v_y1: Int64, _ v_info: Int64) throws -> Int32 {
        var v_add102: Double = 0
        var v_add108: Double = 0
        var v_add25: Double = 0
        var v_add35: Double = 0
        var v_add45: Double = 0
        var v_add55: Double = 0
        var v_add65: Double = 0
        var v_add76: Double = 0
        var v_add80: Double = 0
        var v_add82: Double = 0
        var v_add85: Double = 0
        var v_add88: Double = 0
        var v_add91: Double = 0
        var v_add97: Double = 0
        var v_add99: Double = 0
        var v_bn_0: Double = 0
        var v_bn_1: Double = 0
        var v_bn_2: Double = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc109: Double = 0
        var v_inc92: Double = 0
        var v_retval_0: Int32 = 0
        var v_sub113: Double = 0
        var v_value12: Int32 = 0
        var v_value7: Int32 = 0
        var v_x2b_0: Double = 0
        var v_x2b_1: Double = 0
        var v_x2b_2: Double = 0
        var v_xb_0: Double = 0
        var v_xb_1: Double = 0
        var v_xb_2: Double = 0
        var v_xyb_0: Double = 0
        var v_xyb_1: Double = 0
        var v_xyb_2: Double = 0
        var v_y2b_0: Double = 0
        var v_y2b_1: Double = 0
        var v_yb_0: Double = 0
        var v_yb_1: Double = 0
        var v_yb_2: Double = 0
        let v_arrayidx: Int64 = try displaced(v_a, 0)
        let v_x01: Int64 = try displaced(v_arrayidx, 0)
        v_value7 = try load(v_x01, Int32.self)
        let v_sub: Int32 = v_fits &- 1
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_sub)
        let v_arrayidx2: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom), 56)))
        let v_x13: Int64 = try displaced(v_arrayidx2, 4)
        v_value12 = try load(v_x13, Int32.self)
        (v_bn_0, v_i_0, v_xyb_0, v_y2b_0, v_x2b_0, v_yb_0, v_xb_0) = (Double(bitPattern: 0), 0, Double(bitPattern: 0), Double(bitPattern: 0), Double(bitPattern: 0), Double(bitPattern: 0), Double(bitPattern: 0))
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_fits
            if v_cmp {
                let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx5: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom4), 56)))
                let v_bn6: Int64 = try displaced(v_arrayidx5, 52)
                let v_value37: Int32 = try load(v_bn6, Int32.self)
                let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx8: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom7), 56)))
                let v_an: Int64 = try displaced(v_arrayidx8, 28)
                let v_value41: Int32 = try load(v_an, Int32.self)
                let v_add: Int32 = v_value37 &+ v_value41
                let v_conv: Float = Float(v_add)
                let v_twofitweight: Int64 = try displaced(v_info, 1108)
                let v_value45: Float = try load(v_twofitweight, Float.self)
                let v_mul: Float = v_conv * v_value45
                let v_idxprom9: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx10: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom9), 56)))
                let v_an11: Int64 = try displaced(v_arrayidx10, 28)
                let v_value50: Int32 = try load(v_an11, Int32.self)
                let v_add12: Int32 = v_value50 &+ 1
                let v_conv13: Float = Float(v_add12)
                let v_div: Float = v_mul / v_conv13
                let v_conv14: Double = Double(v_div)
                let v_add15: Double = v_conv14 + Double(bitPattern: 4607182418800017408)
                let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx17: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom16), 56)))
                let v_xb18: Int64 = try displaced(v_arrayidx17, 32)
                let v_value59: Int32 = try load(v_xb18, Int32.self)
                let v_conv19: Double = Double(v_value59)
                let v_idxprom20: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx21: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom20), 56)))
                let v_xa: Int64 = try displaced(v_arrayidx21, 8)
                let v_value64: Int32 = try load(v_xa, Int32.self)
                let v_conv22: Double = Double(v_value64)
                let v_mul23: Double = v_conv22 * v_add15
                let v_add24: Double = v_conv19 + v_mul23
                v_add25 = v_xb_0 + v_add24
                let v_idxprom26: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx27: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom26), 56)))
                let v_yb28: Int64 = try displaced(v_arrayidx27, 36)
                let v_value71: Int32 = try load(v_yb28, Int32.self)
                let v_conv29: Double = Double(v_value71)
                let v_idxprom30: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx31: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom30), 56)))
                let v_ya: Int64 = try displaced(v_arrayidx31, 12)
                let v_value76: Int32 = try load(v_ya, Int32.self)
                let v_conv32: Double = Double(v_value76)
                let v_mul33: Double = v_conv32 * v_add15
                let v_add34: Double = v_conv29 + v_mul33
                v_add35 = v_yb_0 + v_add34
                let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx37: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom36), 56)))
                let v_x2b38: Int64 = try displaced(v_arrayidx37, 40)
                let v_value83: Int32 = try load(v_x2b38, Int32.self)
                let v_conv39: Double = Double(v_value83)
                let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx41: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom40), 56)))
                let v_x2a: Int64 = try displaced(v_arrayidx41, 16)
                let v_value88: Int32 = try load(v_x2a, Int32.self)
                let v_conv42: Double = Double(v_value88)
                let v_mul43: Double = v_conv42 * v_add15
                let v_add44: Double = v_conv39 + v_mul43
                v_add45 = v_x2b_0 + v_add44
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx47: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom46), 56)))
                let v_y2b48: Int64 = try displaced(v_arrayidx47, 44)
                let v_value95: Int32 = try load(v_y2b48, Int32.self)
                let v_conv49: Double = Double(v_value95)
                let v_idxprom50: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx51: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom50), 56)))
                let v_y2a: Int64 = try displaced(v_arrayidx51, 20)
                let v_value100: Int32 = try load(v_y2a, Int32.self)
                let v_conv52: Double = Double(v_value100)
                let v_mul53: Double = v_conv52 * v_add15
                let v_add54: Double = v_conv49 + v_mul53
                v_add55 = v_y2b_0 + v_add54
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx57: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom56), 56)))
                let v_xyb58: Int64 = try displaced(v_arrayidx57, 48)
                let v_value107: Int32 = try load(v_xyb58, Int32.self)
                let v_conv59: Double = Double(v_value107)
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx61: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom60), 56)))
                let v_xya: Int64 = try displaced(v_arrayidx61, 24)
                let v_value112: Int32 = try load(v_xya, Int32.self)
                let v_conv62: Double = Double(v_value112)
                let v_mul63: Double = v_conv62 * v_add15
                let v_add64: Double = v_conv59 + v_mul63
                v_add65 = v_xyb_0 + v_add64
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx67: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom66), 56)))
                let v_bn68: Int64 = try displaced(v_arrayidx67, 52)
                let v_value119: Int32 = try load(v_bn68, Int32.self)
                let v_conv69: Double = Double(v_value119)
                let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx71: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom70), 56)))
                let v_an72: Int64 = try displaced(v_arrayidx71, 28)
                let v_value124: Int32 = try load(v_an72, Int32.self)
                let v_conv73: Double = Double(v_value124)
                let v_mul74: Double = v_conv73 * v_add15
                let v_add75: Double = v_conv69 + v_mul74
                v_add76 = v_bn_0 + v_add75
                v_inc = v_i_0 &+ 1
                (v_bn_0, v_i_0, v_xyb_0, v_y2b_0, v_x2b_0, v_yb_0, v_xb_0) = (v_add76, v_inc, v_add65, v_add55, v_add45, v_add35, v_add25)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_value129: Int32 = try load(v_y0, Int32.self)
        let v_cmp77: Bool = v_value129 >= 0
        if v_cmp77 {
            let v_conv79: Double = Double(v_value7)
            v_add80 = v_xb_0 + v_conv79
            let v_value136: Int32 = try load(v_y0, Int32.self)
            let v_conv81: Double = Double(v_value136)
            v_add82 = v_yb_0 + v_conv81
            let v_mul83: Int32 = v_value7 &* v_value7
            let v_conv84: Double = Double(v_mul83)
            v_add85 = v_x2b_0 + v_conv84
            let v_value142: Int32 = try load(v_y0, Int32.self)
            let v_value143: Int32 = try load(v_y0, Int32.self)
            let v_mul86: Int32 = v_value142 &* v_value143
            let v_conv87: Double = Double(v_mul86)
            v_add88 = v_y2b_0 + v_conv87
            let v_value147: Int32 = try load(v_y0, Int32.self)
            let v_mul89: Int32 = v_value147 &* v_value7
            let v_conv90: Double = Double(v_mul89)
            v_add91 = v_xyb_0 + v_conv90
            v_inc92 = v_bn_0 + Double(bitPattern: 4607182418800017408)
            (v_bn_1, v_xyb_1, v_y2b_1, v_x2b_1, v_yb_1, v_xb_1) = (v_inc92, v_add91, v_add88, v_add85, v_add82, v_add80)
        } else {
            (v_bn_1, v_xyb_1, v_y2b_1, v_x2b_1, v_yb_1, v_xb_1) = (v_bn_0, v_xyb_0, v_y2b_0, v_x2b_0, v_yb_0, v_xb_0)
        }
        let v_value159: Int32 = try load(v_y1, Int32.self)
        let v_cmp93: Bool = v_value159 >= 0
        if v_cmp93 {
            let v_conv96: Double = Double(v_value12)
            v_add97 = v_xb_1 + v_conv96
            let v_value166: Int32 = try load(v_y1, Int32.self)
            let v_conv98: Double = Double(v_value166)
            v_add99 = v_yb_1 + v_conv98
            let v_mul100: Int32 = v_value12 &* v_value12
            let v_conv101: Double = Double(v_mul100)
            v_add102 = v_x2b_1 + v_conv101
            let v_value172: Int32 = try load(v_y1, Int32.self)
            let v_value173: Int32 = try load(v_y1, Int32.self)
            let v_mul103: Int32 = v_value172 &* v_value173
            let v_conv104: Double = Double(v_mul103)
            let _: Double = v_y2b_1 + v_conv104
            let v_value177: Int32 = try load(v_y1, Int32.self)
            let v_mul106: Int32 = v_value177 &* v_value12
            let v_conv107: Double = Double(v_mul106)
            v_add108 = v_xyb_1 + v_conv107
            v_inc109 = v_bn_1 + Double(bitPattern: 4607182418800017408)
            (v_bn_2, v_xyb_2, v_x2b_2, v_yb_2, v_xb_2) = (v_inc109, v_add108, v_add102, v_add99, v_add97)
        } else {
            (v_bn_2, v_xyb_2, v_x2b_2, v_yb_2, v_xb_2) = (v_bn_1, v_xyb_1, v_x2b_1, v_yb_1, v_xb_1)
        }
        let v_mul111: Double = v_bn_2 * v_x2b_2
        let v_mul112: Double = v_xb_2 * v_xb_2
        v_sub113 = v_mul111 - v_mul112
        let v_cmp114: Bool = v_sub113 > Double(bitPattern: 0)
        if v_cmp114 {
            let v_mul118: Double = v_yb_2 * v_x2b_2
            let v_mul119: Double = v_xyb_2 * v_xb_2
            let v_sub120: Double = v_mul118 - v_mul119
            let v_div121: Double = v_sub120 / v_sub113
            let v_mul122: Double = v_bn_2 * v_xyb_2
            let v_mul123: Double = v_xb_2 * v_yb_2
            let v_sub124: Double = v_mul122 - v_mul123
            let v_div125: Double = v_sub124 / v_sub113
            let v_conv126: Double = Double(v_value7)
            let v_mul127: Double = v_div125 * v_conv126
            let v_add128: Double = v_div121 + v_mul127
            let v_value206: Double = try port_llvm_rint_f64(v_add128)
            let v_conv129: Int32 = truncateInteger(v_value206, Int32.self)
            try store(v_y0, Int32(v_conv129))
            let v_conv130: Double = Double(v_value12)
            let v_mul131: Double = v_div125 * v_conv130
            let v_add132: Double = v_div121 + v_mul131
            let v_value213: Double = try port_llvm_rint_f64(v_add132)
            let v_conv133: Int32 = truncateInteger(v_value213, Int32.self)
            try store(v_y1, Int32(v_conv133))
            let v_value216: Int32 = try load(v_y0, Int32.self)
            let v_cmp134: Bool = v_value216 > 1023
            if v_cmp134 {
                try store(v_y0, Int32(1023))
            } else {
            }
            let v_value223: Int32 = try load(v_y1, Int32.self)
            let v_cmp138: Bool = v_value223 > 1023
            if v_cmp138 {
                try store(v_y1, Int32(1023))
            } else {
            }
            let v_value230: Int32 = try load(v_y0, Int32.self)
            let v_cmp142: Bool = v_value230 < 0
            if v_cmp142 {
                try store(v_y0, Int32(0))
            } else {
            }
            let v_value237: Int32 = try load(v_y1, Int32.self)
            let v_cmp146: Bool = v_value237 < 0
            if v_cmp146 {
                try store(v_y1, Int32(0))
                v_retval_0 = 0
            } else {
                v_retval_0 = 0
            }
        } else {
            try store(v_y0, Int32(0))
            try store(v_y1, Int32(0))
            v_retval_0 = 1
        }
        return v_retval_0
    }

    func port_floor1_encode(_ v_opb: Int64, _ v_vb: Int64, _ v_look: Int64, _ v_post: Int64, _ v_ilogmask: Int64) throws -> Int32 {
        var v_add165: Int32 = 0
        var v_add214: Int64 = 0
        var v_and: Int32 = 0
        var v_and233: Int32 = 0
        var v_arraydecay: Int64 = 0
        var v_bookas: Int64 = 0
        var v_call: Int32 = 0
        var v_cond: Int32 = 0
        var v_conv: Int64 = 0
        var v_conv223: Int32 = 0
        var v_conv248: Int64 = 0
        var v_cshift_0: Int32 = 0
        var v_cval_0: Int32 = 0
        var v_div: Int32 = 0
        var v_hx_0: Int32 = 0
        var v_hx_1: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc136: Int32 = 0
        var v_inc159: Int32 = 0
        var v_inc167: Int32 = 0
        var v_inc211: Int32 = 0
        var v_inc216: Int64 = 0
        var v_inc246: Int64 = 0
        var v_inc257: Int64 = 0
        var v_inc79: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_j_2: Int64 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_l_0: Int32 = 0
        var v_lx_0: Int32 = 0
        var v_lx_1: Int32 = 0
        var v_ly_0: Int32 = 0
        var v_ly_1: Int32 = 0
        var v_maxval: Int64 = 0
        var v_mul220: Int32 = 0
        var v_mul240: Int32 = 0
        var v_or164: Int32 = 0
        var v_out: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_shl107: Int32 = 0
        var v_shr: Int32 = 0
        var v_shr5: Int32 = 0
        var v_shr8: Int32 = 0
        var v_sub47: Int32 = 0
        var v_sub50: Int32 = 0
        var v_val_0: Int32 = 0
        var v_val48_0: Int32 = 0
        var v_val48_1: Int32 = 0
        var v_val48_2: Int32 = 0
        var v_value18: Int64 = 0
        var v_value22: Int64 = 0
        var v_value220: Int32 = 0
        var v_value224: Int32 = 0
        var v_value228: Int32 = 0
        var v_value344: Int32 = 0
        var v_value408: Int32 = 0
        var v_value425: Int32 = 0
        var v_value81: Int32 = 0
        var v_value85: Int32 = 0
        var v_value9: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_out = try allocate(scaled(Int64(1), 260))
                stack.append(v_out)
                v_bookas = try allocate(scaled(Int64(1), 32))
                stack.append(v_bookas)
                v_maxval = try allocate(scaled(Int64(1), 32))
                stack.append(v_maxval)
                let v_vi: Int64 = try displaced(v_look, 1296)
                v_value9 = try load(v_vi, Int64.self)
                let v_posts1: Int64 = try displaced(v_look, 1284)
                let v_value11: Int32 = try load(v_posts1, Int32.self)
                v_conv = Int64(truncatingIfNeeded: v_value11)
                let v_vd: Int64 = try displaced(v_vb, 104)
                let v_value14: Int64 = try load(v_vd, Int64.self)
                let v_vi2: Int64 = try displaced(v_value14, 8)
                let v_value16: Int64 = try load(v_vi2, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value16, 48)
                v_value18 = try load(v_codec_setup, Int64.self)
                let v_book_param: Int64 = try displaced(v_value18, 2856)
                v_arraydecay = try displaced(v_book_param, 0)
                let v_fullbooks: Int64 = try displaced(v_value18, 4904)
                v_value22 = try load(v_fullbooks, Int64.self)
                let v_tobool: Bool = v_post != 0
                if v_tobool {
                    v_i_0 = 0
                    block = 1
                    continue
                }
                block = 51
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_i_0 < v_conv
                if v_cmp {
                    block = 2
                    continue
                }
                block = 8
                continue
            case 2: // for.body
                let v_arrayidx: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value36: Int32 = try load(v_arrayidx, Int32.self)
                v_and = v_value36 & 32767
                let v_mult: Int64 = try displaced(v_value9, 832)
                let v_value39: Int32 = try load(v_mult, Int32.self)
                switch v_value39 {
                case 1:
                    block = 3
                    continue
                case 2:
                    block = 4
                    continue
                case 3:
                    block = 5
                    continue
                case 4:
                    block = 6
                    continue
                default:
                    v_val_0 = v_and
                    block = 7
                    continue
                }
            case 3: // sw.bb
                v_shr = v_and >> 2
                v_val_0 = v_shr
                block = 7
                continue
            case 4: // sw.bb4
                v_shr5 = v_and >> 3
                v_val_0 = v_shr5
                block = 7
                continue
            case 5: // sw.bb6
                v_div = try signedDivision(v_and, 12, remainder: false)
                v_val_0 = v_div
                block = 7
                continue
            case 6: // sw.bb7
                v_shr8 = v_and >> 4
                v_val_0 = v_shr8
                block = 7
                continue
            case 7: // sw.epilog
                let v_arrayidx9: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value55: Int32 = try load(v_arrayidx9, Int32.self)
                let v_and10: Int32 = v_value55 & 32768
                let v_or: Int32 = v_val_0 | v_and10
                let v_arrayidx11: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_i_0), 4)))
                try store(v_arrayidx11, Int32(v_or))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 8: // for.end
                let v_arrayidx12: Int64 = try displaced(v_post, 0)
                let v_value62: Int32 = try load(v_arrayidx12, Int32.self)
                let v_arrayidx13: Int64 = try displaced(v_out, 0)
                try store(v_arrayidx13, Int32(v_value62))
                let v_arrayidx14: Int64 = try displaced(v_post, 4)
                let v_value66: Int32 = try load(v_arrayidx14, Int32.self)
                let v_arrayidx15: Int64 = try displaced(v_out, 4)
                try store(v_arrayidx15, Int32(v_value66))
                v_i_1 = 2
                block = 9
                continue
            case 9: // for.cond16
                let v_cmp17: Bool = v_i_1 < v_conv
                if v_cmp17 {
                    block = 10
                    continue
                }
                block = 20
                continue
            case 10: // for.body19
                let v_loneighbor: Int64 = try displaced(v_look, 1032)
                let v_sub: Int64 = v_i_1 &- 2
                let v_arrayidx20: Int64 = try displaced(v_loneighbor, addOffset(0, scaled(Int64(v_sub), 4)))
                v_value81 = try load(v_arrayidx20, Int32.self)
                let v_hineighbor: Int64 = try displaced(v_look, 780)
                let v_sub21: Int64 = v_i_1 &- 2
                let v_arrayidx22: Int64 = try displaced(v_hineighbor, addOffset(0, scaled(Int64(v_sub21), 4)))
                v_value85 = try load(v_arrayidx22, Int32.self)
                let v_postlist: Int64 = try displaced(v_value9, 836)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_value81)
                let v_arrayidx23: Int64 = try displaced(v_postlist, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value89: Int32 = try load(v_arrayidx23, Int32.self)
                let v_postlist24: Int64 = try displaced(v_value9, 836)
                let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_value85)
                let v_arrayidx26: Int64 = try displaced(v_postlist24, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                let v_value93: Int32 = try load(v_arrayidx26, Int32.self)
                let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_value81)
                let v_arrayidx28: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_idxprom27), 4)))
                let v_value96: Int32 = try load(v_arrayidx28, Int32.self)
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_value85)
                let v_arrayidx30: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                let v_value99: Int32 = try load(v_arrayidx30, Int32.self)
                let v_postlist31: Int64 = try displaced(v_value9, 836)
                let v_arrayidx32: Int64 = try displaced(v_postlist31, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value102: Int32 = try load(v_arrayidx32, Int32.self)
                v_call = try port_render_point(v_value89, v_value93, v_value96, v_value99, v_value102)
                let v_arrayidx33: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value106: Int32 = try load(v_arrayidx33, Int32.self)
                let v_and34: Int32 = v_value106 & 32768
                let v_tobool35: Bool = v_and34 != 0
                if v_tobool35 {
                    block = 12
                    continue
                }
                block = 11
                continue
            case 11: // lor.lhs.false
                let v_arrayidx36: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value113: Int32 = try load(v_arrayidx36, Int32.self)
                let v_cmp37: Bool = v_call == v_value113
                if v_cmp37 {
                    block = 12
                    continue
                }
                block = 13
                continue
            case 12: // if.then39
                let v_or40: Int32 = v_call | 32768
                let v_arrayidx41: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_i_1), 4)))
                try store(v_arrayidx41, Int32(v_or40))
                let v_arrayidx42: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_i_1), 4)))
                try store(v_arrayidx42, Int32(0))
                block = 19
                continue
            case 13: // if.else
                let v_quant_q: Int64 = try displaced(v_look, 1292)
                let v_value124: Int32 = try load(v_quant_q, Int32.self)
                let v_sub43: Int32 = v_value124 &- v_call
                let v_cmp44: Bool = v_sub43 < v_call
                if v_cmp44 {
                    block = 14
                    continue
                }
                v_cond = v_call
                block = 15
                continue
            case 14: // cond.true
                let v_quant_q46: Int64 = try displaced(v_look, 1292)
                let v_value131: Int32 = try load(v_quant_q46, Int32.self)
                v_sub47 = v_value131 &- v_call
                v_cond = v_sub47
                block = 15
                continue
            case 15: // cond.end
                let v_arrayidx49: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_i_1), 4)))
                let v_value136: Int32 = try load(v_arrayidx49, Int32.self)
                v_sub50 = v_value136 &- v_call
                let v_cmp51: Bool = v_sub50 < 0
                if v_cmp51 {
                    block = 16
                    continue
                }
                block = 17
                continue
            case 16: // if.then53
                let v_sub54: Int32 = 0 &- v_cond
                let v_cmp55: Bool = v_sub50 < v_sub54
                let v_sub58: Int32 = v_cond &- v_sub50
                let v_sub59: Int32 = v_sub58 &- 1
                let v_shl: Int32 = v_sub50 << 1
                let v_sub61: Int32 = -1 &- v_shl
                v_val48_0 = v_cmp55 ? v_sub59 : v_sub61
                v_val48_2 = v_val48_0
                block = 18
                continue
            case 17: // if.else62
                let v_cmp63: Bool = v_sub50 >= v_cond
                let v_add: Int32 = v_sub50 &+ v_cond
                let v_shl67: Int32 = v_sub50 << 1
                v_val48_1 = v_cmp63 ? v_add : v_shl67
                v_val48_2 = v_val48_1
                block = 18
                continue
            case 18: // if.end69
                let v_arrayidx70: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_i_1), 4)))
                try store(v_arrayidx70, Int32(v_val48_2))
                let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_value81)
                let v_arrayidx72: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_idxprom71), 4)))
                let v_value161: Int32 = try load(v_arrayidx72, Int32.self)
                let v_and73: Int32 = v_value161 & 32767
                try store(v_arrayidx72, Int32(v_and73))
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_value85)
                let v_arrayidx75: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                let v_value166: Int32 = try load(v_arrayidx75, Int32.self)
                let v_and76: Int32 = v_value166 & 32767
                try store(v_arrayidx75, Int32(v_and76))
                block = 19
                continue
            case 19: // for.inc78
                v_inc79 = v_i_1 &+ 1
                v_i_1 = v_inc79
                block = 9
                continue
            case 20: // for.end80
                try port_oggpack_write(v_opb, 1, 1)
                let v_frames: Int64 = try displaced(v_look, 1320)
                let v_value174: Int64 = try load(v_frames, Int64.self)
                let v_inc81: Int64 = v_value174 &+ 1
                try store(v_frames, Int64(v_inc81))
                let v_quant_q82: Int64 = try displaced(v_look, 1292)
                let v_value178: Int32 = try load(v_quant_q82, Int32.self)
                let v_sub83: Int32 = v_value178 &- 1
                let v_call84: Int32 = try port_ov_ilog(v_sub83)
                let v_mul: Int32 = v_call84 &* 2
                let v_conv85: Int64 = Int64(truncatingIfNeeded: v_mul)
                let v_postbits: Int64 = try displaced(v_look, 1312)
                let v_value185: Int64 = try load(v_postbits, Int64.self)
                let v_add86: Int64 = v_value185 &+ v_conv85
                try store(v_postbits, Int64(v_add86))
                let v_arrayidx87: Int64 = try displaced(v_out, 0)
                let v_value189: Int32 = try load(v_arrayidx87, Int32.self)
                let v_conv88: Int64 = Int64(truncatingIfNeeded: v_value189)
                let v_quant_q89: Int64 = try displaced(v_look, 1292)
                let v_value192: Int32 = try load(v_quant_q89, Int32.self)
                let v_sub90: Int32 = v_value192 &- 1
                let v_call91: Int32 = try port_ov_ilog(v_sub90)
                try port_oggpack_write(v_opb, v_conv88, v_call91)
                let v_arrayidx92: Int64 = try displaced(v_out, 4)
                let v_value197: Int32 = try load(v_arrayidx92, Int32.self)
                let v_conv93: Int64 = Int64(truncatingIfNeeded: v_value197)
                let v_quant_q94: Int64 = try displaced(v_look, 1292)
                let v_value200: Int32 = try load(v_quant_q94, Int32.self)
                let v_sub95: Int32 = v_value200 &- 1
                let v_call96: Int32 = try port_ov_ilog(v_sub95)
                try port_oggpack_write(v_opb, v_conv93, v_call96)
                (v_j_0, v_i_2) = (2, 0)
                block = 21
                continue
            case 21: // for.cond97
                let v_partitions: Int64 = try displaced(v_value9, 0)
                let v_value212: Int32 = try load(v_partitions, Int32.self)
                let v_conv98: Int64 = Int64(truncatingIfNeeded: v_value212)
                let v_cmp99: Bool = v_i_2 < v_conv98
                if v_cmp99 {
                    block = 22
                    continue
                }
                block = 43
                continue
            case 22: // for.body101
                let v_partitionclass: Int64 = try displaced(v_value9, 4)
                let v_arrayidx102: Int64 = try displaced(v_partitionclass, addOffset(0, scaled(Int64(v_i_2), 4)))
                v_value220 = try load(v_arrayidx102, Int32.self)
                let v_class_dim: Int64 = try displaced(v_value9, 128)
                let v_idxprom103: Int64 = Int64(truncatingIfNeeded: v_value220)
                let v_arrayidx104: Int64 = try displaced(v_class_dim, addOffset(0, scaled(Int64(v_idxprom103), 4)))
                v_value224 = try load(v_arrayidx104, Int32.self)
                let v_class_subs: Int64 = try displaced(v_value9, 192)
                let v_idxprom105: Int64 = Int64(truncatingIfNeeded: v_value220)
                let v_arrayidx106: Int64 = try displaced(v_class_subs, addOffset(0, scaled(Int64(v_idxprom105), 4)))
                v_value228 = try load(v_arrayidx106, Int32.self)
                v_shl107 = 1 << v_value228
                try port_llvm_memset_p0_i64(v_bookas, 0, 32, false)
                let v_tobool108: Bool = v_value228 != 0
                if v_tobool108 {
                    block = 23
                    continue
                }
                block = 36
                continue
            case 23: // if.then109
                try port_llvm_memset_p0_i64(v_maxval, 0, 32, false)
                v_k_0 = 0
                block = 24
                continue
            case 24: // for.cond110
                let v_cmp111: Bool = v_k_0 < v_shl107
                if v_cmp111 {
                    block = 25
                    continue
                }
                (v_cval_0, v_cshift_0, v_k_1) = (0, 0, 0)
                block = 29
                continue
            case 25: // for.body113
                let v_class_subbook: Int64 = try displaced(v_value9, 320)
                let v_idxprom114: Int64 = Int64(truncatingIfNeeded: v_value220)
                let v_arrayidx115: Int64 = try displaced(v_class_subbook, addOffset(0, scaled(Int64(v_idxprom114), 32)))
                let v_idxprom116: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx117: Int64 = try displaced(v_arrayidx115, addOffset(0, scaled(Int64(v_idxprom116), 4)))
                let v_value251: Int32 = try load(v_arrayidx117, Int32.self)
                let v_cmp118: Bool = v_value251 < 0
                if v_cmp118 {
                    block = 26
                    continue
                }
                block = 27
                continue
            case 26: // if.then120
                let v_idxprom121: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx122: Int64 = try displaced(v_maxval, addOffset(0, scaled(Int64(v_idxprom121), 4)))
                try store(v_arrayidx122, Int32(1))
                block = 28
                continue
            case 27: // if.else123
                let v_class_subbook124: Int64 = try displaced(v_value9, 320)
                let v_idxprom125: Int64 = Int64(truncatingIfNeeded: v_value220)
                let v_arrayidx126: Int64 = try displaced(v_class_subbook124, addOffset(0, scaled(Int64(v_idxprom125), 32)))
                let v_idxprom127: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx128: Int64 = try displaced(v_arrayidx126, addOffset(0, scaled(Int64(v_idxprom127), 4)))
                let v_value265: Int32 = try load(v_arrayidx128, Int32.self)
                let v_idxprom129: Int64 = Int64(truncatingIfNeeded: v_value265)
                let v_arrayidx130: Int64 = try displaced(v_arraydecay, addOffset(0, scaled(Int64(v_idxprom129), 8)))
                let v_value268: Int64 = try load(v_arrayidx130, Int64.self)
                let v_entries: Int64 = try displaced(v_value268, 8)
                let v_value270: Int64 = try load(v_entries, Int64.self)
                let v_conv131: Int32 = Int32(truncatingIfNeeded: v_value270)
                let v_idxprom132: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx133: Int64 = try displaced(v_maxval, addOffset(0, scaled(Int64(v_idxprom132), 4)))
                try store(v_arrayidx133, Int32(v_conv131))
                block = 28
                continue
            case 28: // for.inc135
                v_inc136 = v_k_0 &+ 1
                v_k_0 = v_inc136
                block = 24
                continue
            case 29: // for.cond138
                let v_cmp139: Bool = v_k_1 < v_value224
                if v_cmp139 {
                    v_l_0 = 0
                    block = 30
                    continue
                }
                block = 35
                continue
            case 30: // for.cond142
                let v_cmp143: Bool = v_l_0 < v_shl107
                if v_cmp143 {
                    block = 31
                    continue
                }
                block = 34
                continue
            case 31: // for.body145
                let v_conv147: Int64 = Int64(truncatingIfNeeded: v_k_1)
                let v_add148: Int64 = v_j_0 &+ v_conv147
                let v_arrayidx149: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_add148), 4)))
                let v_value297: Int32 = try load(v_arrayidx149, Int32.self)
                let v_idxprom150: Int64 = Int64(truncatingIfNeeded: v_l_0)
                let v_arrayidx151: Int64 = try displaced(v_maxval, addOffset(0, scaled(Int64(v_idxprom150), 4)))
                let v_value300: Int32 = try load(v_arrayidx151, Int32.self)
                let v_cmp152: Bool = v_value297 < v_value300
                if v_cmp152 {
                    block = 32
                    continue
                }
                block = 33
                continue
            case 32: // if.then154
                let v_idxprom155: Int64 = Int64(truncatingIfNeeded: v_k_1)
                let v_arrayidx156: Int64 = try displaced(v_bookas, addOffset(0, scaled(Int64(v_idxprom155), 4)))
                try store(v_arrayidx156, Int32(v_l_0))
                block = 34
                continue
            case 33: // for.inc158
                v_inc159 = v_l_0 &+ 1
                v_l_0 = v_inc159
                block = 30
                continue
            case 34: // for.end160
                let v_idxprom161: Int64 = Int64(truncatingIfNeeded: v_k_1)
                let v_arrayidx162: Int64 = try displaced(v_bookas, addOffset(0, scaled(Int64(v_idxprom161), 4)))
                let v_value311: Int32 = try load(v_arrayidx162, Int32.self)
                let v_shl163: Int32 = v_value311 << v_cshift_0
                v_or164 = v_cval_0 | v_shl163
                v_add165 = v_cshift_0 &+ v_value228
                v_inc167 = v_k_1 &+ 1
                (v_cval_0, v_cshift_0, v_k_1) = (v_or164, v_add165, v_inc167)
                block = 29
                continue
            case 35: // for.end168
                let v_class_book: Int64 = try displaced(v_value9, 256)
                let v_idxprom169: Int64 = Int64(truncatingIfNeeded: v_value220)
                let v_arrayidx170: Int64 = try displaced(v_class_book, addOffset(0, scaled(Int64(v_idxprom169), 4)))
                let v_value317: Int32 = try load(v_arrayidx170, Int32.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value317)
                let v_add_ptr: Int64 = try displaced(v_value22, addOffset(0, scaled(Int64(v_idx_ext), 96)))
                let v_call171: Int32 = try port_vorbis_book_encode(v_add_ptr, v_cval_0, v_opb)
                let v_conv172: Int64 = Int64(truncatingIfNeeded: v_call171)
                let v_phrasebits: Int64 = try displaced(v_look, 1304)
                let v_value324: Int64 = try load(v_phrasebits, Int64.self)
                let v_add173: Int64 = v_value324 &+ v_conv172
                try store(v_phrasebits, Int64(v_add173))
                block = 36
                continue
            case 36: // if.end174
                v_k_2 = 0
                block = 37
                continue
            case 37: // for.cond175
                let v_cmp176: Bool = v_k_2 < v_value224
                if v_cmp176 {
                    block = 38
                    continue
                }
                block = 42
                continue
            case 38: // for.body178
                let v_class_subbook179: Int64 = try displaced(v_value9, 320)
                let v_idxprom180: Int64 = Int64(truncatingIfNeeded: v_value220)
                let v_arrayidx181: Int64 = try displaced(v_class_subbook179, addOffset(0, scaled(Int64(v_idxprom180), 32)))
                let v_idxprom182: Int64 = Int64(truncatingIfNeeded: v_k_2)
                let v_arrayidx183: Int64 = try displaced(v_bookas, addOffset(0, scaled(Int64(v_idxprom182), 4)))
                let v_value341: Int32 = try load(v_arrayidx183, Int32.self)
                let v_idxprom184: Int64 = Int64(truncatingIfNeeded: v_value341)
                let v_arrayidx185: Int64 = try displaced(v_arrayidx181, addOffset(0, scaled(Int64(v_idxprom184), 4)))
                v_value344 = try load(v_arrayidx185, Int32.self)
                let v_cmp186: Bool = v_value344 >= 0
                if v_cmp186 {
                    block = 39
                    continue
                }
                block = 41
                continue
            case 39: // if.then188
                let v_conv189: Int64 = Int64(truncatingIfNeeded: v_k_2)
                let v_add190: Int64 = v_j_0 &+ v_conv189
                let v_arrayidx191: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_add190), 4)))
                let v_value351: Int32 = try load(v_arrayidx191, Int32.self)
                let v_conv192: Int64 = Int64(truncatingIfNeeded: v_value351)
                let v_idx_ext193: Int64 = Int64(truncatingIfNeeded: v_value344)
                let v_add_ptr194: Int64 = try displaced(v_value22, addOffset(0, scaled(Int64(v_idx_ext193), 96)))
                let v_entries195: Int64 = try displaced(v_add_ptr194, 8)
                let v_value356: Int64 = try load(v_entries195, Int64.self)
                let v_cmp196: Bool = v_conv192 < v_value356
                if v_cmp196 {
                    block = 40
                    continue
                }
                block = 41
                continue
            case 40: // if.then198
                let v_idx_ext199: Int64 = Int64(truncatingIfNeeded: v_value344)
                let v_add_ptr200: Int64 = try displaced(v_value22, addOffset(0, scaled(Int64(v_idx_ext199), 96)))
                let v_conv201: Int64 = Int64(truncatingIfNeeded: v_k_2)
                let v_add202: Int64 = v_j_0 &+ v_conv201
                let v_arrayidx203: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_add202), 4)))
                let v_value365: Int32 = try load(v_arrayidx203, Int32.self)
                let v_call204: Int32 = try port_vorbis_book_encode(v_add_ptr200, v_value365, v_opb)
                let v_conv205: Int64 = Int64(truncatingIfNeeded: v_call204)
                let v_postbits206: Int64 = try displaced(v_look, 1312)
                let v_value369: Int64 = try load(v_postbits206, Int64.self)
                let v_add207: Int64 = v_value369 &+ v_conv205
                try store(v_postbits206, Int64(v_add207))
                block = 41
                continue
            case 41: // for.inc210
                v_inc211 = v_k_2 &+ 1
                v_k_2 = v_inc211
                block = 37
                continue
            case 42: // for.end212
                let v_conv213: Int64 = Int64(truncatingIfNeeded: v_value224)
                v_add214 = v_j_0 &+ v_conv213
                v_inc216 = v_i_2 &+ 1
                (v_j_0, v_i_2) = (v_add214, v_inc216)
                block = 21
                continue
            case 43: // for.end217
                let v_arrayidx218: Int64 = try displaced(v_post, 0)
                let v_value377: Int32 = try load(v_arrayidx218, Int32.self)
                let v_mult219: Int64 = try displaced(v_value9, 832)
                let v_value379: Int32 = try load(v_mult219, Int32.self)
                v_mul220 = v_value377 &* v_value379
                let v_blocksizes: Int64 = try displaced(v_value18, 0)
                let v_W: Int64 = try displaced(v_vb, 56)
                let v_value383: Int64 = try load(v_W, Int64.self)
                let v_arrayidx221: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value383), 8)))
                let v_value385: Int64 = try load(v_arrayidx221, Int64.self)
                let v_div222: Int64 = try signedDivision(v_value385, 2, remainder: false)
                v_conv223 = Int32(truncatingIfNeeded: v_div222)
                (v_j_1, v_hx_0, v_lx_0, v_ly_0) = (1, 0, 0, v_mul220)
                block = 44
                continue
            case 44: // for.cond224
                let v_posts225: Int64 = try displaced(v_look, 1284)
                let v_value400: Int32 = try load(v_posts225, Int32.self)
                let v_conv226: Int64 = Int64(truncatingIfNeeded: v_value400)
                let v_cmp227: Bool = v_j_1 < v_conv226
                if v_cmp227 {
                    block = 45
                    continue
                }
                block = 48
                continue
            case 45: // for.body229
                let v_forward_index: Int64 = try displaced(v_look, 260)
                let v_arrayidx230: Int64 = try displaced(v_forward_index, addOffset(0, scaled(Int64(v_j_1), 4)))
                v_value408 = try load(v_arrayidx230, Int32.self)
                let v_idxprom231: Int64 = Int64(truncatingIfNeeded: v_value408)
                let v_arrayidx232: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_idxprom231), 4)))
                let v_value411: Int32 = try load(v_arrayidx232, Int32.self)
                v_and233 = v_value411 & 32767
                let v_idxprom234: Int64 = Int64(truncatingIfNeeded: v_value408)
                let v_arrayidx235: Int64 = try displaced(v_post, addOffset(0, scaled(Int64(v_idxprom234), 4)))
                let v_value415: Int32 = try load(v_arrayidx235, Int32.self)
                let v_cmp236: Bool = v_and233 == v_value415
                if v_cmp236 {
                    block = 46
                    continue
                }
                (v_hx_1, v_lx_1, v_ly_1) = (v_hx_0, v_lx_0, v_ly_0)
                block = 47
                continue
            case 46: // if.then238
                let v_mult239: Int64 = try displaced(v_value9, 832)
                let v_value420: Int32 = try load(v_mult239, Int32.self)
                v_mul240 = v_and233 &* v_value420
                let v_postlist241: Int64 = try displaced(v_value9, 836)
                let v_idxprom242: Int64 = Int64(truncatingIfNeeded: v_value408)
                let v_arrayidx243: Int64 = try displaced(v_postlist241, addOffset(0, scaled(Int64(v_idxprom242), 4)))
                v_value425 = try load(v_arrayidx243, Int32.self)
                try port_render_line0(v_conv223, v_lx_0, v_value425, v_ly_0, v_mul240, v_ilogmask)
                (v_hx_1, v_lx_1, v_ly_1) = (v_value425, v_value425, v_mul240)
                block = 47
                continue
            case 47: // for.inc245
                v_inc246 = v_j_1 &+ 1
                (v_j_1, v_hx_0, v_lx_0, v_ly_0) = (v_inc246, v_hx_1, v_lx_1, v_ly_1)
                block = 44
                continue
            case 48: // for.end247
                v_conv248 = Int64(truncatingIfNeeded: v_hx_0)
                v_j_2 = v_conv248
                block = 49
                continue
            case 49: // for.cond249
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                let v_value437: Int32 = try load(v_pcmend, Int32.self)
                let v_div250: Int32 = try signedDivision(v_value437, 2, remainder: false)
                let v_conv251: Int64 = Int64(truncatingIfNeeded: v_div250)
                let v_cmp252: Bool = v_j_2 < v_conv251
                if v_cmp252 {
                    block = 50
                    continue
                }
                v_retval_0 = 1
                block = 52
                continue
            case 50: // for.body254
                let v_arrayidx255: Int64 = try displaced(v_ilogmask, addOffset(0, scaled(Int64(v_j_2), 4)))
                try store(v_arrayidx255, Int32(v_ly_0))
                v_inc257 = v_j_2 &+ 1
                v_j_2 = v_inc257
                block = 49
                continue
            case 51: // if.else259
                try port_oggpack_write(v_opb, 0, 1)
                let v_pcmend260: Int64 = try displaced(v_vb, 72)
                let v_value448: Int32 = try load(v_pcmend260, Int32.self)
                let v_div261: Int32 = try signedDivision(v_value448, 2, remainder: false)
                let v_conv262: Int64 = Int64(truncatingIfNeeded: v_div261)
                let v_mul263: Int64 = v_conv262 &* 4
                try port_llvm_memset_p0_i64(v_ilogmask, 0, v_mul263, false)
                v_retval_0 = 0
                block = 52
                continue
            case 52: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_floor1_fit(_ v_vb: Int64, _ v_look: Int64, _ v_logmdct: Int64, _ v_logmask: Int64) throws -> Int64 {
        var v_add: Int64 = 0
        var v_add54: Int64 = 0
        var v_call111: Int32 = 0
        var v_call116: Int32 = 0
        var v_call196: Int64 = 0
        var v_call231: Int32 = 0
        var v_call235: Int32 = 0
        var v_call95: Int32 = 0
        var v_call98: Int32 = 0
        var v_conv: Int64 = 0
        var v_conv154: Int64 = 0
        var v_conv170: Int64 = 0
        var v_conv3: Int64 = 0
        var v_dec: Int64 = 0
        var v_fit_valueA: Int64 = 0
        var v_fit_valueB: Int64 = 0
        var v_fits: Int64 = 0
        var v_hineighbor: Int64 = 0
        var v_hy0: Int64 = 0
        var v_hy1: Int64 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_i_3: Int64 = 0
        var v_i_4: Int64 = 0
        var v_i_5: Int64 = 0
        var v_i_6: Int64 = 0
        var v_i_7: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc11: Int64 = 0
        var v_inc184: Int64 = 0
        var v_inc19: Int64 = 0
        var v_inc194: Int64 = 0
        var v_inc247: Int64 = 0
        var v_inc27: Int64 = 0
        var v_inc35: Int64 = 0
        var v_inc56: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_loneighbor: Int64 = 0
        var v_ly0: Int64 = 0
        var v_ly1: Int64 = 0
        var v_memo: Int64 = 0
        var v_nonzero_0: Int64 = 0
        var v_nonzero_1: Int64 = 0
        var v_output_0: Int64 = 0
        var v_value141: Int32 = 0
        var v_value144: Int32 = 0
        var v_value147: Int32 = 0
        var v_value157: Int32 = 0
        var v_value161: Int32 = 0
        var v_value168: Int32 = 0
        var v_value17: Int64 = 0
        var v_value172: Int32 = 0
        var v_y0: Int64 = 0
        var v_y1: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_fits = try allocate(scaled(Int64(1), 3584))
                stack.append(v_fits)
                v_fit_valueA = try allocate(scaled(Int64(1), 260))
                stack.append(v_fit_valueA)
                v_fit_valueB = try allocate(scaled(Int64(1), 260))
                stack.append(v_fit_valueB)
                v_loneighbor = try allocate(scaled(Int64(1), 260))
                stack.append(v_loneighbor)
                v_hineighbor = try allocate(scaled(Int64(1), 260))
                stack.append(v_hineighbor)
                v_memo = try allocate(scaled(Int64(1), 260))
                stack.append(v_memo)
                v_y0 = try allocate(scaled(Int64(1), 4))
                stack.append(v_y0)
                v_y1 = try allocate(scaled(Int64(1), 4))
                stack.append(v_y1)
                v_ly0 = try allocate(scaled(Int64(1), 4))
                stack.append(v_ly0)
                v_ly1 = try allocate(scaled(Int64(1), 4))
                stack.append(v_ly1)
                v_hy0 = try allocate(scaled(Int64(1), 4))
                stack.append(v_hy0)
                v_hy1 = try allocate(scaled(Int64(1), 4))
                stack.append(v_hy1)
                let v_vi: Int64 = try displaced(v_look, 1296)
                v_value17 = try load(v_vi, Int64.self)
                let v_n1: Int64 = try displaced(v_look, 1288)
                let v_value19: Int32 = try load(v_n1, Int32.self)
                v_conv = Int64(truncatingIfNeeded: v_value19)
                let v_posts2: Int64 = try displaced(v_look, 1284)
                let v_value22: Int32 = try load(v_posts2, Int32.self)
                v_conv3 = Int64(truncatingIfNeeded: v_value22)
                v_i_0 = 0
                block = 1
                continue
            case 1: // for.cond
                let v_cmp: Bool = v_i_0 < v_conv3
                if v_cmp {
                    block = 2
                    continue
                }
                v_i_1 = 0
                block = 3
                continue
            case 2: // for.body
                let v_arrayidx: Int64 = try displaced(v_fit_valueA, addOffset(0, scaled(Int64(v_i_0), 4)))
                try store(v_arrayidx, Int32(-200))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 3: // for.cond5
                let v_cmp6: Bool = v_i_1 < v_conv3
                if v_cmp6 {
                    block = 4
                    continue
                }
                v_i_2 = 0
                block = 5
                continue
            case 4: // for.body8
                let v_arrayidx9: Int64 = try displaced(v_fit_valueB, addOffset(0, scaled(Int64(v_i_1), 4)))
                try store(v_arrayidx9, Int32(-200))
                v_inc11 = v_i_1 &+ 1
                v_i_1 = v_inc11
                block = 3
                continue
            case 5: // for.cond13
                let v_cmp14: Bool = v_i_2 < v_conv3
                if v_cmp14 {
                    block = 6
                    continue
                }
                v_i_3 = 0
                block = 7
                continue
            case 6: // for.body16
                let v_arrayidx17: Int64 = try displaced(v_loneighbor, addOffset(0, scaled(Int64(v_i_2), 4)))
                try store(v_arrayidx17, Int32(0))
                v_inc19 = v_i_2 &+ 1
                v_i_2 = v_inc19
                block = 5
                continue
            case 7: // for.cond21
                let v_cmp22: Bool = v_i_3 < v_conv3
                if v_cmp22 {
                    block = 8
                    continue
                }
                v_i_4 = 0
                block = 9
                continue
            case 8: // for.body24
                let v_arrayidx25: Int64 = try displaced(v_hineighbor, addOffset(0, scaled(Int64(v_i_3), 4)))
                try store(v_arrayidx25, Int32(1))
                v_inc27 = v_i_3 &+ 1
                v_i_3 = v_inc27
                block = 7
                continue
            case 9: // for.cond29
                let v_cmp30: Bool = v_i_4 < v_conv3
                if v_cmp30 {
                    block = 10
                    continue
                }
                block = 11
                continue
            case 10: // for.body32
                let v_arrayidx33: Int64 = try displaced(v_memo, addOffset(0, scaled(Int64(v_i_4), 4)))
                try store(v_arrayidx33, Int32(-1))
                v_inc35 = v_i_4 &+ 1
                v_i_4 = v_inc35
                block = 9
                continue
            case 11: // for.end36
                let v_cmp37: Bool = v_conv3 == 0
                if v_cmp37 {
                    block = 12
                    continue
                }
                (v_nonzero_0, v_i_5) = (0, 0)
                block = 13
                continue
            case 12: // if.then
                let v_conv39: Int32 = Int32(truncatingIfNeeded: v_conv)
                let v_arraydecay: Int64 = try displaced(v_fits, 0)
                let v_conv40: Int32 = Int32(truncatingIfNeeded: v_conv)
                let v_call: Int32 = try port_accumulate_fit(v_logmask, v_logmdct, 0, v_conv39, v_arraydecay, v_conv40, v_value17)
                let v_conv41: Int64 = Int64(truncatingIfNeeded: v_call)
                v_add = 0 &+ v_conv41
                v_nonzero_1 = v_add
                block = 15
                continue
            case 13: // for.cond42
                let v_sub: Int64 = v_conv3 &- 1
                let v_cmp43: Bool = v_i_5 < v_sub
                if v_cmp43 {
                    block = 14
                    continue
                }
                v_nonzero_1 = v_nonzero_0
                block = 15
                continue
            case 14: // for.body45
                let v_sorted_index: Int64 = try displaced(v_look, 0)
                let v_arrayidx46: Int64 = try displaced(v_sorted_index, addOffset(0, scaled(Int64(v_i_5), 4)))
                let v_value95: Int32 = try load(v_arrayidx46, Int32.self)
                let v_sorted_index47: Int64 = try displaced(v_look, 0)
                let v_add48: Int64 = v_i_5 &+ 1
                let v_arrayidx49: Int64 = try displaced(v_sorted_index47, addOffset(0, scaled(Int64(v_add48), 4)))
                let v_value99: Int32 = try load(v_arrayidx49, Int32.self)
                let v_arraydecay50: Int64 = try displaced(v_fits, 0)
                let v_add_ptr: Int64 = try displaced(v_arraydecay50, addOffset(0, scaled(Int64(v_i_5), 56)))
                let v_conv51: Int32 = Int32(truncatingIfNeeded: v_conv)
                let v_call52: Int32 = try port_accumulate_fit(v_logmask, v_logmdct, v_value95, v_value99, v_add_ptr, v_conv51, v_value17)
                let v_conv53: Int64 = Int64(truncatingIfNeeded: v_call52)
                v_add54 = v_nonzero_0 &+ v_conv53
                v_inc56 = v_i_5 &+ 1
                (v_nonzero_0, v_i_5) = (v_add54, v_inc56)
                block = 13
                continue
            case 15: // if.end
                let v_tobool: Bool = v_nonzero_1 != 0
                if v_tobool {
                    block = 16
                    continue
                }
                v_output_0 = 0
                block = 49
                continue
            case 16: // if.then58
                try store(v_y0, Int32(-200))
                try store(v_y1, Int32(-200))
                let v_arraydecay59: Int64 = try displaced(v_fits, 0)
                let v_sub60: Int64 = v_conv3 &- 1
                let v_conv61: Int32 = Int32(truncatingIfNeeded: v_sub60)
                _ = try port_fit_line(v_arraydecay59, v_conv61, v_y0, v_y1, v_value17)
                let v_value118: Int32 = try load(v_y0, Int32.self)
                let v_arrayidx63: Int64 = try displaced(v_fit_valueA, 0)
                try store(v_arrayidx63, Int32(v_value118))
                let v_value121: Int32 = try load(v_y0, Int32.self)
                let v_arrayidx64: Int64 = try displaced(v_fit_valueB, 0)
                try store(v_arrayidx64, Int32(v_value121))
                let v_value124: Int32 = try load(v_y1, Int32.self)
                let v_arrayidx65: Int64 = try displaced(v_fit_valueB, 4)
                try store(v_arrayidx65, Int32(v_value124))
                let v_value127: Int32 = try load(v_y1, Int32.self)
                let v_arrayidx66: Int64 = try displaced(v_fit_valueA, 4)
                try store(v_arrayidx66, Int32(v_value127))
                v_i_6 = 2
                block = 17
                continue
            case 17: // for.cond67
                let v_cmp68: Bool = v_i_6 < v_conv3
                if v_cmp68 {
                    block = 18
                    continue
                }
                block = 43
                continue
            case 18: // for.body70
                let v_reverse_index: Int64 = try displaced(v_look, 520)
                let v_arrayidx71: Int64 = try displaced(v_reverse_index, addOffset(0, scaled(Int64(v_i_6), 4)))
                v_value141 = try load(v_arrayidx71, Int32.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_value141)
                let v_arrayidx72: Int64 = try displaced(v_loneighbor, addOffset(0, scaled(Int64(v_idxprom), 4)))
                v_value144 = try load(v_arrayidx72, Int32.self)
                let v_idxprom73: Int64 = Int64(truncatingIfNeeded: v_value141)
                let v_arrayidx74: Int64 = try displaced(v_hineighbor, addOffset(0, scaled(Int64(v_idxprom73), 4)))
                v_value147 = try load(v_arrayidx74, Int32.self)
                let v_idxprom75: Int64 = Int64(truncatingIfNeeded: v_value144)
                let v_arrayidx76: Int64 = try displaced(v_memo, addOffset(0, scaled(Int64(v_idxprom75), 4)))
                let v_value150: Int32 = try load(v_arrayidx76, Int32.self)
                let v_cmp77: Bool = v_value150 != v_value147
                if v_cmp77 {
                    block = 19
                    continue
                }
                block = 42
                continue
            case 19: // if.then79
                let v_reverse_index80: Int64 = try displaced(v_look, 520)
                let v_idxprom81: Int64 = Int64(truncatingIfNeeded: v_value144)
                let v_arrayidx82: Int64 = try displaced(v_reverse_index80, addOffset(0, scaled(Int64(v_idxprom81), 4)))
                v_value157 = try load(v_arrayidx82, Int32.self)
                let v_reverse_index83: Int64 = try displaced(v_look, 520)
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_value147)
                let v_arrayidx85: Int64 = try displaced(v_reverse_index83, addOffset(0, scaled(Int64(v_idxprom84), 4)))
                v_value161 = try load(v_arrayidx85, Int32.self)
                let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_value144)
                let v_arrayidx87: Int64 = try displaced(v_memo, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                try store(v_arrayidx87, Int32(v_value147))
                let v_postlist: Int64 = try displaced(v_value17, 836)
                let v_idxprom88: Int64 = Int64(truncatingIfNeeded: v_value144)
                let v_arrayidx89: Int64 = try displaced(v_postlist, addOffset(0, scaled(Int64(v_idxprom88), 4)))
                v_value168 = try load(v_arrayidx89, Int32.self)
                let v_postlist90: Int64 = try displaced(v_value17, 836)
                let v_idxprom91: Int64 = Int64(truncatingIfNeeded: v_value147)
                let v_arrayidx92: Int64 = try displaced(v_postlist90, addOffset(0, scaled(Int64(v_idxprom91), 4)))
                v_value172 = try load(v_arrayidx92, Int32.self)
                let v_arraydecay93: Int64 = try displaced(v_fit_valueA, 0)
                let v_arraydecay94: Int64 = try displaced(v_fit_valueB, 0)
                v_call95 = try port_post_Y(v_arraydecay93, v_arraydecay94, v_value144)
                let v_arraydecay96: Int64 = try displaced(v_fit_valueA, 0)
                let v_arraydecay97: Int64 = try displaced(v_fit_valueB, 0)
                v_call98 = try port_post_Y(v_arraydecay96, v_arraydecay97, v_value147)
                let v_cmp99: Bool = v_call95 == -1
                let v_cmp101: Bool = v_call98 == -1
                let v_or_cond: Bool = v_cmp99 ? true : v_cmp101
                if v_or_cond {
                    block = 20
                    continue
                }
                block = 21
                continue
            case 20: // if.then103
                try port_exit(1)
                throw KernelFault.invalidReferenceState
            case 21: // if.end104
                let v_call105: Int32 = try port_inspect_error(v_value168, v_value172, v_call95, v_call98, v_logmask, v_logmdct, v_value17)
                let v_tobool106: Bool = v_call105 != 0
                if v_tobool106 {
                    block = 22
                    continue
                }
                block = 41
                continue
            case 22: // if.then107
                try store(v_ly0, Int32(-200))
                try store(v_ly1, Int32(-200))
                try store(v_hy0, Int32(-200))
                try store(v_hy1, Int32(-200))
                let v_arraydecay108: Int64 = try displaced(v_fits, 0)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value157)
                let v_add_ptr109: Int64 = try displaced(v_arraydecay108, addOffset(0, scaled(Int64(v_idx_ext), 56)))
                let v_sub110: Int32 = v_value141 &- v_value157
                v_call111 = try port_fit_line(v_add_ptr109, v_sub110, v_ly0, v_ly1, v_value17)
                let v_arraydecay112: Int64 = try displaced(v_fits, 0)
                let v_idx_ext113: Int64 = Int64(truncatingIfNeeded: v_value141)
                let v_add_ptr114: Int64 = try displaced(v_arraydecay112, addOffset(0, scaled(Int64(v_idx_ext113), 56)))
                let v_sub115: Int32 = v_value161 &- v_value141
                v_call116 = try port_fit_line(v_add_ptr114, v_sub115, v_hy0, v_hy1, v_value17)
                let v_tobool117: Bool = v_call111 != 0
                if v_tobool117 {
                    block = 23
                    continue
                }
                block = 24
                continue
            case 23: // if.then118
                try store(v_ly0, Int32(v_call95))
                let v_value214: Int32 = try load(v_hy0, Int32.self)
                try store(v_ly1, Int32(v_value214))
                block = 24
                continue
            case 24: // if.end119
                let v_tobool120: Bool = v_call116 != 0
                if v_tobool120 {
                    block = 25
                    continue
                }
                block = 26
                continue
            case 25: // if.then121
                let v_value221: Int32 = try load(v_ly1, Int32.self)
                try store(v_hy0, Int32(v_value221))
                try store(v_hy1, Int32(v_call98))
                block = 26
                continue
            case 26: // if.end122
                let v_tobool123: Bool = v_call111 != 0
                let v_tobool124: Bool = v_call116 != 0
                let v_or_cond124: Bool = v_tobool123 ? v_tobool124 : false
                if v_or_cond124 {
                    block = 27
                    continue
                }
                block = 28
                continue
            case 27: // if.then125
                let v_arrayidx126: Int64 = try displaced(v_fit_valueA, addOffset(0, scaled(Int64(v_i_6), 4)))
                try store(v_arrayidx126, Int32(-200))
                let v_arrayidx127: Int64 = try displaced(v_fit_valueB, addOffset(0, scaled(Int64(v_i_6), 4)))
                try store(v_arrayidx127, Int32(-200))
                block = 42
                continue
            case 28: // if.else128
                let v_value236: Int32 = try load(v_ly0, Int32.self)
                let v_idxprom129: Int64 = Int64(truncatingIfNeeded: v_value144)
                let v_arrayidx130: Int64 = try displaced(v_fit_valueB, addOffset(0, scaled(Int64(v_idxprom129), 4)))
                try store(v_arrayidx130, Int32(v_value236))
                let v_cmp131: Bool = v_value144 == 0
                if v_cmp131 {
                    block = 29
                    continue
                }
                block = 30
                continue
            case 29: // if.then133
                let v_value244: Int32 = try load(v_ly0, Int32.self)
                let v_idxprom134: Int64 = Int64(truncatingIfNeeded: v_value144)
                let v_arrayidx135: Int64 = try displaced(v_fit_valueA, addOffset(0, scaled(Int64(v_idxprom134), 4)))
                try store(v_arrayidx135, Int32(v_value244))
                block = 30
                continue
            case 30: // if.end136
                let v_value249: Int32 = try load(v_ly1, Int32.self)
                let v_arrayidx137: Int64 = try displaced(v_fit_valueA, addOffset(0, scaled(Int64(v_i_6), 4)))
                try store(v_arrayidx137, Int32(v_value249))
                let v_value252: Int32 = try load(v_hy0, Int32.self)
                let v_arrayidx138: Int64 = try displaced(v_fit_valueB, addOffset(0, scaled(Int64(v_i_6), 4)))
                try store(v_arrayidx138, Int32(v_value252))
                let v_value255: Int32 = try load(v_hy1, Int32.self)
                let v_idxprom139: Int64 = Int64(truncatingIfNeeded: v_value147)
                let v_arrayidx140: Int64 = try displaced(v_fit_valueA, addOffset(0, scaled(Int64(v_idxprom139), 4)))
                try store(v_arrayidx140, Int32(v_value255))
                let v_cmp141: Bool = v_value147 == 1
                if v_cmp141 {
                    block = 31
                    continue
                }
                block = 32
                continue
            case 31: // if.then143
                let v_value263: Int32 = try load(v_hy1, Int32.self)
                let v_idxprom144: Int64 = Int64(truncatingIfNeeded: v_value147)
                let v_arrayidx145: Int64 = try displaced(v_fit_valueB, addOffset(0, scaled(Int64(v_idxprom144), 4)))
                try store(v_arrayidx145, Int32(v_value263))
                block = 32
                continue
            case 32: // if.end146
                let v_value268: Int32 = try load(v_ly1, Int32.self)
                let v_cmp147: Bool = v_value268 >= 0
                let v_value270: Int32 = try load(v_hy0, Int32.self)
                let v_cmp150: Bool = v_value270 >= 0
                let v_or_cond125: Bool = v_cmp147 ? true : v_cmp150
                if v_or_cond125 {
                    block = 33
                    continue
                }
                block = 42
                continue
            case 33: // if.then152
                let v_sub153: Int32 = v_value141 &- 1
                v_conv154 = Int64(truncatingIfNeeded: v_sub153)
                v_j_0 = v_conv154
                block = 34
                continue
            case 34: // for.cond155
                let v_cmp156: Bool = v_j_0 >= 0
                if v_cmp156 {
                    block = 35
                    continue
                }
                block = 37
                continue
            case 35: // for.body158
                let v_arrayidx159: Int64 = try displaced(v_hineighbor, addOffset(0, scaled(Int64(v_j_0), 4)))
                let v_value287: Int32 = try load(v_arrayidx159, Int32.self)
                let v_cmp160: Bool = v_value287 == v_value147
                if v_cmp160 {
                    block = 36
                    continue
                }
                block = 37
                continue
            case 36: // if.then162
                let v_conv163: Int32 = Int32(truncatingIfNeeded: v_i_6)
                let v_arrayidx164: Int64 = try displaced(v_hineighbor, addOffset(0, scaled(Int64(v_j_0), 4)))
                try store(v_arrayidx164, Int32(v_conv163))
                v_dec = v_j_0 &+ -1
                v_j_0 = v_dec
                block = 34
                continue
            case 37: // for.end168
                let v_add169: Int32 = v_value141 &+ 1
                v_conv170 = Int64(truncatingIfNeeded: v_add169)
                v_j_1 = v_conv170
                block = 38
                continue
            case 38: // for.cond171
                let v_cmp172: Bool = v_j_1 < v_conv3
                if v_cmp172 {
                    block = 39
                    continue
                }
                block = 42
                continue
            case 39: // for.body174
                let v_arrayidx175: Int64 = try displaced(v_loneighbor, addOffset(0, scaled(Int64(v_j_1), 4)))
                let v_value305: Int32 = try load(v_arrayidx175, Int32.self)
                let v_cmp176: Bool = v_value305 == v_value144
                if v_cmp176 {
                    block = 40
                    continue
                }
                block = 42
                continue
            case 40: // if.then178
                let v_conv179: Int32 = Int32(truncatingIfNeeded: v_i_6)
                let v_arrayidx180: Int64 = try displaced(v_loneighbor, addOffset(0, scaled(Int64(v_j_1), 4)))
                try store(v_arrayidx180, Int32(v_conv179))
                v_inc184 = v_j_1 &+ 1
                v_j_1 = v_inc184
                block = 38
                continue
            case 41: // if.else188
                let v_arrayidx189: Int64 = try displaced(v_fit_valueA, addOffset(0, scaled(Int64(v_i_6), 4)))
                try store(v_arrayidx189, Int32(-200))
                let v_arrayidx190: Int64 = try displaced(v_fit_valueB, addOffset(0, scaled(Int64(v_i_6), 4)))
                try store(v_arrayidx190, Int32(-200))
                block = 42
                continue
            case 42: // for.inc193
                v_inc194 = v_i_6 &+ 1
                v_i_6 = v_inc194
                block = 17
                continue
            case 43: // for.end195
                let v_mul: Int64 = 4 &* v_conv3
                v_call196 = try port__vorbis_block_alloc(v_vb, v_mul)
                let v_arraydecay197: Int64 = try displaced(v_fit_valueA, 0)
                let v_arraydecay198: Int64 = try displaced(v_fit_valueB, 0)
                let v_call199: Int32 = try port_post_Y(v_arraydecay197, v_arraydecay198, 0)
                let v_arrayidx200: Int64 = try displaced(v_call196, 0)
                try store(v_arrayidx200, Int32(v_call199))
                let v_arraydecay201: Int64 = try displaced(v_fit_valueA, 0)
                let v_arraydecay202: Int64 = try displaced(v_fit_valueB, 0)
                let v_call203: Int32 = try port_post_Y(v_arraydecay201, v_arraydecay202, 1)
                let v_arrayidx204: Int64 = try displaced(v_call196, 4)
                try store(v_arrayidx204, Int32(v_call203))
                v_i_7 = 2
                block = 44
                continue
            case 44: // for.cond205
                let v_cmp206: Bool = v_i_7 < v_conv3
                if v_cmp206 {
                    block = 45
                    continue
                }
                v_output_0 = v_call196
                block = 49
                continue
            case 45: // for.body208
                let v_loneighbor210: Int64 = try displaced(v_look, 1032)
                let v_sub211: Int64 = v_i_7 &- 2
                let v_arrayidx212: Int64 = try displaced(v_loneighbor210, addOffset(0, scaled(Int64(v_sub211), 4)))
                let v_value342: Int32 = try load(v_arrayidx212, Int32.self)
                let v_hineighbor214: Int64 = try displaced(v_look, 780)
                let v_sub215: Int64 = v_i_7 &- 2
                let v_arrayidx216: Int64 = try displaced(v_hineighbor214, addOffset(0, scaled(Int64(v_sub215), 4)))
                let v_value346: Int32 = try load(v_arrayidx216, Int32.self)
                let v_postlist217: Int64 = try displaced(v_value17, 836)
                let v_idxprom218: Int64 = Int64(truncatingIfNeeded: v_value342)
                let v_arrayidx219: Int64 = try displaced(v_postlist217, addOffset(0, scaled(Int64(v_idxprom218), 4)))
                let v_value350: Int32 = try load(v_arrayidx219, Int32.self)
                let v_postlist220: Int64 = try displaced(v_value17, 836)
                let v_idxprom221: Int64 = Int64(truncatingIfNeeded: v_value346)
                let v_arrayidx222: Int64 = try displaced(v_postlist220, addOffset(0, scaled(Int64(v_idxprom221), 4)))
                let v_value354: Int32 = try load(v_arrayidx222, Int32.self)
                let v_idxprom224: Int64 = Int64(truncatingIfNeeded: v_value342)
                let v_arrayidx225: Int64 = try displaced(v_call196, addOffset(0, scaled(Int64(v_idxprom224), 4)))
                let v_value357: Int32 = try load(v_arrayidx225, Int32.self)
                let v_idxprom227: Int64 = Int64(truncatingIfNeeded: v_value346)
                let v_arrayidx228: Int64 = try displaced(v_call196, addOffset(0, scaled(Int64(v_idxprom227), 4)))
                let v_value360: Int32 = try load(v_arrayidx228, Int32.self)
                let v_postlist229: Int64 = try displaced(v_value17, 836)
                let v_arrayidx230: Int64 = try displaced(v_postlist229, addOffset(0, scaled(Int64(v_i_7), 4)))
                let v_value363: Int32 = try load(v_arrayidx230, Int32.self)
                v_call231 = try port_render_point(v_value350, v_value354, v_value357, v_value360, v_value363)
                let v_arraydecay232: Int64 = try displaced(v_fit_valueA, 0)
                let v_arraydecay233: Int64 = try displaced(v_fit_valueB, 0)
                let v_conv234: Int32 = Int32(truncatingIfNeeded: v_i_7)
                v_call235 = try port_post_Y(v_arraydecay232, v_arraydecay233, v_conv234)
                let v_cmp236: Bool = v_call235 >= 0
                let v_cmp239: Bool = v_call231 != v_call235
                let v_or_cond126: Bool = v_cmp236 ? v_cmp239 : false
                if v_or_cond126 {
                    block = 46
                    continue
                }
                block = 47
                continue
            case 46: // if.then241
                let v_arrayidx242: Int64 = try displaced(v_call196, addOffset(0, scaled(Int64(v_i_7), 4)))
                try store(v_arrayidx242, Int32(v_call235))
                block = 48
                continue
            case 47: // if.else243
                let v_or: Int32 = v_call231 | 32768
                let v_arrayidx244: Int64 = try displaced(v_call196, addOffset(0, scaled(Int64(v_i_7), 4)))
                try store(v_arrayidx244, Int32(v_or))
                block = 48
                continue
            case 48: // for.inc246
                v_inc247 = v_i_7 &+ 1
                v_i_7 = v_inc247
                block = 44
                continue
            case 49: // if.end249
                return v_output_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_floor1_free_info(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_i, 0, 1120, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port_floor1_free_look(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_i, 0, 1328, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port_floor1_interpolate_fit(_ v_vb: Int64, _ v_look: Int64, _ v_A: Int64, _ v_B: Int64, _ v_del: Int32) throws -> Int64 {
        var v_call: Int64 = 0
        var v_conv: Int64 = 0
        var v_i_0: Int64 = 0
        var v_inc: Int64 = 0
        var v_output_0: Int64 = 0
        let v_posts1: Int64 = try displaced(v_look, 1284)
        let v_value6: Int32 = try load(v_posts1, Int32.self)
        v_conv = Int64(truncatingIfNeeded: v_value6)
        let v_tobool: Bool = v_A != 0
        let v_tobool2: Bool = v_B != 0
        let v_or_cond: Bool = v_tobool && v_tobool2
        if v_or_cond {
            let v_mul: Int64 = 4 &* v_conv
            v_call = try port__vorbis_block_alloc(v_vb, v_mul)
            v_i_0 = 0
            loop2: while true {
                let v_cmp: Bool = v_i_0 < v_conv
                if v_cmp {
                    let v_sub: Int32 = 65536 &- v_del
                    let v_arrayidx: Int64 = try displaced(v_A, addOffset(0, scaled(Int64(v_i_0), 4)))
                    let v_value28: Int32 = try load(v_arrayidx, Int32.self)
                    let v_and: Int32 = v_value28 & 32767
                    let v_mul4: Int32 = v_sub &* v_and
                    let v_arrayidx5: Int64 = try displaced(v_B, addOffset(0, scaled(Int64(v_i_0), 4)))
                    let v_value32: Int32 = try load(v_arrayidx5, Int32.self)
                    let v_and6: Int32 = v_value32 & 32767
                    let v_mul7: Int32 = v_del &* v_and6
                    let v_add: Int32 = v_mul4 &+ v_mul7
                    let v_add8: Int32 = v_add &+ 32768
                    let v_shr: Int32 = v_add8 >> 16
                    let v_arrayidx9: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_i_0), 4)))
                    try store(v_arrayidx9, Int32(v_shr))
                    let v_arrayidx10: Int64 = try displaced(v_A, addOffset(0, scaled(Int64(v_i_0), 4)))
                    let v_value41: Int32 = try load(v_arrayidx10, Int32.self)
                    let v_and11: Int32 = v_value41 & 32768
                    let v_tobool12: Bool = v_and11 != 0
                    if v_tobool12 {
                        let v_arrayidx14: Int64 = try displaced(v_B, addOffset(0, scaled(Int64(v_i_0), 4)))
                        let v_value47: Int32 = try load(v_arrayidx14, Int32.self)
                        let v_and15: Int32 = v_value47 & 32768
                        let v_tobool16: Bool = v_and15 != 0
                        if v_tobool16 {
                            let v_arrayidx18: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_i_0), 4)))
                            let v_value53: Int32 = try load(v_arrayidx18, Int32.self)
                            let v_or: Int32 = v_value53 | 32768
                            try store(v_arrayidx18, Int32(v_or))
                        } else {
                        }
                    } else {
                    }
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop2
                } else {
                    v_output_0 = v_call
                    break loop2
                }
            }
        } else {
            v_output_0 = 0
        }
        return v_output_0
    }

    func port_floor1_inverse1(_ v_vb: Int64, _ v_in: Int64) throws -> Int64 {
        var v_add58: Int32 = 0
        var v_call2: Int64 = 0
        var v_call93: Int32 = 0
        var v_conv26: Int32 = 0
        var v_cval_0: Int32 = 0
        var v_cval_1: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc148: Int32 = 0
        var v_inc60: Int32 = 0
        var v_j_0: Int32 = 0
        var v_k_0: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_shl: Int32 = 0
        var v_shl98: Int32 = 0
        var v_shr: Int32 = 0
        var v_sub95: Int32 = 0
        var v_val_0: Int32 = 0
        var v_val_1: Int32 = 0
        var v_val_2: Int32 = 0
        var v_value105: Int32 = 0
        var v_value11: Int64 = 0
        var v_value184: Int32 = 0
        var v_value3: Int64 = 0
        var v_value61: Int32 = 0
        var v_value65: Int32 = 0
        var v_value69: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vi: Int64 = try displaced(v_in, 1296)
                v_value3 = try load(v_vi, Int64.self)
                let v_vd: Int64 = try displaced(v_vb, 104)
                let v_value5: Int64 = try load(v_vd, Int64.self)
                let v_vi1: Int64 = try displaced(v_value5, 8)
                let v_value7: Int64 = try load(v_vi1, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value7, 48)
                let v_value9: Int64 = try load(v_codec_setup, Int64.self)
                let v_fullbooks: Int64 = try displaced(v_value9, 4904)
                v_value11 = try load(v_fullbooks, Int64.self)
                let v_opb: Int64 = try displaced(v_vb, 8)
                let v_call: Int64 = try port_oggpack_read(v_opb, 1)
                let v_cmp: Bool = v_call == 1
                if v_cmp {
                    block = 1
                    continue
                }
                v_retval_0 = 0
                block = 20
                continue
            case 1: // if.then
                let v_posts: Int64 = try displaced(v_in, 1284)
                let v_value21: Int32 = try load(v_posts, Int32.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value21)
                let v_mul: Int64 = v_conv &* 4
                v_call2 = try port__vorbis_block_alloc(v_vb, v_mul)
                let v_opb3: Int64 = try displaced(v_vb, 8)
                let v_quant_q: Int64 = try displaced(v_in, 1292)
                let v_value28: Int32 = try load(v_quant_q, Int32.self)
                let v_sub: Int32 = v_value28 &- 1
                let v_call4: Int32 = try port_ov_ilog(v_sub)
                let v_call5: Int64 = try port_oggpack_read(v_opb3, v_call4)
                let v_conv6: Int32 = Int32(truncatingIfNeeded: v_call5)
                let v_arrayidx: Int64 = try displaced(v_call2, 0)
                try store(v_arrayidx, Int32(v_conv6))
                let v_opb7: Int64 = try displaced(v_vb, 8)
                let v_quant_q8: Int64 = try displaced(v_in, 1292)
                let v_value38: Int32 = try load(v_quant_q8, Int32.self)
                let v_sub9: Int32 = v_value38 &- 1
                let v_call10: Int32 = try port_ov_ilog(v_sub9)
                let v_call11: Int64 = try port_oggpack_read(v_opb7, v_call10)
                let v_conv12: Int32 = Int32(truncatingIfNeeded: v_call11)
                let v_arrayidx13: Int64 = try displaced(v_call2, 4)
                try store(v_arrayidx13, Int32(v_conv12))
                (v_j_0, v_i_0) = (2, 0)
                block = 2
                continue
            case 2: // for.cond
                let v_partitions: Int64 = try displaced(v_value3, 0)
                let v_value53: Int32 = try load(v_partitions, Int32.self)
                let v_cmp14: Bool = v_i_0 < v_value53
                if v_cmp14 {
                    block = 3
                    continue
                }
                v_i_1 = 2
                block = 12
                continue
            case 3: // for.body
                let v_partitionclass: Int64 = try displaced(v_value3, 4)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx16: Int64 = try displaced(v_partitionclass, addOffset(0, scaled(Int64(v_idxprom), 4)))
                v_value61 = try load(v_arrayidx16, Int32.self)
                let v_class_dim: Int64 = try displaced(v_value3, 128)
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_value61)
                let v_arrayidx18: Int64 = try displaced(v_class_dim, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                v_value65 = try load(v_arrayidx18, Int32.self)
                let v_class_subs: Int64 = try displaced(v_value3, 192)
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_value61)
                let v_arrayidx20: Int64 = try displaced(v_class_subs, addOffset(0, scaled(Int64(v_idxprom19), 4)))
                v_value69 = try load(v_arrayidx20, Int32.self)
                v_shl = 1 << v_value69
                let v_tobool: Bool = v_value69 != 0
                if v_tobool {
                    block = 4
                    continue
                }
                v_cval_0 = 0
                block = 5
                continue
            case 4: // if.then21
                let v_class_book: Int64 = try displaced(v_value3, 256)
                let v_idxprom22: Int64 = Int64(truncatingIfNeeded: v_value61)
                let v_arrayidx23: Int64 = try displaced(v_class_book, addOffset(0, scaled(Int64(v_idxprom22), 4)))
                let v_value78: Int32 = try load(v_arrayidx23, Int32.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value78)
                let v_add_ptr: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idx_ext), 96)))
                let v_opb24: Int64 = try displaced(v_vb, 8)
                let v_call25: Int64 = try port_vorbis_book_decode(v_add_ptr, v_opb24)
                v_conv26 = Int32(truncatingIfNeeded: v_call25)
                let v_cmp27: Bool = v_conv26 == -1
                if v_cmp27 {
                    v_retval_0 = 0
                    block = 20
                    continue
                }
                v_cval_0 = v_conv26
                block = 5
                continue
            case 5: // if.end30
                (v_cval_1, v_k_0) = (v_cval_0, 0)
                block = 6
                continue
            case 6: // for.cond31
                let v_cmp32: Bool = v_k_0 < v_value65
                if v_cmp32 {
                    block = 7
                    continue
                }
                block = 11
                continue
            case 7: // for.body34
                let v_class_subbook: Int64 = try displaced(v_value3, 320)
                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_value61)
                let v_arrayidx36: Int64 = try displaced(v_class_subbook, addOffset(0, scaled(Int64(v_idxprom35), 32)))
                let v_sub37: Int32 = v_shl &- 1
                let v_and: Int32 = v_cval_1 & v_sub37
                let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_and)
                let v_arrayidx39: Int64 = try displaced(v_arrayidx36, addOffset(0, scaled(Int64(v_idxprom38), 4)))
                v_value105 = try load(v_arrayidx39, Int32.self)
                v_shr = v_cval_1 >> v_value69
                let v_cmp40: Bool = v_value105 >= 0
                if v_cmp40 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // if.then42
                let v_idx_ext43: Int64 = Int64(truncatingIfNeeded: v_value105)
                let v_add_ptr44: Int64 = try displaced(v_value11, addOffset(0, scaled(Int64(v_idx_ext43), 96)))
                let v_opb45: Int64 = try displaced(v_vb, 8)
                let v_call46: Int64 = try port_vorbis_book_decode(v_add_ptr44, v_opb45)
                let v_conv47: Int32 = Int32(truncatingIfNeeded: v_call46)
                let v_add: Int32 = v_j_0 &+ v_k_0
                let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx49: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom48), 4)))
                try store(v_arrayidx49, Int32(v_conv47))
                let v_cmp50: Bool = v_conv47 == -1
                if v_cmp50 {
                    v_retval_0 = 0
                    block = 20
                    continue
                }
                block = 10
                continue
            case 9: // if.else
                let v_add54: Int32 = v_j_0 &+ v_k_0
                let v_idxprom55: Int64 = Int64(truncatingIfNeeded: v_add54)
                let v_arrayidx56: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom55), 4)))
                try store(v_arrayidx56, Int32(0))
                block = 10
                continue
            case 10: // for.inc
                v_inc = v_k_0 &+ 1
                (v_cval_1, v_k_0) = (v_shr, v_inc)
                block = 6
                continue
            case 11: // for.end
                v_add58 = v_j_0 &+ v_value65
                v_inc60 = v_i_0 &+ 1
                (v_j_0, v_i_0) = (v_add58, v_inc60)
                block = 2
                continue
            case 12: // for.cond62
                let v_posts63: Int64 = try displaced(v_in, 1284)
                let v_value132: Int32 = try load(v_posts63, Int32.self)
                let v_cmp64: Bool = v_i_1 < v_value132
                if v_cmp64 {
                    block = 13
                    continue
                }
                v_retval_0 = v_call2
                block = 20
                continue
            case 13: // for.body66
                let v_postlist: Int64 = try displaced(v_value3, 836)
                let v_loneighbor: Int64 = try displaced(v_in, 1032)
                let v_sub67: Int32 = v_i_1 &- 2
                let v_idxprom68: Int64 = Int64(truncatingIfNeeded: v_sub67)
                let v_arrayidx69: Int64 = try displaced(v_loneighbor, addOffset(0, scaled(Int64(v_idxprom68), 4)))
                let v_value141: Int32 = try load(v_arrayidx69, Int32.self)
                let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_value141)
                let v_arrayidx71: Int64 = try displaced(v_postlist, addOffset(0, scaled(Int64(v_idxprom70), 4)))
                let v_value144: Int32 = try load(v_arrayidx71, Int32.self)
                let v_postlist72: Int64 = try displaced(v_value3, 836)
                let v_hineighbor: Int64 = try displaced(v_in, 780)
                let v_sub73: Int32 = v_i_1 &- 2
                let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_sub73)
                let v_arrayidx75: Int64 = try displaced(v_hineighbor, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                let v_value150: Int32 = try load(v_arrayidx75, Int32.self)
                let v_idxprom76: Int64 = Int64(truncatingIfNeeded: v_value150)
                let v_arrayidx77: Int64 = try displaced(v_postlist72, addOffset(0, scaled(Int64(v_idxprom76), 4)))
                let v_value153: Int32 = try load(v_arrayidx77, Int32.self)
                let v_loneighbor78: Int64 = try displaced(v_in, 1032)
                let v_sub79: Int32 = v_i_1 &- 2
                let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_sub79)
                let v_arrayidx81: Int64 = try displaced(v_loneighbor78, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                let v_value158: Int32 = try load(v_arrayidx81, Int32.self)
                let v_idxprom82: Int64 = Int64(truncatingIfNeeded: v_value158)
                let v_arrayidx83: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom82), 4)))
                let v_value161: Int32 = try load(v_arrayidx83, Int32.self)
                let v_hineighbor84: Int64 = try displaced(v_in, 780)
                let v_sub85: Int32 = v_i_1 &- 2
                let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_sub85)
                let v_arrayidx87: Int64 = try displaced(v_hineighbor84, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                let v_value166: Int32 = try load(v_arrayidx87, Int32.self)
                let v_idxprom88: Int64 = Int64(truncatingIfNeeded: v_value166)
                let v_arrayidx89: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom88), 4)))
                let v_value169: Int32 = try load(v_arrayidx89, Int32.self)
                let v_postlist90: Int64 = try displaced(v_value3, 836)
                let v_idxprom91: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx92: Int64 = try displaced(v_postlist90, addOffset(0, scaled(Int64(v_idxprom91), 4)))
                let v_value173: Int32 = try load(v_arrayidx92, Int32.self)
                v_call93 = try port_render_point(v_value144, v_value153, v_value161, v_value169, v_value173)
                let v_quant_q94: Int64 = try displaced(v_in, 1292)
                let v_value177: Int32 = try load(v_quant_q94, Int32.self)
                v_sub95 = v_value177 &- v_call93
                let v_cmp96: Bool = v_sub95 < v_call93
                let v_sub95_call93: Int32 = v_cmp96 ? v_sub95 : v_call93
                v_shl98 = v_sub95_call93 << 1
                let v_idxprom99: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx100: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom99), 4)))
                v_value184 = try load(v_arrayidx100, Int32.self)
                let v_tobool101: Bool = v_value184 != 0
                if v_tobool101 {
                    block = 14
                    continue
                }
                block = 18
                continue
            case 14: // if.then102
                let v_cmp103: Bool = v_value184 >= v_shl98
                if v_cmp103 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then105
                let v_cmp106: Bool = v_sub95 > v_call93
                let v_sub109: Int32 = v_value184 &- v_call93
                let v_sub111: Int32 = v_value184 &- v_sub95
                let v_sub112: Int32 = -1 &- v_sub111
                v_val_0 = v_cmp106 ? v_sub109 : v_sub112
                v_val_2 = v_val_0
                block = 17
                continue
            case 16: // if.else114
                let v_and115: Int32 = v_value184 & 1
                let v_tobool116: Bool = v_and115 != 0
                let v_add118: Int32 = v_value184 &+ 1
                let v_shr119: Int32 = v_add118 >> 1
                let v_sub120: Int32 = 0 &- v_shr119
                let v_shr122: Int32 = v_value184 >> 1
                v_val_1 = v_tobool116 ? v_sub120 : v_shr122
                v_val_2 = v_val_1
                block = 17
                continue
            case 17: // if.end124
                let v_add125: Int32 = v_val_2 &+ v_call93
                let v_and126: Int32 = v_add125 & 32767
                let v_idxprom127: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx128: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom127), 4)))
                try store(v_arrayidx128, Int32(v_and126))
                let v_loneighbor129: Int64 = try displaced(v_in, 1032)
                let v_sub130: Int32 = v_i_1 &- 2
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_sub130)
                let v_arrayidx132: Int64 = try displaced(v_loneighbor129, addOffset(0, scaled(Int64(v_idxprom131), 4)))
                let v_value218: Int32 = try load(v_arrayidx132, Int32.self)
                let v_idxprom133: Int64 = Int64(truncatingIfNeeded: v_value218)
                let v_arrayidx134: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom133), 4)))
                let v_value221: Int32 = try load(v_arrayidx134, Int32.self)
                let v_and135: Int32 = v_value221 & 32767
                try store(v_arrayidx134, Int32(v_and135))
                let v_hineighbor136: Int64 = try displaced(v_in, 780)
                let v_sub137: Int32 = v_i_1 &- 2
                let v_idxprom138: Int64 = Int64(truncatingIfNeeded: v_sub137)
                let v_arrayidx139: Int64 = try displaced(v_hineighbor136, addOffset(0, scaled(Int64(v_idxprom138), 4)))
                let v_value228: Int32 = try load(v_arrayidx139, Int32.self)
                let v_idxprom140: Int64 = Int64(truncatingIfNeeded: v_value228)
                let v_arrayidx141: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom140), 4)))
                let v_value231: Int32 = try load(v_arrayidx141, Int32.self)
                let v_and142: Int32 = v_value231 & 32767
                try store(v_arrayidx141, Int32(v_and142))
                block = 19
                continue
            case 18: // if.else143
                let v_or: Int32 = v_call93 | 32768
                let v_idxprom144: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx145: Int64 = try displaced(v_call2, addOffset(0, scaled(Int64(v_idxprom144), 4)))
                try store(v_arrayidx145, Int32(v_or))
                block = 19
                continue
            case 19: // for.inc147
                v_inc148 = v_i_1 &+ 1
                v_i_1 = v_inc148
                block = 12
                continue
            case 20: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_floor1_inverse2(_ v_vb: Int64, _ v_in: Int64, _ v_memo: Int64, _ v_out: Int64) throws -> Int32 {
        var v_and: Int32 = 0
        var v_cond35: Int32 = 0
        var v_cond9: Int32 = 0
        var v_conv: Int32 = 0
        var v_hx_0: Int32 = 0
        var v_hx_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc46: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_lx_0: Int32 = 0
        var v_lx_1: Int32 = 0
        var v_ly_0: Int32 = 0
        var v_ly_1: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value5: Int64 = 0
        var v_value53: Int32 = 0
        var v_value67: Int32 = 0
        let v_vi: Int64 = try displaced(v_in, 1296)
        v_value5 = try load(v_vi, Int64.self)
        let v_vd: Int64 = try displaced(v_vb, 104)
        let v_value7: Int64 = try load(v_vd, Int64.self)
        let v_vi1: Int64 = try displaced(v_value7, 8)
        let v_value9: Int64 = try load(v_vi1, Int64.self)
        let v_codec_setup: Int64 = try displaced(v_value9, 48)
        let v_value11: Int64 = try load(v_codec_setup, Int64.self)
        let v_blocksizes: Int64 = try displaced(v_value11, 0)
        let v_W: Int64 = try displaced(v_vb, 56)
        let v_value14: Int64 = try load(v_W, Int64.self)
        let v_arrayidx: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value14), 8)))
        let v_value16: Int64 = try load(v_arrayidx, Int64.self)
        let v_div: Int64 = try signedDivision(v_value16, 2, remainder: false)
        v_conv = Int32(truncatingIfNeeded: v_div)
        let v_tobool: Bool = v_memo != 0
        if v_tobool {
            let v_arrayidx2: Int64 = try displaced(v_memo, 0)
            let v_value25: Int32 = try load(v_arrayidx2, Int32.self)
            let v_mult: Int64 = try displaced(v_value5, 832)
            let v_value27: Int32 = try load(v_mult, Int32.self)
            let v_mul: Int32 = v_value25 &* v_value27
            let v_cmp: Bool = v_mul < 0
            let v_cmp4: Bool = v_mul > 255
            let v__mul: Int32 = v_cmp4 ? 255 : v_mul
            v_cond9 = v_cmp ? 0 : v__mul
            (v_j_0, v_hx_0, v_lx_0, v_ly_0) = (1, 0, 0, v_cond9)
            loop2: while true {
                let v_posts: Int64 = try displaced(v_in, 1284)
                let v_value45: Int32 = try load(v_posts, Int32.self)
                let v_cmp10: Bool = v_j_0 < v_value45
                if v_cmp10 {
                    let v_forward_index: Int64 = try displaced(v_in, 260)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx12: Int64 = try displaced(v_forward_index, addOffset(0, scaled(Int64(v_idxprom), 4)))
                    v_value53 = try load(v_arrayidx12, Int32.self)
                    let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_value53)
                    let v_arrayidx14: Int64 = try displaced(v_memo, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                    let v_value56: Int32 = try load(v_arrayidx14, Int32.self)
                    v_and = v_value56 & 32767
                    let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_value53)
                    let v_arrayidx16: Int64 = try displaced(v_memo, addOffset(0, scaled(Int64(v_idxprom15), 4)))
                    let v_value60: Int32 = try load(v_arrayidx16, Int32.self)
                    let v_cmp17: Bool = v_and == v_value60
                    if v_cmp17 {
                        let v_postlist: Int64 = try displaced(v_value5, 836)
                        let v_idxprom20: Int64 = Int64(truncatingIfNeeded: v_value53)
                        let v_arrayidx21: Int64 = try displaced(v_postlist, addOffset(0, scaled(Int64(v_idxprom20), 4)))
                        v_value67 = try load(v_arrayidx21, Int32.self)
                        let v_mult22: Int64 = try displaced(v_value5, 832)
                        let v_value69: Int32 = try load(v_mult22, Int32.self)
                        let v_mul23: Int32 = v_and &* v_value69
                        let v_cmp24: Bool = v_mul23 < 0
                        let v_cmp28: Bool = v_mul23 > 255
                        let v__mul23: Int32 = v_cmp28 ? 255 : v_mul23
                        v_cond35 = v_cmp24 ? 0 : v__mul23
                        try port_render_line(v_conv, v_lx_0, v_value67, v_ly_0, v_cond35, v_out)
                        (v_hx_1, v_lx_1, v_ly_1) = (v_value67, v_value67, v_cond35)
                    } else {
                        (v_hx_1, v_lx_1, v_ly_1) = (v_hx_0, v_lx_0, v_ly_0)
                    }
                    v_inc = v_j_0 &+ 1
                    (v_j_0, v_hx_0, v_lx_0, v_ly_0) = (v_inc, v_hx_1, v_lx_1, v_ly_1)
                    continue loop2
                } else {
                    v_j_1 = v_hx_0
                    break loop2
                }
            }
            loop6: while true {
                let v_cmp37: Bool = v_j_1 < v_conv
                if v_cmp37 {
                    let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_ly_0)
                    let v_arrayidx41: Int64 = try displaced((tableBase + 0), addOffset(0, scaled(Int64(v_idxprom40), 4)))
                    let v_value87: Float = try load(v_arrayidx41, Float.self)
                    let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_j_1)
                    let v_arrayidx43: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                    let v_value90: Float = try load(v_arrayidx43, Float.self)
                    let v_mul44: Float = v_value90 * v_value87
                    try store(v_arrayidx43, Float(v_mul44))
                    v_inc46 = v_j_1 &+ 1
                    v_j_1 = v_inc46
                    continue loop6
                } else {
                    v_retval_0 = 1
                    break loop6
                }
            }
        } else {
            let v_conv49: Int64 = Int64(truncatingIfNeeded: v_conv)
            let v_mul50: Int64 = 4 &* v_conv49
            try port_llvm_memset_p0_i64(v_out, 0, v_mul50, false)
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_floor1_look(_ v_vd: Int64, _ v_in: Int64) throws -> Int64 {
        var v_add: Int32 = 0
        var v_add5: Int32 = 0
        var v_call: Int64 = 0
        var v_hi_0: Int32 = 0
        var v_hi_1: Int32 = 0
        var v_hx_0: Int32 = 0
        var v_hx_1: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_i_5: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc13: Int32 = 0
        var v_inc28: Int32 = 0
        var v_inc40: Int32 = 0
        var v_inc55: Int32 = 0
        var v_inc92: Int32 = 0
        var v_inc99: Int32 = 0
        var v_j_0: Int32 = 0
        var v_lo_0: Int32 = 0
        var v_lo_1: Int32 = 0
        var v_lx_0: Int32 = 0
        var v_lx_1: Int32 = 0
        var v_n_0: Int32 = 0
        var v_sortpointer: Int64 = 0
        var v_value146: Int32 = 0
        var v_value151: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_sortpointer = try allocate(scaled(Int64(1), 520))
        stack.append(v_sortpointer)
        v_call = try port_calloc(1, 1328)
        let v_vi: Int64 = try displaced(v_call, 1296)
        try store(v_vi, Int64(v_in))
        let v_postlist: Int64 = try displaced(v_in, 836)
        let v_arrayidx: Int64 = try displaced(v_postlist, 4)
        let v_value9: Int32 = try load(v_arrayidx, Int32.self)
        let v_n1: Int64 = try displaced(v_call, 1288)
        try store(v_n1, Int32(v_value9))
        (v_n_0, v_i_0) = (0, 0)
        loop1: while true {
            let v_partitions: Int64 = try displaced(v_in, 0)
            let v_value21: Int32 = try load(v_partitions, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value21
            if v_cmp {
                let v_class_dim: Int64 = try displaced(v_in, 128)
                let v_partitionclass: Int64 = try displaced(v_in, 4)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx2: Int64 = try displaced(v_partitionclass, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value29: Int32 = try load(v_arrayidx2, Int32.self)
                let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_value29)
                let v_arrayidx4: Int64 = try displaced(v_class_dim, addOffset(0, scaled(Int64(v_idxprom3), 4)))
                let v_value32: Int32 = try load(v_arrayidx4, Int32.self)
                v_add = v_n_0 &+ v_value32
                v_inc = v_i_0 &+ 1
                (v_n_0, v_i_0) = (v_add, v_inc)
                continue loop1
            } else {
                break loop1
            }
        }
        v_add5 = v_n_0 &+ 2
        let v_posts: Int64 = try displaced(v_call, 1284)
        try store(v_posts, Int32(v_add5))
        v_i_1 = 0
        loop4: while true {
            let v_cmp7: Bool = v_i_1 < v_add5
            if v_cmp7 {
                let v_postlist9: Int64 = try displaced(v_in, 836)
                let v_arraydecay: Int64 = try displaced(v_postlist9, 0)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_add_ptr: Int64 = try displaced(v_arraydecay, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx11: Int64 = try displaced(v_sortpointer, addOffset(0, scaled(Int64(v_idxprom10), 8)))
                try store(v_arrayidx11, Int64(v_add_ptr))
                v_inc13 = v_i_1 &+ 1
                v_i_1 = v_inc13
                continue loop4
            } else {
                break loop4
            }
        }
        let v_arraydecay15: Int64 = try displaced(v_sortpointer, 0)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_add5)
        try port_qsort(v_arraydecay15, v_conv, 8, -120)
        v_i_2 = 0
        loop7: while true {
            let v_cmp17: Bool = v_i_2 < v_add5
            if v_cmp17 {
                let v_idxprom20: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx21: Int64 = try displaced(v_sortpointer, addOffset(0, scaled(Int64(v_idxprom20), 8)))
                let v_value68: Int64 = try load(v_arrayidx21, Int64.self)
                let v_postlist22: Int64 = try displaced(v_in, 836)
                let v_arraydecay23: Int64 = try displaced(v_postlist22, 0)
                let v_sub_ptr_lhs_cast: Int64 = Int64(truncatingIfNeeded: v_value68)
                let v_sub_ptr_rhs_cast: Int64 = Int64(truncatingIfNeeded: v_arraydecay23)
                let v_sub_ptr_sub: Int64 = v_sub_ptr_lhs_cast &- v_sub_ptr_rhs_cast
                let v_sub_ptr_div: Int64 = try signedDivision(v_sub_ptr_sub, 4, remainder: false)
                let v_conv24: Int32 = Int32(truncatingIfNeeded: v_sub_ptr_div)
                let v_forward_index: Int64 = try displaced(v_call, 260)
                let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx26: Int64 = try displaced(v_forward_index, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                try store(v_arrayidx26, Int32(v_conv24))
                v_inc28 = v_i_2 &+ 1
                v_i_2 = v_inc28
                continue loop7
            } else {
                v_i_3 = 0
                break loop7
            }
        }
        loop9: while true {
            let v_cmp31: Bool = v_i_3 < v_add5
            if v_cmp31 {
                let v_reverse_index: Int64 = try displaced(v_call, 520)
                let v_forward_index34: Int64 = try displaced(v_call, 260)
                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx36: Int64 = try displaced(v_forward_index34, addOffset(0, scaled(Int64(v_idxprom35), 4)))
                let v_value91: Int32 = try load(v_arrayidx36, Int32.self)
                let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_value91)
                let v_arrayidx38: Int64 = try displaced(v_reverse_index, addOffset(0, scaled(Int64(v_idxprom37), 4)))
                try store(v_arrayidx38, Int32(v_i_3))
                v_inc40 = v_i_3 &+ 1
                v_i_3 = v_inc40
                continue loop9
            } else {
                v_i_4 = 0
                break loop9
            }
        }
        loop11: while true {
            let v_cmp43: Bool = v_i_4 < v_add5
            if v_cmp43 {
                let v_postlist46: Int64 = try displaced(v_in, 836)
                let v_forward_index47: Int64 = try displaced(v_call, 260)
                let v_idxprom48: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx49: Int64 = try displaced(v_forward_index47, addOffset(0, scaled(Int64(v_idxprom48), 4)))
                let v_value106: Int32 = try load(v_arrayidx49, Int32.self)
                let v_idxprom50: Int64 = Int64(truncatingIfNeeded: v_value106)
                let v_arrayidx51: Int64 = try displaced(v_postlist46, addOffset(0, scaled(Int64(v_idxprom50), 4)))
                let v_value109: Int32 = try load(v_arrayidx51, Int32.self)
                let v_sorted_index: Int64 = try displaced(v_call, 0)
                let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx53: Int64 = try displaced(v_sorted_index, addOffset(0, scaled(Int64(v_idxprom52), 4)))
                try store(v_arrayidx53, Int32(v_value109))
                v_inc55 = v_i_4 &+ 1
                v_i_4 = v_inc55
                continue loop11
            } else {
                break loop11
            }
        }
        let v_mult: Int64 = try displaced(v_in, 832)
        let v_value116: Int32 = try load(v_mult, Int32.self)
        switch v_value116 {
        case 1:
            let v_quant_q: Int64 = try displaced(v_call, 1292)
            try store(v_quant_q, Int32(256))
        case 2:
            let v_quant_q58: Int64 = try displaced(v_call, 1292)
            try store(v_quant_q58, Int32(128))
        case 3:
            let v_quant_q60: Int64 = try displaced(v_call, 1292)
            try store(v_quant_q60, Int32(86))
        case 4:
            let v_quant_q62: Int64 = try displaced(v_call, 1292)
            try store(v_quant_q62, Int32(64))
        default:
            break
        }
        v_i_5 = 0
        loop19: while true {
            let v_sub: Int32 = v_add5 &- 2
            let v_cmp64: Bool = v_i_5 < v_sub
            if v_cmp64 {
                let v_n67: Int64 = try displaced(v_call, 1288)
                v_value146 = try load(v_n67, Int32.self)
                let v_postlist68: Int64 = try displaced(v_in, 836)
                let v_add69: Int32 = v_i_5 &+ 2
                let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_add69)
                let v_arrayidx71: Int64 = try displaced(v_postlist68, addOffset(0, scaled(Int64(v_idxprom70), 4)))
                v_value151 = try load(v_arrayidx71, Int32.self)
                (v_lo_0, v_hi_0, v_lx_0, v_hx_0, v_j_0) = (0, 1, 0, v_value146, 0)
                loop21: while true {
                    let v_add73: Int32 = v_i_5 &+ 2
                    let v_cmp74: Bool = v_j_0 < v_add73
                    if v_cmp74 {
                        let v_postlist77: Int64 = try displaced(v_in, 836)
                        let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx79: Int64 = try displaced(v_postlist77, addOffset(0, scaled(Int64(v_idxprom78), 4)))
                        let v_value171: Int32 = try load(v_arrayidx79, Int32.self)
                        let v_cmp80: Bool = v_value171 > v_lx_0
                        let v_cmp82: Bool = v_value171 < v_value151
                        let v_or_cond: Bool = v_cmp80 ? v_cmp82 : false
                        v_lo_1 = v_or_cond ? v_j_0 : v_lo_0
                        v_lx_1 = v_or_cond ? v_value171 : v_lx_0
                        let v_cmp84: Bool = v_value171 < v_hx_0
                        let v_cmp87: Bool = v_value171 > v_value151
                        let v_or_cond68: Bool = v_cmp84 ? v_cmp87 : false
                        v_hi_1 = v_or_cond68 ? v_j_0 : v_hi_0
                        v_hx_1 = v_or_cond68 ? v_value171 : v_hx_0
                        v_inc92 = v_j_0 &+ 1
                        (v_lo_0, v_hi_0, v_lx_0, v_hx_0, v_j_0) = (v_lo_1, v_hi_1, v_lx_1, v_hx_1, v_inc92)
                        continue loop21
                    } else {
                        break loop21
                    }
                }
                let v_loneighbor: Int64 = try displaced(v_call, 1032)
                let v_idxprom94: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx95: Int64 = try displaced(v_loneighbor, addOffset(0, scaled(Int64(v_idxprom94), 4)))
                try store(v_arrayidx95, Int32(v_lo_0))
                let v_hineighbor: Int64 = try displaced(v_call, 780)
                let v_idxprom96: Int64 = Int64(truncatingIfNeeded: v_i_5)
                let v_arrayidx97: Int64 = try displaced(v_hineighbor, addOffset(0, scaled(Int64(v_idxprom96), 4)))
                try store(v_arrayidx97, Int32(v_hi_0))
                v_inc99 = v_i_5 &+ 1
                v_i_5 = v_inc99
                continue loop19
            } else {
                break loop19
            }
        }
        return v_call
    }

    func port_floor1_pack(_ v_i: Int64, _ v_opb: Int64) throws -> Void {
        var v_add67: Int32 = 0
        var v_call55: Int32 = 0
        var v_count_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc45: Int32 = 0
        var v_inc48: Int32 = 0
        var v_inc78: Int32 = 0
        var v_inc81: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_maxclass_0: Int32 = 0
        var v_maxclass_1: Int32 = 0
        var v_value4: Int32 = 0
        var v_value40: Int32 = 0
        let v_postlist: Int64 = try displaced(v_i, 836)
        let v_arrayidx: Int64 = try displaced(v_postlist, 4)
        v_value4 = try load(v_arrayidx, Int32.self)
        let v_partitions: Int64 = try displaced(v_i, 0)
        let v_value6: Int32 = try load(v_partitions, Int32.self)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value6)
        try port_oggpack_write(v_opb, v_conv, 5)
        (v_j_0, v_maxclass_0) = (0, -1)
        loop1: while true {
            let v_partitions1: Int64 = try displaced(v_i, 0)
            let v_value19: Int32 = try load(v_partitions1, Int32.self)
            let v_cmp: Bool = v_j_0 < v_value19
            if v_cmp {
                let v_partitionclass: Int64 = try displaced(v_i, 4)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx3: Int64 = try displaced(v_partitionclass, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value27: Int32 = try load(v_arrayidx3, Int32.self)
                let v_conv4: Int64 = Int64(truncatingIfNeeded: v_value27)
                try port_oggpack_write(v_opb, v_conv4, 4)
                let v_partitionclass5: Int64 = try displaced(v_i, 4)
                let v_idxprom6: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx7: Int64 = try displaced(v_partitionclass5, addOffset(0, scaled(Int64(v_idxprom6), 4)))
                let v_value33: Int32 = try load(v_arrayidx7, Int32.self)
                let v_cmp8: Bool = v_maxclass_0 < v_value33
                if v_cmp8 {
                    let v_partitionclass10: Int64 = try displaced(v_i, 4)
                    let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx12: Int64 = try displaced(v_partitionclass10, addOffset(0, scaled(Int64(v_idxprom11), 4)))
                    v_value40 = try load(v_arrayidx12, Int32.self)
                    v_maxclass_1 = v_value40
                } else {
                    v_maxclass_1 = v_maxclass_0
                }
                v_inc = v_j_0 &+ 1
                (v_j_0, v_maxclass_0) = (v_inc, v_maxclass_1)
                continue loop1
            } else {
                v_j_1 = 0
                break loop1
            }
        }
        loop5: while true {
            let v_add: Int32 = v_maxclass_0 &+ 1
            let v_cmp14: Bool = v_j_1 < v_add
            if v_cmp14 {
                let v_class_dim: Int64 = try displaced(v_i, 128)
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx18: Int64 = try displaced(v_class_dim, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                let v_value54: Int32 = try load(v_arrayidx18, Int32.self)
                let v_sub: Int32 = v_value54 &- 1
                let v_conv19: Int64 = Int64(truncatingIfNeeded: v_sub)
                try port_oggpack_write(v_opb, v_conv19, 3)
                let v_class_subs: Int64 = try displaced(v_i, 192)
                let v_idxprom20: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx21: Int64 = try displaced(v_class_subs, addOffset(0, scaled(Int64(v_idxprom20), 4)))
                let v_value61: Int32 = try load(v_arrayidx21, Int32.self)
                let v_conv22: Int64 = Int64(truncatingIfNeeded: v_value61)
                try port_oggpack_write(v_opb, v_conv22, 2)
                let v_class_subs23: Int64 = try displaced(v_i, 192)
                let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx25: Int64 = try displaced(v_class_subs23, addOffset(0, scaled(Int64(v_idxprom24), 4)))
                let v_value67: Int32 = try load(v_arrayidx25, Int32.self)
                let v_tobool: Bool = v_value67 != 0
                if v_tobool {
                    let v_class_book: Int64 = try displaced(v_i, 256)
                    let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_j_1)
                    let v_arrayidx28: Int64 = try displaced(v_class_book, addOffset(0, scaled(Int64(v_idxprom27), 4)))
                    let v_value75: Int32 = try load(v_arrayidx28, Int32.self)
                    let v_conv29: Int64 = Int64(truncatingIfNeeded: v_value75)
                    try port_oggpack_write(v_opb, v_conv29, 8)
                } else {
                }
                v_k_0 = 0
                loop9: while true {
                    let v_class_subs32: Int64 = try displaced(v_i, 192)
                    let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_j_1)
                    let v_arrayidx34: Int64 = try displaced(v_class_subs32, addOffset(0, scaled(Int64(v_idxprom33), 4)))
                    let v_value87: Int32 = try load(v_arrayidx34, Int32.self)
                    let v_shl: Int32 = 1 << v_value87
                    let v_cmp35: Bool = v_k_0 < v_shl
                    if v_cmp35 {
                        let v_class_subbook: Int64 = try displaced(v_i, 320)
                        let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx39: Int64 = try displaced(v_class_subbook, addOffset(0, scaled(Int64(v_idxprom38), 32)))
                        let v_idxprom40: Int64 = Int64(truncatingIfNeeded: v_k_0)
                        let v_arrayidx41: Int64 = try displaced(v_arrayidx39, addOffset(0, scaled(Int64(v_idxprom40), 4)))
                        let v_value96: Int32 = try load(v_arrayidx41, Int32.self)
                        let v_add42: Int32 = v_value96 &+ 1
                        let v_conv43: Int64 = Int64(truncatingIfNeeded: v_add42)
                        try port_oggpack_write(v_opb, v_conv43, 8)
                        v_inc45 = v_k_0 &+ 1
                        v_k_0 = v_inc45
                        continue loop9
                    } else {
                        break loop9
                    }
                }
                v_inc48 = v_j_1 &+ 1
                v_j_1 = v_inc48
                continue loop5
            } else {
                break loop5
            }
        }
        let v_mult: Int64 = try displaced(v_i, 832)
        let v_value103: Int32 = try load(v_mult, Int32.self)
        let v_sub50: Int32 = v_value103 &- 1
        let v_conv51: Int64 = Int64(truncatingIfNeeded: v_sub50)
        try port_oggpack_write(v_opb, v_conv51, 2)
        let v_sub52: Int32 = v_value4 &- 1
        let v_call: Int32 = try port_ov_ilog(v_sub52)
        let v_conv53: Int64 = Int64(truncatingIfNeeded: v_call)
        try port_oggpack_write(v_opb, v_conv53, 4)
        let v_sub54: Int32 = v_value4 &- 1
        v_call55 = try port_ov_ilog(v_sub54)
        (v_count_0, v_k_1, v_j_2) = (0, 0, 0)
        loop13: while true {
            let v_partitions57: Int64 = try displaced(v_i, 0)
            let v_value124: Int32 = try load(v_partitions57, Int32.self)
            let v_cmp58: Bool = v_j_2 < v_value124
            if v_cmp58 {
                let v_class_dim61: Int64 = try displaced(v_i, 128)
                let v_partitionclass62: Int64 = try displaced(v_i, 4)
                let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx64: Int64 = try displaced(v_partitionclass62, addOffset(0, scaled(Int64(v_idxprom63), 4)))
                let v_value133: Int32 = try load(v_arrayidx64, Int32.self)
                let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_value133)
                let v_arrayidx66: Int64 = try displaced(v_class_dim61, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                let v_value136: Int32 = try load(v_arrayidx66, Int32.self)
                v_add67 = v_count_0 &+ v_value136
                v_k_2 = v_k_1
                loop15: while true {
                    let v_cmp69: Bool = v_k_2 < v_add67
                    if v_cmp69 {
                        let v_postlist72: Int64 = try displaced(v_i, 836)
                        let v_add73: Int32 = v_k_2 &+ 2
                        let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_add73)
                        let v_arrayidx75: Int64 = try displaced(v_postlist72, addOffset(0, scaled(Int64(v_idxprom74), 4)))
                        let v_value147: Int32 = try load(v_arrayidx75, Int32.self)
                        let v_conv76: Int64 = Int64(truncatingIfNeeded: v_value147)
                        try port_oggpack_write(v_opb, v_conv76, v_call55)
                        v_inc78 = v_k_2 &+ 1
                        v_k_2 = v_inc78
                        continue loop15
                    } else {
                        break loop15
                    }
                }
                v_inc81 = v_j_2 &+ 1
                (v_count_0, v_k_1, v_j_2) = (v_add67, v_k_2, v_inc81)
                continue loop13
            } else {
                break loop13
            }
        }
        return
    }

    func port_floor1_unpack(_ v_vi: Int64, _ v_opb: Int64) throws -> Int64 {
        var v_add119: Int32 = 0
        var v_call: Int64 = 0
        var v_conv103: Int32 = 0
        var v_count_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc142: Int32 = 0
        var v_inc145: Int32 = 0
        var v_inc161: Int32 = 0
        var v_inc181: Int32 = 0
        var v_inc94: Int32 = 0
        var v_inc97: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_j_4: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_k_2: Int32 = 0
        var v_maxclass_0: Int32 = 0
        var v_maxclass_1: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_sortpointer: Int64 = 0
        var v_value4: Int64 = 0
        var v_value50: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_sortpointer = try allocate(scaled(Int64(1), 520))
                stack.append(v_sortpointer)
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value4 = try load(v_codec_setup, Int64.self)
                v_call = try port_calloc(1, 1120)
                let v_call1: Int64 = try port_oggpack_read(v_opb, 5)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_call1)
                let v_partitions: Int64 = try displaced(v_call, 0)
                try store(v_partitions, Int32(v_conv))
                (v_maxclass_0, v_j_0) = (-1, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_partitions2: Int64 = try displaced(v_call, 0)
                let v_value21: Int32 = try load(v_partitions2, Int32.self)
                let v_cmp: Bool = v_j_0 < v_value21
                if v_cmp {
                    block = 2
                    continue
                }
                v_j_1 = 0
                block = 6
                continue
            case 2: // for.body
                let v_call4: Int64 = try port_oggpack_read(v_opb, 4)
                let v_conv5: Int32 = Int32(truncatingIfNeeded: v_call4)
                let v_partitionclass: Int64 = try displaced(v_call, 4)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_partitionclass, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx, Int32(v_conv5))
                let v_partitionclass6: Int64 = try displaced(v_call, 4)
                let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx8: Int64 = try displaced(v_partitionclass6, addOffset(0, scaled(Int64(v_idxprom7), 4)))
                let v_value35: Int32 = try load(v_arrayidx8, Int32.self)
                let v_cmp9: Bool = v_value35 < 0
                if v_cmp9 {
                    block = 31
                    continue
                }
                block = 3
                continue
            case 3: // if.end
                let v_partitionclass11: Int64 = try displaced(v_call, 4)
                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx13: Int64 = try displaced(v_partitionclass11, addOffset(0, scaled(Int64(v_idxprom12), 4)))
                let v_value43: Int32 = try load(v_arrayidx13, Int32.self)
                let v_cmp14: Bool = v_maxclass_0 < v_value43
                if v_cmp14 {
                    block = 4
                    continue
                }
                v_maxclass_1 = v_maxclass_0
                block = 5
                continue
            case 4: // if.then16
                let v_partitionclass17: Int64 = try displaced(v_call, 4)
                let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx19: Int64 = try displaced(v_partitionclass17, addOffset(0, scaled(Int64(v_idxprom18), 4)))
                v_value50 = try load(v_arrayidx19, Int32.self)
                v_maxclass_1 = v_value50
                block = 5
                continue
            case 5: // for.inc
                v_inc = v_j_0 &+ 1
                (v_maxclass_0, v_j_0) = (v_maxclass_1, v_inc)
                block = 1
                continue
            case 6: // for.cond21
                let v_add: Int32 = v_maxclass_0 &+ 1
                let v_cmp22: Bool = v_j_1 < v_add
                if v_cmp22 {
                    block = 7
                    continue
                }
                block = 17
                continue
            case 7: // for.body24
                let v_call25: Int64 = try port_oggpack_read(v_opb, 3)
                let v_add26: Int64 = v_call25 &+ 1
                let v_conv27: Int32 = Int32(truncatingIfNeeded: v_add26)
                let v_class_dim: Int64 = try displaced(v_call, 128)
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx29: Int64 = try displaced(v_class_dim, addOffset(0, scaled(Int64(v_idxprom28), 4)))
                try store(v_arrayidx29, Int32(v_conv27))
                let v_call30: Int64 = try port_oggpack_read(v_opb, 2)
                let v_conv31: Int32 = Int32(truncatingIfNeeded: v_call30)
                let v_class_subs: Int64 = try displaced(v_call, 192)
                let v_idxprom32: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx33: Int64 = try displaced(v_class_subs, addOffset(0, scaled(Int64(v_idxprom32), 4)))
                try store(v_arrayidx33, Int32(v_conv31))
                let v_class_subs34: Int64 = try displaced(v_call, 192)
                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx36: Int64 = try displaced(v_class_subs34, addOffset(0, scaled(Int64(v_idxprom35), 4)))
                let v_value77: Int32 = try load(v_arrayidx36, Int32.self)
                let v_cmp37: Bool = v_value77 < 0
                if v_cmp37 {
                    block = 31
                    continue
                }
                block = 8
                continue
            case 8: // if.end40
                let v_class_subs41: Int64 = try displaced(v_call, 192)
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx43: Int64 = try displaced(v_class_subs41, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                let v_value84: Int32 = try load(v_arrayidx43, Int32.self)
                let v_tobool: Bool = v_value84 != 0
                if v_tobool {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then44
                let v_call45: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv46: Int32 = Int32(truncatingIfNeeded: v_call45)
                let v_class_book: Int64 = try displaced(v_call, 256)
                let v_idxprom47: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx48: Int64 = try displaced(v_class_book, addOffset(0, scaled(Int64(v_idxprom47), 4)))
                try store(v_arrayidx48, Int32(v_conv46))
                block = 10
                continue
            case 10: // if.end49
                let v_class_book50: Int64 = try displaced(v_call, 256)
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx52: Int64 = try displaced(v_class_book50, addOffset(0, scaled(Int64(v_idxprom51), 4)))
                let v_value99: Int32 = try load(v_arrayidx52, Int32.self)
                let v_cmp53: Bool = v_value99 < 0
                if v_cmp53 {
                    block = 31
                    continue
                }
                block = 11
                continue
            case 11: // lor.lhs.false
                let v_class_book55: Int64 = try displaced(v_call, 256)
                let v_idxprom56: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx57: Int64 = try displaced(v_class_book55, addOffset(0, scaled(Int64(v_idxprom56), 4)))
                let v_value106: Int32 = try load(v_arrayidx57, Int32.self)
                let v_books: Int64 = try displaced(v_value4, 32)
                let v_value108: Int32 = try load(v_books, Int32.self)
                let v_cmp58: Bool = v_value106 >= v_value108
                if v_cmp58 {
                    block = 31
                    continue
                }
                v_k_0 = 0
                block = 12
                continue
            case 12: // for.cond62
                let v_class_subs63: Int64 = try displaced(v_call, 192)
                let v_idxprom64: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx65: Int64 = try displaced(v_class_subs63, addOffset(0, scaled(Int64(v_idxprom64), 4)))
                let v_value118: Int32 = try load(v_arrayidx65, Int32.self)
                let v_shl: Int32 = 1 << v_value118
                let v_cmp66: Bool = v_k_0 < v_shl
                if v_cmp66 {
                    block = 13
                    continue
                }
                block = 16
                continue
            case 13: // for.body68
                let v_call69: Int64 = try port_oggpack_read(v_opb, 8)
                let v_sub: Int64 = v_call69 &- 1
                let v_conv70: Int32 = Int32(truncatingIfNeeded: v_sub)
                let v_class_subbook: Int64 = try displaced(v_call, 320)
                let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx72: Int64 = try displaced(v_class_subbook, addOffset(0, scaled(Int64(v_idxprom71), 32)))
                let v_idxprom73: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx74: Int64 = try displaced(v_arrayidx72, addOffset(0, scaled(Int64(v_idxprom73), 4)))
                try store(v_arrayidx74, Int32(v_conv70))
                let v_class_subbook75: Int64 = try displaced(v_call, 320)
                let v_idxprom76: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx77: Int64 = try displaced(v_class_subbook75, addOffset(0, scaled(Int64(v_idxprom76), 32)))
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx79: Int64 = try displaced(v_arrayidx77, addOffset(0, scaled(Int64(v_idxprom78), 4)))
                let v_value137: Int32 = try load(v_arrayidx79, Int32.self)
                let v_cmp80: Bool = v_value137 < -1
                if v_cmp80 {
                    block = 31
                    continue
                }
                block = 14
                continue
            case 14: // lor.lhs.false82
                let v_class_subbook83: Int64 = try displaced(v_call, 320)
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx85: Int64 = try displaced(v_class_subbook83, addOffset(0, scaled(Int64(v_idxprom84), 32)))
                let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_k_0)
                let v_arrayidx87: Int64 = try displaced(v_arrayidx85, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                let v_value146: Int32 = try load(v_arrayidx87, Int32.self)
                let v_books88: Int64 = try displaced(v_value4, 32)
                let v_value148: Int32 = try load(v_books88, Int32.self)
                let v_cmp89: Bool = v_value146 >= v_value148
                if v_cmp89 {
                    block = 31
                    continue
                }
                block = 15
                continue
            case 15: // for.inc93
                v_inc94 = v_k_0 &+ 1
                v_k_0 = v_inc94
                block = 12
                continue
            case 16: // for.inc96
                v_inc97 = v_j_1 &+ 1
                v_j_1 = v_inc97
                block = 6
                continue
            case 17: // for.end98
                let v_call99: Int64 = try port_oggpack_read(v_opb, 2)
                let v_add100: Int64 = v_call99 &+ 1
                let v_conv101: Int32 = Int32(truncatingIfNeeded: v_add100)
                let v_mult: Int64 = try displaced(v_call, 832)
                try store(v_mult, Int32(v_conv101))
                let v_call102: Int64 = try port_oggpack_read(v_opb, 4)
                v_conv103 = Int32(truncatingIfNeeded: v_call102)
                let v_cmp104: Bool = v_conv103 < 0
                if v_cmp104 {
                    block = 31
                    continue
                }
                (v_count_0, v_k_1, v_j_2) = (0, 0, 0)
                block = 18
                continue
            case 18: // for.cond108
                let v_partitions109: Int64 = try displaced(v_call, 0)
                let v_value171: Int32 = try load(v_partitions109, Int32.self)
                let v_cmp110: Bool = v_j_2 < v_value171
                if v_cmp110 {
                    block = 19
                    continue
                }
                block = 24
                continue
            case 19: // for.body112
                let v_class_dim113: Int64 = try displaced(v_call, 128)
                let v_partitionclass114: Int64 = try displaced(v_call, 4)
                let v_idxprom115: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx116: Int64 = try displaced(v_partitionclass114, addOffset(0, scaled(Int64(v_idxprom115), 4)))
                let v_value180: Int32 = try load(v_arrayidx116, Int32.self)
                let v_idxprom117: Int64 = Int64(truncatingIfNeeded: v_value180)
                let v_arrayidx118: Int64 = try displaced(v_class_dim113, addOffset(0, scaled(Int64(v_idxprom117), 4)))
                let v_value183: Int32 = try load(v_arrayidx118, Int32.self)
                v_add119 = v_count_0 &+ v_value183
                let v_cmp120: Bool = v_add119 > 63
                if v_cmp120 {
                    block = 31
                    continue
                }
                v_k_2 = v_k_1
                block = 20
                continue
            case 20: // for.cond124
                let v_cmp125: Bool = v_k_2 < v_add119
                if v_cmp125 {
                    block = 21
                    continue
                }
                block = 23
                continue
            case 21: // for.body127
                let v_call128: Int64 = try port_oggpack_read(v_opb, v_conv103)
                let v_conv129: Int32 = Int32(truncatingIfNeeded: v_call128)
                let v_postlist: Int64 = try displaced(v_call, 836)
                let v_add130: Int32 = v_k_2 &+ 2
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_add130)
                let v_arrayidx132: Int64 = try displaced(v_postlist, addOffset(0, scaled(Int64(v_idxprom131), 4)))
                try store(v_arrayidx132, Int32(v_conv129))
                let v_cmp133: Bool = v_conv129 < 0
                let v_shl136: Int32 = 1 << v_conv103
                let v_cmp137: Bool = v_conv129 >= v_shl136
                let v_or_cond: Bool = v_cmp133 ? true : v_cmp137
                if v_or_cond {
                    block = 31
                    continue
                }
                block = 22
                continue
            case 22: // for.inc141
                v_inc142 = v_k_2 &+ 1
                v_k_2 = v_inc142
                block = 20
                continue
            case 23: // for.inc144
                v_inc145 = v_j_2 &+ 1
                (v_count_0, v_k_1, v_j_2) = (v_add119, v_k_2, v_inc145)
                block = 18
                continue
            case 24: // for.end146
                let v_postlist147: Int64 = try displaced(v_call, 836)
                let v_arrayidx148: Int64 = try displaced(v_postlist147, 0)
                try store(v_arrayidx148, Int32(0))
                let v_shl149: Int32 = 1 << v_conv103
                let v_postlist150: Int64 = try displaced(v_call, 836)
                let v_arrayidx151: Int64 = try displaced(v_postlist150, 4)
                try store(v_arrayidx151, Int32(v_shl149))
                v_j_3 = 0
                block = 25
                continue
            case 25: // for.cond152
                let v_add153: Int32 = v_count_0 &+ 2
                let v_cmp154: Bool = v_j_3 < v_add153
                if v_cmp154 {
                    block = 26
                    continue
                }
                block = 27
                continue
            case 26: // for.body156
                let v_postlist157: Int64 = try displaced(v_call, 836)
                let v_arraydecay: Int64 = try displaced(v_postlist157, 0)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_add_ptr: Int64 = try displaced(v_arraydecay, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_idxprom158: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx159: Int64 = try displaced(v_sortpointer, addOffset(0, scaled(Int64(v_idxprom158), 8)))
                try store(v_arrayidx159, Int64(v_add_ptr))
                v_inc161 = v_j_3 &+ 1
                v_j_3 = v_inc161
                block = 25
                continue
            case 27: // for.end162
                let v_arraydecay163: Int64 = try displaced(v_sortpointer, 0)
                let v_add164: Int32 = v_count_0 &+ 2
                let v_conv165: Int64 = Int64(truncatingIfNeeded: v_add164)
                try port_qsort(v_arraydecay163, v_conv165, 8, -120)
                v_j_4 = 1
                block = 28
                continue
            case 28: // for.cond166
                let v_add167: Int32 = v_count_0 &+ 2
                let v_cmp168: Bool = v_j_4 < v_add167
                if v_cmp168 {
                    block = 29
                    continue
                }
                v_retval_0 = v_call
                block = 32
                continue
            case 29: // for.body170
                let v_sub171: Int32 = v_j_4 &- 1
                let v_idxprom172: Int64 = Int64(truncatingIfNeeded: v_sub171)
                let v_arrayidx173: Int64 = try displaced(v_sortpointer, addOffset(0, scaled(Int64(v_idxprom172), 8)))
                let v_value249: Int64 = try load(v_arrayidx173, Int64.self)
                let v_value250: Int32 = try load(v_value249, Int32.self)
                let v_idxprom174: Int64 = Int64(truncatingIfNeeded: v_j_4)
                let v_arrayidx175: Int64 = try displaced(v_sortpointer, addOffset(0, scaled(Int64(v_idxprom174), 8)))
                let v_value253: Int64 = try load(v_arrayidx175, Int64.self)
                let v_value254: Int32 = try load(v_value253, Int32.self)
                let v_cmp176: Bool = v_value250 == v_value254
                if v_cmp176 {
                    block = 31
                    continue
                }
                block = 30
                continue
            case 30: // for.inc180
                v_inc181 = v_j_4 &+ 1
                v_j_4 = v_inc181
                block = 28
                continue
            case 31: // err_out
                try port_floor1_free_info(v_call)
                v_retval_0 = 0
                block = 32
                continue
            case 32: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_icomp(_ v_a: Int64, _ v_b: Int64) throws -> Int32 {
        let v_value2: Int64 = try load(v_a, Int64.self)
        let v_value3: Int32 = try load(v_value2, Int32.self)
        let v_value4: Int64 = try load(v_b, Int64.self)
        let v_value5: Int32 = try load(v_value4, Int32.self)
        let v_sub: Int32 = v_value3 &- v_value5
        return v_sub
    }

    func port_inspect_error(_ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_mask: Int64, _ v_mdct: Int64, _ v_info: Int64) throws -> Int32 {
        var v__: Int32 = 0
        var v_add40: Int32 = 0
        var v_call: Int32 = 0
        var v_call36: Int32 = 0
        var v_cond: Int32 = 0
        var v_div: Int32 = 0
        var v_err_0: Int32 = 0
        var v_err_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc23: Int32 = 0
        var v_inc41: Int32 = 0
        var v_mse_0: Int32 = 0
        var v_mul5: Int32 = 0
        var v_n_0: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_sub1: Int32 = 0
        var v_sub3: Int32 = 0
        var v_x_0: Int32 = 0
        var v_y_0: Int32 = 0
        var v_y_1: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_sub: Int32 = v_y1 &- v_y0
                v_sub1 = v_x1 &- v_x0
                let v_value9: Int32 = try port_llvm_abs_i32(v_sub, true)
                v_div = try signedDivision(v_sub, v_sub1, remainder: false)
                let v_cmp: Bool = v_sub < 0
                let v_sub2: Int32 = v_div &- 1
                let v_add: Int32 = v_div &+ 1
                v_cond = v_cmp ? v_sub2 : v_add
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_x0)
                let v_add_ptr: Int64 = try displaced(v_mask, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                v_call = try port_vorbis_dBquant(v_add_ptr)
                let v_mul: Int32 = v_div &* v_sub1
                let v_value21: Int32 = try port_llvm_abs_i32(v_mul, true)
                v_sub3 = v_value9 &- v_value21
                let v_sub4: Int32 = v_y0 &- v_call
                v_mul5 = v_sub4 &* v_sub4
                v_inc = 0 &+ 1
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_x0)
                let v_arrayidx: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value28: Float = try load(v_arrayidx, Float.self)
                let v_twofitatten: Int64 = try displaced(v_info, 1112)
                let v_value30: Float = try load(v_twofitatten, Float.self)
                let v_add6: Float = v_value28 + v_value30
                let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_x0)
                let v_arrayidx8: Int64 = try displaced(v_mask, addOffset(0, scaled(Int64(v_idxprom7), 4)))
                let v_value34: Float = try load(v_arrayidx8, Float.self)
                let v_cmp9: Bool = v_add6 >= v_value34
                if v_cmp9 {
                    block = 1
                    continue
                }
                block = 3
                continue
            case 1: // if.then
                let v_conv: Float = Float(v_y0)
                let v_maxover: Int64 = try displaced(v_info, 1096)
                let v_value42: Float = try load(v_maxover, Float.self)
                let v_add10: Float = v_conv + v_value42
                let v_conv11: Float = Float(v_call)
                let v_cmp12: Bool = v_add10 < v_conv11
                if v_cmp12 {
                    v_retval_0 = 1
                    block = 12
                    continue
                }
                block = 2
                continue
            case 2: // if.end
                let v_conv15: Float = Float(v_y0)
                let v_maxunder: Int64 = try displaced(v_info, 1100)
                let v_value51: Float = try load(v_maxunder, Float.self)
                let v_sub16: Float = v_conv15 - v_value51
                let v_conv17: Float = Float(v_call)
                let v_cmp18: Bool = v_sub16 > v_conv17
                if v_cmp18 {
                    v_retval_0 = 1
                    block = 12
                    continue
                }
                block = 3
                continue
            case 3: // if.end22
                (v_x_0, v_y_0, v_err_0, v_mse_0, v_n_0) = (v_x0, v_y0, 0, v_mul5, v_inc)
                block = 4
                continue
            case 4: // while.cond
                v_inc23 = v_x_0 &+ 1
                let v_cmp24: Bool = v_inc23 < v_x1
                if v_cmp24 {
                    block = 5
                    continue
                }
                block = 9
                continue
            case 5: // while.body
                let v_add26: Int32 = v_err_0 &+ v_sub3
                let v_cmp27: Bool = v_add26 >= v_sub1
                let v_sub30: Int32 = v_add26 &- v_sub1
                let v_add31: Int32 = v_y_0 &+ v_cond
                let v_add32: Int32 = v_y_0 &+ v_div
                v_y_1 = v_cmp27 ? v_add31 : v_add32
                v_err_1 = v_cmp27 ? v_sub30 : v_add26
                let v_idx_ext34: Int64 = Int64(truncatingIfNeeded: v_inc23)
                let v_add_ptr35: Int64 = try displaced(v_mask, addOffset(0, scaled(Int64(v_idx_ext34), 4)))
                v_call36 = try port_vorbis_dBquant(v_add_ptr35)
                let v_sub37: Int32 = v_y_1 &- v_call36
                let v_sub38: Int32 = v_y_1 &- v_call36
                let v_mul39: Int32 = v_sub37 &* v_sub38
                v_add40 = v_mse_0 &+ v_mul39
                v_inc41 = v_n_0 &+ 1
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_inc23)
                let v_arrayidx43: Int64 = try displaced(v_mdct, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                let v_value86: Float = try load(v_arrayidx43, Float.self)
                let v_twofitatten44: Int64 = try displaced(v_info, 1112)
                let v_value88: Float = try load(v_twofitatten44, Float.self)
                let v_add45: Float = v_value86 + v_value88
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_inc23)
                let v_arrayidx47: Int64 = try displaced(v_mask, addOffset(0, scaled(Int64(v_idxprom46), 4)))
                let v_value92: Float = try load(v_arrayidx47, Float.self)
                let v_cmp48: Bool = v_add45 >= v_value92
                let v_tobool: Bool = v_call36 != 0
                let v_or_cond: Bool = v_cmp48 ? v_tobool : false
                if v_or_cond {
                    block = 6
                    continue
                }
                block = 8
                continue
            case 6: // if.then51
                let v_conv52: Float = Float(v_y_1)
                let v_maxover53: Int64 = try displaced(v_info, 1096)
                let v_value100: Float = try load(v_maxover53, Float.self)
                let v_add54: Float = v_conv52 + v_value100
                let v_conv55: Float = Float(v_call36)
                let v_cmp56: Bool = v_add54 < v_conv55
                if v_cmp56 {
                    v_retval_0 = 1
                    block = 12
                    continue
                }
                block = 7
                continue
            case 7: // if.end59
                let v_conv60: Float = Float(v_y_1)
                let v_maxunder61: Int64 = try displaced(v_info, 1100)
                let v_value108: Float = try load(v_maxunder61, Float.self)
                let v_sub62: Float = v_conv60 - v_value108
                let v_conv63: Float = Float(v_call36)
                let v_cmp64: Bool = v_sub62 > v_conv63
                if v_cmp64 {
                    v_retval_0 = 1
                    block = 12
                    continue
                }
                block = 8
                continue
            case 8: // if.end69
                (v_x_0, v_y_0, v_err_0, v_mse_0, v_n_0) = (v_inc23, v_y_1, v_err_1, v_add40, v_inc41)
                block = 4
                continue
            case 9: // while.end
                let v_maxover70: Int64 = try displaced(v_info, 1096)
                let v_value115: Float = try load(v_maxover70, Float.self)
                let v_maxover71: Int64 = try displaced(v_info, 1096)
                let v_value117: Float = try load(v_maxover71, Float.self)
                let v_mul72: Float = v_value115 * v_value117
                let v_conv73: Float = Float(v_n_0)
                let v_div74: Float = v_mul72 / v_conv73
                let v_maxerr: Int64 = try displaced(v_info, 1104)
                let v_value122: Float = try load(v_maxerr, Float.self)
                let v_cmp75: Bool = v_div74 > v_value122
                if v_cmp75 {
                    v_retval_0 = 0
                    block = 12
                    continue
                }
                block = 10
                continue
            case 10: // if.end78
                let v_maxunder79: Int64 = try displaced(v_info, 1100)
                let v_value127: Float = try load(v_maxunder79, Float.self)
                let v_maxunder80: Int64 = try displaced(v_info, 1100)
                let v_value129: Float = try load(v_maxunder80, Float.self)
                let v_mul81: Float = v_value127 * v_value129
                let v_conv82: Float = Float(v_n_0)
                let v_div83: Float = v_mul81 / v_conv82
                let v_maxerr84: Int64 = try displaced(v_info, 1104)
                let v_value134: Float = try load(v_maxerr84, Float.self)
                let v_cmp85: Bool = v_div83 > v_value134
                if v_cmp85 {
                    v_retval_0 = 0
                    block = 12
                    continue
                }
                block = 11
                continue
            case 11: // if.end88
                let v_div89: Int32 = try signedDivision(v_mse_0, v_n_0, remainder: false)
                let v_conv90: Float = Float(v_div89)
                let v_maxerr91: Int64 = try displaced(v_info, 1104)
                let v_value141: Float = try load(v_maxerr91, Float.self)
                let v_cmp92: Bool = v_conv90 > v_value141
                v__ = v_cmp92 ? 1 : 0
                v_retval_0 = v__
                block = 12
                continue
            case 12: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_post_Y(_ v_A: Int64, _ v_B: Int64, _ v_pos: Int32) throws -> Int32 {
        var v_retval_0: Int32 = 0
        var v_shr: Int32 = 0
        var v_value13: Int32 = 0
        var v_value25: Int32 = 0
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_pos)
        let v_arrayidx: Int64 = try displaced(v_A, addOffset(0, scaled(Int64(v_idxprom), 4)))
        let v_value5: Int32 = try load(v_arrayidx, Int32.self)
        let v_cmp: Bool = v_value5 < 0
        if v_cmp {
            let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_pos)
            let v_arrayidx2: Int64 = try displaced(v_B, addOffset(0, scaled(Int64(v_idxprom1), 4)))
            v_value13 = try load(v_arrayidx2, Int32.self)
            v_retval_0 = v_value13
        } else {
            let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_pos)
            let v_arrayidx4: Int64 = try displaced(v_B, addOffset(0, scaled(Int64(v_idxprom3), 4)))
            let v_value18: Int32 = try load(v_arrayidx4, Int32.self)
            let v_cmp5: Bool = v_value18 < 0
            if v_cmp5 {
                let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_pos)
                let v_arrayidx8: Int64 = try displaced(v_A, addOffset(0, scaled(Int64(v_idxprom7), 4)))
                v_value25 = try load(v_arrayidx8, Int32.self)
                v_retval_0 = v_value25
            } else {
                let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_pos)
                let v_arrayidx11: Int64 = try displaced(v_A, addOffset(0, scaled(Int64(v_idxprom10), 4)))
                let v_value29: Int32 = try load(v_arrayidx11, Int32.self)
                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_pos)
                let v_arrayidx13: Int64 = try displaced(v_B, addOffset(0, scaled(Int64(v_idxprom12), 4)))
                let v_value32: Int32 = try load(v_arrayidx13, Int32.self)
                let v_add: Int32 = v_value29 &+ v_value32
                v_shr = v_add >> 1
                v_retval_0 = v_shr
            }
        }
        return v_retval_0
    }

    func port_render_line(_ v_n: Int32, _ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_d: Int64) throws -> Void {
        var v_cond: Int32 = 0
        var v_div: Int32 = 0
        var v_err_0: Int32 = 0
        var v_err_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_n_addr_0: Int32 = 0
        var v_sub1: Int32 = 0
        var v_sub3: Int32 = 0
        var v_x_0: Int32 = 0
        var v_y_0: Int32 = 0
        var v_y_1: Int32 = 0
        let v_sub: Int32 = v_y1 &- v_y0
        v_sub1 = v_x1 &- v_x0
        let v_value8: Int32 = try port_llvm_abs_i32(v_sub, true)
        v_div = try signedDivision(v_sub, v_sub1, remainder: false)
        let v_cmp: Bool = v_sub < 0
        let v_sub2: Int32 = v_div &- 1
        let v_add: Int32 = v_div &+ 1
        v_cond = v_cmp ? v_sub2 : v_add
        let v_mul: Int32 = v_div &* v_sub1
        let v_value16: Int32 = try port_llvm_abs_i32(v_mul, true)
        v_sub3 = v_value8 &- v_value16
        let v_cmp4: Bool = v_n > v_x1
        v_n_addr_0 = v_cmp4 ? v_x1 : v_n
        let v_cmp5: Bool = v_x0 < v_n_addr_0
        if v_cmp5 {
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_y0)
            let v_arrayidx: Int64 = try displaced((tableBase + 0), addOffset(0, scaled(Int64(v_idxprom), 4)))
            let v_value27: Float = try load(v_arrayidx, Float.self)
            let v_idxprom7: Int64 = Int64(truncatingIfNeeded: v_x0)
            let v_arrayidx8: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom7), 4)))
            let v_value30: Float = try load(v_arrayidx8, Float.self)
            let v_mul9: Float = v_value30 * v_value27
            try store(v_arrayidx8, Float(v_mul9))
        } else {
        }
        (v_x_0, v_y_0, v_err_0) = (v_x0, v_y0, 0)
        loop3: while true {
            v_inc = v_x_0 &+ 1
            let v_cmp11: Bool = v_inc < v_n_addr_0
            if v_cmp11 {
                let v_add12: Int32 = v_err_0 &+ v_sub3
                let v_cmp13: Bool = v_add12 >= v_sub1
                let v_sub15: Int32 = v_add12 &- v_sub1
                let v_add16: Int32 = v_y_0 &+ v_cond
                let v_add17: Int32 = v_y_0 &+ v_div
                v_y_1 = v_cmp13 ? v_add16 : v_add17
                v_err_1 = v_cmp13 ? v_sub15 : v_add12
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_y_1)
                let v_arrayidx20: Int64 = try displaced((tableBase + 0), addOffset(0, scaled(Int64(v_idxprom19), 4)))
                let v_value53: Float = try load(v_arrayidx20, Float.self)
                let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_inc)
                let v_arrayidx22: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom21), 4)))
                let v_value56: Float = try load(v_arrayidx22, Float.self)
                let v_mul23: Float = v_value56 * v_value53
                try store(v_arrayidx22, Float(v_mul23))
                (v_x_0, v_y_0, v_err_0) = (v_inc, v_y_1, v_err_1)
                continue loop3
            } else {
                break loop3
            }
        }
        return
    }

    func port_render_line0(_ v_n: Int32, _ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_d: Int64) throws -> Void {
        var v_cond: Int32 = 0
        var v_div: Int32 = 0
        var v_err_0: Int32 = 0
        var v_err_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_n_addr_0: Int32 = 0
        var v_sub1: Int32 = 0
        var v_sub3: Int32 = 0
        var v_x_0: Int32 = 0
        var v_y_0: Int32 = 0
        var v_y_1: Int32 = 0
        let v_sub: Int32 = v_y1 &- v_y0
        v_sub1 = v_x1 &- v_x0
        let v_value8: Int32 = try port_llvm_abs_i32(v_sub, true)
        v_div = try signedDivision(v_sub, v_sub1, remainder: false)
        let v_cmp: Bool = v_sub < 0
        let v_sub2: Int32 = v_div &- 1
        let v_add: Int32 = v_div &+ 1
        v_cond = v_cmp ? v_sub2 : v_add
        let v_mul: Int32 = v_div &* v_sub1
        let v_value16: Int32 = try port_llvm_abs_i32(v_mul, true)
        v_sub3 = v_value8 &- v_value16
        let v_cmp4: Bool = v_n > v_x1
        v_n_addr_0 = v_cmp4 ? v_x1 : v_n
        let v_cmp5: Bool = v_x0 < v_n_addr_0
        if v_cmp5 {
            let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_x0)
            let v_arrayidx: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom), 4)))
            try store(v_arrayidx, Int32(v_y0))
        } else {
        }
        (v_x_0, v_y_0, v_err_0) = (v_x0, v_y0, 0)
        loop3: while true {
            v_inc = v_x_0 &+ 1
            let v_cmp8: Bool = v_inc < v_n_addr_0
            if v_cmp8 {
                let v_add9: Int32 = v_err_0 &+ v_sub3
                let v_cmp10: Bool = v_add9 >= v_sub1
                let v_sub12: Int32 = v_add9 &- v_sub1
                let v_add13: Int32 = v_y_0 &+ v_cond
                let v_add14: Int32 = v_y_0 &+ v_div
                v_y_1 = v_cmp10 ? v_add13 : v_add14
                v_err_1 = v_cmp10 ? v_sub12 : v_add9
                let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_inc)
                let v_arrayidx17: Int64 = try displaced(v_d, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                try store(v_arrayidx17, Int32(v_y_1))
                (v_x_0, v_y_0, v_err_0) = (v_inc, v_y_1, v_err_1)
                continue loop3
            } else {
                break loop3
            }
        }
        return
    }

    func port_render_point(_ v_x0: Int32, _ v_x1: Int32, _ v_y0: Int32, _ v_y1: Int32, _ v_x: Int32) throws -> Int32 {
        let v_and: Int32 = v_y0 & 32767
        let v_and1: Int32 = v_y1 & 32767
        let v_sub: Int32 = v_and1 &- v_and
        let v_sub2: Int32 = v_x1 &- v_x0
        let v_value9: Int32 = try port_llvm_abs_i32(v_sub, true)
        let v_sub3: Int32 = v_x &- v_x0
        let v_mul: Int32 = v_value9 &* v_sub3
        let v_div: Int32 = try signedDivision(v_mul, v_sub2, remainder: false)
        let v_cmp: Bool = v_sub < 0
        let v_sub4: Int32 = v_and &- v_div
        let v_add: Int32 = v_and &+ v_div
        let v_retval_0: Int32 = v_cmp ? v_sub4 : v_add
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_dBquant(_ v_x: Int64) throws -> Int32 {
        let v_value1: Float = try load(v_x, Float.self)
        let v_mul: Float = v_value1 * Float(bitPattern: 1089080993)
        let v_add: Float = v_mul + Float(bitPattern: 1149231104)
        let v_conv: Int32 = truncateInteger(v_add, Int32.self)
        let v_cmp: Bool = v_conv > 1023
        let v_cmp2: Bool = v_conv < 0
        let v__conv: Int32 = v_cmp2 ? 0 : v_conv
        let v_retval_0: Int32 = v_cmp ? 1023 : v__conv
        return v_retval_0
    }
}
