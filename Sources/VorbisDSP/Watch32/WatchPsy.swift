// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__vi_gpsy_free(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_i, 0, 492, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch__vi_psy_free(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_i, 0, 520, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch__vp_ampmax_decay(_ v_amp: Float, _ v_vd: Int32) -> Float {
    let v_vi1: Int32 = (v_vd) &+ (4)
    let v_value3: Int32 = load(v_vi1, Int32.self)
    let v_codec_setup: Int32 = (v_value3) &+ (28)
    let v_value5: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_g_param: Int32 = (v_value5) &+ (2868)
    let v_blocksizes: Int32 = (v_value5)
    let v_W: Int32 = (v_vd) &+ (40)
    let v_value9: Int32 = load(v_W, Int32.self)
    let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value9) &* 4)
    let v_value11: Int32 = load(v_arrayidx, Int32.self)
    let v_div: Int32 = v_value11 / 2
    let v_conv: Float = Float(v_div)
    let v_rate: Int32 = (v_value3) &+ (8)
    let v_value15: Int32 = load(v_rate, Int32.self)
    let v_conv2: Float = Float(v_value15)
    let v_div3: Float = v_conv / v_conv2
    let v_ampmax_att_per_sec: Int32 = (v_psy_g_param) &+ (68)
    let v_value19: Float = load(v_ampmax_att_per_sec, Float.self)
    let v_mul: Float = v_div3 * v_value19
    let v_add: Float = v_amp + v_mul
    let v_cmp: Bool = v_add < Float(bitPattern: 3323739136)
    let v_amp_addr_0: Float = v_cmp ? Float(bitPattern: 3323739136) : v_add
    return v_amp_addr_0
}

func watch__vp_couple_quantize_normalize(_ v_blobno: Int32, _ v_g: Int32, _ v_p: Int32, _ v_vi: Int32, _ v_mdct: Int32, _ v_iwork: Int32, _ v_nonzero: Int32, _ v_sliding_lowpass: Int32, _ v_ch: Int32) -> Void {
    var v_add317: Int32 = 0
    var v_arrayidx168: Int32 = 0
    var v_arrayidx170: Int32 = 0
    var v_arrayidx81: Int32 = 0
    var v_cond: Int32 = 0
    var v_cond71: Int32 = 0
    var v_conv: Float = 0
    var v_conv10: Float = 0
    var v_conv20: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc131: Int32 = 0
    var v_inc152: Int32 = 0
    var v_inc156: Int32 = 0
    var v_inc158: Int32 = 0
    var v_inc302: Int32 = 0
    var v_inc311: Int32 = 0
    var v_inc314: Int32 = 0
    var v_inc342: Int32 = 0
    var v_inc59: Int32 = 0
    var v_inc94: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_j_3: Int32 = 0
    var v_k_0: Int32 = 0
    var v_postpoint_0: Float = 0
    var v_step_0: Int32 = 0
    var v_track_0: Int32 = 0
    var v_track_1: Int32 = 0
    var v_track_2: Int32 = 0
    var v_value10: Int32 = 0
    var v_value23: Int32 = 0
    var v_value310: Int32 = 0
    var v_value313: Int32 = 0
    var v_value321: Int32 = 0
    var v_value323: Int32 = 0
    var v_value325: Int32 = 0
    var v_value327: Int32 = 0
    var v_value329: Int32 = 0
    var v_value33: Int32 = 0
    var v_value331: Int32 = 0
    var v_value333: Int32 = 0
    var v_value335: Int32 = 0
    var v_value399: Int32 = 0
    var v_value401: Int32 = 0
    var v_value47: Int32 = 0
    var v_value49: Int32 = 0
    var v_value51: Int32 = 0
    var v_value53: Int32 = 0
    var v_value55: Int32 = 0
    var v_value60: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_n1: Int32 = (v_p)
            v_value10 = load(v_n1, Int32.self)
            let v_vi2: Int32 = (v_p) &+ (4)
            let v_value12: Int32 = load(v_vi2, Int32.self)
            let v_normal_p: Int32 = (v_value12) &+ (500)
            let v_value14: Int32 = load(v_normal_p, Int32.self)
            let v_tobool: Bool = v_value14 != 0
            if v_tobool {
                block = 1
                continue
            }
            v_cond = 16
            block = 2
            continue
        case 1: // cond.true
            let v_vi3: Int32 = (v_p) &+ (4)
            let v_value21: Int32 = load(v_vi3, Int32.self)
            let v_normal_partition: Int32 = (v_value21) &+ (508)
            v_value23 = load(v_normal_partition, Int32.self)
            v_cond = v_value23
            block = 2
            continue
        case 2: // cond.end
            let v_coupling_pointlimit: Int32 = (v_g) &+ (132)
            let v_vi4: Int32 = (v_p) &+ (4)
            let v_value28: Int32 = load(v_vi4, Int32.self)
            let v_blockflag: Int32 = (v_value28)
            let v_value30: Int32 = load(v_blockflag, Int32.self)
            let v_arrayidx: Int32 = (v_coupling_pointlimit) &+ (Int32(truncatingIfNeeded: v_value30) &* 60)
            let v_arrayidx5: Int32 = (v_arrayidx) &+ (Int32(truncatingIfNeeded: v_blobno) &* 4)
            v_value33 = load(v_arrayidx5, Int32.self)
            let v_coupling_prepointamp: Int32 = (v_g) &+ (252)
            let v_arrayidx6: Int32 = (v_coupling_prepointamp) &+ (Int32(truncatingIfNeeded: v_blobno) &* 4)
            let v_value36: Int32 = load(v_arrayidx6, Int32.self)
            let v_arrayidx7: Int32 = (watchTableBase + 1464) &+ (Int32(truncatingIfNeeded: v_value36) &* 8)
            let v_value38: Double = load(v_arrayidx7, Double.self)
            v_conv = Float(v_value38)
            let v_coupling_postpointamp: Int32 = (v_g) &+ (312)
            let v_arrayidx8: Int32 = (v_coupling_postpointamp) &+ (Int32(truncatingIfNeeded: v_blobno) &* 4)
            let v_value42: Int32 = load(v_arrayidx8, Int32.self)
            let v_arrayidx9: Int32 = (watchTableBase + 1464) &+ (Int32(truncatingIfNeeded: v_value42) &* 8)
            let v_value44: Double = load(v_arrayidx9, Double.self)
            v_conv10 = Float(v_value44)
            let v_mul: Int32 = v_ch &* 4
            v_value47 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_mul11: Int32 = v_ch &* 4
            v_value49 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul11)))
            let v_mul12: Int32 = v_ch &* 4
            v_value51 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul12)))
            let v_mul13: Int32 = v_ch &* 4
            v_value53 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul13)))
            let v_mul14: Int32 = v_ch &* 4
            v_value55 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul14)))
            let v_coupling_steps: Int32 = (v_vi) &+ (1156)
            let v_value57: Int32 = load(v_coupling_steps, Int32.self)
            let v_add: Int32 = v_ch &+ v_value57
            let v_mul15: Int32 = v_add &* 4
            v_value60 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul15)))
            let v_cmp: Bool = v_value10 > 1000
            if v_cmp {
                block = 3
                continue
            }
            v_postpoint_0 = v_conv10
            block = 4
            continue
        case 3: // if.then
            let v_coupling_postpointamp17: Int32 = (v_g) &+ (312)
            let v_arrayidx18: Int32 = (v_coupling_postpointamp17) &+ (Int32(truncatingIfNeeded: v_blobno) &* 4)
            let v_value67: Int32 = load(v_arrayidx18, Int32.self)
            let v_arrayidx19: Int32 = (watchTableBase + 1536) &+ (Int32(truncatingIfNeeded: v_value67) &* 8)
            let v_value69: Double = load(v_arrayidx19, Double.self)
            v_conv20 = Float(v_value69)
            v_postpoint_0 = v_conv20
            block = 4
            continue
        case 4: // if.end
            let v_mul21: Int32 = v_ch &* v_cond
            let v_mul22: Int32 = v_mul21 &* 4
            let v_value75: Int32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul22)))
            let v_arrayidx23: Int32 = (v_value47)
            store(v_arrayidx23, Int32(v_value75))
            let v_mul24: Int32 = v_ch &* v_cond
            let v_mul25: Int32 = v_mul24 &* 4
            let v_value80: Int32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul25)))
            let v_arrayidx26: Int32 = (v_value49)
            store(v_arrayidx26, Int32(v_value80))
            let v_mul27: Int32 = v_ch &* v_cond
            let v_mul28: Int32 = v_mul27 &* 4
            let v_value85: Int32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul28)))
            let v_arrayidx29: Int32 = (v_value51)
            store(v_arrayidx29, Int32(v_value85))
            let v_mul30: Int32 = v_ch &* v_cond
            let v_mul31: Int32 = v_mul30 &* 4
            let v_value90: Int32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul31)))
            let v_arrayidx32: Int32 = (v_value53)
            store(v_arrayidx32, Int32(v_value90))
            v_i_0 = 1
            block = 5
            continue
        case 5: // for.cond
            let v_cmp33: Bool = v_i_0 < v_ch
            if v_cmp33 {
                block = 6
                continue
            }
            v_i_1 = 0
            block = 7
            continue
        case 6: // for.body
            let v_arrayidx35: Int32 = (v_value47)
            let v_value102: Int32 = load(v_arrayidx35, Int32.self)
            let v_mul36: Int32 = v_cond &* v_i_0
            let v_arrayidx37: Int32 = (v_value102) &+ (Int32(truncatingIfNeeded: v_mul36) &* 4)
            let v_arrayidx38: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx38, Int32(v_arrayidx37))
            let v_arrayidx39: Int32 = (v_value49)
            let v_value108: Int32 = load(v_arrayidx39, Int32.self)
            let v_mul40: Int32 = v_cond &* v_i_0
            let v_arrayidx41: Int32 = (v_value108) &+ (Int32(truncatingIfNeeded: v_mul40) &* 4)
            let v_arrayidx42: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx42, Int32(v_arrayidx41))
            let v_arrayidx43: Int32 = (v_value51)
            let v_value114: Int32 = load(v_arrayidx43, Int32.self)
            let v_mul44: Int32 = v_cond &* v_i_0
            let v_arrayidx45: Int32 = (v_value114) &+ (Int32(truncatingIfNeeded: v_mul44) &* 4)
            let v_arrayidx46: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx46, Int32(v_arrayidx45))
            let v_arrayidx47: Int32 = (v_value53)
            let v_value120: Int32 = load(v_arrayidx47, Int32.self)
            let v_mul48: Int32 = v_cond &* v_i_0
            let v_arrayidx49: Int32 = (v_value120) &+ (Int32(truncatingIfNeeded: v_mul48) &* 4)
            let v_arrayidx50: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx50, Int32(v_arrayidx49))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 5
            continue
        case 7: // for.cond51
            let v_coupling_steps52: Int32 = (v_vi) &+ (1156)
            let v_value130: Int32 = load(v_coupling_steps52, Int32.self)
            let v_add53: Int32 = v_ch &+ v_value130
            let v_cmp54: Bool = v_i_1 < v_add53
            if v_cmp54 {
                block = 8
                continue
            }
            v_i_2 = 0
            block = 9
            continue
        case 8: // for.body56
            let v_arrayidx57: Int32 = (v_value60) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx57, Float(Float(bitPattern: 0)))
            v_inc59 = v_i_1 &+ 1
            v_i_1 = v_inc59
            block = 7
            continue
        case 9: // for.cond61
            let v_cmp62: Bool = v_i_2 < v_value10
            if v_cmp62 {
                block = 10
                continue
            }
            v_i_3 = 0
            block = 48
            continue
        case 10: // for.body64
            let v_sub: Int32 = v_value10 &- v_i_2
            let v_cmp65: Bool = v_cond > v_sub
            let v_sub68: Int32 = v_value10 &- v_i_2
            v_cond71 = v_cmp65 ? v_sub68 : v_cond
            let v_mul72: Int32 = 4 &* v_ch
            watch_llvm_memcpy_p0_p0_i32(v_value55, v_nonzero, v_mul72, false)
            let v_arrayidx73: Int32 = (v_value53)
            let v_value153: Int32 = load(v_arrayidx73, Int32.self)
            let v_mul74: Int32 = v_ch &* v_cond
            let v_mul75: Int32 = v_mul74 &* 4
            watch_llvm_memset_p0_i32(v_value153, 0, v_mul75, false)
            (v_track_0, v_k_0) = (0, 0)
            block = 11
            continue
        case 11: // for.cond76
            let v_cmp77: Bool = v_k_0 < v_ch
            if v_cmp77 {
                block = 12
                continue
            }
            (v_track_1, v_step_0) = (v_track_0, 0)
            block = 25
            continue
        case 12: // for.body79
            let v_arrayidx80: Int32 = (v_iwork) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value170: Int32 = load(v_arrayidx80, Int32.self)
            v_arrayidx81 = (v_value170) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_arrayidx82: Int32 = (v_value55) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value173: Int32 = load(v_arrayidx82, Int32.self)
            let v_tobool83: Bool = v_value173 != 0
            if v_tobool83 {
                v_j_0 = 0
                block = 13
                continue
            }
            v_j_2 = 0
            block = 21
            continue
        case 13: // for.cond85
            let v_cmp86: Bool = v_j_0 < v_cond71
            if v_cmp86 {
                block = 14
                continue
            }
            block = 15
            continue
        case 14: // for.body88
            let v_arrayidx89: Int32 = (v_arrayidx81) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value185: Int32 = load(v_arrayidx89, Int32.self)
            let v_arrayidx90: Int32 = (watchTableBase + 1608) &+ (Int32(truncatingIfNeeded: v_value185) &* 4)
            let v_value187: Float = load(v_arrayidx90, Float.self)
            let v_arrayidx91: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value189: Int32 = load(v_arrayidx91, Int32.self)
            let v_arrayidx92: Int32 = (v_value189) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx92, Float(v_value187))
            v_inc94 = v_j_0 &+ 1
            v_j_0 = v_inc94
            block = 13
            continue
        case 15: // for.end95
            let v_arrayidx96: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value194: Int32 = load(v_arrayidx96, Int32.self)
            let v_arrayidx97: Int32 = (v_value194) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_arrayidx98: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value197: Int32 = load(v_arrayidx98, Int32.self)
            let v_arrayidx99: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value199: Int32 = load(v_arrayidx99, Int32.self)
            watch_flag_lossless(v_value33, v_conv, v_postpoint_0, v_arrayidx97, v_value197, v_value199, v_i_2, v_cond71)
            v_j_1 = 0
            block = 16
            continue
        case 16: // for.cond100
            let v_cmp101: Bool = v_j_1 < v_cond71
            if v_cmp101 {
                block = 17
                continue
            }
            block = 20
            continue
        case 17: // for.body103
            let v_arrayidx104: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value212: Int32 = load(v_arrayidx104, Int32.self)
            let v_add105: Int32 = v_i_2 &+ v_j_1
            let v_arrayidx106: Int32 = (v_value212) &+ (Int32(truncatingIfNeeded: v_add105) &* 4)
            let v_value215: Float = load(v_arrayidx106, Float.self)
            let v_arrayidx107: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value217: Int32 = load(v_arrayidx107, Int32.self)
            let v_add108: Int32 = v_i_2 &+ v_j_1
            let v_arrayidx109: Int32 = (v_value217) &+ (Int32(truncatingIfNeeded: v_add108) &* 4)
            let v_value220: Float = load(v_arrayidx109, Float.self)
            let v_mul110: Float = v_value215 * v_value220
            let v_arrayidx111: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value223: Int32 = load(v_arrayidx111, Int32.self)
            let v_arrayidx112: Int32 = (v_value223) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx112, Float(v_mul110))
            let v_arrayidx113: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value227: Int32 = load(v_arrayidx113, Int32.self)
            let v_arrayidx114: Int32 = (v_value227) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx114, Float(v_mul110))
            let v_arrayidx115: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value231: Int32 = load(v_arrayidx115, Int32.self)
            let v_add116: Int32 = v_i_2 &+ v_j_1
            let v_arrayidx117: Int32 = (v_value231) &+ (Int32(truncatingIfNeeded: v_add116) &* 4)
            let v_value234: Float = load(v_arrayidx117, Float.self)
            let v_cmp118: Bool = v_value234 < Float(bitPattern: 0)
            if v_cmp118 {
                block = 18
                continue
            }
            block = 19
            continue
        case 18: // if.then120
            let v_arrayidx121: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value239: Int32 = load(v_arrayidx121, Int32.self)
            let v_arrayidx122: Int32 = (v_value239) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value241: Float = load(v_arrayidx122, Float.self)
            let v_mul123: Float = v_value241 * Float(bitPattern: 3212836864)
            store(v_arrayidx122, Float(v_mul123))
            block = 19
            continue
        case 19: // if.end124
            let v_arrayidx125: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value246: Int32 = load(v_arrayidx125, Int32.self)
            let v_arrayidx126: Int32 = (v_value246) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value248: Float = load(v_arrayidx126, Float.self)
            let v_arrayidx127: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value250: Int32 = load(v_arrayidx127, Int32.self)
            let v_arrayidx128: Int32 = (v_value250) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value252: Float = load(v_arrayidx128, Float.self)
            let v_mul129: Float = v_value252 * v_value248
            store(v_arrayidx128, Float(v_mul129))
            v_inc131 = v_j_1 &+ 1
            v_j_1 = v_inc131
            block = 16
            continue
        case 20: // for.end132
            let v_arrayidx133: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value257: Int32 = load(v_arrayidx133, Int32.self)
            let v_arrayidx134: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value259: Int32 = load(v_arrayidx134, Int32.self)
            let v_arrayidx135: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value261: Int32 = load(v_arrayidx135, Int32.self)
            let v_arrayidx136: Int32 = (v_value60) &+ (Int32(truncatingIfNeeded: v_track_0) &* 4)
            let v_value263: Float = load(v_arrayidx136, Float.self)
            let v_call: Float = watch_noise_normalize(v_p, v_value33, v_value257, v_value259, v_value261, 0, v_value263, v_i_2, v_cond71, v_arrayidx81)
            let v_arrayidx137: Int32 = (v_value60) &+ (Int32(truncatingIfNeeded: v_track_0) &* 4)
            store(v_arrayidx137, Float(v_call))
            block = 24
            continue
        case 21: // for.cond138
            let v_cmp139: Bool = v_j_2 < v_cond71
            if v_cmp139 {
                block = 22
                continue
            }
            block = 23
            continue
        case 22: // for.body141
            let v_arrayidx142: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value276: Int32 = load(v_arrayidx142, Int32.self)
            let v_arrayidx143: Int32 = (v_value276) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            store(v_arrayidx143, Float(Float(bitPattern: 786163455)))
            let v_arrayidx144: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value280: Int32 = load(v_arrayidx144, Int32.self)
            let v_arrayidx145: Int32 = (v_value280) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            store(v_arrayidx145, Float(Float(bitPattern: 0)))
            let v_arrayidx146: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value284: Int32 = load(v_arrayidx146, Int32.self)
            let v_arrayidx147: Int32 = (v_value284) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            store(v_arrayidx147, Float(Float(bitPattern: 0)))
            let v_arrayidx148: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value288: Int32 = load(v_arrayidx148, Int32.self)
            let v_arrayidx149: Int32 = (v_value288) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            store(v_arrayidx149, Int32(0))
            let v_arrayidx150: Int32 = (v_arrayidx81) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            store(v_arrayidx150, Int32(0))
            v_inc152 = v_j_2 &+ 1
            v_j_2 = v_inc152
            block = 21
            continue
        case 23: // for.end153
            let v_arrayidx154: Int32 = (v_value60) &+ (Int32(truncatingIfNeeded: v_track_0) &* 4)
            store(v_arrayidx154, Float(Float(bitPattern: 0)))
            block = 24
            continue
        case 24: // if.end155
            v_inc156 = v_track_0 &+ 1
            v_inc158 = v_k_0 &+ 1
            (v_track_0, v_k_0) = (v_inc156, v_inc158)
            block = 11
            continue
        case 25: // for.cond160
            let v_coupling_steps161: Int32 = (v_vi) &+ (1156)
            let v_value304: Int32 = load(v_coupling_steps161, Int32.self)
            let v_cmp162: Bool = v_step_0 < v_value304
            if v_cmp162 {
                block = 26
                continue
            }
            block = 47
            continue
        case 26: // for.body164
            let v_coupling_mag: Int32 = (v_vi) &+ (1160)
            let v_arrayidx165: Int32 = (v_coupling_mag) &+ (Int32(truncatingIfNeeded: v_step_0) &* 4)
            v_value310 = load(v_arrayidx165, Int32.self)
            let v_coupling_ang: Int32 = (v_vi) &+ (2184)
            let v_arrayidx166: Int32 = (v_coupling_ang) &+ (Int32(truncatingIfNeeded: v_step_0) &* 4)
            v_value313 = load(v_arrayidx166, Int32.self)
            let v_arrayidx167: Int32 = (v_iwork) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            let v_value315: Int32 = load(v_arrayidx167, Int32.self)
            v_arrayidx168 = (v_value315) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_arrayidx169: Int32 = (v_iwork) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            let v_value318: Int32 = load(v_arrayidx169, Int32.self)
            v_arrayidx170 = (v_value318) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_arrayidx171: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            v_value321 = load(v_arrayidx171, Int32.self)
            let v_arrayidx172: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            v_value323 = load(v_arrayidx172, Int32.self)
            let v_arrayidx173: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            v_value325 = load(v_arrayidx173, Int32.self)
            let v_arrayidx174: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            v_value327 = load(v_arrayidx174, Int32.self)
            let v_arrayidx175: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            v_value329 = load(v_arrayidx175, Int32.self)
            let v_arrayidx176: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            v_value331 = load(v_arrayidx176, Int32.self)
            let v_arrayidx177: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            v_value333 = load(v_arrayidx177, Int32.self)
            let v_arrayidx178: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            v_value335 = load(v_arrayidx178, Int32.self)
            let v_arrayidx179: Int32 = (v_value55) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            let v_value337: Int32 = load(v_arrayidx179, Int32.self)
            let v_tobool180: Bool = v_value337 != 0
            if v_tobool180 {
                block = 28
                continue
            }
            block = 27
            continue
        case 27: // lor.lhs.false
            let v_arrayidx181: Int32 = (v_value55) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            let v_value343: Int32 = load(v_arrayidx181, Int32.self)
            let v_tobool182: Bool = v_value343 != 0
            if v_tobool182 {
                block = 28
                continue
            }
            v_track_2 = v_track_1
            block = 46
            continue
        case 28: // if.then183
            let v_arrayidx184: Int32 = (v_value55) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            store(v_arrayidx184, Int32(1))
            let v_arrayidx185: Int32 = (v_value55) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            store(v_arrayidx185, Int32(1))
            v_j_3 = 0
            block = 29
            continue
        case 29: // for.cond186
            let v_cmp187: Bool = v_j_3 < v_cond71
            if v_cmp187 {
                block = 30
                continue
            }
            block = 45
            continue
        case 30: // for.body189
            let v_sub190: Int32 = v_sliding_lowpass &- v_i_2
            let v_cmp191: Bool = v_j_3 < v_sub190
            if v_cmp191 {
                block = 31
                continue
            }
            block = 44
            continue
        case 31: // if.then193
            let v_arrayidx194: Int32 = (v_value333) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value364: Int32 = load(v_arrayidx194, Int32.self)
            let v_tobool195: Bool = v_value364 != 0
            if v_tobool195 {
                block = 33
                continue
            }
            block = 32
            continue
        case 32: // lor.lhs.false196
            let v_arrayidx197: Int32 = (v_value335) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value370: Int32 = load(v_arrayidx197, Int32.self)
            let v_tobool198: Bool = v_value370 != 0
            if v_tobool198 {
                block = 33
                continue
            }
            block = 38
            continue
        case 33: // if.then199
            let v_arrayidx200: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value375: Float = load(v_arrayidx200, Float.self)
            let v_conv201: Double = Double(v_value375)
            let v_value377: Double = watch_llvm_fabs_f64(v_conv201)
            let v_arrayidx202: Int32 = (v_value323) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value380: Float = load(v_arrayidx202, Float.self)
            let v_conv203: Double = Double(v_value380)
            let v_value382: Double = watch_llvm_fabs_f64(v_conv203)
            let v_add204: Double = v_value377 + v_value382
            let v_conv205: Float = Float(v_add204)
            let v_arrayidx206: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx206, Float(v_conv205))
            let v_arrayidx207: Int32 = (v_value325) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value388: Float = load(v_arrayidx207, Float.self)
            let v_arrayidx208: Int32 = (v_value327) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value390: Float = load(v_arrayidx208, Float.self)
            let v_add209: Float = v_value388 + v_value390
            let v_arrayidx210: Int32 = (v_value325) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx210, Float(v_add209))
            let v_arrayidx211: Int32 = (v_value335) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx211, Int32(1))
            let v_arrayidx212: Int32 = (v_value333) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx212, Int32(1))
            let v_arrayidx213: Int32 = (v_arrayidx168) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            v_value399 = load(v_arrayidx213, Int32.self)
            let v_arrayidx214: Int32 = (v_arrayidx170) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            v_value401 = load(v_arrayidx214, Int32.self)
            let v_value402: Int32 = watch_llvm_abs_i32(v_value399, true)
            let v_value404: Int32 = watch_llvm_abs_i32(v_value401, true)
            let v_cmp215: Bool = v_value402 > v_value404
            if v_cmp215 {
                block = 34
                continue
            }
            block = 35
            continue
        case 34: // if.then217
            let v_cmp218: Bool = v_value399 > 0
            let v_sub221: Int32 = v_value399 &- v_value401
            let v_sub223: Int32 = v_value401 &- v_value399
            let v_cond225: Int32 = v_cmp218 ? v_sub221 : v_sub223
            let v_arrayidx226: Int32 = (v_arrayidx170) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx226, Int32(v_cond225))
            block = 36
            continue
        case 35: // if.else227
            let v_cmp228: Bool = v_value401 > 0
            let v_sub231: Int32 = v_value399 &- v_value401
            let v_sub233: Int32 = v_value401 &- v_value399
            let v_cond235: Int32 = v_cmp228 ? v_sub231 : v_sub233
            let v_arrayidx236: Int32 = (v_arrayidx170) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx236, Int32(v_cond235))
            let v_arrayidx237: Int32 = (v_arrayidx168) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx237, Int32(v_value401))
            block = 36
            continue
        case 36: // if.end238
            let v_arrayidx239: Int32 = (v_arrayidx170) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value427: Int32 = load(v_arrayidx239, Int32.self)
            let v_arrayidx240: Int32 = (v_arrayidx168) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value429: Int32 = load(v_arrayidx240, Int32.self)
            let v_value430: Int32 = watch_llvm_abs_i32(v_value429, true)
            let v_mul241: Int32 = v_value430 &* 2
            let v_cmp242: Bool = v_value427 >= v_mul241
            if v_cmp242 {
                block = 37
                continue
            }
            block = 44
            continue
        case 37: // if.then244
            let v_arrayidx245: Int32 = (v_arrayidx170) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value436: Int32 = load(v_arrayidx245, Int32.self)
            let v_sub246: Int32 = 0 &- v_value436
            let v_arrayidx247: Int32 = (v_arrayidx170) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx247, Int32(v_sub246))
            let v_arrayidx248: Int32 = (v_arrayidx168) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value441: Int32 = load(v_arrayidx248, Int32.self)
            let v_sub249: Int32 = 0 &- v_value441
            let v_arrayidx250: Int32 = (v_arrayidx168) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx250, Int32(v_sub249))
            block = 44
            continue
        case 38: // if.else252
            let v_sub253: Int32 = v_value33 &- v_i_2
            let v_cmp254: Bool = v_j_3 < v_sub253
            if v_cmp254 {
                block = 39
                continue
            }
            block = 40
            continue
        case 39: // if.then256
            let v_arrayidx257: Int32 = (v_value323) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value452: Float = load(v_arrayidx257, Float.self)
            let v_arrayidx258: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value454: Float = load(v_arrayidx258, Float.self)
            let v_add259: Float = v_value454 + v_value452
            store(v_arrayidx258, Float(v_add259))
            let v_arrayidx260: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value458: Float = load(v_arrayidx260, Float.self)
            let v_conv261: Double = Double(v_value458)
            let v_value460: Double = watch_llvm_fabs_f64(v_conv261)
            let v_conv262: Float = Float(v_value460)
            let v_arrayidx263: Int32 = (v_value325) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx263, Float(v_conv262))
            block = 43
            continue
        case 40: // if.else264
            let v_arrayidx265: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value467: Float = load(v_arrayidx265, Float.self)
            let v_arrayidx266: Int32 = (v_value323) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value469: Float = load(v_arrayidx266, Float.self)
            let v_add267: Float = v_value467 + v_value469
            let v_cmp268: Bool = v_add267 < Float(bitPattern: 0)
            if v_cmp268 {
                block = 41
                continue
            }
            block = 42
            continue
        case 41: // if.then270
            let v_arrayidx271: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value476: Float = load(v_arrayidx271, Float.self)
            let v_conv272: Double = Double(v_value476)
            let v_value478: Double = watch_llvm_fabs_f64(v_conv272)
            let v_arrayidx273: Int32 = (v_value323) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value480: Float = load(v_arrayidx273, Float.self)
            let v_conv274: Double = Double(v_value480)
            let v_value482: Double = watch_llvm_fabs_f64(v_conv274)
            let v_add275: Double = v_value478 + v_value482
            let v_conv276: Float = Float(v_add275)
            let v_arrayidx277: Int32 = (v_value325) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx277, Float(v_conv276))
            let v_fneg: Float = -(v_conv276)
            let v_arrayidx278: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx278, Float(v_fneg))
            block = 43
            continue
        case 42: // if.else279
            let v_arrayidx280: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value492: Float = load(v_arrayidx280, Float.self)
            let v_conv281: Double = Double(v_value492)
            let v_value494: Double = watch_llvm_fabs_f64(v_conv281)
            let v_arrayidx282: Int32 = (v_value323) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value496: Float = load(v_arrayidx282, Float.self)
            let v_conv283: Double = Double(v_value496)
            let v_value498: Double = watch_llvm_fabs_f64(v_conv283)
            let v_add284: Double = v_value494 + v_value498
            let v_conv285: Float = Float(v_add284)
            let v_arrayidx286: Int32 = (v_value325) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx286, Float(v_conv285))
            let v_arrayidx287: Int32 = (v_value321) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx287, Float(v_conv285))
            block = 43
            continue
        case 43: // if.end289
            let v_arrayidx290: Int32 = (v_value327) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx290, Float(Float(bitPattern: 0)))
            let v_arrayidx291: Int32 = (v_value323) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx291, Float(Float(bitPattern: 0)))
            let v_arrayidx292: Int32 = (v_value335) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx292, Int32(1))
            let v_arrayidx293: Int32 = (v_arrayidx170) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx293, Int32(0))
            block = 44
            continue
        case 44: // if.end295
            let v_arrayidx296: Int32 = (v_value329) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value516: Float = load(v_arrayidx296, Float.self)
            let v_arrayidx297: Int32 = (v_value331) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value518: Float = load(v_arrayidx297, Float.self)
            let v_add298: Float = v_value516 + v_value518
            let v_arrayidx299: Int32 = (v_value331) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx299, Float(v_add298))
            let v_arrayidx300: Int32 = (v_value329) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx300, Float(v_add298))
            v_inc302 = v_j_3 &+ 1
            v_j_3 = v_inc302
            block = 29
            continue
        case 45: // for.end303
            let v_arrayidx304: Int32 = (v_value47) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            let v_value526: Int32 = load(v_arrayidx304, Int32.self)
            let v_arrayidx305: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            let v_value528: Int32 = load(v_arrayidx305, Int32.self)
            let v_arrayidx306: Int32 = (v_value51) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            let v_value530: Int32 = load(v_arrayidx306, Int32.self)
            let v_arrayidx307: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_value310) &* 4)
            let v_value532: Int32 = load(v_arrayidx307, Int32.self)
            let v_arrayidx308: Int32 = (v_value60) &+ (Int32(truncatingIfNeeded: v_track_1) &* 4)
            let v_value534: Float = load(v_arrayidx308, Float.self)
            let v_call309: Float = watch_noise_normalize(v_p, v_value33, v_value526, v_value528, v_value530, v_value532, v_value534, v_i_2, v_cond71, v_arrayidx168)
            let v_arrayidx310: Int32 = (v_value60) &+ (Int32(truncatingIfNeeded: v_track_1) &* 4)
            store(v_arrayidx310, Float(v_call309))
            v_inc311 = v_track_1 &+ 1
            v_track_2 = v_inc311
            block = 46
            continue
        case 46: // for.inc313
            v_inc314 = v_step_0 &+ 1
            (v_track_1, v_step_0) = (v_track_2, v_inc314)
            block = 25
            continue
        case 47: // for.inc316
            v_add317 = v_i_2 &+ v_cond
            v_i_2 = v_add317
            block = 9
            continue
        case 48: // for.cond319
            let v_coupling_steps320: Int32 = (v_vi) &+ (1156)
            let v_value546: Int32 = load(v_coupling_steps320, Int32.self)
            let v_cmp321: Bool = v_i_3 < v_value546
            if v_cmp321 {
                block = 49
                continue
            }
            block = 53
            continue
        case 49: // for.body323
            let v_coupling_mag324: Int32 = (v_vi) &+ (1160)
            let v_arrayidx325: Int32 = (v_coupling_mag324) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value553: Int32 = load(v_arrayidx325, Int32.self)
            let v_arrayidx326: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_value553) &* 4)
            let v_value555: Int32 = load(v_arrayidx326, Int32.self)
            let v_tobool327: Bool = v_value555 != 0
            if v_tobool327 {
                block = 51
                continue
            }
            block = 50
            continue
        case 50: // lor.lhs.false328
            let v_coupling_ang329: Int32 = (v_vi) &+ (2184)
            let v_arrayidx330: Int32 = (v_coupling_ang329) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value562: Int32 = load(v_arrayidx330, Int32.self)
            let v_arrayidx331: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_value562) &* 4)
            let v_value564: Int32 = load(v_arrayidx331, Int32.self)
            let v_tobool332: Bool = v_value564 != 0
            if v_tobool332 {
                block = 51
                continue
            }
            block = 52
            continue
        case 51: // if.then333
            let v_coupling_mag334: Int32 = (v_vi) &+ (1160)
            let v_arrayidx335: Int32 = (v_coupling_mag334) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value569: Int32 = load(v_arrayidx335, Int32.self)
            let v_arrayidx336: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_value569) &* 4)
            store(v_arrayidx336, Int32(1))
            let v_coupling_ang337: Int32 = (v_vi) &+ (2184)
            let v_arrayidx338: Int32 = (v_coupling_ang337) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value574: Int32 = load(v_arrayidx338, Int32.self)
            let v_arrayidx339: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_value574) &* 4)
            store(v_arrayidx339, Int32(1))
            block = 52
            continue
        case 52: // for.inc341
            v_inc342 = v_i_3 &+ 1
            v_i_3 = v_inc342
            block = 48
            continue
        case 53: // for.end343
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__vp_global_free(_ v_look: Int32) -> Void {
    let v_tobool: Bool = v_look != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_look, 0, 36, false)
        watch_free(v_look)
    } else {
    }
    return
}

func watch__vp_global_look(_ v_vi: Int32) -> Int32 {
    let v_codec_setup: Int32 = (v_vi) &+ (28)
    let v_value2: Int32 = load(v_codec_setup, Int32.self)
    let v_psy_g_param: Int32 = (v_value2) &+ (2868)
    let v_call: Int32 = watch_calloc(1, 36)
    let v_channels: Int32 = (v_vi) &+ (4)
    let v_value7: Int32 = load(v_channels, Int32.self)
    let v_channels1: Int32 = (v_call) &+ (4)
    store(v_channels1, Int32(v_value7))
    let v_ampmax: Int32 = (v_call)
    store(v_ampmax, Float(Float(bitPattern: 3323739136)))
    let v_gi2: Int32 = (v_call) &+ (8)
    store(v_gi2, Int32(v_psy_g_param))
    return v_call
}

func watch__vp_noisemask(_ v_p: Int32, _ v_logmdct: Int32, _ v_logmask: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc13: Int32 = 0
    var v_inc32: Int32 = 0
    var v_value4: Int32 = 0
    var v_value6: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_n1: Int32 = (v_p)
    v_value4 = load(v_n1, Int32.self)
    let v_mul: Int32 = v_value4 &* 4
    v_value6 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    let v_bark: Int32 = (v_p) &+ (24)
    let v_value8: Int32 = load(v_bark, Int32.self)
    watch_bark_noise_hybridmp(v_value4, v_value8, v_logmdct, v_logmask, Float(bitPattern: 1124859904), -1)
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_value4
        if v_cmp {
            let v_arrayidx: Int32 = (v_logmdct) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value21: Float = load(v_arrayidx, Float.self)
            let v_arrayidx2: Int32 = (v_logmask) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value23: Float = load(v_arrayidx2, Float.self)
            let v_sub: Float = v_value21 - v_value23
            let v_arrayidx3: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx3, Float(v_sub))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_bark4: Int32 = (v_p) &+ (24)
    let v_value29: Int32 = load(v_bark4, Int32.self)
    let v_vi: Int32 = (v_p) &+ (4)
    let v_value31: Int32 = load(v_vi, Int32.self)
    let v_noisewindowfixed: Int32 = (v_value31) &+ (128)
    let v_value33: Int32 = load(v_noisewindowfixed, Int32.self)
    watch_bark_noise_hybridmp(v_value4, v_value29, v_value6, v_logmask, Float(bitPattern: 0), v_value33)
    v_i_1 = 0
    loop4: while true {
        let v_cmp6: Bool = v_i_1 < v_value4
        if v_cmp6 {
            let v_arrayidx8: Int32 = (v_logmdct) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value44: Float = load(v_arrayidx8, Float.self)
            let v_arrayidx9: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value46: Float = load(v_arrayidx9, Float.self)
            let v_sub10: Float = v_value44 - v_value46
            let v_arrayidx11: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx11, Float(v_sub10))
            v_inc13 = v_i_1 &+ 1
            v_i_1 = v_inc13
            continue loop4
        } else {
            v_i_2 = 0
            break loop4
        }
    }
    loop6: while true {
        let v_cmp16: Bool = v_i_2 < v_value4
        if v_cmp16 {
            let v_arrayidx18: Int32 = (v_logmask) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value58: Float = load(v_arrayidx18, Float.self)
            let v_conv: Double = Double(v_value58)
            let v_add: Double = v_conv + Double(bitPattern: 4602678819172646912)
            let v_conv19: Int32 = truncateInteger(v_add, Int32.self)
            let v_cmp20: Bool = v_conv19 >= 40
            let v_spec_select: Int32 = v_cmp20 ? 39 : v_conv19
            let v_cmp22: Bool = v_spec_select < 0
            let v_dB_1: Int32 = v_cmp22 ? 0 : v_spec_select
            let v_arrayidx26: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value67: Float = load(v_arrayidx26, Float.self)
            let v_vi27: Int32 = (v_p) &+ (4)
            let v_value69: Int32 = load(v_vi27, Int32.self)
            let v_noisecompand: Int32 = (v_value69) &+ (336)
            let v_arrayidx28: Int32 = (v_noisecompand) &+ (Int32(truncatingIfNeeded: v_dB_1) &* 4)
            let v_value72: Float = load(v_arrayidx28, Float.self)
            let v_add29: Float = v_value67 + v_value72
            let v_arrayidx30: Int32 = (v_logmask) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx30, Float(v_add29))
            v_inc32 = v_i_2 &+ 1
            v_i_2 = v_inc32
            continue loop6
        } else {
            break loop6
        }
    }
    return
}

func watch__vp_offset_and_mix(_ v_p: Int32, _ v_noise: Int32, _ v_tone: Int32, _ v_offset_select: Int32, _ v_logmask: Int32, _ v_mdct: Int32, _ v_logmdct: Int32) -> Void {
    var v_add: Float = 0
    var v_add13: Float = 0
    var v_cond: Float = 0
    var v_conv35: Float = 0
    var v_de_0: Float = 0
    var v_de_1: Float = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_sub: Float = 0
    var v_val_0: Float = 0
    var v_value13: Float = 0
    var v_value15: Float = 0
    var v_value46: Float = 0
    var v_value8: Int32 = 0
    let v_n1: Int32 = (v_p)
    v_value8 = load(v_n1, Int32.self)
    let v_vi: Int32 = (v_p) &+ (4)
    let v_value10: Int32 = load(v_vi, Int32.self)
    let v_tone_masteratt: Int32 = (v_value10) &+ (12)
    let v_arrayidx: Int32 = (v_tone_masteratt) &+ (Int32(truncatingIfNeeded: v_offset_select) &* 4)
    v_value13 = load(v_arrayidx, Float.self)
    let v_m_val: Int32 = (v_p) &+ (48)
    v_value15 = load(v_m_val, Float.self)
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_value8
        if v_cmp {
            let v_arrayidx2: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value27: Float = load(v_arrayidx2, Float.self)
            let v_noiseoffset: Int32 = (v_p) &+ (12)
            let v_value29: Int32 = load(v_noiseoffset, Int32.self)
            let v_arrayidx3: Int32 = (v_value29) &+ (Int32(truncatingIfNeeded: v_offset_select) &* 4)
            let v_value31: Int32 = load(v_arrayidx3, Int32.self)
            let v_arrayidx4: Int32 = (v_value31) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value33: Float = load(v_arrayidx4, Float.self)
            v_add = v_value27 + v_value33
            let v_vi5: Int32 = (v_p) &+ (4)
            let v_value36: Int32 = load(v_vi5, Int32.self)
            let v_noisemaxsupp: Int32 = (v_value36) &+ (108)
            let v_value38: Float = load(v_noisemaxsupp, Float.self)
            let v_cmp6: Bool = v_add > v_value38
            if v_cmp6 {
                let v_vi7: Int32 = (v_p) &+ (4)
                let v_value44: Int32 = load(v_vi7, Int32.self)
                let v_noisemaxsupp8: Int32 = (v_value44) &+ (108)
                v_value46 = load(v_noisemaxsupp8, Float.self)
                v_val_0 = v_value46
            } else {
                v_val_0 = v_add
            }
            let v_arrayidx9: Int32 = (v_tone) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value50: Float = load(v_arrayidx9, Float.self)
            let v_add10: Float = v_value50 + v_value13
            let v_cmp11: Bool = v_val_0 < v_add10
            if v_cmp11 {
                let v_arrayidx12: Int32 = (v_tone) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value57: Float = load(v_arrayidx12, Float.self)
                v_add13 = v_value57 + v_value13
                v_cond = v_add13
            } else {
                v_cond = v_val_0
            }
            let v_arrayidx14: Int32 = (v_logmask) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx14, Float(v_cond))
            let v_cmp15: Bool = v_offset_select == 1
            if v_cmp15 {
                let v_arrayidx17: Int32 = (v_logmdct) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value67: Float = load(v_arrayidx17, Float.self)
                v_sub = v_val_0 - v_value67
                let v_cmp18: Bool = v_sub > Float(bitPattern: 3247020442)
                if v_cmp18 {
                    let v_sub20: Float = v_sub - Float(bitPattern: 3247020442)
                    let v_conv: Double = Double(v_sub20)
                    let v_mul: Double = v_conv * Double(bitPattern: 4572414629676717179)
                    let v_conv21: Double = Double(v_value15)
                    let v_mul22: Double = v_mul * v_conv21
                    let v_sub23: Double = Double(bitPattern: 4607182418800017408) - v_mul22
                    let v_conv24: Float = Float(v_sub23)
                    let v_cmp25: Bool = v_conv24 < Float(bitPattern: 0)
                    v_de_0 = v_cmp25 ? Float(bitPattern: 953267991) : v_conv24
                    v_de_1 = v_de_0
                } else {
                    let v_sub29: Float = v_sub - Float(bitPattern: 3247020442)
                    let v_conv30: Double = Double(v_sub29)
                    let v_mul31: Double = v_conv30 * Double(bitPattern: 4554169646866313825)
                    let v_conv32: Double = Double(v_value15)
                    let v_mul33: Double = v_mul31 * v_conv32
                    let v_sub34: Double = Double(bitPattern: 4607182418800017408) - v_mul33
                    v_conv35 = Float(v_sub34)
                    v_de_1 = v_conv35
                }
                let v_arrayidx37: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value94: Float = load(v_arrayidx37, Float.self)
                let v_mul38: Float = v_value94 * v_de_1
                store(v_arrayidx37, Float(v_mul38))
            } else {
            }
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch__vp_psy_clear(_ v_p: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc22: Int32 = 0
    var v_inc34: Int32 = 0
    var v_j_0: Int32 = 0
    let v_tobool: Bool = v_p != 0
    if v_tobool {
        let v_ath: Int32 = (v_p) &+ (16)
        let v_value7: Int32 = load(v_ath, Int32.self)
        let v_tobool1: Bool = v_value7 != 0
        if v_tobool1 {
            let v_ath3: Int32 = (v_p) &+ (16)
            let v_value13: Int32 = load(v_ath3, Int32.self)
            watch_free(v_value13)
        } else {
        }
        let v_octave: Int32 = (v_p) &+ (20)
        let v_value18: Int32 = load(v_octave, Int32.self)
        let v_tobool4: Bool = v_value18 != 0
        if v_tobool4 {
            let v_octave6: Int32 = (v_p) &+ (20)
            let v_value24: Int32 = load(v_octave6, Int32.self)
            watch_free(v_value24)
        } else {
        }
        let v_bark: Int32 = (v_p) &+ (24)
        let v_value28: Int32 = load(v_bark, Int32.self)
        let v_tobool8: Bool = v_value28 != 0
        if v_tobool8 {
            let v_bark10: Int32 = (v_p) &+ (24)
            let v_value34: Int32 = load(v_bark10, Int32.self)
            watch_free(v_value34)
        } else {
        }
        let v_tonecurves: Int32 = (v_p) &+ (8)
        let v_value38: Int32 = load(v_tonecurves, Int32.self)
        let v_tobool12: Bool = v_value38 != 0
        if v_tobool12 {
            v_i_0 = 0
            loop8: while true {
                let v_cmp: Bool = v_i_0 < 17
                if v_cmp {
                    v_j_0 = 0
                    loop9: while true {
                        let v_cmp15: Bool = v_j_0 < 8
                        if v_cmp15 {
                            let v_tonecurves17: Int32 = (v_p) &+ (8)
                            let v_value56: Int32 = load(v_tonecurves17, Int32.self)
                            let v_arrayidx: Int32 = (v_value56) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                            let v_value58: Int32 = load(v_arrayidx, Int32.self)
                            let v_arrayidx18: Int32 = (v_value58) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                            let v_value60: Int32 = load(v_arrayidx18, Int32.self)
                            watch_free(v_value60)
                            v_inc = v_j_0 &+ 1
                            v_j_0 = v_inc
                            continue loop9
                        } else {
                            break loop9
                        }
                    }
                    let v_tonecurves19: Int32 = (v_p) &+ (8)
                    let v_value64: Int32 = load(v_tonecurves19, Int32.self)
                    let v_arrayidx20: Int32 = (v_value64) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value66: Int32 = load(v_arrayidx20, Int32.self)
                    watch_free(v_value66)
                    v_inc22 = v_i_0 &+ 1
                    v_i_0 = v_inc22
                    continue loop8
                } else {
                    break loop8
                }
            }
            let v_tonecurves24: Int32 = (v_p) &+ (8)
            let v_value70: Int32 = load(v_tonecurves24, Int32.self)
            watch_free(v_value70)
        } else {
        }
        let v_noiseoffset: Int32 = (v_p) &+ (12)
        let v_value74: Int32 = load(v_noiseoffset, Int32.self)
        let v_tobool26: Bool = v_value74 != 0
        if v_tobool26 {
            v_i_1 = 0
            loop14: while true {
                let v_cmp29: Bool = v_i_1 < 3
                if v_cmp29 {
                    let v_noiseoffset31: Int32 = (v_p) &+ (12)
                    let v_value86: Int32 = load(v_noiseoffset31, Int32.self)
                    let v_arrayidx32: Int32 = (v_value86) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value88: Int32 = load(v_arrayidx32, Int32.self)
                    watch_free(v_value88)
                    v_inc34 = v_i_1 &+ 1
                    v_i_1 = v_inc34
                    continue loop14
                } else {
                    break loop14
                }
            }
            let v_noiseoffset36: Int32 = (v_p) &+ (12)
            let v_value92: Int32 = load(v_noiseoffset36, Int32.self)
            watch_free(v_value92)
        } else {
        }
        watch_llvm_memset_p0_i32(v_p, 0, 52, false)
    } else {
    }
    return
}

func watch__vp_psy_init(_ v_p: Int32, _ v_vi: Int32, _ v_gi: Int32, _ v_n: Int32, _ v_rate: Int32) -> Void {
    var v_add95: Float = 0
    var v_base_0: Float = 0
    var v_conv143: Float = 0
    var v_conv302: Int32 = 0
    var v_conv74: Int32 = 0
    var v_div83: Float = 0
    var v_hi_0: Int32 = 0
    var v_hi_1: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc110: Int32 = 0
    var v_inc182: Int32 = 0
    var v_inc224: Int32 = 0
    var v_inc233: Int32 = 0
    var v_inc259: Int32 = 0
    var v_inc277: Int32 = 0
    var v_inc329: Int32 = 0
    var v_inc332: Int32 = 0
    var v_inc98: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_j_3: Int32 = 0
    var v_j_4: Int32 = 0
    var v_lo_0: Int32 = 0
    var v_lo_1: Int32 = 0
    var v_sub304: Float = 0
    var v_value143: Float = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            watch_llvm_memset_p0_i32(v_p, 0, 52, false)
            let v_eighth_octave_lines: Int32 = (v_gi)
            let v_value8: Int32 = load(v_eighth_octave_lines, Int32.self)
            let v_eighth_octave_lines1: Int32 = (v_p) &+ (36)
            store(v_eighth_octave_lines1, Int32(v_value8))
            let v_eighth_octave_lines2: Int32 = (v_gi)
            let v_value12: Int32 = load(v_eighth_octave_lines2, Int32.self)
            let v_conv: Float = Float(v_value12)
            let v_mul: Float = v_conv * Float(bitPattern: 1090519040)
            let v_conv3: Double = Double(v_mul)
            let v_value16: Double = watch_llvm_log_f64(v_conv3)
            let v_value18: Double = watch_llvm_log_f64(Double(bitPattern: 4611686018427387904))
            let v_div: Double = v_value16 / v_value18
            let v_value20: Double = watch_llvm_rint_f64(v_div)
            let v_sub: Double = v_value20 - Double(bitPattern: 4607182418800017408)
            let v_conv4: Int32 = truncateInteger(v_sub, Int32.self)
            let v_shiftoc: Int32 = (v_p) &+ (32)
            store(v_shiftoc, Int32(v_conv4))
            let v_conv5: Float = Float(v_rate)
            let v_mul6: Float = Float(bitPattern: 1048576000) * v_conv5
            let v_conv7: Double = Double(v_mul6)
            let v_mul8: Double = v_conv7 * Double(bitPattern: 4602678819172646912)
            let v_conv9: Double = Double(v_n)
            let v_div10: Double = v_mul8 / v_conv9
            let v_value32: Double = watch_llvm_log_f64(v_div10)
            let v_mul11: Double = v_value32 * Double(bitPattern: 4609176139934466048)
            let v_sub12: Double = v_mul11 - Double(bitPattern: 4618402894159282176)
            let v_shiftoc13: Int32 = (v_p) &+ (32)
            let v_value36: Int32 = load(v_shiftoc13, Int32.self)
            let v_add: Int32 = v_value36 &+ 1
            let v_shl: Int32 = 1 << v_add
            let v_conv14: Double = Double(v_shl)
            let v_mul15: Double = v_sub12 * v_conv14
            let v_eighth_octave_lines16: Int32 = (v_gi)
            let v_value42: Int32 = load(v_eighth_octave_lines16, Int32.self)
            let v_conv17: Double = Double(v_value42)
            let v_sub18: Double = v_mul15 - v_conv17
            let v_conv19: Int32 = truncateInteger(v_sub18, Int32.self)
            let v_firstoc: Int32 = (v_p) &+ (28)
            store(v_firstoc, Int32(v_conv19))
            let v_conv20: Float = Float(v_n)
            let v_add21: Float = v_conv20 + Float(bitPattern: 1048576000)
            let v_conv22: Float = Float(v_rate)
            let v_mul23: Float = v_add21 * v_conv22
            let v_conv24: Double = Double(v_mul23)
            let v_mul25: Double = v_conv24 * Double(bitPattern: 4602678819172646912)
            let v_conv26: Double = Double(v_n)
            let v_div27: Double = v_mul25 / v_conv26
            let v_value56: Double = watch_llvm_log_f64(v_div27)
            let v_mul28: Double = v_value56 * Double(bitPattern: 4609176139934466048)
            let v_sub29: Double = v_mul28 - Double(bitPattern: 4618402894159282176)
            let v_shiftoc30: Int32 = (v_p) &+ (32)
            let v_value60: Int32 = load(v_shiftoc30, Int32.self)
            let v_add31: Int32 = v_value60 &+ 1
            let v_shl32: Int32 = 1 << v_add31
            let v_conv33: Double = Double(v_shl32)
            let v_mul34: Double = v_sub29 * v_conv33
            let v_add35: Double = v_mul34 + Double(bitPattern: 4602678819172646912)
            let v_conv36: Int32 = truncateInteger(v_add35, Int32.self)
            let v_firstoc37: Int32 = (v_p) &+ (28)
            let v_value68: Int32 = load(v_firstoc37, Int32.self)
            let v_sub38: Int32 = v_conv36 &- v_value68
            let v_add39: Int32 = v_sub38 &+ 1
            let v_total_octave_lines: Int32 = (v_p) &+ (40)
            store(v_total_octave_lines, Int32(v_add39))
            let v_mul40: Int32 = v_n &* 4
            let v_call: Int32 = watch_malloc(v_mul40)
            let v_ath: Int32 = (v_p) &+ (16)
            store(v_ath, Int32(v_call))
            let v_mul41: Int32 = v_n &* 4
            let v_call42: Int32 = watch_malloc(v_mul41)
            let v_octave: Int32 = (v_p) &+ (20)
            store(v_octave, Int32(v_call42))
            let v_mul43: Int32 = v_n &* 4
            let v_call44: Int32 = watch_malloc(v_mul43)
            let v_bark: Int32 = (v_p) &+ (24)
            store(v_bark, Int32(v_call44))
            let v_vi45: Int32 = (v_p) &+ (4)
            store(v_vi45, Int32(v_vi))
            let v_n46: Int32 = (v_p)
            store(v_n46, Int32(v_n))
            let v_rate47: Int32 = (v_p) &+ (44)
            store(v_rate47, Int32(v_rate))
            let v_m_val: Int32 = (v_p) &+ (48)
            store(v_m_val, Float(Float(bitPattern: 1065353216)))
            let v_cmp: Bool = v_rate < 26000
            if v_cmp {
                block = 1
                continue
            }
            block = 2
            continue
        case 1: // if.then
            let v_m_val49: Int32 = (v_p) &+ (48)
            store(v_m_val49, Float(Float(bitPattern: 0)))
            block = 6
            continue
        case 2: // if.else
            let v_cmp50: Bool = v_rate < 38000
            if v_cmp50 {
                block = 3
                continue
            }
            block = 4
            continue
        case 3: // if.then52
            let v_m_val53: Int32 = (v_p) &+ (48)
            store(v_m_val53, Float(Float(bitPattern: 1064346583)))
            block = 6
            continue
        case 4: // if.else54
            let v_cmp55: Bool = v_rate > 46000
            if v_cmp55 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // if.then57
            let v_m_val58: Int32 = (v_p) &+ (48)
            store(v_m_val58, Float(Float(bitPattern: 1067660083)))
            block = 6
            continue
        case 6: // if.end60
            (v_j_0, v_i_0) = (0, 0)
            block = 7
            continue
        case 7: // for.cond
            let v_cmp61: Bool = v_i_0 < 87
            if v_cmp61 {
                block = 8
                continue
            }
            v_j_3 = v_j_0
            block = 13
            continue
        case 8: // for.body
            let v_add63: Int32 = v_i_0 &+ 1
            let v_conv64: Double = Double(v_add63)
            let v_mul65: Double = v_conv64 * Double(bitPattern: 4593671619917905920)
            let v_sub66: Double = v_mul65 - Double(bitPattern: 4611686018427387904)
            let v_add67: Double = v_sub66 + Double(bitPattern: 4618402894159282176)
            let v_mul68: Double = v_add67 * Double(bitPattern: 4604418532719984640)
            let v_value133: Double = watch_llvm_exp_f64(v_mul68)
            let v_mul69: Double = v_value133 * Double(bitPattern: 4611686018427387904)
            let v_conv70: Double = Double(v_n)
            let v_mul71: Double = v_mul69 * v_conv70
            let v_conv72: Double = Double(v_rate)
            let v_div73: Double = v_mul71 / v_conv72
            let v_value140: Double = watch_llvm_rint_f64(v_div73)
            v_conv74 = truncateInteger(v_value140, Int32.self)
            let v_arrayidx: Int32 = (watchTableBase + 1112) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value143 = load(v_arrayidx, Float.self)
            let v_cmp75: Bool = v_j_0 < v_conv74
            if v_cmp75 {
                block = 9
                continue
            }
            v_j_2 = v_j_0
            block = 12
            continue
        case 9: // if.then77
            let v_add78: Int32 = v_i_0 &+ 1
            let v_arrayidx79: Int32 = (watchTableBase + 1112) &+ (Int32(truncatingIfNeeded: v_add78) &* 4)
            let v_value149: Float = load(v_arrayidx79, Float.self)
            let v_sub80: Float = v_value149 - v_value143
            let v_sub81: Int32 = v_conv74 &- v_j_0
            let v_conv82: Float = Float(v_sub81)
            v_div83 = v_sub80 / v_conv82
            (v_base_0, v_j_1) = (v_value143, v_j_0)
            block = 10
            continue
        case 10: // for.cond84
            let v_cmp85: Bool = v_j_1 < v_conv74
            let v_cmp87: Bool = v_j_1 < v_n
            let v_spec_select: Bool = v_cmp85 ? v_cmp87 : false
            if v_spec_select {
                block = 11
                continue
            }
            v_j_2 = v_j_1
            block = 12
            continue
        case 11: // for.body89
            let v_conv90: Double = Double(v_base_0)
            let v_add91: Double = v_conv90 + Double(bitPattern: 4636737291354636288)
            let v_conv92: Float = Float(v_add91)
            let v_ath93: Int32 = (v_p) &+ (16)
            let v_value169: Int32 = load(v_ath93, Int32.self)
            let v_arrayidx94: Int32 = (v_value169) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx94, Float(v_conv92))
            v_add95 = v_base_0 + v_div83
            v_inc = v_j_1 &+ 1
            (v_base_0, v_j_1) = (v_add95, v_inc)
            block = 10
            continue
        case 12: // for.inc97
            v_inc98 = v_i_0 &+ 1
            (v_j_0, v_i_0) = (v_j_2, v_inc98)
            block = 7
            continue
        case 13: // for.cond100
            let v_cmp101: Bool = v_j_3 < v_n
            if v_cmp101 {
                block = 14
                continue
            }
            (v_hi_0, v_lo_0, v_i_1) = (1, -99, 0)
            block = 15
            continue
        case 14: // for.body103
            let v_ath104: Int32 = (v_p) &+ (16)
            let v_value181: Int32 = load(v_ath104, Int32.self)
            let v_sub105: Int32 = v_j_3 &- 1
            let v_arrayidx106: Int32 = (v_value181) &+ (Int32(truncatingIfNeeded: v_sub105) &* 4)
            let v_value184: Float = load(v_arrayidx106, Float.self)
            let v_ath107: Int32 = (v_p) &+ (16)
            let v_value186: Int32 = load(v_ath107, Int32.self)
            let v_arrayidx108: Int32 = (v_value186) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            store(v_arrayidx108, Float(v_value184))
            v_inc110 = v_j_3 &+ 1
            v_j_3 = v_inc110
            block = 13
            continue
        case 15: // for.cond112
            let v_cmp113: Bool = v_i_1 < v_n
            if v_cmp113 {
                block = 16
                continue
            }
            v_i_2 = 0
            block = 26
            continue
        case 16: // for.body115
            let v_mul117: Int32 = 2 &* v_n
            let v_div118: Int32 = v_rate / v_mul117
            let v_mul119: Int32 = v_div118 &* v_i_1
            let v_conv120: Float = Float(v_mul119)
            let v_mul121: Float = Float(bitPattern: 977403023) * v_conv120
            let v_conv122: Double = Double(v_mul121)
            let v_value207: Double = watch_llvm_atan_f64(v_conv122)
            let v_mul123: Double = Double(bitPattern: 4623564262659325952) * v_value207
            let v_mul124: Int32 = 2 &* v_n
            let v_div125: Int32 = v_rate / v_mul124
            let v_mul126: Int32 = v_div125 &* v_i_1
            let v_mul127: Int32 = 2 &* v_n
            let v_div128: Int32 = v_rate / v_mul127
            let v_mul129: Int32 = v_div128 &* v_i_1
            let v_mul130: Int32 = v_mul126 &* v_mul129
            let v_conv131: Float = Float(v_mul130)
            let v_mul132: Float = v_conv131 * Float(bitPattern: 849275374)
            let v_conv133: Double = Double(v_mul132)
            let v_value220: Double = watch_llvm_atan_f64(v_conv133)
            let v_mul134: Double = Double(bitPattern: 4612226450404147200) * v_value220
            let v_add135: Double = v_mul123 + v_mul134
            let v_mul136: Int32 = 2 &* v_n
            let v_div137: Int32 = v_rate / v_mul136
            let v_mul138: Int32 = v_div137 &* v_i_1
            let v_conv139: Float = Float(v_mul138)
            let v_mul140: Float = Float(bitPattern: 953267991) * v_conv139
            let v_conv141: Double = Double(v_mul140)
            let v_add142: Double = v_add135 + v_conv141
            v_conv143 = Float(v_add142)
            v_lo_1 = v_lo_0
            block = 17
            continue
        case 17: // for.cond144
            let v_noisewindowlomin: Int32 = (v_vi) &+ (120)
            let v_value236: Int32 = load(v_noisewindowlomin, Int32.self)
            let v_add145: Int32 = v_lo_1 &+ v_value236
            let v_cmp146: Bool = v_add145 < v_i_1
            if v_cmp146 {
                block = 18
                continue
            }
            block = 20
            continue
        case 18: // land.rhs148
            let v_mul149: Int32 = 2 &* v_n
            let v_div150: Int32 = v_rate / v_mul149
            let v_mul151: Int32 = v_div150 &* v_lo_1
            let v_conv152: Float = Float(v_mul151)
            let v_mul153: Float = Float(bitPattern: 977403023) * v_conv152
            let v_conv154: Double = Double(v_mul153)
            let v_value248: Double = watch_llvm_atan_f64(v_conv154)
            let v_mul155: Double = Double(bitPattern: 4623564262659325952) * v_value248
            let v_mul156: Int32 = 2 &* v_n
            let v_div157: Int32 = v_rate / v_mul156
            let v_mul158: Int32 = v_div157 &* v_lo_1
            let v_mul159: Int32 = 2 &* v_n
            let v_div160: Int32 = v_rate / v_mul159
            let v_mul161: Int32 = v_div160 &* v_lo_1
            let v_mul162: Int32 = v_mul158 &* v_mul161
            let v_conv163: Float = Float(v_mul162)
            let v_mul164: Float = v_conv163 * Float(bitPattern: 849275374)
            let v_conv165: Double = Double(v_mul164)
            let v_value260: Double = watch_llvm_atan_f64(v_conv165)
            let v_mul166: Double = Double(bitPattern: 4612226450404147200) * v_value260
            let v_add167: Double = v_mul155 + v_mul166
            let v_mul168: Int32 = 2 &* v_n
            let v_div169: Int32 = v_rate / v_mul168
            let v_mul170: Int32 = v_div169 &* v_lo_1
            let v_conv171: Float = Float(v_mul170)
            let v_mul172: Float = Float(bitPattern: 953267991) * v_conv171
            let v_conv173: Double = Double(v_mul172)
            let v_add174: Double = v_add167 + v_conv173
            let v_noisewindowlo: Int32 = (v_vi) &+ (112)
            let v_value271: Float = load(v_noisewindowlo, Float.self)
            let v_sub175: Float = v_conv143 - v_value271
            let v_conv176: Double = Double(v_sub175)
            let v_cmp177: Bool = v_add174 < v_conv176
            if v_cmp177 {
                block = 19
                continue
            }
            block = 20
            continue
        case 19: // for.inc181
            v_inc182 = v_lo_1 &+ 1
            v_lo_1 = v_inc182
            block = 17
            continue
        case 20: // for.end183
            v_hi_1 = v_hi_0
            block = 21
            continue
        case 21: // for.cond184
            let v_cmp185: Bool = v_hi_1 <= v_n
            if v_cmp185 {
                block = 22
                continue
            }
            block = 25
            continue
        case 22: // land.rhs187
            let v_noisewindowhimin: Int32 = (v_vi) &+ (124)
            let v_value285: Int32 = load(v_noisewindowhimin, Int32.self)
            let v_add188: Int32 = v_i_1 &+ v_value285
            let v_cmp189: Bool = v_hi_1 < v_add188
            if v_cmp189 {
                block = 24
                continue
            }
            block = 23
            continue
        case 23: // lor.rhs
            let v_mul191: Int32 = 2 &* v_n
            let v_div192: Int32 = v_rate / v_mul191
            let v_mul193: Int32 = v_div192 &* v_hi_1
            let v_conv194: Float = Float(v_mul193)
            let v_mul195: Float = Float(bitPattern: 977403023) * v_conv194
            let v_conv196: Double = Double(v_mul195)
            let v_value296: Double = watch_llvm_atan_f64(v_conv196)
            let v_mul197: Double = Double(bitPattern: 4623564262659325952) * v_value296
            let v_mul198: Int32 = 2 &* v_n
            let v_div199: Int32 = v_rate / v_mul198
            let v_mul200: Int32 = v_div199 &* v_hi_1
            let v_mul201: Int32 = 2 &* v_n
            let v_div202: Int32 = v_rate / v_mul201
            let v_mul203: Int32 = v_div202 &* v_hi_1
            let v_mul204: Int32 = v_mul200 &* v_mul203
            let v_conv205: Float = Float(v_mul204)
            let v_mul206: Float = v_conv205 * Float(bitPattern: 849275374)
            let v_conv207: Double = Double(v_mul206)
            let v_value308: Double = watch_llvm_atan_f64(v_conv207)
            let v_mul208: Double = Double(bitPattern: 4612226450404147200) * v_value308
            let v_add209: Double = v_mul197 + v_mul208
            let v_mul210: Int32 = 2 &* v_n
            let v_div211: Int32 = v_rate / v_mul210
            let v_mul212: Int32 = v_div211 &* v_hi_1
            let v_conv213: Float = Float(v_mul212)
            let v_mul214: Float = Float(bitPattern: 953267991) * v_conv213
            let v_conv215: Double = Double(v_mul214)
            let v_add216: Double = v_add209 + v_conv215
            let v_noisewindowhi: Int32 = (v_vi) &+ (116)
            let v_value319: Float = load(v_noisewindowhi, Float.self)
            let v_add217: Float = v_conv143 + v_value319
            let v_conv218: Double = Double(v_add217)
            let v_cmp219: Bool = v_add216 < v_conv218
            if v_cmp219 {
                block = 24
                continue
            }
            block = 25
            continue
        case 24: // for.inc223
            v_inc224 = v_hi_1 &+ 1
            v_hi_1 = v_inc224
            block = 21
            continue
        case 25: // for.end225
            let v_sub226: Int32 = v_lo_1 &- 1
            let v_shl227: Int32 = v_sub226 << 16
            let v_sub228: Int32 = v_hi_1 &- 1
            let v_add229: Int32 = v_shl227 &+ v_sub228
            let v_bark230: Int32 = (v_p) &+ (24)
            let v_value330: Int32 = load(v_bark230, Int32.self)
            let v_arrayidx231: Int32 = (v_value330) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx231, Int32(v_add229))
            v_inc233 = v_i_1 &+ 1
            (v_hi_0, v_lo_0, v_i_1) = (v_hi_1, v_lo_1, v_inc233)
            block = 15
            continue
        case 26: // for.cond235
            let v_cmp236: Bool = v_i_2 < v_n
            if v_cmp236 {
                block = 27
                continue
            }
            block = 28
            continue
        case 27: // for.body238
            let v_conv239: Float = Float(v_i_2)
            let v_add240: Float = v_conv239 + Float(bitPattern: 1048576000)
            let v_conv241: Double = Double(v_add240)
            let v_mul242: Double = v_conv241 * Double(bitPattern: 4602678819172646912)
            let v_conv243: Double = Double(v_rate)
            let v_mul244: Double = v_mul242 * v_conv243
            let v_conv245: Double = Double(v_n)
            let v_div246: Double = v_mul244 / v_conv245
            let v_value348: Double = watch_llvm_log_f64(v_div246)
            let v_mul247: Double = v_value348 * Double(bitPattern: 4609176139934466048)
            let v_sub248: Double = v_mul247 - Double(bitPattern: 4618402894159282176)
            let v_shiftoc249: Int32 = (v_p) &+ (32)
            let v_value352: Int32 = load(v_shiftoc249, Int32.self)
            let v_add250: Int32 = v_value352 &+ 1
            let v_shl251: Int32 = 1 << v_add250
            let v_conv252: Double = Double(v_shl251)
            let v_mul253: Double = v_sub248 * v_conv252
            let v_add254: Double = v_mul253 + Double(bitPattern: 4602678819172646912)
            let v_conv255: Int32 = truncateInteger(v_add254, Int32.self)
            let v_octave256: Int32 = (v_p) &+ (20)
            let v_value360: Int32 = load(v_octave256, Int32.self)
            let v_arrayidx257: Int32 = (v_value360) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx257, Int32(v_conv255))
            v_inc259 = v_i_2 &+ 1
            v_i_2 = v_inc259
            block = 26
            continue
        case 28: // for.end260
            let v_toneatt: Int32 = (v_vi) &+ (36)
            let v_arraydecay: Int32 = (v_toneatt)
            let v_conv261: Double = Double(v_rate)
            let v_mul262: Double = v_conv261 * Double(bitPattern: 4602678819172646912)
            let v_conv263: Double = Double(v_n)
            let v_div264: Double = v_mul262 / v_conv263
            let v_conv265: Float = Float(v_div264)
            let v_tone_centerboost: Int32 = (v_vi) &+ (24)
            let v_value372: Float = load(v_tone_centerboost, Float.self)
            let v_tone_decay: Int32 = (v_vi) &+ (28)
            let v_value374: Float = load(v_tone_decay, Float.self)
            let v_call266: Int32 = watch_setup_tone_curves(v_arraydecay, v_conv265, v_n, v_value372, v_value374)
            let v_tonecurves: Int32 = (v_p) &+ (8)
            store(v_tonecurves, Int32(v_call266))
            let v_call267: Int32 = watch_malloc(12)
            let v_noiseoffset: Int32 = (v_p) &+ (12)
            store(v_noiseoffset, Int32(v_call267))
            v_i_3 = 0
            block = 29
            continue
        case 29: // for.cond268
            let v_cmp269: Bool = v_i_3 < 3
            if v_cmp269 {
                block = 30
                continue
            }
            v_i_4 = 0
            block = 31
            continue
        case 30: // for.body271
            let v_mul272: Int32 = v_n &* 4
            let v_call273: Int32 = watch_malloc(v_mul272)
            let v_noiseoffset274: Int32 = (v_p) &+ (12)
            let v_value393: Int32 = load(v_noiseoffset274, Int32.self)
            let v_arrayidx275: Int32 = (v_value393) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx275, Int32(v_call273))
            v_inc277 = v_i_3 &+ 1
            v_i_3 = v_inc277
            block = 29
            continue
        case 31: // for.cond279
            let v_cmp280: Bool = v_i_4 < v_n
            if v_cmp280 {
                block = 32
                continue
            }
            block = 36
            continue
        case 32: // for.body282
            let v_conv283: Double = Double(v_i_4)
            let v_add284: Double = v_conv283 + Double(bitPattern: 4602678819172646912)
            let v_conv285: Double = Double(v_rate)
            let v_mul286: Double = v_add284 * v_conv285
            let v_conv287: Double = Double(v_n)
            let v_mul288: Double = Double(bitPattern: 4611686018427387904) * v_conv287
            let v_div289: Double = v_mul286 / v_mul288
            let v_value411: Double = watch_llvm_log_f64(v_div289)
            let v_mul290: Double = v_value411 * Double(bitPattern: 4609176139934466048)
            let v_sub291: Double = v_mul290 - Double(bitPattern: 4618402894159282176)
            let v_mul292: Double = v_sub291 * Double(bitPattern: 4611686018427387904)
            let v_conv293: Float = Float(v_mul292)
            let v_cmp294: Bool = v_conv293 < Float(bitPattern: 0)
            let v_halfoc_0: Float = v_cmp294 ? Float(bitPattern: 0) : v_conv293
            let v_cmp298: Bool = v_halfoc_0 >= Float(bitPattern: 1098907648)
            let v_halfoc_1: Float = v_cmp298 ? Float(bitPattern: 1098907648) : v_halfoc_0
            v_conv302 = truncateInteger(v_halfoc_1, Int32.self)
            let v_conv303: Float = Float(v_conv302)
            v_sub304 = v_halfoc_1 - v_conv303
            v_j_4 = 0
            block = 33
            continue
        case 33: // for.cond305
            let v_cmp306: Bool = v_j_4 < 3
            if v_cmp306 {
                block = 34
                continue
            }
            block = 35
            continue
        case 34: // for.body308
            let v_vi309: Int32 = (v_p) &+ (4)
            let v_value431: Int32 = load(v_vi309, Int32.self)
            let v_noiseoff: Int32 = (v_value431) &+ (132)
            let v_arrayidx310: Int32 = (v_noiseoff) &+ (Int32(truncatingIfNeeded: v_j_4) &* 68)
            let v_arrayidx311: Int32 = (v_arrayidx310) &+ (Int32(truncatingIfNeeded: v_conv302) &* 4)
            let v_value435: Float = load(v_arrayidx311, Float.self)
            let v_conv312: Double = Double(v_value435)
            let v_conv313: Double = Double(v_sub304)
            let v_sub314: Double = Double(bitPattern: 4607182418800017408) - v_conv313
            let v_mul315: Double = v_conv312 * v_sub314
            let v_vi316: Int32 = (v_p) &+ (4)
            let v_value441: Int32 = load(v_vi316, Int32.self)
            let v_noiseoff317: Int32 = (v_value441) &+ (132)
            let v_arrayidx318: Int32 = (v_noiseoff317) &+ (Int32(truncatingIfNeeded: v_j_4) &* 68)
            let v_add319: Int32 = v_conv302 &+ 1
            let v_arrayidx320: Int32 = (v_arrayidx318) &+ (Int32(truncatingIfNeeded: v_add319) &* 4)
            let v_value446: Float = load(v_arrayidx320, Float.self)
            let v_mul321: Float = v_value446 * v_sub304
            let v_conv322: Double = Double(v_mul321)
            let v_add323: Double = v_mul315 + v_conv322
            let v_conv324: Float = Float(v_add323)
            let v_noiseoffset325: Int32 = (v_p) &+ (12)
            let v_value452: Int32 = load(v_noiseoffset325, Int32.self)
            let v_arrayidx326: Int32 = (v_value452) &+ (Int32(truncatingIfNeeded: v_j_4) &* 4)
            let v_value454: Int32 = load(v_arrayidx326, Int32.self)
            let v_arrayidx327: Int32 = (v_value454) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx327, Float(v_conv324))
            v_inc329 = v_j_4 &+ 1
            v_j_4 = v_inc329
            block = 33
            continue
        case 35: // for.inc331
            v_inc332 = v_i_4 &+ 1
            v_i_4 = v_inc332
            block = 31
            continue
        case 36: // for.end333
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__vp_tonemask(_ v_p: Int32, _ v_logfft: Int32, _ v_logmask: Int32, _ v_global_specmax: Float, _ v_local_specmax: Float) -> Void {
    var v_add: Float = 0
    var v_att_0: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc14: Int32 = 0
    var v_value10: Int32 = 0
    var v_value41: Float = 0
    var v_value6: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_n1: Int32 = (v_p)
    v_value6 = load(v_n1, Int32.self)
    let v_total_octave_lines: Int32 = (v_p) &+ (40)
    let v_value8: Int32 = load(v_total_octave_lines, Int32.self)
    let v_mul: Int32 = 4 &* v_value8
    v_value10 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    let v_vi: Int32 = (v_p) &+ (4)
    let v_value12: Int32 = load(v_vi, Int32.self)
    let v_ath_adjatt: Int32 = (v_value12) &+ (4)
    let v_value14: Float = load(v_ath_adjatt, Float.self)
    v_add = v_local_specmax + v_value14
    v_i_0 = 0
    loop1: while true {
        let v_total_octave_lines2: Int32 = (v_p) &+ (40)
        let v_value23: Int32 = load(v_total_octave_lines2, Int32.self)
        let v_cmp: Bool = v_i_0 < v_value23
        if v_cmp {
            let v_arrayidx: Int32 = (v_value10) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx, Float(Float(bitPattern: 3323739136)))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    let v_vi3: Int32 = (v_p) &+ (4)
    let v_value31: Int32 = load(v_vi3, Int32.self)
    let v_ath_maxatt: Int32 = (v_value31) &+ (8)
    let v_value33: Float = load(v_ath_maxatt, Float.self)
    let v_cmp4: Bool = v_add < v_value33
    if v_cmp4 {
        let v_vi5: Int32 = (v_p) &+ (4)
        let v_value39: Int32 = load(v_vi5, Int32.self)
        let v_ath_maxatt6: Int32 = (v_value39) &+ (8)
        v_value41 = load(v_ath_maxatt6, Float.self)
        v_att_0 = v_value41
    } else {
        v_att_0 = v_add
    }
    v_i_1 = 0
    loop6: while true {
        let v_cmp8: Bool = v_i_1 < v_value6
        if v_cmp8 {
            let v_ath: Int32 = (v_p) &+ (16)
            let v_value53: Int32 = load(v_ath, Int32.self)
            let v_arrayidx10: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value55: Float = load(v_arrayidx10, Float.self)
            let v_add11: Float = v_value55 + v_att_0
            let v_arrayidx12: Int32 = (v_logmask) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx12, Float(v_add11))
            v_inc14 = v_i_1 &+ 1
            v_i_1 = v_inc14
            continue loop6
        } else {
            break loop6
        }
    }
    let v_tonecurves: Int32 = (v_p) &+ (8)
    let v_value61: Int32 = load(v_tonecurves, Int32.self)
    watch_seed_loop(v_p, v_value61, v_logfft, v_logmask, v_value10, v_global_specmax)
    watch_max_seeds(v_p, v_value10, v_logmask)
    return
}

func watch_apsort(_ v_a: Int32, _ v_b: Int32) -> Int32 {
    let v_value2: Int32 = load(v_a, Int32.self)
    let v_value3: Float = load(v_value2, Float.self)
    let v_value4: Int32 = load(v_b, Int32.self)
    let v_value5: Float = load(v_value4, Float.self)
    let v_cmp: Bool = v_value3 < v_value5
    let v_conv: Int32 = v_cmp ? 1 : 0
    let v_cmp1: Bool = v_value3 > v_value5
    let v_conv2: Int32 = v_cmp1 ? 1 : 0
    let v_sub: Int32 = v_conv &- v_conv2
    return v_sub
}

func watch_attenuate_curve(_ v_c: Int32, _ v_att: Float) -> Void {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 56
        if v_cmp {
            let v_arrayidx: Int32 = (v_c) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value12: Float = load(v_arrayidx, Float.self)
            let v_add: Float = v_value12 + v_att
            store(v_arrayidx, Float(v_add))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_bark_noise_hybridmp(_ v_n: Int32, _ v_b: Int32, _ v_f: Int32, _ v_noise: Int32, _ v_offset: Float, _ v_fixed: Int32) -> Void {
    var v_A_0: Float = 0
    var v_A_1: Float = 0
    var v_A_2: Float = 0
    var v_A_3: Float = 0
    var v_B_0: Float = 0
    var v_B_1: Float = 0
    var v_B_2: Float = 0
    var v_B_3: Float = 0
    var v_D_0: Float = 0
    var v_D_1: Float = 0
    var v_D_2: Float = 0
    var v_D_3: Float = 0
    var v_add11: Float = 0
    var v_add154: Float = 0
    var v_add171: Float = 0
    var v_add182: Int32 = 0
    var v_add234: Float = 0
    var v_add241: Int32 = 0
    var v_add26: Float = 0
    var v_add28: Float = 0
    var v_add288: Float = 0
    var v_add307: Float = 0
    var v_add31: Float = 0
    var v_add33: Float = 0
    var v_add36: Float = 0
    var v_add42: Float = 0
    var v_add8: Float = 0
    var v_add9: Float = 0
    var v_add98: Float = 0
    var v_and: Int32 = 0
    var v_and107: Int32 = 0
    var v_div223: Float = 0
    var v_div277: Float = 0
    var v_div296: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_i_6: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc153: Int32 = 0
    var v_inc170: Int32 = 0
    var v_inc233: Int32 = 0
    var v_inc287: Int32 = 0
    var v_inc306: Int32 = 0
    var v_inc97: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr105: Int32 = 0
    var v_sub136: Float = 0
    var v_sub139: Float = 0
    var v_sub142: Float = 0
    var v_sub183: Int32 = 0
    var v_sub214: Float = 0
    var v_sub217: Float = 0
    var v_sub220: Float = 0
    var v_sub242: Int32 = 0
    var v_sub268: Float = 0
    var v_sub271: Float = 0
    var v_sub274: Float = 0
    var v_sub81: Float = 0
    var v_sub84: Float = 0
    var v_sub87: Float = 0
    var v_tN_0: Float = 0
    var v_tX_0: Float = 0
    var v_tXX_0: Float = 0
    var v_tXY_0: Float = 0
    var v_tY_0: Float = 0
    var v_value11: Int32 = 0
    var v_value13: Int32 = 0
    var v_value15: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    var v_x_0: Float = 0
    var v_x_1: Float = 0
    var v_x_2: Float = 0
    var v_x_3: Float = 0
    var v_x_4: Float = 0
    var v_x_5: Float = 0
    var v_x_6: Float = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_mul: Int32 = v_n &* 4
    v_value7 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    let v_mul1: Int32 = v_n &* 4
    v_value9 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul1)))
    let v_mul2: Int32 = v_n &* 4
    v_value11 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul2)))
    let v_mul3: Int32 = v_n &* 4
    v_value13 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul3)))
    let v_mul4: Int32 = v_n &* 4
    v_value15 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul4)))
    let v_arrayidx: Int32 = (v_f)
    let v_value17: Float = load(v_arrayidx, Float.self)
    let v_add: Float = v_value17 + v_offset
    let v_cmp: Bool = v_add < Float(bitPattern: 1065353216)
    let v_y_0: Float = v_cmp ? Float(bitPattern: 1065353216) : v_add
    let v_mul5: Float = v_y_0 * v_y_0
    let v_conv: Double = Double(v_mul5)
    let v_mul6: Double = v_conv * Double(bitPattern: 4602678819172646912)
    let v_conv7: Float = Float(v_mul6)
    v_add8 = Float(bitPattern: 0) + v_conv7
    v_add9 = Float(bitPattern: 0) + v_conv7
    let v_mul10: Float = v_conv7 * v_y_0
    v_add11 = Float(bitPattern: 0) + v_mul10
    let v_arrayidx12: Int32 = (v_value7)
    store(v_arrayidx12, Float(v_add8))
    let v_arrayidx13: Int32 = (v_value9)
    store(v_arrayidx13, Float(v_add9))
    let v_arrayidx14: Int32 = (v_value11)
    store(v_arrayidx14, Float(Float(bitPattern: 0)))
    let v_arrayidx15: Int32 = (v_value13)
    store(v_arrayidx15, Float(v_add11))
    let v_arrayidx16: Int32 = (v_value15)
    store(v_arrayidx16, Float(Float(bitPattern: 0)))
    (v_tN_0, v_tX_0, v_tXX_0, v_tY_0, v_tXY_0, v_i_0, v_x_0) = (v_add8, v_add9, Float(bitPattern: 0), v_add11, Float(bitPattern: 0), 1, Float(bitPattern: 1065353216))
    loop1: while true {
        let v_cmp17: Bool = v_i_0 < v_n
        if v_cmp17 {
            let v_arrayidx19: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value61: Float = load(v_arrayidx19, Float.self)
            let v_add20: Float = v_value61 + v_offset
            let v_cmp21: Bool = v_add20 < Float(bitPattern: 1065353216)
            let v_y_1: Float = v_cmp21 ? Float(bitPattern: 1065353216) : v_add20
            let v_mul25: Float = v_y_1 * v_y_1
            v_add26 = v_tN_0 + v_mul25
            let v_mul27: Float = v_mul25 * v_x_0
            v_add28 = v_tX_0 + v_mul27
            let v_mul29: Float = v_mul25 * v_x_0
            let v_mul30: Float = v_mul29 * v_x_0
            v_add31 = v_tXX_0 + v_mul30
            let v_mul32: Float = v_mul25 * v_y_1
            v_add33 = v_tY_0 + v_mul32
            let v_mul34: Float = v_mul25 * v_x_0
            let v_mul35: Float = v_mul34 * v_y_1
            v_add36 = v_tXY_0 + v_mul35
            let v_arrayidx37: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx37, Float(v_add26))
            let v_arrayidx38: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx38, Float(v_add28))
            let v_arrayidx39: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx39, Float(v_add31))
            let v_arrayidx40: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx40, Float(v_add33))
            let v_arrayidx41: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx41, Float(v_add36))
            v_inc = v_i_0 &+ 1
            v_add42 = v_x_0 + Float(bitPattern: 1065353216)
            (v_tN_0, v_tX_0, v_tXX_0, v_tY_0, v_tXY_0, v_i_0, v_x_0) = (v_add26, v_add28, v_add31, v_add33, v_add36, v_inc, v_add42)
            continue loop1
        } else {
            (v_i_1, v_A_0, v_B_0, v_D_0, v_x_1) = (0, Float(bitPattern: 0), Float(bitPattern: 0), Float(bitPattern: 1065353216), Float(bitPattern: 0))
            break loop1
        }
    }
    loop3: while true {
        let v_cmp44: Bool = v_i_1 < v_n
        if v_cmp44 {
            let v_arrayidx47: Int32 = (v_b) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value99: Int32 = load(v_arrayidx47, Int32.self)
            v_shr = v_value99 >> 16
            let v_arrayidx48: Int32 = (v_b) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value102: Int32 = load(v_arrayidx48, Int32.self)
            v_and = v_value102 & 65535
            let v_cmp49: Bool = v_shr >= 0
            let v_sub: Int32 = 0 &- v_shr
            let v_cmp51: Bool = v_sub >= v_n
            let v_or_cond: Bool = v_cmp49 ? true : v_cmp51
            let v_cmp55: Bool = v_and >= v_n
            let v_or_cond292: Bool = v_or_cond ? true : v_cmp55
            if v_or_cond292 {
                break loop3
            } else {
                let v_arrayidx59: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_and) &* 4)
                let v_value112: Float = load(v_arrayidx59, Float.self)
                let v_sub60: Int32 = 0 &- v_shr
                let v_arrayidx61: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_sub60) &* 4)
                let v_value115: Float = load(v_arrayidx61, Float.self)
                let v_add62: Float = v_value112 + v_value115
                let v_arrayidx63: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_and) &* 4)
                let v_value118: Float = load(v_arrayidx63, Float.self)
                let v_sub64: Int32 = 0 &- v_shr
                let v_arrayidx65: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_sub64) &* 4)
                let v_value121: Float = load(v_arrayidx65, Float.self)
                let v_sub66: Float = v_value118 - v_value121
                let v_arrayidx67: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_and) &* 4)
                let v_value124: Float = load(v_arrayidx67, Float.self)
                let v_sub68: Int32 = 0 &- v_shr
                let v_arrayidx69: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_sub68) &* 4)
                let v_value127: Float = load(v_arrayidx69, Float.self)
                let v_add70: Float = v_value124 + v_value127
                let v_arrayidx71: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_and) &* 4)
                let v_value130: Float = load(v_arrayidx71, Float.self)
                let v_sub72: Int32 = 0 &- v_shr
                let v_arrayidx73: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_sub72) &* 4)
                let v_value133: Float = load(v_arrayidx73, Float.self)
                let v_add74: Float = v_value130 + v_value133
                let v_arrayidx75: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_and) &* 4)
                let v_value136: Float = load(v_arrayidx75, Float.self)
                let v_sub76: Int32 = 0 &- v_shr
                let v_arrayidx77: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_sub76) &* 4)
                let v_value139: Float = load(v_arrayidx77, Float.self)
                let v_sub78: Float = v_value136 - v_value139
                let v_mul79: Float = v_add74 * v_add70
                let v_mul80: Float = v_sub66 * v_sub78
                v_sub81 = v_mul79 - v_mul80
                let v_mul82: Float = v_add62 * v_sub78
                let v_mul83: Float = v_sub66 * v_add74
                v_sub84 = v_mul82 - v_mul83
                let v_mul85: Float = v_add62 * v_add70
                let v_mul86: Float = v_sub66 * v_sub66
                v_sub87 = v_mul85 - v_mul86
                let v_mul88: Float = v_x_1 * v_sub84
                let v_add89: Float = v_sub81 + v_mul88
                let v_div: Float = v_add89 / v_sub87
                let v_cmp90: Bool = v_div < Float(bitPattern: 0)
                let v_R_0: Float = v_cmp90 ? Float(bitPattern: 0) : v_div
                let v_sub94: Float = v_R_0 - v_offset
                let v_arrayidx95: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                store(v_arrayidx95, Float(v_sub94))
                v_inc97 = v_i_1 &+ 1
                v_add98 = v_x_1 + Float(bitPattern: 1065353216)
                (v_i_1, v_A_0, v_B_0, v_D_0, v_x_1) = (v_inc97, v_sub81, v_sub84, v_sub87, v_add98)
                continue loop3
            }
        } else {
            break loop3
        }
    }
    (v_i_2, v_A_1, v_B_1, v_D_1, v_x_2) = (v_i_1, v_A_0, v_B_0, v_D_0, v_x_1)
    loop7: while true {
        let v_cmp101: Bool = v_i_2 < v_n
        if v_cmp101 {
            let v_arrayidx104: Int32 = (v_b) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value174: Int32 = load(v_arrayidx104, Int32.self)
            v_shr105 = v_value174 >> 16
            let v_arrayidx106: Int32 = (v_b) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value177: Int32 = load(v_arrayidx106, Int32.self)
            v_and107 = v_value177 & 65535
            let v_cmp108: Bool = v_shr105 < 0
            let v_cmp111: Bool = v_shr105 >= v_n
            let v_or_cond291: Bool = v_cmp108 || v_cmp111
            let v_cmp115: Bool = v_and107 >= v_n
            let v_or_cond293: Bool = v_or_cond291 ? true : v_cmp115
            if v_or_cond293 {
                break loop7
            } else {
                let v_arrayidx119: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_and107) &* 4)
                let v_value186: Float = load(v_arrayidx119, Float.self)
                let v_arrayidx120: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_shr105) &* 4)
                let v_value188: Float = load(v_arrayidx120, Float.self)
                let v_sub121: Float = v_value186 - v_value188
                let v_arrayidx122: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_and107) &* 4)
                let v_value191: Float = load(v_arrayidx122, Float.self)
                let v_arrayidx123: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_shr105) &* 4)
                let v_value193: Float = load(v_arrayidx123, Float.self)
                let v_sub124: Float = v_value191 - v_value193
                let v_arrayidx125: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_and107) &* 4)
                let v_value196: Float = load(v_arrayidx125, Float.self)
                let v_arrayidx126: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_shr105) &* 4)
                let v_value198: Float = load(v_arrayidx126, Float.self)
                let v_sub127: Float = v_value196 - v_value198
                let v_arrayidx128: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_and107) &* 4)
                let v_value201: Float = load(v_arrayidx128, Float.self)
                let v_arrayidx129: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_shr105) &* 4)
                let v_value203: Float = load(v_arrayidx129, Float.self)
                let v_sub130: Float = v_value201 - v_value203
                let v_arrayidx131: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_and107) &* 4)
                let v_value206: Float = load(v_arrayidx131, Float.self)
                let v_arrayidx132: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_shr105) &* 4)
                let v_value208: Float = load(v_arrayidx132, Float.self)
                let v_sub133: Float = v_value206 - v_value208
                let v_mul134: Float = v_sub130 * v_sub127
                let v_mul135: Float = v_sub124 * v_sub133
                v_sub136 = v_mul134 - v_mul135
                let v_mul137: Float = v_sub121 * v_sub133
                let v_mul138: Float = v_sub124 * v_sub130
                v_sub139 = v_mul137 - v_mul138
                let v_mul140: Float = v_sub121 * v_sub127
                let v_mul141: Float = v_sub124 * v_sub124
                v_sub142 = v_mul140 - v_mul141
                let v_mul143: Float = v_x_2 * v_sub139
                let v_add144: Float = v_sub136 + v_mul143
                let v_div145: Float = v_add144 / v_sub142
                let v_cmp146: Bool = v_div145 < Float(bitPattern: 0)
                let v_R_1: Float = v_cmp146 ? Float(bitPattern: 0) : v_div145
                let v_sub150: Float = v_R_1 - v_offset
                let v_arrayidx151: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                store(v_arrayidx151, Float(v_sub150))
                v_inc153 = v_i_2 &+ 1
                v_add154 = v_x_2 + Float(bitPattern: 1065353216)
                (v_i_2, v_A_1, v_B_1, v_D_1, v_x_2) = (v_inc153, v_sub136, v_sub139, v_sub142, v_add154)
                continue loop7
            }
        } else {
            break loop7
        }
    }
    (v_i_3, v_x_3) = (v_i_2, v_x_2)
    loop11: while true {
        let v_cmp157: Bool = v_i_3 < v_n
        if v_cmp157 {
            let v_mul160: Float = v_x_3 * v_B_1
            let v_add161: Float = v_A_1 + v_mul160
            let v_div162: Float = v_add161 / v_D_1
            let v_cmp163: Bool = v_div162 < Float(bitPattern: 0)
            let v_R_2: Float = v_cmp163 ? Float(bitPattern: 0) : v_div162
            let v_sub167: Float = v_R_2 - v_offset
            let v_arrayidx168: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx168, Float(v_sub167))
            v_inc170 = v_i_3 &+ 1
            v_add171 = v_x_3 + Float(bitPattern: 1065353216)
            (v_i_3, v_x_3) = (v_inc170, v_add171)
            continue loop11
        } else {
            break loop11
        }
    }
    let v_cmp173: Bool = v_fixed <= 0
    if v_cmp173 {
    } else {
        (v_i_4, v_A_2, v_B_2, v_D_2, v_x_4) = (0, v_A_1, v_B_1, v_D_1, Float(bitPattern: 0))
        loop14: while true {
            let v_cmp178: Bool = v_i_4 < v_n
            if v_cmp178 {
                let v_div181: Int32 = v_fixed / 2
                v_add182 = v_i_4 &+ v_div181
                v_sub183 = v_add182 &- v_fixed
                let v_cmp184: Bool = v_add182 >= v_n
                let v_cmp188: Bool = v_sub183 >= 0
                let v_or_cond294: Bool = v_cmp184 ? true : v_cmp188
                if v_or_cond294 {
                    break loop14
                } else {
                    let v_arrayidx192: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_add182) &* 4)
                    let v_value272: Float = load(v_arrayidx192, Float.self)
                    let v_sub193: Int32 = 0 &- v_sub183
                    let v_arrayidx194: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_sub193) &* 4)
                    let v_value275: Float = load(v_arrayidx194, Float.self)
                    let v_add195: Float = v_value272 + v_value275
                    let v_arrayidx196: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_add182) &* 4)
                    let v_value278: Float = load(v_arrayidx196, Float.self)
                    let v_sub197: Int32 = 0 &- v_sub183
                    let v_arrayidx198: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_sub197) &* 4)
                    let v_value281: Float = load(v_arrayidx198, Float.self)
                    let v_sub199: Float = v_value278 - v_value281
                    let v_arrayidx200: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_add182) &* 4)
                    let v_value284: Float = load(v_arrayidx200, Float.self)
                    let v_sub201: Int32 = 0 &- v_sub183
                    let v_arrayidx202: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_sub201) &* 4)
                    let v_value287: Float = load(v_arrayidx202, Float.self)
                    let v_add203: Float = v_value284 + v_value287
                    let v_arrayidx204: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_add182) &* 4)
                    let v_value290: Float = load(v_arrayidx204, Float.self)
                    let v_sub205: Int32 = 0 &- v_sub183
                    let v_arrayidx206: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_sub205) &* 4)
                    let v_value293: Float = load(v_arrayidx206, Float.self)
                    let v_add207: Float = v_value290 + v_value293
                    let v_arrayidx208: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_add182) &* 4)
                    let v_value296: Float = load(v_arrayidx208, Float.self)
                    let v_sub209: Int32 = 0 &- v_sub183
                    let v_arrayidx210: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_sub209) &* 4)
                    let v_value299: Float = load(v_arrayidx210, Float.self)
                    let v_sub211: Float = v_value296 - v_value299
                    let v_mul212: Float = v_add207 * v_add203
                    let v_mul213: Float = v_sub199 * v_sub211
                    v_sub214 = v_mul212 - v_mul213
                    let v_mul215: Float = v_add195 * v_sub211
                    let v_mul216: Float = v_sub199 * v_add207
                    v_sub217 = v_mul215 - v_mul216
                    let v_mul218: Float = v_add195 * v_add203
                    let v_mul219: Float = v_sub199 * v_sub199
                    v_sub220 = v_mul218 - v_mul219
                    let v_mul221: Float = v_x_4 * v_sub217
                    let v_add222: Float = v_sub214 + v_mul221
                    v_div223 = v_add222 / v_sub220
                    let v_sub224: Float = v_div223 - v_offset
                    let v_arrayidx225: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
                    let v_value312: Float = load(v_arrayidx225, Float.self)
                    let v_cmp226: Bool = v_sub224 < v_value312
                    if v_cmp226 {
                        let v_sub229: Float = v_div223 - v_offset
                        let v_arrayidx230: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
                        store(v_arrayidx230, Float(v_sub229))
                    } else {
                    }
                    v_inc233 = v_i_4 &+ 1
                    v_add234 = v_x_4 + Float(bitPattern: 1065353216)
                    (v_i_4, v_A_2, v_B_2, v_D_2, v_x_4) = (v_inc233, v_sub214, v_sub217, v_sub220, v_add234)
                    continue loop14
                }
            } else {
                break loop14
            }
        }
        (v_i_5, v_A_3, v_B_3, v_D_3, v_x_5) = (v_i_4, v_A_2, v_B_2, v_D_2, v_x_4)
        loop20: while true {
            let v_cmp237: Bool = v_i_5 < v_n
            if v_cmp237 {
                let v_div240: Int32 = v_fixed / 2
                v_add241 = v_i_5 &+ v_div240
                v_sub242 = v_add241 &- v_fixed
                let v_cmp243: Bool = v_add241 >= v_n
                let v_cmp247: Bool = v_sub242 < 0
                let v_or_cond295: Bool = v_cmp243 ? true : v_cmp247
                if v_or_cond295 {
                    break loop20
                } else {
                    let v_arrayidx251: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_add241) &* 4)
                    let v_value347: Float = load(v_arrayidx251, Float.self)
                    let v_arrayidx252: Int32 = (v_value7) &+ (Int32(truncatingIfNeeded: v_sub242) &* 4)
                    let v_value349: Float = load(v_arrayidx252, Float.self)
                    let v_sub253: Float = v_value347 - v_value349
                    let v_arrayidx254: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_add241) &* 4)
                    let v_value352: Float = load(v_arrayidx254, Float.self)
                    let v_arrayidx255: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_sub242) &* 4)
                    let v_value354: Float = load(v_arrayidx255, Float.self)
                    let v_sub256: Float = v_value352 - v_value354
                    let v_arrayidx257: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_add241) &* 4)
                    let v_value357: Float = load(v_arrayidx257, Float.self)
                    let v_arrayidx258: Int32 = (v_value11) &+ (Int32(truncatingIfNeeded: v_sub242) &* 4)
                    let v_value359: Float = load(v_arrayidx258, Float.self)
                    let v_sub259: Float = v_value357 - v_value359
                    let v_arrayidx260: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_add241) &* 4)
                    let v_value362: Float = load(v_arrayidx260, Float.self)
                    let v_arrayidx261: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_sub242) &* 4)
                    let v_value364: Float = load(v_arrayidx261, Float.self)
                    let v_sub262: Float = v_value362 - v_value364
                    let v_arrayidx263: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_add241) &* 4)
                    let v_value367: Float = load(v_arrayidx263, Float.self)
                    let v_arrayidx264: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_sub242) &* 4)
                    let v_value369: Float = load(v_arrayidx264, Float.self)
                    let v_sub265: Float = v_value367 - v_value369
                    let v_mul266: Float = v_sub262 * v_sub259
                    let v_mul267: Float = v_sub256 * v_sub265
                    v_sub268 = v_mul266 - v_mul267
                    let v_mul269: Float = v_sub253 * v_sub265
                    let v_mul270: Float = v_sub256 * v_sub262
                    v_sub271 = v_mul269 - v_mul270
                    let v_mul272: Float = v_sub253 * v_sub259
                    let v_mul273: Float = v_sub256 * v_sub256
                    v_sub274 = v_mul272 - v_mul273
                    let v_mul275: Float = v_x_5 * v_sub271
                    let v_add276: Float = v_sub268 + v_mul275
                    v_div277 = v_add276 / v_sub274
                    let v_sub278: Float = v_div277 - v_offset
                    let v_arrayidx279: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
                    let v_value382: Float = load(v_arrayidx279, Float.self)
                    let v_cmp280: Bool = v_sub278 < v_value382
                    if v_cmp280 {
                        let v_sub283: Float = v_div277 - v_offset
                        let v_arrayidx284: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
                        store(v_arrayidx284, Float(v_sub283))
                    } else {
                    }
                    v_inc287 = v_i_5 &+ 1
                    v_add288 = v_x_5 + Float(bitPattern: 1065353216)
                    (v_i_5, v_A_3, v_B_3, v_D_3, v_x_5) = (v_inc287, v_sub268, v_sub271, v_sub274, v_add288)
                    continue loop20
                }
            } else {
                break loop20
            }
        }
        (v_i_6, v_x_6) = (v_i_5, v_x_5)
        loop26: while true {
            let v_cmp291: Bool = v_i_6 < v_n
            if v_cmp291 {
                let v_mul294: Float = v_x_6 * v_B_3
                let v_add295: Float = v_A_3 + v_mul294
                v_div296 = v_add295 / v_D_3
                let v_sub297: Float = v_div296 - v_offset
                let v_arrayidx298: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
                let v_value406: Float = load(v_arrayidx298, Float.self)
                let v_cmp299: Bool = v_sub297 < v_value406
                if v_cmp299 {
                    let v_sub302: Float = v_div296 - v_offset
                    let v_arrayidx303: Int32 = (v_noise) &+ (Int32(truncatingIfNeeded: v_i_6) &* 4)
                    store(v_arrayidx303, Float(v_sub302))
                } else {
                }
                v_inc306 = v_i_6 &+ 1
                v_add307 = v_x_6 + Float(bitPattern: 1065353216)
                (v_i_6, v_x_6) = (v_inc306, v_add307)
                continue loop26
            } else {
                break loop26
            }
        }
    }
    return
}

func watch_flag_lossless(_ v_limit: Int32, _ v_prepoint: Float, _ v_postpoint: Float, _ v_mdct: Int32, _ v_floor: Int32, _ v_flag: Int32, _ v_i: Int32, _ v_jn: Int32) -> Void {
    var v_inc: Int32 = 0
    var v_j_0: Int32 = 0
    v_j_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_j_0 < v_jn
        if v_cmp {
            let v_sub: Int32 = v_limit &- v_i
            let v_cmp1: Bool = v_j_0 >= v_sub
            let v_postpoint_prepoint: Float = v_cmp1 ? v_postpoint : v_prepoint
            let v_arrayidx: Int32 = (v_mdct) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value22: Float = load(v_arrayidx, Float.self)
            let v_conv: Double = Double(v_value22)
            let v_value24: Double = watch_llvm_fabs_f64(v_conv)
            let v_arrayidx2: Int32 = (v_floor) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value27: Float = load(v_arrayidx2, Float.self)
            let v_conv3: Double = Double(v_value27)
            let v_div: Double = v_value24 / v_conv3
            let v_conv4: Float = Float(v_div)
            let v_cmp5: Bool = v_conv4 < v_postpoint_prepoint
            if v_cmp5 {
                let v_arrayidx7: Int32 = (v_flag) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                store(v_arrayidx7, Int32(0))
            } else {
                let v_arrayidx8: Int32 = (v_flag) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                store(v_arrayidx8, Int32(1))
            }
            v_inc = v_j_0 &+ 1
            v_j_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_max_curve(_ v_c: Int32, _ v_c2: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 56
        if v_cmp {
            let v_arrayidx: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value13: Float = load(v_arrayidx, Float.self)
            let v_arrayidx1: Int32 = (v_c) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value15: Float = load(v_arrayidx1, Float.self)
            let v_cmp2: Bool = v_value13 > v_value15
            if v_cmp2 {
                let v_arrayidx3: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value20: Float = load(v_arrayidx3, Float.self)
                let v_arrayidx4: Int32 = (v_c) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                store(v_arrayidx4, Float(v_value20))
            } else {
            }
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_max_seeds(_ v_p: Int32, _ v_seed: Int32, _ v_flr: Int32) -> Void {
    var v_add29: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc40: Int32 = 0
    var v_inc56: Int32 = 0
    var v_linpos_0: Int32 = 0
    var v_linpos_1: Int32 = 0
    var v_linpos_2: Int32 = 0
    var v_minV_0: Float = 0
    var v_minV_1: Float = 0
    var v_minV_2: Float = 0
    var v_pos_0: Int32 = 0
    var v_pos_1: Int32 = 0
    var v_sub1: Int32 = 0
    var v_sub12: Int32 = 0
    var v_value126: Float = 0
    var v_value34: Float = 0
    var v_value60: Float = 0
    var v_value90: Float = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_total_octave_lines: Int32 = (v_p) &+ (40)
            let v_value4: Int32 = load(v_total_octave_lines, Int32.self)
            let v_eighth_octave_lines: Int32 = (v_p) &+ (36)
            let v_value6: Int32 = load(v_eighth_octave_lines, Int32.self)
            watch_seed_chase(v_seed, v_value6, v_value4)
            let v_octave: Int32 = (v_p) &+ (20)
            let v_value10: Int32 = load(v_octave, Int32.self)
            let v_arrayidx: Int32 = (v_value10)
            let v_value12: Int32 = load(v_arrayidx, Int32.self)
            let v_firstoc: Int32 = (v_p) &+ (28)
            let v_value14: Int32 = load(v_firstoc, Int32.self)
            let v_sub: Int32 = v_value12 &- v_value14
            let v_shr: Int32 = v_value6 >> 1
            v_sub1 = v_sub &- v_shr
            (v_pos_0, v_linpos_0) = (v_sub1, 0)
            block = 1
            continue
        case 1: // while.cond
            let v_add: Int32 = v_linpos_0 &+ 1
            let v_n2: Int32 = (v_p)
            let v_value28: Int32 = load(v_n2, Int32.self)
            let v_cmp: Bool = v_add < v_value28
            if v_cmp {
                block = 2
                continue
            }
            block = 18
            continue
        case 2: // while.body
            let v_arrayidx3: Int32 = (v_seed) &+ (Int32(truncatingIfNeeded: v_pos_0) &* 4)
            v_value34 = load(v_arrayidx3, Float.self)
            let v_octave4: Int32 = (v_p) &+ (20)
            let v_value36: Int32 = load(v_octave4, Int32.self)
            let v_arrayidx5: Int32 = (v_value36) &+ (Int32(truncatingIfNeeded: v_linpos_0) &* 4)
            let v_value38: Int32 = load(v_arrayidx5, Int32.self)
            let v_octave6: Int32 = (v_p) &+ (20)
            let v_value40: Int32 = load(v_octave6, Int32.self)
            let v_add7: Int32 = v_linpos_0 &+ 1
            let v_arrayidx8: Int32 = (v_value40) &+ (Int32(truncatingIfNeeded: v_add7) &* 4)
            let v_value43: Int32 = load(v_arrayidx8, Int32.self)
            let v_add9: Int32 = v_value38 &+ v_value43
            let v_shr10: Int32 = v_add9 >> 1
            let v_firstoc11: Int32 = (v_p) &+ (28)
            let v_value47: Int32 = load(v_firstoc11, Int32.self)
            v_sub12 = v_shr10 &- v_value47
            let v_vi: Int32 = (v_p) &+ (4)
            let v_value50: Int32 = load(v_vi, Int32.self)
            let v_tone_abs_limit: Int32 = (v_value50) &+ (32)
            let v_value52: Float = load(v_tone_abs_limit, Float.self)
            let v_cmp13: Bool = v_value34 > v_value52
            if v_cmp13 {
                block = 3
                continue
            }
            v_minV_0 = v_value34
            block = 4
            continue
        case 3: // if.then
            let v_vi14: Int32 = (v_p) &+ (4)
            let v_value58: Int32 = load(v_vi14, Int32.self)
            let v_tone_abs_limit15: Int32 = (v_value58) &+ (32)
            v_value60 = load(v_tone_abs_limit15, Float.self)
            v_minV_0 = v_value60
            block = 4
            continue
        case 4: // if.end
            (v_pos_1, v_minV_1) = (v_pos_0, v_minV_0)
            block = 5
            continue
        case 5: // while.cond16
            let v_add17: Int32 = v_pos_1 &+ 1
            let v_cmp18: Bool = v_add17 <= v_sub12
            if v_cmp18 {
                block = 6
                continue
            }
            block = 11
            continue
        case 6: // while.body19
            v_inc = v_pos_1 &+ 1
            let v_arrayidx20: Int32 = (v_seed) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
            let v_value75: Float = load(v_arrayidx20, Float.self)
            let v_cmp21: Bool = v_value75 > Float(bitPattern: 3323739136)
            if v_cmp21 {
                block = 7
                continue
            }
            block = 8
            continue
        case 7: // land.lhs.true
            let v_arrayidx22: Int32 = (v_seed) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
            let v_value81: Float = load(v_arrayidx22, Float.self)
            let v_cmp23: Bool = v_value81 < v_minV_1
            let v_cmp24: Bool = v_minV_1 == Float(bitPattern: 3323739136)
            let v_or_cond: Bool = v_cmp23 || v_cmp24
            if v_or_cond {
                block = 9
                continue
            }
            v_minV_2 = v_minV_1
            block = 10
            continue
        case 8: // lor.lhs.false
            let v_cmp24_old: Bool = v_minV_1 == Float(bitPattern: 3323739136)
            if v_cmp24_old {
                block = 9
                continue
            }
            v_minV_2 = v_minV_1
            block = 10
            continue
        case 9: // if.then25
            let v_arrayidx26: Int32 = (v_seed) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
            v_value90 = load(v_arrayidx26, Float.self)
            v_minV_2 = v_value90
            block = 10
            continue
        case 10: // if.end27
            (v_pos_1, v_minV_1) = (v_inc, v_minV_2)
            block = 5
            continue
        case 11: // while.end
            let v_firstoc28: Int32 = (v_p) &+ (28)
            let v_value94: Int32 = load(v_firstoc28, Int32.self)
            v_add29 = v_pos_1 &+ v_value94
            v_linpos_1 = v_linpos_0
            block = 12
            continue
        case 12: // for.cond
            let v_n30: Int32 = (v_p)
            let v_value101: Int32 = load(v_n30, Int32.self)
            let v_cmp31: Bool = v_linpos_1 < v_value101
            if v_cmp31 {
                block = 13
                continue
            }
            block = 17
            continue
        case 13: // land.rhs
            let v_octave32: Int32 = (v_p) &+ (20)
            let v_value106: Int32 = load(v_octave32, Int32.self)
            let v_arrayidx33: Int32 = (v_value106) &+ (Int32(truncatingIfNeeded: v_linpos_1) &* 4)
            let v_value108: Int32 = load(v_arrayidx33, Int32.self)
            let v_cmp34: Bool = v_value108 <= v_add29
            if v_cmp34 {
                block = 14
                continue
            }
            block = 17
            continue
        case 14: // for.body
            let v_arrayidx35: Int32 = (v_flr) &+ (Int32(truncatingIfNeeded: v_linpos_1) &* 4)
            let v_value113: Float = load(v_arrayidx35, Float.self)
            let v_cmp36: Bool = v_value113 < v_minV_1
            if v_cmp36 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then37
            let v_arrayidx38: Int32 = (v_flr) &+ (Int32(truncatingIfNeeded: v_linpos_1) &* 4)
            store(v_arrayidx38, Float(v_minV_1))
            block = 16
            continue
        case 16: // for.inc
            v_inc40 = v_linpos_1 &+ 1
            v_linpos_1 = v_inc40
            block = 12
            continue
        case 17: // for.end
            (v_pos_0, v_linpos_0) = (v_pos_1, v_linpos_1)
            block = 1
            continue
        case 18: // while.end41
            let v_total_octave_lines43: Int32 = (v_p) &+ (40)
            let v_value123: Int32 = load(v_total_octave_lines43, Int32.self)
            let v_sub44: Int32 = v_value123 &- 1
            let v_arrayidx45: Int32 = (v_seed) &+ (Int32(truncatingIfNeeded: v_sub44) &* 4)
            v_value126 = load(v_arrayidx45, Float.self)
            v_linpos_2 = v_linpos_0
            block = 19
            continue
        case 19: // for.cond46
            let v_n47: Int32 = (v_p)
            let v_value133: Int32 = load(v_n47, Int32.self)
            let v_cmp48: Bool = v_linpos_2 < v_value133
            if v_cmp48 {
                block = 20
                continue
            }
            block = 23
            continue
        case 20: // for.body49
            let v_arrayidx50: Int32 = (v_flr) &+ (Int32(truncatingIfNeeded: v_linpos_2) &* 4)
            let v_value139: Float = load(v_arrayidx50, Float.self)
            let v_cmp51: Bool = v_value139 < v_value126
            if v_cmp51 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // if.then52
            let v_arrayidx53: Int32 = (v_flr) &+ (Int32(truncatingIfNeeded: v_linpos_2) &* 4)
            store(v_arrayidx53, Float(v_value126))
            block = 22
            continue
        case 22: // for.inc55
            v_inc56 = v_linpos_2 &+ 1
            v_linpos_2 = v_inc56
            block = 19
            continue
        case 23: // for.end57
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_min_curve(_ v_c: Int32, _ v_c2: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 56
        if v_cmp {
            let v_arrayidx: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value13: Float = load(v_arrayidx, Float.self)
            let v_arrayidx1: Int32 = (v_c) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value15: Float = load(v_arrayidx1, Float.self)
            let v_cmp2: Bool = v_value13 < v_value15
            if v_cmp2 {
                let v_arrayidx3: Int32 = (v_c2) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value20: Float = load(v_arrayidx3, Float.self)
                let v_arrayidx4: Int32 = (v_c) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                store(v_arrayidx4, Float(v_value20))
            } else {
            }
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_noise_normalize(_ v_p: Int32, _ v_limit: Int32, _ v_r: Int32, _ v_q: Int32, _ v_f: Int32, _ v_flags: Int32, _ v_acc: Float, _ v_i: Int32, _ v_n: Int32, _ v_out: Int32) -> Float {
    var v_acc_addr_0: Float = 0
    var v_acc_addr_2: Float = 0
    var v_acc_addr_3: Float = 0
    var v_acc_addr_4: Float = 0
    var v_acc_addr_5: Float = 0
    var v_add: Float = 0
    var v_cond: Int32 = 0
    var v_count_0: Int32 = 0
    var v_count_2: Int32 = 0
    var v_div: Float = 0
    var v_div30: Float = 0
    var v_inc: Int32 = 0
    var v_inc39: Int32 = 0
    var v_inc65: Int32 = 0
    var v_inc89: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_sub: Int32 = 0
    var v_sub_ptr_div: Int32 = 0
    var v_sub81: Float = 0
    var v_value11: Int32 = 0
    var v_value13: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vi1: Int32 = (v_p) &+ (4)
            v_value11 = load(v_vi1, Int32.self)
            let v_mul: Int32 = v_n &* 4
            v_value13 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_normal_p: Int32 = (v_value11) &+ (500)
            let v_value15: Int32 = load(v_normal_p, Int32.self)
            let v_tobool: Bool = v_value15 != 0
            if v_tobool {
                block = 1
                continue
            }
            v_cond = v_n
            block = 2
            continue
        case 1: // cond.true
            let v_normal_start: Int32 = (v_value11) &+ (504)
            let v_value22: Int32 = load(v_normal_start, Int32.self)
            v_sub = v_value22 &- v_i
            v_cond = v_sub
            block = 2
            continue
        case 2: // cond.end
            let v_cmp: Bool = v_cond > v_n
            v_spec_select = v_cmp ? v_n : v_cond
            v_j_0 = 0
            block = 3
            continue
        case 3: // for.cond
            let v_cmp2: Bool = v_j_0 < v_spec_select
            if v_cmp2 {
                block = 4
                continue
            }
            (v_count_0, v_j_1, v_acc_addr_0) = (0, v_j_0, Float(bitPattern: 0))
            block = 10
            continue
        case 4: // for.body
            let v_tobool3: Bool = v_flags != 0
            if v_tobool3 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // lor.lhs.false
            let v_arrayidx: Int32 = (v_flags) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value42: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool4: Bool = v_value42 != 0
            if v_tobool4 {
                block = 9
                continue
            }
            block = 6
            continue
        case 6: // if.then5
            let v_arrayidx6: Int32 = (v_q) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value46: Float = load(v_arrayidx6, Float.self)
            let v_arrayidx7: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value48: Float = load(v_arrayidx7, Float.self)
            v_div = v_value46 / v_value48
            let v_arrayidx8: Int32 = (v_r) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value51: Float = load(v_arrayidx8, Float.self)
            let v_cmp9: Bool = v_value51 < Float(bitPattern: 0)
            if v_cmp9 {
                block = 7
                continue
            }
            block = 8
            continue
        case 7: // if.then10
            let v_conv: Double = Double(v_div)
            let v_value57: Double = watch_llvm_sqrt_f64(v_conv)
            let v_value59: Double = watch_llvm_rint_f64(v_value57)
            let v_fneg: Double = -(v_value59)
            let v_conv11: Int32 = truncateInteger(v_fneg, Int32.self)
            let v_arrayidx12: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx12, Int32(v_conv11))
            block = 9
            continue
        case 8: // if.else
            let v_conv13: Double = Double(v_div)
            let v_value67: Double = watch_llvm_sqrt_f64(v_conv13)
            let v_value68: Double = watch_llvm_rint_f64(v_value67)
            let v_conv14: Int32 = truncateInteger(v_value68, Int32.self)
            let v_arrayidx15: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx15, Int32(v_conv14))
            block = 9
            continue
        case 9: // for.inc
            v_inc = v_j_0 &+ 1
            v_j_0 = v_inc
            block = 3
            continue
        case 10: // for.cond18
            let v_cmp19: Bool = v_j_1 < v_n
            if v_cmp19 {
                block = 11
                continue
            }
            block = 21
            continue
        case 11: // for.body21
            let v_tobool22: Bool = v_flags != 0
            if v_tobool22 {
                block = 12
                continue
            }
            block = 13
            continue
        case 12: // lor.lhs.false23
            let v_arrayidx24: Int32 = (v_flags) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value90: Int32 = load(v_arrayidx24, Int32.self)
            let v_tobool25: Bool = v_value90 != 0
            if v_tobool25 {
                (v_count_2, v_acc_addr_2) = (v_count_0, v_acc_addr_0)
                block = 20
                continue
            }
            block = 13
            continue
        case 13: // if.then26
            let v_arrayidx28: Int32 = (v_q) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value94: Float = load(v_arrayidx28, Float.self)
            let v_arrayidx29: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value96: Float = load(v_arrayidx29, Float.self)
            v_div30 = v_value94 / v_value96
            let v_cmp31: Bool = v_div30 < Float(bitPattern: 1048576000)
            if v_cmp31 {
                block = 14
                continue
            }
            block = 16
            continue
        case 14: // land.lhs.true
            let v_tobool33: Bool = v_flags == 0
            let v_sub35: Int32 = v_limit &- v_i
            let v_cmp36: Bool = v_j_1 >= v_sub35
            let v_or_cond: Bool = v_tobool33 ? true : v_cmp36
            if v_or_cond {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then38
            v_add = v_acc_addr_0 + v_div30
            let v_add_ptr: Int32 = (v_q) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            v_inc39 = v_count_0 &+ 1
            let v_arrayidx40: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_count_0) &* 4)
            store(v_arrayidx40, Int32(v_add_ptr))
            (v_count_2, v_acc_addr_2) = (v_inc39, v_add)
            block = 20
            continue
        case 16: // if.else41
            let v_arrayidx42: Int32 = (v_r) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value115: Float = load(v_arrayidx42, Float.self)
            let v_cmp43: Bool = v_value115 < Float(bitPattern: 0)
            if v_cmp43 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // if.then45
            let v_conv46: Double = Double(v_div30)
            let v_value121: Double = watch_llvm_sqrt_f64(v_conv46)
            let v_value122: Double = watch_llvm_rint_f64(v_value121)
            let v_fneg47: Double = -(v_value122)
            let v_conv48: Int32 = truncateInteger(v_fneg47, Int32.self)
            let v_arrayidx49: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx49, Int32(v_conv48))
            block = 19
            continue
        case 18: // if.else50
            let v_conv51: Double = Double(v_div30)
            let v_value130: Double = watch_llvm_sqrt_f64(v_conv51)
            let v_value131: Double = watch_llvm_rint_f64(v_value130)
            let v_conv52: Int32 = truncateInteger(v_value131, Int32.self)
            let v_arrayidx53: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx53, Int32(v_conv52))
            block = 19
            continue
        case 19: // if.end54
            let v_arrayidx55: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value137: Int32 = load(v_arrayidx55, Int32.self)
            let v_arrayidx56: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value139: Int32 = load(v_arrayidx56, Int32.self)
            let v_mul57: Int32 = v_value137 &* v_value139
            let v_conv58: Float = Float(v_mul57)
            let v_arrayidx59: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value143: Float = load(v_arrayidx59, Float.self)
            let v_mul60: Float = v_conv58 * v_value143
            let v_arrayidx61: Int32 = (v_q) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx61, Float(v_mul60))
            (v_count_2, v_acc_addr_2) = (v_count_0, v_acc_addr_0)
            block = 20
            continue
        case 20: // for.inc64
            v_inc65 = v_j_1 &+ 1
            (v_count_0, v_j_1, v_acc_addr_0) = (v_count_2, v_inc65, v_acc_addr_2)
            block = 10
            continue
        case 21: // for.end66
            let v_tobool67: Bool = v_count_0 != 0
            if v_tobool67 {
                block = 22
                continue
            }
            v_acc_addr_5 = v_acc_addr_0
            block = 28
            continue
        case 22: // if.then68
            watch_qsort(v_value13, v_count_0, 4, Int32(truncatingIfNeeded: unsafeBitCast(watch_apsort as @convention(c) (Int32, Int32) -> Int32, to: Int.self)))
            (v_j_2, v_acc_addr_3) = (0, v_acc_addr_0)
            block = 23
            continue
        case 23: // for.cond69
            let v_cmp70: Bool = v_j_2 < v_count_0
            if v_cmp70 {
                block = 24
                continue
            }
            v_acc_addr_5 = v_acc_addr_3
            block = 28
            continue
        case 24: // for.body72
            let v_arrayidx73: Int32 = (v_value13) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value167: Int32 = load(v_arrayidx73, Int32.self)
            let v_sub_ptr_lhs_cast: Int32 = Int32(truncatingIfNeeded: v_value167)
            let v_sub_ptr_rhs_cast: Int32 = Int32(truncatingIfNeeded: v_q)
            let v_sub_ptr_sub: Int32 = v_sub_ptr_lhs_cast &- v_sub_ptr_rhs_cast
            v_sub_ptr_div = v_sub_ptr_sub / 4
            let v_conv74: Double = Double(v_acc_addr_3)
            let v_normal_thresh: Int32 = (v_value11) &+ (512)
            let v_value174: Double = load(v_normal_thresh, Double.self)
            let v_cmp75: Bool = v_conv74 >= v_value174
            if v_cmp75 {
                block = 25
                continue
            }
            block = 26
            continue
        case 25: // if.then77
            let v_arrayidx78: Int32 = (v_r) &+ (Int32(truncatingIfNeeded: v_sub_ptr_div) &* 4)
            let v_value180: Float = load(v_arrayidx78, Float.self)
            let v_call: Float = watch_unitnorm(v_value180)
            let v_conv79: Int32 = truncateInteger(v_call, Int32.self)
            let v_arrayidx80: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_sub_ptr_div) &* 4)
            store(v_arrayidx80, Int32(v_conv79))
            v_sub81 = v_acc_addr_3 - Float(bitPattern: 1065353216)
            let v_arrayidx82: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_sub_ptr_div) &* 4)
            let v_value188: Float = load(v_arrayidx82, Float.self)
            let v_arrayidx83: Int32 = (v_q) &+ (Int32(truncatingIfNeeded: v_sub_ptr_div) &* 4)
            store(v_arrayidx83, Float(v_value188))
            v_acc_addr_4 = v_sub81
            block = 27
            continue
        case 26: // if.else84
            let v_arrayidx85: Int32 = (v_out) &+ (Int32(truncatingIfNeeded: v_sub_ptr_div) &* 4)
            store(v_arrayidx85, Int32(0))
            let v_arrayidx86: Int32 = (v_q) &+ (Int32(truncatingIfNeeded: v_sub_ptr_div) &* 4)
            store(v_arrayidx86, Float(Float(bitPattern: 0)))
            v_acc_addr_4 = v_acc_addr_3
            block = 27
            continue
        case 27: // for.inc88
            v_inc89 = v_j_2 &+ 1
            (v_j_2, v_acc_addr_3) = (v_inc89, v_acc_addr_4)
            block = 23
            continue
        case 28: // if.end91
            return v_acc_addr_5
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_seed_chase(_ v_seeds: Int32, _ v_linesper: Int32, _ v_n: Int32) -> Void {
    var v_add53: Int32 = 0
    var v_dec: Int32 = 0
    var v_endpos_0: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc11: Int32 = 0
    var v_inc33: Int32 = 0
    var v_inc36: Int32 = 0
    var v_inc64: Int32 = 0
    var v_inc67: Int32 = 0
    var v_pos_0: Int32 = 0
    var v_pos_1: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_stack_0: Int32 = 0
    var v_stack_1: Int32 = 0
    var v_stack_3: Int32 = 0
    var v_value110: Int32 = 0
    var v_value4: Int32 = 0
    var v_value6: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_mul: Int32 = v_n &* 4
            v_value4 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_mul1: Int32 = v_n &* 4
            v_value6 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul1)))
            (v_stack_0, v_i_0) = (0, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_i_0 < v_n
            if v_cmp {
                block = 2
                continue
            }
            (v_pos_0, v_i_1) = (0, 0)
            block = 12
            continue
        case 2: // for.body
            let v_cmp2: Bool = v_stack_0 < 2
            if v_cmp2 {
                block = 3
                continue
            }
            v_stack_1 = v_stack_0
            block = 4
            continue
        case 3: // if.then
            let v_arrayidx: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_stack_0) &* 4)
            store(v_arrayidx, Int32(v_i_0))
            let v_arrayidx3: Int32 = (v_seeds) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value26: Float = load(v_arrayidx3, Float.self)
            v_inc = v_stack_0 &+ 1
            let v_arrayidx4: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_stack_0) &* 4)
            store(v_arrayidx4, Float(v_value26))
            v_stack_3 = v_inc
            block = 11
            continue
        case 4: // while.body
            let v_arrayidx5: Int32 = (v_seeds) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value35: Float = load(v_arrayidx5, Float.self)
            let v_sub: Int32 = v_stack_1 &- 1
            let v_arrayidx6: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            let v_value38: Float = load(v_arrayidx6, Float.self)
            let v_cmp7: Bool = v_value35 < v_value38
            if v_cmp7 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // if.then8
            let v_arrayidx9: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_stack_1) &* 4)
            store(v_arrayidx9, Int32(v_i_0))
            let v_arrayidx10: Int32 = (v_seeds) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value46: Float = load(v_arrayidx10, Float.self)
            v_inc11 = v_stack_1 &+ 1
            let v_arrayidx12: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_stack_1) &* 4)
            store(v_arrayidx12, Float(v_value46))
            v_stack_3 = v_inc11
            block = 11
            continue
        case 6: // if.else13
            let v_sub14: Int32 = v_stack_1 &- 1
            let v_arrayidx15: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_sub14) &* 4)
            let v_value53: Int32 = load(v_arrayidx15, Int32.self)
            let v_add: Int32 = v_value53 &+ v_linesper
            let v_cmp16: Bool = v_i_0 < v_add
            let v_cmp18: Bool = v_stack_1 > 1
            let v_or_cond: Bool = v_cmp16 && v_cmp18
            if v_or_cond {
                block = 7
                continue
            }
            block = 10
            continue
        case 7: // land.lhs.true
            let v_sub19: Int32 = v_stack_1 &- 1
            let v_arrayidx20: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_sub19) &* 4)
            let v_value63: Float = load(v_arrayidx20, Float.self)
            let v_sub21: Int32 = v_stack_1 &- 2
            let v_arrayidx22: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_sub21) &* 4)
            let v_value66: Float = load(v_arrayidx22, Float.self)
            let v_cmp23: Bool = v_value63 <= v_value66
            if v_cmp23 {
                block = 8
                continue
            }
            block = 10
            continue
        case 8: // land.lhs.true24
            let v_sub25: Int32 = v_stack_1 &- 2
            let v_arrayidx26: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_sub25) &* 4)
            let v_value72: Int32 = load(v_arrayidx26, Int32.self)
            let v_add27: Int32 = v_value72 &+ v_linesper
            let v_cmp28: Bool = v_i_0 < v_add27
            if v_cmp28 {
                block = 9
                continue
            }
            block = 10
            continue
        case 9: // if.then29
            v_dec = v_stack_1 &+ -1
            v_stack_1 = v_dec
            block = 4
            continue
        case 10: // if.end30
            let v_arrayidx31: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_stack_1) &* 4)
            store(v_arrayidx31, Int32(v_i_0))
            let v_arrayidx32: Int32 = (v_seeds) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value80: Float = load(v_arrayidx32, Float.self)
            v_inc33 = v_stack_1 &+ 1
            let v_arrayidx34: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_stack_1) &* 4)
            store(v_arrayidx34, Float(v_value80))
            v_stack_3 = v_inc33
            block = 11
            continue
        case 11: // for.inc
            v_inc36 = v_i_0 &+ 1
            (v_stack_0, v_i_0) = (v_stack_3, v_inc36)
            block = 1
            continue
        case 12: // for.cond37
            let v_cmp38: Bool = v_i_1 < v_stack_0
            if v_cmp38 {
                block = 13
                continue
            }
            block = 21
            continue
        case 13: // for.body39
            let v_sub40: Int32 = v_stack_0 &- 1
            let v_cmp41: Bool = v_i_1 < v_sub40
            if v_cmp41 {
                block = 14
                continue
            }
            block = 16
            continue
        case 14: // land.lhs.true42
            let v_add43: Int32 = v_i_1 &+ 1
            let v_arrayidx44: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_add43) &* 4)
            let v_value102: Float = load(v_arrayidx44, Float.self)
            let v_arrayidx45: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value104: Float = load(v_arrayidx45, Float.self)
            let v_cmp46: Bool = v_value102 > v_value104
            if v_cmp46 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then47
            let v_add48: Int32 = v_i_1 &+ 1
            let v_arrayidx49: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_add48) &* 4)
            v_value110 = load(v_arrayidx49, Int32.self)
            v_endpos_0 = v_value110
            block = 17
            continue
        case 16: // if.else50
            let v_arrayidx51: Int32 = (v_value4) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value114: Int32 = load(v_arrayidx51, Int32.self)
            let v_add52: Int32 = v_value114 &+ v_linesper
            v_add53 = v_add52 &+ 1
            v_endpos_0 = v_add53
            block = 17
            continue
        case 17: // if.end54
            let v_cmp55: Bool = v_endpos_0 > v_n
            v_spec_select = v_cmp55 ? v_n : v_endpos_0
            v_pos_1 = v_pos_0
            block = 18
            continue
        case 18: // for.cond58
            let v_cmp59: Bool = v_pos_1 < v_spec_select
            if v_cmp59 {
                block = 19
                continue
            }
            block = 20
            continue
        case 19: // for.body60
            let v_arrayidx61: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value128: Float = load(v_arrayidx61, Float.self)
            let v_arrayidx62: Int32 = (v_seeds) &+ (Int32(truncatingIfNeeded: v_pos_1) &* 4)
            store(v_arrayidx62, Float(v_value128))
            v_inc64 = v_pos_1 &+ 1
            v_pos_1 = v_inc64
            block = 18
            continue
        case 20: // for.inc66
            v_inc67 = v_i_1 &+ 1
            (v_pos_0, v_i_1) = (v_pos_1, v_inc67)
            block = 12
            continue
        case 21: // for.end68
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_seed_curve(_ v_seed: Int32, _ v_curves: Int32, _ v_amp: Float, _ v_oc: Int32, _ v_n: Int32, _ v_linesper: Int32, _ v_dBoffset: Float) -> Void {
    var v_add_ptr: Int32 = 0
    var v_add27: Float = 0
    var v_add34: Int32 = 0
    var v_conv10: Int32 = 0
    var v_conv19: Int32 = 0
    var v_conv21: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_seedptr_0: Int32 = 0
    let v_add: Float = v_amp + v_dBoffset
    let v_conv: Double = Double(v_add)
    let v_sub: Double = v_conv - Double(bitPattern: 4629137466983448576)
    let v_mul: Double = v_sub * Double(bitPattern: 4591870180174331904)
    let v_conv1: Int32 = truncateInteger(v_mul, Int32.self)
    let v_cmp: Bool = v_conv1 < 0
    let v__conv1: Int32 = v_cmp ? 0 : v_conv1
    let v_cmp3: Bool = v__conv1 > 7
    let v_cond8: Int32 = v_cmp3 ? 7 : v__conv1
    let v_arrayidx: Int32 = (v_curves) &+ (Int32(truncatingIfNeeded: v_cond8) &* 4)
    let v_value17: Int32 = load(v_arrayidx, Int32.self)
    v_add_ptr = (v_value17) &+ (8)
    let v_arrayidx9: Int32 = (v_value17) &+ (4)
    let v_value20: Float = load(v_arrayidx9, Float.self)
    v_conv10 = truncateInteger(v_value20, Int32.self)
    let v_conv11: Float = Float(v_oc)
    let v_arrayidx12: Int32 = (v_value17)
    let v_value24: Float = load(v_arrayidx12, Float.self)
    let v_sub13: Float = v_value24 - Float(bitPattern: 1098907648)
    let v_conv14: Float = Float(v_linesper)
    let v_mul15: Float = v_sub13 * v_conv14
    let v_add16: Float = v_conv11 + v_mul15
    let v_shr: Int32 = v_linesper >> 1
    let v_conv17: Float = Float(v_shr)
    let v_sub18: Float = v_add16 - v_conv17
    v_conv19 = truncateInteger(v_sub18, Int32.self)
    let v_arrayidx20: Int32 = (v_value17)
    let v_value34: Float = load(v_arrayidx20, Float.self)
    v_conv21 = truncateInteger(v_value34, Int32.self)
    (v_seedptr_0, v_i_0) = (v_conv19, v_conv21)
    loop1: while true {
        let v_cmp22: Bool = v_i_0 < v_conv10
        if v_cmp22 {
            let v_cmp24: Bool = v_seedptr_0 > 0
            if v_cmp24 {
                let v_arrayidx26: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value53: Float = load(v_arrayidx26, Float.self)
                v_add27 = v_amp + v_value53
                let v_arrayidx28: Int32 = (v_seed) &+ (Int32(truncatingIfNeeded: v_seedptr_0) &* 4)
                let v_value56: Float = load(v_arrayidx28, Float.self)
                let v_cmp29: Bool = v_value56 < v_add27
                if v_cmp29 {
                    let v_arrayidx32: Int32 = (v_seed) &+ (Int32(truncatingIfNeeded: v_seedptr_0) &* 4)
                    store(v_arrayidx32, Float(v_add27))
                } else {
                }
            } else {
            }
            v_add34 = v_seedptr_0 &+ v_linesper
            let v_cmp35: Bool = v_add34 >= v_n
            if v_cmp35 {
                break loop1
            } else {
                v_inc = v_i_0 &+ 1
                (v_seedptr_0, v_i_0) = (v_add34, v_inc)
                continue loop1
            }
        } else {
            break loop1
        }
    }
    return
}

func watch_seed_loop(_ v_p: Int32, _ v_curves: Int32, _ v_f: Int32, _ v_flr: Int32, _ v_seed: Int32, _ v_specmax: Float) -> Void {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc27: Int32 = 0
    var v_max_0: Float = 0
    var v_max_1: Float = 0
    var v_sub: Float = 0
    var v_value24: Float = 0
    var v_value28: Int32 = 0
    var v_value55: Float = 0
    var v_value9: Int32 = 0
    let v_vi1: Int32 = (v_p) &+ (4)
    let v_value7: Int32 = load(v_vi1, Int32.self)
    let v_n2: Int32 = (v_p)
    v_value9 = load(v_n2, Int32.self)
    let v_max_curve_dB: Int32 = (v_value7) &+ (496)
    let v_value11: Float = load(v_max_curve_dB, Float.self)
    v_sub = v_value11 - v_specmax
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_value9
        if v_cmp {
            let v_arrayidx: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value24 = load(v_arrayidx, Float.self)
            let v_octave: Int32 = (v_p) &+ (20)
            let v_value26: Int32 = load(v_octave, Int32.self)
            let v_arrayidx3: Int32 = (v_value26) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value28 = load(v_arrayidx3, Int32.self)
            (v_i_1, v_max_0) = (v_i_0, v_value24)
            loop3: while true {
                let v_add: Int32 = v_i_1 &+ 1
                let v_cmp4: Bool = v_add < v_value9
                if v_cmp4 {
                    let v_octave5: Int32 = (v_p) &+ (20)
                    let v_value42: Int32 = load(v_octave5, Int32.self)
                    let v_add6: Int32 = v_i_1 &+ 1
                    let v_arrayidx7: Int32 = (v_value42) &+ (Int32(truncatingIfNeeded: v_add6) &* 4)
                    let v_value45: Int32 = load(v_arrayidx7, Int32.self)
                    let v_cmp8: Bool = v_value45 == v_value28
                    if v_cmp8 {
                        v_inc = v_i_1 &+ 1
                        let v_arrayidx9: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
                        let v_value50: Float = load(v_arrayidx9, Float.self)
                        let v_cmp10: Bool = v_value50 > v_max_0
                        if v_cmp10 {
                            let v_arrayidx11: Int32 = (v_f) &+ (Int32(truncatingIfNeeded: v_inc) &* 4)
                            v_value55 = load(v_arrayidx11, Float.self)
                            v_max_1 = v_value55
                        } else {
                            v_max_1 = v_max_0
                        }
                        (v_i_1, v_max_0) = (v_inc, v_max_1)
                        continue loop3
                    } else {
                        break loop3
                    }
                } else {
                    break loop3
                }
            }
            let v_add12: Float = v_max_0 + Float(bitPattern: 1086324736)
            let v_arrayidx13: Int32 = (v_flr) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value60: Float = load(v_arrayidx13, Float.self)
            let v_cmp14: Bool = v_add12 > v_value60
            if v_cmp14 {
                let v_shiftoc: Int32 = (v_p) &+ (32)
                let v_value65: Int32 = load(v_shiftoc, Int32.self)
                let v_shr: Int32 = v_value28 >> v_value65
                let v_cmp16: Bool = v_shr >= 17
                let v_spec_select: Int32 = v_cmp16 ? 16 : v_shr
                let v_cmp19: Bool = v_spec_select < 0
                let v_oc_1: Int32 = v_cmp19 ? 0 : v_spec_select
                let v_arrayidx22: Int32 = (v_curves) &+ (Int32(truncatingIfNeeded: v_oc_1) &* 4)
                let v_value72: Int32 = load(v_arrayidx22, Int32.self)
                let v_octave23: Int32 = (v_p) &+ (20)
                let v_value74: Int32 = load(v_octave23, Int32.self)
                let v_arrayidx24: Int32 = (v_value74) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                let v_value76: Int32 = load(v_arrayidx24, Int32.self)
                let v_firstoc: Int32 = (v_p) &+ (28)
                let v_value78: Int32 = load(v_firstoc, Int32.self)
                let v_sub25: Int32 = v_value76 &- v_value78
                let v_total_octave_lines: Int32 = (v_p) &+ (40)
                let v_value81: Int32 = load(v_total_octave_lines, Int32.self)
                let v_eighth_octave_lines: Int32 = (v_p) &+ (36)
                let v_value83: Int32 = load(v_eighth_octave_lines, Int32.self)
                watch_seed_curve(v_seed, v_value72, v_max_0, v_sub25, v_value81, v_value83, v_sub)
            } else {
            }
            v_inc27 = v_i_1 &+ 1
            v_i_0 = v_inc27
            continue loop1
        } else {
            break loop1
        }
    }
    return
}

func watch_setup_tone_curves(_ v_curveatt_dB: Int32, _ v_binHz: Float, _ v_n: Int32, _ v_center_boost: Float, _ v_center_decay_rate: Float) -> Int32 {
    var v_add296: Int32 = 0
    var v_ath: Int32 = 0
    var v_athc: Int32 = 0
    var v_call: Int32 = 0
    var v_conv407: Int32 = 0
    var v_dec: Int32 = 0
    var v_hi_bin_1: Int32 = 0
    var v_hi_bin313_1: Int32 = 0
    var v_hi_curve_0: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc117: Int32 = 0
    var v_inc134: Int32 = 0
    var v_inc137: Int32 = 0
    var v_inc192: Int32 = 0
    var v_inc23: Int32 = 0
    var v_inc264: Int32 = 0
    var v_inc267: Int32 = 0
    var v_inc286: Int32 = 0
    var v_inc289: Int32 = 0
    var v_inc36: Int32 = 0
    var v_inc367: Int32 = 0
    var v_inc370: Int32 = 0
    var v_inc389: Int32 = 0
    var v_inc432: Int32 = 0
    var v_inc447: Int32 = 0
    var v_inc472: Int32 = 0
    var v_inc475: Int32 = 0
    var v_inc78: Int32 = 0
    var v_inc81: Int32 = 0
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
    var v_k_2: Int32 = 0
    var v_l_0: Int32 = 0
    var v_l_1: Int32 = 0
    var v_l_2: Int32 = 0
    var v_l_3: Int32 = 0
    var v_l295_0: Int32 = 0
    var v_l295_1: Int32 = 0
    var v_l295_2: Int32 = 0
    var v_l295_3: Int32 = 0
    var v_lo_curve_1: Int32 = 0
    var v_m_0: Int32 = 0
    var v_min_0: Float = 0
    var v_min_2: Float = 0
    var v_min_3: Float = 0
    var v_mul1: Int32 = 0
    var v_value59: Float = 0
    var v_value9: Int32 = 0
    var v_workc: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_ath = Int32(truncatingIfNeeded: stack.allocate(224 * Int(1)))
    v_workc = Int32(truncatingIfNeeded: stack.allocate(30464 * Int(1)))
    v_athc = Int32(truncatingIfNeeded: stack.allocate(1792 * Int(1)))
    let v_mul: Int32 = v_n &* 4
    v_value9 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    v_call = watch_malloc(68)
    let v_arraydecay: Int32 = (v_workc)
    watch_llvm_memset_p0_i32(v_arraydecay, 0, 30464, false)
    v_i_0 = 0
    loop1: while true {
        let v_cmp: Bool = v_i_0 < 17
        if v_cmp {
            v_mul1 = v_i_0 &* 4
            v_j_0 = 0
            loop3: while true {
                let v_cmp3: Bool = v_j_0 < 56
                if v_cmp3 {
                    (v_k_0, v_min_0) = (0, Float(bitPattern: 1148829696))
                    loop4: while true {
                        let v_cmp6: Bool = v_k_0 < 4
                        if v_cmp6 {
                            let v_add: Int32 = v_j_0 &+ v_k_0
                            let v_add8: Int32 = v_add &+ v_mul1
                            let v_cmp9: Bool = v_add8 < 88
                            if v_cmp9 {
                                let v_add10: Int32 = v_j_0 &+ v_k_0
                                let v_add11: Int32 = v_add10 &+ v_mul1
                                let v_arrayidx: Int32 = (watchTableBase + 1112) &+ (Int32(truncatingIfNeeded: v_add11) &* 4)
                                let v_value52: Float = load(v_arrayidx, Float.self)
                                let v_cmp12: Bool = v_min_0 > v_value52
                                if v_cmp12 {
                                    let v_add14: Int32 = v_j_0 &+ v_k_0
                                    let v_add15: Int32 = v_add14 &+ v_mul1
                                    let v_arrayidx16: Int32 = (watchTableBase + 1112) &+ (Int32(truncatingIfNeeded: v_add15) &* 4)
                                    v_value59 = load(v_arrayidx16, Float.self)
                                    v_min_3 = v_value59
                                } else {
                                    v_min_3 = v_min_0
                                }
                            } else {
                                let v_value61: Float = load(watchTableBase + 1460, Float.self)
                                let v_cmp17: Bool = v_min_0 > v_value61
                                let v_value63: Float = load(watchTableBase + 1460, Float.self)
                                v_min_2 = v_cmp17 ? v_value63 : v_min_0
                                v_min_3 = v_min_2
                            }
                            v_inc = v_k_0 &+ 1
                            (v_k_0, v_min_0) = (v_inc, v_min_3)
                            continue loop4
                        } else {
                            break loop4
                        }
                    }
                    let v_arrayidx21: Int32 = (v_ath) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    store(v_arrayidx21, Float(v_min_0))
                    v_inc23 = v_j_0 &+ 1
                    v_j_0 = v_inc23
                    continue loop3
                } else {
                    v_j_1 = 0
                    break loop3
                }
            }
            loop11: while true {
                let v_cmp26: Bool = v_j_1 < 6
                if v_cmp26 {
                    let v_arrayidx28: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1792)
                    let v_add29: Int32 = v_j_1 &+ 2
                    let v_arrayidx30: Int32 = (v_arrayidx28) &+ (Int32(truncatingIfNeeded: v_add29) &* 224)
                    let v_arraydecay31: Int32 = (v_arrayidx30)
                    let v_arrayidx32: Int32 = (watchTableBase + 2632) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1344)
                    let v_arrayidx33: Int32 = (v_arrayidx32) &+ (Int32(truncatingIfNeeded: v_j_1) &* 224)
                    let v_arraydecay34: Int32 = (v_arrayidx33)
                    watch_llvm_memcpy_p0_p0_i32(v_arraydecay31, v_arraydecay34, 224, false)
                    v_inc36 = v_j_1 &+ 1
                    v_j_1 = v_inc36
                    continue loop11
                } else {
                    break loop11
                }
            }
            let v_arrayidx38: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1792)
            let v_arrayidx39: Int32 = (v_arrayidx38)
            let v_arraydecay40: Int32 = (v_arrayidx39)
            let v_arrayidx41: Int32 = (watchTableBase + 2632) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1344)
            let v_arrayidx42: Int32 = (v_arrayidx41)
            let v_arraydecay43: Int32 = (v_arrayidx42)
            watch_llvm_memcpy_p0_p0_i32(v_arraydecay40, v_arraydecay43, 224, false)
            let v_arrayidx44: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1792)
            let v_arrayidx45: Int32 = (v_arrayidx44) &+ (224)
            let v_arraydecay46: Int32 = (v_arrayidx45)
            let v_arrayidx47: Int32 = (watchTableBase + 2632) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1344)
            let v_arrayidx48: Int32 = (v_arrayidx47)
            let v_arraydecay49: Int32 = (v_arrayidx48)
            watch_llvm_memcpy_p0_p0_i32(v_arraydecay46, v_arraydecay49, 224, false)
            v_j_2 = 0
            loop14: while true {
                let v_cmp51: Bool = v_j_2 < 8
                if v_cmp51 {
                    v_k_1 = 0
                    loop15: while true {
                        let v_cmp54: Bool = v_k_1 < 56
                        if v_cmp54 {
                            let v_sub: Int32 = 16 &- v_k_1
                            let v_value115: Int32 = watch_llvm_abs_i32(v_sub, true)
                            let v_conv: Float = Float(v_value115)
                            let v_mul56: Float = v_conv * v_center_decay_rate
                            let v_add57: Float = v_center_boost + v_mul56
                            let v_conv58: Double = Double(v_add57)
                            let v_cmp59: Bool = v_conv58 < Double(bitPattern: 0)
                            let v_cmp61: Bool = v_center_boost > Float(bitPattern: 0)
                            let v_or_cond: Bool = v_cmp59 && v_cmp61
                            let v_adj_0: Float = v_or_cond ? Float(bitPattern: 0) : v_add57
                            let v_conv65: Double = Double(v_adj_0)
                            let v_cmp66: Bool = v_conv65 > Double(bitPattern: 0)
                            let v_cmp69: Bool = v_center_boost < Float(bitPattern: 0)
                            let v_or_cond208: Bool = v_cmp66 && v_cmp69
                            let v_adj_1: Float = v_or_cond208 ? Float(bitPattern: 0) : v_adj_0
                            let v_arrayidx73: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1792)
                            let v_arrayidx74: Int32 = (v_arrayidx73) &+ (Int32(truncatingIfNeeded: v_j_2) &* 224)
                            let v_arrayidx75: Int32 = (v_arrayidx74) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
                            let v_value133: Float = load(v_arrayidx75, Float.self)
                            let v_add76: Float = v_value133 + v_adj_1
                            store(v_arrayidx75, Float(v_add76))
                            v_inc78 = v_k_1 &+ 1
                            v_k_1 = v_inc78
                            continue loop15
                        } else {
                            break loop15
                        }
                    }
                    v_inc81 = v_j_2 &+ 1
                    v_j_2 = v_inc81
                    continue loop14
                } else {
                    v_j_3 = 0
                    break loop14
                }
            }
            loop18: while true {
                let v_cmp84: Bool = v_j_3 < 8
                if v_cmp84 {
                    let v_arrayidx87: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1792)
                    let v_arrayidx88: Int32 = (v_arrayidx87) &+ (Int32(truncatingIfNeeded: v_j_3) &* 224)
                    let v_arraydecay89: Int32 = (v_arrayidx88)
                    let v_arrayidx90: Int32 = (v_curveatt_dB) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value148: Float = load(v_arrayidx90, Float.self)
                    let v_conv91: Double = Double(v_value148)
                    let v_add92: Double = v_conv91 + Double(bitPattern: 4636737291354636288)
                    let v_cmp93: Bool = v_j_3 < 2
                    let v__j_3: Int32 = v_cmp93 ? 2 : v_j_3
                    let v_conv95: Double = Double(v__j_3)
                    let v_mul96: Double = v_conv95 * Double(bitPattern: 4621819117588971520)
                    let v_sub97: Double = v_add92 - v_mul96
                    let v_sub98: Double = v_sub97 - Double(bitPattern: 4629137466983448576)
                    let v_conv99: Float = Float(v_sub98)
                    watch_attenuate_curve(v_arraydecay89, v_conv99)
                    let v_arrayidx100: Int32 = (v_athc) &+ (Int32(truncatingIfNeeded: v_j_3) &* 224)
                    let v_arraydecay101: Int32 = (v_arrayidx100)
                    let v_arraydecay102: Int32 = (v_ath)
                    watch_llvm_memcpy_p0_p0_i32(v_arraydecay101, v_arraydecay102, 224, false)
                    let v_arrayidx103: Int32 = (v_athc) &+ (Int32(truncatingIfNeeded: v_j_3) &* 224)
                    let v_arraydecay104: Int32 = (v_arrayidx103)
                    let v_conv105: Float = Float(v_j_3)
                    let v_mul106: Float = v_conv105 * Float(bitPattern: 1092616192)
                    let v_conv107: Double = Double(v_mul106)
                    let v_sub108: Double = Double(bitPattern: 4636737291354636288) - v_conv107
                    let v_sub109: Double = v_sub108 - Double(bitPattern: 4629137466983448576)
                    let v_conv110: Float = Float(v_sub109)
                    watch_attenuate_curve(v_arraydecay104, v_conv110)
                    let v_arrayidx111: Int32 = (v_athc) &+ (Int32(truncatingIfNeeded: v_j_3) &* 224)
                    let v_arraydecay112: Int32 = (v_arrayidx111)
                    let v_arrayidx113: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1792)
                    let v_arrayidx114: Int32 = (v_arrayidx113) &+ (Int32(truncatingIfNeeded: v_j_3) &* 224)
                    let v_arraydecay115: Int32 = (v_arrayidx114)
                    watch_max_curve(v_arraydecay112, v_arraydecay115)
                    v_inc117 = v_j_3 &+ 1
                    v_j_3 = v_inc117
                    continue loop18
                } else {
                    v_j_4 = 1
                    break loop18
                }
            }
            loop20: while true {
                let v_cmp120: Bool = v_j_4 < 8
                if v_cmp120 {
                    let v_arrayidx123: Int32 = (v_athc) &+ (Int32(truncatingIfNeeded: v_j_4) &* 224)
                    let v_arraydecay124: Int32 = (v_arrayidx123)
                    let v_sub125: Int32 = v_j_4 &- 1
                    let v_arrayidx126: Int32 = (v_athc) &+ (Int32(truncatingIfNeeded: v_sub125) &* 224)
                    let v_arraydecay127: Int32 = (v_arrayidx126)
                    watch_min_curve(v_arraydecay124, v_arraydecay127)
                    let v_arrayidx128: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1792)
                    let v_arrayidx129: Int32 = (v_arrayidx128) &+ (Int32(truncatingIfNeeded: v_j_4) &* 224)
                    let v_arraydecay130: Int32 = (v_arrayidx129)
                    let v_arrayidx131: Int32 = (v_athc) &+ (Int32(truncatingIfNeeded: v_j_4) &* 224)
                    let v_arraydecay132: Int32 = (v_arrayidx131)
                    watch_min_curve(v_arraydecay130, v_arraydecay132)
                    v_inc134 = v_j_4 &+ 1
                    v_j_4 = v_inc134
                    continue loop20
                } else {
                    break loop20
                }
            }
            v_inc137 = v_i_0 &+ 1
            v_i_0 = v_inc137
            continue loop1
        } else {
            v_i_1 = 0
            break loop1
        }
    }
    loop23: while true {
        let v_cmp140: Bool = v_i_1 < 17
        if v_cmp140 {
            let v_call143: Int32 = watch_malloc(32)
            let v_arrayidx144: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx144, Int32(v_call143))
            let v_conv145: Double = Double(v_i_1)
            let v_mul146: Double = v_conv145 * Double(bitPattern: 4602678819172646912)
            let v_add147: Double = v_mul146 + Double(bitPattern: 4618402894159282176)
            let v_mul148: Double = v_add147 * Double(bitPattern: 4604418532719984640)
            let v_value215: Double = watch_llvm_exp_f64(v_mul148)
            let v_conv149: Double = Double(v_binHz)
            let v_div: Double = v_value215 / v_conv149
            let v_value219: Double = watch_llvm_floor_f64(v_div)
            let v_conv150: Int32 = truncateInteger(v_value219, Int32.self)
            let v_conv151: Float = Float(v_conv150)
            let v_mul152: Float = v_conv151 * v_binHz
            let v_add153: Float = v_mul152 + Float(bitPattern: 1065353216)
            let v_conv154: Double = Double(v_add153)
            let v_value226: Double = watch_llvm_log_f64(v_conv154)
            let v_mul155: Double = v_value226 * Double(bitPattern: 4609176139934466048)
            let v_sub156: Double = v_mul155 - Double(bitPattern: 4618402894159282176)
            let v_mul157: Double = v_sub156 * Double(bitPattern: 4611686018427387904)
            let v_value231: Double = watch_llvm_ceil_f64(v_mul157)
            let v_conv158: Int32 = truncateInteger(v_value231, Int32.self)
            let v_add159: Int32 = v_conv150 &+ 1
            let v_conv160: Float = Float(v_add159)
            let v_mul161: Float = v_conv160 * v_binHz
            let v_conv162: Double = Double(v_mul161)
            let v_value238: Double = watch_llvm_log_f64(v_conv162)
            let v_mul163: Double = v_value238 * Double(bitPattern: 4609176139934466048)
            let v_sub164: Double = v_mul163 - Double(bitPattern: 4618402894159282176)
            let v_mul165: Double = v_sub164 * Double(bitPattern: 4611686018427387904)
            let v_value242: Double = watch_llvm_floor_f64(v_mul165)
            let v_conv166: Int32 = truncateInteger(v_value242, Int32.self)
            let v_cmp167: Bool = v_conv158 > v_i_1
            let v_spec_select: Int32 = v_cmp167 ? v_i_1 : v_conv158
            let v_cmp171: Bool = v_spec_select < 0
            v_lo_curve_1 = v_cmp171 ? 0 : v_spec_select
            let v_cmp175: Bool = v_conv166 >= 17
            v_hi_curve_0 = v_cmp175 ? 16 : v_conv166
            v_m_0 = 0
            loop25: while true {
                let v_cmp180: Bool = v_m_0 < 8
                if v_cmp180 {
                    let v_call183: Int32 = watch_malloc(232)
                    let v_arrayidx184: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value260: Int32 = load(v_arrayidx184, Int32.self)
                    let v_arrayidx185: Int32 = (v_value260) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                    store(v_arrayidx185, Int32(v_call183))
                    v_j_5 = 0
                    loop27: while true {
                        let v_cmp187: Bool = v_j_5 < v_n
                        if v_cmp187 {
                            let v_arrayidx190: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_j_5) &* 4)
                            store(v_arrayidx190, Float(Float(bitPattern: 1148829696)))
                            v_inc192 = v_j_5 &+ 1
                            v_j_5 = v_inc192
                            continue loop27
                        } else {
                            v_k_2 = v_lo_curve_1
                            break loop27
                        }
                    }
                    loop29: while true {
                        let v_cmp195: Bool = v_k_2 <= v_hi_curve_0
                        if v_cmp195 {
                            (v_j_6, v_l_0) = (0, 0)
                            loop30: while true {
                                let v_cmp199: Bool = v_j_6 < 56
                                if v_cmp199 {
                                    let v_conv202: Double = Double(v_j_6)
                                    let v_mul203: Double = v_conv202 * Double(bitPattern: 4593671619917905920)
                                    let v_conv204: Double = Double(v_k_2)
                                    let v_mul205: Double = v_conv204 * Double(bitPattern: 4602678819172646912)
                                    let v_add206: Double = v_mul203 + v_mul205
                                    let v_sub207: Double = v_add206 - Double(bitPattern: 4611826755915743232)
                                    let v_add208: Double = v_sub207 + Double(bitPattern: 4618402894159282176)
                                    let v_mul209: Double = v_add208 * Double(bitPattern: 4604418532719984640)
                                    let v_value298: Double = watch_llvm_exp_f64(v_mul209)
                                    let v_conv210: Double = Double(v_binHz)
                                    let v_div211: Double = v_value298 / v_conv210
                                    let v_conv212: Int32 = truncateInteger(v_div211, Int32.self)
                                    let v_conv213: Double = Double(v_j_6)
                                    let v_mul214: Double = v_conv213 * Double(bitPattern: 4593671619917905920)
                                    let v_conv215: Double = Double(v_k_2)
                                    let v_mul216: Double = v_conv215 * Double(bitPattern: 4602678819172646912)
                                    let v_add217: Double = v_mul214 + v_mul216
                                    let v_sub218: Double = v_add217 - Double(bitPattern: 4611404543450677248)
                                    let v_add219: Double = v_sub218 + Double(bitPattern: 4618402894159282176)
                                    let v_mul220: Double = v_add219 * Double(bitPattern: 4604418532719984640)
                                    let v_value310: Double = watch_llvm_exp_f64(v_mul220)
                                    let v_conv221: Double = Double(v_binHz)
                                    let v_div222: Double = v_value310 / v_conv221
                                    let v_add223: Double = v_div222 + Double(bitPattern: 4607182418800017408)
                                    let v_conv224: Int32 = truncateInteger(v_add223, Int32.self)
                                    let v_cmp225: Bool = v_conv212 < 0
                                    let v_spec_select209: Int32 = v_cmp225 ? 0 : v_conv212
                                    let v_cmp229: Bool = v_spec_select209 > v_n
                                    let v_lo_bin_1: Int32 = v_cmp229 ? v_n : v_spec_select209
                                    let v_cmp233: Bool = v_lo_bin_1 < v_l_0
                                    v_l_1 = v_cmp233 ? v_lo_bin_1 : v_l_0
                                    let v_cmp237: Bool = v_conv224 < 0
                                    let v_hi_bin_0: Int32 = v_cmp237 ? 0 : v_conv224
                                    let v_cmp241: Bool = v_hi_bin_0 > v_n
                                    v_hi_bin_1 = v_cmp241 ? v_n : v_hi_bin_0
                                    v_l_2 = v_l_1
                                    loop32: while true {
                                        let v_cmp246: Bool = v_l_2 < v_hi_bin_1
                                        let v_cmp248: Bool = v_l_2 < v_n
                                        let v_spec_select210: Bool = v_cmp246 ? v_cmp248 : false
                                        if v_spec_select210 {
                                            let v_arrayidx251: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l_2) &* 4)
                                            let v_value335: Float = load(v_arrayidx251, Float.self)
                                            let v_arrayidx252: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_k_2) &* 1792)
                                            let v_arrayidx253: Int32 = (v_arrayidx252) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                            let v_arrayidx254: Int32 = (v_arrayidx253) &+ (Int32(truncatingIfNeeded: v_j_6) &* 4)
                                            let v_value339: Float = load(v_arrayidx254, Float.self)
                                            let v_cmp255: Bool = v_value335 > v_value339
                                            if v_cmp255 {
                                                let v_arrayidx258: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_k_2) &* 1792)
                                                let v_arrayidx259: Int32 = (v_arrayidx258) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                                let v_arrayidx260: Int32 = (v_arrayidx259) &+ (Int32(truncatingIfNeeded: v_j_6) &* 4)
                                                let v_value346: Float = load(v_arrayidx260, Float.self)
                                                let v_arrayidx261: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l_2) &* 4)
                                                store(v_arrayidx261, Float(v_value346))
                                            } else {
                                            }
                                            v_inc264 = v_l_2 &+ 1
                                            v_l_2 = v_inc264
                                            continue loop32
                                        } else {
                                            break loop32
                                        }
                                    }
                                    v_inc267 = v_j_6 &+ 1
                                    (v_j_6, v_l_0) = (v_inc267, v_l_2)
                                    continue loop30
                                } else {
                                    v_l_3 = v_l_0
                                    break loop30
                                }
                            }
                            loop37: while true {
                                let v_cmp270: Bool = v_l_3 < v_n
                                if v_cmp270 {
                                    let v_arrayidx273: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l_3) &* 4)
                                    let v_value359: Float = load(v_arrayidx273, Float.self)
                                    let v_arrayidx274: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_k_2) &* 1792)
                                    let v_arrayidx275: Int32 = (v_arrayidx274) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                    let v_arrayidx276: Int32 = (v_arrayidx275) &+ (220)
                                    let v_value363: Float = load(v_arrayidx276, Float.self)
                                    let v_cmp277: Bool = v_value359 > v_value363
                                    if v_cmp277 {
                                        let v_arrayidx280: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_k_2) &* 1792)
                                        let v_arrayidx281: Int32 = (v_arrayidx280) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                        let v_arrayidx282: Int32 = (v_arrayidx281) &+ (220)
                                        let v_value370: Float = load(v_arrayidx282, Float.self)
                                        let v_arrayidx283: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l_3) &* 4)
                                        store(v_arrayidx283, Float(v_value370))
                                    } else {
                                    }
                                    v_inc286 = v_l_3 &+ 1
                                    v_l_3 = v_inc286
                                    continue loop37
                                } else {
                                    break loop37
                                }
                            }
                            v_inc289 = v_k_2 &+ 1
                            v_k_2 = v_inc289
                            continue loop29
                        } else {
                            break loop29
                        }
                    }
                    let v_add291: Int32 = v_i_1 &+ 1
                    let v_cmp292: Bool = v_add291 < 17
                    if v_cmp292 {
                        v_add296 = v_i_1 &+ 1
                        (v_j_7, v_l295_0) = (0, 0)
                        loop44: while true {
                            let v_cmp298: Bool = v_j_7 < 56
                            if v_cmp298 {
                                let v_conv302: Double = Double(v_j_7)
                                let v_mul303: Double = v_conv302 * Double(bitPattern: 4593671619917905920)
                                let v_conv304: Double = Double(v_i_1)
                                let v_mul305: Double = v_conv304 * Double(bitPattern: 4602678819172646912)
                                let v_add306: Double = v_mul303 + v_mul305
                                let v_sub307: Double = v_add306 - Double(bitPattern: 4611826755915743232)
                                let v_add308: Double = v_sub307 + Double(bitPattern: 4618402894159282176)
                                let v_mul309: Double = v_add308 * Double(bitPattern: 4604418532719984640)
                                let v_value401: Double = watch_llvm_exp_f64(v_mul309)
                                let v_conv310: Double = Double(v_binHz)
                                let v_div311: Double = v_value401 / v_conv310
                                let v_conv312: Int32 = truncateInteger(v_div311, Int32.self)
                                let v_conv314: Double = Double(v_j_7)
                                let v_mul315: Double = v_conv314 * Double(bitPattern: 4593671619917905920)
                                let v_conv316: Double = Double(v_i_1)
                                let v_mul317: Double = v_conv316 * Double(bitPattern: 4602678819172646912)
                                let v_add318: Double = v_mul315 + v_mul317
                                let v_sub319: Double = v_add318 - Double(bitPattern: 4611404543450677248)
                                let v_add320: Double = v_sub319 + Double(bitPattern: 4618402894159282176)
                                let v_mul321: Double = v_add320 * Double(bitPattern: 4604418532719984640)
                                let v_value413: Double = watch_llvm_exp_f64(v_mul321)
                                let v_conv322: Double = Double(v_binHz)
                                let v_div323: Double = v_value413 / v_conv322
                                let v_add324: Double = v_div323 + Double(bitPattern: 4607182418800017408)
                                let v_conv325: Int32 = truncateInteger(v_add324, Int32.self)
                                let v_cmp326: Bool = v_conv312 < 0
                                let v_spec_select211: Int32 = v_cmp326 ? 0 : v_conv312
                                let v_cmp330: Bool = v_spec_select211 > v_n
                                let v_lo_bin301_1: Int32 = v_cmp330 ? v_n : v_spec_select211
                                let v_cmp334: Bool = v_lo_bin301_1 < v_l295_0
                                v_l295_1 = v_cmp334 ? v_lo_bin301_1 : v_l295_0
                                let v_cmp338: Bool = v_conv325 < 0
                                let v_hi_bin313_0: Int32 = v_cmp338 ? 0 : v_conv325
                                let v_cmp342: Bool = v_hi_bin313_0 > v_n
                                v_hi_bin313_1 = v_cmp342 ? v_n : v_hi_bin313_0
                                v_l295_2 = v_l295_1
                                loop46: while true {
                                    let v_cmp347: Bool = v_l295_2 < v_hi_bin313_1
                                    let v_cmp350: Bool = v_l295_2 < v_n
                                    let v_spec_select212: Bool = v_cmp347 ? v_cmp350 : false
                                    if v_spec_select212 {
                                        let v_arrayidx354: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l295_2) &* 4)
                                        let v_value438: Float = load(v_arrayidx354, Float.self)
                                        let v_arrayidx355: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_add296) &* 1792)
                                        let v_arrayidx356: Int32 = (v_arrayidx355) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                        let v_arrayidx357: Int32 = (v_arrayidx356) &+ (Int32(truncatingIfNeeded: v_j_7) &* 4)
                                        let v_value442: Float = load(v_arrayidx357, Float.self)
                                        let v_cmp358: Bool = v_value438 > v_value442
                                        if v_cmp358 {
                                            let v_arrayidx361: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_add296) &* 1792)
                                            let v_arrayidx362: Int32 = (v_arrayidx361) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                            let v_arrayidx363: Int32 = (v_arrayidx362) &+ (Int32(truncatingIfNeeded: v_j_7) &* 4)
                                            let v_value449: Float = load(v_arrayidx363, Float.self)
                                            let v_arrayidx364: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l295_2) &* 4)
                                            store(v_arrayidx364, Float(v_value449))
                                        } else {
                                        }
                                        v_inc367 = v_l295_2 &+ 1
                                        v_l295_2 = v_inc367
                                        continue loop46
                                    } else {
                                        break loop46
                                    }
                                }
                                v_inc370 = v_j_7 &+ 1
                                (v_j_7, v_l295_0) = (v_inc370, v_l295_2)
                                continue loop44
                            } else {
                                v_l295_3 = v_l295_0
                                break loop44
                            }
                        }
                        loop51: while true {
                            let v_cmp373: Bool = v_l295_3 < v_n
                            if v_cmp373 {
                                let v_arrayidx376: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l295_3) &* 4)
                                let v_value462: Float = load(v_arrayidx376, Float.self)
                                let v_arrayidx377: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_add296) &* 1792)
                                let v_arrayidx378: Int32 = (v_arrayidx377) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                let v_arrayidx379: Int32 = (v_arrayidx378) &+ (220)
                                let v_value466: Float = load(v_arrayidx379, Float.self)
                                let v_cmp380: Bool = v_value462 > v_value466
                                if v_cmp380 {
                                    let v_arrayidx383: Int32 = (v_workc) &+ (Int32(truncatingIfNeeded: v_add296) &* 1792)
                                    let v_arrayidx384: Int32 = (v_arrayidx383) &+ (Int32(truncatingIfNeeded: v_m_0) &* 224)
                                    let v_arrayidx385: Int32 = (v_arrayidx384) &+ (220)
                                    let v_value473: Float = load(v_arrayidx385, Float.self)
                                    let v_arrayidx386: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_l295_3) &* 4)
                                    store(v_arrayidx386, Float(v_value473))
                                } else {
                                }
                                v_inc389 = v_l295_3 &+ 1
                                v_l295_3 = v_inc389
                                continue loop51
                            } else {
                                break loop51
                            }
                        }
                    } else {
                    }
                    v_j_8 = 0
                    loop56: while true {
                        let v_cmp393: Bool = v_j_8 < 56
                        if v_cmp393 {
                            let v_conv397: Double = Double(v_j_8)
                            let v_mul398: Double = v_conv397 * Double(bitPattern: 4593671619917905920)
                            let v_conv399: Double = Double(v_i_1)
                            let v_mul400: Double = v_conv399 * Double(bitPattern: 4602678819172646912)
                            let v_add401: Double = v_mul398 + v_mul400
                            let v_sub402: Double = v_add401 - Double(bitPattern: 4611686018427387904)
                            let v_add403: Double = v_sub402 + Double(bitPattern: 4618402894159282176)
                            let v_mul404: Double = v_add403 * Double(bitPattern: 4604418532719984640)
                            let v_value495: Double = watch_llvm_exp_f64(v_mul404)
                            let v_conv405: Double = Double(v_binHz)
                            let v_div406: Double = v_value495 / v_conv405
                            v_conv407 = truncateInteger(v_div406, Int32.self)
                            let v_cmp408: Bool = v_conv407 < 0
                            if v_cmp408 {
                                let v_arrayidx411: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                let v_value504: Int32 = load(v_arrayidx411, Int32.self)
                                let v_arrayidx412: Int32 = (v_value504) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                                let v_value506: Int32 = load(v_arrayidx412, Int32.self)
                                let v_add413: Int32 = v_j_8 &+ 2
                                let v_arrayidx414: Int32 = (v_value506) &+ (Int32(truncatingIfNeeded: v_add413) &* 4)
                                store(v_arrayidx414, Float(Float(bitPattern: 3296313344)))
                            } else {
                                let v_cmp416: Bool = v_conv407 >= v_n
                                if v_cmp416 {
                                    let v_arrayidx419: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                    let v_value516: Int32 = load(v_arrayidx419, Int32.self)
                                    let v_arrayidx420: Int32 = (v_value516) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                                    let v_value518: Int32 = load(v_arrayidx420, Int32.self)
                                    let v_add421: Int32 = v_j_8 &+ 2
                                    let v_arrayidx422: Int32 = (v_value518) &+ (Int32(truncatingIfNeeded: v_add421) &* 4)
                                    store(v_arrayidx422, Float(Float(bitPattern: 3296313344)))
                                } else {
                                    let v_arrayidx424: Int32 = (v_value9) &+ (Int32(truncatingIfNeeded: v_conv407) &* 4)
                                    let v_value524: Float = load(v_arrayidx424, Float.self)
                                    let v_arrayidx425: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                    let v_value526: Int32 = load(v_arrayidx425, Int32.self)
                                    let v_arrayidx426: Int32 = (v_value526) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                                    let v_value528: Int32 = load(v_arrayidx426, Int32.self)
                                    let v_add427: Int32 = v_j_8 &+ 2
                                    let v_arrayidx428: Int32 = (v_value528) &+ (Int32(truncatingIfNeeded: v_add427) &* 4)
                                    store(v_arrayidx428, Float(v_value524))
                                }
                            }
                            v_inc432 = v_j_8 &+ 1
                            v_j_8 = v_inc432
                            continue loop56
                        } else {
                            v_j_9 = 0
                            break loop56
                        }
                    }
                    loop63: while true {
                        let v_cmp435: Bool = v_j_9 < 16
                        if v_cmp435 {
                            let v_arrayidx438: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                            let v_value542: Int32 = load(v_arrayidx438, Int32.self)
                            let v_arrayidx439: Int32 = (v_value542) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                            let v_value544: Int32 = load(v_arrayidx439, Int32.self)
                            let v_add440: Int32 = v_j_9 &+ 2
                            let v_arrayidx441: Int32 = (v_value544) &+ (Int32(truncatingIfNeeded: v_add440) &* 4)
                            let v_value547: Float = load(v_arrayidx441, Float.self)
                            let v_cmp442: Bool = v_value547 > Float(bitPattern: 3276275712)
                            if v_cmp442 {
                                break loop63
                            } else {
                                v_inc447 = v_j_9 &+ 1
                                v_j_9 = v_inc447
                                continue loop63
                            }
                        } else {
                            break loop63
                        }
                    }
                    let v_conv449: Float = Float(v_j_9)
                    let v_arrayidx450: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value553: Int32 = load(v_arrayidx450, Int32.self)
                    let v_arrayidx451: Int32 = (v_value553) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                    let v_value555: Int32 = load(v_arrayidx451, Int32.self)
                    let v_arrayidx452: Int32 = (v_value555)
                    store(v_arrayidx452, Float(v_conv449))
                    v_j_10 = 55
                    loop67: while true {
                        let v_cmp454: Bool = v_j_10 > 17
                        if v_cmp454 {
                            let v_arrayidx457: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                            let v_value567: Int32 = load(v_arrayidx457, Int32.self)
                            let v_arrayidx458: Int32 = (v_value567) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                            let v_value569: Int32 = load(v_arrayidx458, Int32.self)
                            let v_add459: Int32 = v_j_10 &+ 2
                            let v_arrayidx460: Int32 = (v_value569) &+ (Int32(truncatingIfNeeded: v_add459) &* 4)
                            let v_value572: Float = load(v_arrayidx460, Float.self)
                            let v_cmp461: Bool = v_value572 > Float(bitPattern: 3276275712)
                            if v_cmp461 {
                                break loop67
                            } else {
                                v_dec = v_j_10 &+ -1
                                v_j_10 = v_dec
                                continue loop67
                            }
                        } else {
                            break loop67
                        }
                    }
                    let v_conv467: Float = Float(v_j_10)
                    let v_arrayidx468: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value578: Int32 = load(v_arrayidx468, Int32.self)
                    let v_arrayidx469: Int32 = (v_value578) &+ (Int32(truncatingIfNeeded: v_m_0) &* 4)
                    let v_value580: Int32 = load(v_arrayidx469, Int32.self)
                    let v_arrayidx470: Int32 = (v_value580) &+ (4)
                    store(v_arrayidx470, Float(v_conv467))
                    v_inc472 = v_m_0 &+ 1
                    v_m_0 = v_inc472
                    continue loop25
                } else {
                    break loop25
                }
            }
            v_inc475 = v_i_1 &+ 1
            v_i_1 = v_inc475
            continue loop23
        } else {
            break loop23
        }
    }
    return v_call
}

func watch_unitnorm(_ v_x: Float) -> Float {
    let v_value1: Int32 = Int32(bitPattern: v_x.bitPattern)
    let v_and: Int32 = v_value1 & -2147483648
    let v_or: Int32 = v_and | 1065353216
    let v_value4: Float = Float(bitPattern: UInt32(bitPattern: v_or))
    return v_value4
}

#endif
