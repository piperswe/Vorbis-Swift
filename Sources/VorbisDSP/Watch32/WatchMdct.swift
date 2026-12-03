// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_mdct_backward(_ v_init: Int32, _ v_in: Int32, _ v_out: Int32) -> Void {
    var v_T_0: Int32 = 0
    var v_T_1: Int32 = 0
    var v_T_2: Int32 = 0
    var v_add_ptr162: Int32 = 0
    var v_add_ptr163: Int32 = 0
    var v_add_ptr164: Int32 = 0
    var v_add_ptr169: Int32 = 0
    var v_add_ptr170: Int32 = 0
    var v_add_ptr172: Int32 = 0
    var v_add_ptr173: Int32 = 0
    var v_add_ptr190: Int32 = 0
    var v_add_ptr195: Int32 = 0
    var v_add_ptr197: Int32 = 0
    var v_add_ptr198: Int32 = 0
    var v_add_ptr200: Int32 = 0
    var v_add_ptr209: Int32 = 0
    var v_add_ptr3: Int32 = 0
    var v_add_ptr38: Int32 = 0
    var v_add_ptr39: Int32 = 0
    var v_add_ptr41: Int32 = 0
    var v_add_ptr43: Int32 = 0
    var v_add_ptr45: Int32 = 0
    var v_add_ptr47: Int32 = 0
    var v_add_ptr5: Int32 = 0
    var v_add_ptr6: Int32 = 0
    var v_add_ptr7: Int32 = 0
    var v_add_ptr79: Int32 = 0
    var v_add_ptr80: Int32 = 0
    var v_add_ptr86: Int32 = 0
    var v_add_ptr88: Int32 = 0
    var v_add_ptr91: Int32 = 0
    var v_add_ptr93: Int32 = 0
    var v_iX_0: Int32 = 0
    var v_iX_1: Int32 = 0
    var v_iX89_0: Int32 = 0
    var v_iX89_1: Int32 = 0
    var v_iX89_2: Int32 = 0
    var v_oX_0: Int32 = 0
    var v_oX_1: Int32 = 0
    var v_oX1_0: Int32 = 0
    var v_oX1_1: Int32 = 0
    var v_oX1_2: Int32 = 0
    var v_oX2_0: Int32 = 0
    var v_oX2_1: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr2: Int32 = 0
    let v_n1: Int32 = (v_init)
    let v_value4: Int32 = load(v_n1, Int32.self)
    v_shr = v_value4 >> 1
    v_shr2 = v_value4 >> 2
    let v_add_ptr: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr3 = (v_add_ptr) &+ (-28)
    let v_add_ptr4: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr5 = (v_add_ptr4) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    let v_trig: Int32 = (v_init) &+ (8)
    let v_value12: Int32 = load(v_trig, Int32.self)
    v_add_ptr6 = (v_value12) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    (v_iX_0, v_oX_0, v_T_0) = (v_add_ptr3, v_add_ptr5, v_add_ptr6)
    loop1: while true {
        v_add_ptr7 = (v_oX_0) &+ (-16)
        let v_arrayidx: Int32 = (v_iX_0) &+ (8)
        let v_value24: Float = load(v_arrayidx, Float.self)
        let v_fneg: Float = -(v_value24)
        let v_arrayidx8: Int32 = (v_T_0) &+ (12)
        let v_value27: Float = load(v_arrayidx8, Float.self)
        let v_mul: Float = v_fneg * v_value27
        let v_arrayidx9: Int32 = (v_iX_0)
        let v_value30: Float = load(v_arrayidx9, Float.self)
        let v_arrayidx10: Int32 = (v_T_0) &+ (8)
        let v_value32: Float = load(v_arrayidx10, Float.self)
        let v_mul11: Float = v_value30 * v_value32
        let v_sub: Float = v_mul - v_mul11
        let v_arrayidx12: Int32 = (v_add_ptr7)
        store(v_arrayidx12, Float(v_sub))
        let v_arrayidx13: Int32 = (v_iX_0)
        let v_value38: Float = load(v_arrayidx13, Float.self)
        let v_arrayidx14: Int32 = (v_T_0) &+ (12)
        let v_value40: Float = load(v_arrayidx14, Float.self)
        let v_mul15: Float = v_value38 * v_value40
        let v_arrayidx16: Int32 = (v_iX_0) &+ (8)
        let v_value43: Float = load(v_arrayidx16, Float.self)
        let v_arrayidx17: Int32 = (v_T_0) &+ (8)
        let v_value45: Float = load(v_arrayidx17, Float.self)
        let v_mul18: Float = v_value43 * v_value45
        let v_sub19: Float = v_mul15 - v_mul18
        let v_arrayidx20: Int32 = (v_add_ptr7) &+ (4)
        store(v_arrayidx20, Float(v_sub19))
        let v_arrayidx21: Int32 = (v_iX_0) &+ (24)
        let v_value51: Float = load(v_arrayidx21, Float.self)
        let v_fneg22: Float = -(v_value51)
        let v_arrayidx23: Int32 = (v_T_0) &+ (4)
        let v_value54: Float = load(v_arrayidx23, Float.self)
        let v_mul24: Float = v_fneg22 * v_value54
        let v_arrayidx25: Int32 = (v_iX_0) &+ (16)
        let v_value57: Float = load(v_arrayidx25, Float.self)
        let v_arrayidx26: Int32 = (v_T_0)
        let v_value59: Float = load(v_arrayidx26, Float.self)
        let v_mul27: Float = v_value57 * v_value59
        let v_sub28: Float = v_mul24 - v_mul27
        let v_arrayidx29: Int32 = (v_add_ptr7) &+ (8)
        store(v_arrayidx29, Float(v_sub28))
        let v_arrayidx30: Int32 = (v_iX_0) &+ (16)
        let v_value65: Float = load(v_arrayidx30, Float.self)
        let v_arrayidx31: Int32 = (v_T_0) &+ (4)
        let v_value67: Float = load(v_arrayidx31, Float.self)
        let v_mul32: Float = v_value65 * v_value67
        let v_arrayidx33: Int32 = (v_iX_0) &+ (24)
        let v_value70: Float = load(v_arrayidx33, Float.self)
        let v_arrayidx34: Int32 = (v_T_0)
        let v_value72: Float = load(v_arrayidx34, Float.self)
        let v_mul35: Float = v_value70 * v_value72
        let v_sub36: Float = v_mul32 - v_mul35
        let v_arrayidx37: Int32 = (v_add_ptr7) &+ (12)
        store(v_arrayidx37, Float(v_sub36))
        v_add_ptr38 = (v_iX_0) &+ (-32)
        v_add_ptr39 = (v_T_0) &+ (16)
        let v_cmp: Bool = UInt32(bitPattern: v_add_ptr38) >= UInt32(bitPattern: v_in)
        if v_cmp {
            (v_iX_0, v_oX_0, v_T_0) = (v_add_ptr38, v_add_ptr7, v_add_ptr39)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_add_ptr40: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr41 = (v_add_ptr40) &+ (-32)
    let v_add_ptr42: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr43 = (v_add_ptr42) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    let v_trig44: Int32 = (v_init) &+ (8)
    let v_value85: Int32 = load(v_trig44, Int32.self)
    v_add_ptr45 = (v_value85) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    (v_iX_1, v_oX_1, v_T_1) = (v_add_ptr41, v_add_ptr43, v_add_ptr45)
    loop3: while true {
        v_add_ptr47 = (v_T_1) &+ (-16)
        let v_arrayidx48: Int32 = (v_iX_1) &+ (16)
        let v_value96: Float = load(v_arrayidx48, Float.self)
        let v_arrayidx49: Int32 = (v_add_ptr47) &+ (12)
        let v_value98: Float = load(v_arrayidx49, Float.self)
        let v_mul50: Float = v_value96 * v_value98
        let v_arrayidx51: Int32 = (v_iX_1) &+ (24)
        let v_value101: Float = load(v_arrayidx51, Float.self)
        let v_arrayidx52: Int32 = (v_add_ptr47) &+ (8)
        let v_value103: Float = load(v_arrayidx52, Float.self)
        let v_mul53: Float = v_value101 * v_value103
        let v_add: Float = v_mul50 + v_mul53
        let v_arrayidx54: Int32 = (v_oX_1)
        store(v_arrayidx54, Float(v_add))
        let v_arrayidx55: Int32 = (v_iX_1) &+ (16)
        let v_value109: Float = load(v_arrayidx55, Float.self)
        let v_arrayidx56: Int32 = (v_add_ptr47) &+ (8)
        let v_value111: Float = load(v_arrayidx56, Float.self)
        let v_mul57: Float = v_value109 * v_value111
        let v_arrayidx58: Int32 = (v_iX_1) &+ (24)
        let v_value114: Float = load(v_arrayidx58, Float.self)
        let v_arrayidx59: Int32 = (v_add_ptr47) &+ (12)
        let v_value116: Float = load(v_arrayidx59, Float.self)
        let v_mul60: Float = v_value114 * v_value116
        let v_sub61: Float = v_mul57 - v_mul60
        let v_arrayidx62: Int32 = (v_oX_1) &+ (4)
        store(v_arrayidx62, Float(v_sub61))
        let v_arrayidx63: Int32 = (v_iX_1)
        let v_value122: Float = load(v_arrayidx63, Float.self)
        let v_arrayidx64: Int32 = (v_add_ptr47) &+ (4)
        let v_value124: Float = load(v_arrayidx64, Float.self)
        let v_mul65: Float = v_value122 * v_value124
        let v_arrayidx66: Int32 = (v_iX_1) &+ (8)
        let v_value127: Float = load(v_arrayidx66, Float.self)
        let v_arrayidx67: Int32 = (v_add_ptr47)
        let v_value129: Float = load(v_arrayidx67, Float.self)
        let v_mul68: Float = v_value127 * v_value129
        let v_add69: Float = v_mul65 + v_mul68
        let v_arrayidx70: Int32 = (v_oX_1) &+ (8)
        store(v_arrayidx70, Float(v_add69))
        let v_arrayidx71: Int32 = (v_iX_1)
        let v_value135: Float = load(v_arrayidx71, Float.self)
        let v_arrayidx72: Int32 = (v_add_ptr47)
        let v_value137: Float = load(v_arrayidx72, Float.self)
        let v_mul73: Float = v_value135 * v_value137
        let v_arrayidx74: Int32 = (v_iX_1) &+ (8)
        let v_value140: Float = load(v_arrayidx74, Float.self)
        let v_arrayidx75: Int32 = (v_add_ptr47) &+ (4)
        let v_value142: Float = load(v_arrayidx75, Float.self)
        let v_mul76: Float = v_value140 * v_value142
        let v_sub77: Float = v_mul73 - v_mul76
        let v_arrayidx78: Int32 = (v_oX_1) &+ (12)
        store(v_arrayidx78, Float(v_sub77))
        v_add_ptr79 = (v_iX_1) &+ (-32)
        v_add_ptr80 = (v_oX_1) &+ (16)
        let v_cmp82: Bool = UInt32(bitPattern: v_add_ptr79) >= UInt32(bitPattern: v_in)
        if v_cmp82 {
            (v_iX_1, v_oX_1, v_T_1) = (v_add_ptr79, v_add_ptr80, v_add_ptr47)
            continue loop3
        } else {
            break loop3
        }
    }
    let v_add_ptr84: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    watch_mdct_butterflies(v_init, v_add_ptr84, v_shr)
    watch_mdct_bitreverse(v_init, v_out)
    let v_add_ptr85: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr86 = (v_add_ptr85) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    let v_add_ptr87: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr88 = (v_add_ptr87) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    let v_trig90: Int32 = (v_init) &+ (8)
    let v_value160: Int32 = load(v_trig90, Int32.self)
    v_add_ptr91 = (v_value160) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    (v_T_2, v_oX1_0, v_oX2_0, v_iX89_0) = (v_add_ptr91, v_add_ptr86, v_add_ptr88, v_out)
    loop5: while true {
        v_add_ptr93 = (v_oX1_0) &+ (-16)
        let v_arrayidx94: Int32 = (v_iX89_0)
        let v_value173: Float = load(v_arrayidx94, Float.self)
        let v_arrayidx95: Int32 = (v_T_2) &+ (4)
        let v_value175: Float = load(v_arrayidx95, Float.self)
        let v_mul96: Float = v_value173 * v_value175
        let v_arrayidx97: Int32 = (v_iX89_0) &+ (4)
        let v_value178: Float = load(v_arrayidx97, Float.self)
        let v_arrayidx98: Int32 = (v_T_2)
        let v_value180: Float = load(v_arrayidx98, Float.self)
        let v_mul99: Float = v_value178 * v_value180
        let v_sub100: Float = v_mul96 - v_mul99
        let v_arrayidx101: Int32 = (v_add_ptr93) &+ (12)
        store(v_arrayidx101, Float(v_sub100))
        let v_arrayidx102: Int32 = (v_iX89_0)
        let v_value186: Float = load(v_arrayidx102, Float.self)
        let v_arrayidx103: Int32 = (v_T_2)
        let v_value188: Float = load(v_arrayidx103, Float.self)
        let v_mul104: Float = v_value186 * v_value188
        let v_arrayidx105: Int32 = (v_iX89_0) &+ (4)
        let v_value191: Float = load(v_arrayidx105, Float.self)
        let v_arrayidx106: Int32 = (v_T_2) &+ (4)
        let v_value193: Float = load(v_arrayidx106, Float.self)
        let v_mul107: Float = v_value191 * v_value193
        let v_add108: Float = v_mul104 + v_mul107
        let v_fneg109: Float = -(v_add108)
        let v_arrayidx110: Int32 = (v_oX2_0)
        store(v_arrayidx110, Float(v_fneg109))
        let v_arrayidx111: Int32 = (v_iX89_0) &+ (8)
        let v_value200: Float = load(v_arrayidx111, Float.self)
        let v_arrayidx112: Int32 = (v_T_2) &+ (12)
        let v_value202: Float = load(v_arrayidx112, Float.self)
        let v_mul113: Float = v_value200 * v_value202
        let v_arrayidx114: Int32 = (v_iX89_0) &+ (12)
        let v_value205: Float = load(v_arrayidx114, Float.self)
        let v_arrayidx115: Int32 = (v_T_2) &+ (8)
        let v_value207: Float = load(v_arrayidx115, Float.self)
        let v_mul116: Float = v_value205 * v_value207
        let v_sub117: Float = v_mul113 - v_mul116
        let v_arrayidx118: Int32 = (v_add_ptr93) &+ (8)
        store(v_arrayidx118, Float(v_sub117))
        let v_arrayidx119: Int32 = (v_iX89_0) &+ (8)
        let v_value213: Float = load(v_arrayidx119, Float.self)
        let v_arrayidx120: Int32 = (v_T_2) &+ (8)
        let v_value215: Float = load(v_arrayidx120, Float.self)
        let v_mul121: Float = v_value213 * v_value215
        let v_arrayidx122: Int32 = (v_iX89_0) &+ (12)
        let v_value218: Float = load(v_arrayidx122, Float.self)
        let v_arrayidx123: Int32 = (v_T_2) &+ (12)
        let v_value220: Float = load(v_arrayidx123, Float.self)
        let v_mul124: Float = v_value218 * v_value220
        let v_add125: Float = v_mul121 + v_mul124
        let v_fneg126: Float = -(v_add125)
        let v_arrayidx127: Int32 = (v_oX2_0) &+ (4)
        store(v_arrayidx127, Float(v_fneg126))
        let v_arrayidx128: Int32 = (v_iX89_0) &+ (16)
        let v_value227: Float = load(v_arrayidx128, Float.self)
        let v_arrayidx129: Int32 = (v_T_2) &+ (20)
        let v_value229: Float = load(v_arrayidx129, Float.self)
        let v_mul130: Float = v_value227 * v_value229
        let v_arrayidx131: Int32 = (v_iX89_0) &+ (20)
        let v_value232: Float = load(v_arrayidx131, Float.self)
        let v_arrayidx132: Int32 = (v_T_2) &+ (16)
        let v_value234: Float = load(v_arrayidx132, Float.self)
        let v_mul133: Float = v_value232 * v_value234
        let v_sub134: Float = v_mul130 - v_mul133
        let v_arrayidx135: Int32 = (v_add_ptr93) &+ (4)
        store(v_arrayidx135, Float(v_sub134))
        let v_arrayidx136: Int32 = (v_iX89_0) &+ (16)
        let v_value240: Float = load(v_arrayidx136, Float.self)
        let v_arrayidx137: Int32 = (v_T_2) &+ (16)
        let v_value242: Float = load(v_arrayidx137, Float.self)
        let v_mul138: Float = v_value240 * v_value242
        let v_arrayidx139: Int32 = (v_iX89_0) &+ (20)
        let v_value245: Float = load(v_arrayidx139, Float.self)
        let v_arrayidx140: Int32 = (v_T_2) &+ (20)
        let v_value247: Float = load(v_arrayidx140, Float.self)
        let v_mul141: Float = v_value245 * v_value247
        let v_add142: Float = v_mul138 + v_mul141
        let v_fneg143: Float = -(v_add142)
        let v_arrayidx144: Int32 = (v_oX2_0) &+ (8)
        store(v_arrayidx144, Float(v_fneg143))
        let v_arrayidx145: Int32 = (v_iX89_0) &+ (24)
        let v_value254: Float = load(v_arrayidx145, Float.self)
        let v_arrayidx146: Int32 = (v_T_2) &+ (28)
        let v_value256: Float = load(v_arrayidx146, Float.self)
        let v_mul147: Float = v_value254 * v_value256
        let v_arrayidx148: Int32 = (v_iX89_0) &+ (28)
        let v_value259: Float = load(v_arrayidx148, Float.self)
        let v_arrayidx149: Int32 = (v_T_2) &+ (24)
        let v_value261: Float = load(v_arrayidx149, Float.self)
        let v_mul150: Float = v_value259 * v_value261
        let v_sub151: Float = v_mul147 - v_mul150
        let v_arrayidx152: Int32 = (v_add_ptr93)
        store(v_arrayidx152, Float(v_sub151))
        let v_arrayidx153: Int32 = (v_iX89_0) &+ (24)
        let v_value267: Float = load(v_arrayidx153, Float.self)
        let v_arrayidx154: Int32 = (v_T_2) &+ (24)
        let v_value269: Float = load(v_arrayidx154, Float.self)
        let v_mul155: Float = v_value267 * v_value269
        let v_arrayidx156: Int32 = (v_iX89_0) &+ (28)
        let v_value272: Float = load(v_arrayidx156, Float.self)
        let v_arrayidx157: Int32 = (v_T_2) &+ (28)
        let v_value274: Float = load(v_arrayidx157, Float.self)
        let v_mul158: Float = v_value272 * v_value274
        let v_add159: Float = v_mul155 + v_mul158
        let v_fneg160: Float = -(v_add159)
        let v_arrayidx161: Int32 = (v_oX2_0) &+ (12)
        store(v_arrayidx161, Float(v_fneg160))
        v_add_ptr162 = (v_oX2_0) &+ (16)
        v_add_ptr163 = (v_iX89_0) &+ (32)
        v_add_ptr164 = (v_T_2) &+ (32)
        let v_cmp166: Bool = UInt32(bitPattern: v_add_ptr163) < UInt32(bitPattern: v_add_ptr93)
        if v_cmp166 {
            (v_T_2, v_oX1_0, v_oX2_0, v_iX89_0) = (v_add_ptr164, v_add_ptr93, v_add_ptr162, v_add_ptr163)
            continue loop5
        } else {
            break loop5
        }
    }
    let v_add_ptr168: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr169 = (v_add_ptr168) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    v_add_ptr170 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    (v_oX1_1, v_oX2_1, v_iX89_1) = (v_add_ptr170, v_add_ptr170, v_add_ptr169)
    loop7: while true {
        v_add_ptr172 = (v_oX1_1) &+ (-16)
        v_add_ptr173 = (v_iX89_1) &+ (-16)
        let v_arrayidx174: Int32 = (v_add_ptr173) &+ (12)
        let v_value295: Float = load(v_arrayidx174, Float.self)
        let v_arrayidx175: Int32 = (v_add_ptr172) &+ (12)
        store(v_arrayidx175, Float(v_value295))
        let v_fneg176: Float = -(v_value295)
        let v_arrayidx177: Int32 = (v_oX2_1)
        store(v_arrayidx177, Float(v_fneg176))
        let v_arrayidx178: Int32 = (v_add_ptr173) &+ (8)
        let v_value302: Float = load(v_arrayidx178, Float.self)
        let v_arrayidx179: Int32 = (v_add_ptr172) &+ (8)
        store(v_arrayidx179, Float(v_value302))
        let v_fneg180: Float = -(v_value302)
        let v_arrayidx181: Int32 = (v_oX2_1) &+ (4)
        store(v_arrayidx181, Float(v_fneg180))
        let v_arrayidx182: Int32 = (v_add_ptr173) &+ (4)
        let v_value309: Float = load(v_arrayidx182, Float.self)
        let v_arrayidx183: Int32 = (v_add_ptr172) &+ (4)
        store(v_arrayidx183, Float(v_value309))
        let v_fneg184: Float = -(v_value309)
        let v_arrayidx185: Int32 = (v_oX2_1) &+ (8)
        store(v_arrayidx185, Float(v_fneg184))
        let v_arrayidx186: Int32 = (v_add_ptr173)
        let v_value316: Float = load(v_arrayidx186, Float.self)
        let v_arrayidx187: Int32 = (v_add_ptr172)
        store(v_arrayidx187, Float(v_value316))
        let v_fneg188: Float = -(v_value316)
        let v_arrayidx189: Int32 = (v_oX2_1) &+ (12)
        store(v_arrayidx189, Float(v_fneg188))
        v_add_ptr190 = (v_oX2_1) &+ (16)
        let v_cmp192: Bool = UInt32(bitPattern: v_add_ptr190) < UInt32(bitPattern: v_add_ptr173)
        if v_cmp192 {
            (v_oX1_1, v_oX2_1, v_iX89_1) = (v_add_ptr172, v_add_ptr190, v_add_ptr173)
            continue loop7
        } else {
            break loop7
        }
    }
    let v_add_ptr194: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr195 = (v_add_ptr194) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    let v_add_ptr196: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr197 = (v_add_ptr196) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    v_add_ptr198 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    (v_oX1_2, v_iX89_2) = (v_add_ptr197, v_add_ptr195)
    loop9: while true {
        v_add_ptr200 = (v_oX1_2) &+ (-16)
        let v_arrayidx201: Int32 = (v_iX89_2) &+ (12)
        let v_value337: Float = load(v_arrayidx201, Float.self)
        let v_arrayidx202: Int32 = (v_add_ptr200)
        store(v_arrayidx202, Float(v_value337))
        let v_arrayidx203: Int32 = (v_iX89_2) &+ (8)
        let v_value341: Float = load(v_arrayidx203, Float.self)
        let v_arrayidx204: Int32 = (v_add_ptr200) &+ (4)
        store(v_arrayidx204, Float(v_value341))
        let v_arrayidx205: Int32 = (v_iX89_2) &+ (4)
        let v_value345: Float = load(v_arrayidx205, Float.self)
        let v_arrayidx206: Int32 = (v_add_ptr200) &+ (8)
        store(v_arrayidx206, Float(v_value345))
        let v_arrayidx207: Int32 = (v_iX89_2)
        let v_value349: Float = load(v_arrayidx207, Float.self)
        let v_arrayidx208: Int32 = (v_add_ptr200) &+ (12)
        store(v_arrayidx208, Float(v_value349))
        v_add_ptr209 = (v_iX89_2) &+ (16)
        let v_cmp211: Bool = UInt32(bitPattern: v_add_ptr200) > UInt32(bitPattern: v_add_ptr198)
        if v_cmp211 {
            (v_oX1_2, v_iX89_2) = (v_add_ptr200, v_add_ptr209)
            continue loop9
        } else {
            break loop9
        }
    }
    return
}

func watch_mdct_bitreverse(_ v_init: Int32, _ v_x: Int32) -> Void {
    var v_T_0: Int32 = 0
    var v_add_ptr: Int32 = 0
    var v_add_ptr19: Int32 = 0
    var v_add_ptr2: Int32 = 0
    var v_add_ptr72: Int32 = 0
    var v_add_ptr73: Int32 = 0
    var v_add_ptr74: Int32 = 0
    var v_bit_0: Int32 = 0
    var v_value5: Int32 = 0
    var v_w0_0: Int32 = 0
    var v_w1_0: Int32 = 0
    let v_n1: Int32 = (v_init)
    let v_value3: Int32 = load(v_n1, Int32.self)
    let v_bitrev: Int32 = (v_init) &+ (12)
    v_value5 = load(v_bitrev, Int32.self)
    let v_shr: Int32 = v_value3 >> 1
    v_add_ptr = (v_x) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    let v_trig: Int32 = (v_init) &+ (8)
    let v_value9: Int32 = load(v_trig, Int32.self)
    v_add_ptr2 = (v_value9) &+ (Int32(truncatingIfNeeded: v_value3) &* 4)
    (v_T_0, v_w1_0, v_w0_0, v_bit_0) = (v_add_ptr2, v_add_ptr, v_x, v_value5)
    loop1: while true {
        let v_arrayidx: Int32 = (v_bit_0)
        let v_value23: Int32 = load(v_arrayidx, Int32.self)
        let v_add_ptr3: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_value23) &* 4)
        let v_arrayidx4: Int32 = (v_bit_0) &+ (4)
        let v_value26: Int32 = load(v_arrayidx4, Int32.self)
        let v_add_ptr5: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_value26) &* 4)
        let v_arrayidx6: Int32 = (v_add_ptr3) &+ (4)
        let v_value29: Float = load(v_arrayidx6, Float.self)
        let v_arrayidx7: Int32 = (v_add_ptr5) &+ (4)
        let v_value31: Float = load(v_arrayidx7, Float.self)
        let v_sub: Float = v_value29 - v_value31
        let v_arrayidx8: Int32 = (v_add_ptr3)
        let v_value34: Float = load(v_arrayidx8, Float.self)
        let v_arrayidx9: Int32 = (v_add_ptr5)
        let v_value36: Float = load(v_arrayidx9, Float.self)
        let v_add: Float = v_value34 + v_value36
        let v_arrayidx10: Int32 = (v_T_0)
        let v_value39: Float = load(v_arrayidx10, Float.self)
        let v_mul: Float = v_add * v_value39
        let v_arrayidx11: Int32 = (v_T_0) &+ (4)
        let v_value42: Float = load(v_arrayidx11, Float.self)
        let v_mul12: Float = v_sub * v_value42
        let v_add13: Float = v_mul + v_mul12
        let v_arrayidx14: Int32 = (v_T_0) &+ (4)
        let v_value46: Float = load(v_arrayidx14, Float.self)
        let v_mul15: Float = v_add * v_value46
        let v_arrayidx16: Int32 = (v_T_0)
        let v_value49: Float = load(v_arrayidx16, Float.self)
        let v_mul17: Float = v_sub * v_value49
        let v_sub18: Float = v_mul15 - v_mul17
        v_add_ptr19 = (v_w1_0) &+ (-16)
        let v_arrayidx20: Int32 = (v_add_ptr3) &+ (4)
        let v_value53: Float = load(v_arrayidx20, Float.self)
        let v_arrayidx21: Int32 = (v_add_ptr5) &+ (4)
        let v_value55: Float = load(v_arrayidx21, Float.self)
        let v_add22: Float = v_value53 + v_value55
        let v_mul23: Float = v_add22 * Float(bitPattern: 1056964608)
        let v_arrayidx24: Int32 = (v_add_ptr3)
        let v_value59: Float = load(v_arrayidx24, Float.self)
        let v_arrayidx25: Int32 = (v_add_ptr5)
        let v_value61: Float = load(v_arrayidx25, Float.self)
        let v_sub26: Float = v_value59 - v_value61
        let v_mul27: Float = v_sub26 * Float(bitPattern: 1056964608)
        let v_add28: Float = v_mul23 + v_add13
        let v_arrayidx29: Int32 = (v_w0_0)
        store(v_arrayidx29, Float(v_add28))
        let v_sub30: Float = v_mul23 - v_add13
        let v_arrayidx31: Int32 = (v_add_ptr19) &+ (8)
        store(v_arrayidx31, Float(v_sub30))
        let v_add32: Float = v_mul27 + v_sub18
        let v_arrayidx33: Int32 = (v_w0_0) &+ (4)
        store(v_arrayidx33, Float(v_add32))
        let v_sub34: Float = v_sub18 - v_mul27
        let v_arrayidx35: Int32 = (v_add_ptr19) &+ (12)
        store(v_arrayidx35, Float(v_sub34))
        let v_arrayidx36: Int32 = (v_bit_0) &+ (8)
        let v_value77: Int32 = load(v_arrayidx36, Int32.self)
        let v_add_ptr37: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_value77) &* 4)
        let v_arrayidx38: Int32 = (v_bit_0) &+ (12)
        let v_value80: Int32 = load(v_arrayidx38, Int32.self)
        let v_add_ptr39: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_value80) &* 4)
        let v_arrayidx40: Int32 = (v_add_ptr37) &+ (4)
        let v_value83: Float = load(v_arrayidx40, Float.self)
        let v_arrayidx41: Int32 = (v_add_ptr39) &+ (4)
        let v_value85: Float = load(v_arrayidx41, Float.self)
        let v_sub42: Float = v_value83 - v_value85
        let v_arrayidx43: Int32 = (v_add_ptr37)
        let v_value88: Float = load(v_arrayidx43, Float.self)
        let v_arrayidx44: Int32 = (v_add_ptr39)
        let v_value90: Float = load(v_arrayidx44, Float.self)
        let v_add45: Float = v_value88 + v_value90
        let v_arrayidx46: Int32 = (v_T_0) &+ (8)
        let v_value93: Float = load(v_arrayidx46, Float.self)
        let v_mul47: Float = v_add45 * v_value93
        let v_arrayidx48: Int32 = (v_T_0) &+ (12)
        let v_value96: Float = load(v_arrayidx48, Float.self)
        let v_mul49: Float = v_sub42 * v_value96
        let v_add50: Float = v_mul47 + v_mul49
        let v_arrayidx51: Int32 = (v_T_0) &+ (12)
        let v_value100: Float = load(v_arrayidx51, Float.self)
        let v_mul52: Float = v_add45 * v_value100
        let v_arrayidx53: Int32 = (v_T_0) &+ (8)
        let v_value103: Float = load(v_arrayidx53, Float.self)
        let v_mul54: Float = v_sub42 * v_value103
        let v_sub55: Float = v_mul52 - v_mul54
        let v_arrayidx56: Int32 = (v_add_ptr37) &+ (4)
        let v_value107: Float = load(v_arrayidx56, Float.self)
        let v_arrayidx57: Int32 = (v_add_ptr39) &+ (4)
        let v_value109: Float = load(v_arrayidx57, Float.self)
        let v_add58: Float = v_value107 + v_value109
        let v_mul59: Float = v_add58 * Float(bitPattern: 1056964608)
        let v_arrayidx60: Int32 = (v_add_ptr37)
        let v_value113: Float = load(v_arrayidx60, Float.self)
        let v_arrayidx61: Int32 = (v_add_ptr39)
        let v_value115: Float = load(v_arrayidx61, Float.self)
        let v_sub62: Float = v_value113 - v_value115
        let v_mul63: Float = v_sub62 * Float(bitPattern: 1056964608)
        let v_add64: Float = v_mul59 + v_add50
        let v_arrayidx65: Int32 = (v_w0_0) &+ (8)
        store(v_arrayidx65, Float(v_add64))
        let v_sub66: Float = v_mul59 - v_add50
        let v_arrayidx67: Int32 = (v_add_ptr19)
        store(v_arrayidx67, Float(v_sub66))
        let v_add68: Float = v_mul63 + v_sub55
        let v_arrayidx69: Int32 = (v_w0_0) &+ (12)
        store(v_arrayidx69, Float(v_add68))
        let v_sub70: Float = v_sub55 - v_mul63
        let v_arrayidx71: Int32 = (v_add_ptr19) &+ (4)
        store(v_arrayidx71, Float(v_sub70))
        v_add_ptr72 = (v_T_0) &+ (16)
        v_add_ptr73 = (v_bit_0) &+ (16)
        v_add_ptr74 = (v_w0_0) &+ (16)
        let v_cmp: Bool = UInt32(bitPattern: v_add_ptr74) < UInt32(bitPattern: v_add_ptr19)
        if v_cmp {
            (v_T_0, v_w1_0, v_w0_0, v_bit_0) = (v_add_ptr72, v_add_ptr19, v_add_ptr74, v_add_ptr73)
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_mdct_butterflies(_ v_init: Int32, _ v_x: Int32, _ v_points: Int32) -> Void {
    var v_add: Int32 = 0
    var v_dec: Int32 = 0
    var v_dec1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc9: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_stages_0: Int32 = 0
    var v_value4: Int32 = 0
    let v_trig: Int32 = (v_init) &+ (8)
    v_value4 = load(v_trig, Int32.self)
    let v_log2n: Int32 = (v_init) &+ (4)
    let v_value6: Int32 = load(v_log2n, Int32.self)
    let v_sub: Int32 = v_value6 &- 5
    v_dec = v_sub &+ -1
    let v_cmp: Bool = v_dec > 0
    if v_cmp {
        watch_mdct_butterfly_first(v_value4, v_x, v_points)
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
                    let v_add_ptr: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_mul) &* 4)
                    let v_shr6: Int32 = v_points >> v_i_0
                    let v_shl7: Int32 = 4 << v_i_0
                    watch_mdct_butterfly_generic(v_value4, v_add_ptr, v_shr6, v_shl7)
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
            let v_add_ptr14: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            watch_mdct_butterfly_32(v_add_ptr14)
            v_add = v_j_1 &+ 32
            v_j_1 = v_add
            continue loop7
        } else {
            break loop7
        }
    }
    return
}

func watch_mdct_butterfly_16(_ v_x: Int32) -> Void {
    let v_arrayidx: Int32 = (v_x) &+ (4)
    let v_value2: Float = load(v_arrayidx, Float.self)
    let v_arrayidx1: Int32 = (v_x) &+ (36)
    let v_value4: Float = load(v_arrayidx1, Float.self)
    let v_sub: Float = v_value2 - v_value4
    let v_arrayidx2: Int32 = (v_x)
    let v_value7: Float = load(v_arrayidx2, Float.self)
    let v_arrayidx3: Int32 = (v_x) &+ (32)
    let v_value9: Float = load(v_arrayidx3, Float.self)
    let v_sub4: Float = v_value7 - v_value9
    let v_arrayidx5: Int32 = (v_x)
    let v_value12: Float = load(v_arrayidx5, Float.self)
    let v_arrayidx6: Int32 = (v_x) &+ (32)
    let v_value14: Float = load(v_arrayidx6, Float.self)
    let v_add: Float = v_value14 + v_value12
    store(v_arrayidx6, Float(v_add))
    let v_arrayidx7: Int32 = (v_x) &+ (4)
    let v_value18: Float = load(v_arrayidx7, Float.self)
    let v_arrayidx8: Int32 = (v_x) &+ (36)
    let v_value20: Float = load(v_arrayidx8, Float.self)
    let v_add9: Float = v_value20 + v_value18
    store(v_arrayidx8, Float(v_add9))
    let v_add10: Float = v_sub + v_sub4
    let v_mul: Float = v_add10 * Float(bitPattern: 1060439283)
    let v_arrayidx11: Int32 = (v_x)
    store(v_arrayidx11, Float(v_mul))
    let v_sub12: Float = v_sub - v_sub4
    let v_mul13: Float = v_sub12 * Float(bitPattern: 1060439283)
    let v_arrayidx14: Int32 = (v_x) &+ (4)
    store(v_arrayidx14, Float(v_mul13))
    let v_arrayidx15: Int32 = (v_x) &+ (12)
    let v_value32: Float = load(v_arrayidx15, Float.self)
    let v_arrayidx16: Int32 = (v_x) &+ (44)
    let v_value34: Float = load(v_arrayidx16, Float.self)
    let v_sub17: Float = v_value32 - v_value34
    let v_arrayidx18: Int32 = (v_x) &+ (40)
    let v_value37: Float = load(v_arrayidx18, Float.self)
    let v_arrayidx19: Int32 = (v_x) &+ (8)
    let v_value39: Float = load(v_arrayidx19, Float.self)
    let v_sub20: Float = v_value37 - v_value39
    let v_arrayidx21: Int32 = (v_x) &+ (8)
    let v_value42: Float = load(v_arrayidx21, Float.self)
    let v_arrayidx22: Int32 = (v_x) &+ (40)
    let v_value44: Float = load(v_arrayidx22, Float.self)
    let v_add23: Float = v_value44 + v_value42
    store(v_arrayidx22, Float(v_add23))
    let v_arrayidx24: Int32 = (v_x) &+ (12)
    let v_value48: Float = load(v_arrayidx24, Float.self)
    let v_arrayidx25: Int32 = (v_x) &+ (44)
    let v_value50: Float = load(v_arrayidx25, Float.self)
    let v_add26: Float = v_value50 + v_value48
    store(v_arrayidx25, Float(v_add26))
    let v_arrayidx27: Int32 = (v_x) &+ (8)
    store(v_arrayidx27, Float(v_sub17))
    let v_arrayidx28: Int32 = (v_x) &+ (12)
    store(v_arrayidx28, Float(v_sub20))
    let v_arrayidx29: Int32 = (v_x) &+ (48)
    let v_value58: Float = load(v_arrayidx29, Float.self)
    let v_arrayidx30: Int32 = (v_x) &+ (16)
    let v_value60: Float = load(v_arrayidx30, Float.self)
    let v_sub31: Float = v_value58 - v_value60
    let v_arrayidx32: Int32 = (v_x) &+ (52)
    let v_value63: Float = load(v_arrayidx32, Float.self)
    let v_arrayidx33: Int32 = (v_x) &+ (20)
    let v_value65: Float = load(v_arrayidx33, Float.self)
    let v_sub34: Float = v_value63 - v_value65
    let v_arrayidx35: Int32 = (v_x) &+ (16)
    let v_value68: Float = load(v_arrayidx35, Float.self)
    let v_arrayidx36: Int32 = (v_x) &+ (48)
    let v_value70: Float = load(v_arrayidx36, Float.self)
    let v_add37: Float = v_value70 + v_value68
    store(v_arrayidx36, Float(v_add37))
    let v_arrayidx38: Int32 = (v_x) &+ (20)
    let v_value74: Float = load(v_arrayidx38, Float.self)
    let v_arrayidx39: Int32 = (v_x) &+ (52)
    let v_value76: Float = load(v_arrayidx39, Float.self)
    let v_add40: Float = v_value76 + v_value74
    store(v_arrayidx39, Float(v_add40))
    let v_sub41: Float = v_sub31 - v_sub34
    let v_mul42: Float = v_sub41 * Float(bitPattern: 1060439283)
    let v_arrayidx43: Int32 = (v_x) &+ (16)
    store(v_arrayidx43, Float(v_mul42))
    let v_add44: Float = v_sub31 + v_sub34
    let v_mul45: Float = v_add44 * Float(bitPattern: 1060439283)
    let v_arrayidx46: Int32 = (v_x) &+ (20)
    store(v_arrayidx46, Float(v_mul45))
    let v_arrayidx47: Int32 = (v_x) &+ (56)
    let v_value88: Float = load(v_arrayidx47, Float.self)
    let v_arrayidx48: Int32 = (v_x) &+ (24)
    let v_value90: Float = load(v_arrayidx48, Float.self)
    let v_sub49: Float = v_value88 - v_value90
    let v_arrayidx50: Int32 = (v_x) &+ (60)
    let v_value93: Float = load(v_arrayidx50, Float.self)
    let v_arrayidx51: Int32 = (v_x) &+ (28)
    let v_value95: Float = load(v_arrayidx51, Float.self)
    let v_sub52: Float = v_value93 - v_value95
    let v_arrayidx53: Int32 = (v_x) &+ (24)
    let v_value98: Float = load(v_arrayidx53, Float.self)
    let v_arrayidx54: Int32 = (v_x) &+ (56)
    let v_value100: Float = load(v_arrayidx54, Float.self)
    let v_add55: Float = v_value100 + v_value98
    store(v_arrayidx54, Float(v_add55))
    let v_arrayidx56: Int32 = (v_x) &+ (28)
    let v_value104: Float = load(v_arrayidx56, Float.self)
    let v_arrayidx57: Int32 = (v_x) &+ (60)
    let v_value106: Float = load(v_arrayidx57, Float.self)
    let v_add58: Float = v_value106 + v_value104
    store(v_arrayidx57, Float(v_add58))
    let v_arrayidx59: Int32 = (v_x) &+ (24)
    store(v_arrayidx59, Float(v_sub49))
    let v_arrayidx60: Int32 = (v_x) &+ (28)
    store(v_arrayidx60, Float(v_sub52))
    watch_mdct_butterfly_8(v_x)
    let v_add_ptr: Int32 = (v_x) &+ (32)
    watch_mdct_butterfly_8(v_add_ptr)
    return
}

func watch_mdct_butterfly_32(_ v_x: Int32) -> Void {
    let v_arrayidx: Int32 = (v_x) &+ (120)
    let v_value2: Float = load(v_arrayidx, Float.self)
    let v_arrayidx1: Int32 = (v_x) &+ (56)
    let v_value4: Float = load(v_arrayidx1, Float.self)
    let v_sub: Float = v_value2 - v_value4
    let v_arrayidx2: Int32 = (v_x) &+ (124)
    let v_value7: Float = load(v_arrayidx2, Float.self)
    let v_arrayidx3: Int32 = (v_x) &+ (60)
    let v_value9: Float = load(v_arrayidx3, Float.self)
    let v_sub4: Float = v_value7 - v_value9
    let v_arrayidx5: Int32 = (v_x) &+ (56)
    let v_value12: Float = load(v_arrayidx5, Float.self)
    let v_arrayidx6: Int32 = (v_x) &+ (120)
    let v_value14: Float = load(v_arrayidx6, Float.self)
    let v_add: Float = v_value14 + v_value12
    store(v_arrayidx6, Float(v_add))
    let v_arrayidx7: Int32 = (v_x) &+ (60)
    let v_value18: Float = load(v_arrayidx7, Float.self)
    let v_arrayidx8: Int32 = (v_x) &+ (124)
    let v_value20: Float = load(v_arrayidx8, Float.self)
    let v_add9: Float = v_value20 + v_value18
    store(v_arrayidx8, Float(v_add9))
    let v_arrayidx10: Int32 = (v_x) &+ (56)
    store(v_arrayidx10, Float(v_sub))
    let v_arrayidx11: Int32 = (v_x) &+ (60)
    store(v_arrayidx11, Float(v_sub4))
    let v_arrayidx12: Int32 = (v_x) &+ (112)
    let v_value28: Float = load(v_arrayidx12, Float.self)
    let v_arrayidx13: Int32 = (v_x) &+ (48)
    let v_value30: Float = load(v_arrayidx13, Float.self)
    let v_sub14: Float = v_value28 - v_value30
    let v_arrayidx15: Int32 = (v_x) &+ (116)
    let v_value33: Float = load(v_arrayidx15, Float.self)
    let v_arrayidx16: Int32 = (v_x) &+ (52)
    let v_value35: Float = load(v_arrayidx16, Float.self)
    let v_sub17: Float = v_value33 - v_value35
    let v_arrayidx18: Int32 = (v_x) &+ (48)
    let v_value38: Float = load(v_arrayidx18, Float.self)
    let v_arrayidx19: Int32 = (v_x) &+ (112)
    let v_value40: Float = load(v_arrayidx19, Float.self)
    let v_add20: Float = v_value40 + v_value38
    store(v_arrayidx19, Float(v_add20))
    let v_arrayidx21: Int32 = (v_x) &+ (52)
    let v_value44: Float = load(v_arrayidx21, Float.self)
    let v_arrayidx22: Int32 = (v_x) &+ (116)
    let v_value46: Float = load(v_arrayidx22, Float.self)
    let v_add23: Float = v_value46 + v_value44
    store(v_arrayidx22, Float(v_add23))
    let v_mul: Float = v_sub14 * Float(bitPattern: 1064076126)
    let v_mul24: Float = v_sub17 * Float(bitPattern: 1053028117)
    let v_sub25: Float = v_mul - v_mul24
    let v_arrayidx26: Int32 = (v_x) &+ (48)
    store(v_arrayidx26, Float(v_sub25))
    let v_mul27: Float = v_sub14 * Float(bitPattern: 1053028117)
    let v_mul28: Float = v_sub17 * Float(bitPattern: 1064076126)
    let v_add29: Float = v_mul27 + v_mul28
    let v_arrayidx30: Int32 = (v_x) &+ (52)
    store(v_arrayidx30, Float(v_add29))
    let v_arrayidx31: Int32 = (v_x) &+ (104)
    let v_value60: Float = load(v_arrayidx31, Float.self)
    let v_arrayidx32: Int32 = (v_x) &+ (40)
    let v_value62: Float = load(v_arrayidx32, Float.self)
    let v_sub33: Float = v_value60 - v_value62
    let v_arrayidx34: Int32 = (v_x) &+ (108)
    let v_value65: Float = load(v_arrayidx34, Float.self)
    let v_arrayidx35: Int32 = (v_x) &+ (44)
    let v_value67: Float = load(v_arrayidx35, Float.self)
    let v_sub36: Float = v_value65 - v_value67
    let v_arrayidx37: Int32 = (v_x) &+ (40)
    let v_value70: Float = load(v_arrayidx37, Float.self)
    let v_arrayidx38: Int32 = (v_x) &+ (104)
    let v_value72: Float = load(v_arrayidx38, Float.self)
    let v_add39: Float = v_value72 + v_value70
    store(v_arrayidx38, Float(v_add39))
    let v_arrayidx40: Int32 = (v_x) &+ (44)
    let v_value76: Float = load(v_arrayidx40, Float.self)
    let v_arrayidx41: Int32 = (v_x) &+ (108)
    let v_value78: Float = load(v_arrayidx41, Float.self)
    let v_add42: Float = v_value78 + v_value76
    store(v_arrayidx41, Float(v_add42))
    let v_sub43: Float = v_sub33 - v_sub36
    let v_mul44: Float = v_sub43 * Float(bitPattern: 1060439283)
    let v_arrayidx45: Int32 = (v_x) &+ (40)
    store(v_arrayidx45, Float(v_mul44))
    let v_add46: Float = v_sub33 + v_sub36
    let v_mul47: Float = v_add46 * Float(bitPattern: 1060439283)
    let v_arrayidx48: Int32 = (v_x) &+ (44)
    store(v_arrayidx48, Float(v_mul47))
    let v_arrayidx49: Int32 = (v_x) &+ (96)
    let v_value90: Float = load(v_arrayidx49, Float.self)
    let v_arrayidx50: Int32 = (v_x) &+ (32)
    let v_value92: Float = load(v_arrayidx50, Float.self)
    let v_sub51: Float = v_value90 - v_value92
    let v_arrayidx52: Int32 = (v_x) &+ (100)
    let v_value95: Float = load(v_arrayidx52, Float.self)
    let v_arrayidx53: Int32 = (v_x) &+ (36)
    let v_value97: Float = load(v_arrayidx53, Float.self)
    let v_sub54: Float = v_value95 - v_value97
    let v_arrayidx55: Int32 = (v_x) &+ (32)
    let v_value100: Float = load(v_arrayidx55, Float.self)
    let v_arrayidx56: Int32 = (v_x) &+ (96)
    let v_value102: Float = load(v_arrayidx56, Float.self)
    let v_add57: Float = v_value102 + v_value100
    store(v_arrayidx56, Float(v_add57))
    let v_arrayidx58: Int32 = (v_x) &+ (36)
    let v_value106: Float = load(v_arrayidx58, Float.self)
    let v_arrayidx59: Int32 = (v_x) &+ (100)
    let v_value108: Float = load(v_arrayidx59, Float.self)
    let v_add60: Float = v_value108 + v_value106
    store(v_arrayidx59, Float(v_add60))
    let v_mul61: Float = v_sub51 * Float(bitPattern: 1053028117)
    let v_mul62: Float = v_sub54 * Float(bitPattern: 1064076126)
    let v_sub63: Float = v_mul61 - v_mul62
    let v_arrayidx64: Int32 = (v_x) &+ (32)
    store(v_arrayidx64, Float(v_sub63))
    let v_mul65: Float = v_sub54 * Float(bitPattern: 1053028117)
    let v_mul66: Float = v_sub51 * Float(bitPattern: 1064076126)
    let v_add67: Float = v_mul65 + v_mul66
    let v_arrayidx68: Int32 = (v_x) &+ (36)
    store(v_arrayidx68, Float(v_add67))
    let v_arrayidx69: Int32 = (v_x) &+ (88)
    let v_value122: Float = load(v_arrayidx69, Float.self)
    let v_arrayidx70: Int32 = (v_x) &+ (24)
    let v_value124: Float = load(v_arrayidx70, Float.self)
    let v_sub71: Float = v_value122 - v_value124
    let v_arrayidx72: Int32 = (v_x) &+ (28)
    let v_value127: Float = load(v_arrayidx72, Float.self)
    let v_arrayidx73: Int32 = (v_x) &+ (92)
    let v_value129: Float = load(v_arrayidx73, Float.self)
    let v_sub74: Float = v_value127 - v_value129
    let v_arrayidx75: Int32 = (v_x) &+ (24)
    let v_value132: Float = load(v_arrayidx75, Float.self)
    let v_arrayidx76: Int32 = (v_x) &+ (88)
    let v_value134: Float = load(v_arrayidx76, Float.self)
    let v_add77: Float = v_value134 + v_value132
    store(v_arrayidx76, Float(v_add77))
    let v_arrayidx78: Int32 = (v_x) &+ (28)
    let v_value138: Float = load(v_arrayidx78, Float.self)
    let v_arrayidx79: Int32 = (v_x) &+ (92)
    let v_value140: Float = load(v_arrayidx79, Float.self)
    let v_add80: Float = v_value140 + v_value138
    store(v_arrayidx79, Float(v_add80))
    let v_arrayidx81: Int32 = (v_x) &+ (24)
    store(v_arrayidx81, Float(v_sub74))
    let v_arrayidx82: Int32 = (v_x) &+ (28)
    store(v_arrayidx82, Float(v_sub71))
    let v_arrayidx83: Int32 = (v_x) &+ (16)
    let v_value148: Float = load(v_arrayidx83, Float.self)
    let v_arrayidx84: Int32 = (v_x) &+ (80)
    let v_value150: Float = load(v_arrayidx84, Float.self)
    let v_sub85: Float = v_value148 - v_value150
    let v_arrayidx86: Int32 = (v_x) &+ (20)
    let v_value153: Float = load(v_arrayidx86, Float.self)
    let v_arrayidx87: Int32 = (v_x) &+ (84)
    let v_value155: Float = load(v_arrayidx87, Float.self)
    let v_sub88: Float = v_value153 - v_value155
    let v_arrayidx89: Int32 = (v_x) &+ (16)
    let v_value158: Float = load(v_arrayidx89, Float.self)
    let v_arrayidx90: Int32 = (v_x) &+ (80)
    let v_value160: Float = load(v_arrayidx90, Float.self)
    let v_add91: Float = v_value160 + v_value158
    store(v_arrayidx90, Float(v_add91))
    let v_arrayidx92: Int32 = (v_x) &+ (20)
    let v_value164: Float = load(v_arrayidx92, Float.self)
    let v_arrayidx93: Int32 = (v_x) &+ (84)
    let v_value166: Float = load(v_arrayidx93, Float.self)
    let v_add94: Float = v_value166 + v_value164
    store(v_arrayidx93, Float(v_add94))
    let v_mul95: Float = v_sub88 * Float(bitPattern: 1064076126)
    let v_mul96: Float = v_sub85 * Float(bitPattern: 1053028117)
    let v_add97: Float = v_mul95 + v_mul96
    let v_arrayidx98: Int32 = (v_x) &+ (16)
    store(v_arrayidx98, Float(v_add97))
    let v_mul99: Float = v_sub88 * Float(bitPattern: 1053028117)
    let v_mul100: Float = v_sub85 * Float(bitPattern: 1064076126)
    let v_sub101: Float = v_mul99 - v_mul100
    let v_arrayidx102: Int32 = (v_x) &+ (20)
    store(v_arrayidx102, Float(v_sub101))
    let v_arrayidx103: Int32 = (v_x) &+ (8)
    let v_value180: Float = load(v_arrayidx103, Float.self)
    let v_arrayidx104: Int32 = (v_x) &+ (72)
    let v_value182: Float = load(v_arrayidx104, Float.self)
    let v_sub105: Float = v_value180 - v_value182
    let v_arrayidx106: Int32 = (v_x) &+ (12)
    let v_value185: Float = load(v_arrayidx106, Float.self)
    let v_arrayidx107: Int32 = (v_x) &+ (76)
    let v_value187: Float = load(v_arrayidx107, Float.self)
    let v_sub108: Float = v_value185 - v_value187
    let v_arrayidx109: Int32 = (v_x) &+ (8)
    let v_value190: Float = load(v_arrayidx109, Float.self)
    let v_arrayidx110: Int32 = (v_x) &+ (72)
    let v_value192: Float = load(v_arrayidx110, Float.self)
    let v_add111: Float = v_value192 + v_value190
    store(v_arrayidx110, Float(v_add111))
    let v_arrayidx112: Int32 = (v_x) &+ (12)
    let v_value196: Float = load(v_arrayidx112, Float.self)
    let v_arrayidx113: Int32 = (v_x) &+ (76)
    let v_value198: Float = load(v_arrayidx113, Float.self)
    let v_add114: Float = v_value198 + v_value196
    store(v_arrayidx113, Float(v_add114))
    let v_add115: Float = v_sub108 + v_sub105
    let v_mul116: Float = v_add115 * Float(bitPattern: 1060439283)
    let v_arrayidx117: Int32 = (v_x) &+ (8)
    store(v_arrayidx117, Float(v_mul116))
    let v_sub118: Float = v_sub108 - v_sub105
    let v_mul119: Float = v_sub118 * Float(bitPattern: 1060439283)
    let v_arrayidx120: Int32 = (v_x) &+ (12)
    store(v_arrayidx120, Float(v_mul119))
    let v_arrayidx121: Int32 = (v_x)
    let v_value210: Float = load(v_arrayidx121, Float.self)
    let v_arrayidx122: Int32 = (v_x) &+ (64)
    let v_value212: Float = load(v_arrayidx122, Float.self)
    let v_sub123: Float = v_value210 - v_value212
    let v_arrayidx124: Int32 = (v_x) &+ (4)
    let v_value215: Float = load(v_arrayidx124, Float.self)
    let v_arrayidx125: Int32 = (v_x) &+ (68)
    let v_value217: Float = load(v_arrayidx125, Float.self)
    let v_sub126: Float = v_value215 - v_value217
    let v_arrayidx127: Int32 = (v_x)
    let v_value220: Float = load(v_arrayidx127, Float.self)
    let v_arrayidx128: Int32 = (v_x) &+ (64)
    let v_value222: Float = load(v_arrayidx128, Float.self)
    let v_add129: Float = v_value222 + v_value220
    store(v_arrayidx128, Float(v_add129))
    let v_arrayidx130: Int32 = (v_x) &+ (4)
    let v_value226: Float = load(v_arrayidx130, Float.self)
    let v_arrayidx131: Int32 = (v_x) &+ (68)
    let v_value228: Float = load(v_arrayidx131, Float.self)
    let v_add132: Float = v_value228 + v_value226
    store(v_arrayidx131, Float(v_add132))
    let v_mul133: Float = v_sub126 * Float(bitPattern: 1053028117)
    let v_mul134: Float = v_sub123 * Float(bitPattern: 1064076126)
    let v_add135: Float = v_mul133 + v_mul134
    let v_arrayidx136: Int32 = (v_x)
    store(v_arrayidx136, Float(v_add135))
    let v_mul137: Float = v_sub126 * Float(bitPattern: 1064076126)
    let v_mul138: Float = v_sub123 * Float(bitPattern: 1053028117)
    let v_sub139: Float = v_mul137 - v_mul138
    let v_arrayidx140: Int32 = (v_x) &+ (4)
    store(v_arrayidx140, Float(v_sub139))
    watch_mdct_butterfly_16(v_x)
    let v_add_ptr: Int32 = (v_x) &+ (64)
    watch_mdct_butterfly_16(v_add_ptr)
    return
}

func watch_mdct_butterfly_8(_ v_x: Int32) -> Void {
    let v_arrayidx: Int32 = (v_x) &+ (24)
    let v_value2: Float = load(v_arrayidx, Float.self)
    let v_arrayidx1: Int32 = (v_x) &+ (8)
    let v_value4: Float = load(v_arrayidx1, Float.self)
    let v_add: Float = v_value2 + v_value4
    let v_arrayidx2: Int32 = (v_x) &+ (24)
    let v_value7: Float = load(v_arrayidx2, Float.self)
    let v_arrayidx3: Int32 = (v_x) &+ (8)
    let v_value9: Float = load(v_arrayidx3, Float.self)
    let v_sub: Float = v_value7 - v_value9
    let v_arrayidx4: Int32 = (v_x) &+ (16)
    let v_value12: Float = load(v_arrayidx4, Float.self)
    let v_arrayidx5: Int32 = (v_x)
    let v_value14: Float = load(v_arrayidx5, Float.self)
    let v_add6: Float = v_value12 + v_value14
    let v_arrayidx7: Int32 = (v_x) &+ (16)
    let v_value17: Float = load(v_arrayidx7, Float.self)
    let v_arrayidx8: Int32 = (v_x)
    let v_value19: Float = load(v_arrayidx8, Float.self)
    let v_sub9: Float = v_value17 - v_value19
    let v_add10: Float = v_add + v_add6
    let v_arrayidx11: Int32 = (v_x) &+ (24)
    store(v_arrayidx11, Float(v_add10))
    let v_sub12: Float = v_add - v_add6
    let v_arrayidx13: Int32 = (v_x) &+ (16)
    store(v_arrayidx13, Float(v_sub12))
    let v_arrayidx14: Int32 = (v_x) &+ (20)
    let v_value28: Float = load(v_arrayidx14, Float.self)
    let v_arrayidx15: Int32 = (v_x) &+ (4)
    let v_value30: Float = load(v_arrayidx15, Float.self)
    let v_sub16: Float = v_value28 - v_value30
    let v_arrayidx17: Int32 = (v_x) &+ (28)
    let v_value33: Float = load(v_arrayidx17, Float.self)
    let v_arrayidx18: Int32 = (v_x) &+ (12)
    let v_value35: Float = load(v_arrayidx18, Float.self)
    let v_sub19: Float = v_value33 - v_value35
    let v_add20: Float = v_sub + v_sub16
    let v_arrayidx21: Int32 = (v_x)
    store(v_arrayidx21, Float(v_add20))
    let v_sub22: Float = v_sub - v_sub16
    let v_arrayidx23: Int32 = (v_x) &+ (8)
    store(v_arrayidx23, Float(v_sub22))
    let v_arrayidx24: Int32 = (v_x) &+ (20)
    let v_value44: Float = load(v_arrayidx24, Float.self)
    let v_arrayidx25: Int32 = (v_x) &+ (4)
    let v_value46: Float = load(v_arrayidx25, Float.self)
    let v_add26: Float = v_value44 + v_value46
    let v_arrayidx27: Int32 = (v_x) &+ (28)
    let v_value49: Float = load(v_arrayidx27, Float.self)
    let v_arrayidx28: Int32 = (v_x) &+ (12)
    let v_value51: Float = load(v_arrayidx28, Float.self)
    let v_add29: Float = v_value49 + v_value51
    let v_add30: Float = v_sub19 + v_sub9
    let v_arrayidx31: Int32 = (v_x) &+ (12)
    store(v_arrayidx31, Float(v_add30))
    let v_sub32: Float = v_sub19 - v_sub9
    let v_arrayidx33: Int32 = (v_x) &+ (4)
    store(v_arrayidx33, Float(v_sub32))
    let v_add34: Float = v_add29 + v_add26
    let v_arrayidx35: Int32 = (v_x) &+ (28)
    store(v_arrayidx35, Float(v_add34))
    let v_sub36: Float = v_add29 - v_add26
    let v_arrayidx37: Int32 = (v_x) &+ (20)
    store(v_arrayidx37, Float(v_sub36))
    return
}

func watch_mdct_butterfly_first(_ v_T: Int32, _ v_x: Int32, _ v_points: Int32) -> Void {
    var v_T_addr_0: Int32 = 0
    var v_add_ptr1: Int32 = 0
    var v_add_ptr3: Int32 = 0
    var v_add_ptr96: Int32 = 0
    var v_add_ptr97: Int32 = 0
    var v_add_ptr98: Int32 = 0
    var v_x1_0: Int32 = 0
    var v_x2_0: Int32 = 0
    let v_add_ptr: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_points) &* 4)
    v_add_ptr1 = (v_add_ptr) &+ (-32)
    let v_shr: Int32 = v_points >> 1
    let v_add_ptr2: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr3 = (v_add_ptr2) &+ (-32)
    (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr3, v_add_ptr1, v_T)
    loop1: while true {
        let v_arrayidx: Int32 = (v_x1_0) &+ (24)
        let v_value18: Float = load(v_arrayidx, Float.self)
        let v_arrayidx4: Int32 = (v_x2_0) &+ (24)
        let v_value20: Float = load(v_arrayidx4, Float.self)
        let v_sub: Float = v_value18 - v_value20
        let v_arrayidx5: Int32 = (v_x1_0) &+ (28)
        let v_value23: Float = load(v_arrayidx5, Float.self)
        let v_arrayidx6: Int32 = (v_x2_0) &+ (28)
        let v_value25: Float = load(v_arrayidx6, Float.self)
        let v_sub7: Float = v_value23 - v_value25
        let v_arrayidx8: Int32 = (v_x2_0) &+ (24)
        let v_value28: Float = load(v_arrayidx8, Float.self)
        let v_arrayidx9: Int32 = (v_x1_0) &+ (24)
        let v_value30: Float = load(v_arrayidx9, Float.self)
        let v_add: Float = v_value30 + v_value28
        store(v_arrayidx9, Float(v_add))
        let v_arrayidx10: Int32 = (v_x2_0) &+ (28)
        let v_value34: Float = load(v_arrayidx10, Float.self)
        let v_arrayidx11: Int32 = (v_x1_0) &+ (28)
        let v_value36: Float = load(v_arrayidx11, Float.self)
        let v_add12: Float = v_value36 + v_value34
        store(v_arrayidx11, Float(v_add12))
        let v_arrayidx13: Int32 = (v_T_addr_0) &+ (4)
        let v_value40: Float = load(v_arrayidx13, Float.self)
        let v_mul: Float = v_sub7 * v_value40
        let v_arrayidx14: Int32 = (v_T_addr_0)
        let v_value43: Float = load(v_arrayidx14, Float.self)
        let v_mul15: Float = v_sub * v_value43
        let v_add16: Float = v_mul + v_mul15
        let v_arrayidx17: Int32 = (v_x2_0) &+ (24)
        store(v_arrayidx17, Float(v_add16))
        let v_arrayidx18: Int32 = (v_T_addr_0)
        let v_value49: Float = load(v_arrayidx18, Float.self)
        let v_mul19: Float = v_sub7 * v_value49
        let v_arrayidx20: Int32 = (v_T_addr_0) &+ (4)
        let v_value52: Float = load(v_arrayidx20, Float.self)
        let v_mul21: Float = v_sub * v_value52
        let v_sub22: Float = v_mul19 - v_mul21
        let v_arrayidx23: Int32 = (v_x2_0) &+ (28)
        store(v_arrayidx23, Float(v_sub22))
        let v_arrayidx24: Int32 = (v_x1_0) &+ (16)
        let v_value58: Float = load(v_arrayidx24, Float.self)
        let v_arrayidx25: Int32 = (v_x2_0) &+ (16)
        let v_value60: Float = load(v_arrayidx25, Float.self)
        let v_sub26: Float = v_value58 - v_value60
        let v_arrayidx27: Int32 = (v_x1_0) &+ (20)
        let v_value63: Float = load(v_arrayidx27, Float.self)
        let v_arrayidx28: Int32 = (v_x2_0) &+ (20)
        let v_value65: Float = load(v_arrayidx28, Float.self)
        let v_sub29: Float = v_value63 - v_value65
        let v_arrayidx30: Int32 = (v_x2_0) &+ (16)
        let v_value68: Float = load(v_arrayidx30, Float.self)
        let v_arrayidx31: Int32 = (v_x1_0) &+ (16)
        let v_value70: Float = load(v_arrayidx31, Float.self)
        let v_add32: Float = v_value70 + v_value68
        store(v_arrayidx31, Float(v_add32))
        let v_arrayidx33: Int32 = (v_x2_0) &+ (20)
        let v_value74: Float = load(v_arrayidx33, Float.self)
        let v_arrayidx34: Int32 = (v_x1_0) &+ (20)
        let v_value76: Float = load(v_arrayidx34, Float.self)
        let v_add35: Float = v_value76 + v_value74
        store(v_arrayidx34, Float(v_add35))
        let v_arrayidx36: Int32 = (v_T_addr_0) &+ (20)
        let v_value80: Float = load(v_arrayidx36, Float.self)
        let v_mul37: Float = v_sub29 * v_value80
        let v_arrayidx38: Int32 = (v_T_addr_0) &+ (16)
        let v_value83: Float = load(v_arrayidx38, Float.self)
        let v_mul39: Float = v_sub26 * v_value83
        let v_add40: Float = v_mul37 + v_mul39
        let v_arrayidx41: Int32 = (v_x2_0) &+ (16)
        store(v_arrayidx41, Float(v_add40))
        let v_arrayidx42: Int32 = (v_T_addr_0) &+ (16)
        let v_value89: Float = load(v_arrayidx42, Float.self)
        let v_mul43: Float = v_sub29 * v_value89
        let v_arrayidx44: Int32 = (v_T_addr_0) &+ (20)
        let v_value92: Float = load(v_arrayidx44, Float.self)
        let v_mul45: Float = v_sub26 * v_value92
        let v_sub46: Float = v_mul43 - v_mul45
        let v_arrayidx47: Int32 = (v_x2_0) &+ (20)
        store(v_arrayidx47, Float(v_sub46))
        let v_arrayidx48: Int32 = (v_x1_0) &+ (8)
        let v_value98: Float = load(v_arrayidx48, Float.self)
        let v_arrayidx49: Int32 = (v_x2_0) &+ (8)
        let v_value100: Float = load(v_arrayidx49, Float.self)
        let v_sub50: Float = v_value98 - v_value100
        let v_arrayidx51: Int32 = (v_x1_0) &+ (12)
        let v_value103: Float = load(v_arrayidx51, Float.self)
        let v_arrayidx52: Int32 = (v_x2_0) &+ (12)
        let v_value105: Float = load(v_arrayidx52, Float.self)
        let v_sub53: Float = v_value103 - v_value105
        let v_arrayidx54: Int32 = (v_x2_0) &+ (8)
        let v_value108: Float = load(v_arrayidx54, Float.self)
        let v_arrayidx55: Int32 = (v_x1_0) &+ (8)
        let v_value110: Float = load(v_arrayidx55, Float.self)
        let v_add56: Float = v_value110 + v_value108
        store(v_arrayidx55, Float(v_add56))
        let v_arrayidx57: Int32 = (v_x2_0) &+ (12)
        let v_value114: Float = load(v_arrayidx57, Float.self)
        let v_arrayidx58: Int32 = (v_x1_0) &+ (12)
        let v_value116: Float = load(v_arrayidx58, Float.self)
        let v_add59: Float = v_value116 + v_value114
        store(v_arrayidx58, Float(v_add59))
        let v_arrayidx60: Int32 = (v_T_addr_0) &+ (36)
        let v_value120: Float = load(v_arrayidx60, Float.self)
        let v_mul61: Float = v_sub53 * v_value120
        let v_arrayidx62: Int32 = (v_T_addr_0) &+ (32)
        let v_value123: Float = load(v_arrayidx62, Float.self)
        let v_mul63: Float = v_sub50 * v_value123
        let v_add64: Float = v_mul61 + v_mul63
        let v_arrayidx65: Int32 = (v_x2_0) &+ (8)
        store(v_arrayidx65, Float(v_add64))
        let v_arrayidx66: Int32 = (v_T_addr_0) &+ (32)
        let v_value129: Float = load(v_arrayidx66, Float.self)
        let v_mul67: Float = v_sub53 * v_value129
        let v_arrayidx68: Int32 = (v_T_addr_0) &+ (36)
        let v_value132: Float = load(v_arrayidx68, Float.self)
        let v_mul69: Float = v_sub50 * v_value132
        let v_sub70: Float = v_mul67 - v_mul69
        let v_arrayidx71: Int32 = (v_x2_0) &+ (12)
        store(v_arrayidx71, Float(v_sub70))
        let v_arrayidx72: Int32 = (v_x1_0)
        let v_value138: Float = load(v_arrayidx72, Float.self)
        let v_arrayidx73: Int32 = (v_x2_0)
        let v_value140: Float = load(v_arrayidx73, Float.self)
        let v_sub74: Float = v_value138 - v_value140
        let v_arrayidx75: Int32 = (v_x1_0) &+ (4)
        let v_value143: Float = load(v_arrayidx75, Float.self)
        let v_arrayidx76: Int32 = (v_x2_0) &+ (4)
        let v_value145: Float = load(v_arrayidx76, Float.self)
        let v_sub77: Float = v_value143 - v_value145
        let v_arrayidx78: Int32 = (v_x2_0)
        let v_value148: Float = load(v_arrayidx78, Float.self)
        let v_arrayidx79: Int32 = (v_x1_0)
        let v_value150: Float = load(v_arrayidx79, Float.self)
        let v_add80: Float = v_value150 + v_value148
        store(v_arrayidx79, Float(v_add80))
        let v_arrayidx81: Int32 = (v_x2_0) &+ (4)
        let v_value154: Float = load(v_arrayidx81, Float.self)
        let v_arrayidx82: Int32 = (v_x1_0) &+ (4)
        let v_value156: Float = load(v_arrayidx82, Float.self)
        let v_add83: Float = v_value156 + v_value154
        store(v_arrayidx82, Float(v_add83))
        let v_arrayidx84: Int32 = (v_T_addr_0) &+ (52)
        let v_value160: Float = load(v_arrayidx84, Float.self)
        let v_mul85: Float = v_sub77 * v_value160
        let v_arrayidx86: Int32 = (v_T_addr_0) &+ (48)
        let v_value163: Float = load(v_arrayidx86, Float.self)
        let v_mul87: Float = v_sub74 * v_value163
        let v_add88: Float = v_mul85 + v_mul87
        let v_arrayidx89: Int32 = (v_x2_0)
        store(v_arrayidx89, Float(v_add88))
        let v_arrayidx90: Int32 = (v_T_addr_0) &+ (48)
        let v_value169: Float = load(v_arrayidx90, Float.self)
        let v_mul91: Float = v_sub77 * v_value169
        let v_arrayidx92: Int32 = (v_T_addr_0) &+ (52)
        let v_value172: Float = load(v_arrayidx92, Float.self)
        let v_mul93: Float = v_sub74 * v_value172
        let v_sub94: Float = v_mul91 - v_mul93
        let v_arrayidx95: Int32 = (v_x2_0) &+ (4)
        store(v_arrayidx95, Float(v_sub94))
        v_add_ptr96 = (v_x1_0) &+ (-32)
        v_add_ptr97 = (v_x2_0) &+ (-32)
        v_add_ptr98 = (v_T_addr_0) &+ (64)
        let v_cmp: Bool = UInt32(bitPattern: v_add_ptr97) >= UInt32(bitPattern: v_x)
        if v_cmp {
            (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr97, v_add_ptr96, v_add_ptr98)
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_mdct_butterfly_generic(_ v_T: Int32, _ v_x: Int32, _ v_points: Int32, _ v_trigint: Int32) -> Void {
    var v_T_addr_0: Int32 = 0
    var v_add_ptr1: Int32 = 0
    var v_add_ptr100: Int32 = 0
    var v_add_ptr101: Int32 = 0
    var v_add_ptr3: Int32 = 0
    var v_add_ptr99: Int32 = 0
    var v_x1_0: Int32 = 0
    var v_x2_0: Int32 = 0
    let v_add_ptr: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_points) &* 4)
    v_add_ptr1 = (v_add_ptr) &+ (-32)
    let v_shr: Int32 = v_points >> 1
    let v_add_ptr2: Int32 = (v_x) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr3 = (v_add_ptr2) &+ (-32)
    (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr3, v_add_ptr1, v_T)
    loop1: while true {
        let v_arrayidx: Int32 = (v_x1_0) &+ (24)
        let v_value19: Float = load(v_arrayidx, Float.self)
        let v_arrayidx4: Int32 = (v_x2_0) &+ (24)
        let v_value21: Float = load(v_arrayidx4, Float.self)
        let v_sub: Float = v_value19 - v_value21
        let v_arrayidx5: Int32 = (v_x1_0) &+ (28)
        let v_value24: Float = load(v_arrayidx5, Float.self)
        let v_arrayidx6: Int32 = (v_x2_0) &+ (28)
        let v_value26: Float = load(v_arrayidx6, Float.self)
        let v_sub7: Float = v_value24 - v_value26
        let v_arrayidx8: Int32 = (v_x2_0) &+ (24)
        let v_value29: Float = load(v_arrayidx8, Float.self)
        let v_arrayidx9: Int32 = (v_x1_0) &+ (24)
        let v_value31: Float = load(v_arrayidx9, Float.self)
        let v_add: Float = v_value31 + v_value29
        store(v_arrayidx9, Float(v_add))
        let v_arrayidx10: Int32 = (v_x2_0) &+ (28)
        let v_value35: Float = load(v_arrayidx10, Float.self)
        let v_arrayidx11: Int32 = (v_x1_0) &+ (28)
        let v_value37: Float = load(v_arrayidx11, Float.self)
        let v_add12: Float = v_value37 + v_value35
        store(v_arrayidx11, Float(v_add12))
        let v_arrayidx13: Int32 = (v_T_addr_0) &+ (4)
        let v_value41: Float = load(v_arrayidx13, Float.self)
        let v_mul: Float = v_sub7 * v_value41
        let v_arrayidx14: Int32 = (v_T_addr_0)
        let v_value44: Float = load(v_arrayidx14, Float.self)
        let v_mul15: Float = v_sub * v_value44
        let v_add16: Float = v_mul + v_mul15
        let v_arrayidx17: Int32 = (v_x2_0) &+ (24)
        store(v_arrayidx17, Float(v_add16))
        let v_arrayidx18: Int32 = (v_T_addr_0)
        let v_value50: Float = load(v_arrayidx18, Float.self)
        let v_mul19: Float = v_sub7 * v_value50
        let v_arrayidx20: Int32 = (v_T_addr_0) &+ (4)
        let v_value53: Float = load(v_arrayidx20, Float.self)
        let v_mul21: Float = v_sub * v_value53
        let v_sub22: Float = v_mul19 - v_mul21
        let v_arrayidx23: Int32 = (v_x2_0) &+ (28)
        store(v_arrayidx23, Float(v_sub22))
        let v_add_ptr24: Int32 = (v_T_addr_0) &+ (Int32(truncatingIfNeeded: v_trigint) &* 4)
        let v_arrayidx25: Int32 = (v_x1_0) &+ (16)
        let v_value60: Float = load(v_arrayidx25, Float.self)
        let v_arrayidx26: Int32 = (v_x2_0) &+ (16)
        let v_value62: Float = load(v_arrayidx26, Float.self)
        let v_sub27: Float = v_value60 - v_value62
        let v_arrayidx28: Int32 = (v_x1_0) &+ (20)
        let v_value65: Float = load(v_arrayidx28, Float.self)
        let v_arrayidx29: Int32 = (v_x2_0) &+ (20)
        let v_value67: Float = load(v_arrayidx29, Float.self)
        let v_sub30: Float = v_value65 - v_value67
        let v_arrayidx31: Int32 = (v_x2_0) &+ (16)
        let v_value70: Float = load(v_arrayidx31, Float.self)
        let v_arrayidx32: Int32 = (v_x1_0) &+ (16)
        let v_value72: Float = load(v_arrayidx32, Float.self)
        let v_add33: Float = v_value72 + v_value70
        store(v_arrayidx32, Float(v_add33))
        let v_arrayidx34: Int32 = (v_x2_0) &+ (20)
        let v_value76: Float = load(v_arrayidx34, Float.self)
        let v_arrayidx35: Int32 = (v_x1_0) &+ (20)
        let v_value78: Float = load(v_arrayidx35, Float.self)
        let v_add36: Float = v_value78 + v_value76
        store(v_arrayidx35, Float(v_add36))
        let v_arrayidx37: Int32 = (v_add_ptr24) &+ (4)
        let v_value82: Float = load(v_arrayidx37, Float.self)
        let v_mul38: Float = v_sub30 * v_value82
        let v_arrayidx39: Int32 = (v_add_ptr24)
        let v_value85: Float = load(v_arrayidx39, Float.self)
        let v_mul40: Float = v_sub27 * v_value85
        let v_add41: Float = v_mul38 + v_mul40
        let v_arrayidx42: Int32 = (v_x2_0) &+ (16)
        store(v_arrayidx42, Float(v_add41))
        let v_arrayidx43: Int32 = (v_add_ptr24)
        let v_value91: Float = load(v_arrayidx43, Float.self)
        let v_mul44: Float = v_sub30 * v_value91
        let v_arrayidx45: Int32 = (v_add_ptr24) &+ (4)
        let v_value94: Float = load(v_arrayidx45, Float.self)
        let v_mul46: Float = v_sub27 * v_value94
        let v_sub47: Float = v_mul44 - v_mul46
        let v_arrayidx48: Int32 = (v_x2_0) &+ (20)
        store(v_arrayidx48, Float(v_sub47))
        let v_add_ptr49: Int32 = (v_add_ptr24) &+ (Int32(truncatingIfNeeded: v_trigint) &* 4)
        let v_arrayidx50: Int32 = (v_x1_0) &+ (8)
        let v_value101: Float = load(v_arrayidx50, Float.self)
        let v_arrayidx51: Int32 = (v_x2_0) &+ (8)
        let v_value103: Float = load(v_arrayidx51, Float.self)
        let v_sub52: Float = v_value101 - v_value103
        let v_arrayidx53: Int32 = (v_x1_0) &+ (12)
        let v_value106: Float = load(v_arrayidx53, Float.self)
        let v_arrayidx54: Int32 = (v_x2_0) &+ (12)
        let v_value108: Float = load(v_arrayidx54, Float.self)
        let v_sub55: Float = v_value106 - v_value108
        let v_arrayidx56: Int32 = (v_x2_0) &+ (8)
        let v_value111: Float = load(v_arrayidx56, Float.self)
        let v_arrayidx57: Int32 = (v_x1_0) &+ (8)
        let v_value113: Float = load(v_arrayidx57, Float.self)
        let v_add58: Float = v_value113 + v_value111
        store(v_arrayidx57, Float(v_add58))
        let v_arrayidx59: Int32 = (v_x2_0) &+ (12)
        let v_value117: Float = load(v_arrayidx59, Float.self)
        let v_arrayidx60: Int32 = (v_x1_0) &+ (12)
        let v_value119: Float = load(v_arrayidx60, Float.self)
        let v_add61: Float = v_value119 + v_value117
        store(v_arrayidx60, Float(v_add61))
        let v_arrayidx62: Int32 = (v_add_ptr49) &+ (4)
        let v_value123: Float = load(v_arrayidx62, Float.self)
        let v_mul63: Float = v_sub55 * v_value123
        let v_arrayidx64: Int32 = (v_add_ptr49)
        let v_value126: Float = load(v_arrayidx64, Float.self)
        let v_mul65: Float = v_sub52 * v_value126
        let v_add66: Float = v_mul63 + v_mul65
        let v_arrayidx67: Int32 = (v_x2_0) &+ (8)
        store(v_arrayidx67, Float(v_add66))
        let v_arrayidx68: Int32 = (v_add_ptr49)
        let v_value132: Float = load(v_arrayidx68, Float.self)
        let v_mul69: Float = v_sub55 * v_value132
        let v_arrayidx70: Int32 = (v_add_ptr49) &+ (4)
        let v_value135: Float = load(v_arrayidx70, Float.self)
        let v_mul71: Float = v_sub52 * v_value135
        let v_sub72: Float = v_mul69 - v_mul71
        let v_arrayidx73: Int32 = (v_x2_0) &+ (12)
        store(v_arrayidx73, Float(v_sub72))
        let v_add_ptr74: Int32 = (v_add_ptr49) &+ (Int32(truncatingIfNeeded: v_trigint) &* 4)
        let v_arrayidx75: Int32 = (v_x1_0)
        let v_value142: Float = load(v_arrayidx75, Float.self)
        let v_arrayidx76: Int32 = (v_x2_0)
        let v_value144: Float = load(v_arrayidx76, Float.self)
        let v_sub77: Float = v_value142 - v_value144
        let v_arrayidx78: Int32 = (v_x1_0) &+ (4)
        let v_value147: Float = load(v_arrayidx78, Float.self)
        let v_arrayidx79: Int32 = (v_x2_0) &+ (4)
        let v_value149: Float = load(v_arrayidx79, Float.self)
        let v_sub80: Float = v_value147 - v_value149
        let v_arrayidx81: Int32 = (v_x2_0)
        let v_value152: Float = load(v_arrayidx81, Float.self)
        let v_arrayidx82: Int32 = (v_x1_0)
        let v_value154: Float = load(v_arrayidx82, Float.self)
        let v_add83: Float = v_value154 + v_value152
        store(v_arrayidx82, Float(v_add83))
        let v_arrayidx84: Int32 = (v_x2_0) &+ (4)
        let v_value158: Float = load(v_arrayidx84, Float.self)
        let v_arrayidx85: Int32 = (v_x1_0) &+ (4)
        let v_value160: Float = load(v_arrayidx85, Float.self)
        let v_add86: Float = v_value160 + v_value158
        store(v_arrayidx85, Float(v_add86))
        let v_arrayidx87: Int32 = (v_add_ptr74) &+ (4)
        let v_value164: Float = load(v_arrayidx87, Float.self)
        let v_mul88: Float = v_sub80 * v_value164
        let v_arrayidx89: Int32 = (v_add_ptr74)
        let v_value167: Float = load(v_arrayidx89, Float.self)
        let v_mul90: Float = v_sub77 * v_value167
        let v_add91: Float = v_mul88 + v_mul90
        let v_arrayidx92: Int32 = (v_x2_0)
        store(v_arrayidx92, Float(v_add91))
        let v_arrayidx93: Int32 = (v_add_ptr74)
        let v_value173: Float = load(v_arrayidx93, Float.self)
        let v_mul94: Float = v_sub80 * v_value173
        let v_arrayidx95: Int32 = (v_add_ptr74) &+ (4)
        let v_value176: Float = load(v_arrayidx95, Float.self)
        let v_mul96: Float = v_sub77 * v_value176
        let v_sub97: Float = v_mul94 - v_mul96
        let v_arrayidx98: Int32 = (v_x2_0) &+ (4)
        store(v_arrayidx98, Float(v_sub97))
        v_add_ptr99 = (v_add_ptr74) &+ (Int32(truncatingIfNeeded: v_trigint) &* 4)
        v_add_ptr100 = (v_x1_0) &+ (-32)
        v_add_ptr101 = (v_x2_0) &+ (-32)
        let v_cmp: Bool = UInt32(bitPattern: v_add_ptr101) >= UInt32(bitPattern: v_x)
        if v_cmp {
            (v_x2_0, v_x1_0, v_T_addr_0) = (v_add_ptr101, v_add_ptr100, v_add_ptr99)
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_mdct_clear(_ v_l: Int32) -> Void {
    let v_tobool: Bool = v_l != 0
    if v_tobool {
        let v_trig: Int32 = (v_l) &+ (8)
        let v_value7: Int32 = load(v_trig, Int32.self)
        let v_tobool1: Bool = v_value7 != 0
        if v_tobool1 {
            let v_trig3: Int32 = (v_l) &+ (8)
            let v_value13: Int32 = load(v_trig3, Int32.self)
            watch_free(v_value13)
        } else {
        }
        let v_bitrev: Int32 = (v_l) &+ (12)
        let v_value18: Int32 = load(v_bitrev, Int32.self)
        let v_tobool4: Bool = v_value18 != 0
        if v_tobool4 {
            let v_bitrev6: Int32 = (v_l) &+ (12)
            let v_value24: Int32 = load(v_bitrev6, Int32.self)
            watch_free(v_value24)
        } else {
        }
        watch_llvm_memset_p0_i32(v_l, 0, 20, false)
    } else {
    }
    return
}

func watch_mdct_forward(_ v_init: Int32, _ v_in: Int32, _ v_out: Int32) -> Void {
    var v_T_0: Int32 = 0
    var v_T_1: Int32 = 0
    var v_T_2: Int32 = 0
    var v_T_3: Int32 = 0
    var v_add_ptr: Int32 = 0
    var v_add_ptr114: Int32 = 0
    var v_add_ptr115: Int32 = 0
    var v_add_ptr26: Int32 = 0
    var v_add_ptr28: Int32 = 0
    var v_add_ptr33: Int32 = 0
    var v_add_ptr34: Int32 = 0
    var v_add_ptr5: Int32 = 0
    var v_add_ptr54: Int32 = 0
    var v_add_ptr58: Int32 = 0
    var v_add_ptr6: Int32 = 0
    var v_add_ptr62: Int32 = 0
    var v_add_ptr63: Int32 = 0
    var v_add_ptr7: Int32 = 0
    var v_add_ptr8: Int32 = 0
    var v_add_ptr84: Int32 = 0
    var v_add_ptr9: Int32 = 0
    var v_add_ptr90: Int32 = 0
    var v_add_ptr91: Int32 = 0
    var v_add27: Int32 = 0
    var v_add56: Int32 = 0
    var v_add86: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_incdec_ptr: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr2: Int32 = 0
    var v_shr3: Int32 = 0
    var v_value4: Int32 = 0
    var v_value9: Int32 = 0
    var v_w_0: Int32 = 0
    var v_x0_0: Int32 = 0
    var v_x0_1: Int32 = 0
    var v_x0_2: Int32 = 0
    var v_x0_3: Int32 = 0
    var v_x1_0: Int32 = 0
    var v_x1_1: Int32 = 0
    var v_x1_2: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_n1: Int32 = (v_init)
    v_value4 = load(v_n1, Int32.self)
    v_shr = v_value4 >> 1
    v_shr2 = v_value4 >> 2
    v_shr3 = v_value4 >> 3
    let v_mul: Int32 = v_value4 &* 4
    v_value9 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    v_add_ptr = (v_value9) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    let v_add_ptr4: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr5 = (v_add_ptr4) &+ (Int32(truncatingIfNeeded: v_shr2) &* 4)
    v_add_ptr6 = (v_add_ptr5) &+ (4)
    let v_trig: Int32 = (v_init) &+ (8)
    let v_value15: Int32 = load(v_trig, Int32.self)
    v_add_ptr7 = (v_value15) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    (v_x0_0, v_x1_0, v_T_0, v_i_0) = (v_add_ptr5, v_add_ptr6, v_add_ptr7, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_shr3
        if v_cmp {
            v_add_ptr8 = (v_x0_0) &+ (-16)
            v_add_ptr9 = (v_T_0) &+ (-8)
            let v_arrayidx: Int32 = (v_add_ptr8) &+ (8)
            let v_value33: Float = load(v_arrayidx, Float.self)
            let v_arrayidx10: Int32 = (v_x1_0)
            let v_value35: Float = load(v_arrayidx10, Float.self)
            let v_add: Float = v_value33 + v_value35
            let v_arrayidx11: Int32 = (v_add_ptr8)
            let v_value38: Float = load(v_arrayidx11, Float.self)
            let v_arrayidx12: Int32 = (v_x1_0) &+ (8)
            let v_value40: Float = load(v_arrayidx12, Float.self)
            let v_add13: Float = v_value38 + v_value40
            let v_arrayidx14: Int32 = (v_add_ptr9) &+ (4)
            let v_value43: Float = load(v_arrayidx14, Float.self)
            let v_mul15: Float = v_add13 * v_value43
            let v_arrayidx16: Int32 = (v_add_ptr9)
            let v_value46: Float = load(v_arrayidx16, Float.self)
            let v_mul17: Float = v_add * v_value46
            let v_add18: Float = v_mul15 + v_mul17
            let v_arrayidx19: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx19, Float(v_add18))
            let v_arrayidx20: Int32 = (v_add_ptr9)
            let v_value52: Float = load(v_arrayidx20, Float.self)
            let v_mul21: Float = v_add13 * v_value52
            let v_arrayidx22: Int32 = (v_add_ptr9) &+ (4)
            let v_value55: Float = load(v_arrayidx22, Float.self)
            let v_mul23: Float = v_add * v_value55
            let v_sub: Float = v_mul21 - v_mul23
            let v_add24: Int32 = v_i_0 &+ 1
            let v_arrayidx25: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_add24) &* 4)
            store(v_arrayidx25, Float(v_sub))
            v_add_ptr26 = (v_x1_0) &+ (16)
            v_add27 = v_i_0 &+ 2
            (v_x0_0, v_x1_0, v_T_0, v_i_0) = (v_add_ptr8, v_add_ptr26, v_add_ptr9, v_add27)
            continue loop1
        } else {
            break loop1
        }
    }
    v_add_ptr28 = (v_in) &+ (4)
    (v_x0_1, v_x1_1, v_T_1, v_i_1) = (v_x0_0, v_add_ptr28, v_T_0, v_i_0)
    loop4: while true {
        let v_sub30: Int32 = v_shr &- v_shr3
        let v_cmp31: Bool = v_i_1 < v_sub30
        if v_cmp31 {
            v_add_ptr33 = (v_T_1) &+ (-8)
            v_add_ptr34 = (v_x0_1) &+ (-16)
            let v_arrayidx35: Int32 = (v_add_ptr34) &+ (8)
            let v_value79: Float = load(v_arrayidx35, Float.self)
            let v_arrayidx36: Int32 = (v_x1_1)
            let v_value81: Float = load(v_arrayidx36, Float.self)
            let v_sub37: Float = v_value79 - v_value81
            let v_arrayidx38: Int32 = (v_add_ptr34)
            let v_value84: Float = load(v_arrayidx38, Float.self)
            let v_arrayidx39: Int32 = (v_x1_1) &+ (8)
            let v_value86: Float = load(v_arrayidx39, Float.self)
            let v_sub40: Float = v_value84 - v_value86
            let v_arrayidx41: Int32 = (v_add_ptr33) &+ (4)
            let v_value89: Float = load(v_arrayidx41, Float.self)
            let v_mul42: Float = v_sub40 * v_value89
            let v_arrayidx43: Int32 = (v_add_ptr33)
            let v_value92: Float = load(v_arrayidx43, Float.self)
            let v_mul44: Float = v_sub37 * v_value92
            let v_add45: Float = v_mul42 + v_mul44
            let v_arrayidx46: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx46, Float(v_add45))
            let v_arrayidx47: Int32 = (v_add_ptr33)
            let v_value98: Float = load(v_arrayidx47, Float.self)
            let v_mul48: Float = v_sub40 * v_value98
            let v_arrayidx49: Int32 = (v_add_ptr33) &+ (4)
            let v_value101: Float = load(v_arrayidx49, Float.self)
            let v_mul50: Float = v_sub37 * v_value101
            let v_sub51: Float = v_mul48 - v_mul50
            let v_add52: Int32 = v_i_1 &+ 1
            let v_arrayidx53: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_add52) &* 4)
            store(v_arrayidx53, Float(v_sub51))
            v_add_ptr54 = (v_x1_1) &+ (16)
            v_add56 = v_i_1 &+ 2
            (v_x0_1, v_x1_1, v_T_1, v_i_1) = (v_add_ptr34, v_add_ptr54, v_add_ptr33, v_add56)
            continue loop4
        } else {
            break loop4
        }
    }
    v_add_ptr58 = (v_in) &+ (Int32(truncatingIfNeeded: v_value4) &* 4)
    (v_x0_2, v_x1_2, v_T_2, v_i_2) = (v_add_ptr58, v_x1_1, v_T_1, v_i_1)
    loop7: while true {
        let v_cmp60: Bool = v_i_2 < v_shr
        if v_cmp60 {
            v_add_ptr62 = (v_T_2) &+ (-8)
            v_add_ptr63 = (v_x0_2) &+ (-16)
            let v_arrayidx64: Int32 = (v_add_ptr63) &+ (8)
            let v_value124: Float = load(v_arrayidx64, Float.self)
            let v_fneg: Float = -(v_value124)
            let v_arrayidx65: Int32 = (v_x1_2)
            let v_value127: Float = load(v_arrayidx65, Float.self)
            let v_sub66: Float = v_fneg - v_value127
            let v_arrayidx67: Int32 = (v_add_ptr63)
            let v_value130: Float = load(v_arrayidx67, Float.self)
            let v_fneg68: Float = -(v_value130)
            let v_arrayidx69: Int32 = (v_x1_2) &+ (8)
            let v_value133: Float = load(v_arrayidx69, Float.self)
            let v_sub70: Float = v_fneg68 - v_value133
            let v_arrayidx71: Int32 = (v_add_ptr62) &+ (4)
            let v_value136: Float = load(v_arrayidx71, Float.self)
            let v_mul72: Float = v_sub70 * v_value136
            let v_arrayidx73: Int32 = (v_add_ptr62)
            let v_value139: Float = load(v_arrayidx73, Float.self)
            let v_mul74: Float = v_sub66 * v_value139
            let v_add75: Float = v_mul72 + v_mul74
            let v_arrayidx76: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx76, Float(v_add75))
            let v_arrayidx77: Int32 = (v_add_ptr62)
            let v_value145: Float = load(v_arrayidx77, Float.self)
            let v_mul78: Float = v_sub70 * v_value145
            let v_arrayidx79: Int32 = (v_add_ptr62) &+ (4)
            let v_value148: Float = load(v_arrayidx79, Float.self)
            let v_mul80: Float = v_sub66 * v_value148
            let v_sub81: Float = v_mul78 - v_mul80
            let v_add82: Int32 = v_i_2 &+ 1
            let v_arrayidx83: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_add82) &* 4)
            store(v_arrayidx83, Float(v_sub81))
            v_add_ptr84 = (v_x1_2) &+ (16)
            v_add86 = v_i_2 &+ 2
            (v_x0_2, v_x1_2, v_T_2, v_i_2) = (v_add_ptr63, v_add_ptr84, v_add_ptr62, v_add86)
            continue loop7
        } else {
            break loop7
        }
    }
    let v_add_ptr88: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    watch_mdct_butterflies(v_init, v_add_ptr88, v_shr)
    watch_mdct_bitreverse(v_init, v_value9)
    let v_trig89: Int32 = (v_init) &+ (8)
    let v_value161: Int32 = load(v_trig89, Int32.self)
    v_add_ptr90 = (v_value161) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    v_add_ptr91 = (v_out) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
    (v_w_0, v_x0_3, v_T_3, v_i_3) = (v_value9, v_add_ptr91, v_add_ptr90, 0)
    loop10: while true {
        let v_cmp93: Bool = v_i_3 < v_shr2
        if v_cmp93 {
            v_incdec_ptr = (v_x0_3) &+ (-4)
            let v_arrayidx95: Int32 = (v_w_0)
            let v_value179: Float = load(v_arrayidx95, Float.self)
            let v_arrayidx96: Int32 = (v_T_3)
            let v_value181: Float = load(v_arrayidx96, Float.self)
            let v_mul97: Float = v_value179 * v_value181
            let v_arrayidx98: Int32 = (v_w_0) &+ (4)
            let v_value184: Float = load(v_arrayidx98, Float.self)
            let v_arrayidx99: Int32 = (v_T_3) &+ (4)
            let v_value186: Float = load(v_arrayidx99, Float.self)
            let v_mul100: Float = v_value184 * v_value186
            let v_add101: Float = v_mul97 + v_mul100
            let v_scale: Int32 = (v_init) &+ (16)
            let v_value190: Float = load(v_scale, Float.self)
            let v_mul102: Float = v_add101 * v_value190
            let v_arrayidx103: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx103, Float(v_mul102))
            let v_arrayidx104: Int32 = (v_w_0)
            let v_value195: Float = load(v_arrayidx104, Float.self)
            let v_arrayidx105: Int32 = (v_T_3) &+ (4)
            let v_value197: Float = load(v_arrayidx105, Float.self)
            let v_mul106: Float = v_value195 * v_value197
            let v_arrayidx107: Int32 = (v_w_0) &+ (4)
            let v_value200: Float = load(v_arrayidx107, Float.self)
            let v_arrayidx108: Int32 = (v_T_3)
            let v_value202: Float = load(v_arrayidx108, Float.self)
            let v_mul109: Float = v_value200 * v_value202
            let v_sub110: Float = v_mul106 - v_mul109
            let v_scale111: Int32 = (v_init) &+ (16)
            let v_value206: Float = load(v_scale111, Float.self)
            let v_mul112: Float = v_sub110 * v_value206
            let v_arrayidx113: Int32 = (v_incdec_ptr)
            store(v_arrayidx113, Float(v_mul112))
            v_add_ptr114 = (v_w_0) &+ (8)
            v_add_ptr115 = (v_T_3) &+ (8)
            v_inc = v_i_3 &+ 1
            (v_w_0, v_x0_3, v_T_3, v_i_3) = (v_add_ptr114, v_incdec_ptr, v_add_ptr115, v_inc)
            continue loop10
        } else {
            break loop10
        }
    }
    return
}

func watch_mdct_init(_ v_lookup: Int32, _ v_n: Int32) -> Void {
    var v_acc_0: Int32 = 0
    var v_acc_1: Int32 = 0
    var v_call: Int32 = 0
    var v_call3: Int32 = 0
    var v_conv6: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i84_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc109: Int32 = 0
    var v_inc81: Int32 = 0
    var v_inc99: Int32 = 0
    var v_j_0: Int32 = 0
    var v_shl86: Int32 = 0
    var v_shr: Int32 = 0
    var v_sub83: Int32 = 0
    let v_div: Int32 = v_n / 4
    let v_mul: Int32 = 4 &* v_div
    v_call = watch_malloc(v_mul)
    let v_div1: Int32 = v_n / 4
    let v_add: Int32 = v_n &+ v_div1
    let v_mul2: Int32 = 4 &* v_add
    v_call3 = watch_malloc(v_mul2)
    v_shr = v_n >> 1
    let v_conv: Float = Float(v_n)
    let v_conv4: Double = Double(v_conv)
    let v_value13: Double = watch_llvm_log_f64(v_conv4)
    let v_value15: Double = watch_llvm_log_f64(Double(bitPattern: 4611686018427387904))
    let v_div5: Double = v_value13 / v_value15
    let v_value17: Double = watch_llvm_rint_f64(v_div5)
    v_conv6 = truncateInteger(v_value17, Int32.self)
    let v_log2n7: Int32 = (v_lookup) &+ (4)
    store(v_log2n7, Int32(v_conv6))
    let v_n8: Int32 = (v_lookup)
    store(v_n8, Int32(v_n))
    let v_trig: Int32 = (v_lookup) &+ (8)
    store(v_trig, Int32(v_call3))
    let v_bitrev9: Int32 = (v_lookup) &+ (12)
    store(v_bitrev9, Int32(v_call))
    v_i_0 = 0
    loop1: while true {
        let v_div10: Int32 = v_n / 4
        let v_cmp: Bool = v_i_0 < v_div10
        if v_cmp {
            let v_conv12: Double = Double(v_n)
            let v_div13: Double = Double(bitPattern: 4614256656552045848) / v_conv12
            let v_mul14: Int32 = 4 &* v_i_0
            let v_conv15: Double = Double(v_mul14)
            let v_mul16: Double = v_div13 * v_conv15
            let v_value43: Double = watch_llvm_cos_f64(v_mul16)
            let v_conv17: Float = Float(v_value43)
            let v_mul18: Int32 = v_i_0 &* 2
            let v_arrayidx: Int32 = (v_call3) &+ (Int32(truncatingIfNeeded: v_mul18) &* 4)
            store(v_arrayidx, Float(v_conv17))
            let v_conv19: Double = Double(v_n)
            let v_div20: Double = Double(bitPattern: 4614256656552045848) / v_conv19
            let v_mul21: Int32 = 4 &* v_i_0
            let v_conv22: Double = Double(v_mul21)
            let v_mul23: Double = v_div20 * v_conv22
            let v_value54: Double = watch_llvm_sin_f64(v_mul23)
            let v_fneg: Double = -(v_value54)
            let v_conv24: Float = Float(v_fneg)
            let v_mul25: Int32 = v_i_0 &* 2
            let v_add26: Int32 = v_mul25 &+ 1
            let v_arrayidx27: Int32 = (v_call3) &+ (Int32(truncatingIfNeeded: v_add26) &* 4)
            store(v_arrayidx27, Float(v_conv24))
            let v_mul28: Int32 = 2 &* v_n
            let v_conv29: Double = Double(v_mul28)
            let v_div30: Double = Double(bitPattern: 4614256656552045848) / v_conv29
            let v_mul31: Int32 = 2 &* v_i_0
            let v_add32: Int32 = v_mul31 &+ 1
            let v_conv33: Double = Double(v_add32)
            let v_mul34: Double = v_div30 * v_conv33
            let v_value69: Double = watch_llvm_cos_f64(v_mul34)
            let v_conv35: Float = Float(v_value69)
            let v_mul36: Int32 = v_i_0 &* 2
            let v_add37: Int32 = v_shr &+ v_mul36
            let v_arrayidx38: Int32 = (v_call3) &+ (Int32(truncatingIfNeeded: v_add37) &* 4)
            store(v_arrayidx38, Float(v_conv35))
            let v_mul39: Int32 = 2 &* v_n
            let v_conv40: Double = Double(v_mul39)
            let v_div41: Double = Double(bitPattern: 4614256656552045848) / v_conv40
            let v_mul42: Int32 = 2 &* v_i_0
            let v_add43: Int32 = v_mul42 &+ 1
            let v_conv44: Double = Double(v_add43)
            let v_mul45: Double = v_div41 * v_conv44
            let v_value82: Double = watch_llvm_sin_f64(v_mul45)
            let v_conv46: Float = Float(v_value82)
            let v_mul47: Int32 = v_i_0 &* 2
            let v_add48: Int32 = v_shr &+ v_mul47
            let v_add49: Int32 = v_add48 &+ 1
            let v_arrayidx50: Int32 = (v_call3) &+ (Int32(truncatingIfNeeded: v_add49) &* 4)
            store(v_arrayidx50, Float(v_conv46))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            v_i_1 = 0
            break loop1
        }
    }
    loop3: while true {
        let v_div52: Int32 = v_n / 8
        let v_cmp53: Bool = v_i_1 < v_div52
        if v_cmp53 {
            let v_conv56: Double = Double(v_n)
            let v_div57: Double = Double(bitPattern: 4614256656552045848) / v_conv56
            let v_mul58: Int32 = 4 &* v_i_1
            let v_add59: Int32 = v_mul58 &+ 2
            let v_conv60: Double = Double(v_add59)
            let v_mul61: Double = v_div57 * v_conv60
            let v_value103: Double = watch_llvm_cos_f64(v_mul61)
            let v_mul62: Double = v_value103 * Double(bitPattern: 4602678819172646912)
            let v_conv63: Float = Float(v_mul62)
            let v_mul64: Int32 = v_i_1 &* 2
            let v_add65: Int32 = v_n &+ v_mul64
            let v_arrayidx66: Int32 = (v_call3) &+ (Int32(truncatingIfNeeded: v_add65) &* 4)
            store(v_arrayidx66, Float(v_conv63))
            let v_conv67: Double = Double(v_n)
            let v_div68: Double = Double(bitPattern: 4614256656552045848) / v_conv67
            let v_mul69: Int32 = 4 &* v_i_1
            let v_add70: Int32 = v_mul69 &+ 2
            let v_conv71: Double = Double(v_add70)
            let v_mul72: Double = v_div68 * v_conv71
            let v_value116: Double = watch_llvm_sin_f64(v_mul72)
            let v_fneg73: Double = -(v_value116)
            let v_mul74: Double = v_fneg73 * Double(bitPattern: 4602678819172646912)
            let v_conv75: Float = Float(v_mul74)
            let v_mul76: Int32 = v_i_1 &* 2
            let v_add77: Int32 = v_n &+ v_mul76
            let v_add78: Int32 = v_add77 &+ 1
            let v_arrayidx79: Int32 = (v_call3) &+ (Int32(truncatingIfNeeded: v_add78) &* 4)
            store(v_arrayidx79, Float(v_conv75))
            v_inc81 = v_i_1 &+ 1
            v_i_1 = v_inc81
            continue loop3
        } else {
            break loop3
        }
    }
    let v_sub: Int32 = v_conv6 &- 1
    let v_shl: Int32 = 1 << v_sub
    v_sub83 = v_shl &- 1
    let v_sub85: Int32 = v_conv6 &- 2
    v_shl86 = 1 << v_sub85
    v_i84_0 = 0
    loop6: while true {
        let v_div88: Int32 = v_n / 8
        let v_cmp89: Bool = v_i84_0 < v_div88
        if v_cmp89 {
            (v_j_0, v_acc_0) = (0, 0)
            loop7: while true {
                let v_shr93: Int32 = v_shl86 >> v_j_0
                let v_tobool: Bool = v_shr93 != 0
                if v_tobool {
                    let v_shr95: Int32 = v_shl86 >> v_j_0
                    let v_and: Int32 = v_shr95 & v_i84_0
                    let v_tobool96: Bool = v_and != 0
                    let v_shl97: Int32 = 1 << v_j_0
                    let v_or: Int32 = v_acc_0 | v_shl97
                    v_acc_1 = v_tobool96 ? v_or : v_acc_0
                    v_inc99 = v_j_0 &+ 1
                    (v_j_0, v_acc_0) = (v_inc99, v_acc_1)
                    continue loop7
                } else {
                    break loop7
                }
            }
            let v_not: Int32 = v_acc_0 ^ -1
            let v_and101: Int32 = v_not & v_sub83
            let v_sub102: Int32 = v_and101 &- 1
            let v_mul103: Int32 = v_i84_0 &* 2
            let v_arrayidx104: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_mul103) &* 4)
            store(v_arrayidx104, Int32(v_sub102))
            let v_mul105: Int32 = v_i84_0 &* 2
            let v_add106: Int32 = v_mul105 &+ 1
            let v_arrayidx107: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_add106) &* 4)
            store(v_arrayidx107, Int32(v_acc_0))
            v_inc109 = v_i84_0 &+ 1
            v_i84_0 = v_inc109
            continue loop6
        } else {
            break loop6
        }
    }
    let v_conv111: Float = Float(v_n)
    let v_div112: Float = Float(bitPattern: 1082130432) / v_conv111
    let v_scale: Int32 = (v_lookup) &+ (16)
    store(v_scale, Float(v_div112))
    return
}

#endif
