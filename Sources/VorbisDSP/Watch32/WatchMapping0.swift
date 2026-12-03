// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_mapping0_forward(_ v_vb: Int32) -> Int32 {
    var v_add_ptr104: Int32 = 0
    var v_add_ptr16: Int32 = 0
    var v_add72: Int32 = 0
    var v_call: Int32 = 0
    var v_call11: Int32 = 0
    var v_call279: Int32 = 0
    var v_call8: Int32 = 0
    var v_call89: Int32 = 0
    var v_call92: Int32 = 0
    var v_ch_in_bundle_0: Int32 = 0
    var v_ch_in_bundle_1: Int32 = 0
    var v_ch_in_bundle_2: Int32 = 0
    var v_ch_in_bundle_3: Int32 = 0
    var v_cond208: Int32 = 0
    var v_conv30: Float = 0
    var v_global_ampmax_0: Float = 0
    var v_global_ampmax_1: Float = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc121: Int32 = 0
    var v_inc174: Int32 = 0
    var v_inc195: Int32 = 0
    var v_inc199: Int32 = 0
    var v_inc241: Int32 = 0
    var v_inc270: Int32 = 0
    var v_inc274: Int32 = 0
    var v_inc291: Int32 = 0
    var v_inc295: Int32 = 0
    var v_inc304: Int32 = 0
    var v_inc307: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_j_3: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_k_2: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_scale: Int32 = 0
    var v_temp: Int32 = 0
    var v_value12: Int32 = 0
    var v_value14: Int32 = 0
    var v_value16: Int32 = 0
    var v_value195: Float = 0
    var v_value20: Int32 = 0
    var v_value217: Int32 = 0
    var v_value219: Int32 = 0
    var v_value223: Int32 = 0
    var v_value35: Float = 0
    var v_value388: Int32 = 0
    var v_value39: Int32 = 0
    var v_value392: Int32 = 0
    var v_value411: Int32 = 0
    var v_value43: Int32 = 0
    var v_value46: Int32 = 0
    var v_value485: Int32 = 0
    var v_value6: Int32 = 0
    var v_value78: Int32 = 0
    var v_value8: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_scale = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_temp = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            let v_vd1: Int32 = (v_vb) &+ (64)
            let v_value4: Int32 = load(v_vd1, Int32.self)
            let v_vi2: Int32 = (v_value4) &+ (4)
            v_value6 = load(v_vi2, Int32.self)
            let v_codec_setup: Int32 = (v_value6) &+ (28)
            v_value8 = load(v_codec_setup, Int32.self)
            let v_vd3: Int32 = (v_vb) &+ (64)
            let v_value10: Int32 = load(v_vd3, Int32.self)
            let v_backend_state: Int32 = (v_value10) &+ (104)
            v_value12 = load(v_backend_state, Int32.self)
            let v_internal: Int32 = (v_vb) &+ (104)
            v_value14 = load(v_internal, Int32.self)
            let v_pcmend: Int32 = (v_vb) &+ (36)
            v_value16 = load(v_pcmend, Int32.self)
            let v_channels: Int32 = (v_value6) &+ (4)
            let v_value18: Int32 = load(v_channels, Int32.self)
            let v_mul: Int32 = 4 &* v_value18
            v_value20 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_channels4: Int32 = (v_value6) &+ (4)
            let v_value22: Int32 = load(v_channels4, Int32.self)
            let v_mul5: Int32 = v_value22 &* 4
            v_call = watch__vorbis_block_alloc(v_vb, v_mul5)
            let v_channels6: Int32 = (v_value6) &+ (4)
            let v_value27: Int32 = load(v_channels6, Int32.self)
            let v_mul7: Int32 = v_value27 &* 4
            v_call8 = watch__vorbis_block_alloc(v_vb, v_mul7)
            let v_channels9: Int32 = (v_value6) &+ (4)
            let v_value31: Int32 = load(v_channels9, Int32.self)
            let v_mul10: Int32 = v_value31 &* 4
            v_call11 = watch__vorbis_block_alloc(v_vb, v_mul10)
            let v_ampmax: Int32 = (v_value14) &+ (4)
            v_value35 = load(v_ampmax, Float.self)
            let v_channels12: Int32 = (v_value6) &+ (4)
            let v_value37: Int32 = load(v_channels12, Int32.self)
            let v_mul13: Int32 = 4 &* v_value37
            v_value39 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul13)))
            let v_blocktype14: Int32 = (v_value14) &+ (8)
            let v_value41: Int32 = load(v_blocktype14, Int32.self)
            let v_W: Int32 = (v_vb) &+ (28)
            v_value43 = load(v_W, Int32.self)
            let v_map_param: Int32 = (v_value8) &+ (544)
            let v_arrayidx: Int32 = (v_map_param) &+ (Int32(truncatingIfNeeded: v_value43) &* 4)
            v_value46 = load(v_arrayidx, Int32.self)
            let v_psy: Int32 = (v_value12) &+ (56)
            let v_value48: Int32 = load(v_psy, Int32.self)
            let v_add_ptr: Int32 = (v_value48) &+ (Int32(truncatingIfNeeded: v_value41) &* 52)
            let v_W15: Int32 = (v_vb) &+ (28)
            let v_value51: Int32 = load(v_W15, Int32.self)
            let v_tobool: Bool = v_value51 != 0
            let _: Int64 = v_tobool ? 1 : 0
            let v_cond: Int32 = v_tobool ? 2 : 0
            v_add_ptr16 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_cond) &* 52)
            let v_mode: Int32 = (v_vb) &+ (40)
            store(v_mode, Int32(v_value43))
            (v_global_ampmax_0, v_i_0) = (v_value35, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_channels17: Int32 = (v_value6) &+ (4)
            let v_value67: Int32 = load(v_channels17, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value67
            if v_cmp {
                block = 2
                continue
            }
            block = 12
            continue
        case 2: // for.body
            let v_conv: Float = Float(v_value16)
            let v_div: Float = Float(bitPattern: 1082130432) / v_conv
            store(v_scale, Float(v_div))
            let v_pcm18: Int32 = (v_vb)
            let v_value76: Int32 = load(v_pcm18, Int32.self)
            let v_arrayidx19: Int32 = (v_value76) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value78 = load(v_arrayidx19, Int32.self)
            let v_div20: Int32 = v_value16 / 2
            let v_mul21: Int32 = v_div20 &* 4
            let v_call22: Int32 = watch__vorbis_block_alloc(v_vb, v_mul21)
            let v_arrayidx23: Int32 = (v_call8) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx23, Int32(v_call22))
            let v_div24: Int32 = v_value16 / 2
            let v_mul25: Int32 = v_div24 &* 4
            let v_call26: Int32 = watch__vorbis_block_alloc(v_vb, v_mul25)
            let v_arrayidx27: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx27, Int32(v_call26))
            let v_call28: Float = watch_todB_19(v_scale)
            let v_conv29: Double = Double(v_call28)
            let v_add: Double = v_conv29 + Double(bitPattern: 4599886587403677204)
            v_conv30 = Float(v_add)
            let v_window: Int32 = (v_value12) &+ (4)
            let v_arraydecay: Int32 = (v_window)
            let v_blocksizes: Int32 = (v_value8)
            let v_arraydecay31: Int32 = (v_blocksizes)
            let v_lW: Int32 = (v_vb) &+ (24)
            let v_value99: Int32 = load(v_lW, Int32.self)
            let v_W32: Int32 = (v_vb) &+ (28)
            let v_value101: Int32 = load(v_W32, Int32.self)
            let v_nW: Int32 = (v_vb) &+ (32)
            let v_value103: Int32 = load(v_nW, Int32.self)
            watch__vorbis_apply_window(v_value78, v_arraydecay, v_arraydecay31, v_value99, v_value101, v_value103)
            let v_transform: Int32 = (v_value12) &+ (12)
            let v_W33: Int32 = (v_vb) &+ (28)
            let v_value108: Int32 = load(v_W33, Int32.self)
            let v_arrayidx34: Int32 = (v_transform) &+ (Int32(truncatingIfNeeded: v_value108) &* 4)
            let v_value110: Int32 = load(v_arrayidx34, Int32.self)
            let v_arrayidx35: Int32 = (v_value110)
            let v_value112: Int32 = load(v_arrayidx35, Int32.self)
            let v_arrayidx36: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value114: Int32 = load(v_arrayidx36, Int32.self)
            watch_mdct_forward(v_value112, v_value78, v_value114)
            let v_fft_look: Int32 = (v_value12) &+ (20)
            let v_W37: Int32 = (v_vb) &+ (28)
            let v_value119: Int32 = load(v_W37, Int32.self)
            let v_arrayidx38: Int32 = (v_fft_look) &+ (Int32(truncatingIfNeeded: v_value119) &* 12)
            watch_drft_forward(v_arrayidx38, v_value78)
            let v_call39: Float = watch_todB_19(v_value78)
            let v_add40: Float = v_conv30 + v_call39
            let v_conv41: Double = Double(v_add40)
            let v_add42: Double = v_conv41 + Double(bitPattern: 4599886587403677204)
            let v_conv43: Float = Float(v_add42)
            let v_arrayidx44: Int32 = (v_value78)
            store(v_arrayidx44, Float(v_conv43))
            let v_arrayidx45: Int32 = (v_value78)
            let v_value131: Float = load(v_arrayidx45, Float.self)
            let v_arrayidx46: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx46, Float(v_value131))
            v_j_0 = 1
            block = 3
            continue
        case 3: // for.cond47
            let v_sub: Int32 = v_value16 &- 1
            let v_cmp48: Bool = v_j_0 < v_sub
            if v_cmp48 {
                block = 4
                continue
            }
            block = 7
            continue
        case 4: // for.body50
            let v_arrayidx51: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value145: Float = load(v_arrayidx51, Float.self)
            let v_arrayidx52: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value147: Float = load(v_arrayidx52, Float.self)
            let v_mul53: Float = v_value145 * v_value147
            let v_add54: Int32 = v_j_0 &+ 1
            let v_arrayidx55: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_add54) &* 4)
            let v_value151: Float = load(v_arrayidx55, Float.self)
            let v_add56: Int32 = v_j_0 &+ 1
            let v_arrayidx57: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_add56) &* 4)
            let v_value154: Float = load(v_arrayidx57, Float.self)
            let v_mul58: Float = v_value151 * v_value154
            let v_add59: Float = v_mul53 + v_mul58
            store(v_temp, Float(v_add59))
            let v_call60: Float = watch_todB_19(v_temp)
            let v_mul61: Float = Float(bitPattern: 1056964608) * v_call60
            let v_add62: Float = v_conv30 + v_mul61
            let v_conv63: Double = Double(v_add62)
            let v_add64: Double = v_conv63 + Double(bitPattern: 4599886587403677204)
            let v_conv65: Float = Float(v_add64)
            let v_add66: Int32 = v_j_0 &+ 1
            let v_shr: Int32 = v_add66 >> 1
            let v_arrayidx67: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
            store(v_arrayidx67, Float(v_conv65))
            store(v_temp, Float(v_conv65))
            let v_value169: Float = load(v_temp, Float.self)
            let v_arrayidx68: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value171: Float = load(v_arrayidx68, Float.self)
            let v_cmp69: Bool = v_value169 > v_value171
            if v_cmp69 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // if.then
            let v_value175: Float = load(v_temp, Float.self)
            let v_arrayidx71: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx71, Float(v_value175))
            block = 6
            continue
        case 6: // for.inc
            v_add72 = v_j_0 &+ 2
            v_j_0 = v_add72
            block = 3
            continue
        case 7: // for.end
            let v_arrayidx73: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value181: Float = load(v_arrayidx73, Float.self)
            let v_cmp74: Bool = v_value181 > Float(bitPattern: 0)
            if v_cmp74 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // if.then76
            let v_arrayidx77: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx77, Float(Float(bitPattern: 0)))
            block = 9
            continue
        case 9: // if.end78
            let v_arrayidx79: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value190: Float = load(v_arrayidx79, Float.self)
            let v_cmp80: Bool = v_value190 > v_global_ampmax_0
            if v_cmp80 {
                block = 10
                continue
            }
            v_global_ampmax_1 = v_global_ampmax_0
            block = 11
            continue
        case 10: // if.then82
            let v_arrayidx83: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value195 = load(v_arrayidx83, Float.self)
            v_global_ampmax_1 = v_value195
            block = 11
            continue
        case 11: // for.inc85
            v_inc = v_i_0 &+ 1
            (v_global_ampmax_0, v_i_0) = (v_global_ampmax_1, v_inc)
            block = 1
            continue
        case 12: // for.end86
            let v_div87: Int32 = v_value16 / 2
            let v_mul88: Int32 = v_div87 &* 4
            v_call89 = watch__vorbis_block_alloc(v_vb, v_mul88)
            let v_div90: Int32 = v_value16 / 2
            let v_mul91: Int32 = v_div90 &* 4
            v_call92 = watch__vorbis_block_alloc(v_vb, v_mul91)
            v_i_1 = 0
            block = 13
            continue
        case 13: // for.cond93
            let v_channels94: Int32 = (v_value6) &+ (4)
            let v_value210: Int32 = load(v_channels94, Int32.self)
            let v_cmp95: Bool = v_i_1 < v_value210
            if v_cmp95 {
                block = 14
                continue
            }
            block = 26
            continue
        case 14: // for.body97
            let v_chmuxlist: Int32 = (v_value46) &+ (4)
            let v_arrayidx98: Int32 = (v_chmuxlist) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            v_value217 = load(v_arrayidx98, Int32.self)
            let v_arrayidx99: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            v_value219 = load(v_arrayidx99, Int32.self)
            let v_pcm101: Int32 = (v_vb)
            let v_value221: Int32 = load(v_pcm101, Int32.self)
            let v_arrayidx102: Int32 = (v_value221) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            v_value223 = load(v_arrayidx102, Int32.self)
            let v_div103: Int32 = v_value16 / 2
            v_add_ptr104 = (v_value223) &+ (Int32(truncatingIfNeeded: v_div103) &* 4)
            let v_mode105: Int32 = (v_vb) &+ (40)
            store(v_mode105, Int32(v_value43))
            let v_call106: Int32 = watch__vorbis_block_alloc(v_vb, 60)
            let v_arrayidx107: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx107, Int32(v_call106))
            let v_arrayidx108: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value232: Int32 = load(v_arrayidx108, Int32.self)
            watch_llvm_memset_p0_i32(v_value232, 0, 60, false)
            v_j_1 = 0
            block = 15
            continue
        case 15: // for.cond109
            let v_div110: Int32 = v_value16 / 2
            let v_cmp111: Bool = v_j_1 < v_div110
            if v_cmp111 {
                block = 16
                continue
            }
            block = 17
            continue
        case 16: // for.body113
            let v_add_ptr114: Int32 = (v_value219) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_call115: Float = watch_todB_19(v_add_ptr114)
            let v_conv116: Double = Double(v_call115)
            let v_add117: Double = v_conv116 + Double(bitPattern: 4599886587403677204)
            let v_conv118: Float = Float(v_add117)
            let v_arrayidx119: Int32 = (v_add_ptr104) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx119, Float(v_conv118))
            v_inc121 = v_j_1 &+ 1
            v_j_1 = v_inc121
            block = 15
            continue
        case 17: // for.end122
            watch__vp_noisemask(v_add_ptr16, v_add_ptr104, v_call89)
            let v_arrayidx123: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value255: Float = load(v_arrayidx123, Float.self)
            watch__vp_tonemask(v_add_ptr16, v_value223, v_call92, v_global_ampmax_0, v_value255)
            watch__vp_offset_and_mix(v_add_ptr16, v_call89, v_call92, 1, v_value223, v_value219, v_add_ptr104)
            let v_floor_type: Int32 = (v_value8) &+ (800)
            let v_floorsubmap: Int32 = (v_value46) &+ (1028)
            let v_arrayidx124: Int32 = (v_floorsubmap) &+ (Int32(truncatingIfNeeded: v_value217) &* 4)
            let v_value263: Int32 = load(v_arrayidx124, Int32.self)
            let v_arrayidx125: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_value263) &* 4)
            let v_value265: Int32 = load(v_arrayidx125, Int32.self)
            let v_cmp126: Bool = v_value265 != 1
            if v_cmp126 {
                v_retval_0 = -1
                block = 49
                continue
            }
            block = 18
            continue
        case 18: // if.end129
            let v_flr: Int32 = (v_value12) &+ (48)
            let v_value271: Int32 = load(v_flr, Int32.self)
            let v_floorsubmap130: Int32 = (v_value46) &+ (1028)
            let v_arrayidx131: Int32 = (v_floorsubmap130) &+ (Int32(truncatingIfNeeded: v_value217) &* 4)
            let v_value274: Int32 = load(v_arrayidx131, Int32.self)
            let v_arrayidx132: Int32 = (v_value271) &+ (Int32(truncatingIfNeeded: v_value274) &* 4)
            let v_value276: Int32 = load(v_arrayidx132, Int32.self)
            let v_call133: Int32 = watch_floor1_fit(v_vb, v_value276, v_add_ptr104, v_value223)
            let v_arrayidx134: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value280: Int32 = load(v_arrayidx134, Int32.self)
            let v_arrayidx135: Int32 = (v_value280) &+ (28)
            store(v_arrayidx135, Int32(v_call133))
            let v_call136: Int32 = watch_vorbis_bitrate_managed(v_vb)
            let v_tobool137: Bool = v_call136 != 0
            if v_tobool137 {
                block = 19
                continue
            }
            block = 25
            continue
        case 19: // land.lhs.true
            let v_arrayidx138: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value289: Int32 = load(v_arrayidx138, Int32.self)
            let v_arrayidx139: Int32 = (v_value289) &+ (28)
            let v_value291: Int32 = load(v_arrayidx139, Int32.self)
            let v_tobool140: Bool = v_value291 != 0
            if v_tobool140 {
                block = 20
                continue
            }
            block = 25
            continue
        case 20: // if.then141
            watch__vp_offset_and_mix(v_add_ptr16, v_call89, v_call92, 2, v_value223, v_value219, v_add_ptr104)
            let v_flr142: Int32 = (v_value12) &+ (48)
            let v_value297: Int32 = load(v_flr142, Int32.self)
            let v_floorsubmap143: Int32 = (v_value46) &+ (1028)
            let v_arrayidx144: Int32 = (v_floorsubmap143) &+ (Int32(truncatingIfNeeded: v_value217) &* 4)
            let v_value300: Int32 = load(v_arrayidx144, Int32.self)
            let v_arrayidx145: Int32 = (v_value297) &+ (Int32(truncatingIfNeeded: v_value300) &* 4)
            let v_value302: Int32 = load(v_arrayidx145, Int32.self)
            let v_call146: Int32 = watch_floor1_fit(v_vb, v_value302, v_add_ptr104, v_value223)
            let v_arrayidx147: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value305: Int32 = load(v_arrayidx147, Int32.self)
            let v_arrayidx148: Int32 = (v_value305) &+ (56)
            store(v_arrayidx148, Int32(v_call146))
            watch__vp_offset_and_mix(v_add_ptr16, v_call89, v_call92, 0, v_value223, v_value219, v_add_ptr104)
            let v_flr149: Int32 = (v_value12) &+ (48)
            let v_value310: Int32 = load(v_flr149, Int32.self)
            let v_floorsubmap150: Int32 = (v_value46) &+ (1028)
            let v_arrayidx151: Int32 = (v_floorsubmap150) &+ (Int32(truncatingIfNeeded: v_value217) &* 4)
            let v_value313: Int32 = load(v_arrayidx151, Int32.self)
            let v_arrayidx152: Int32 = (v_value310) &+ (Int32(truncatingIfNeeded: v_value313) &* 4)
            let v_value315: Int32 = load(v_arrayidx152, Int32.self)
            let v_call153: Int32 = watch_floor1_fit(v_vb, v_value315, v_add_ptr104, v_value223)
            let v_arrayidx154: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value318: Int32 = load(v_arrayidx154, Int32.self)
            let v_arrayidx155: Int32 = (v_value318)
            store(v_arrayidx155, Int32(v_call153))
            v_k_0 = 1
            block = 21
            continue
        case 21: // for.cond156
            let v_cmp157: Bool = v_k_0 < 7
            if v_cmp157 {
                block = 22
                continue
            }
            v_k_1 = 8
            block = 23
            continue
        case 22: // for.body159
            let v_flr160: Int32 = (v_value12) &+ (48)
            let v_value330: Int32 = load(v_flr160, Int32.self)
            let v_floorsubmap161: Int32 = (v_value46) &+ (1028)
            let v_arrayidx162: Int32 = (v_floorsubmap161) &+ (Int32(truncatingIfNeeded: v_value217) &* 4)
            let v_value333: Int32 = load(v_arrayidx162, Int32.self)
            let v_arrayidx163: Int32 = (v_value330) &+ (Int32(truncatingIfNeeded: v_value333) &* 4)
            let v_value335: Int32 = load(v_arrayidx163, Int32.self)
            let v_arrayidx164: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value337: Int32 = load(v_arrayidx164, Int32.self)
            let v_arrayidx165: Int32 = (v_value337)
            let v_value339: Int32 = load(v_arrayidx165, Int32.self)
            let v_arrayidx166: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value341: Int32 = load(v_arrayidx166, Int32.self)
            let v_arrayidx167: Int32 = (v_value341) &+ (28)
            let v_value343: Int32 = load(v_arrayidx167, Int32.self)
            let v_mul168: Int32 = v_k_0 &* 65536
            let v_div169: Int32 = v_mul168 / 7
            let v_call170: Int32 = watch_floor1_interpolate_fit(v_vb, v_value335, v_value339, v_value343, v_div169)
            let v_arrayidx171: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value349: Int32 = load(v_arrayidx171, Int32.self)
            let v_arrayidx172: Int32 = (v_value349) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            store(v_arrayidx172, Int32(v_call170))
            v_inc174 = v_k_0 &+ 1
            v_k_0 = v_inc174
            block = 21
            continue
        case 23: // for.cond176
            let v_cmp177: Bool = v_k_1 < 14
            if v_cmp177 {
                block = 24
                continue
            }
            block = 25
            continue
        case 24: // for.body179
            let v_flr180: Int32 = (v_value12) &+ (48)
            let v_value359: Int32 = load(v_flr180, Int32.self)
            let v_floorsubmap181: Int32 = (v_value46) &+ (1028)
            let v_arrayidx182: Int32 = (v_floorsubmap181) &+ (Int32(truncatingIfNeeded: v_value217) &* 4)
            let v_value362: Int32 = load(v_arrayidx182, Int32.self)
            let v_arrayidx183: Int32 = (v_value359) &+ (Int32(truncatingIfNeeded: v_value362) &* 4)
            let v_value364: Int32 = load(v_arrayidx183, Int32.self)
            let v_arrayidx184: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value366: Int32 = load(v_arrayidx184, Int32.self)
            let v_arrayidx185: Int32 = (v_value366) &+ (28)
            let v_value368: Int32 = load(v_arrayidx185, Int32.self)
            let v_arrayidx186: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value370: Int32 = load(v_arrayidx186, Int32.self)
            let v_arrayidx187: Int32 = (v_value370) &+ (56)
            let v_value372: Int32 = load(v_arrayidx187, Int32.self)
            let v_sub188: Int32 = v_k_1 &- 7
            let v_mul189: Int32 = v_sub188 &* 65536
            let v_div190: Int32 = v_mul189 / 7
            let v_call191: Int32 = watch_floor1_interpolate_fit(v_vb, v_value364, v_value368, v_value372, v_div190)
            let v_arrayidx192: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value378: Int32 = load(v_arrayidx192, Int32.self)
            let v_arrayidx193: Int32 = (v_value378) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
            store(v_arrayidx193, Int32(v_call191))
            v_inc195 = v_k_1 &+ 1
            v_k_1 = v_inc195
            block = 23
            continue
        case 25: // for.inc198
            v_inc199 = v_i_1 &+ 1
            v_i_1 = v_inc199
            block = 13
            continue
        case 26: // for.end200
            let v_ampmax201: Int32 = (v_value14) &+ (4)
            store(v_ampmax201, Float(v_global_ampmax_0))
            let v_channels202: Int32 = (v_value6) &+ (4)
            let v_value386: Int32 = load(v_channels202, Int32.self)
            let v_mul203: Int32 = 4 &* v_value386
            v_value388 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul203)))
            let v_channels204: Int32 = (v_value6) &+ (4)
            let v_value390: Int32 = load(v_channels204, Int32.self)
            let v_mul205: Int32 = 4 &* v_value390
            v_value392 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul205)))
            let v_call206: Int32 = watch_vorbis_bitrate_managed(v_vb)
            let v_tobool207: Bool = v_call206 != 0
            let _: Int64 = v_tobool207 ? 1 : 0
            v_cond208 = v_tobool207 ? 0 : 7
            v_k_2 = v_cond208
            block = 27
            continue
        case 27: // for.cond209
            let v_call210: Int32 = watch_vorbis_bitrate_managed(v_vb)
            let v_tobool211: Bool = v_call210 != 0
            let _: Int64 = v_tobool211 ? 1 : 0
            let v_cond212: Int32 = v_tobool211 ? 14 : 7
            let v_cmp213: Bool = v_k_2 <= v_cond212
            if v_cmp213 {
                block = 28
                continue
            }
            v_retval_0 = 0
            block = 49
            continue
        case 28: // for.body215
            let v_packetblob: Int32 = (v_value14) &+ (12)
            let v_arrayidx216: Int32 = (v_packetblob) &+ (Int32(truncatingIfNeeded: v_k_2) &* 4)
            v_value411 = load(v_arrayidx216, Int32.self)
            watch_oggpack_write(v_value411, 0, 1)
            let v_modebits: Int32 = (v_value12) &+ (44)
            let v_value415: Int32 = load(v_modebits, Int32.self)
            watch_oggpack_write(v_value411, v_value43, v_value415)
            let v_W217: Int32 = (v_vb) &+ (28)
            let v_value418: Int32 = load(v_W217, Int32.self)
            let v_tobool218: Bool = v_value418 != 0
            if v_tobool218 {
                block = 29
                continue
            }
            block = 30
            continue
        case 29: // if.then219
            let v_lW220: Int32 = (v_vb) &+ (24)
            let v_value424: Int32 = load(v_lW220, Int32.self)
            watch_oggpack_write(v_value411, v_value424, 1)
            let v_nW221: Int32 = (v_vb) &+ (32)
            let v_value427: Int32 = load(v_nW221, Int32.self)
            watch_oggpack_write(v_value411, v_value427, 1)
            block = 30
            continue
        case 30: // if.end222
            v_i_2 = 0
            block = 31
            continue
        case 31: // for.cond223
            let v_channels224: Int32 = (v_value6) &+ (4)
            let v_value436: Int32 = load(v_channels224, Int32.self)
            let v_cmp225: Bool = v_i_2 < v_value436
            if v_cmp225 {
                block = 32
                continue
            }
            block = 33
            continue
        case 32: // for.body227
            let v_chmuxlist229: Int32 = (v_value46) &+ (4)
            let v_arrayidx230: Int32 = (v_chmuxlist229) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value442: Int32 = load(v_arrayidx230, Int32.self)
            let v_arrayidx231: Int32 = (v_call8) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value444: Int32 = load(v_arrayidx231, Int32.self)
            let v_flr232: Int32 = (v_value12) &+ (48)
            let v_value446: Int32 = load(v_flr232, Int32.self)
            let v_floorsubmap233: Int32 = (v_value46) &+ (1028)
            let v_arrayidx234: Int32 = (v_floorsubmap233) &+ (Int32(truncatingIfNeeded: v_value442) &* 4)
            let v_value449: Int32 = load(v_arrayidx234, Int32.self)
            let v_arrayidx235: Int32 = (v_value446) &+ (Int32(truncatingIfNeeded: v_value449) &* 4)
            let v_value451: Int32 = load(v_arrayidx235, Int32.self)
            let v_arrayidx236: Int32 = (v_call11) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value453: Int32 = load(v_arrayidx236, Int32.self)
            let v_arrayidx237: Int32 = (v_value453) &+ (Int32(truncatingIfNeeded: v_k_2) &* 4)
            let v_value455: Int32 = load(v_arrayidx237, Int32.self)
            let v_call238: Int32 = watch_floor1_encode(v_value411, v_vb, v_value451, v_value455, v_value444)
            let v_arrayidx239: Int32 = (v_value20) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx239, Int32(v_call238))
            v_inc241 = v_i_2 &+ 1
            v_i_2 = v_inc241
            block = 31
            continue
        case 33: // for.end242
            let v_psy_g_param: Int32 = (v_value8) &+ (2868)
            let v_psy_g_param243: Int32 = (v_value8) &+ (2868)
            let v_sliding_lowpass: Int32 = (v_psy_g_param243) &+ (372)
            let v_W244: Int32 = (v_vb) &+ (28)
            let v_value465: Int32 = load(v_W244, Int32.self)
            let v_arrayidx245: Int32 = (v_sliding_lowpass) &+ (Int32(truncatingIfNeeded: v_value465) &* 60)
            let v_arrayidx246: Int32 = (v_arrayidx245) &+ (Int32(truncatingIfNeeded: v_k_2) &* 4)
            let v_value468: Int32 = load(v_arrayidx246, Int32.self)
            let v_channels247: Int32 = (v_value6) &+ (4)
            let v_value470: Int32 = load(v_channels247, Int32.self)
            watch__vp_couple_quantize_normalize(v_k_2, v_psy_g_param, v_add_ptr16, v_value46, v_call, v_call8, v_value20, v_value468, v_value470)
            v_i_3 = 0
            block = 34
            continue
        case 34: // for.cond248
            let v_submaps: Int32 = (v_value46)
            let v_value479: Int32 = load(v_submaps, Int32.self)
            let v_cmp249: Bool = v_i_3 < v_value479
            if v_cmp249 {
                block = 35
                continue
            }
            block = 48
            continue
        case 35: // for.body251
            let v_residuesubmap: Int32 = (v_value46) &+ (1092)
            let v_arrayidx252: Int32 = (v_residuesubmap) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            v_value485 = load(v_arrayidx252, Int32.self)
            (v_j_2, v_ch_in_bundle_0) = (0, 0)
            block = 36
            continue
        case 36: // for.cond253
            let v_channels254: Int32 = (v_value6) &+ (4)
            let v_value494: Int32 = load(v_channels254, Int32.self)
            let v_cmp255: Bool = v_j_2 < v_value494
            if v_cmp255 {
                block = 37
                continue
            }
            block = 42
            continue
        case 37: // for.body257
            let v_chmuxlist258: Int32 = (v_value46) &+ (4)
            let v_arrayidx259: Int32 = (v_chmuxlist258) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value501: Int32 = load(v_arrayidx259, Int32.self)
            let v_cmp260: Bool = v_value501 == v_i_3
            if v_cmp260 {
                block = 38
                continue
            }
            v_ch_in_bundle_1 = v_ch_in_bundle_0
            block = 41
            continue
        case 38: // if.then262
            let v_arrayidx263: Int32 = (v_value392) &+ (Int32(truncatingIfNeeded: v_ch_in_bundle_0) &* 4)
            store(v_arrayidx263, Int32(0))
            let v_arrayidx264: Int32 = (v_value20) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value508: Int32 = load(v_arrayidx264, Int32.self)
            let v_tobool265: Bool = v_value508 != 0
            if v_tobool265 {
                block = 39
                continue
            }
            block = 40
            continue
        case 39: // if.then266
            let v_arrayidx267: Int32 = (v_value392) &+ (Int32(truncatingIfNeeded: v_ch_in_bundle_0) &* 4)
            store(v_arrayidx267, Int32(1))
            block = 40
            continue
        case 40: // if.end268
            let v_arrayidx269: Int32 = (v_call8) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value517: Int32 = load(v_arrayidx269, Int32.self)
            v_inc270 = v_ch_in_bundle_0 &+ 1
            let v_arrayidx271: Int32 = (v_value388) &+ (Int32(truncatingIfNeeded: v_ch_in_bundle_0) &* 4)
            store(v_arrayidx271, Int32(v_value517))
            v_ch_in_bundle_1 = v_inc270
            block = 41
            continue
        case 41: // for.inc273
            v_inc274 = v_j_2 &+ 1
            (v_j_2, v_ch_in_bundle_0) = (v_inc274, v_ch_in_bundle_1)
            block = 36
            continue
        case 42: // for.end275
            let v_residue_type: Int32 = (v_value8) &+ (1312)
            let v_arrayidx276: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_value485) &* 4)
            let v_value525: Int32 = load(v_arrayidx276, Int32.self)
            let v_arrayidx277: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value525) &* 4)
            let v_value527: Int32 = load(v_arrayidx277, Int32.self)
            let v_class: Int32 = (v_value527) &+ (20)
            let v_value529: Int32 = load(v_class, Int32.self)
            let v_residue: Int32 = (v_value12) &+ (52)
            let v_value531: Int32 = load(v_residue, Int32.self)
            let v_arrayidx278: Int32 = (v_value531) &+ (Int32(truncatingIfNeeded: v_value485) &* 4)
            let v_value533: Int32 = load(v_arrayidx278, Int32.self)
            v_call279 = unsafeBitCast(Int(truncatingIfNeeded: v_value529), to: (@convention(c) (Int32, Int32, Int32, Int32, Int32) -> Int32).self)(v_vb, v_value533, v_value388, v_value392, v_ch_in_bundle_0)
            (v_j_3, v_ch_in_bundle_2) = (0, 0)
            block = 43
            continue
        case 43: // for.cond280
            let v_channels281: Int32 = (v_value6) &+ (4)
            let v_value543: Int32 = load(v_channels281, Int32.self)
            let v_cmp282: Bool = v_j_3 < v_value543
            if v_cmp282 {
                block = 44
                continue
            }
            block = 47
            continue
        case 44: // for.body284
            let v_chmuxlist285: Int32 = (v_value46) &+ (4)
            let v_arrayidx286: Int32 = (v_chmuxlist285) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value549: Int32 = load(v_arrayidx286, Int32.self)
            let v_cmp287: Bool = v_value549 == v_i_3
            if v_cmp287 {
                block = 45
                continue
            }
            v_ch_in_bundle_3 = v_ch_in_bundle_2
            block = 46
            continue
        case 45: // if.then289
            let v_arrayidx290: Int32 = (v_call8) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value554: Int32 = load(v_arrayidx290, Int32.self)
            v_inc291 = v_ch_in_bundle_2 &+ 1
            let v_arrayidx292: Int32 = (v_value388) &+ (Int32(truncatingIfNeeded: v_ch_in_bundle_2) &* 4)
            store(v_arrayidx292, Int32(v_value554))
            v_ch_in_bundle_3 = v_inc291
            block = 46
            continue
        case 46: // for.inc294
            v_inc295 = v_j_3 &+ 1
            (v_j_3, v_ch_in_bundle_2) = (v_inc295, v_ch_in_bundle_3)
            block = 43
            continue
        case 47: // for.end296
            let v_residue_type297: Int32 = (v_value8) &+ (1312)
            let v_arrayidx298: Int32 = (v_residue_type297) &+ (Int32(truncatingIfNeeded: v_value485) &* 4)
            let v_value562: Int32 = load(v_arrayidx298, Int32.self)
            let v_arrayidx299: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value562) &* 4)
            let v_value564: Int32 = load(v_arrayidx299, Int32.self)
            let v_forward: Int32 = (v_value564) &+ (24)
            let v_value566: Int32 = load(v_forward, Int32.self)
            let v_residue300: Int32 = (v_value12) &+ (52)
            let v_value568: Int32 = load(v_residue300, Int32.self)
            let v_arrayidx301: Int32 = (v_value568) &+ (Int32(truncatingIfNeeded: v_value485) &* 4)
            let v_value570: Int32 = load(v_arrayidx301, Int32.self)
            _ = unsafeBitCast(Int(truncatingIfNeeded: v_value566), to: (@convention(c) (Int32, Int32, Int32, Int32, Int32, Int32, Int32, Int32) -> Int32).self)(v_value411, v_vb, v_value570, v_value388, v_value392, v_ch_in_bundle_2, v_call279, v_i_3)
            v_inc304 = v_i_3 &+ 1
            v_i_3 = v_inc304
            block = 34
            continue
        case 48: // for.inc306
            v_inc307 = v_k_2 &+ 1
            v_k_2 = v_inc307
            block = 27
            continue
        case 49: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_mapping0_free_info(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_i, 0, 3208, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch_mapping0_inverse(_ v_vb: Int32, _ v_l: Int32) -> Int32 {
    var v_ch_in_bundle_0: Int32 = 0
    var v_ch_in_bundle_1: Int32 = 0
    var v_dec: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc121: Int32 = 0
    var v_inc147: Int32 = 0
    var v_inc160: Int32 = 0
    var v_inc41: Int32 = 0
    var v_inc63: Int32 = 0
    var v_inc67: Int32 = 0
    var v_inc77: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_sub: Int32 = 0
    var v_value14: Int32 = 0
    var v_value20: Int32 = 0
    var v_value210: Int32 = 0
    var v_value217: Int32 = 0
    var v_value228: Float = 0
    var v_value230: Float = 0
    var v_value24: Int32 = 0
    var v_value28: Int32 = 0
    var v_value32: Int32 = 0
    var v_value5: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vd1: Int32 = (v_vb) &+ (64)
            let v_value3: Int32 = load(v_vd1, Int32.self)
            let v_vi2: Int32 = (v_value3) &+ (4)
            v_value5 = load(v_vi2, Int32.self)
            let v_codec_setup: Int32 = (v_value5) &+ (28)
            v_value7 = load(v_codec_setup, Int32.self)
            let v_backend_state: Int32 = (v_value3) &+ (104)
            v_value9 = load(v_backend_state, Int32.self)
            let v_blocksizes: Int32 = (v_value7)
            let v_W: Int32 = (v_vb) &+ (28)
            let v_value12: Int32 = load(v_W, Int32.self)
            let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value12) &* 4)
            v_value14 = load(v_arrayidx, Int32.self)
            let v_pcmend: Int32 = (v_vb) &+ (36)
            store(v_pcmend, Int32(v_value14))
            let v_channels: Int32 = (v_value5) &+ (4)
            let v_value18: Int32 = load(v_channels, Int32.self)
            let v_mul: Int32 = 4 &* v_value18
            v_value20 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_channels3: Int32 = (v_value5) &+ (4)
            let v_value22: Int32 = load(v_channels3, Int32.self)
            let v_mul4: Int32 = 4 &* v_value22
            v_value24 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul4)))
            let v_channels5: Int32 = (v_value5) &+ (4)
            let v_value26: Int32 = load(v_channels5, Int32.self)
            let v_mul6: Int32 = 4 &* v_value26
            v_value28 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul6)))
            let v_channels7: Int32 = (v_value5) &+ (4)
            let v_value30: Int32 = load(v_channels7, Int32.self)
            let v_mul8: Int32 = 4 &* v_value30
            v_value32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul8)))
            v_i_0 = 0
            block = 1
            continue
        case 1: // for.cond
            let v_channels9: Int32 = (v_value5) &+ (4)
            let v_value40: Int32 = load(v_channels9, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value40
            if v_cmp {
                block = 2
                continue
            }
            v_i_1 = 0
            block = 6
            continue
        case 2: // for.body
            let v_chmuxlist: Int32 = (v_l) &+ (4)
            let v_arrayidx10: Int32 = (v_chmuxlist) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value47: Int32 = load(v_arrayidx10, Int32.self)
            let v_floor_type: Int32 = (v_value7) &+ (800)
            let v_floorsubmap: Int32 = (v_l) &+ (1028)
            let v_arrayidx11: Int32 = (v_floorsubmap) &+ (Int32(truncatingIfNeeded: v_value47) &* 4)
            let v_value51: Int32 = load(v_arrayidx11, Int32.self)
            let v_arrayidx12: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_value51) &* 4)
            let v_value53: Int32 = load(v_arrayidx12, Int32.self)
            let v_arrayidx13: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value53) &* 4)
            let v_value55: Int32 = load(v_arrayidx13, Int32.self)
            let v_inverse1: Int32 = (v_value55) &+ (20)
            let v_value57: Int32 = load(v_inverse1, Int32.self)
            let v_flr: Int32 = (v_value9) &+ (48)
            let v_value59: Int32 = load(v_flr, Int32.self)
            let v_floorsubmap14: Int32 = (v_l) &+ (1028)
            let v_arrayidx15: Int32 = (v_floorsubmap14) &+ (Int32(truncatingIfNeeded: v_value47) &* 4)
            let v_value62: Int32 = load(v_arrayidx15, Int32.self)
            let v_arrayidx16: Int32 = (v_value59) &+ (Int32(truncatingIfNeeded: v_value62) &* 4)
            let v_value64: Int32 = load(v_arrayidx16, Int32.self)
            let v_call: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value57), to: (@convention(c) (Int32, Int32) -> Int32).self)(v_vb, v_value64)
            let v_arrayidx17: Int32 = (v_value32) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx17, Int32(v_call))
            let v_arrayidx18: Int32 = (v_value32) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value69: Int32 = load(v_arrayidx18, Int32.self)
            let v_tobool: Bool = v_value69 != 0
            if v_tobool {
                block = 3
                continue
            }
            block = 4
            continue
        case 3: // if.then
            let v_arrayidx19: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx19, Int32(1))
            block = 5
            continue
        case 4: // if.else
            let v_arrayidx20: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx20, Int32(0))
            block = 5
            continue
        case 5: // if.end
            let v_pcm: Int32 = (v_vb)
            let v_value81: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx21: Int32 = (v_value81) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value83: Int32 = load(v_arrayidx21, Int32.self)
            let v_mul22: Int32 = 4 &* v_value14
            let v_div: Int32 = Int32(bitPattern: UInt32(bitPattern: v_mul22) / UInt32(bitPattern: 2))
            watch_llvm_memset_p0_i32(v_value83, 0, v_div, false)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 1
            continue
        case 6: // for.cond23
            let v_coupling_steps: Int32 = (v_l) &+ (1156)
            let v_value93: Int32 = load(v_coupling_steps, Int32.self)
            let v_cmp24: Bool = v_i_1 < v_value93
            if v_cmp24 {
                block = 7
                continue
            }
            v_i_2 = 0
            block = 11
            continue
        case 7: // for.body25
            let v_coupling_mag: Int32 = (v_l) &+ (1160)
            let v_arrayidx26: Int32 = (v_coupling_mag) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value100: Int32 = load(v_arrayidx26, Int32.self)
            let v_arrayidx27: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_value100) &* 4)
            let v_value102: Int32 = load(v_arrayidx27, Int32.self)
            let v_tobool28: Bool = v_value102 != 0
            if v_tobool28 {
                block = 9
                continue
            }
            block = 8
            continue
        case 8: // lor.lhs.false
            let v_coupling_ang: Int32 = (v_l) &+ (2184)
            let v_arrayidx29: Int32 = (v_coupling_ang) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value109: Int32 = load(v_arrayidx29, Int32.self)
            let v_arrayidx30: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_value109) &* 4)
            let v_value111: Int32 = load(v_arrayidx30, Int32.self)
            let v_tobool31: Bool = v_value111 != 0
            if v_tobool31 {
                block = 9
                continue
            }
            block = 10
            continue
        case 9: // if.then32
            let v_coupling_mag33: Int32 = (v_l) &+ (1160)
            let v_arrayidx34: Int32 = (v_coupling_mag33) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value116: Int32 = load(v_arrayidx34, Int32.self)
            let v_arrayidx35: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_value116) &* 4)
            store(v_arrayidx35, Int32(1))
            let v_coupling_ang36: Int32 = (v_l) &+ (2184)
            let v_arrayidx37: Int32 = (v_coupling_ang36) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value121: Int32 = load(v_arrayidx37, Int32.self)
            let v_arrayidx38: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_value121) &* 4)
            store(v_arrayidx38, Int32(1))
            block = 10
            continue
        case 10: // for.inc40
            v_inc41 = v_i_1 &+ 1
            v_i_1 = v_inc41
            block = 6
            continue
        case 11: // for.cond43
            let v_submaps: Int32 = (v_l)
            let v_value130: Int32 = load(v_submaps, Int32.self)
            let v_cmp44: Bool = v_i_2 < v_value130
            if v_cmp44 {
                (v_ch_in_bundle_0, v_j_0) = (0, 0)
                block = 12
                continue
            }
            block = 20
            continue
        case 12: // for.cond46
            let v_channels47: Int32 = (v_value5) &+ (4)
            let v_value141: Int32 = load(v_channels47, Int32.self)
            let v_cmp48: Bool = v_j_0 < v_value141
            if v_cmp48 {
                block = 13
                continue
            }
            block = 19
            continue
        case 13: // for.body49
            let v_chmuxlist50: Int32 = (v_l) &+ (4)
            let v_arrayidx51: Int32 = (v_chmuxlist50) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value147: Int32 = load(v_arrayidx51, Int32.self)
            let v_cmp52: Bool = v_value147 == v_i_2
            if v_cmp52 {
                block = 14
                continue
            }
            v_ch_in_bundle_1 = v_ch_in_bundle_0
            block = 18
            continue
        case 14: // if.then53
            let v_arrayidx54: Int32 = (v_value28) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value152: Int32 = load(v_arrayidx54, Int32.self)
            let v_tobool55: Bool = v_value152 != 0
            if v_tobool55 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then56
            let v_arrayidx57: Int32 = (v_value24) &+ (Int32(truncatingIfNeeded: v_ch_in_bundle_0) &* 4)
            store(v_arrayidx57, Int32(1))
            block = 17
            continue
        case 16: // if.else58
            let v_arrayidx59: Int32 = (v_value24) &+ (Int32(truncatingIfNeeded: v_ch_in_bundle_0) &* 4)
            store(v_arrayidx59, Int32(0))
            block = 17
            continue
        case 17: // if.end60
            let v_pcm61: Int32 = (v_vb)
            let v_value165: Int32 = load(v_pcm61, Int32.self)
            let v_arrayidx62: Int32 = (v_value165) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value167: Int32 = load(v_arrayidx62, Int32.self)
            v_inc63 = v_ch_in_bundle_0 &+ 1
            let v_arrayidx64: Int32 = (v_value20) &+ (Int32(truncatingIfNeeded: v_ch_in_bundle_0) &* 4)
            store(v_arrayidx64, Int32(v_value167))
            v_ch_in_bundle_1 = v_inc63
            block = 18
            continue
        case 18: // for.inc66
            v_inc67 = v_j_0 &+ 1
            (v_ch_in_bundle_0, v_j_0) = (v_ch_in_bundle_1, v_inc67)
            block = 12
            continue
        case 19: // for.end68
            let v_residue_type: Int32 = (v_value7) &+ (1312)
            let v_residuesubmap: Int32 = (v_l) &+ (1092)
            let v_arrayidx69: Int32 = (v_residuesubmap) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value176: Int32 = load(v_arrayidx69, Int32.self)
            let v_arrayidx70: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_value176) &* 4)
            let v_value178: Int32 = load(v_arrayidx70, Int32.self)
            let v_arrayidx71: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value178) &* 4)
            let v_value180: Int32 = load(v_arrayidx71, Int32.self)
            let v_inverse: Int32 = (v_value180) &+ (28)
            let v_value182: Int32 = load(v_inverse, Int32.self)
            let v_residue: Int32 = (v_value9) &+ (52)
            let v_value184: Int32 = load(v_residue, Int32.self)
            let v_residuesubmap72: Int32 = (v_l) &+ (1092)
            let v_arrayidx73: Int32 = (v_residuesubmap72) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value187: Int32 = load(v_arrayidx73, Int32.self)
            let v_arrayidx74: Int32 = (v_value184) &+ (Int32(truncatingIfNeeded: v_value187) &* 4)
            let v_value189: Int32 = load(v_arrayidx74, Int32.self)
            _ = unsafeBitCast(Int(truncatingIfNeeded: v_value182), to: (@convention(c) (Int32, Int32, Int32, Int32, Int32) -> Int32).self)(v_vb, v_value189, v_value20, v_value24, v_ch_in_bundle_0)
            v_inc77 = v_i_2 &+ 1
            v_i_2 = v_inc77
            block = 11
            continue
        case 20: // for.end78
            let v_coupling_steps79: Int32 = (v_l) &+ (1156)
            let v_value193: Int32 = load(v_coupling_steps79, Int32.self)
            v_sub = v_value193 &- 1
            v_i_3 = v_sub
            block = 21
            continue
        case 21: // for.cond80
            let v_cmp81: Bool = v_i_3 >= 0
            if v_cmp81 {
                block = 22
                continue
            }
            v_i_4 = 0
            block = 33
            continue
        case 22: // for.body82
            let v_pcm83: Int32 = (v_vb)
            let v_value205: Int32 = load(v_pcm83, Int32.self)
            let v_coupling_mag84: Int32 = (v_l) &+ (1160)
            let v_arrayidx85: Int32 = (v_coupling_mag84) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value208: Int32 = load(v_arrayidx85, Int32.self)
            let v_arrayidx86: Int32 = (v_value205) &+ (Int32(truncatingIfNeeded: v_value208) &* 4)
            v_value210 = load(v_arrayidx86, Int32.self)
            let v_pcm87: Int32 = (v_vb)
            let v_value212: Int32 = load(v_pcm87, Int32.self)
            let v_coupling_ang88: Int32 = (v_l) &+ (2184)
            let v_arrayidx89: Int32 = (v_coupling_ang88) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value215: Int32 = load(v_arrayidx89, Int32.self)
            let v_arrayidx90: Int32 = (v_value212) &+ (Int32(truncatingIfNeeded: v_value215) &* 4)
            v_value217 = load(v_arrayidx90, Int32.self)
            v_j_1 = 0
            block = 23
            continue
        case 23: // for.cond91
            let v_div92: Int32 = v_value14 / 2
            let v_cmp93: Bool = v_j_1 < v_div92
            if v_cmp93 {
                block = 24
                continue
            }
            block = 32
            continue
        case 24: // for.body94
            let v_arrayidx95: Int32 = (v_value210) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            v_value228 = load(v_arrayidx95, Float.self)
            let v_arrayidx96: Int32 = (v_value217) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            v_value230 = load(v_arrayidx96, Float.self)
            let v_cmp97: Bool = v_value228 > Float(bitPattern: 0)
            if v_cmp97 {
                block = 25
                continue
            }
            block = 28
            continue
        case 25: // if.then98
            let v_cmp99: Bool = v_value230 > Float(bitPattern: 0)
            if v_cmp99 {
                block = 26
                continue
            }
            block = 27
            continue
        case 26: // if.then100
            let v_arrayidx101: Int32 = (v_value210) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx101, Float(v_value228))
            let v_sub102: Float = v_value228 - v_value230
            let v_arrayidx103: Int32 = (v_value217) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx103, Float(v_sub102))
            block = 31
            continue
        case 27: // if.else104
            let v_arrayidx105: Int32 = (v_value217) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx105, Float(v_value228))
            let v_add: Float = v_value228 + v_value230
            let v_arrayidx106: Int32 = (v_value210) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx106, Float(v_add))
            block = 31
            continue
        case 28: // if.else108
            let v_cmp109: Bool = v_value230 > Float(bitPattern: 0)
            if v_cmp109 {
                block = 29
                continue
            }
            block = 30
            continue
        case 29: // if.then110
            let v_arrayidx111: Int32 = (v_value210) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx111, Float(v_value228))
            let v_add112: Float = v_value228 + v_value230
            let v_arrayidx113: Int32 = (v_value217) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx113, Float(v_add112))
            block = 31
            continue
        case 30: // if.else114
            let v_arrayidx115: Int32 = (v_value217) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx115, Float(v_value228))
            let v_sub116: Float = v_value228 - v_value230
            let v_arrayidx117: Int32 = (v_value210) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx117, Float(v_sub116))
            block = 31
            continue
        case 31: // for.inc120
            v_inc121 = v_j_1 &+ 1
            v_j_1 = v_inc121
            block = 23
            continue
        case 32: // for.inc123
            v_dec = v_i_3 &+ -1
            v_i_3 = v_dec
            block = 21
            continue
        case 33: // for.cond125
            let v_channels126: Int32 = (v_value5) &+ (4)
            let v_value273: Int32 = load(v_channels126, Int32.self)
            let v_cmp127: Bool = v_i_4 < v_value273
            if v_cmp127 {
                block = 34
                continue
            }
            v_i_5 = 0
            block = 35
            continue
        case 34: // for.body128
            let v_pcm130: Int32 = (v_vb)
            let v_value278: Int32 = load(v_pcm130, Int32.self)
            let v_arrayidx131: Int32 = (v_value278) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value280: Int32 = load(v_arrayidx131, Int32.self)
            let v_chmuxlist133: Int32 = (v_l) &+ (4)
            let v_arrayidx134: Int32 = (v_chmuxlist133) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value283: Int32 = load(v_arrayidx134, Int32.self)
            let v_floor_type135: Int32 = (v_value7) &+ (800)
            let v_floorsubmap136: Int32 = (v_l) &+ (1028)
            let v_arrayidx137: Int32 = (v_floorsubmap136) &+ (Int32(truncatingIfNeeded: v_value283) &* 4)
            let v_value287: Int32 = load(v_arrayidx137, Int32.self)
            let v_arrayidx138: Int32 = (v_floor_type135) &+ (Int32(truncatingIfNeeded: v_value287) &* 4)
            let v_value289: Int32 = load(v_arrayidx138, Int32.self)
            let v_arrayidx139: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value289) &* 4)
            let v_value291: Int32 = load(v_arrayidx139, Int32.self)
            let v_inverse2: Int32 = (v_value291) &+ (24)
            let v_value293: Int32 = load(v_inverse2, Int32.self)
            let v_flr140: Int32 = (v_value9) &+ (48)
            let v_value295: Int32 = load(v_flr140, Int32.self)
            let v_floorsubmap141: Int32 = (v_l) &+ (1028)
            let v_arrayidx142: Int32 = (v_floorsubmap141) &+ (Int32(truncatingIfNeeded: v_value283) &* 4)
            let v_value298: Int32 = load(v_arrayidx142, Int32.self)
            let v_arrayidx143: Int32 = (v_value295) &+ (Int32(truncatingIfNeeded: v_value298) &* 4)
            let v_value300: Int32 = load(v_arrayidx143, Int32.self)
            let v_arrayidx144: Int32 = (v_value32) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value302: Int32 = load(v_arrayidx144, Int32.self)
            _ = unsafeBitCast(Int(truncatingIfNeeded: v_value293), to: (@convention(c) (Int32, Int32, Int32, Int32) -> Int32).self)(v_vb, v_value300, v_value302, v_value280)
            v_inc147 = v_i_4 &+ 1
            v_i_4 = v_inc147
            block = 33
            continue
        case 35: // for.cond149
            let v_channels150: Int32 = (v_value5) &+ (4)
            let v_value309: Int32 = load(v_channels150, Int32.self)
            let v_cmp151: Bool = v_i_5 < v_value309
            if v_cmp151 {
                block = 36
                continue
            }
            block = 37
            continue
        case 36: // for.body152
            let v_pcm154: Int32 = (v_vb)
            let v_value314: Int32 = load(v_pcm154, Int32.self)
            let v_arrayidx155: Int32 = (v_value314) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value316: Int32 = load(v_arrayidx155, Int32.self)
            let v_transform: Int32 = (v_value9) &+ (12)
            let v_W156: Int32 = (v_vb) &+ (28)
            let v_value319: Int32 = load(v_W156, Int32.self)
            let v_arrayidx157: Int32 = (v_transform) &+ (Int32(truncatingIfNeeded: v_value319) &* 4)
            let v_value321: Int32 = load(v_arrayidx157, Int32.self)
            let v_arrayidx158: Int32 = (v_value321)
            let v_value323: Int32 = load(v_arrayidx158, Int32.self)
            watch_mdct_backward(v_value323, v_value316, v_value316)
            v_inc160 = v_i_5 &+ 1
            v_i_5 = v_inc160
            block = 35
            continue
        case 37: // for.end161
            return 0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_mapping0_pack(_ v_vi: Int32, _ v_vm: Int32, _ v_opb: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc24: Int32 = 0
    var v_inc34: Int32 = 0
    let v_submaps: Int32 = (v_vm)
    let v_value4: Int32 = load(v_submaps, Int32.self)
    let v_cmp: Bool = v_value4 > 1
    if v_cmp {
        watch_oggpack_write(v_opb, 1, 1)
        let v_submaps1: Int32 = (v_vm)
        let v_value13: Int32 = load(v_submaps1, Int32.self)
        let v_sub: Int32 = v_value13 &- 1
        watch_oggpack_write(v_opb, v_sub, 4)
    } else {
        watch_oggpack_write(v_opb, 0, 1)
    }
    let v_coupling_steps: Int32 = (v_vm) &+ (1156)
    let v_value21: Int32 = load(v_coupling_steps, Int32.self)
    let v_cmp2: Bool = v_value21 > 0
    if v_cmp2 {
        watch_oggpack_write(v_opb, 1, 1)
        let v_coupling_steps4: Int32 = (v_vm) &+ (1156)
        let v_value28: Int32 = load(v_coupling_steps4, Int32.self)
        let v_sub5: Int32 = v_value28 &- 1
        watch_oggpack_write(v_opb, v_sub5, 8)
        v_i_0 = 0
        loop5: while true {
            let v_coupling_steps6: Int32 = (v_vm) &+ (1156)
            let v_value37: Int32 = load(v_coupling_steps6, Int32.self)
            let v_cmp7: Bool = v_i_0 < v_value37
            if v_cmp7 {
                let v_coupling_mag: Int32 = (v_vm) &+ (1160)
                let v_arrayidx: Int32 = (v_coupling_mag) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value43: Int32 = load(v_arrayidx, Int32.self)
                let v_channels: Int32 = (v_vi) &+ (4)
                let v_value45: Int32 = load(v_channels, Int32.self)
                let v_sub8: Int32 = v_value45 &- 1
                let v_call: Int32 = watch_ov_ilog(v_sub8)
                watch_oggpack_write(v_opb, v_value43, v_call)
                let v_coupling_ang: Int32 = (v_vm) &+ (2184)
                let v_arrayidx9: Int32 = (v_coupling_ang) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value52: Int32 = load(v_arrayidx9, Int32.self)
                let v_channels10: Int32 = (v_vi) &+ (4)
                let v_value54: Int32 = load(v_channels10, Int32.self)
                let v_sub11: Int32 = v_value54 &- 1
                let v_call12: Int32 = watch_ov_ilog(v_sub11)
                watch_oggpack_write(v_opb, v_value52, v_call12)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop5
            } else {
                break loop5
            }
        }
    } else {
        watch_oggpack_write(v_opb, 0, 1)
    }
    watch_oggpack_write(v_opb, 0, 2)
    let v_submaps15: Int32 = (v_vm)
    let v_value63: Int32 = load(v_submaps15, Int32.self)
    let v_cmp16: Bool = v_value63 > 1
    if v_cmp16 {
        v_i_1 = 0
        loop9: while true {
            let v_channels19: Int32 = (v_vi) &+ (4)
            let v_value72: Int32 = load(v_channels19, Int32.self)
            let v_cmp20: Bool = v_i_1 < v_value72
            if v_cmp20 {
                let v_chmuxlist: Int32 = (v_vm) &+ (4)
                let v_arrayidx22: Int32 = (v_chmuxlist) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                let v_value77: Int32 = load(v_arrayidx22, Int32.self)
                watch_oggpack_write(v_opb, v_value77, 4)
                v_inc24 = v_i_1 &+ 1
                v_i_1 = v_inc24
                continue loop9
            } else {
                break loop9
            }
        }
    } else {
    }
    v_i_2 = 0
    loop12: while true {
        let v_submaps28: Int32 = (v_vm)
        let v_value86: Int32 = load(v_submaps28, Int32.self)
        let v_cmp29: Bool = v_i_2 < v_value86
        if v_cmp29 {
            watch_oggpack_write(v_opb, 0, 8)
            let v_floorsubmap: Int32 = (v_vm) &+ (1028)
            let v_arrayidx31: Int32 = (v_floorsubmap) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value93: Int32 = load(v_arrayidx31, Int32.self)
            watch_oggpack_write(v_opb, v_value93, 8)
            let v_residuesubmap: Int32 = (v_vm) &+ (1092)
            let v_arrayidx32: Int32 = (v_residuesubmap) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value97: Int32 = load(v_arrayidx32, Int32.self)
            watch_oggpack_write(v_opb, v_value97, 8)
            v_inc34 = v_i_2 &+ 1
            v_i_2 = v_inc34
            continue loop12
        } else {
            break loop12
        }
    }
    return
}

func watch_mapping0_unpack(_ v_vi: Int32, _ v_opb: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call1: Int32 = 0
    var v_call13: Int32 = 0
    var v_call29: Int32 = 0
    var v_call33: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc103: Int32 = 0
    var v_inc72: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value5: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_call = watch_calloc(1, 3208)
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value5 = load(v_codec_setup, Int32.self)
            let v_channels: Int32 = (v_vi) &+ (4)
            let v_value7: Int32 = load(v_channels, Int32.self)
            let v_cmp: Bool = v_value7 <= 0
            if v_cmp {
                block = 26
                continue
            }
            block = 1
            continue
        case 1: // if.end
            v_call1 = watch_oggpack_read(v_opb, 1)
            let v_cmp2: Bool = v_call1 < 0
            if v_cmp2 {
                block = 26
                continue
            }
            block = 2
            continue
        case 2: // if.end4
            let v_tobool: Bool = v_call1 != 0
            if v_tobool {
                block = 3
                continue
            }
            block = 4
            continue
        case 3: // if.then5
            let v_call6: Int32 = watch_oggpack_read(v_opb, 4)
            let v_add: Int32 = v_call6 &+ 1
            let v_submaps: Int32 = (v_call)
            store(v_submaps, Int32(v_add))
            let v_submaps7: Int32 = (v_call)
            let v_value27: Int32 = load(v_submaps7, Int32.self)
            let v_cmp8: Bool = v_value27 <= 0
            if v_cmp8 {
                block = 26
                continue
            }
            block = 5
            continue
        case 4: // if.else
            let v_submaps11: Int32 = (v_call)
            store(v_submaps11, Int32(1))
            block = 5
            continue
        case 5: // if.end12
            v_call13 = watch_oggpack_read(v_opb, 1)
            let v_cmp14: Bool = v_call13 < 0
            if v_cmp14 {
                block = 26
                continue
            }
            block = 6
            continue
        case 6: // if.end16
            let v_tobool17: Bool = v_call13 != 0
            if v_tobool17 {
                block = 7
                continue
            }
            block = 13
            continue
        case 7: // if.then18
            let v_call19: Int32 = watch_oggpack_read(v_opb, 8)
            let v_add20: Int32 = v_call19 &+ 1
            let v_coupling_steps: Int32 = (v_call) &+ (1156)
            store(v_coupling_steps, Int32(v_add20))
            let v_coupling_steps21: Int32 = (v_call) &+ (1156)
            let v_value47: Int32 = load(v_coupling_steps21, Int32.self)
            let v_cmp22: Bool = v_value47 <= 0
            if v_cmp22 {
                block = 26
                continue
            }
            v_i_0 = 0
            block = 8
            continue
        case 8: // for.cond
            let v_coupling_steps25: Int32 = (v_call) &+ (1156)
            let v_value55: Int32 = load(v_coupling_steps25, Int32.self)
            let v_cmp26: Bool = v_i_0 < v_value55
            if v_cmp26 {
                block = 9
                continue
            }
            block = 13
            continue
        case 9: // for.body
            let v_channels27: Int32 = (v_vi) &+ (4)
            let v_value60: Int32 = load(v_channels27, Int32.self)
            let v_sub: Int32 = v_value60 &- 1
            let v_call28: Int32 = watch_ov_ilog(v_sub)
            v_call29 = watch_oggpack_read(v_opb, v_call28)
            let v_coupling_mag: Int32 = (v_call) &+ (1160)
            let v_arrayidx: Int32 = (v_coupling_mag) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx, Int32(v_call29))
            let v_channels30: Int32 = (v_vi) &+ (4)
            let v_value69: Int32 = load(v_channels30, Int32.self)
            let v_sub31: Int32 = v_value69 &- 1
            let v_call32: Int32 = watch_ov_ilog(v_sub31)
            v_call33 = watch_oggpack_read(v_opb, v_call32)
            let v_coupling_ang: Int32 = (v_call) &+ (2184)
            let v_arrayidx34: Int32 = (v_coupling_ang) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx34, Int32(v_call33))
            let v_cmp35: Bool = v_call29 < 0
            let v_cmp36: Bool = v_call33 < 0
            let v_or_cond: Bool = v_cmp35 ? true : v_cmp36
            let v_cmp38: Bool = v_call29 == v_call33
            let v_or_cond62: Bool = v_or_cond ? true : v_cmp38
            if v_or_cond62 {
                block = 26
                continue
            }
            block = 10
            continue
        case 10: // lor.lhs.false39
            let v_channels40: Int32 = (v_vi) &+ (4)
            let v_value84: Int32 = load(v_channels40, Int32.self)
            let v_cmp41: Bool = v_call29 >= v_value84
            if v_cmp41 {
                block = 26
                continue
            }
            block = 11
            continue
        case 11: // lor.lhs.false42
            let v_channels43: Int32 = (v_vi) &+ (4)
            let v_value89: Int32 = load(v_channels43, Int32.self)
            let v_cmp44: Bool = v_call33 >= v_value89
            if v_cmp44 {
                block = 26
                continue
            }
            block = 12
            continue
        case 12: // for.inc
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 8
            continue
        case 13: // if.end47
            let v_call48: Int32 = watch_oggpack_read(v_opb, 2)
            let v_cmp49: Bool = v_call48 != 0
            if v_cmp49 {
                block = 26
                continue
            }
            block = 14
            continue
        case 14: // if.end51
            let v_submaps52: Int32 = (v_call)
            let v_value98: Int32 = load(v_submaps52, Int32.self)
            let v_cmp53: Bool = v_value98 > 1
            if v_cmp53 {
                v_i_1 = 0
                block = 15
                continue
            }
            block = 19
            continue
        case 15: // for.cond55
            let v_channels56: Int32 = (v_vi) &+ (4)
            let v_value107: Int32 = load(v_channels56, Int32.self)
            let v_cmp57: Bool = v_i_1 < v_value107
            if v_cmp57 {
                block = 16
                continue
            }
            block = 19
            continue
        case 16: // for.body58
            let v_call59: Int32 = watch_oggpack_read(v_opb, 4)
            let v_chmuxlist: Int32 = (v_call) &+ (4)
            let v_arrayidx60: Int32 = (v_chmuxlist) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx60, Int32(v_call59))
            let v_chmuxlist61: Int32 = (v_call) &+ (4)
            let v_arrayidx62: Int32 = (v_chmuxlist61) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value117: Int32 = load(v_arrayidx62, Int32.self)
            let v_submaps63: Int32 = (v_call)
            let v_value119: Int32 = load(v_submaps63, Int32.self)
            let v_cmp64: Bool = v_value117 >= v_value119
            if v_cmp64 {
                block = 26
                continue
            }
            block = 17
            continue
        case 17: // lor.lhs.false65
            let v_chmuxlist66: Int32 = (v_call) &+ (4)
            let v_arrayidx67: Int32 = (v_chmuxlist66) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value125: Int32 = load(v_arrayidx67, Int32.self)
            let v_cmp68: Bool = v_value125 < 0
            if v_cmp68 {
                block = 26
                continue
            }
            block = 18
            continue
        case 18: // for.inc71
            v_inc72 = v_i_1 &+ 1
            v_i_1 = v_inc72
            block = 15
            continue
        case 19: // if.end74
            v_i_2 = 0
            block = 20
            continue
        case 20: // for.cond75
            let v_submaps76: Int32 = (v_call)
            let v_value135: Int32 = load(v_submaps76, Int32.self)
            let v_cmp77: Bool = v_i_2 < v_value135
            if v_cmp77 {
                block = 21
                continue
            }
            v_retval_0 = v_call
            block = 27
            continue
        case 21: // for.body78
            _ = watch_oggpack_read(v_opb, 8)
            let v_call80: Int32 = watch_oggpack_read(v_opb, 8)
            let v_floorsubmap: Int32 = (v_call) &+ (1028)
            let v_arrayidx81: Int32 = (v_floorsubmap) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx81, Int32(v_call80))
            let v_floorsubmap82: Int32 = (v_call) &+ (1028)
            let v_arrayidx83: Int32 = (v_floorsubmap82) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value147: Int32 = load(v_arrayidx83, Int32.self)
            let v_floors: Int32 = (v_value5) &+ (16)
            let v_value149: Int32 = load(v_floors, Int32.self)
            let v_cmp84: Bool = v_value147 >= v_value149
            if v_cmp84 {
                block = 26
                continue
            }
            block = 22
            continue
        case 22: // lor.lhs.false85
            let v_floorsubmap86: Int32 = (v_call) &+ (1028)
            let v_arrayidx87: Int32 = (v_floorsubmap86) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value155: Int32 = load(v_arrayidx87, Int32.self)
            let v_cmp88: Bool = v_value155 < 0
            if v_cmp88 {
                block = 26
                continue
            }
            block = 23
            continue
        case 23: // if.end90
            let v_call91: Int32 = watch_oggpack_read(v_opb, 8)
            let v_residuesubmap: Int32 = (v_call) &+ (1092)
            let v_arrayidx92: Int32 = (v_residuesubmap) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx92, Int32(v_call91))
            let v_residuesubmap93: Int32 = (v_call) &+ (1092)
            let v_arrayidx94: Int32 = (v_residuesubmap93) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value165: Int32 = load(v_arrayidx94, Int32.self)
            let v_residues: Int32 = (v_value5) &+ (20)
            let v_value167: Int32 = load(v_residues, Int32.self)
            let v_cmp95: Bool = v_value165 >= v_value167
            if v_cmp95 {
                block = 26
                continue
            }
            block = 24
            continue
        case 24: // lor.lhs.false96
            let v_residuesubmap97: Int32 = (v_call) &+ (1092)
            let v_arrayidx98: Int32 = (v_residuesubmap97) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value173: Int32 = load(v_arrayidx98, Int32.self)
            let v_cmp99: Bool = v_value173 < 0
            if v_cmp99 {
                block = 26
                continue
            }
            block = 25
            continue
        case 25: // for.inc102
            v_inc103 = v_i_2 &+ 1
            v_i_2 = v_inc103
            block = 20
            continue
        case 26: // err_out
            watch_mapping0_free_info(v_call)
            v_retval_0 = 0
            block = 27
            continue
        case 27: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

#endif
