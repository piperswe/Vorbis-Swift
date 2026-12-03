// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/mdct.c
extension Kernel {
    func port_mdct_backward(_ v_init: Int64, _ v_in: Int64, _ v_out: Int64) throws -> Void {
        var v_T_0: Int64 = 0
        var v_T_1: Int64 = 0
        var v_T_2: Int64 = 0
        var v_add_ptr10: Int64 = 0
        var v_add_ptr100: Int64 = 0
        var v_add_ptr104: Int64 = 0
        var v_add_ptr106: Int64 = 0
        var v_add_ptr175: Int64 = 0
        var v_add_ptr176: Int64 = 0
        var v_add_ptr177: Int64 = 0
        var v_add_ptr184: Int64 = 0
        var v_add_ptr186: Int64 = 0
        var v_add_ptr188: Int64 = 0
        var v_add_ptr189: Int64 = 0
        var v_add_ptr206: Int64 = 0
        var v_add_ptr213: Int64 = 0
        var v_add_ptr217: Int64 = 0
        var v_add_ptr219: Int64 = 0
        var v_add_ptr221: Int64 = 0
        var v_add_ptr230: Int64 = 0
        var v_add_ptr3: Int64 = 0
        var v_add_ptr41: Int64 = 0
        var v_add_ptr42: Int64 = 0
        var v_add_ptr45: Int64 = 0
        var v_add_ptr49: Int64 = 0
        var v_add_ptr52: Int64 = 0
        var v_add_ptr54: Int64 = 0
        var v_add_ptr7: Int64 = 0
        var v_add_ptr86: Int64 = 0
        var v_add_ptr87: Int64 = 0
        var v_add_ptr9: Int64 = 0
        var v_add_ptr96: Int64 = 0
        var v_iX_0: Int64 = 0
        var v_iX_1: Int64 = 0
        var v_iX101_0: Int64 = 0
        var v_iX101_1: Int64 = 0
        var v_iX101_2: Int64 = 0
        var v_oX_0: Int64 = 0
        var v_oX_1: Int64 = 0
        var v_oX1_0: Int64 = 0
        var v_oX1_1: Int64 = 0
        var v_oX1_2: Int64 = 0
        var v_oX2_0: Int64 = 0
        var v_oX2_1: Int64 = 0
        var v_shr: Int32 = 0
        var v_shr2: Int32 = 0
        let v_n1: Int64 = try displaced(v_init, 0)
        let v_value4: Int32 = try load(v_n1, Int32.self)
        v_shr = v_value4 >> 1
        v_shr2 = v_value4 >> 2
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idx_ext), 4)))
        v_add_ptr3 = try displaced(v_add_ptr, -28)
        let v_idx_ext4: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr5: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext4), 4)))
        let v_idx_ext6: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr7 = try displaced(v_add_ptr5, addOffset(0, scaled(Int64(v_idx_ext6), 4)))
        let v_trig: Int64 = try displaced(v_init, 8)
        let v_value15: Int64 = try load(v_trig, Int64.self)
        let v_idx_ext8: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr9 = try displaced(v_value15, addOffset(0, scaled(Int64(v_idx_ext8), 4)))
        (v_iX_0, v_oX_0, v_T_0) = (v_add_ptr3, v_add_ptr7, v_add_ptr9)
        loop1: while true {
            v_add_ptr10 = try displaced(v_oX_0, -16)
            let v_arrayidx: Int64 = try displaced(v_iX_0, 8)
            let v_value28: Float = try load(v_arrayidx, Float.self)
            let v_fneg: Float = -(v_value28)
            let v_arrayidx11: Int64 = try displaced(v_T_0, 12)
            let v_value31: Float = try load(v_arrayidx11, Float.self)
            let v_mul: Float = v_fneg * v_value31
            let v_arrayidx12: Int64 = try displaced(v_iX_0, 0)
            let v_value34: Float = try load(v_arrayidx12, Float.self)
            let v_arrayidx13: Int64 = try displaced(v_T_0, 8)
            let v_value36: Float = try load(v_arrayidx13, Float.self)
            let v_mul14: Float = v_value34 * v_value36
            let v_sub: Float = v_mul - v_mul14
            let v_arrayidx15: Int64 = try displaced(v_add_ptr10, 0)
            try store(v_arrayidx15, Float(v_sub))
            let v_arrayidx16: Int64 = try displaced(v_iX_0, 0)
            let v_value42: Float = try load(v_arrayidx16, Float.self)
            let v_arrayidx17: Int64 = try displaced(v_T_0, 12)
            let v_value44: Float = try load(v_arrayidx17, Float.self)
            let v_mul18: Float = v_value42 * v_value44
            let v_arrayidx19: Int64 = try displaced(v_iX_0, 8)
            let v_value47: Float = try load(v_arrayidx19, Float.self)
            let v_arrayidx20: Int64 = try displaced(v_T_0, 8)
            let v_value49: Float = try load(v_arrayidx20, Float.self)
            let v_mul21: Float = v_value47 * v_value49
            let v_sub22: Float = v_mul18 - v_mul21
            let v_arrayidx23: Int64 = try displaced(v_add_ptr10, 4)
            try store(v_arrayidx23, Float(v_sub22))
            let v_arrayidx24: Int64 = try displaced(v_iX_0, 24)
            let v_value55: Float = try load(v_arrayidx24, Float.self)
            let v_fneg25: Float = -(v_value55)
            let v_arrayidx26: Int64 = try displaced(v_T_0, 4)
            let v_value58: Float = try load(v_arrayidx26, Float.self)
            let v_mul27: Float = v_fneg25 * v_value58
            let v_arrayidx28: Int64 = try displaced(v_iX_0, 16)
            let v_value61: Float = try load(v_arrayidx28, Float.self)
            let v_arrayidx29: Int64 = try displaced(v_T_0, 0)
            let v_value63: Float = try load(v_arrayidx29, Float.self)
            let v_mul30: Float = v_value61 * v_value63
            let v_sub31: Float = v_mul27 - v_mul30
            let v_arrayidx32: Int64 = try displaced(v_add_ptr10, 8)
            try store(v_arrayidx32, Float(v_sub31))
            let v_arrayidx33: Int64 = try displaced(v_iX_0, 16)
            let v_value69: Float = try load(v_arrayidx33, Float.self)
            let v_arrayidx34: Int64 = try displaced(v_T_0, 4)
            let v_value71: Float = try load(v_arrayidx34, Float.self)
            let v_mul35: Float = v_value69 * v_value71
            let v_arrayidx36: Int64 = try displaced(v_iX_0, 24)
            let v_value74: Float = try load(v_arrayidx36, Float.self)
            let v_arrayidx37: Int64 = try displaced(v_T_0, 0)
            let v_value76: Float = try load(v_arrayidx37, Float.self)
            let v_mul38: Float = v_value74 * v_value76
            let v_sub39: Float = v_mul35 - v_mul38
            let v_arrayidx40: Int64 = try displaced(v_add_ptr10, 12)
            try store(v_arrayidx40, Float(v_sub39))
            v_add_ptr41 = try displaced(v_iX_0, -32)
            v_add_ptr42 = try displaced(v_T_0, 16)
            let v_cmp: Bool = UInt64(bitPattern: v_add_ptr41) >= UInt64(bitPattern: v_in)
            if v_cmp {
                (v_iX_0, v_oX_0, v_T_0) = (v_add_ptr41, v_add_ptr10, v_add_ptr42)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_idx_ext43: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr44: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idx_ext43), 4)))
        v_add_ptr45 = try displaced(v_add_ptr44, -32)
        let v_idx_ext46: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr47: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext46), 4)))
        let v_idx_ext48: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr49 = try displaced(v_add_ptr47, addOffset(0, scaled(Int64(v_idx_ext48), 4)))
        let v_trig50: Int64 = try displaced(v_init, 8)
        let v_value92: Int64 = try load(v_trig50, Int64.self)
        let v_idx_ext51: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr52 = try displaced(v_value92, addOffset(0, scaled(Int64(v_idx_ext51), 4)))
        (v_iX_1, v_oX_1, v_T_1) = (v_add_ptr45, v_add_ptr49, v_add_ptr52)
        loop3: while true {
            v_add_ptr54 = try displaced(v_T_1, -16)
            let v_arrayidx55: Int64 = try displaced(v_iX_1, 16)
            let v_value104: Float = try load(v_arrayidx55, Float.self)
            let v_arrayidx56: Int64 = try displaced(v_add_ptr54, 12)
            let v_value106: Float = try load(v_arrayidx56, Float.self)
            let v_mul57: Float = v_value104 * v_value106
            let v_arrayidx58: Int64 = try displaced(v_iX_1, 24)
            let v_value109: Float = try load(v_arrayidx58, Float.self)
            let v_arrayidx59: Int64 = try displaced(v_add_ptr54, 8)
            let v_value111: Float = try load(v_arrayidx59, Float.self)
            let v_mul60: Float = v_value109 * v_value111
            let v_add: Float = v_mul57 + v_mul60
            let v_arrayidx61: Int64 = try displaced(v_oX_1, 0)
            try store(v_arrayidx61, Float(v_add))
            let v_arrayidx62: Int64 = try displaced(v_iX_1, 16)
            let v_value117: Float = try load(v_arrayidx62, Float.self)
            let v_arrayidx63: Int64 = try displaced(v_add_ptr54, 8)
            let v_value119: Float = try load(v_arrayidx63, Float.self)
            let v_mul64: Float = v_value117 * v_value119
            let v_arrayidx65: Int64 = try displaced(v_iX_1, 24)
            let v_value122: Float = try load(v_arrayidx65, Float.self)
            let v_arrayidx66: Int64 = try displaced(v_add_ptr54, 12)
            let v_value124: Float = try load(v_arrayidx66, Float.self)
            let v_mul67: Float = v_value122 * v_value124
            let v_sub68: Float = v_mul64 - v_mul67
            let v_arrayidx69: Int64 = try displaced(v_oX_1, 4)
            try store(v_arrayidx69, Float(v_sub68))
            let v_arrayidx70: Int64 = try displaced(v_iX_1, 0)
            let v_value130: Float = try load(v_arrayidx70, Float.self)
            let v_arrayidx71: Int64 = try displaced(v_add_ptr54, 4)
            let v_value132: Float = try load(v_arrayidx71, Float.self)
            let v_mul72: Float = v_value130 * v_value132
            let v_arrayidx73: Int64 = try displaced(v_iX_1, 8)
            let v_value135: Float = try load(v_arrayidx73, Float.self)
            let v_arrayidx74: Int64 = try displaced(v_add_ptr54, 0)
            let v_value137: Float = try load(v_arrayidx74, Float.self)
            let v_mul75: Float = v_value135 * v_value137
            let v_add76: Float = v_mul72 + v_mul75
            let v_arrayidx77: Int64 = try displaced(v_oX_1, 8)
            try store(v_arrayidx77, Float(v_add76))
            let v_arrayidx78: Int64 = try displaced(v_iX_1, 0)
            let v_value143: Float = try load(v_arrayidx78, Float.self)
            let v_arrayidx79: Int64 = try displaced(v_add_ptr54, 0)
            let v_value145: Float = try load(v_arrayidx79, Float.self)
            let v_mul80: Float = v_value143 * v_value145
            let v_arrayidx81: Int64 = try displaced(v_iX_1, 8)
            let v_value148: Float = try load(v_arrayidx81, Float.self)
            let v_arrayidx82: Int64 = try displaced(v_add_ptr54, 4)
            let v_value150: Float = try load(v_arrayidx82, Float.self)
            let v_mul83: Float = v_value148 * v_value150
            let v_sub84: Float = v_mul80 - v_mul83
            let v_arrayidx85: Int64 = try displaced(v_oX_1, 12)
            try store(v_arrayidx85, Float(v_sub84))
            v_add_ptr86 = try displaced(v_iX_1, -32)
            v_add_ptr87 = try displaced(v_oX_1, 16)
            let v_cmp89: Bool = UInt64(bitPattern: v_add_ptr86) >= UInt64(bitPattern: v_in)
            if v_cmp89 {
                (v_iX_1, v_oX_1, v_T_1) = (v_add_ptr86, v_add_ptr87, v_add_ptr54)
                continue loop3
            } else {
                break loop3
            }
        }
        let v_idx_ext91: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr92: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext91), 4)))
        try port_mdct_butterflies(v_init, v_add_ptr92, v_shr)
        try port_mdct_bitreverse(v_init, v_out)
        let v_idx_ext93: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr94: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext93), 4)))
        let v_idx_ext95: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr96 = try displaced(v_add_ptr94, addOffset(0, scaled(Int64(v_idx_ext95), 4)))
        let v_idx_ext97: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr98: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext97), 4)))
        let v_idx_ext99: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr100 = try displaced(v_add_ptr98, addOffset(0, scaled(Int64(v_idx_ext99), 4)))
        let v_trig102: Int64 = try displaced(v_init, 8)
        let v_value173: Int64 = try load(v_trig102, Int64.self)
        let v_idx_ext103: Int64 = Int64(truncatingIfNeeded: v_shr)
        v_add_ptr104 = try displaced(v_value173, addOffset(0, scaled(Int64(v_idx_ext103), 4)))
        (v_T_2, v_oX1_0, v_oX2_0, v_iX101_0) = (v_add_ptr104, v_add_ptr96, v_add_ptr100, v_out)
        loop5: while true {
            v_add_ptr106 = try displaced(v_oX1_0, -16)
            let v_arrayidx107: Int64 = try displaced(v_iX101_0, 0)
            let v_value187: Float = try load(v_arrayidx107, Float.self)
            let v_arrayidx108: Int64 = try displaced(v_T_2, 4)
            let v_value189: Float = try load(v_arrayidx108, Float.self)
            let v_mul109: Float = v_value187 * v_value189
            let v_arrayidx110: Int64 = try displaced(v_iX101_0, 4)
            let v_value192: Float = try load(v_arrayidx110, Float.self)
            let v_arrayidx111: Int64 = try displaced(v_T_2, 0)
            let v_value194: Float = try load(v_arrayidx111, Float.self)
            let v_mul112: Float = v_value192 * v_value194
            let v_sub113: Float = v_mul109 - v_mul112
            let v_arrayidx114: Int64 = try displaced(v_add_ptr106, 12)
            try store(v_arrayidx114, Float(v_sub113))
            let v_arrayidx115: Int64 = try displaced(v_iX101_0, 0)
            let v_value200: Float = try load(v_arrayidx115, Float.self)
            let v_arrayidx116: Int64 = try displaced(v_T_2, 0)
            let v_value202: Float = try load(v_arrayidx116, Float.self)
            let v_mul117: Float = v_value200 * v_value202
            let v_arrayidx118: Int64 = try displaced(v_iX101_0, 4)
            let v_value205: Float = try load(v_arrayidx118, Float.self)
            let v_arrayidx119: Int64 = try displaced(v_T_2, 4)
            let v_value207: Float = try load(v_arrayidx119, Float.self)
            let v_mul120: Float = v_value205 * v_value207
            let v_add121: Float = v_mul117 + v_mul120
            let v_fneg122: Float = -(v_add121)
            let v_arrayidx123: Int64 = try displaced(v_oX2_0, 0)
            try store(v_arrayidx123, Float(v_fneg122))
            let v_arrayidx124: Int64 = try displaced(v_iX101_0, 8)
            let v_value214: Float = try load(v_arrayidx124, Float.self)
            let v_arrayidx125: Int64 = try displaced(v_T_2, 12)
            let v_value216: Float = try load(v_arrayidx125, Float.self)
            let v_mul126: Float = v_value214 * v_value216
            let v_arrayidx127: Int64 = try displaced(v_iX101_0, 12)
            let v_value219: Float = try load(v_arrayidx127, Float.self)
            let v_arrayidx128: Int64 = try displaced(v_T_2, 8)
            let v_value221: Float = try load(v_arrayidx128, Float.self)
            let v_mul129: Float = v_value219 * v_value221
            let v_sub130: Float = v_mul126 - v_mul129
            let v_arrayidx131: Int64 = try displaced(v_add_ptr106, 8)
            try store(v_arrayidx131, Float(v_sub130))
            let v_arrayidx132: Int64 = try displaced(v_iX101_0, 8)
            let v_value227: Float = try load(v_arrayidx132, Float.self)
            let v_arrayidx133: Int64 = try displaced(v_T_2, 8)
            let v_value229: Float = try load(v_arrayidx133, Float.self)
            let v_mul134: Float = v_value227 * v_value229
            let v_arrayidx135: Int64 = try displaced(v_iX101_0, 12)
            let v_value232: Float = try load(v_arrayidx135, Float.self)
            let v_arrayidx136: Int64 = try displaced(v_T_2, 12)
            let v_value234: Float = try load(v_arrayidx136, Float.self)
            let v_mul137: Float = v_value232 * v_value234
            let v_add138: Float = v_mul134 + v_mul137
            let v_fneg139: Float = -(v_add138)
            let v_arrayidx140: Int64 = try displaced(v_oX2_0, 4)
            try store(v_arrayidx140, Float(v_fneg139))
            let v_arrayidx141: Int64 = try displaced(v_iX101_0, 16)
            let v_value241: Float = try load(v_arrayidx141, Float.self)
            let v_arrayidx142: Int64 = try displaced(v_T_2, 20)
            let v_value243: Float = try load(v_arrayidx142, Float.self)
            let v_mul143: Float = v_value241 * v_value243
            let v_arrayidx144: Int64 = try displaced(v_iX101_0, 20)
            let v_value246: Float = try load(v_arrayidx144, Float.self)
            let v_arrayidx145: Int64 = try displaced(v_T_2, 16)
            let v_value248: Float = try load(v_arrayidx145, Float.self)
            let v_mul146: Float = v_value246 * v_value248
            let v_sub147: Float = v_mul143 - v_mul146
            let v_arrayidx148: Int64 = try displaced(v_add_ptr106, 4)
            try store(v_arrayidx148, Float(v_sub147))
            let v_arrayidx149: Int64 = try displaced(v_iX101_0, 16)
            let v_value254: Float = try load(v_arrayidx149, Float.self)
            let v_arrayidx150: Int64 = try displaced(v_T_2, 16)
            let v_value256: Float = try load(v_arrayidx150, Float.self)
            let v_mul151: Float = v_value254 * v_value256
            let v_arrayidx152: Int64 = try displaced(v_iX101_0, 20)
            let v_value259: Float = try load(v_arrayidx152, Float.self)
            let v_arrayidx153: Int64 = try displaced(v_T_2, 20)
            let v_value261: Float = try load(v_arrayidx153, Float.self)
            let v_mul154: Float = v_value259 * v_value261
            let v_add155: Float = v_mul151 + v_mul154
            let v_fneg156: Float = -(v_add155)
            let v_arrayidx157: Int64 = try displaced(v_oX2_0, 8)
            try store(v_arrayidx157, Float(v_fneg156))
            let v_arrayidx158: Int64 = try displaced(v_iX101_0, 24)
            let v_value268: Float = try load(v_arrayidx158, Float.self)
            let v_arrayidx159: Int64 = try displaced(v_T_2, 28)
            let v_value270: Float = try load(v_arrayidx159, Float.self)
            let v_mul160: Float = v_value268 * v_value270
            let v_arrayidx161: Int64 = try displaced(v_iX101_0, 28)
            let v_value273: Float = try load(v_arrayidx161, Float.self)
            let v_arrayidx162: Int64 = try displaced(v_T_2, 24)
            let v_value275: Float = try load(v_arrayidx162, Float.self)
            let v_mul163: Float = v_value273 * v_value275
            let v_sub164: Float = v_mul160 - v_mul163
            let v_arrayidx165: Int64 = try displaced(v_add_ptr106, 0)
            try store(v_arrayidx165, Float(v_sub164))
            let v_arrayidx166: Int64 = try displaced(v_iX101_0, 24)
            let v_value281: Float = try load(v_arrayidx166, Float.self)
            let v_arrayidx167: Int64 = try displaced(v_T_2, 24)
            let v_value283: Float = try load(v_arrayidx167, Float.self)
            let v_mul168: Float = v_value281 * v_value283
            let v_arrayidx169: Int64 = try displaced(v_iX101_0, 28)
            let v_value286: Float = try load(v_arrayidx169, Float.self)
            let v_arrayidx170: Int64 = try displaced(v_T_2, 28)
            let v_value288: Float = try load(v_arrayidx170, Float.self)
            let v_mul171: Float = v_value286 * v_value288
            let v_add172: Float = v_mul168 + v_mul171
            let v_fneg173: Float = -(v_add172)
            let v_arrayidx174: Int64 = try displaced(v_oX2_0, 12)
            try store(v_arrayidx174, Float(v_fneg173))
            v_add_ptr175 = try displaced(v_oX2_0, 16)
            v_add_ptr176 = try displaced(v_iX101_0, 32)
            v_add_ptr177 = try displaced(v_T_2, 32)
            let v_cmp179: Bool = UInt64(bitPattern: v_add_ptr176) < UInt64(bitPattern: v_add_ptr106)
            if v_cmp179 {
                (v_T_2, v_oX1_0, v_oX2_0, v_iX101_0) = (v_add_ptr177, v_add_ptr106, v_add_ptr175, v_add_ptr176)
                continue loop5
            } else {
                break loop5
            }
        }
        let v_idx_ext181: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr182: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext181), 4)))
        let v_idx_ext183: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr184 = try displaced(v_add_ptr182, addOffset(0, scaled(Int64(v_idx_ext183), 4)))
        let v_idx_ext185: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr186 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext185), 4)))
        (v_oX1_1, v_oX2_1, v_iX101_1) = (v_add_ptr186, v_add_ptr186, v_add_ptr184)
        loop7: while true {
            v_add_ptr188 = try displaced(v_oX1_1, -16)
            v_add_ptr189 = try displaced(v_iX101_1, -16)
            let v_arrayidx190: Int64 = try displaced(v_add_ptr189, 12)
            let v_value312: Float = try load(v_arrayidx190, Float.self)
            let v_arrayidx191: Int64 = try displaced(v_add_ptr188, 12)
            try store(v_arrayidx191, Float(v_value312))
            let v_fneg192: Float = -(v_value312)
            let v_arrayidx193: Int64 = try displaced(v_oX2_1, 0)
            try store(v_arrayidx193, Float(v_fneg192))
            let v_arrayidx194: Int64 = try displaced(v_add_ptr189, 8)
            let v_value319: Float = try load(v_arrayidx194, Float.self)
            let v_arrayidx195: Int64 = try displaced(v_add_ptr188, 8)
            try store(v_arrayidx195, Float(v_value319))
            let v_fneg196: Float = -(v_value319)
            let v_arrayidx197: Int64 = try displaced(v_oX2_1, 4)
            try store(v_arrayidx197, Float(v_fneg196))
            let v_arrayidx198: Int64 = try displaced(v_add_ptr189, 4)
            let v_value326: Float = try load(v_arrayidx198, Float.self)
            let v_arrayidx199: Int64 = try displaced(v_add_ptr188, 4)
            try store(v_arrayidx199, Float(v_value326))
            let v_fneg200: Float = -(v_value326)
            let v_arrayidx201: Int64 = try displaced(v_oX2_1, 8)
            try store(v_arrayidx201, Float(v_fneg200))
            let v_arrayidx202: Int64 = try displaced(v_add_ptr189, 0)
            let v_value333: Float = try load(v_arrayidx202, Float.self)
            let v_arrayidx203: Int64 = try displaced(v_add_ptr188, 0)
            try store(v_arrayidx203, Float(v_value333))
            let v_fneg204: Float = -(v_value333)
            let v_arrayidx205: Int64 = try displaced(v_oX2_1, 12)
            try store(v_arrayidx205, Float(v_fneg204))
            v_add_ptr206 = try displaced(v_oX2_1, 16)
            let v_cmp208: Bool = UInt64(bitPattern: v_add_ptr206) < UInt64(bitPattern: v_add_ptr189)
            if v_cmp208 {
                (v_oX1_1, v_oX2_1, v_iX101_1) = (v_add_ptr188, v_add_ptr206, v_add_ptr189)
                continue loop7
            } else {
                break loop7
            }
        }
        let v_idx_ext210: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr211: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext210), 4)))
        let v_idx_ext212: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr213 = try displaced(v_add_ptr211, addOffset(0, scaled(Int64(v_idx_ext212), 4)))
        let v_idx_ext214: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr215: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext214), 4)))
        let v_idx_ext216: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr217 = try displaced(v_add_ptr215, addOffset(0, scaled(Int64(v_idx_ext216), 4)))
        let v_idx_ext218: Int64 = Int64(truncatingIfNeeded: v_shr)
        v_add_ptr219 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext218), 4)))
        (v_oX1_2, v_iX101_2) = (v_add_ptr217, v_add_ptr213)
        loop9: while true {
            v_add_ptr221 = try displaced(v_oX1_2, -16)
            let v_arrayidx222: Int64 = try displaced(v_iX101_2, 12)
            let v_value359: Float = try load(v_arrayidx222, Float.self)
            let v_arrayidx223: Int64 = try displaced(v_add_ptr221, 0)
            try store(v_arrayidx223, Float(v_value359))
            let v_arrayidx224: Int64 = try displaced(v_iX101_2, 8)
            let v_value363: Float = try load(v_arrayidx224, Float.self)
            let v_arrayidx225: Int64 = try displaced(v_add_ptr221, 4)
            try store(v_arrayidx225, Float(v_value363))
            let v_arrayidx226: Int64 = try displaced(v_iX101_2, 4)
            let v_value367: Float = try load(v_arrayidx226, Float.self)
            let v_arrayidx227: Int64 = try displaced(v_add_ptr221, 8)
            try store(v_arrayidx227, Float(v_value367))
            let v_arrayidx228: Int64 = try displaced(v_iX101_2, 0)
            let v_value371: Float = try load(v_arrayidx228, Float.self)
            let v_arrayidx229: Int64 = try displaced(v_add_ptr221, 12)
            try store(v_arrayidx229, Float(v_value371))
            v_add_ptr230 = try displaced(v_iX101_2, 16)
            let v_cmp232: Bool = UInt64(bitPattern: v_add_ptr221) > UInt64(bitPattern: v_add_ptr219)
            if v_cmp232 {
                (v_oX1_2, v_iX101_2) = (v_add_ptr221, v_add_ptr230)
                continue loop9
            } else {
                break loop9
            }
        }
        return
    }

    func port_mdct_bitreverse(_ v_init: Int64, _ v_x: Int64) throws -> Void {
        var v_T_0: Int64 = 0
        var v_add_ptr: Int64 = 0
        var v_add_ptr22: Int64 = 0
        var v_add_ptr3: Int64 = 0
        var v_add_ptr77: Int64 = 0
        var v_add_ptr78: Int64 = 0
        var v_add_ptr79: Int64 = 0
        var v_bit_0: Int64 = 0
        var v_value5: Int64 = 0
        var v_w0_0: Int64 = 0
        var v_w1_0: Int64 = 0
        let v_n1: Int64 = try displaced(v_init, 0)
        let v_value3: Int32 = try load(v_n1, Int32.self)
        let v_bitrev: Int64 = try displaced(v_init, 16)
        v_value5 = try load(v_bitrev, Int64.self)
        let v_shr: Int32 = v_value3 >> 1
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_shr)
        v_add_ptr = try displaced(v_x, addOffset(0, scaled(Int64(v_idx_ext), 4)))
        let v_trig: Int64 = try displaced(v_init, 8)
        let v_value10: Int64 = try load(v_trig, Int64.self)
        let v_idx_ext2: Int64 = Int64(truncatingIfNeeded: v_value3)
        v_add_ptr3 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idx_ext2), 4)))
        (v_T_0, v_w1_0, v_w0_0, v_bit_0) = (v_add_ptr3, v_add_ptr, v_x, v_value5)
        loop1: while true {
            let v_arrayidx: Int64 = try displaced(v_bit_0, 0)
            let v_value25: Int32 = try load(v_arrayidx, Int32.self)
            let v_idx_ext4: Int64 = Int64(truncatingIfNeeded: v_value25)
            let v_add_ptr5: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idx_ext4), 4)))
            let v_arrayidx6: Int64 = try displaced(v_bit_0, 4)
            let v_value29: Int32 = try load(v_arrayidx6, Int32.self)
            let v_idx_ext7: Int64 = Int64(truncatingIfNeeded: v_value29)
            let v_add_ptr8: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idx_ext7), 4)))
            let v_arrayidx9: Int64 = try displaced(v_add_ptr5, 4)
            let v_value33: Float = try load(v_arrayidx9, Float.self)
            let v_arrayidx10: Int64 = try displaced(v_add_ptr8, 4)
            let v_value35: Float = try load(v_arrayidx10, Float.self)
            let v_sub: Float = v_value33 - v_value35
            let v_arrayidx11: Int64 = try displaced(v_add_ptr5, 0)
            let v_value38: Float = try load(v_arrayidx11, Float.self)
            let v_arrayidx12: Int64 = try displaced(v_add_ptr8, 0)
            let v_value40: Float = try load(v_arrayidx12, Float.self)
            let v_add: Float = v_value38 + v_value40
            let v_arrayidx13: Int64 = try displaced(v_T_0, 0)
            let v_value43: Float = try load(v_arrayidx13, Float.self)
            let v_mul: Float = v_add * v_value43
            let v_arrayidx14: Int64 = try displaced(v_T_0, 4)
            let v_value46: Float = try load(v_arrayidx14, Float.self)
            let v_mul15: Float = v_sub * v_value46
            let v_add16: Float = v_mul + v_mul15
            let v_arrayidx17: Int64 = try displaced(v_T_0, 4)
            let v_value50: Float = try load(v_arrayidx17, Float.self)
            let v_mul18: Float = v_add * v_value50
            let v_arrayidx19: Int64 = try displaced(v_T_0, 0)
            let v_value53: Float = try load(v_arrayidx19, Float.self)
            let v_mul20: Float = v_sub * v_value53
            let v_sub21: Float = v_mul18 - v_mul20
            v_add_ptr22 = try displaced(v_w1_0, -16)
            let v_arrayidx23: Int64 = try displaced(v_add_ptr5, 4)
            let v_value57: Float = try load(v_arrayidx23, Float.self)
            let v_arrayidx24: Int64 = try displaced(v_add_ptr8, 4)
            let v_value59: Float = try load(v_arrayidx24, Float.self)
            let v_add25: Float = v_value57 + v_value59
            let v_mul26: Float = v_add25 * Float(bitPattern: 1056964608)
            let v_arrayidx27: Int64 = try displaced(v_add_ptr5, 0)
            let v_value63: Float = try load(v_arrayidx27, Float.self)
            let v_arrayidx28: Int64 = try displaced(v_add_ptr8, 0)
            let v_value65: Float = try load(v_arrayidx28, Float.self)
            let v_sub29: Float = v_value63 - v_value65
            let v_mul30: Float = v_sub29 * Float(bitPattern: 1056964608)
            let v_add31: Float = v_mul26 + v_add16
            let v_arrayidx32: Int64 = try displaced(v_w0_0, 0)
            try store(v_arrayidx32, Float(v_add31))
            let v_sub33: Float = v_mul26 - v_add16
            let v_arrayidx34: Int64 = try displaced(v_add_ptr22, 8)
            try store(v_arrayidx34, Float(v_sub33))
            let v_add35: Float = v_mul30 + v_sub21
            let v_arrayidx36: Int64 = try displaced(v_w0_0, 4)
            try store(v_arrayidx36, Float(v_add35))
            let v_sub37: Float = v_sub21 - v_mul30
            let v_arrayidx38: Int64 = try displaced(v_add_ptr22, 12)
            try store(v_arrayidx38, Float(v_sub37))
            let v_arrayidx39: Int64 = try displaced(v_bit_0, 8)
            let v_value81: Int32 = try load(v_arrayidx39, Int32.self)
            let v_idx_ext40: Int64 = Int64(truncatingIfNeeded: v_value81)
            let v_add_ptr41: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idx_ext40), 4)))
            let v_arrayidx42: Int64 = try displaced(v_bit_0, 12)
            let v_value85: Int32 = try load(v_arrayidx42, Int32.self)
            let v_idx_ext43: Int64 = Int64(truncatingIfNeeded: v_value85)
            let v_add_ptr44: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idx_ext43), 4)))
            let v_arrayidx45: Int64 = try displaced(v_add_ptr41, 4)
            let v_value89: Float = try load(v_arrayidx45, Float.self)
            let v_arrayidx46: Int64 = try displaced(v_add_ptr44, 4)
            let v_value91: Float = try load(v_arrayidx46, Float.self)
            let v_sub47: Float = v_value89 - v_value91
            let v_arrayidx48: Int64 = try displaced(v_add_ptr41, 0)
            let v_value94: Float = try load(v_arrayidx48, Float.self)
            let v_arrayidx49: Int64 = try displaced(v_add_ptr44, 0)
            let v_value96: Float = try load(v_arrayidx49, Float.self)
            let v_add50: Float = v_value94 + v_value96
            let v_arrayidx51: Int64 = try displaced(v_T_0, 8)
            let v_value99: Float = try load(v_arrayidx51, Float.self)
            let v_mul52: Float = v_add50 * v_value99
            let v_arrayidx53: Int64 = try displaced(v_T_0, 12)
            let v_value102: Float = try load(v_arrayidx53, Float.self)
            let v_mul54: Float = v_sub47 * v_value102
            let v_add55: Float = v_mul52 + v_mul54
            let v_arrayidx56: Int64 = try displaced(v_T_0, 12)
            let v_value106: Float = try load(v_arrayidx56, Float.self)
            let v_mul57: Float = v_add50 * v_value106
            let v_arrayidx58: Int64 = try displaced(v_T_0, 8)
            let v_value109: Float = try load(v_arrayidx58, Float.self)
            let v_mul59: Float = v_sub47 * v_value109
            let v_sub60: Float = v_mul57 - v_mul59
            let v_arrayidx61: Int64 = try displaced(v_add_ptr41, 4)
            let v_value113: Float = try load(v_arrayidx61, Float.self)
            let v_arrayidx62: Int64 = try displaced(v_add_ptr44, 4)
            let v_value115: Float = try load(v_arrayidx62, Float.self)
            let v_add63: Float = v_value113 + v_value115
            let v_mul64: Float = v_add63 * Float(bitPattern: 1056964608)
            let v_arrayidx65: Int64 = try displaced(v_add_ptr41, 0)
            let v_value119: Float = try load(v_arrayidx65, Float.self)
            let v_arrayidx66: Int64 = try displaced(v_add_ptr44, 0)
            let v_value121: Float = try load(v_arrayidx66, Float.self)
            let v_sub67: Float = v_value119 - v_value121
            let v_mul68: Float = v_sub67 * Float(bitPattern: 1056964608)
            let v_add69: Float = v_mul64 + v_add55
            let v_arrayidx70: Int64 = try displaced(v_w0_0, 8)
            try store(v_arrayidx70, Float(v_add69))
            let v_sub71: Float = v_mul64 - v_add55
            let v_arrayidx72: Int64 = try displaced(v_add_ptr22, 0)
            try store(v_arrayidx72, Float(v_sub71))
            let v_add73: Float = v_mul68 + v_sub60
            let v_arrayidx74: Int64 = try displaced(v_w0_0, 12)
            try store(v_arrayidx74, Float(v_add73))
            let v_sub75: Float = v_sub60 - v_mul68
            let v_arrayidx76: Int64 = try displaced(v_add_ptr22, 4)
            try store(v_arrayidx76, Float(v_sub75))
            v_add_ptr77 = try displaced(v_T_0, 16)
            v_add_ptr78 = try displaced(v_bit_0, 16)
            v_add_ptr79 = try displaced(v_w0_0, 16)
            let v_cmp: Bool = UInt64(bitPattern: v_add_ptr79) < UInt64(bitPattern: v_add_ptr22)
            if v_cmp {
                (v_T_0, v_w1_0, v_w0_0, v_bit_0) = (v_add_ptr77, v_add_ptr22, v_add_ptr79, v_add_ptr78)
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_mdct_butterflies(_ v_init: Int64, _ v_x: Int64, _ v_points: Int32) throws -> Void {
        var v_add: Int32 = 0
        var v_dec: Int32 = 0
        var v_dec1: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc9: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_stages_0: Int32 = 0
        var v_value4: Int64 = 0
        let v_trig: Int64 = try displaced(v_init, 8)
        v_value4 = try load(v_trig, Int64.self)
        let v_log2n: Int64 = try displaced(v_init, 4)
        let v_value6: Int32 = try load(v_log2n, Int32.self)
        let v_sub: Int32 = v_value6 &- 5
        v_dec = v_sub &+ -1
        let v_cmp: Bool = v_dec > 0
        if v_cmp {
            try port_mdct_butterfly_first(v_value4, v_x, v_points)
        } else {
        }
        (v_stages_0, v_i_0) = (v_dec, 1)
        loop3: while true {
            v_dec1 = v_stages_0 &+ -1
            let v_cmp2: Bool = v_dec1 > 0
            if v_cmp2 {
                v_j_0 = 0
                loop4: while true {
                    let v_shl: Int32 = 1 << v_i_0
                    let v_cmp4: Bool = v_j_0 < v_shl
                    if v_cmp4 {
                        let v_shr: Int32 = v_points >> v_i_0
                        let v_mul: Int32 = v_shr &* v_j_0
                        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_mul)
                        let v_add_ptr: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                        let v_shr6: Int32 = v_points >> v_i_0
                        let v_shl7: Int32 = 4 << v_i_0
                        try port_mdct_butterfly_generic(v_value4, v_add_ptr, v_shr6, v_shl7)
                        v_inc = v_j_0 &+ 1
                        v_j_0 = v_inc
                        continue loop4
                    } else {
                        break loop4
                    }
                }
                v_inc9 = v_i_0 &+ 1
                (v_stages_0, v_i_0) = (v_dec1, v_inc9)
                continue loop3
            } else {
                v_j_1 = 0
                break loop3
            }
        }
        loop7: while true {
            let v_cmp12: Bool = v_j_1 < v_points
            if v_cmp12 {
                let v_idx_ext14: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_add_ptr15: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idx_ext14), 4)))
                try port_mdct_butterfly_32(v_add_ptr15)
                v_add = v_j_1 &+ 32
                v_j_1 = v_add
                continue loop7
            } else {
                break loop7
            }
        }
        return
    }

    func port_mdct_butterfly_16(_ v_x: Int64) throws -> Void {
        let v_arrayidx: Int64 = try displaced(v_x, 4)
        let v_value2: Float = try load(v_arrayidx, Float.self)
        let v_arrayidx1: Int64 = try displaced(v_x, 36)
        let v_value4: Float = try load(v_arrayidx1, Float.self)
        let v_sub: Float = v_value2 - v_value4
        let v_arrayidx2: Int64 = try displaced(v_x, 0)
        let v_value7: Float = try load(v_arrayidx2, Float.self)
        let v_arrayidx3: Int64 = try displaced(v_x, 32)
        let v_value9: Float = try load(v_arrayidx3, Float.self)
        let v_sub4: Float = v_value7 - v_value9
        let v_arrayidx5: Int64 = try displaced(v_x, 0)
        let v_value12: Float = try load(v_arrayidx5, Float.self)
        let v_arrayidx6: Int64 = try displaced(v_x, 32)
        let v_value14: Float = try load(v_arrayidx6, Float.self)
        let v_add: Float = v_value14 + v_value12
        try store(v_arrayidx6, Float(v_add))
        let v_arrayidx7: Int64 = try displaced(v_x, 4)
        let v_value18: Float = try load(v_arrayidx7, Float.self)
        let v_arrayidx8: Int64 = try displaced(v_x, 36)
        let v_value20: Float = try load(v_arrayidx8, Float.self)
        let v_add9: Float = v_value20 + v_value18
        try store(v_arrayidx8, Float(v_add9))
        let v_add10: Float = v_sub + v_sub4
        let v_mul: Float = v_add10 * Float(bitPattern: 1060439283)
        let v_arrayidx11: Int64 = try displaced(v_x, 0)
        try store(v_arrayidx11, Float(v_mul))
        let v_sub12: Float = v_sub - v_sub4
        let v_mul13: Float = v_sub12 * Float(bitPattern: 1060439283)
        let v_arrayidx14: Int64 = try displaced(v_x, 4)
        try store(v_arrayidx14, Float(v_mul13))
        let v_arrayidx15: Int64 = try displaced(v_x, 12)
        let v_value32: Float = try load(v_arrayidx15, Float.self)
        let v_arrayidx16: Int64 = try displaced(v_x, 44)
        let v_value34: Float = try load(v_arrayidx16, Float.self)
        let v_sub17: Float = v_value32 - v_value34
        let v_arrayidx18: Int64 = try displaced(v_x, 40)
        let v_value37: Float = try load(v_arrayidx18, Float.self)
        let v_arrayidx19: Int64 = try displaced(v_x, 8)
        let v_value39: Float = try load(v_arrayidx19, Float.self)
        let v_sub20: Float = v_value37 - v_value39
        let v_arrayidx21: Int64 = try displaced(v_x, 8)
        let v_value42: Float = try load(v_arrayidx21, Float.self)
        let v_arrayidx22: Int64 = try displaced(v_x, 40)
        let v_value44: Float = try load(v_arrayidx22, Float.self)
        let v_add23: Float = v_value44 + v_value42
        try store(v_arrayidx22, Float(v_add23))
        let v_arrayidx24: Int64 = try displaced(v_x, 12)
        let v_value48: Float = try load(v_arrayidx24, Float.self)
        let v_arrayidx25: Int64 = try displaced(v_x, 44)
        let v_value50: Float = try load(v_arrayidx25, Float.self)
        let v_add26: Float = v_value50 + v_value48
        try store(v_arrayidx25, Float(v_add26))
        let v_arrayidx27: Int64 = try displaced(v_x, 8)
        try store(v_arrayidx27, Float(v_sub17))
        let v_arrayidx28: Int64 = try displaced(v_x, 12)
        try store(v_arrayidx28, Float(v_sub20))
        let v_arrayidx29: Int64 = try displaced(v_x, 48)
        let v_value58: Float = try load(v_arrayidx29, Float.self)
        let v_arrayidx30: Int64 = try displaced(v_x, 16)
        let v_value60: Float = try load(v_arrayidx30, Float.self)
        let v_sub31: Float = v_value58 - v_value60
        let v_arrayidx32: Int64 = try displaced(v_x, 52)
        let v_value63: Float = try load(v_arrayidx32, Float.self)
        let v_arrayidx33: Int64 = try displaced(v_x, 20)
        let v_value65: Float = try load(v_arrayidx33, Float.self)
        let v_sub34: Float = v_value63 - v_value65
        let v_arrayidx35: Int64 = try displaced(v_x, 16)
        let v_value68: Float = try load(v_arrayidx35, Float.self)
        let v_arrayidx36: Int64 = try displaced(v_x, 48)
        let v_value70: Float = try load(v_arrayidx36, Float.self)
        let v_add37: Float = v_value70 + v_value68
        try store(v_arrayidx36, Float(v_add37))
        let v_arrayidx38: Int64 = try displaced(v_x, 20)
        let v_value74: Float = try load(v_arrayidx38, Float.self)
        let v_arrayidx39: Int64 = try displaced(v_x, 52)
        let v_value76: Float = try load(v_arrayidx39, Float.self)
        let v_add40: Float = v_value76 + v_value74
        try store(v_arrayidx39, Float(v_add40))
        let v_sub41: Float = v_sub31 - v_sub34
        let v_mul42: Float = v_sub41 * Float(bitPattern: 1060439283)
        let v_arrayidx43: Int64 = try displaced(v_x, 16)
        try store(v_arrayidx43, Float(v_mul42))
        let v_add44: Float = v_sub31 + v_sub34
        let v_mul45: Float = v_add44 * Float(bitPattern: 1060439283)
        let v_arrayidx46: Int64 = try displaced(v_x, 20)
        try store(v_arrayidx46, Float(v_mul45))
        let v_arrayidx47: Int64 = try displaced(v_x, 56)
        let v_value88: Float = try load(v_arrayidx47, Float.self)
        let v_arrayidx48: Int64 = try displaced(v_x, 24)
        let v_value90: Float = try load(v_arrayidx48, Float.self)
        let v_sub49: Float = v_value88 - v_value90
        let v_arrayidx50: Int64 = try displaced(v_x, 60)
        let v_value93: Float = try load(v_arrayidx50, Float.self)
        let v_arrayidx51: Int64 = try displaced(v_x, 28)
        let v_value95: Float = try load(v_arrayidx51, Float.self)
        let v_sub52: Float = v_value93 - v_value95
        let v_arrayidx53: Int64 = try displaced(v_x, 24)
        let v_value98: Float = try load(v_arrayidx53, Float.self)
        let v_arrayidx54: Int64 = try displaced(v_x, 56)
        let v_value100: Float = try load(v_arrayidx54, Float.self)
        let v_add55: Float = v_value100 + v_value98
        try store(v_arrayidx54, Float(v_add55))
        let v_arrayidx56: Int64 = try displaced(v_x, 28)
        let v_value104: Float = try load(v_arrayidx56, Float.self)
        let v_arrayidx57: Int64 = try displaced(v_x, 60)
        let v_value106: Float = try load(v_arrayidx57, Float.self)
        let v_add58: Float = v_value106 + v_value104
        try store(v_arrayidx57, Float(v_add58))
        let v_arrayidx59: Int64 = try displaced(v_x, 24)
        try store(v_arrayidx59, Float(v_sub49))
        let v_arrayidx60: Int64 = try displaced(v_x, 28)
        try store(v_arrayidx60, Float(v_sub52))
        try port_mdct_butterfly_8(v_x)
        let v_add_ptr: Int64 = try displaced(v_x, 32)
        try port_mdct_butterfly_8(v_add_ptr)
        return
    }

    func port_mdct_butterfly_32(_ v_x: Int64) throws -> Void {
        let v_arrayidx: Int64 = try displaced(v_x, 120)
        let v_value2: Float = try load(v_arrayidx, Float.self)
        let v_arrayidx1: Int64 = try displaced(v_x, 56)
        let v_value4: Float = try load(v_arrayidx1, Float.self)
        let v_sub: Float = v_value2 - v_value4
        let v_arrayidx2: Int64 = try displaced(v_x, 124)
        let v_value7: Float = try load(v_arrayidx2, Float.self)
        let v_arrayidx3: Int64 = try displaced(v_x, 60)
        let v_value9: Float = try load(v_arrayidx3, Float.self)
        let v_sub4: Float = v_value7 - v_value9
        let v_arrayidx5: Int64 = try displaced(v_x, 56)
        let v_value12: Float = try load(v_arrayidx5, Float.self)
        let v_arrayidx6: Int64 = try displaced(v_x, 120)
        let v_value14: Float = try load(v_arrayidx6, Float.self)
        let v_add: Float = v_value14 + v_value12
        try store(v_arrayidx6, Float(v_add))
        let v_arrayidx7: Int64 = try displaced(v_x, 60)
        let v_value18: Float = try load(v_arrayidx7, Float.self)
        let v_arrayidx8: Int64 = try displaced(v_x, 124)
        let v_value20: Float = try load(v_arrayidx8, Float.self)
        let v_add9: Float = v_value20 + v_value18
        try store(v_arrayidx8, Float(v_add9))
        let v_arrayidx10: Int64 = try displaced(v_x, 56)
        try store(v_arrayidx10, Float(v_sub))
        let v_arrayidx11: Int64 = try displaced(v_x, 60)
        try store(v_arrayidx11, Float(v_sub4))
        let v_arrayidx12: Int64 = try displaced(v_x, 112)
        let v_value28: Float = try load(v_arrayidx12, Float.self)
        let v_arrayidx13: Int64 = try displaced(v_x, 48)
        let v_value30: Float = try load(v_arrayidx13, Float.self)
        let v_sub14: Float = v_value28 - v_value30
        let v_arrayidx15: Int64 = try displaced(v_x, 116)
        let v_value33: Float = try load(v_arrayidx15, Float.self)
        let v_arrayidx16: Int64 = try displaced(v_x, 52)
        let v_value35: Float = try load(v_arrayidx16, Float.self)
        let v_sub17: Float = v_value33 - v_value35
        let v_arrayidx18: Int64 = try displaced(v_x, 48)
        let v_value38: Float = try load(v_arrayidx18, Float.self)
        let v_arrayidx19: Int64 = try displaced(v_x, 112)
        let v_value40: Float = try load(v_arrayidx19, Float.self)
        let v_add20: Float = v_value40 + v_value38
        try store(v_arrayidx19, Float(v_add20))
        let v_arrayidx21: Int64 = try displaced(v_x, 52)
        let v_value44: Float = try load(v_arrayidx21, Float.self)
        let v_arrayidx22: Int64 = try displaced(v_x, 116)
        let v_value46: Float = try load(v_arrayidx22, Float.self)
        let v_add23: Float = v_value46 + v_value44
        try store(v_arrayidx22, Float(v_add23))
        let v_mul: Float = v_sub14 * Float(bitPattern: 1064076126)
        let v_mul24: Float = v_sub17 * Float(bitPattern: 1053028117)
        let v_sub25: Float = v_mul - v_mul24
        let v_arrayidx26: Int64 = try displaced(v_x, 48)
        try store(v_arrayidx26, Float(v_sub25))
        let v_mul27: Float = v_sub14 * Float(bitPattern: 1053028117)
        let v_mul28: Float = v_sub17 * Float(bitPattern: 1064076126)
        let v_add29: Float = v_mul27 + v_mul28
        let v_arrayidx30: Int64 = try displaced(v_x, 52)
        try store(v_arrayidx30, Float(v_add29))
        let v_arrayidx31: Int64 = try displaced(v_x, 104)
        let v_value60: Float = try load(v_arrayidx31, Float.self)
        let v_arrayidx32: Int64 = try displaced(v_x, 40)
        let v_value62: Float = try load(v_arrayidx32, Float.self)
        let v_sub33: Float = v_value60 - v_value62
        let v_arrayidx34: Int64 = try displaced(v_x, 108)
        let v_value65: Float = try load(v_arrayidx34, Float.self)
        let v_arrayidx35: Int64 = try displaced(v_x, 44)
        let v_value67: Float = try load(v_arrayidx35, Float.self)
        let v_sub36: Float = v_value65 - v_value67
        let v_arrayidx37: Int64 = try displaced(v_x, 40)
        let v_value70: Float = try load(v_arrayidx37, Float.self)
        let v_arrayidx38: Int64 = try displaced(v_x, 104)
        let v_value72: Float = try load(v_arrayidx38, Float.self)
        let v_add39: Float = v_value72 + v_value70
        try store(v_arrayidx38, Float(v_add39))
        let v_arrayidx40: Int64 = try displaced(v_x, 44)
        let v_value76: Float = try load(v_arrayidx40, Float.self)
        let v_arrayidx41: Int64 = try displaced(v_x, 108)
        let v_value78: Float = try load(v_arrayidx41, Float.self)
        let v_add42: Float = v_value78 + v_value76
        try store(v_arrayidx41, Float(v_add42))
        let v_sub43: Float = v_sub33 - v_sub36
        let v_mul44: Float = v_sub43 * Float(bitPattern: 1060439283)
        let v_arrayidx45: Int64 = try displaced(v_x, 40)
        try store(v_arrayidx45, Float(v_mul44))
        let v_add46: Float = v_sub33 + v_sub36
        let v_mul47: Float = v_add46 * Float(bitPattern: 1060439283)
        let v_arrayidx48: Int64 = try displaced(v_x, 44)
        try store(v_arrayidx48, Float(v_mul47))
        let v_arrayidx49: Int64 = try displaced(v_x, 96)
        let v_value90: Float = try load(v_arrayidx49, Float.self)
        let v_arrayidx50: Int64 = try displaced(v_x, 32)
        let v_value92: Float = try load(v_arrayidx50, Float.self)
        let v_sub51: Float = v_value90 - v_value92
        let v_arrayidx52: Int64 = try displaced(v_x, 100)
        let v_value95: Float = try load(v_arrayidx52, Float.self)
        let v_arrayidx53: Int64 = try displaced(v_x, 36)
        let v_value97: Float = try load(v_arrayidx53, Float.self)
        let v_sub54: Float = v_value95 - v_value97
        let v_arrayidx55: Int64 = try displaced(v_x, 32)
        let v_value100: Float = try load(v_arrayidx55, Float.self)
        let v_arrayidx56: Int64 = try displaced(v_x, 96)
        let v_value102: Float = try load(v_arrayidx56, Float.self)
        let v_add57: Float = v_value102 + v_value100
        try store(v_arrayidx56, Float(v_add57))
        let v_arrayidx58: Int64 = try displaced(v_x, 36)
        let v_value106: Float = try load(v_arrayidx58, Float.self)
        let v_arrayidx59: Int64 = try displaced(v_x, 100)
        let v_value108: Float = try load(v_arrayidx59, Float.self)
        let v_add60: Float = v_value108 + v_value106
        try store(v_arrayidx59, Float(v_add60))
        let v_mul61: Float = v_sub51 * Float(bitPattern: 1053028117)
        let v_mul62: Float = v_sub54 * Float(bitPattern: 1064076126)
        let v_sub63: Float = v_mul61 - v_mul62
        let v_arrayidx64: Int64 = try displaced(v_x, 32)
        try store(v_arrayidx64, Float(v_sub63))
        let v_mul65: Float = v_sub54 * Float(bitPattern: 1053028117)
        let v_mul66: Float = v_sub51 * Float(bitPattern: 1064076126)
        let v_add67: Float = v_mul65 + v_mul66
        let v_arrayidx68: Int64 = try displaced(v_x, 36)
        try store(v_arrayidx68, Float(v_add67))
        let v_arrayidx69: Int64 = try displaced(v_x, 88)
        let v_value122: Float = try load(v_arrayidx69, Float.self)
        let v_arrayidx70: Int64 = try displaced(v_x, 24)
        let v_value124: Float = try load(v_arrayidx70, Float.self)
        let v_sub71: Float = v_value122 - v_value124
        let v_arrayidx72: Int64 = try displaced(v_x, 28)
        let v_value127: Float = try load(v_arrayidx72, Float.self)
        let v_arrayidx73: Int64 = try displaced(v_x, 92)
        let v_value129: Float = try load(v_arrayidx73, Float.self)
        let v_sub74: Float = v_value127 - v_value129
        let v_arrayidx75: Int64 = try displaced(v_x, 24)
        let v_value132: Float = try load(v_arrayidx75, Float.self)
        let v_arrayidx76: Int64 = try displaced(v_x, 88)
        let v_value134: Float = try load(v_arrayidx76, Float.self)
        let v_add77: Float = v_value134 + v_value132
        try store(v_arrayidx76, Float(v_add77))
        let v_arrayidx78: Int64 = try displaced(v_x, 28)
        let v_value138: Float = try load(v_arrayidx78, Float.self)
        let v_arrayidx79: Int64 = try displaced(v_x, 92)
        let v_value140: Float = try load(v_arrayidx79, Float.self)
        let v_add80: Float = v_value140 + v_value138
        try store(v_arrayidx79, Float(v_add80))
        let v_arrayidx81: Int64 = try displaced(v_x, 24)
        try store(v_arrayidx81, Float(v_sub74))
        let v_arrayidx82: Int64 = try displaced(v_x, 28)
        try store(v_arrayidx82, Float(v_sub71))
        let v_arrayidx83: Int64 = try displaced(v_x, 16)
        let v_value148: Float = try load(v_arrayidx83, Float.self)
        let v_arrayidx84: Int64 = try displaced(v_x, 80)
        let v_value150: Float = try load(v_arrayidx84, Float.self)
        let v_sub85: Float = v_value148 - v_value150
        let v_arrayidx86: Int64 = try displaced(v_x, 20)
        let v_value153: Float = try load(v_arrayidx86, Float.self)
        let v_arrayidx87: Int64 = try displaced(v_x, 84)
        let v_value155: Float = try load(v_arrayidx87, Float.self)
        let v_sub88: Float = v_value153 - v_value155
        let v_arrayidx89: Int64 = try displaced(v_x, 16)
        let v_value158: Float = try load(v_arrayidx89, Float.self)
        let v_arrayidx90: Int64 = try displaced(v_x, 80)
        let v_value160: Float = try load(v_arrayidx90, Float.self)
        let v_add91: Float = v_value160 + v_value158
        try store(v_arrayidx90, Float(v_add91))
        let v_arrayidx92: Int64 = try displaced(v_x, 20)
        let v_value164: Float = try load(v_arrayidx92, Float.self)
        let v_arrayidx93: Int64 = try displaced(v_x, 84)
        let v_value166: Float = try load(v_arrayidx93, Float.self)
        let v_add94: Float = v_value166 + v_value164
        try store(v_arrayidx93, Float(v_add94))
        let v_mul95: Float = v_sub88 * Float(bitPattern: 1064076126)
        let v_mul96: Float = v_sub85 * Float(bitPattern: 1053028117)
        let v_add97: Float = v_mul95 + v_mul96
        let v_arrayidx98: Int64 = try displaced(v_x, 16)
        try store(v_arrayidx98, Float(v_add97))
        let v_mul99: Float = v_sub88 * Float(bitPattern: 1053028117)
        let v_mul100: Float = v_sub85 * Float(bitPattern: 1064076126)
        let v_sub101: Float = v_mul99 - v_mul100
        let v_arrayidx102: Int64 = try displaced(v_x, 20)
        try store(v_arrayidx102, Float(v_sub101))
        let v_arrayidx103: Int64 = try displaced(v_x, 8)
        let v_value180: Float = try load(v_arrayidx103, Float.self)
        let v_arrayidx104: Int64 = try displaced(v_x, 72)
        let v_value182: Float = try load(v_arrayidx104, Float.self)
        let v_sub105: Float = v_value180 - v_value182
        let v_arrayidx106: Int64 = try displaced(v_x, 12)
        let v_value185: Float = try load(v_arrayidx106, Float.self)
        let v_arrayidx107: Int64 = try displaced(v_x, 76)
        let v_value187: Float = try load(v_arrayidx107, Float.self)
        let v_sub108: Float = v_value185 - v_value187
        let v_arrayidx109: Int64 = try displaced(v_x, 8)
        let v_value190: Float = try load(v_arrayidx109, Float.self)
        let v_arrayidx110: Int64 = try displaced(v_x, 72)
        let v_value192: Float = try load(v_arrayidx110, Float.self)
        let v_add111: Float = v_value192 + v_value190
        try store(v_arrayidx110, Float(v_add111))
        let v_arrayidx112: Int64 = try displaced(v_x, 12)
        let v_value196: Float = try load(v_arrayidx112, Float.self)
        let v_arrayidx113: Int64 = try displaced(v_x, 76)
        let v_value198: Float = try load(v_arrayidx113, Float.self)
        let v_add114: Float = v_value198 + v_value196
        try store(v_arrayidx113, Float(v_add114))
        let v_add115: Float = v_sub108 + v_sub105
        let v_mul116: Float = v_add115 * Float(bitPattern: 1060439283)
        let v_arrayidx117: Int64 = try displaced(v_x, 8)
        try store(v_arrayidx117, Float(v_mul116))
        let v_sub118: Float = v_sub108 - v_sub105
        let v_mul119: Float = v_sub118 * Float(bitPattern: 1060439283)
        let v_arrayidx120: Int64 = try displaced(v_x, 12)
        try store(v_arrayidx120, Float(v_mul119))
        let v_arrayidx121: Int64 = try displaced(v_x, 0)
        let v_value210: Float = try load(v_arrayidx121, Float.self)
        let v_arrayidx122: Int64 = try displaced(v_x, 64)
        let v_value212: Float = try load(v_arrayidx122, Float.self)
        let v_sub123: Float = v_value210 - v_value212
        let v_arrayidx124: Int64 = try displaced(v_x, 4)
        let v_value215: Float = try load(v_arrayidx124, Float.self)
        let v_arrayidx125: Int64 = try displaced(v_x, 68)
        let v_value217: Float = try load(v_arrayidx125, Float.self)
        let v_sub126: Float = v_value215 - v_value217
        let v_arrayidx127: Int64 = try displaced(v_x, 0)
        let v_value220: Float = try load(v_arrayidx127, Float.self)
        let v_arrayidx128: Int64 = try displaced(v_x, 64)
        let v_value222: Float = try load(v_arrayidx128, Float.self)
        let v_add129: Float = v_value222 + v_value220
        try store(v_arrayidx128, Float(v_add129))
        let v_arrayidx130: Int64 = try displaced(v_x, 4)
        let v_value226: Float = try load(v_arrayidx130, Float.self)
        let v_arrayidx131: Int64 = try displaced(v_x, 68)
        let v_value228: Float = try load(v_arrayidx131, Float.self)
        let v_add132: Float = v_value228 + v_value226
        try store(v_arrayidx131, Float(v_add132))
        let v_mul133: Float = v_sub126 * Float(bitPattern: 1053028117)
        let v_mul134: Float = v_sub123 * Float(bitPattern: 1064076126)
        let v_add135: Float = v_mul133 + v_mul134
        let v_arrayidx136: Int64 = try displaced(v_x, 0)
        try store(v_arrayidx136, Float(v_add135))
        let v_mul137: Float = v_sub126 * Float(bitPattern: 1064076126)
        let v_mul138: Float = v_sub123 * Float(bitPattern: 1053028117)
        let v_sub139: Float = v_mul137 - v_mul138
        let v_arrayidx140: Int64 = try displaced(v_x, 4)
        try store(v_arrayidx140, Float(v_sub139))
        try port_mdct_butterfly_16(v_x)
        let v_add_ptr: Int64 = try displaced(v_x, 64)
        try port_mdct_butterfly_16(v_add_ptr)
        return
    }

    func port_mdct_butterfly_8(_ v_x: Int64) throws -> Void {
        let v_arrayidx: Int64 = try displaced(v_x, 24)
        let v_value2: Float = try load(v_arrayidx, Float.self)
        let v_arrayidx1: Int64 = try displaced(v_x, 8)
        let v_value4: Float = try load(v_arrayidx1, Float.self)
        let v_add: Float = v_value2 + v_value4
        let v_arrayidx2: Int64 = try displaced(v_x, 24)
        let v_value7: Float = try load(v_arrayidx2, Float.self)
        let v_arrayidx3: Int64 = try displaced(v_x, 8)
        let v_value9: Float = try load(v_arrayidx3, Float.self)
        let v_sub: Float = v_value7 - v_value9
        let v_arrayidx4: Int64 = try displaced(v_x, 16)
        let v_value12: Float = try load(v_arrayidx4, Float.self)
        let v_arrayidx5: Int64 = try displaced(v_x, 0)
        let v_value14: Float = try load(v_arrayidx5, Float.self)
        let v_add6: Float = v_value12 + v_value14
        let v_arrayidx7: Int64 = try displaced(v_x, 16)
        let v_value17: Float = try load(v_arrayidx7, Float.self)
        let v_arrayidx8: Int64 = try displaced(v_x, 0)
        let v_value19: Float = try load(v_arrayidx8, Float.self)
        let v_sub9: Float = v_value17 - v_value19
        let v_add10: Float = v_add + v_add6
        let v_arrayidx11: Int64 = try displaced(v_x, 24)
        try store(v_arrayidx11, Float(v_add10))
        let v_sub12: Float = v_add - v_add6
        let v_arrayidx13: Int64 = try displaced(v_x, 16)
        try store(v_arrayidx13, Float(v_sub12))
        let v_arrayidx14: Int64 = try displaced(v_x, 20)
        let v_value28: Float = try load(v_arrayidx14, Float.self)
        let v_arrayidx15: Int64 = try displaced(v_x, 4)
        let v_value30: Float = try load(v_arrayidx15, Float.self)
        let v_sub16: Float = v_value28 - v_value30
        let v_arrayidx17: Int64 = try displaced(v_x, 28)
        let v_value33: Float = try load(v_arrayidx17, Float.self)
        let v_arrayidx18: Int64 = try displaced(v_x, 12)
        let v_value35: Float = try load(v_arrayidx18, Float.self)
        let v_sub19: Float = v_value33 - v_value35
        let v_add20: Float = v_sub + v_sub16
        let v_arrayidx21: Int64 = try displaced(v_x, 0)
        try store(v_arrayidx21, Float(v_add20))
        let v_sub22: Float = v_sub - v_sub16
        let v_arrayidx23: Int64 = try displaced(v_x, 8)
        try store(v_arrayidx23, Float(v_sub22))
        let v_arrayidx24: Int64 = try displaced(v_x, 20)
        let v_value44: Float = try load(v_arrayidx24, Float.self)
        let v_arrayidx25: Int64 = try displaced(v_x, 4)
        let v_value46: Float = try load(v_arrayidx25, Float.self)
        let v_add26: Float = v_value44 + v_value46
        let v_arrayidx27: Int64 = try displaced(v_x, 28)
        let v_value49: Float = try load(v_arrayidx27, Float.self)
        let v_arrayidx28: Int64 = try displaced(v_x, 12)
        let v_value51: Float = try load(v_arrayidx28, Float.self)
        let v_add29: Float = v_value49 + v_value51
        let v_add30: Float = v_sub19 + v_sub9
        let v_arrayidx31: Int64 = try displaced(v_x, 12)
        try store(v_arrayidx31, Float(v_add30))
        let v_sub32: Float = v_sub19 - v_sub9
        let v_arrayidx33: Int64 = try displaced(v_x, 4)
        try store(v_arrayidx33, Float(v_sub32))
        let v_add34: Float = v_add29 + v_add26
        let v_arrayidx35: Int64 = try displaced(v_x, 28)
        try store(v_arrayidx35, Float(v_add34))
        let v_sub36: Float = v_add29 - v_add26
        let v_arrayidx37: Int64 = try displaced(v_x, 20)
        try store(v_arrayidx37, Float(v_sub36))
        return
    }

    func port_mdct_butterfly_first(_ v_T: Int64, _ v_x: Int64, _ v_points: Int32) throws -> Void {
        var v_T_addr_0: Int64 = 0
        var v_add_ptr1: Int64 = 0
        var v_add_ptr4: Int64 = 0
        var v_add_ptr97: Int64 = 0
        var v_add_ptr98: Int64 = 0
        var v_add_ptr99: Int64 = 0
        var v_x1_0: Int64 = 0
        var v_x2_0: Int64 = 0
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_points)
        let v_add_ptr: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idx_ext), 4)))
        v_add_ptr1 = try displaced(v_add_ptr, -32)
        let v_shr: Int32 = v_points >> 1
        let v_idx_ext2: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr3: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idx_ext2), 4)))
        v_add_ptr4 = try displaced(v_add_ptr3, -32)
        (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr4, v_add_ptr1, v_T)
        loop1: while true {
            let v_arrayidx: Int64 = try displaced(v_x1_0, 24)
            let v_value20: Float = try load(v_arrayidx, Float.self)
            let v_arrayidx5: Int64 = try displaced(v_x2_0, 24)
            let v_value22: Float = try load(v_arrayidx5, Float.self)
            let v_sub: Float = v_value20 - v_value22
            let v_arrayidx6: Int64 = try displaced(v_x1_0, 28)
            let v_value25: Float = try load(v_arrayidx6, Float.self)
            let v_arrayidx7: Int64 = try displaced(v_x2_0, 28)
            let v_value27: Float = try load(v_arrayidx7, Float.self)
            let v_sub8: Float = v_value25 - v_value27
            let v_arrayidx9: Int64 = try displaced(v_x2_0, 24)
            let v_value30: Float = try load(v_arrayidx9, Float.self)
            let v_arrayidx10: Int64 = try displaced(v_x1_0, 24)
            let v_value32: Float = try load(v_arrayidx10, Float.self)
            let v_add: Float = v_value32 + v_value30
            try store(v_arrayidx10, Float(v_add))
            let v_arrayidx11: Int64 = try displaced(v_x2_0, 28)
            let v_value36: Float = try load(v_arrayidx11, Float.self)
            let v_arrayidx12: Int64 = try displaced(v_x1_0, 28)
            let v_value38: Float = try load(v_arrayidx12, Float.self)
            let v_add13: Float = v_value38 + v_value36
            try store(v_arrayidx12, Float(v_add13))
            let v_arrayidx14: Int64 = try displaced(v_T_addr_0, 4)
            let v_value42: Float = try load(v_arrayidx14, Float.self)
            let v_mul: Float = v_sub8 * v_value42
            let v_arrayidx15: Int64 = try displaced(v_T_addr_0, 0)
            let v_value45: Float = try load(v_arrayidx15, Float.self)
            let v_mul16: Float = v_sub * v_value45
            let v_add17: Float = v_mul + v_mul16
            let v_arrayidx18: Int64 = try displaced(v_x2_0, 24)
            try store(v_arrayidx18, Float(v_add17))
            let v_arrayidx19: Int64 = try displaced(v_T_addr_0, 0)
            let v_value51: Float = try load(v_arrayidx19, Float.self)
            let v_mul20: Float = v_sub8 * v_value51
            let v_arrayidx21: Int64 = try displaced(v_T_addr_0, 4)
            let v_value54: Float = try load(v_arrayidx21, Float.self)
            let v_mul22: Float = v_sub * v_value54
            let v_sub23: Float = v_mul20 - v_mul22
            let v_arrayidx24: Int64 = try displaced(v_x2_0, 28)
            try store(v_arrayidx24, Float(v_sub23))
            let v_arrayidx25: Int64 = try displaced(v_x1_0, 16)
            let v_value60: Float = try load(v_arrayidx25, Float.self)
            let v_arrayidx26: Int64 = try displaced(v_x2_0, 16)
            let v_value62: Float = try load(v_arrayidx26, Float.self)
            let v_sub27: Float = v_value60 - v_value62
            let v_arrayidx28: Int64 = try displaced(v_x1_0, 20)
            let v_value65: Float = try load(v_arrayidx28, Float.self)
            let v_arrayidx29: Int64 = try displaced(v_x2_0, 20)
            let v_value67: Float = try load(v_arrayidx29, Float.self)
            let v_sub30: Float = v_value65 - v_value67
            let v_arrayidx31: Int64 = try displaced(v_x2_0, 16)
            let v_value70: Float = try load(v_arrayidx31, Float.self)
            let v_arrayidx32: Int64 = try displaced(v_x1_0, 16)
            let v_value72: Float = try load(v_arrayidx32, Float.self)
            let v_add33: Float = v_value72 + v_value70
            try store(v_arrayidx32, Float(v_add33))
            let v_arrayidx34: Int64 = try displaced(v_x2_0, 20)
            let v_value76: Float = try load(v_arrayidx34, Float.self)
            let v_arrayidx35: Int64 = try displaced(v_x1_0, 20)
            let v_value78: Float = try load(v_arrayidx35, Float.self)
            let v_add36: Float = v_value78 + v_value76
            try store(v_arrayidx35, Float(v_add36))
            let v_arrayidx37: Int64 = try displaced(v_T_addr_0, 20)
            let v_value82: Float = try load(v_arrayidx37, Float.self)
            let v_mul38: Float = v_sub30 * v_value82
            let v_arrayidx39: Int64 = try displaced(v_T_addr_0, 16)
            let v_value85: Float = try load(v_arrayidx39, Float.self)
            let v_mul40: Float = v_sub27 * v_value85
            let v_add41: Float = v_mul38 + v_mul40
            let v_arrayidx42: Int64 = try displaced(v_x2_0, 16)
            try store(v_arrayidx42, Float(v_add41))
            let v_arrayidx43: Int64 = try displaced(v_T_addr_0, 16)
            let v_value91: Float = try load(v_arrayidx43, Float.self)
            let v_mul44: Float = v_sub30 * v_value91
            let v_arrayidx45: Int64 = try displaced(v_T_addr_0, 20)
            let v_value94: Float = try load(v_arrayidx45, Float.self)
            let v_mul46: Float = v_sub27 * v_value94
            let v_sub47: Float = v_mul44 - v_mul46
            let v_arrayidx48: Int64 = try displaced(v_x2_0, 20)
            try store(v_arrayidx48, Float(v_sub47))
            let v_arrayidx49: Int64 = try displaced(v_x1_0, 8)
            let v_value100: Float = try load(v_arrayidx49, Float.self)
            let v_arrayidx50: Int64 = try displaced(v_x2_0, 8)
            let v_value102: Float = try load(v_arrayidx50, Float.self)
            let v_sub51: Float = v_value100 - v_value102
            let v_arrayidx52: Int64 = try displaced(v_x1_0, 12)
            let v_value105: Float = try load(v_arrayidx52, Float.self)
            let v_arrayidx53: Int64 = try displaced(v_x2_0, 12)
            let v_value107: Float = try load(v_arrayidx53, Float.self)
            let v_sub54: Float = v_value105 - v_value107
            let v_arrayidx55: Int64 = try displaced(v_x2_0, 8)
            let v_value110: Float = try load(v_arrayidx55, Float.self)
            let v_arrayidx56: Int64 = try displaced(v_x1_0, 8)
            let v_value112: Float = try load(v_arrayidx56, Float.self)
            let v_add57: Float = v_value112 + v_value110
            try store(v_arrayidx56, Float(v_add57))
            let v_arrayidx58: Int64 = try displaced(v_x2_0, 12)
            let v_value116: Float = try load(v_arrayidx58, Float.self)
            let v_arrayidx59: Int64 = try displaced(v_x1_0, 12)
            let v_value118: Float = try load(v_arrayidx59, Float.self)
            let v_add60: Float = v_value118 + v_value116
            try store(v_arrayidx59, Float(v_add60))
            let v_arrayidx61: Int64 = try displaced(v_T_addr_0, 36)
            let v_value122: Float = try load(v_arrayidx61, Float.self)
            let v_mul62: Float = v_sub54 * v_value122
            let v_arrayidx63: Int64 = try displaced(v_T_addr_0, 32)
            let v_value125: Float = try load(v_arrayidx63, Float.self)
            let v_mul64: Float = v_sub51 * v_value125
            let v_add65: Float = v_mul62 + v_mul64
            let v_arrayidx66: Int64 = try displaced(v_x2_0, 8)
            try store(v_arrayidx66, Float(v_add65))
            let v_arrayidx67: Int64 = try displaced(v_T_addr_0, 32)
            let v_value131: Float = try load(v_arrayidx67, Float.self)
            let v_mul68: Float = v_sub54 * v_value131
            let v_arrayidx69: Int64 = try displaced(v_T_addr_0, 36)
            let v_value134: Float = try load(v_arrayidx69, Float.self)
            let v_mul70: Float = v_sub51 * v_value134
            let v_sub71: Float = v_mul68 - v_mul70
            let v_arrayidx72: Int64 = try displaced(v_x2_0, 12)
            try store(v_arrayidx72, Float(v_sub71))
            let v_arrayidx73: Int64 = try displaced(v_x1_0, 0)
            let v_value140: Float = try load(v_arrayidx73, Float.self)
            let v_arrayidx74: Int64 = try displaced(v_x2_0, 0)
            let v_value142: Float = try load(v_arrayidx74, Float.self)
            let v_sub75: Float = v_value140 - v_value142
            let v_arrayidx76: Int64 = try displaced(v_x1_0, 4)
            let v_value145: Float = try load(v_arrayidx76, Float.self)
            let v_arrayidx77: Int64 = try displaced(v_x2_0, 4)
            let v_value147: Float = try load(v_arrayidx77, Float.self)
            let v_sub78: Float = v_value145 - v_value147
            let v_arrayidx79: Int64 = try displaced(v_x2_0, 0)
            let v_value150: Float = try load(v_arrayidx79, Float.self)
            let v_arrayidx80: Int64 = try displaced(v_x1_0, 0)
            let v_value152: Float = try load(v_arrayidx80, Float.self)
            let v_add81: Float = v_value152 + v_value150
            try store(v_arrayidx80, Float(v_add81))
            let v_arrayidx82: Int64 = try displaced(v_x2_0, 4)
            let v_value156: Float = try load(v_arrayidx82, Float.self)
            let v_arrayidx83: Int64 = try displaced(v_x1_0, 4)
            let v_value158: Float = try load(v_arrayidx83, Float.self)
            let v_add84: Float = v_value158 + v_value156
            try store(v_arrayidx83, Float(v_add84))
            let v_arrayidx85: Int64 = try displaced(v_T_addr_0, 52)
            let v_value162: Float = try load(v_arrayidx85, Float.self)
            let v_mul86: Float = v_sub78 * v_value162
            let v_arrayidx87: Int64 = try displaced(v_T_addr_0, 48)
            let v_value165: Float = try load(v_arrayidx87, Float.self)
            let v_mul88: Float = v_sub75 * v_value165
            let v_add89: Float = v_mul86 + v_mul88
            let v_arrayidx90: Int64 = try displaced(v_x2_0, 0)
            try store(v_arrayidx90, Float(v_add89))
            let v_arrayidx91: Int64 = try displaced(v_T_addr_0, 48)
            let v_value171: Float = try load(v_arrayidx91, Float.self)
            let v_mul92: Float = v_sub78 * v_value171
            let v_arrayidx93: Int64 = try displaced(v_T_addr_0, 52)
            let v_value174: Float = try load(v_arrayidx93, Float.self)
            let v_mul94: Float = v_sub75 * v_value174
            let v_sub95: Float = v_mul92 - v_mul94
            let v_arrayidx96: Int64 = try displaced(v_x2_0, 4)
            try store(v_arrayidx96, Float(v_sub95))
            v_add_ptr97 = try displaced(v_x1_0, -32)
            v_add_ptr98 = try displaced(v_x2_0, -32)
            v_add_ptr99 = try displaced(v_T_addr_0, 64)
            let v_cmp: Bool = UInt64(bitPattern: v_add_ptr98) >= UInt64(bitPattern: v_x)
            if v_cmp {
                (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr98, v_add_ptr97, v_add_ptr99)
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_mdct_butterfly_generic(_ v_T: Int64, _ v_x: Int64, _ v_points: Int32, _ v_trigint: Int32) throws -> Void {
        var v_T_addr_0: Int64 = 0
        var v_add_ptr1: Int64 = 0
        var v_add_ptr104: Int64 = 0
        var v_add_ptr105: Int64 = 0
        var v_add_ptr106: Int64 = 0
        var v_add_ptr4: Int64 = 0
        var v_x1_0: Int64 = 0
        var v_x2_0: Int64 = 0
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_points)
        let v_add_ptr: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idx_ext), 4)))
        v_add_ptr1 = try displaced(v_add_ptr, -32)
        let v_shr: Int32 = v_points >> 1
        let v_idx_ext2: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr3: Int64 = try displaced(v_x, addOffset(0, scaled(Int64(v_idx_ext2), 4)))
        v_add_ptr4 = try displaced(v_add_ptr3, -32)
        (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr4, v_add_ptr1, v_T)
        loop1: while true {
            let v_arrayidx: Int64 = try displaced(v_x1_0, 24)
            let v_value21: Float = try load(v_arrayidx, Float.self)
            let v_arrayidx5: Int64 = try displaced(v_x2_0, 24)
            let v_value23: Float = try load(v_arrayidx5, Float.self)
            let v_sub: Float = v_value21 - v_value23
            let v_arrayidx6: Int64 = try displaced(v_x1_0, 28)
            let v_value26: Float = try load(v_arrayidx6, Float.self)
            let v_arrayidx7: Int64 = try displaced(v_x2_0, 28)
            let v_value28: Float = try load(v_arrayidx7, Float.self)
            let v_sub8: Float = v_value26 - v_value28
            let v_arrayidx9: Int64 = try displaced(v_x2_0, 24)
            let v_value31: Float = try load(v_arrayidx9, Float.self)
            let v_arrayidx10: Int64 = try displaced(v_x1_0, 24)
            let v_value33: Float = try load(v_arrayidx10, Float.self)
            let v_add: Float = v_value33 + v_value31
            try store(v_arrayidx10, Float(v_add))
            let v_arrayidx11: Int64 = try displaced(v_x2_0, 28)
            let v_value37: Float = try load(v_arrayidx11, Float.self)
            let v_arrayidx12: Int64 = try displaced(v_x1_0, 28)
            let v_value39: Float = try load(v_arrayidx12, Float.self)
            let v_add13: Float = v_value39 + v_value37
            try store(v_arrayidx12, Float(v_add13))
            let v_arrayidx14: Int64 = try displaced(v_T_addr_0, 4)
            let v_value43: Float = try load(v_arrayidx14, Float.self)
            let v_mul: Float = v_sub8 * v_value43
            let v_arrayidx15: Int64 = try displaced(v_T_addr_0, 0)
            let v_value46: Float = try load(v_arrayidx15, Float.self)
            let v_mul16: Float = v_sub * v_value46
            let v_add17: Float = v_mul + v_mul16
            let v_arrayidx18: Int64 = try displaced(v_x2_0, 24)
            try store(v_arrayidx18, Float(v_add17))
            let v_arrayidx19: Int64 = try displaced(v_T_addr_0, 0)
            let v_value52: Float = try load(v_arrayidx19, Float.self)
            let v_mul20: Float = v_sub8 * v_value52
            let v_arrayidx21: Int64 = try displaced(v_T_addr_0, 4)
            let v_value55: Float = try load(v_arrayidx21, Float.self)
            let v_mul22: Float = v_sub * v_value55
            let v_sub23: Float = v_mul20 - v_mul22
            let v_arrayidx24: Int64 = try displaced(v_x2_0, 28)
            try store(v_arrayidx24, Float(v_sub23))
            let v_idx_ext25: Int64 = Int64(truncatingIfNeeded: v_trigint)
            let v_add_ptr26: Int64 = try displaced(v_T_addr_0, addOffset(0, scaled(Int64(v_idx_ext25), 4)))
            let v_arrayidx27: Int64 = try displaced(v_x1_0, 16)
            let v_value63: Float = try load(v_arrayidx27, Float.self)
            let v_arrayidx28: Int64 = try displaced(v_x2_0, 16)
            let v_value65: Float = try load(v_arrayidx28, Float.self)
            let v_sub29: Float = v_value63 - v_value65
            let v_arrayidx30: Int64 = try displaced(v_x1_0, 20)
            let v_value68: Float = try load(v_arrayidx30, Float.self)
            let v_arrayidx31: Int64 = try displaced(v_x2_0, 20)
            let v_value70: Float = try load(v_arrayidx31, Float.self)
            let v_sub32: Float = v_value68 - v_value70
            let v_arrayidx33: Int64 = try displaced(v_x2_0, 16)
            let v_value73: Float = try load(v_arrayidx33, Float.self)
            let v_arrayidx34: Int64 = try displaced(v_x1_0, 16)
            let v_value75: Float = try load(v_arrayidx34, Float.self)
            let v_add35: Float = v_value75 + v_value73
            try store(v_arrayidx34, Float(v_add35))
            let v_arrayidx36: Int64 = try displaced(v_x2_0, 20)
            let v_value79: Float = try load(v_arrayidx36, Float.self)
            let v_arrayidx37: Int64 = try displaced(v_x1_0, 20)
            let v_value81: Float = try load(v_arrayidx37, Float.self)
            let v_add38: Float = v_value81 + v_value79
            try store(v_arrayidx37, Float(v_add38))
            let v_arrayidx39: Int64 = try displaced(v_add_ptr26, 4)
            let v_value85: Float = try load(v_arrayidx39, Float.self)
            let v_mul40: Float = v_sub32 * v_value85
            let v_arrayidx41: Int64 = try displaced(v_add_ptr26, 0)
            let v_value88: Float = try load(v_arrayidx41, Float.self)
            let v_mul42: Float = v_sub29 * v_value88
            let v_add43: Float = v_mul40 + v_mul42
            let v_arrayidx44: Int64 = try displaced(v_x2_0, 16)
            try store(v_arrayidx44, Float(v_add43))
            let v_arrayidx45: Int64 = try displaced(v_add_ptr26, 0)
            let v_value94: Float = try load(v_arrayidx45, Float.self)
            let v_mul46: Float = v_sub32 * v_value94
            let v_arrayidx47: Int64 = try displaced(v_add_ptr26, 4)
            let v_value97: Float = try load(v_arrayidx47, Float.self)
            let v_mul48: Float = v_sub29 * v_value97
            let v_sub49: Float = v_mul46 - v_mul48
            let v_arrayidx50: Int64 = try displaced(v_x2_0, 20)
            try store(v_arrayidx50, Float(v_sub49))
            let v_idx_ext51: Int64 = Int64(truncatingIfNeeded: v_trigint)
            let v_add_ptr52: Int64 = try displaced(v_add_ptr26, addOffset(0, scaled(Int64(v_idx_ext51), 4)))
            let v_arrayidx53: Int64 = try displaced(v_x1_0, 8)
            let v_value105: Float = try load(v_arrayidx53, Float.self)
            let v_arrayidx54: Int64 = try displaced(v_x2_0, 8)
            let v_value107: Float = try load(v_arrayidx54, Float.self)
            let v_sub55: Float = v_value105 - v_value107
            let v_arrayidx56: Int64 = try displaced(v_x1_0, 12)
            let v_value110: Float = try load(v_arrayidx56, Float.self)
            let v_arrayidx57: Int64 = try displaced(v_x2_0, 12)
            let v_value112: Float = try load(v_arrayidx57, Float.self)
            let v_sub58: Float = v_value110 - v_value112
            let v_arrayidx59: Int64 = try displaced(v_x2_0, 8)
            let v_value115: Float = try load(v_arrayidx59, Float.self)
            let v_arrayidx60: Int64 = try displaced(v_x1_0, 8)
            let v_value117: Float = try load(v_arrayidx60, Float.self)
            let v_add61: Float = v_value117 + v_value115
            try store(v_arrayidx60, Float(v_add61))
            let v_arrayidx62: Int64 = try displaced(v_x2_0, 12)
            let v_value121: Float = try load(v_arrayidx62, Float.self)
            let v_arrayidx63: Int64 = try displaced(v_x1_0, 12)
            let v_value123: Float = try load(v_arrayidx63, Float.self)
            let v_add64: Float = v_value123 + v_value121
            try store(v_arrayidx63, Float(v_add64))
            let v_arrayidx65: Int64 = try displaced(v_add_ptr52, 4)
            let v_value127: Float = try load(v_arrayidx65, Float.self)
            let v_mul66: Float = v_sub58 * v_value127
            let v_arrayidx67: Int64 = try displaced(v_add_ptr52, 0)
            let v_value130: Float = try load(v_arrayidx67, Float.self)
            let v_mul68: Float = v_sub55 * v_value130
            let v_add69: Float = v_mul66 + v_mul68
            let v_arrayidx70: Int64 = try displaced(v_x2_0, 8)
            try store(v_arrayidx70, Float(v_add69))
            let v_arrayidx71: Int64 = try displaced(v_add_ptr52, 0)
            let v_value136: Float = try load(v_arrayidx71, Float.self)
            let v_mul72: Float = v_sub58 * v_value136
            let v_arrayidx73: Int64 = try displaced(v_add_ptr52, 4)
            let v_value139: Float = try load(v_arrayidx73, Float.self)
            let v_mul74: Float = v_sub55 * v_value139
            let v_sub75: Float = v_mul72 - v_mul74
            let v_arrayidx76: Int64 = try displaced(v_x2_0, 12)
            try store(v_arrayidx76, Float(v_sub75))
            let v_idx_ext77: Int64 = Int64(truncatingIfNeeded: v_trigint)
            let v_add_ptr78: Int64 = try displaced(v_add_ptr52, addOffset(0, scaled(Int64(v_idx_ext77), 4)))
            let v_arrayidx79: Int64 = try displaced(v_x1_0, 0)
            let v_value147: Float = try load(v_arrayidx79, Float.self)
            let v_arrayidx80: Int64 = try displaced(v_x2_0, 0)
            let v_value149: Float = try load(v_arrayidx80, Float.self)
            let v_sub81: Float = v_value147 - v_value149
            let v_arrayidx82: Int64 = try displaced(v_x1_0, 4)
            let v_value152: Float = try load(v_arrayidx82, Float.self)
            let v_arrayidx83: Int64 = try displaced(v_x2_0, 4)
            let v_value154: Float = try load(v_arrayidx83, Float.self)
            let v_sub84: Float = v_value152 - v_value154
            let v_arrayidx85: Int64 = try displaced(v_x2_0, 0)
            let v_value157: Float = try load(v_arrayidx85, Float.self)
            let v_arrayidx86: Int64 = try displaced(v_x1_0, 0)
            let v_value159: Float = try load(v_arrayidx86, Float.self)
            let v_add87: Float = v_value159 + v_value157
            try store(v_arrayidx86, Float(v_add87))
            let v_arrayidx88: Int64 = try displaced(v_x2_0, 4)
            let v_value163: Float = try load(v_arrayidx88, Float.self)
            let v_arrayidx89: Int64 = try displaced(v_x1_0, 4)
            let v_value165: Float = try load(v_arrayidx89, Float.self)
            let v_add90: Float = v_value165 + v_value163
            try store(v_arrayidx89, Float(v_add90))
            let v_arrayidx91: Int64 = try displaced(v_add_ptr78, 4)
            let v_value169: Float = try load(v_arrayidx91, Float.self)
            let v_mul92: Float = v_sub84 * v_value169
            let v_arrayidx93: Int64 = try displaced(v_add_ptr78, 0)
            let v_value172: Float = try load(v_arrayidx93, Float.self)
            let v_mul94: Float = v_sub81 * v_value172
            let v_add95: Float = v_mul92 + v_mul94
            let v_arrayidx96: Int64 = try displaced(v_x2_0, 0)
            try store(v_arrayidx96, Float(v_add95))
            let v_arrayidx97: Int64 = try displaced(v_add_ptr78, 0)
            let v_value178: Float = try load(v_arrayidx97, Float.self)
            let v_mul98: Float = v_sub84 * v_value178
            let v_arrayidx99: Int64 = try displaced(v_add_ptr78, 4)
            let v_value181: Float = try load(v_arrayidx99, Float.self)
            let v_mul100: Float = v_sub81 * v_value181
            let v_sub101: Float = v_mul98 - v_mul100
            let v_arrayidx102: Int64 = try displaced(v_x2_0, 4)
            try store(v_arrayidx102, Float(v_sub101))
            let v_idx_ext103: Int64 = Int64(truncatingIfNeeded: v_trigint)
            v_add_ptr104 = try displaced(v_add_ptr78, addOffset(0, scaled(Int64(v_idx_ext103), 4)))
            v_add_ptr105 = try displaced(v_x1_0, -32)
            v_add_ptr106 = try displaced(v_x2_0, -32)
            let v_cmp: Bool = UInt64(bitPattern: v_add_ptr106) >= UInt64(bitPattern: v_x)
            if v_cmp {
                (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr106, v_add_ptr105, v_add_ptr104)
                continue loop1
            } else {
                break loop1
            }
        }
        return
    }

    func port_mdct_clear(_ v_l: Int64) throws -> Void {
        let v_tobool: Bool = v_l != 0
        if v_tobool {
            let v_trig: Int64 = try displaced(v_l, 8)
            let v_value7: Int64 = try load(v_trig, Int64.self)
            let v_tobool1: Bool = v_value7 != 0
            if v_tobool1 {
                let v_trig3: Int64 = try displaced(v_l, 8)
                let v_value13: Int64 = try load(v_trig3, Int64.self)
                try port_free(v_value13)
            } else {
            }
            let v_bitrev: Int64 = try displaced(v_l, 16)
            let v_value18: Int64 = try load(v_bitrev, Int64.self)
            let v_tobool4: Bool = v_value18 != 0
            if v_tobool4 {
                let v_bitrev6: Int64 = try displaced(v_l, 16)
                let v_value24: Int64 = try load(v_bitrev6, Int64.self)
                try port_free(v_value24)
            } else {
            }
            try port_llvm_memset_p0_i64(v_l, 0, 32, false)
        } else {
        }
        return
    }

    func port_mdct_forward(_ v_init: Int64, _ v_in: Int64, _ v_out: Int64) throws -> Void {
        var v_T_0: Int64 = 0
        var v_T_1: Int64 = 0
        var v_T_2: Int64 = 0
        var v_T_3: Int64 = 0
        var v_add_ptr: Int64 = 0
        var v_add_ptr10: Int64 = 0
        var v_add_ptr104: Int64 = 0
        var v_add_ptr106: Int64 = 0
        var v_add_ptr12: Int64 = 0
        var v_add_ptr13: Int64 = 0
        var v_add_ptr131: Int64 = 0
        var v_add_ptr132: Int64 = 0
        var v_add_ptr31: Int64 = 0
        var v_add_ptr33: Int64 = 0
        var v_add_ptr39: Int64 = 0
        var v_add_ptr40: Int64 = 0
        var v_add_ptr62: Int64 = 0
        var v_add_ptr67: Int64 = 0
        var v_add_ptr7: Int64 = 0
        var v_add_ptr72: Int64 = 0
        var v_add_ptr73: Int64 = 0
        var v_add_ptr8: Int64 = 0
        var v_add_ptr96: Int64 = 0
        var v_add32: Int32 = 0
        var v_add64: Int32 = 0
        var v_add98: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_incdec_ptr: Int64 = 0
        var v_shr: Int32 = 0
        var v_shr2: Int32 = 0
        var v_shr3: Int32 = 0
        var v_value10: Int64 = 0
        var v_value4: Int32 = 0
        var v_w_0: Int64 = 0
        var v_x0_0: Int64 = 0
        var v_x0_1: Int64 = 0
        var v_x0_2: Int64 = 0
        var v_x0_3: Int64 = 0
        var v_x1_0: Int64 = 0
        var v_x1_1: Int64 = 0
        var v_x1_2: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_n1: Int64 = try displaced(v_init, 0)
        v_value4 = try load(v_n1, Int32.self)
        v_shr = v_value4 >> 1
        v_shr2 = v_value4 >> 2
        v_shr3 = v_value4 >> 3
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value4)
        let v_mul: Int64 = v_conv &* 4
        v_value10 = try allocate(scaled(Int64(v_mul), 1))
        stack.append(v_value10)
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_shr)
        v_add_ptr = try displaced(v_value10, addOffset(0, scaled(Int64(v_idx_ext), 4)))
        let v_idx_ext4: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr5: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idx_ext4), 4)))
        let v_idx_ext6: Int64 = Int64(truncatingIfNeeded: v_shr2)
        v_add_ptr7 = try displaced(v_add_ptr5, addOffset(0, scaled(Int64(v_idx_ext6), 4)))
        v_add_ptr8 = try displaced(v_add_ptr7, 4)
        let v_trig: Int64 = try displaced(v_init, 8)
        let v_value19: Int64 = try load(v_trig, Int64.self)
        let v_idx_ext9: Int64 = Int64(truncatingIfNeeded: v_shr)
        v_add_ptr10 = try displaced(v_value19, addOffset(0, scaled(Int64(v_idx_ext9), 4)))
        (v_x0_0, v_x1_0, v_T_0, v_i_0) = (v_add_ptr7, v_add_ptr8, v_add_ptr10, 0)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_shr3
            if v_cmp {
                v_add_ptr12 = try displaced(v_x0_0, -16)
                v_add_ptr13 = try displaced(v_T_0, -8)
                let v_arrayidx: Int64 = try displaced(v_add_ptr12, 8)
                let v_value38: Float = try load(v_arrayidx, Float.self)
                let v_arrayidx14: Int64 = try displaced(v_x1_0, 0)
                let v_value40: Float = try load(v_arrayidx14, Float.self)
                let v_add: Float = v_value38 + v_value40
                let v_arrayidx15: Int64 = try displaced(v_add_ptr12, 0)
                let v_value43: Float = try load(v_arrayidx15, Float.self)
                let v_arrayidx16: Int64 = try displaced(v_x1_0, 8)
                let v_value45: Float = try load(v_arrayidx16, Float.self)
                let v_add17: Float = v_value43 + v_value45
                let v_arrayidx18: Int64 = try displaced(v_add_ptr13, 4)
                let v_value48: Float = try load(v_arrayidx18, Float.self)
                let v_mul19: Float = v_add17 * v_value48
                let v_arrayidx20: Int64 = try displaced(v_add_ptr13, 0)
                let v_value51: Float = try load(v_arrayidx20, Float.self)
                let v_mul21: Float = v_add * v_value51
                let v_add22: Float = v_mul19 + v_mul21
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx23: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx23, Float(v_add22))
                let v_arrayidx24: Int64 = try displaced(v_add_ptr13, 0)
                let v_value58: Float = try load(v_arrayidx24, Float.self)
                let v_mul25: Float = v_add17 * v_value58
                let v_arrayidx26: Int64 = try displaced(v_add_ptr13, 4)
                let v_value61: Float = try load(v_arrayidx26, Float.self)
                let v_mul27: Float = v_add * v_value61
                let v_sub: Float = v_mul25 - v_mul27
                let v_add28: Int32 = v_i_0 &+ 1
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_add28)
                let v_arrayidx30: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                try store(v_arrayidx30, Float(v_sub))
                v_add_ptr31 = try displaced(v_x1_0, 16)
                v_add32 = v_i_0 &+ 2
                (v_x0_0, v_x1_0, v_T_0, v_i_0) = (v_add_ptr12, v_add_ptr31, v_add_ptr13, v_add32)
                continue loop1
            } else {
                break loop1
            }
        }
        v_add_ptr33 = try displaced(v_in, 4)
        (v_x0_1, v_x1_1, v_T_1, v_i_1) = (v_x0_0, v_add_ptr33, v_T_0, v_i_0)
        loop4: while true {
            let v_sub35: Int32 = v_shr &- v_shr3
            let v_cmp36: Bool = v_i_1 < v_sub35
            if v_cmp36 {
                v_add_ptr39 = try displaced(v_T_1, -8)
                v_add_ptr40 = try displaced(v_x0_1, -16)
                let v_arrayidx41: Int64 = try displaced(v_add_ptr40, 8)
                let v_value86: Float = try load(v_arrayidx41, Float.self)
                let v_arrayidx42: Int64 = try displaced(v_x1_1, 0)
                let v_value88: Float = try load(v_arrayidx42, Float.self)
                let v_sub43: Float = v_value86 - v_value88
                let v_arrayidx44: Int64 = try displaced(v_add_ptr40, 0)
                let v_value91: Float = try load(v_arrayidx44, Float.self)
                let v_arrayidx45: Int64 = try displaced(v_x1_1, 8)
                let v_value93: Float = try load(v_arrayidx45, Float.self)
                let v_sub46: Float = v_value91 - v_value93
                let v_arrayidx47: Int64 = try displaced(v_add_ptr39, 4)
                let v_value96: Float = try load(v_arrayidx47, Float.self)
                let v_mul48: Float = v_sub46 * v_value96
                let v_arrayidx49: Int64 = try displaced(v_add_ptr39, 0)
                let v_value99: Float = try load(v_arrayidx49, Float.self)
                let v_mul50: Float = v_sub43 * v_value99
                let v_add51: Float = v_mul48 + v_mul50
                let v_idxprom52: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx53: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom52), 4)))
                try store(v_arrayidx53, Float(v_add51))
                let v_arrayidx54: Int64 = try displaced(v_add_ptr39, 0)
                let v_value106: Float = try load(v_arrayidx54, Float.self)
                let v_mul55: Float = v_sub46 * v_value106
                let v_arrayidx56: Int64 = try displaced(v_add_ptr39, 4)
                let v_value109: Float = try load(v_arrayidx56, Float.self)
                let v_mul57: Float = v_sub43 * v_value109
                let v_sub58: Float = v_mul55 - v_mul57
                let v_add59: Int32 = v_i_1 &+ 1
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_add59)
                let v_arrayidx61: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                try store(v_arrayidx61, Float(v_sub58))
                v_add_ptr62 = try displaced(v_x1_1, 16)
                v_add64 = v_i_1 &+ 2
                (v_x0_1, v_x1_1, v_T_1, v_i_1) = (v_add_ptr40, v_add_ptr62, v_add_ptr39, v_add64)
                continue loop4
            } else {
                break loop4
            }
        }
        let v_idx_ext66: Int64 = Int64(truncatingIfNeeded: v_value4)
        v_add_ptr67 = try displaced(v_in, addOffset(0, scaled(Int64(v_idx_ext66), 4)))
        (v_x0_2, v_x1_2, v_T_2, v_i_2) = (v_add_ptr67, v_x1_1, v_T_1, v_i_1)
        loop7: while true {
            let v_cmp69: Bool = v_i_2 < v_shr
            if v_cmp69 {
                v_add_ptr72 = try displaced(v_T_2, -8)
                v_add_ptr73 = try displaced(v_x0_2, -16)
                let v_arrayidx74: Int64 = try displaced(v_add_ptr73, 8)
                let v_value134: Float = try load(v_arrayidx74, Float.self)
                let v_fneg: Float = -(v_value134)
                let v_arrayidx75: Int64 = try displaced(v_x1_2, 0)
                let v_value137: Float = try load(v_arrayidx75, Float.self)
                let v_sub76: Float = v_fneg - v_value137
                let v_arrayidx77: Int64 = try displaced(v_add_ptr73, 0)
                let v_value140: Float = try load(v_arrayidx77, Float.self)
                let v_fneg78: Float = -(v_value140)
                let v_arrayidx79: Int64 = try displaced(v_x1_2, 8)
                let v_value143: Float = try load(v_arrayidx79, Float.self)
                let v_sub80: Float = v_fneg78 - v_value143
                let v_arrayidx81: Int64 = try displaced(v_add_ptr72, 4)
                let v_value146: Float = try load(v_arrayidx81, Float.self)
                let v_mul82: Float = v_sub80 * v_value146
                let v_arrayidx83: Int64 = try displaced(v_add_ptr72, 0)
                let v_value149: Float = try load(v_arrayidx83, Float.self)
                let v_mul84: Float = v_sub76 * v_value149
                let v_add85: Float = v_mul82 + v_mul84
                let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx87: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom86), 4)))
                try store(v_arrayidx87, Float(v_add85))
                let v_arrayidx88: Int64 = try displaced(v_add_ptr72, 0)
                let v_value156: Float = try load(v_arrayidx88, Float.self)
                let v_mul89: Float = v_sub80 * v_value156
                let v_arrayidx90: Int64 = try displaced(v_add_ptr72, 4)
                let v_value159: Float = try load(v_arrayidx90, Float.self)
                let v_mul91: Float = v_sub76 * v_value159
                let v_sub92: Float = v_mul89 - v_mul91
                let v_add93: Int32 = v_i_2 &+ 1
                let v_idxprom94: Int64 = Int64(truncatingIfNeeded: v_add93)
                let v_arrayidx95: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom94), 4)))
                try store(v_arrayidx95, Float(v_sub92))
                v_add_ptr96 = try displaced(v_x1_2, 16)
                v_add98 = v_i_2 &+ 2
                (v_x0_2, v_x1_2, v_T_2, v_i_2) = (v_add_ptr73, v_add_ptr96, v_add_ptr72, v_add98)
                continue loop7
            } else {
                break loop7
            }
        }
        let v_idx_ext100: Int64 = Int64(truncatingIfNeeded: v_shr)
        let v_add_ptr101: Int64 = try displaced(v_value10, addOffset(0, scaled(Int64(v_idx_ext100), 4)))
        try port_mdct_butterflies(v_init, v_add_ptr101, v_shr)
        try port_mdct_bitreverse(v_init, v_value10)
        let v_trig102: Int64 = try displaced(v_init, 8)
        let v_value174: Int64 = try load(v_trig102, Int64.self)
        let v_idx_ext103: Int64 = Int64(truncatingIfNeeded: v_shr)
        v_add_ptr104 = try displaced(v_value174, addOffset(0, scaled(Int64(v_idx_ext103), 4)))
        let v_idx_ext105: Int64 = Int64(truncatingIfNeeded: v_shr)
        v_add_ptr106 = try displaced(v_out, addOffset(0, scaled(Int64(v_idx_ext105), 4)))
        (v_w_0, v_x0_3, v_T_3, v_i_3) = (v_value10, v_add_ptr106, v_add_ptr104, 0)
        loop10: while true {
            let v_cmp108: Bool = v_i_3 < v_shr2
            if v_cmp108 {
                v_incdec_ptr = try displaced(v_x0_3, -4)
                let v_arrayidx111: Int64 = try displaced(v_w_0, 0)
                let v_value194: Float = try load(v_arrayidx111, Float.self)
                let v_arrayidx112: Int64 = try displaced(v_T_3, 0)
                let v_value196: Float = try load(v_arrayidx112, Float.self)
                let v_mul113: Float = v_value194 * v_value196
                let v_arrayidx114: Int64 = try displaced(v_w_0, 4)
                let v_value199: Float = try load(v_arrayidx114, Float.self)
                let v_arrayidx115: Int64 = try displaced(v_T_3, 4)
                let v_value201: Float = try load(v_arrayidx115, Float.self)
                let v_mul116: Float = v_value199 * v_value201
                let v_add117: Float = v_mul113 + v_mul116
                let v_scale: Int64 = try displaced(v_init, 24)
                let v_value205: Float = try load(v_scale, Float.self)
                let v_mul118: Float = v_add117 * v_value205
                let v_idxprom119: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx120: Int64 = try displaced(v_out, addOffset(0, scaled(Int64(v_idxprom119), 4)))
                try store(v_arrayidx120, Float(v_mul118))
                let v_arrayidx121: Int64 = try displaced(v_w_0, 0)
                let v_value211: Float = try load(v_arrayidx121, Float.self)
                let v_arrayidx122: Int64 = try displaced(v_T_3, 4)
                let v_value213: Float = try load(v_arrayidx122, Float.self)
                let v_mul123: Float = v_value211 * v_value213
                let v_arrayidx124: Int64 = try displaced(v_w_0, 4)
                let v_value216: Float = try load(v_arrayidx124, Float.self)
                let v_arrayidx125: Int64 = try displaced(v_T_3, 0)
                let v_value218: Float = try load(v_arrayidx125, Float.self)
                let v_mul126: Float = v_value216 * v_value218
                let v_sub127: Float = v_mul123 - v_mul126
                let v_scale128: Int64 = try displaced(v_init, 24)
                let v_value222: Float = try load(v_scale128, Float.self)
                let v_mul129: Float = v_sub127 * v_value222
                let v_arrayidx130: Int64 = try displaced(v_incdec_ptr, 0)
                try store(v_arrayidx130, Float(v_mul129))
                v_add_ptr131 = try displaced(v_w_0, 8)
                v_add_ptr132 = try displaced(v_T_3, 8)
                v_inc = v_i_3 &+ 1
                (v_w_0, v_x0_3, v_T_3, v_i_3) = (v_add_ptr131, v_incdec_ptr, v_add_ptr132, v_inc)
                continue loop10
            } else {
                break loop10
            }
        }
        return
    }

    func port_mdct_init(_ v_lookup: Int64, _ v_n: Int32) throws -> Void {
        var v_acc_0: Int32 = 0
        var v_acc_1: Int32 = 0
        var v_call: Int64 = 0
        var v_call4: Int64 = 0
        var v_conv10: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i99_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc114: Int32 = 0
        var v_inc126: Int32 = 0
        var v_inc96: Int32 = 0
        var v_j_0: Int32 = 0
        var v_shl101: Int32 = 0
        var v_shr: Int32 = 0
        var v_sub98: Int32 = 0
        let v_div: Int32 = try signedDivision(v_n, 4, remainder: false)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_div)
        let v_mul: Int64 = 4 &* v_conv
        v_call = try port_malloc(v_mul)
        let v_div1: Int32 = try signedDivision(v_n, 4, remainder: false)
        let v_add: Int32 = v_n &+ v_div1
        let v_conv2: Int64 = Int64(truncatingIfNeeded: v_add)
        let v_mul3: Int64 = 4 &* v_conv2
        v_call4 = try port_malloc(v_mul3)
        v_shr = v_n >> 1
        let v_conv5: Float = Float(v_n)
        let v_conv6: Double = Double(v_conv5)
        let v_call7: Double = try port_log(v_conv6)
        let v_call8: Double = try port_log(Double(bitPattern: 4611686018427387904))
        let v_div9: Double = v_call7 / v_call8
        let v_value19: Double = try port_llvm_rint_f64(v_div9)
        v_conv10 = truncateInteger(v_value19, Int32.self)
        let v_log2n11: Int64 = try displaced(v_lookup, 4)
        try store(v_log2n11, Int32(v_conv10))
        let v_n12: Int64 = try displaced(v_lookup, 0)
        try store(v_n12, Int32(v_n))
        let v_trig: Int64 = try displaced(v_lookup, 8)
        try store(v_trig, Int64(v_call4))
        let v_bitrev13: Int64 = try displaced(v_lookup, 16)
        try store(v_bitrev13, Int64(v_call))
        v_i_0 = 0
        loop1: while true {
            let v_div14: Int32 = try signedDivision(v_n, 4, remainder: false)
            let v_cmp: Bool = v_i_0 < v_div14
            if v_cmp {
                let v_conv16: Double = Double(v_n)
                let v_div17: Double = Double(bitPattern: 4614256656552045848) / v_conv16
                let v_mul18: Int32 = 4 &* v_i_0
                let v_conv19: Double = Double(v_mul18)
                let v_mul20: Double = v_div17 * v_conv19
                let v_call21: Double = try port_cos(v_mul20)
                let v_conv22: Float = Float(v_call21)
                let v_mul23: Int32 = v_i_0 &* 2
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_mul23)
                let v_arrayidx: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx, Float(v_conv22))
                let v_conv24: Double = Double(v_n)
                let v_div25: Double = Double(bitPattern: 4614256656552045848) / v_conv24
                let v_mul26: Int32 = 4 &* v_i_0
                let v_conv27: Double = Double(v_mul26)
                let v_mul28: Double = v_div25 * v_conv27
                let v_call29: Double = try port_sin(v_mul28)
                let v_fneg: Double = -(v_call29)
                let v_conv30: Float = Float(v_fneg)
                let v_mul31: Int32 = v_i_0 &* 2
                let v_add32: Int32 = v_mul31 &+ 1
                let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_add32)
                let v_arrayidx34: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_idxprom33), 4)))
                try store(v_arrayidx34, Float(v_conv30))
                let v_mul35: Int32 = 2 &* v_n
                let v_conv36: Double = Double(v_mul35)
                let v_div37: Double = Double(bitPattern: 4614256656552045848) / v_conv36
                let v_mul38: Int32 = 2 &* v_i_0
                let v_add39: Int32 = v_mul38 &+ 1
                let v_conv40: Double = Double(v_add39)
                let v_mul41: Double = v_div37 * v_conv40
                let v_call42: Double = try port_cos(v_mul41)
                let v_conv43: Float = Float(v_call42)
                let v_mul44: Int32 = v_i_0 &* 2
                let v_add45: Int32 = v_shr &+ v_mul44
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_add45)
                let v_arrayidx47: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_idxprom46), 4)))
                try store(v_arrayidx47, Float(v_conv43))
                let v_mul48: Int32 = 2 &* v_n
                let v_conv49: Double = Double(v_mul48)
                let v_div50: Double = Double(bitPattern: 4614256656552045848) / v_conv49
                let v_mul51: Int32 = 2 &* v_i_0
                let v_add52: Int32 = v_mul51 &+ 1
                let v_conv53: Double = Double(v_add52)
                let v_mul54: Double = v_div50 * v_conv53
                let v_call55: Double = try port_sin(v_mul54)
                let v_conv56: Float = Float(v_call55)
                let v_mul57: Int32 = v_i_0 &* 2
                let v_add58: Int32 = v_shr &+ v_mul57
                let v_add59: Int32 = v_add58 &+ 1
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_add59)
                let v_arrayidx61: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                try store(v_arrayidx61, Float(v_conv56))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop1
            } else {
                v_i_1 = 0
                break loop1
            }
        }
        loop3: while true {
            let v_div63: Int32 = try signedDivision(v_n, 8, remainder: false)
            let v_cmp64: Bool = v_i_1 < v_div63
            if v_cmp64 {
                let v_conv67: Double = Double(v_n)
                let v_div68: Double = Double(bitPattern: 4614256656552045848) / v_conv67
                let v_mul69: Int32 = 4 &* v_i_1
                let v_add70: Int32 = v_mul69 &+ 2
                let v_conv71: Double = Double(v_add70)
                let v_mul72: Double = v_div68 * v_conv71
                let v_call73: Double = try port_cos(v_mul72)
                let v_mul74: Double = v_call73 * Double(bitPattern: 4602678819172646912)
                let v_conv75: Float = Float(v_mul74)
                let v_mul76: Int32 = v_i_1 &* 2
                let v_add77: Int32 = v_n &+ v_mul76
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_add77)
                let v_arrayidx79: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_idxprom78), 4)))
                try store(v_arrayidx79, Float(v_conv75))
                let v_conv80: Double = Double(v_n)
                let v_div81: Double = Double(bitPattern: 4614256656552045848) / v_conv80
                let v_mul82: Int32 = 4 &* v_i_1
                let v_add83: Int32 = v_mul82 &+ 2
                let v_conv84: Double = Double(v_add83)
                let v_mul85: Double = v_div81 * v_conv84
                let v_call86: Double = try port_sin(v_mul85)
                let v_fneg87: Double = -(v_call86)
                let v_mul88: Double = v_fneg87 * Double(bitPattern: 4602678819172646912)
                let v_conv89: Float = Float(v_mul88)
                let v_mul90: Int32 = v_i_1 &* 2
                let v_add91: Int32 = v_n &+ v_mul90
                let v_add92: Int32 = v_add91 &+ 1
                let v_idxprom93: Int64 = Int64(truncatingIfNeeded: v_add92)
                let v_arrayidx94: Int64 = try displaced(v_call4, addOffset(0, scaled(Int64(v_idxprom93), 4)))
                try store(v_arrayidx94, Float(v_conv89))
                v_inc96 = v_i_1 &+ 1
                v_i_1 = v_inc96
                continue loop3
            } else {
                break loop3
            }
        }
        let v_sub: Int32 = v_conv10 &- 1
        let v_shl: Int32 = 1 << v_sub
        v_sub98 = v_shl &- 1
        let v_sub100: Int32 = v_conv10 &- 2
        v_shl101 = 1 << v_sub100
        v_i99_0 = 0
        loop6: while true {
            let v_div103: Int32 = try signedDivision(v_n, 8, remainder: false)
            let v_cmp104: Bool = v_i99_0 < v_div103
            if v_cmp104 {
                (v_j_0, v_acc_0) = (0, 0)
                loop7: while true {
                    let v_shr108: Int32 = v_shl101 >> v_j_0
                    let v_tobool: Bool = v_shr108 != 0
                    if v_tobool {
                        let v_shr110: Int32 = v_shl101 >> v_j_0
                        let v_and: Int32 = v_shr110 & v_i99_0
                        let v_tobool111: Bool = v_and != 0
                        let v_shl112: Int32 = 1 << v_j_0
                        let v_or: Int32 = v_acc_0 | v_shl112
                        v_acc_1 = v_tobool111 ? v_or : v_acc_0
                        v_inc114 = v_j_0 &+ 1
                        (v_j_0, v_acc_0) = (v_inc114, v_acc_1)
                        continue loop7
                    } else {
                        break loop7
                    }
                }
                let v_not: Int32 = v_acc_0 ^ -1
                let v_and116: Int32 = v_not & v_sub98
                let v_sub117: Int32 = v_and116 &- 1
                let v_mul118: Int32 = v_i99_0 &* 2
                let v_idxprom119: Int64 = Int64(truncatingIfNeeded: v_mul118)
                let v_arrayidx120: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom119), 4)))
                try store(v_arrayidx120, Int32(v_sub117))
                let v_mul121: Int32 = v_i99_0 &* 2
                let v_add122: Int32 = v_mul121 &+ 1
                let v_idxprom123: Int64 = Int64(truncatingIfNeeded: v_add122)
                let v_arrayidx124: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_idxprom123), 4)))
                try store(v_arrayidx124, Int32(v_acc_0))
                v_inc126 = v_i99_0 &+ 1
                v_i99_0 = v_inc126
                continue loop6
            } else {
                break loop6
            }
        }
        let v_conv128: Float = Float(v_n)
        let v_div129: Float = Float(bitPattern: 1082130432) / v_conv128
        let v_scale: Int64 = try displaced(v_lookup, 24)
        try store(v_scale, Float(v_div129))
        return
    }
}
