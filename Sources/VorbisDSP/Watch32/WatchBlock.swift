// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__preextrapolate_helper(_ v_v: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc40: Int32 = 0
    var v_inc43: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_value2: Int32 = 0
    var v_value6: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_mul: Int32 = 16 &* 4
    v_value2 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
    let v_pcm_current: Int32 = (v_v) &+ (20)
    let v_value4: Int32 = load(v_pcm_current, Int32.self)
    let v_mul1: Int32 = v_value4 &* 4
    v_value6 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul1)))
    let v_preextrapolate: Int32 = (v_v) &+ (28)
    store(v_preextrapolate, Int32(1))
    let v_pcm_current2: Int32 = (v_v) &+ (20)
    let v_value10: Int32 = load(v_pcm_current2, Int32.self)
    let v_centerW: Int32 = (v_v) &+ (48)
    let v_value12: Int32 = load(v_centerW, Int32.self)
    let v_sub: Int32 = v_value10 &- v_value12
    let v_mul3: Int32 = 16 &* 2
    let v_cmp: Bool = v_sub > v_mul3
    if v_cmp {
        v_i_0 = 0
        loop1: while true {
            let v_vi: Int32 = (v_v) &+ (4)
            let v_value24: Int32 = load(v_vi, Int32.self)
            let v_channels: Int32 = (v_value24) &+ (4)
            let v_value26: Int32 = load(v_channels, Int32.self)
            let v_cmp4: Bool = v_i_0 < v_value26
            if v_cmp4 {
                v_j_0 = 0
                loop2: while true {
                    let v_pcm_current6: Int32 = (v_v) &+ (20)
                    let v_value34: Int32 = load(v_pcm_current6, Int32.self)
                    let v_cmp7: Bool = v_j_0 < v_value34
                    if v_cmp7 {
                        let v_pcm: Int32 = (v_v) &+ (8)
                        let v_value39: Int32 = load(v_pcm, Int32.self)
                        let v_arrayidx: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                        let v_value41: Int32 = load(v_arrayidx, Int32.self)
                        let v_pcm_current9: Int32 = (v_v) &+ (20)
                        let v_value43: Int32 = load(v_pcm_current9, Int32.self)
                        let v_sub10: Int32 = v_value43 &- v_j_0
                        let v_sub11: Int32 = v_sub10 &- 1
                        let v_arrayidx12: Int32 = (v_value41) &+ (Int32(truncatingIfNeeded: v_sub11) &* 4)
                        let v_value47: Float = load(v_arrayidx12, Float.self)
                        let v_arrayidx13: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                        store(v_arrayidx13, Float(v_value47))
                        v_inc = v_j_0 &+ 1
                        v_j_0 = v_inc
                        continue loop2
                    } else {
                        break loop2
                    }
                }
                let v_pcm_current14: Int32 = (v_v) &+ (20)
                let v_value52: Int32 = load(v_pcm_current14, Int32.self)
                let v_centerW15: Int32 = (v_v) &+ (48)
                let v_value54: Int32 = load(v_centerW15, Int32.self)
                let v_sub16: Int32 = v_value52 &- v_value54
                _ = watch_vorbis_lpc_from_data(v_value6, v_value2, v_sub16, 16)
                let v_pcm_current17: Int32 = (v_v) &+ (20)
                let v_value59: Int32 = load(v_pcm_current17, Int32.self)
                let v_add_ptr: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_value59) &* 4)
                let v_centerW18: Int32 = (v_v) &+ (48)
                let v_value62: Int32 = load(v_centerW18, Int32.self)
                let v_idx_neg: Int32 = 0 &- v_value62
                let v_add_ptr19: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_idx_neg) &* 4)
                let v_idx_neg20: Int32 = 0 &- 16
                let v_add_ptr21: Int32 = (v_add_ptr19) &+ (Int32(truncatingIfNeeded: v_idx_neg20) &* 4)
                let v_pcm_current22: Int32 = (v_v) &+ (20)
                let v_value68: Int32 = load(v_pcm_current22, Int32.self)
                let v_add_ptr23: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_value68) &* 4)
                let v_centerW24: Int32 = (v_v) &+ (48)
                let v_value71: Int32 = load(v_centerW24, Int32.self)
                let v_idx_neg25: Int32 = 0 &- v_value71
                let v_add_ptr26: Int32 = (v_add_ptr23) &+ (Int32(truncatingIfNeeded: v_idx_neg25) &* 4)
                let v_centerW27: Int32 = (v_v) &+ (48)
                let v_value75: Int32 = load(v_centerW27, Int32.self)
                watch_vorbis_lpc_predict(v_value2, v_add_ptr21, 16, v_add_ptr26, v_value75)
                v_j_1 = 0
                loop5: while true {
                    let v_pcm_current29: Int32 = (v_v) &+ (20)
                    let v_value84: Int32 = load(v_pcm_current29, Int32.self)
                    let v_cmp30: Bool = v_j_1 < v_value84
                    if v_cmp30 {
                        let v_arrayidx32: Int32 = (v_value6) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                        let v_value88: Float = load(v_arrayidx32, Float.self)
                        let v_pcm33: Int32 = (v_v) &+ (8)
                        let v_value90: Int32 = load(v_pcm33, Int32.self)
                        let v_arrayidx34: Int32 = (v_value90) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                        let v_value92: Int32 = load(v_arrayidx34, Int32.self)
                        let v_pcm_current35: Int32 = (v_v) &+ (20)
                        let v_value94: Int32 = load(v_pcm_current35, Int32.self)
                        let v_sub36: Int32 = v_value94 &- v_j_1
                        let v_sub37: Int32 = v_sub36 &- 1
                        let v_arrayidx38: Int32 = (v_value92) &+ (Int32(truncatingIfNeeded: v_sub37) &* 4)
                        store(v_arrayidx38, Float(v_value88))
                        v_inc40 = v_j_1 &+ 1
                        v_j_1 = v_inc40
                        continue loop5
                    } else {
                        break loop5
                    }
                }
                v_inc43 = v_i_0 &+ 1
                v_i_0 = v_inc43
                continue loop1
            } else {
                break loop1
            }
        }
    } else {
    }
    return
}

func watch__vds_shared_init(_ v_v: Int32, _ v_vi: Int32, _ v_encp: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_i119_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc109: Int32 = 0
    var v_inc129: Int32 = 0
    var v_inc148: Int32 = 0
    var v_inc162: Int32 = 0
    var v_inc178: Int32 = 0
    var v_inc79: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value4: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value4 = load(v_codec_setup, Int32.self)
            let v_cmp: Bool = v_value4 == 0
            if v_cmp {
                v_retval_0 = 1
                block = 33
                continue
            }
            block = 1
            continue
        case 1: // lor.lhs.false
            let v_modes: Int32 = (v_value4) &+ (8)
            let v_value11: Int32 = load(v_modes, Int32.self)
            let v_cmp1: Bool = v_value11 <= 0
            if v_cmp1 {
                v_retval_0 = 1
                block = 33
                continue
            }
            block = 2
            continue
        case 2: // lor.lhs.false2
            let v_blocksizes: Int32 = (v_value4)
            let v_arrayidx: Int32 = (v_blocksizes)
            let v_value17: Int32 = load(v_arrayidx, Int32.self)
            let v_cmp3: Bool = v_value17 < 64
            if v_cmp3 {
                v_retval_0 = 1
                block = 33
                continue
            }
            block = 3
            continue
        case 3: // lor.lhs.false4
            let v_blocksizes5: Int32 = (v_value4)
            let v_arrayidx6: Int32 = (v_blocksizes5) &+ (4)
            let v_value23: Int32 = load(v_arrayidx6, Int32.self)
            let v_blocksizes7: Int32 = (v_value4)
            let v_arrayidx8: Int32 = (v_blocksizes7)
            let v_value26: Int32 = load(v_arrayidx8, Int32.self)
            let v_cmp9: Bool = v_value23 < v_value26
            if v_cmp9 {
                v_retval_0 = 1
                block = 33
                continue
            }
            block = 4
            continue
        case 4: // if.end
            let v_halfrate_flag: Int32 = (v_value4) &+ (3656)
            let v_value31: Int32 = load(v_halfrate_flag, Int32.self)
            watch_llvm_memset_p0_i32(v_v, 0, 112, false)
            v_call = watch_calloc(1, 136)
            let v_backend_state: Int32 = (v_v) &+ (104)
            store(v_backend_state, Int32(v_call))
            let v_vi10: Int32 = (v_v) &+ (4)
            store(v_vi10, Int32(v_vi))
            let v_modes11: Int32 = (v_value4) &+ (8)
            let v_value41: Int32 = load(v_modes11, Int32.self)
            let v_sub: Int32 = v_value41 &- 1
            let v_call12: Int32 = watch_ov_ilog(v_sub)
            let v_modebits: Int32 = (v_call) &+ (44)
            store(v_modebits, Int32(v_call12))
            let v_call13: Int32 = watch_calloc(1, 4)
            let v_transform: Int32 = (v_call) &+ (12)
            let v_arrayidx14: Int32 = (v_transform)
            store(v_arrayidx14, Int32(v_call13))
            let v_call15: Int32 = watch_calloc(1, 4)
            let v_transform16: Int32 = (v_call) &+ (12)
            let v_arrayidx17: Int32 = (v_transform16) &+ (4)
            store(v_arrayidx17, Int32(v_call15))
            let v_call18: Int32 = watch_calloc(1, 20)
            let v_transform19: Int32 = (v_call) &+ (12)
            let v_arrayidx20: Int32 = (v_transform19)
            let v_value58: Int32 = load(v_arrayidx20, Int32.self)
            let v_arrayidx21: Int32 = (v_value58)
            store(v_arrayidx21, Int32(v_call18))
            let v_call22: Int32 = watch_calloc(1, 20)
            let v_transform23: Int32 = (v_call) &+ (12)
            let v_arrayidx24: Int32 = (v_transform23) &+ (4)
            let v_value64: Int32 = load(v_arrayidx24, Int32.self)
            let v_arrayidx25: Int32 = (v_value64)
            store(v_arrayidx25, Int32(v_call22))
            let v_transform26: Int32 = (v_call) &+ (12)
            let v_arrayidx27: Int32 = (v_transform26)
            let v_value69: Int32 = load(v_arrayidx27, Int32.self)
            let v_arrayidx28: Int32 = (v_value69)
            let v_value71: Int32 = load(v_arrayidx28, Int32.self)
            let v_blocksizes29: Int32 = (v_value4)
            let v_arrayidx30: Int32 = (v_blocksizes29)
            let v_value74: Int32 = load(v_arrayidx30, Int32.self)
            let v_shr: Int32 = v_value74 >> v_value31
            watch_mdct_init(v_value71, v_shr)
            let v_transform31: Int32 = (v_call) &+ (12)
            let v_arrayidx32: Int32 = (v_transform31) &+ (4)
            let v_value80: Int32 = load(v_arrayidx32, Int32.self)
            let v_arrayidx33: Int32 = (v_value80)
            let v_value82: Int32 = load(v_arrayidx33, Int32.self)
            let v_blocksizes34: Int32 = (v_value4)
            let v_arrayidx35: Int32 = (v_blocksizes34) &+ (4)
            let v_value85: Int32 = load(v_arrayidx35, Int32.self)
            let v_shr36: Int32 = v_value85 >> v_value31
            watch_mdct_init(v_value82, v_shr36)
            let v_blocksizes37: Int32 = (v_value4)
            let v_arrayidx38: Int32 = (v_blocksizes37)
            let v_value90: Int32 = load(v_arrayidx38, Int32.self)
            let v_call39: Int32 = watch_ov_ilog(v_value90)
            let v_sub40: Int32 = v_call39 &- 7
            let v_window: Int32 = (v_call) &+ (4)
            let v_arrayidx41: Int32 = (v_window)
            store(v_arrayidx41, Int32(v_sub40))
            let v_blocksizes42: Int32 = (v_value4)
            let v_arrayidx43: Int32 = (v_blocksizes42) &+ (4)
            let v_value98: Int32 = load(v_arrayidx43, Int32.self)
            let v_call44: Int32 = watch_ov_ilog(v_value98)
            let v_sub45: Int32 = v_call44 &- 7
            let v_window46: Int32 = (v_call) &+ (4)
            let v_arrayidx47: Int32 = (v_window46) &+ (4)
            store(v_arrayidx47, Int32(v_sub45))
            let v_tobool: Bool = v_encp != 0
            if v_tobool {
                block = 5
                continue
            }
            block = 13
            continue
        case 5: // if.then48
            let v_fft_look: Int32 = (v_call) &+ (20)
            let v_arrayidx49: Int32 = (v_fft_look)
            let v_blocksizes50: Int32 = (v_value4)
            let v_arrayidx51: Int32 = (v_blocksizes50)
            let v_value112: Int32 = load(v_arrayidx51, Int32.self)
            watch_drft_init(v_arrayidx49, v_value112)
            let v_fft_look52: Int32 = (v_call) &+ (20)
            let v_arrayidx53: Int32 = (v_fft_look52) &+ (12)
            let v_blocksizes54: Int32 = (v_value4)
            let v_arrayidx55: Int32 = (v_blocksizes54) &+ (4)
            let v_value119: Int32 = load(v_arrayidx55, Int32.self)
            watch_drft_init(v_arrayidx53, v_value119)
            let v_fullbooks: Int32 = (v_value4) &+ (2848)
            let v_value122: Int32 = load(v_fullbooks, Int32.self)
            let v_tobool56: Bool = v_value122 != 0
            if v_tobool56 {
                block = 9
                continue
            }
            block = 6
            continue
        case 6: // if.then57
            let v_books: Int32 = (v_value4) &+ (24)
            let v_value128: Int32 = load(v_books, Int32.self)
            let v_call58: Int32 = watch_calloc(v_value128, 56)
            let v_fullbooks59: Int32 = (v_value4) &+ (2848)
            store(v_fullbooks59, Int32(v_call58))
            v_i_0 = 0
            block = 7
            continue
        case 7: // for.cond
            let v_books60: Int32 = (v_value4) &+ (24)
            let v_value138: Int32 = load(v_books60, Int32.self)
            let v_cmp61: Bool = v_i_0 < v_value138
            if v_cmp61 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // for.body
            let v_fullbooks62: Int32 = (v_value4) &+ (2848)
            let v_value142: Int32 = load(v_fullbooks62, Int32.self)
            let v_add_ptr: Int32 = (v_value142) &+ (Int32(truncatingIfNeeded: v_i_0) &* 56)
            let v_book_param: Int32 = (v_value4) &+ (1824)
            let v_arrayidx63: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value146: Int32 = load(v_arrayidx63, Int32.self)
            _ = watch_vorbis_book_init_encode(v_add_ptr, v_value146)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 7
            continue
        case 9: // if.end65
            let v_psys: Int32 = (v_value4) &+ (28)
            let v_value151: Int32 = load(v_psys, Int32.self)
            let v_call66: Int32 = watch_calloc(v_value151, 52)
            let v_psy: Int32 = (v_call) &+ (56)
            store(v_psy, Int32(v_call66))
            v_i_1 = 0
            block = 10
            continue
        case 10: // for.cond67
            let v_psys68: Int32 = (v_value4) &+ (28)
            let v_value161: Int32 = load(v_psys68, Int32.self)
            let v_cmp69: Bool = v_i_1 < v_value161
            if v_cmp69 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // for.body70
            let v_psy71: Int32 = (v_call) &+ (56)
            let v_value166: Int32 = load(v_psy71, Int32.self)
            let v_add_ptr72: Int32 = (v_value166) &+ (Int32(truncatingIfNeeded: v_i_1) &* 52)
            let v_psy_param: Int32 = (v_value4) &+ (2852)
            let v_arrayidx73: Int32 = (v_psy_param) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value170: Int32 = load(v_arrayidx73, Int32.self)
            let v_psy_g_param: Int32 = (v_value4) &+ (2868)
            let v_blocksizes74: Int32 = (v_value4)
            let v_psy_param75: Int32 = (v_value4) &+ (2852)
            let v_arrayidx76: Int32 = (v_psy_param75) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value175: Int32 = load(v_arrayidx76, Int32.self)
            let v_blockflag: Int32 = (v_value175)
            let v_value177: Int32 = load(v_blockflag, Int32.self)
            let v_arrayidx77: Int32 = (v_blocksizes74) &+ (Int32(truncatingIfNeeded: v_value177) &* 4)
            let v_value179: Int32 = load(v_arrayidx77, Int32.self)
            let v_div: Int32 = v_value179 / 2
            let v_rate: Int32 = (v_vi) &+ (8)
            let v_value182: Int32 = load(v_rate, Int32.self)
            watch__vp_psy_init(v_add_ptr72, v_value170, v_psy_g_param, v_div, v_value182)
            v_inc79 = v_i_1 &+ 1
            v_i_1 = v_inc79
            block = 10
            continue
        case 12: // for.end80
            let v_analysisp: Int32 = (v_v)
            store(v_analysisp, Int32(1))
            block = 19
            continue
        case 13: // if.else
            let v_fullbooks81: Int32 = (v_value4) &+ (2848)
            let v_value191: Int32 = load(v_fullbooks81, Int32.self)
            let v_tobool82: Bool = v_value191 != 0
            if v_tobool82 {
                block = 19
                continue
            }
            block = 14
            continue
        case 14: // if.then83
            let v_books84: Int32 = (v_value4) &+ (24)
            let v_value196: Int32 = load(v_books84, Int32.self)
            let v_call85: Int32 = watch_calloc(v_value196, 56)
            let v_fullbooks86: Int32 = (v_value4) &+ (2848)
            store(v_fullbooks86, Int32(v_call85))
            v_i_2 = 0
            block = 15
            continue
        case 15: // for.cond87
            let v_books88: Int32 = (v_value4) &+ (24)
            let v_value206: Int32 = load(v_books88, Int32.self)
            let v_cmp89: Bool = v_i_2 < v_value206
            if v_cmp89 {
                block = 16
                continue
            }
            block = 19
            continue
        case 16: // for.body90
            let v_book_param91: Int32 = (v_value4) &+ (1824)
            let v_arrayidx92: Int32 = (v_book_param91) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value212: Int32 = load(v_arrayidx92, Int32.self)
            let v_cmp93: Bool = v_value212 == 0
            if v_cmp93 {
                block = 27
                continue
            }
            block = 17
            continue
        case 17: // if.end95
            let v_fullbooks96: Int32 = (v_value4) &+ (2848)
            let v_value218: Int32 = load(v_fullbooks96, Int32.self)
            let v_add_ptr97: Int32 = (v_value218) &+ (Int32(truncatingIfNeeded: v_i_2) &* 56)
            let v_book_param98: Int32 = (v_value4) &+ (1824)
            let v_arrayidx99: Int32 = (v_book_param98) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value222: Int32 = load(v_arrayidx99, Int32.self)
            let v_call100: Int32 = watch_vorbis_book_init_decode(v_add_ptr97, v_value222)
            let v_tobool101: Bool = v_call100 != 0
            if v_tobool101 {
                block = 27
                continue
            }
            block = 18
            continue
        case 18: // if.end103
            let v_book_param104: Int32 = (v_value4) &+ (1824)
            let v_arrayidx105: Int32 = (v_book_param104) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value229: Int32 = load(v_arrayidx105, Int32.self)
            watch_vorbis_staticbook_destroy(v_value229)
            let v_book_param106: Int32 = (v_value4) &+ (1824)
            let v_arrayidx107: Int32 = (v_book_param106) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx107, Int32(0))
            v_inc109 = v_i_2 &+ 1
            v_i_2 = v_inc109
            block = 15
            continue
        case 19: // if.end112
            let v_blocksizes113: Int32 = (v_value4)
            let v_arrayidx114: Int32 = (v_blocksizes113) &+ (4)
            let v_value238: Int32 = load(v_arrayidx114, Int32.self)
            let v_pcm_storage: Int32 = (v_v) &+ (16)
            store(v_pcm_storage, Int32(v_value238))
            let v_channels: Int32 = (v_vi) &+ (4)
            let v_value242: Int32 = load(v_channels, Int32.self)
            let v_mul: Int32 = v_value242 &* 4
            let v_call115: Int32 = watch_malloc(v_mul)
            let v_pcm: Int32 = (v_v) &+ (8)
            store(v_pcm, Int32(v_call115))
            let v_channels116: Int32 = (v_vi) &+ (4)
            let v_value249: Int32 = load(v_channels116, Int32.self)
            let v_mul117: Int32 = v_value249 &* 4
            let v_call118: Int32 = watch_malloc(v_mul117)
            let v_pcmret: Int32 = (v_v) &+ (12)
            store(v_pcmret, Int32(v_call118))
            v_i119_0 = 0
            block = 20
            continue
        case 20: // for.cond120
            let v_channels121: Int32 = (v_vi) &+ (4)
            let v_value260: Int32 = load(v_channels121, Int32.self)
            let v_cmp122: Bool = v_i119_0 < v_value260
            if v_cmp122 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // for.body123
            let v_pcm_storage124: Int32 = (v_v) &+ (16)
            let v_value265: Int32 = load(v_pcm_storage124, Int32.self)
            let v_call125: Int32 = watch_calloc(v_value265, 4)
            let v_pcm126: Int32 = (v_v) &+ (8)
            let v_value268: Int32 = load(v_pcm126, Int32.self)
            let v_arrayidx127: Int32 = (v_value268) &+ (Int32(truncatingIfNeeded: v_i119_0) &* 4)
            store(v_arrayidx127, Int32(v_call125))
            v_inc129 = v_i119_0 &+ 1
            v_i119_0 = v_inc129
            block = 20
            continue
        case 22: // for.end130
            let v_lW: Int32 = (v_v) &+ (36)
            store(v_lW, Int32(0))
            let v_W: Int32 = (v_v) &+ (40)
            store(v_W, Int32(0))
            let v_blocksizes131: Int32 = (v_value4)
            let v_arrayidx132: Int32 = (v_blocksizes131) &+ (4)
            let v_value278: Int32 = load(v_arrayidx132, Int32.self)
            let v_div133: Int32 = v_value278 / 2
            let v_centerW: Int32 = (v_v) &+ (48)
            store(v_centerW, Int32(v_div133))
            let v_centerW134: Int32 = (v_v) &+ (48)
            let v_value283: Int32 = load(v_centerW134, Int32.self)
            let v_pcm_current: Int32 = (v_v) &+ (20)
            store(v_pcm_current, Int32(v_value283))
            let v_floors: Int32 = (v_value4) &+ (16)
            let v_value287: Int32 = load(v_floors, Int32.self)
            let v_call135: Int32 = watch_calloc(v_value287, 4)
            let v_flr: Int32 = (v_call) &+ (48)
            store(v_flr, Int32(v_call135))
            let v_residues: Int32 = (v_value4) &+ (20)
            let v_value292: Int32 = load(v_residues, Int32.self)
            let v_call136: Int32 = watch_calloc(v_value292, 4)
            let v_residue: Int32 = (v_call) &+ (52)
            store(v_residue, Int32(v_call136))
            v_i_3 = 0
            block = 23
            continue
        case 23: // for.cond137
            let v_floors138: Int32 = (v_value4) &+ (16)
            let v_value302: Int32 = load(v_floors138, Int32.self)
            let v_cmp139: Bool = v_i_3 < v_value302
            if v_cmp139 {
                block = 24
                continue
            }
            v_i_4 = 0
            block = 25
            continue
        case 24: // for.body140
            let v_floor_type: Int32 = (v_value4) &+ (800)
            let v_arrayidx141: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value308: Int32 = load(v_arrayidx141, Int32.self)
            let v_arrayidx142: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value308) &* 4)
            let v_value310: Int32 = load(v_arrayidx142, Int32.self)
            let v_look: Int32 = (v_value310) &+ (8)
            let v_value312: Int32 = load(v_look, Int32.self)
            let v_floor_param: Int32 = (v_value4) &+ (1056)
            let v_arrayidx143: Int32 = (v_floor_param) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value315: Int32 = load(v_arrayidx143, Int32.self)
            let v_call144: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value312), to: (@convention(c) (Int32, Int32) -> Int32).self)(v_v, v_value315)
            let v_flr145: Int32 = (v_call) &+ (48)
            let v_value318: Int32 = load(v_flr145, Int32.self)
            let v_arrayidx146: Int32 = (v_value318) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx146, Int32(v_call144))
            v_inc148 = v_i_3 &+ 1
            v_i_3 = v_inc148
            block = 23
            continue
        case 25: // for.cond150
            let v_residues151: Int32 = (v_value4) &+ (20)
            let v_value326: Int32 = load(v_residues151, Int32.self)
            let v_cmp152: Bool = v_i_4 < v_value326
            if v_cmp152 {
                block = 26
                continue
            }
            v_retval_0 = 0
            block = 33
            continue
        case 26: // for.body153
            let v_residue_type: Int32 = (v_value4) &+ (1312)
            let v_arrayidx154: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value331: Int32 = load(v_arrayidx154, Int32.self)
            let v_arrayidx155: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value331) &* 4)
            let v_value333: Int32 = load(v_arrayidx155, Int32.self)
            let v_look156: Int32 = (v_value333) &+ (8)
            let v_value335: Int32 = load(v_look156, Int32.self)
            let v_residue_param: Int32 = (v_value4) &+ (1568)
            let v_arrayidx157: Int32 = (v_residue_param) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value338: Int32 = load(v_arrayidx157, Int32.self)
            let v_call158: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value335), to: (@convention(c) (Int32, Int32) -> Int32).self)(v_v, v_value338)
            let v_residue159: Int32 = (v_call) &+ (52)
            let v_value341: Int32 = load(v_residue159, Int32.self)
            let v_arrayidx160: Int32 = (v_value341) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx160, Int32(v_call158))
            v_inc162 = v_i_4 &+ 1
            v_i_4 = v_inc162
            block = 25
            continue
        case 27: // abort_books
            v_i_5 = 0
            block = 28
            continue
        case 28: // for.cond164
            let v_books165: Int32 = (v_value4) &+ (24)
            let v_value351: Int32 = load(v_books165, Int32.self)
            let v_cmp166: Bool = v_i_5 < v_value351
            if v_cmp166 {
                block = 29
                continue
            }
            block = 32
            continue
        case 29: // for.body167
            let v_book_param168: Int32 = (v_value4) &+ (1824)
            let v_arrayidx169: Int32 = (v_book_param168) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value358: Int32 = load(v_arrayidx169, Int32.self)
            let v_cmp170: Bool = v_value358 != 0
            if v_cmp170 {
                block = 30
                continue
            }
            block = 31
            continue
        case 30: // if.then171
            let v_book_param172: Int32 = (v_value4) &+ (1824)
            let v_arrayidx173: Int32 = (v_book_param172) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value364: Int32 = load(v_arrayidx173, Int32.self)
            watch_vorbis_staticbook_destroy(v_value364)
            let v_book_param174: Int32 = (v_value4) &+ (1824)
            let v_arrayidx175: Int32 = (v_book_param174) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            store(v_arrayidx175, Int32(0))
            block = 31
            continue
        case 31: // for.inc177
            v_inc178 = v_i_5 &+ 1
            v_i_5 = v_inc178
            block = 28
            continue
        case 32: // for.end179
            watch_vorbis_dsp_clear(v_v)
            v_retval_0 = -1
            block = 33
            continue
        case 33: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__vorbis_block_alloc(_ v_vb: Int32, _ v_bytes: Int32) -> Int32 {
    var v_and: Int32 = 0
    let v_add: Int32 = v_bytes &+ 7
    v_and = v_add & -8
    let v_localtop: Int32 = (v_vb) &+ (72)
    let v_value5: Int32 = load(v_localtop, Int32.self)
    let v_add1: Int32 = v_and &+ v_value5
    let v_localalloc: Int32 = (v_vb) &+ (76)
    let v_value8: Int32 = load(v_localalloc, Int32.self)
    let v_cmp: Bool = v_add1 > v_value8
    if v_cmp {
        let v_localstore: Int32 = (v_vb) &+ (68)
        let v_value15: Int32 = load(v_localstore, Int32.self)
        let v_tobool: Bool = v_value15 != 0
        if v_tobool {
            let v_call: Int32 = watch_malloc(8)
            let v_localtop3: Int32 = (v_vb) &+ (72)
            let v_value23: Int32 = load(v_localtop3, Int32.self)
            let v_totaluse: Int32 = (v_vb) &+ (80)
            let v_value25: Int32 = load(v_totaluse, Int32.self)
            let v_add4: Int32 = v_value25 &+ v_value23
            store(v_totaluse, Int32(v_add4))
            let v_reap: Int32 = (v_vb) &+ (84)
            let v_value29: Int32 = load(v_reap, Int32.self)
            let v_next: Int32 = (v_call) &+ (4)
            store(v_next, Int32(v_value29))
            let v_localstore5: Int32 = (v_vb) &+ (68)
            let v_value33: Int32 = load(v_localstore5, Int32.self)
            let v_ptr: Int32 = (v_call)
            store(v_ptr, Int32(v_value33))
            let v_reap6: Int32 = (v_vb) &+ (84)
            store(v_reap6, Int32(v_call))
        } else {
        }
        let v_localalloc7: Int32 = (v_vb) &+ (76)
        store(v_localalloc7, Int32(v_and))
        let v_localalloc8: Int32 = (v_vb) &+ (76)
        let v_value42: Int32 = load(v_localalloc8, Int32.self)
        let v_call9: Int32 = watch_malloc(v_value42)
        let v_localstore10: Int32 = (v_vb) &+ (68)
        store(v_localstore10, Int32(v_call9))
        let v_localtop11: Int32 = (v_vb) &+ (72)
        store(v_localtop11, Int32(0))
    } else {
    }
    let v_localstore13: Int32 = (v_vb) &+ (68)
    let v_value50: Int32 = load(v_localstore13, Int32.self)
    let v_localtop14: Int32 = (v_vb) &+ (72)
    let v_value52: Int32 = load(v_localtop14, Int32.self)
    let v_add_ptr: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_value52) &* 1)
    let v_localtop15: Int32 = (v_vb) &+ (72)
    let v_value55: Int32 = load(v_localtop15, Int32.self)
    let v_add16: Int32 = v_value55 &+ v_and
    store(v_localtop15, Int32(v_add16))
    return v_add_ptr
}

func watch__vorbis_block_ripcord(_ v_vb: Int32) -> Void {
    var v_reap_0: Int32 = 0
    var v_value2: Int32 = 0
    var v_value8: Int32 = 0
    let v_reap1: Int32 = (v_vb) &+ (84)
    v_value2 = load(v_reap1, Int32.self)
    v_reap_0 = v_value2
    loop1: while true {
        let v_tobool: Bool = v_reap_0 != 0
        if v_tobool {
            let v_next2: Int32 = (v_reap_0) &+ (4)
            v_value8 = load(v_next2, Int32.self)
            let v_ptr: Int32 = (v_reap_0)
            let v_value14: Int32 = load(v_ptr, Int32.self)
            watch_free(v_value14)
            watch_llvm_memset_p0_i32(v_reap_0, 0, 8, false)
            watch_free(v_reap_0)
            v_reap_0 = v_value8
            continue loop1
        } else {
            break loop1
        }
    }
    let v_totaluse: Int32 = (v_vb) &+ (80)
    let v_value22: Int32 = load(v_totaluse, Int32.self)
    let v_tobool3: Bool = v_value22 != 0
    if v_tobool3 {
        let v_localstore: Int32 = (v_vb) &+ (68)
        let v_value28: Int32 = load(v_localstore, Int32.self)
        let v_totaluse4: Int32 = (v_vb) &+ (80)
        let v_value30: Int32 = load(v_totaluse4, Int32.self)
        let v_localalloc: Int32 = (v_vb) &+ (76)
        let v_value32: Int32 = load(v_localalloc, Int32.self)
        let v_add: Int32 = v_value30 &+ v_value32
        let v_call: Int32 = watch_realloc(v_value28, v_add)
        let v_localstore5: Int32 = (v_vb) &+ (68)
        store(v_localstore5, Int32(v_call))
        let v_totaluse6: Int32 = (v_vb) &+ (80)
        let v_value39: Int32 = load(v_totaluse6, Int32.self)
        let v_localalloc7: Int32 = (v_vb) &+ (76)
        let v_value41: Int32 = load(v_localalloc7, Int32.self)
        let v_add8: Int32 = v_value41 &+ v_value39
        store(v_localalloc7, Int32(v_add8))
        let v_totaluse9: Int32 = (v_vb) &+ (80)
        store(v_totaluse9, Int32(0))
    } else {
    }
    let v_localtop: Int32 = (v_vb) &+ (72)
    store(v_localtop, Int32(0))
    let v_reap10: Int32 = (v_vb) &+ (84)
    store(v_reap10, Int32(0))
    return
}

@_spi(Port) public func watch_vorbis_analysis_blockout(_ v_v: Int32, _ v_vb: Int32) -> Int32 {
    var v_add30: Int32 = 0
    var v_call: Int32 = 0
    var v_div117: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc103: Int32 = 0
    var v_inc135: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_sub: Int32 = 0
    var v_sub118: Int32 = 0
    var v_value20: Int32 = 0
    var v_value3: Int32 = 0
    var v_value5: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vi1: Int32 = (v_v) &+ (4)
            v_value3 = load(v_vi1, Int32.self)
            let v_codec_setup: Int32 = (v_value3) &+ (28)
            v_value5 = load(v_codec_setup, Int32.self)
            let v_backend_state: Int32 = (v_v) &+ (104)
            v_value7 = load(v_backend_state, Int32.self)
            let v_psy_g_look: Int32 = (v_value7) &+ (60)
            v_value9 = load(v_psy_g_look, Int32.self)
            let v_centerW: Int32 = (v_v) &+ (48)
            let v_value11: Int32 = load(v_centerW, Int32.self)
            let v_blocksizes: Int32 = (v_value5)
            let v_W: Int32 = (v_v) &+ (40)
            let v_value14: Int32 = load(v_W, Int32.self)
            let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value14) &* 4)
            let v_value16: Int32 = load(v_arrayidx, Int32.self)
            let v_div: Int32 = v_value16 / 2
            v_sub = v_value11 &- v_div
            let v_internal: Int32 = (v_vb) &+ (104)
            v_value20 = load(v_internal, Int32.self)
            let v_preextrapolate: Int32 = (v_v) &+ (28)
            let v_value22: Int32 = load(v_preextrapolate, Int32.self)
            let v_tobool: Bool = v_value22 != 0
            if v_tobool {
                block = 1
                continue
            }
            v_retval_0 = 0
            block = 36
            continue
        case 1: // if.end
            let v_eofflag: Int32 = (v_v) &+ (32)
            let v_value29: Int32 = load(v_eofflag, Int32.self)
            let v_cmp: Bool = v_value29 == -1
            if v_cmp {
                v_retval_0 = 0
                block = 36
                continue
            }
            block = 2
            continue
        case 2: // if.end3
            v_call = watch__ve_envelope_search(v_v)
            let v_cmp4: Bool = v_call == -1
            if v_cmp4 {
                block = 3
                continue
            }
            block = 5
            continue
        case 3: // if.then5
            let v_eofflag6: Int32 = (v_v) &+ (32)
            let v_value40: Int32 = load(v_eofflag6, Int32.self)
            let v_cmp7: Bool = v_value40 == 0
            if v_cmp7 {
                v_retval_0 = 0
                block = 36
                continue
            }
            block = 4
            continue
        case 4: // if.end9
            let v_nW: Int32 = (v_v) &+ (44)
            store(v_nW, Int32(0))
            block = 8
            continue
        case 5: // if.else
            let v_blocksizes10: Int32 = (v_value5)
            let v_arrayidx11: Int32 = (v_blocksizes10)
            let v_value50: Int32 = load(v_arrayidx11, Int32.self)
            let v_blocksizes12: Int32 = (v_value5)
            let v_arrayidx13: Int32 = (v_blocksizes12) &+ (4)
            let v_value53: Int32 = load(v_arrayidx13, Int32.self)
            let v_cmp14: Bool = v_value50 == v_value53
            if v_cmp14 {
                block = 6
                continue
            }
            block = 7
            continue
        case 6: // if.then15
            let v_nW16: Int32 = (v_v) &+ (44)
            store(v_nW16, Int32(0))
            block = 8
            continue
        case 7: // if.else17
            let v_nW18: Int32 = (v_v) &+ (44)
            store(v_nW18, Int32(v_call))
            block = 8
            continue
        case 8: // if.end20
            let v_centerW21: Int32 = (v_v) &+ (48)
            let v_value65: Int32 = load(v_centerW21, Int32.self)
            let v_blocksizes22: Int32 = (v_value5)
            let v_W23: Int32 = (v_v) &+ (40)
            let v_value68: Int32 = load(v_W23, Int32.self)
            let v_arrayidx24: Int32 = (v_blocksizes22) &+ (Int32(truncatingIfNeeded: v_value68) &* 4)
            let v_value70: Int32 = load(v_arrayidx24, Int32.self)
            let v_div25: Int32 = v_value70 / 4
            let v_add: Int32 = v_value65 &+ v_div25
            let v_blocksizes26: Int32 = (v_value5)
            let v_nW27: Int32 = (v_v) &+ (44)
            let v_value75: Int32 = load(v_nW27, Int32.self)
            let v_arrayidx28: Int32 = (v_blocksizes26) &+ (Int32(truncatingIfNeeded: v_value75) &* 4)
            let v_value77: Int32 = load(v_arrayidx28, Int32.self)
            let v_div29: Int32 = v_value77 / 4
            v_add30 = v_add &+ v_div29
            let v_blocksizes31: Int32 = (v_value5)
            let v_nW32: Int32 = (v_v) &+ (44)
            let v_value82: Int32 = load(v_nW32, Int32.self)
            let v_arrayidx33: Int32 = (v_blocksizes31) &+ (Int32(truncatingIfNeeded: v_value82) &* 4)
            let v_value84: Int32 = load(v_arrayidx33, Int32.self)
            let v_div34: Int32 = v_value84 / 2
            let v_add35: Int32 = v_add30 &+ v_div34
            let v_pcm_current: Int32 = (v_v) &+ (20)
            let v_value88: Int32 = load(v_pcm_current, Int32.self)
            let v_cmp36: Bool = v_value88 < v_add35
            if v_cmp36 {
                v_retval_0 = 0
                block = 36
                continue
            }
            block = 9
            continue
        case 9: // if.end38
            watch__vorbis_block_ripcord(v_vb)
            let v_lW: Int32 = (v_v) &+ (36)
            let v_value95: Int32 = load(v_lW, Int32.self)
            let v_lW39: Int32 = (v_vb) &+ (24)
            store(v_lW39, Int32(v_value95))
            let v_W40: Int32 = (v_v) &+ (40)
            let v_value99: Int32 = load(v_W40, Int32.self)
            let v_W41: Int32 = (v_vb) &+ (28)
            store(v_W41, Int32(v_value99))
            let v_nW42: Int32 = (v_v) &+ (44)
            let v_value103: Int32 = load(v_nW42, Int32.self)
            let v_nW43: Int32 = (v_vb) &+ (32)
            store(v_nW43, Int32(v_value103))
            let v_W44: Int32 = (v_v) &+ (40)
            let v_value107: Int32 = load(v_W44, Int32.self)
            let v_tobool45: Bool = v_value107 != 0
            if v_tobool45 {
                block = 10
                continue
            }
            block = 14
            continue
        case 10: // if.then46
            let v_lW47: Int32 = (v_v) &+ (36)
            let v_value113: Int32 = load(v_lW47, Int32.self)
            let v_tobool48: Bool = v_value113 != 0
            if v_tobool48 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // lor.lhs.false
            let v_nW49: Int32 = (v_v) &+ (44)
            let v_value119: Int32 = load(v_nW49, Int32.self)
            let v_tobool50: Bool = v_value119 != 0
            if v_tobool50 {
                block = 13
                continue
            }
            block = 12
            continue
        case 12: // if.then51
            let v_blocktype: Int32 = (v_value20) &+ (8)
            store(v_blocktype, Int32(0))
            block = 17
            continue
        case 13: // if.else52
            let v_blocktype53: Int32 = (v_value20) &+ (8)
            store(v_blocktype53, Int32(1))
            block = 17
            continue
        case 14: // if.else55
            let v_call56: Int32 = watch__ve_envelope_mark(v_v)
            let v_tobool57: Bool = v_call56 != 0
            if v_tobool57 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then58
            let v_blocktype59: Int32 = (v_value20) &+ (8)
            store(v_blocktype59, Int32(0))
            block = 17
            continue
        case 16: // if.else60
            let v_blocktype61: Int32 = (v_value20) &+ (8)
            store(v_blocktype61, Int32(1))
            block = 17
            continue
        case 17: // if.end63
            let v_vd: Int32 = (v_vb) &+ (64)
            store(v_vd, Int32(v_v))
            let v_sequence: Int32 = (v_v) &+ (64)
            let v_value145: Int64 = load(v_sequence, Int64.self)
            let v_inc: Int64 = v_value145 &+ 1
            store(v_sequence, Int64(v_inc))
            let v_sequence64: Int32 = (v_vb) &+ (56)
            store(v_sequence64, Int64(v_value145))
            let v_granulepos: Int32 = (v_v) &+ (56)
            let v_value151: Int64 = load(v_granulepos, Int64.self)
            let v_granulepos65: Int32 = (v_vb) &+ (48)
            store(v_granulepos65, Int64(v_value151))
            let v_blocksizes66: Int32 = (v_value5)
            let v_W67: Int32 = (v_v) &+ (40)
            let v_value156: Int32 = load(v_W67, Int32.self)
            let v_arrayidx68: Int32 = (v_blocksizes66) &+ (Int32(truncatingIfNeeded: v_value156) &* 4)
            let v_value158: Int32 = load(v_arrayidx68, Int32.self)
            let v_pcmend: Int32 = (v_vb) &+ (36)
            store(v_pcmend, Int32(v_value158))
            let v_ampmax: Int32 = (v_value20) &+ (4)
            let v_value162: Float = load(v_ampmax, Float.self)
            let v_ampmax69: Int32 = (v_value9)
            let v_value164: Float = load(v_ampmax69, Float.self)
            let v_cmp70: Bool = v_value162 > v_value164
            if v_cmp70 {
                block = 18
                continue
            }
            block = 19
            continue
        case 18: // if.then71
            let v_ampmax72: Int32 = (v_value20) &+ (4)
            let v_value170: Float = load(v_ampmax72, Float.self)
            let v_ampmax73: Int32 = (v_value9)
            store(v_ampmax73, Float(v_value170))
            block = 19
            continue
        case 19: // if.end74
            let v_ampmax75: Int32 = (v_value9)
            let v_value175: Float = load(v_ampmax75, Float.self)
            let v_call76: Float = watch__vp_ampmax_decay(v_value175, v_v)
            let v_ampmax77: Int32 = (v_value9)
            store(v_ampmax77, Float(v_call76))
            let v_ampmax78: Int32 = (v_value9)
            let v_value181: Float = load(v_ampmax78, Float.self)
            let v_ampmax79: Int32 = (v_value20) &+ (4)
            store(v_ampmax79, Float(v_value181))
            let v_channels: Int32 = (v_value3) &+ (4)
            let v_value185: Int32 = load(v_channels, Int32.self)
            let v_mul: Int32 = 4 &* v_value185
            let v_call80: Int32 = watch__vorbis_block_alloc(v_vb, v_mul)
            let v_pcm: Int32 = (v_vb)
            store(v_pcm, Int32(v_call80))
            let v_channels81: Int32 = (v_value3) &+ (4)
            let v_value192: Int32 = load(v_channels81, Int32.self)
            let v_mul82: Int32 = 4 &* v_value192
            let v_call83: Int32 = watch__vorbis_block_alloc(v_vb, v_mul82)
            let v_pcmdelay: Int32 = (v_value20)
            store(v_pcmdelay, Int32(v_call83))
            v_i_0 = 0
            block = 20
            continue
        case 20: // for.cond
            let v_channels84: Int32 = (v_value3) &+ (4)
            let v_value203: Int32 = load(v_channels84, Int32.self)
            let v_cmp85: Bool = v_i_0 < v_value203
            if v_cmp85 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // for.body
            let v_pcmend86: Int32 = (v_vb) &+ (36)
            let v_value208: Int32 = load(v_pcmend86, Int32.self)
            let v_add87: Int32 = v_value208 &+ v_sub
            let v_mul88: Int32 = v_add87 &* 4
            let v_call89: Int32 = watch__vorbis_block_alloc(v_vb, v_mul88)
            let v_pcmdelay90: Int32 = (v_value20)
            let v_value213: Int32 = load(v_pcmdelay90, Int32.self)
            let v_arrayidx91: Int32 = (v_value213) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx91, Int32(v_call89))
            let v_pcmdelay92: Int32 = (v_value20)
            let v_value217: Int32 = load(v_pcmdelay92, Int32.self)
            let v_arrayidx93: Int32 = (v_value217) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value219: Int32 = load(v_arrayidx93, Int32.self)
            let v_pcm94: Int32 = (v_v) &+ (8)
            let v_value221: Int32 = load(v_pcm94, Int32.self)
            let v_arrayidx95: Int32 = (v_value221) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value223: Int32 = load(v_arrayidx95, Int32.self)
            let v_pcmend96: Int32 = (v_vb) &+ (36)
            let v_value225: Int32 = load(v_pcmend96, Int32.self)
            let v_add97: Int32 = v_value225 &+ v_sub
            let v_mul98: Int32 = v_add97 &* 4
            watch_llvm_memcpy_p0_p0_i32(v_value219, v_value223, v_mul98, false)
            let v_pcmdelay99: Int32 = (v_value20)
            let v_value231: Int32 = load(v_pcmdelay99, Int32.self)
            let v_arrayidx100: Int32 = (v_value231) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value233: Int32 = load(v_arrayidx100, Int32.self)
            let v_add_ptr: Int32 = (v_value233) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
            let v_pcm101: Int32 = (v_vb)
            let v_value236: Int32 = load(v_pcm101, Int32.self)
            let v_arrayidx102: Int32 = (v_value236) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx102, Int32(v_add_ptr))
            v_inc103 = v_i_0 &+ 1
            v_i_0 = v_inc103
            block = 20
            continue
        case 22: // for.end
            let v_eofflag104: Int32 = (v_v) &+ (32)
            let v_value241: Int32 = load(v_eofflag104, Int32.self)
            let v_tobool105: Bool = v_value241 != 0
            if v_tobool105 {
                block = 23
                continue
            }
            block = 25
            continue
        case 23: // if.then106
            let v_centerW107: Int32 = (v_v) &+ (48)
            let v_value247: Int32 = load(v_centerW107, Int32.self)
            let v_eofflag108: Int32 = (v_v) &+ (32)
            let v_value249: Int32 = load(v_eofflag108, Int32.self)
            let v_cmp109: Bool = v_value247 >= v_value249
            if v_cmp109 {
                block = 24
                continue
            }
            block = 25
            continue
        case 24: // if.then110
            let v_eofflag111: Int32 = (v_v) &+ (32)
            store(v_eofflag111, Int32(-1))
            let v_eofflag112: Int32 = (v_vb) &+ (44)
            store(v_eofflag112, Int32(1))
            v_retval_0 = 1
            block = 36
            continue
        case 25: // if.end114
            let v_blocksizes115: Int32 = (v_value5)
            let v_arrayidx116: Int32 = (v_blocksizes115) &+ (4)
            let v_value260: Int32 = load(v_arrayidx116, Int32.self)
            v_div117 = v_value260 / 2
            v_sub118 = v_add30 &- v_div117
            let v_cmp119: Bool = v_sub118 > 0
            if v_cmp119 {
                block = 26
                continue
            }
            v_retval_0 = 1
            block = 36
            continue
        case 26: // if.then120
            let v_ve: Int32 = (v_value7)
            let v_value267: Int32 = load(v_ve, Int32.self)
            watch__ve_envelope_shift(v_value267, v_sub118)
            let v_pcm_current121: Int32 = (v_v) &+ (20)
            let v_value271: Int32 = load(v_pcm_current121, Int32.self)
            let v_sub122: Int32 = v_value271 &- v_sub118
            store(v_pcm_current121, Int32(v_sub122))
            v_i_1 = 0
            block = 27
            continue
        case 27: // for.cond123
            let v_channels124: Int32 = (v_value3) &+ (4)
            let v_value280: Int32 = load(v_channels124, Int32.self)
            let v_cmp125: Bool = v_i_1 < v_value280
            if v_cmp125 {
                block = 28
                continue
            }
            block = 29
            continue
        case 28: // for.body126
            let v_pcm127: Int32 = (v_v) &+ (8)
            let v_value285: Int32 = load(v_pcm127, Int32.self)
            let v_arrayidx128: Int32 = (v_value285) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value287: Int32 = load(v_arrayidx128, Int32.self)
            let v_pcm129: Int32 = (v_v) &+ (8)
            let v_value289: Int32 = load(v_pcm129, Int32.self)
            let v_arrayidx130: Int32 = (v_value289) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value291: Int32 = load(v_arrayidx130, Int32.self)
            let v_add_ptr131: Int32 = (v_value291) &+ (Int32(truncatingIfNeeded: v_sub118) &* 4)
            let v_pcm_current132: Int32 = (v_v) &+ (20)
            let v_value294: Int32 = load(v_pcm_current132, Int32.self)
            let v_mul133: Int32 = v_value294 &* 4
            watch_llvm_memmove_p0_p0_i32(v_value287, v_add_ptr131, v_mul133, false)
            v_inc135 = v_i_1 &+ 1
            v_i_1 = v_inc135
            block = 27
            continue
        case 29: // for.end136
            let v_W137: Int32 = (v_v) &+ (40)
            let v_value300: Int32 = load(v_W137, Int32.self)
            let v_lW138: Int32 = (v_v) &+ (36)
            store(v_lW138, Int32(v_value300))
            let v_nW139: Int32 = (v_v) &+ (44)
            let v_value304: Int32 = load(v_nW139, Int32.self)
            let v_W140: Int32 = (v_v) &+ (40)
            store(v_W140, Int32(v_value304))
            let v_centerW141: Int32 = (v_v) &+ (48)
            store(v_centerW141, Int32(v_div117))
            let v_eofflag142: Int32 = (v_v) &+ (32)
            let v_value310: Int32 = load(v_eofflag142, Int32.self)
            let v_tobool143: Bool = v_value310 != 0
            if v_tobool143 {
                block = 30
                continue
            }
            block = 35
            continue
        case 30: // if.then144
            let v_eofflag145: Int32 = (v_v) &+ (32)
            let v_value316: Int32 = load(v_eofflag145, Int32.self)
            let v_sub146: Int32 = v_value316 &- v_sub118
            store(v_eofflag145, Int32(v_sub146))
            let v_eofflag147: Int32 = (v_v) &+ (32)
            let v_value320: Int32 = load(v_eofflag147, Int32.self)
            let v_cmp148: Bool = v_value320 <= 0
            if v_cmp148 {
                block = 31
                continue
            }
            block = 32
            continue
        case 31: // if.then149
            let v_eofflag150: Int32 = (v_v) &+ (32)
            store(v_eofflag150, Int32(-1))
            block = 32
            continue
        case 32: // if.end151
            let v_centerW152: Int32 = (v_v) &+ (48)
            let v_value329: Int32 = load(v_centerW152, Int32.self)
            let v_eofflag153: Int32 = (v_v) &+ (32)
            let v_value331: Int32 = load(v_eofflag153, Int32.self)
            let v_cmp154: Bool = v_value329 >= v_value331
            if v_cmp154 {
                block = 33
                continue
            }
            block = 34
            continue
        case 33: // if.then155
            let v_centerW156: Int32 = (v_v) &+ (48)
            let v_value337: Int32 = load(v_centerW156, Int32.self)
            let v_eofflag157: Int32 = (v_v) &+ (32)
            let v_value339: Int32 = load(v_eofflag157, Int32.self)
            let v_sub158: Int32 = v_value337 &- v_value339
            let v_sub159: Int32 = v_sub118 &- v_sub158
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_sub159)
            let v_granulepos160: Int32 = (v_v) &+ (56)
            let v_value344: Int64 = load(v_granulepos160, Int64.self)
            let v_add161: Int64 = v_value344 &+ v_conv
            store(v_granulepos160, Int64(v_add161))
            v_retval_0 = 1
            block = 36
            continue
        case 34: // if.else162
            let v_conv163: Int64 = Int64(truncatingIfNeeded: v_sub118)
            let v_granulepos164: Int32 = (v_v) &+ (56)
            let v_value350: Int64 = load(v_granulepos164, Int64.self)
            let v_add165: Int64 = v_value350 &+ v_conv163
            store(v_granulepos164, Int64(v_add165))
            v_retval_0 = 1
            block = 36
            continue
        case 35: // if.else167
            let v_conv168: Int64 = Int64(truncatingIfNeeded: v_sub118)
            let v_granulepos169: Int32 = (v_v) &+ (56)
            let v_value356: Int64 = load(v_granulepos169, Int64.self)
            let v_add170: Int64 = v_value356 &+ v_conv168
            store(v_granulepos169, Int64(v_add170))
            v_retval_0 = 1
            block = 36
            continue
        case 36: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_analysis_buffer(_ v_v: Int32, _ v_vals: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc34: Int32 = 0
    var v_value3: Int32 = 0
    var v_value5: Int32 = 0
    let v_vi1: Int32 = (v_v) &+ (4)
    v_value3 = load(v_vi1, Int32.self)
    let v_backend_state: Int32 = (v_v) &+ (104)
    v_value5 = load(v_backend_state, Int32.self)
    let v_header: Int32 = (v_value5) &+ (64)
    let v_value7: Int32 = load(v_header, Int32.self)
    let v_tobool: Bool = v_value7 != 0
    if v_tobool {
        let v_header2: Int32 = (v_value5) &+ (64)
        let v_value14: Int32 = load(v_header2, Int32.self)
        watch_free(v_value14)
    } else {
    }
    let v_header3: Int32 = (v_value5) &+ (64)
    store(v_header3, Int32(0))
    let v_header1: Int32 = (v_value5) &+ (68)
    let v_value21: Int32 = load(v_header1, Int32.self)
    let v_tobool4: Bool = v_value21 != 0
    if v_tobool4 {
        let v_header16: Int32 = (v_value5) &+ (68)
        let v_value27: Int32 = load(v_header16, Int32.self)
        watch_free(v_value27)
    } else {
    }
    let v_header18: Int32 = (v_value5) &+ (68)
    store(v_header18, Int32(0))
    let v_header29: Int32 = (v_value5) &+ (72)
    let v_value33: Int32 = load(v_header29, Int32.self)
    let v_tobool10: Bool = v_value33 != 0
    if v_tobool10 {
        let v_header212: Int32 = (v_value5) &+ (72)
        let v_value39: Int32 = load(v_header212, Int32.self)
        watch_free(v_value39)
    } else {
    }
    let v_header214: Int32 = (v_value5) &+ (72)
    store(v_header214, Int32(0))
    let v_pcm_current: Int32 = (v_v) &+ (20)
    let v_value45: Int32 = load(v_pcm_current, Int32.self)
    let v_add: Int32 = v_value45 &+ v_vals
    let v_pcm_storage: Int32 = (v_v) &+ (16)
    let v_value48: Int32 = load(v_pcm_storage, Int32.self)
    let v_cmp: Bool = v_add >= v_value48
    if v_cmp {
        let v_pcm_current16: Int32 = (v_v) &+ (20)
        let v_value54: Int32 = load(v_pcm_current16, Int32.self)
        let v_mul: Int32 = v_vals &* 2
        let v_add17: Int32 = v_value54 &+ v_mul
        let v_pcm_storage18: Int32 = (v_v) &+ (16)
        store(v_pcm_storage18, Int32(v_add17))
        v_i_0 = 0
        loop8: while true {
            let v_channels: Int32 = (v_value3) &+ (4)
            let v_value65: Int32 = load(v_channels, Int32.self)
            let v_cmp19: Bool = v_i_0 < v_value65
            if v_cmp19 {
                let v_pcm: Int32 = (v_v) &+ (8)
                let v_value69: Int32 = load(v_pcm, Int32.self)
                let v_arrayidx: Int32 = (v_value69) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value71: Int32 = load(v_arrayidx, Int32.self)
                let v_pcm_storage20: Int32 = (v_v) &+ (16)
                let v_value73: Int32 = load(v_pcm_storage20, Int32.self)
                let v_mul21: Int32 = v_value73 &* 4
                let v_call: Int32 = watch_realloc(v_value71, v_mul21)
                let v_pcm22: Int32 = (v_v) &+ (8)
                let v_value78: Int32 = load(v_pcm22, Int32.self)
                let v_arrayidx23: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                store(v_arrayidx23, Int32(v_call))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop8
            } else {
                break loop8
            }
        }
    } else {
    }
    v_i_1 = 0
    loop11: while true {
        let v_channels26: Int32 = (v_value3) &+ (4)
        let v_value88: Int32 = load(v_channels26, Int32.self)
        let v_cmp27: Bool = v_i_1 < v_value88
        if v_cmp27 {
            let v_pcm29: Int32 = (v_v) &+ (8)
            let v_value93: Int32 = load(v_pcm29, Int32.self)
            let v_arrayidx30: Int32 = (v_value93) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value95: Int32 = load(v_arrayidx30, Int32.self)
            let v_pcm_current31: Int32 = (v_v) &+ (20)
            let v_value97: Int32 = load(v_pcm_current31, Int32.self)
            let v_add_ptr: Int32 = (v_value95) &+ (Int32(truncatingIfNeeded: v_value97) &* 4)
            let v_pcmret: Int32 = (v_v) &+ (12)
            let v_value100: Int32 = load(v_pcmret, Int32.self)
            let v_arrayidx32: Int32 = (v_value100) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx32, Int32(v_add_ptr))
            v_inc34 = v_i_1 &+ 1
            v_i_1 = v_inc34
            continue loop11
        } else {
            break loop11
        }
    }
    let v_pcmret36: Int32 = (v_v) &+ (12)
    let v_value105: Int32 = load(v_pcmret36, Int32.self)
    return v_value105
}

@_spi(Port) public func watch_vorbis_analysis_init(_ v_v: Int32, _ v_vi: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    let v_call: Int32 = watch__vds_shared_init(v_v, v_vi, 1)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        v_retval_0 = 1
    } else {
        let v_backend_state: Int32 = (v_v) &+ (104)
        let v_value10: Int32 = load(v_backend_state, Int32.self)
        let v_call1: Int32 = watch__vp_global_look(v_vi)
        let v_psy_g_look: Int32 = (v_value10) &+ (60)
        store(v_psy_g_look, Int32(v_call1))
        let v_call2: Int32 = watch_calloc(1, 180)
        let v_ve: Int32 = (v_value10)
        store(v_ve, Int32(v_call2))
        let v_ve3: Int32 = (v_value10)
        let v_value20: Int32 = load(v_ve3, Int32.self)
        watch__ve_envelope_init(v_value20, v_vi)
        let v_bms: Int32 = (v_value10) &+ (80)
        watch_vorbis_bitrate_init(v_vi, v_bms)
        let v_sequence: Int32 = (v_v) &+ (64)
        store(v_sequence, Int64(3))
        v_retval_0 = 0
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_analysis_wrote(_ v_v: Int32, _ v_vals: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_n_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value12: Int32 = 0
    var v_value3: Int32 = 0
    var v_value5: Int32 = 0
    var v_value59: Int32 = 0
    var v_value69: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    let v_vi1: Int32 = (v_v) &+ (4)
    v_value3 = load(v_vi1, Int32.self)
    let v_codec_setup: Int32 = (v_value3) &+ (28)
    v_value5 = load(v_codec_setup, Int32.self)
    let v_cmp: Bool = v_vals <= 0
    if v_cmp {
        let v_mul: Int32 = 32 &* 4
        v_value12 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
        let v_preextrapolate: Int32 = (v_v) &+ (28)
        let v_value14: Int32 = load(v_preextrapolate, Int32.self)
        let v_tobool: Bool = v_value14 != 0
        if v_tobool {
        } else {
            watch__preextrapolate_helper(v_v)
        }
        let v_blocksizes: Int32 = (v_value5)
        let v_arrayidx: Int32 = (v_blocksizes) &+ (4)
        let v_value24: Int32 = load(v_arrayidx, Int32.self)
        let v_mul3: Int32 = v_value24 &* 3
        _ = watch_vorbis_analysis_buffer(v_v, v_mul3)
        let v_pcm_current: Int32 = (v_v) &+ (20)
        let v_value29: Int32 = load(v_pcm_current, Int32.self)
        let v_eofflag: Int32 = (v_v) &+ (32)
        store(v_eofflag, Int32(v_value29))
        let v_blocksizes4: Int32 = (v_value5)
        let v_arrayidx5: Int32 = (v_blocksizes4) &+ (4)
        let v_value34: Int32 = load(v_arrayidx5, Int32.self)
        let v_mul6: Int32 = v_value34 &* 3
        let v_pcm_current7: Int32 = (v_v) &+ (20)
        let v_value37: Int32 = load(v_pcm_current7, Int32.self)
        let v_add: Int32 = v_value37 &+ v_mul6
        store(v_pcm_current7, Int32(v_add))
        v_i_0 = 0
        loop4: while true {
            let v_channels: Int32 = (v_value3) &+ (4)
            let v_value46: Int32 = load(v_channels, Int32.self)
            let v_cmp8: Bool = v_i_0 < v_value46
            if v_cmp8 {
                let v_eofflag9: Int32 = (v_v) &+ (32)
                let v_value52: Int32 = load(v_eofflag9, Int32.self)
                let v_mul10: Int32 = 32 &* 2
                let v_cmp11: Bool = v_value52 > v_mul10
                if v_cmp11 {
                    let v_eofflag13: Int32 = (v_v) &+ (32)
                    v_value59 = load(v_eofflag13, Int32.self)
                    let v_blocksizes14: Int32 = (v_value5)
                    let v_arrayidx15: Int32 = (v_blocksizes14) &+ (4)
                    let v_value62: Int32 = load(v_arrayidx15, Int32.self)
                    let v_cmp16: Bool = v_value59 > v_value62
                    if v_cmp16 {
                        let v_blocksizes18: Int32 = (v_value5)
                        let v_arrayidx19: Int32 = (v_blocksizes18) &+ (4)
                        v_value69 = load(v_arrayidx19, Int32.self)
                        v_n_0 = v_value69
                    } else {
                        v_n_0 = v_value59
                    }
                    let v_pcm: Int32 = (v_v) &+ (8)
                    let v_value73: Int32 = load(v_pcm, Int32.self)
                    let v_arrayidx21: Int32 = (v_value73) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value75: Int32 = load(v_arrayidx21, Int32.self)
                    let v_eofflag22: Int32 = (v_v) &+ (32)
                    let v_value77: Int32 = load(v_eofflag22, Int32.self)
                    let v_add_ptr: Int32 = (v_value75) &+ (Int32(truncatingIfNeeded: v_value77) &* 4)
                    let v_idx_neg: Int32 = 0 &- v_n_0
                    let v_add_ptr23: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_idx_neg) &* 4)
                    _ = watch_vorbis_lpc_from_data(v_add_ptr23, v_value12, v_n_0, 32)
                    let v_pcm25: Int32 = (v_v) &+ (8)
                    let v_value84: Int32 = load(v_pcm25, Int32.self)
                    let v_arrayidx26: Int32 = (v_value84) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value86: Int32 = load(v_arrayidx26, Int32.self)
                    let v_eofflag27: Int32 = (v_v) &+ (32)
                    let v_value88: Int32 = load(v_eofflag27, Int32.self)
                    let v_add_ptr28: Int32 = (v_value86) &+ (Int32(truncatingIfNeeded: v_value88) &* 4)
                    let v_idx_neg29: Int32 = 0 &- 32
                    let v_add_ptr30: Int32 = (v_add_ptr28) &+ (Int32(truncatingIfNeeded: v_idx_neg29) &* 4)
                    let v_pcm31: Int32 = (v_v) &+ (8)
                    let v_value93: Int32 = load(v_pcm31, Int32.self)
                    let v_arrayidx32: Int32 = (v_value93) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value95: Int32 = load(v_arrayidx32, Int32.self)
                    let v_eofflag33: Int32 = (v_v) &+ (32)
                    let v_value97: Int32 = load(v_eofflag33, Int32.self)
                    let v_add_ptr34: Int32 = (v_value95) &+ (Int32(truncatingIfNeeded: v_value97) &* 4)
                    let v_pcm_current35: Int32 = (v_v) &+ (20)
                    let v_value100: Int32 = load(v_pcm_current35, Int32.self)
                    let v_eofflag36: Int32 = (v_v) &+ (32)
                    let v_value102: Int32 = load(v_eofflag36, Int32.self)
                    let v_sub: Int32 = v_value100 &- v_value102
                    watch_vorbis_lpc_predict(v_value12, v_add_ptr30, 32, v_add_ptr34, v_sub)
                } else {
                    let v_pcm37: Int32 = (v_v) &+ (8)
                    let v_value108: Int32 = load(v_pcm37, Int32.self)
                    let v_arrayidx38: Int32 = (v_value108) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value110: Int32 = load(v_arrayidx38, Int32.self)
                    let v_eofflag39: Int32 = (v_v) &+ (32)
                    let v_value112: Int32 = load(v_eofflag39, Int32.self)
                    let v_add_ptr40: Int32 = (v_value110) &+ (Int32(truncatingIfNeeded: v_value112) &* 4)
                    let v_pcm_current41: Int32 = (v_v) &+ (20)
                    let v_value115: Int32 = load(v_pcm_current41, Int32.self)
                    let v_eofflag42: Int32 = (v_v) &+ (32)
                    let v_value117: Int32 = load(v_eofflag42, Int32.self)
                    let v_sub43: Int32 = v_value115 &- v_value117
                    let v_mul44: Int32 = v_sub43 &* 4
                    watch_llvm_memset_p0_i32(v_add_ptr40, 0, v_mul44, false)
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop4
            } else {
                v_retval_0 = 0
                break loop4
            }
        }
    } else {
        let v_pcm_current47: Int32 = (v_v) &+ (20)
        let v_value125: Int32 = load(v_pcm_current47, Int32.self)
        let v_add48: Int32 = v_value125 &+ v_vals
        let v_pcm_storage: Int32 = (v_v) &+ (16)
        let v_value128: Int32 = load(v_pcm_storage, Int32.self)
        let v_cmp49: Bool = v_add48 > v_value128
        if v_cmp49 {
            v_retval_0 = -131
        } else {
            let v_pcm_current52: Int32 = (v_v) &+ (20)
            let v_value133: Int32 = load(v_pcm_current52, Int32.self)
            let v_add53: Int32 = v_value133 &+ v_vals
            store(v_pcm_current52, Int32(v_add53))
            let v_preextrapolate54: Int32 = (v_v) &+ (28)
            let v_value137: Int32 = load(v_preextrapolate54, Int32.self)
            let v_tobool55: Bool = v_value137 != 0
            if v_tobool55 {
                v_retval_0 = 0
            } else {
                let v_pcm_current56: Int32 = (v_v) &+ (20)
                let v_value142: Int32 = load(v_pcm_current56, Int32.self)
                let v_centerW: Int32 = (v_v) &+ (48)
                let v_value144: Int32 = load(v_centerW, Int32.self)
                let v_sub57: Int32 = v_value142 &- v_value144
                let v_blocksizes58: Int32 = (v_value5)
                let v_arrayidx59: Int32 = (v_blocksizes58) &+ (4)
                let v_value148: Int32 = load(v_arrayidx59, Int32.self)
                let v_cmp60: Bool = v_sub57 > v_value148
                if v_cmp60 {
                    watch__preextrapolate_helper(v_v)
                    v_retval_0 = 0
                } else {
                    v_retval_0 = 0
                }
            }
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_block_clear(_ v_vb: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_value2: Int32 = 0
    let v_internal: Int32 = (v_vb) &+ (104)
    v_value2 = load(v_internal, Int32.self)
    watch__vorbis_block_ripcord(v_vb)
    let v_localstore: Int32 = (v_vb) &+ (68)
    let v_value6: Int32 = load(v_localstore, Int32.self)
    let v_tobool: Bool = v_value6 != 0
    if v_tobool {
        let v_localstore1: Int32 = (v_vb) &+ (68)
        let v_value13: Int32 = load(v_localstore1, Int32.self)
        watch_free(v_value13)
    } else {
    }
    let v_tobool2: Bool = v_value2 != 0
    if v_tobool2 {
        v_i_0 = 0
        loop3: while true {
            let v_cmp: Bool = v_i_0 < 15
            if v_cmp {
                let v_packetblob: Int32 = (v_value2) &+ (12)
                let v_arrayidx: Int32 = (v_packetblob) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value30: Int32 = load(v_arrayidx, Int32.self)
                watch_oggpack_writeclear(v_value30)
                let v_cmp4: Bool = v_i_0 != 7
                if v_cmp4 {
                    let v_packetblob6: Int32 = (v_value2) &+ (12)
                    let v_arrayidx7: Int32 = (v_packetblob6) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value38: Int32 = load(v_arrayidx7, Int32.self)
                    watch_free(v_value38)
                } else {
                }
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop3
            } else {
                break loop3
            }
        }
        watch_free(v_value2)
    } else {
    }
    watch_llvm_memset_p0_i32(v_vb, 0, 112, false)
    return 0
}

@_spi(Port) public func watch_vorbis_block_init(_ v_v: Int32, _ v_vb: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    watch_llvm_memset_p0_i32(v_vb, 0, 112, false)
    let v_vd: Int32 = (v_vb) &+ (64)
    store(v_vd, Int32(v_v))
    let v_localalloc: Int32 = (v_vb) &+ (76)
    store(v_localalloc, Int32(0))
    let v_localstore: Int32 = (v_vb) &+ (68)
    store(v_localstore, Int32(0))
    let v_analysisp: Int32 = (v_v)
    let v_value11: Int32 = load(v_analysisp, Int32.self)
    let v_tobool: Bool = v_value11 != 0
    if v_tobool {
        v_call = watch_calloc(1, 72)
        let v_internal: Int32 = (v_vb) &+ (104)
        store(v_internal, Int32(v_call))
        let v_ampmax: Int32 = (v_call) &+ (4)
        store(v_ampmax, Float(Float(bitPattern: 3323739136)))
        v_i_0 = 0
        loop2: while true {
            let v_cmp: Bool = v_i_0 < 15
            if v_cmp {
                let v_cmp1: Bool = v_i_0 == 7
                if v_cmp1 {
                    let v_opb: Int32 = (v_vb) &+ (4)
                    let v_packetblob: Int32 = (v_call) &+ (12)
                    let v_arrayidx: Int32 = (v_packetblob) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx, Int32(v_opb))
                } else {
                    let v_call3: Int32 = watch_calloc(1, 20)
                    let v_packetblob4: Int32 = (v_call) &+ (12)
                    let v_arrayidx5: Int32 = (v_packetblob4) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx5, Int32(v_call3))
                }
                let v_packetblob6: Int32 = (v_call) &+ (12)
                let v_arrayidx7: Int32 = (v_packetblob6) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value47: Int32 = load(v_arrayidx7, Int32.self)
                watch_oggpack_writeinit(v_value47)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                continue loop2
            } else {
                break loop2
            }
        }
    } else {
    }
    return 0
}

@_spi(Port) public func watch_vorbis_dsp_clear(_ v_v: Int32) -> Void {
    var v_cond: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc57: Int32 = 0
    var v_inc71: Int32 = 0
    var v_inc99: Int32 = 0
    var v_value13: Int32 = 0
    var v_value17: Int32 = 0
    var v_value7: Int32 = 0
    let v_tobool: Bool = v_v != 0
    if v_tobool {
        let v_vi1: Int32 = (v_v) &+ (4)
        v_value7 = load(v_vi1, Int32.self)
        let v_tobool2: Bool = v_value7 != 0
        if v_tobool2 {
            let v_codec_setup: Int32 = (v_value7) &+ (28)
            v_value13 = load(v_codec_setup, Int32.self)
            v_cond = v_value13
        } else {
            v_cond = 0
        }
        let v_backend_state: Int32 = (v_v) &+ (104)
        v_value17 = load(v_backend_state, Int32.self)
        let v_tobool3: Bool = v_value17 != 0
        if v_tobool3 {
            let v_ve: Int32 = (v_value17)
            let v_value23: Int32 = load(v_ve, Int32.self)
            let v_tobool5: Bool = v_value23 != 0
            if v_tobool5 {
                let v_ve7: Int32 = (v_value17)
                let v_value29: Int32 = load(v_ve7, Int32.self)
                watch__ve_envelope_clear(v_value29)
                let v_ve8: Int32 = (v_value17)
                let v_value33: Int32 = load(v_ve8, Int32.self)
                watch_free(v_value33)
            } else {
            }
            let v_transform: Int32 = (v_value17) &+ (12)
            let v_arrayidx: Int32 = (v_transform)
            let v_value39: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool9: Bool = v_value39 != 0
            if v_tobool9 {
                let v_transform11: Int32 = (v_value17) &+ (12)
                let v_arrayidx12: Int32 = (v_transform11)
                let v_value46: Int32 = load(v_arrayidx12, Int32.self)
                let v_arrayidx13: Int32 = (v_value46)
                let v_value48: Int32 = load(v_arrayidx13, Int32.self)
                watch_mdct_clear(v_value48)
                let v_transform14: Int32 = (v_value17) &+ (12)
                let v_arrayidx15: Int32 = (v_transform14)
                let v_value53: Int32 = load(v_arrayidx15, Int32.self)
                let v_arrayidx16: Int32 = (v_value53)
                let v_value55: Int32 = load(v_arrayidx16, Int32.self)
                watch_free(v_value55)
                let v_transform17: Int32 = (v_value17) &+ (12)
                let v_arrayidx18: Int32 = (v_transform17)
                let v_value59: Int32 = load(v_arrayidx18, Int32.self)
                watch_free(v_value59)
            } else {
            }
            let v_transform20: Int32 = (v_value17) &+ (12)
            let v_arrayidx21: Int32 = (v_transform20) &+ (4)
            let v_value64: Int32 = load(v_arrayidx21, Int32.self)
            let v_tobool22: Bool = v_value64 != 0
            if v_tobool22 {
                let v_transform24: Int32 = (v_value17) &+ (12)
                let v_arrayidx25: Int32 = (v_transform24) &+ (4)
                let v_value71: Int32 = load(v_arrayidx25, Int32.self)
                let v_arrayidx26: Int32 = (v_value71)
                let v_value73: Int32 = load(v_arrayidx26, Int32.self)
                watch_mdct_clear(v_value73)
                let v_transform27: Int32 = (v_value17) &+ (12)
                let v_arrayidx28: Int32 = (v_transform27) &+ (4)
                let v_value77: Int32 = load(v_arrayidx28, Int32.self)
                let v_arrayidx29: Int32 = (v_value77)
                let v_value79: Int32 = load(v_arrayidx29, Int32.self)
                watch_free(v_value79)
                let v_transform30: Int32 = (v_value17) &+ (12)
                let v_arrayidx31: Int32 = (v_transform30) &+ (4)
                let v_value83: Int32 = load(v_arrayidx31, Int32.self)
                watch_free(v_value83)
            } else {
            }
            let v_flr: Int32 = (v_value17) &+ (48)
            let v_value87: Int32 = load(v_flr, Int32.self)
            let v_tobool33: Bool = v_value87 != 0
            if v_tobool33 {
                let v_tobool35: Bool = v_cond != 0
                if v_tobool35 {
                    v_i_0 = 0
                    loop12: while true {
                        let v_floors: Int32 = (v_cond) &+ (16)
                        let v_value100: Int32 = load(v_floors, Int32.self)
                        let v_cmp: Bool = v_i_0 < v_value100
                        if v_cmp {
                            let v_floor_type: Int32 = (v_cond) &+ (800)
                            let v_arrayidx37: Int32 = (v_floor_type) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                            let v_value105: Int32 = load(v_arrayidx37, Int32.self)
                            let v_arrayidx38: Int32 = (watchTableBase + 25536) &+ (Int32(truncatingIfNeeded: v_value105) &* 4)
                            let v_value107: Int32 = load(v_arrayidx38, Int32.self)
                            let v_free_look: Int32 = (v_value107) &+ (16)
                            let v_value109: Int32 = load(v_free_look, Int32.self)
                            let v_flr39: Int32 = (v_value17) &+ (48)
                            let v_value111: Int32 = load(v_flr39, Int32.self)
                            let v_arrayidx40: Int32 = (v_value111) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                            let v_value113: Int32 = load(v_arrayidx40, Int32.self)
                            unsafeBitCast(Int(truncatingIfNeeded: v_value109), to: (@convention(c) (Int32) -> Void).self)(v_value113)
                            v_inc = v_i_0 &+ 1
                            v_i_0 = v_inc
                            continue loop12
                        } else {
                            break loop12
                        }
                    }
                } else {
                }
                let v_flr42: Int32 = (v_value17) &+ (48)
                let v_value117: Int32 = load(v_flr42, Int32.self)
                watch_free(v_value117)
            } else {
            }
            let v_residue: Int32 = (v_value17) &+ (52)
            let v_value121: Int32 = load(v_residue, Int32.self)
            let v_tobool44: Bool = v_value121 != 0
            if v_tobool44 {
                let v_tobool46: Bool = v_cond != 0
                if v_tobool46 {
                    v_i_1 = 0
                    loop17: while true {
                        let v_residues: Int32 = (v_cond) &+ (20)
                        let v_value134: Int32 = load(v_residues, Int32.self)
                        let v_cmp49: Bool = v_i_1 < v_value134
                        if v_cmp49 {
                            let v_residue_type: Int32 = (v_cond) &+ (1312)
                            let v_arrayidx51: Int32 = (v_residue_type) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                            let v_value139: Int32 = load(v_arrayidx51, Int32.self)
                            let v_arrayidx52: Int32 = (watchTableBase + 25544) &+ (Int32(truncatingIfNeeded: v_value139) &* 4)
                            let v_value141: Int32 = load(v_arrayidx52, Int32.self)
                            let v_free_look53: Int32 = (v_value141) &+ (16)
                            let v_value143: Int32 = load(v_free_look53, Int32.self)
                            let v_residue54: Int32 = (v_value17) &+ (52)
                            let v_value145: Int32 = load(v_residue54, Int32.self)
                            let v_arrayidx55: Int32 = (v_value145) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                            let v_value147: Int32 = load(v_arrayidx55, Int32.self)
                            unsafeBitCast(Int(truncatingIfNeeded: v_value143), to: (@convention(c) (Int32) -> Void).self)(v_value147)
                            v_inc57 = v_i_1 &+ 1
                            v_i_1 = v_inc57
                            continue loop17
                        } else {
                            break loop17
                        }
                    }
                } else {
                }
                let v_residue60: Int32 = (v_value17) &+ (52)
                let v_value151: Int32 = load(v_residue60, Int32.self)
                watch_free(v_value151)
            } else {
            }
            let v_psy: Int32 = (v_value17) &+ (56)
            let v_value155: Int32 = load(v_psy, Int32.self)
            let v_tobool62: Bool = v_value155 != 0
            if v_tobool62 {
                let v_tobool64: Bool = v_cond != 0
                if v_tobool64 {
                    v_i_2 = 0
                    loop22: while true {
                        let v_psys: Int32 = (v_cond) &+ (28)
                        let v_value168: Int32 = load(v_psys, Int32.self)
                        let v_cmp67: Bool = v_i_2 < v_value168
                        if v_cmp67 {
                            let v_psy69: Int32 = (v_value17) &+ (56)
                            let v_value172: Int32 = load(v_psy69, Int32.self)
                            let v_add_ptr: Int32 = (v_value172) &+ (Int32(truncatingIfNeeded: v_i_2) &* 52)
                            watch__vp_psy_clear(v_add_ptr)
                            v_inc71 = v_i_2 &+ 1
                            v_i_2 = v_inc71
                            continue loop22
                        } else {
                            break loop22
                        }
                    }
                } else {
                }
                let v_psy74: Int32 = (v_value17) &+ (56)
                let v_value178: Int32 = load(v_psy74, Int32.self)
                watch_free(v_value178)
            } else {
            }
            let v_psy_g_look: Int32 = (v_value17) &+ (60)
            let v_value182: Int32 = load(v_psy_g_look, Int32.self)
            let v_tobool76: Bool = v_value182 != 0
            if v_tobool76 {
                let v_psy_g_look78: Int32 = (v_value17) &+ (60)
                let v_value188: Int32 = load(v_psy_g_look78, Int32.self)
                watch__vp_global_free(v_value188)
            } else {
            }
            let v_bms: Int32 = (v_value17) &+ (80)
            watch_vorbis_bitrate_clear(v_bms)
            let v_fft_look: Int32 = (v_value17) &+ (20)
            let v_arrayidx80: Int32 = (v_fft_look)
            watch_drft_clear(v_arrayidx80)
            let v_fft_look81: Int32 = (v_value17) &+ (20)
            let v_arrayidx82: Int32 = (v_fft_look81) &+ (12)
            watch_drft_clear(v_arrayidx82)
        } else {
        }
        let v_pcm: Int32 = (v_v) &+ (8)
        let v_value204: Int32 = load(v_pcm, Int32.self)
        let v_tobool84: Bool = v_value204 != 0
        if v_tobool84 {
            let v_tobool86: Bool = v_value7 != 0
            if v_tobool86 {
                v_i_3 = 0
                loop30: while true {
                    let v_channels: Int32 = (v_value7) &+ (4)
                    let v_value217: Int32 = load(v_channels, Int32.self)
                    let v_cmp89: Bool = v_i_3 < v_value217
                    if v_cmp89 {
                        let v_pcm91: Int32 = (v_v) &+ (8)
                        let v_value222: Int32 = load(v_pcm91, Int32.self)
                        let v_arrayidx92: Int32 = (v_value222) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                        let v_value224: Int32 = load(v_arrayidx92, Int32.self)
                        let v_tobool93: Bool = v_value224 != 0
                        if v_tobool93 {
                            let v_pcm95: Int32 = (v_v) &+ (8)
                            let v_value229: Int32 = load(v_pcm95, Int32.self)
                            let v_arrayidx96: Int32 = (v_value229) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                            let v_value231: Int32 = load(v_arrayidx96, Int32.self)
                            watch_free(v_value231)
                        } else {
                        }
                        v_inc99 = v_i_3 &+ 1
                        v_i_3 = v_inc99
                        continue loop30
                    } else {
                        break loop30
                    }
                }
            } else {
            }
            let v_pcm102: Int32 = (v_v) &+ (8)
            let v_value236: Int32 = load(v_pcm102, Int32.self)
            watch_free(v_value236)
            let v_pcmret: Int32 = (v_v) &+ (12)
            let v_value239: Int32 = load(v_pcmret, Int32.self)
            let v_tobool103: Bool = v_value239 != 0
            if v_tobool103 {
                let v_pcmret105: Int32 = (v_v) &+ (12)
                let v_value244: Int32 = load(v_pcmret105, Int32.self)
                watch_free(v_value244)
            } else {
            }
        } else {
        }
        let v_tobool108: Bool = v_value17 != 0
        if v_tobool108 {
            let v_header: Int32 = (v_value17) &+ (64)
            let v_value252: Int32 = load(v_header, Int32.self)
            let v_tobool110: Bool = v_value252 != 0
            if v_tobool110 {
                let v_header112: Int32 = (v_value17) &+ (64)
                let v_value258: Int32 = load(v_header112, Int32.self)
                watch_free(v_value258)
            } else {
            }
            let v_header1: Int32 = (v_value17) &+ (68)
            let v_value262: Int32 = load(v_header1, Int32.self)
            let v_tobool114: Bool = v_value262 != 0
            if v_tobool114 {
                let v_header1116: Int32 = (v_value17) &+ (68)
                let v_value268: Int32 = load(v_header1116, Int32.self)
                watch_free(v_value268)
            } else {
            }
            let v_header2: Int32 = (v_value17) &+ (72)
            let v_value272: Int32 = load(v_header2, Int32.self)
            let v_tobool118: Bool = v_value272 != 0
            if v_tobool118 {
                let v_header2120: Int32 = (v_value17) &+ (72)
                let v_value278: Int32 = load(v_header2120, Int32.self)
                watch_free(v_value278)
            } else {
            }
            watch_free(v_value17)
        } else {
        }
        watch_llvm_memset_p0_i32(v_v, 0, 112, false)
    } else {
    }
    return
}

@_spi(Port) public func watch_vorbis_synthesis_blockin(_ v_v: Int32, _ v_vb: Int32) -> Int32 {
    var v__shr27: Int32 = 0
    var v_add_ptr: Int32 = 0
    var v_add_ptr115: Int32 = 0
    var v_add_ptr123: Int32 = 0
    var v_add_ptr162: Int32 = 0
    var v_add_ptr188: Int32 = 0
    var v_add_ptr192: Int32 = 0
    var v_add_ptr81: Int32 = 0
    var v_call: Int32 = 0
    var v_call111: Int32 = 0
    var v_call158: Int32 = 0
    var v_call74: Int32 = 0
    var v_conv338: Int32 = 0
    var v_extra_1: Int32 = 0
    var v_extra334_0: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc100: Int32 = 0
    var v_inc139: Int32 = 0
    var v_inc151: Int32 = 0
    var v_inc181: Int32 = 0
    var v_inc200: Int32 = 0
    var v_inc203: Int32 = 0
    var v_j_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shl287: Int32 = 0
    var v_shl354: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr23: Int32 = 0
    var v_shr27: Int32 = 0
    var v_shr27_: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_value153: Int32 = 0
    var v_value196: Int32 = 0
    var v_value295: Int32 = 0
    var v_value3: Int32 = 0
    var v_value5: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vi1: Int32 = (v_v) &+ (4)
            v_value3 = load(v_vi1, Int32.self)
            let v_codec_setup: Int32 = (v_value3) &+ (28)
            v_value5 = load(v_codec_setup, Int32.self)
            let v_backend_state: Int32 = (v_v) &+ (104)
            v_value7 = load(v_backend_state, Int32.self)
            let v_halfrate_flag: Int32 = (v_value5) &+ (3656)
            v_value9 = load(v_halfrate_flag, Int32.self)
            let v_tobool: Bool = v_vb != 0
            if v_tobool {
                block = 1
                continue
            }
            v_retval_0 = -131
            block = 59
            continue
        case 1: // if.end
            let v_pcm_current: Int32 = (v_v) &+ (20)
            let v_value16: Int32 = load(v_pcm_current, Int32.self)
            let v_pcm_returned: Int32 = (v_v) &+ (24)
            let v_value18: Int32 = load(v_pcm_returned, Int32.self)
            let v_cmp: Bool = v_value16 > v_value18
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // land.lhs.true
            let v_pcm_returned2: Int32 = (v_v) &+ (24)
            let v_value24: Int32 = load(v_pcm_returned2, Int32.self)
            let v_cmp3: Bool = v_value24 != -1
            if v_cmp3 {
                v_retval_0 = -131
                block = 59
                continue
            }
            block = 3
            continue
        case 3: // if.end5
            let v_W: Int32 = (v_v) &+ (40)
            let v_value28: Int32 = load(v_W, Int32.self)
            let v_lW: Int32 = (v_v) &+ (36)
            store(v_lW, Int32(v_value28))
            let v_W6: Int32 = (v_vb) &+ (28)
            let v_value32: Int32 = load(v_W6, Int32.self)
            let v_W7: Int32 = (v_v) &+ (40)
            store(v_W7, Int32(v_value32))
            let v_nW: Int32 = (v_v) &+ (44)
            store(v_nW, Int32(-1))
            let v_sequence: Int32 = (v_v) &+ (64)
            let v_value38: Int64 = load(v_sequence, Int64.self)
            let v_cmp8: Bool = v_value38 == -1
            if v_cmp8 {
                block = 5
                continue
            }
            block = 4
            continue
        case 4: // lor.lhs.false
            let v_sequence9: Int32 = (v_v) &+ (64)
            let v_value44: Int64 = load(v_sequence9, Int64.self)
            let v_add: Int64 = v_value44 &+ 1
            let v_sequence10: Int32 = (v_vb) &+ (56)
            let v_value47: Int64 = load(v_sequence10, Int64.self)
            let v_cmp11: Bool = v_add != v_value47
            if v_cmp11 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // if.then12
            let v_granulepos: Int32 = (v_v) &+ (56)
            store(v_granulepos, Int64(-1))
            let v_sample_count: Int32 = (v_value7) &+ (128)
            store(v_sample_count, Int64(-1))
            block = 6
            continue
        case 6: // if.end13
            let v_sequence14: Int32 = (v_vb) &+ (56)
            let v_value57: Int64 = load(v_sequence14, Int64.self)
            let v_sequence15: Int32 = (v_v) &+ (64)
            store(v_sequence15, Int64(v_value57))
            let v_pcm: Int32 = (v_vb)
            let v_value61: Int32 = load(v_pcm, Int32.self)
            let v_tobool16: Bool = v_value61 != 0
            if v_tobool16 {
                block = 7
                continue
            }
            block = 36
            continue
        case 7: // if.then17
            let v_blocksizes: Int32 = (v_value5)
            let v_W18: Int32 = (v_v) &+ (40)
            let v_value68: Int32 = load(v_W18, Int32.self)
            let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value68) &* 4)
            let v_value70: Int32 = load(v_arrayidx, Int32.self)
            let v_add19: Int32 = v_value9 &+ 1
            v_shr = v_value70 >> v_add19
            let v_blocksizes20: Int32 = (v_value5)
            let v_arrayidx21: Int32 = (v_blocksizes20)
            let v_value75: Int32 = load(v_arrayidx21, Int32.self)
            let v_add22: Int32 = v_value9 &+ 1
            v_shr23 = v_value75 >> v_add22
            let v_blocksizes24: Int32 = (v_value5)
            let v_arrayidx25: Int32 = (v_blocksizes24) &+ (4)
            let v_value80: Int32 = load(v_arrayidx25, Int32.self)
            let v_add26: Int32 = v_value9 &+ 1
            v_shr27 = v_value80 >> v_add26
            let v_glue_bits: Int32 = (v_vb) &+ (88)
            let v_value84: Int32 = load(v_glue_bits, Int32.self)
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_value84)
            let v_glue_bits28: Int32 = (v_v) &+ (72)
            let v_value87: Int64 = load(v_glue_bits28, Int64.self)
            let v_add29: Int64 = v_value87 &+ v_conv
            store(v_glue_bits28, Int64(v_add29))
            let v_time_bits: Int32 = (v_vb) &+ (92)
            let v_value91: Int32 = load(v_time_bits, Int32.self)
            let v_conv30: Int64 = Int64(truncatingIfNeeded: v_value91)
            let v_time_bits31: Int32 = (v_v) &+ (80)
            let v_value94: Int64 = load(v_time_bits31, Int64.self)
            let v_add32: Int64 = v_value94 &+ v_conv30
            store(v_time_bits31, Int64(v_add32))
            let v_floor_bits: Int32 = (v_vb) &+ (96)
            let v_value98: Int32 = load(v_floor_bits, Int32.self)
            let v_conv33: Int64 = Int64(truncatingIfNeeded: v_value98)
            let v_floor_bits34: Int32 = (v_v) &+ (88)
            let v_value101: Int64 = load(v_floor_bits34, Int64.self)
            let v_add35: Int64 = v_value101 &+ v_conv33
            store(v_floor_bits34, Int64(v_add35))
            let v_res_bits: Int32 = (v_vb) &+ (100)
            let v_value105: Int32 = load(v_res_bits, Int32.self)
            let v_conv36: Int64 = Int64(truncatingIfNeeded: v_value105)
            let v_res_bits37: Int32 = (v_v) &+ (96)
            let v_value108: Int64 = load(v_res_bits37, Int64.self)
            let v_add38: Int64 = v_value108 &+ v_conv36
            store(v_res_bits37, Int64(v_add38))
            let v_centerW: Int32 = (v_v) &+ (48)
            let v_value112: Int32 = load(v_centerW, Int32.self)
            let v_tobool39: Bool = v_value112 != 0
            v__shr27 = v_tobool39 ? 0 : v_shr27
            v_shr27_ = v_tobool39 ? v_shr27 : 0
            v_j_0 = 0
            block = 8
            continue
        case 8: // for.cond
            let v_channels: Int32 = (v_value3) &+ (4)
            let v_value122: Int32 = load(v_channels, Int32.self)
            let v_cmp42: Bool = v_j_0 < v_value122
            if v_cmp42 {
                block = 9
                continue
            }
            block = 30
            continue
        case 9: // for.body
            let v_lW44: Int32 = (v_v) &+ (36)
            let v_value128: Int32 = load(v_lW44, Int32.self)
            let v_tobool45: Bool = v_value128 != 0
            if v_tobool45 {
                block = 10
                continue
            }
            block = 17
            continue
        case 10: // if.then46
            let v_W47: Int32 = (v_v) &+ (40)
            let v_value134: Int32 = load(v_W47, Int32.self)
            let v_tobool48: Bool = v_value134 != 0
            if v_tobool48 {
                block = 11
                continue
            }
            block = 14
            continue
        case 11: // if.then49
            let v_window: Int32 = (v_value7) &+ (4)
            let v_arrayidx50: Int32 = (v_window) &+ (4)
            let v_value141: Int32 = load(v_arrayidx50, Int32.self)
            let v_sub: Int32 = v_value141 &- v_value9
            v_call = watch__vorbis_window_get(v_sub)
            let v_pcm52: Int32 = (v_v) &+ (8)
            let v_value146: Int32 = load(v_pcm52, Int32.self)
            let v_arrayidx53: Int32 = (v_value146) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value148: Int32 = load(v_arrayidx53, Int32.self)
            v_add_ptr = (v_value148) &+ (Int32(truncatingIfNeeded: v__shr27) &* 4)
            let v_pcm54: Int32 = (v_vb)
            let v_value151: Int32 = load(v_pcm54, Int32.self)
            let v_arrayidx55: Int32 = (v_value151) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            v_value153 = load(v_arrayidx55, Int32.self)
            v_i_0 = 0
            block = 12
            continue
        case 12: // for.cond56
            let v_cmp57: Bool = v_i_0 < v_shr27
            if v_cmp57 {
                block = 13
                continue
            }
            block = 26
            continue
        case 13: // for.body59
            let v_arrayidx60: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value163: Float = load(v_arrayidx60, Float.self)
            let v_sub61: Int32 = v_shr27 &- v_i_0
            let v_sub62: Int32 = v_sub61 &- 1
            let v_arrayidx63: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_sub62) &* 4)
            let v_value167: Float = load(v_arrayidx63, Float.self)
            let v_mul: Float = v_value163 * v_value167
            let v_arrayidx64: Int32 = (v_value153) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value170: Float = load(v_arrayidx64, Float.self)
            let v_arrayidx65: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value172: Float = load(v_arrayidx65, Float.self)
            let v_mul66: Float = v_value170 * v_value172
            let v_add67: Float = v_mul + v_mul66
            let v_arrayidx68: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx68, Float(v_add67))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 12
            continue
        case 14: // if.else69
            let v_window71: Int32 = (v_value7) &+ (4)
            let v_arrayidx72: Int32 = (v_window71)
            let v_value180: Int32 = load(v_arrayidx72, Int32.self)
            let v_sub73: Int32 = v_value180 &- v_value9
            v_call74 = watch__vorbis_window_get(v_sub73)
            let v_pcm76: Int32 = (v_v) &+ (8)
            let v_value184: Int32 = load(v_pcm76, Int32.self)
            let v_arrayidx77: Int32 = (v_value184) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value186: Int32 = load(v_arrayidx77, Int32.self)
            let v_add_ptr78: Int32 = (v_value186) &+ (Int32(truncatingIfNeeded: v__shr27) &* 4)
            let v_div: Int32 = v_shr27 / 2
            let v_add_ptr79: Int32 = (v_add_ptr78) &+ (Int32(truncatingIfNeeded: v_div) &* 4)
            let v_div80: Int32 = v_shr23 / 2
            let v_idx_neg: Int32 = 0 &- v_div80
            v_add_ptr81 = (v_add_ptr79) &+ (Int32(truncatingIfNeeded: v_idx_neg) &* 4)
            let v_pcm83: Int32 = (v_vb)
            let v_value194: Int32 = load(v_pcm83, Int32.self)
            let v_arrayidx84: Int32 = (v_value194) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            v_value196 = load(v_arrayidx84, Int32.self)
            v_i_1 = 0
            block = 15
            continue
        case 15: // for.cond85
            let v_cmp86: Bool = v_i_1 < v_shr23
            if v_cmp86 {
                block = 16
                continue
            }
            block = 26
            continue
        case 16: // for.body88
            let v_arrayidx89: Int32 = (v_add_ptr81) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value205: Float = load(v_arrayidx89, Float.self)
            let v_sub90: Int32 = v_shr23 &- v_i_1
            let v_sub91: Int32 = v_sub90 &- 1
            let v_arrayidx92: Int32 = (v_call74) &+ (Int32(truncatingIfNeeded: v_sub91) &* 4)
            let v_value209: Float = load(v_arrayidx92, Float.self)
            let v_mul93: Float = v_value205 * v_value209
            let v_arrayidx94: Int32 = (v_value196) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value212: Float = load(v_arrayidx94, Float.self)
            let v_arrayidx95: Int32 = (v_call74) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value214: Float = load(v_arrayidx95, Float.self)
            let v_mul96: Float = v_value212 * v_value214
            let v_add97: Float = v_mul93 + v_mul96
            let v_arrayidx98: Int32 = (v_add_ptr81) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx98, Float(v_add97))
            v_inc100 = v_i_1 &+ 1
            v_i_1 = v_inc100
            block = 15
            continue
        case 17: // if.else103
            let v_W104: Int32 = (v_v) &+ (40)
            let v_value221: Int32 = load(v_W104, Int32.self)
            let v_tobool105: Bool = v_value221 != 0
            if v_tobool105 {
                block = 18
                continue
            }
            block = 23
            continue
        case 18: // if.then106
            let v_window108: Int32 = (v_value7) &+ (4)
            let v_arrayidx109: Int32 = (v_window108)
            let v_value228: Int32 = load(v_arrayidx109, Int32.self)
            let v_sub110: Int32 = v_value228 &- v_value9
            v_call111 = watch__vorbis_window_get(v_sub110)
            let v_pcm113: Int32 = (v_v) &+ (8)
            let v_value232: Int32 = load(v_pcm113, Int32.self)
            let v_arrayidx114: Int32 = (v_value232) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value234: Int32 = load(v_arrayidx114, Int32.self)
            v_add_ptr115 = (v_value234) &+ (Int32(truncatingIfNeeded: v__shr27) &* 4)
            let v_pcm117: Int32 = (v_vb)
            let v_value237: Int32 = load(v_pcm117, Int32.self)
            let v_arrayidx118: Int32 = (v_value237) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value239: Int32 = load(v_arrayidx118, Int32.self)
            let v_div119: Int32 = v_shr27 / 2
            let v_add_ptr120: Int32 = (v_value239) &+ (Int32(truncatingIfNeeded: v_div119) &* 4)
            let v_div121: Int32 = v_shr23 / 2
            let v_idx_neg122: Int32 = 0 &- v_div121
            v_add_ptr123 = (v_add_ptr120) &+ (Int32(truncatingIfNeeded: v_idx_neg122) &* 4)
            v_i_2 = 0
            block = 19
            continue
        case 19: // for.cond124
            let v_cmp125: Bool = v_i_2 < v_shr23
            if v_cmp125 {
                block = 20
                continue
            }
            v_i_3 = v_i_2
            block = 21
            continue
        case 20: // for.body127
            let v_arrayidx128: Int32 = (v_add_ptr115) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value254: Float = load(v_arrayidx128, Float.self)
            let v_sub129: Int32 = v_shr23 &- v_i_2
            let v_sub130: Int32 = v_sub129 &- 1
            let v_arrayidx131: Int32 = (v_call111) &+ (Int32(truncatingIfNeeded: v_sub130) &* 4)
            let v_value258: Float = load(v_arrayidx131, Float.self)
            let v_mul132: Float = v_value254 * v_value258
            let v_arrayidx133: Int32 = (v_add_ptr123) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value261: Float = load(v_arrayidx133, Float.self)
            let v_arrayidx134: Int32 = (v_call111) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value263: Float = load(v_arrayidx134, Float.self)
            let v_mul135: Float = v_value261 * v_value263
            let v_add136: Float = v_mul132 + v_mul135
            let v_arrayidx137: Int32 = (v_add_ptr115) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            store(v_arrayidx137, Float(v_add136))
            v_inc139 = v_i_2 &+ 1
            v_i_2 = v_inc139
            block = 19
            continue
        case 21: // for.cond141
            let v_div142: Int32 = v_shr27 / 2
            let v_div143: Int32 = v_shr23 / 2
            let v_add144: Int32 = v_div142 &+ v_div143
            let v_cmp145: Bool = v_i_3 < v_add144
            if v_cmp145 {
                block = 22
                continue
            }
            block = 26
            continue
        case 22: // for.body147
            let v_arrayidx148: Int32 = (v_add_ptr123) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value278: Float = load(v_arrayidx148, Float.self)
            let v_arrayidx149: Int32 = (v_add_ptr115) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            store(v_arrayidx149, Float(v_value278))
            v_inc151 = v_i_3 &+ 1
            v_i_3 = v_inc151
            block = 21
            continue
        case 23: // if.else153
            let v_window155: Int32 = (v_value7) &+ (4)
            let v_arrayidx156: Int32 = (v_window155)
            let v_value284: Int32 = load(v_arrayidx156, Int32.self)
            let v_sub157: Int32 = v_value284 &- v_value9
            v_call158 = watch__vorbis_window_get(v_sub157)
            let v_pcm160: Int32 = (v_v) &+ (8)
            let v_value288: Int32 = load(v_pcm160, Int32.self)
            let v_arrayidx161: Int32 = (v_value288) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value290: Int32 = load(v_arrayidx161, Int32.self)
            v_add_ptr162 = (v_value290) &+ (Int32(truncatingIfNeeded: v__shr27) &* 4)
            let v_pcm164: Int32 = (v_vb)
            let v_value293: Int32 = load(v_pcm164, Int32.self)
            let v_arrayidx165: Int32 = (v_value293) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            v_value295 = load(v_arrayidx165, Int32.self)
            v_i_4 = 0
            block = 24
            continue
        case 24: // for.cond166
            let v_cmp167: Bool = v_i_4 < v_shr23
            if v_cmp167 {
                block = 25
                continue
            }
            block = 26
            continue
        case 25: // for.body169
            let v_arrayidx170: Int32 = (v_add_ptr162) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value304: Float = load(v_arrayidx170, Float.self)
            let v_sub171: Int32 = v_shr23 &- v_i_4
            let v_sub172: Int32 = v_sub171 &- 1
            let v_arrayidx173: Int32 = (v_call158) &+ (Int32(truncatingIfNeeded: v_sub172) &* 4)
            let v_value308: Float = load(v_arrayidx173, Float.self)
            let v_mul174: Float = v_value304 * v_value308
            let v_arrayidx175: Int32 = (v_value295) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value311: Float = load(v_arrayidx175, Float.self)
            let v_arrayidx176: Int32 = (v_call158) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value313: Float = load(v_arrayidx176, Float.self)
            let v_mul177: Float = v_value311 * v_value313
            let v_add178: Float = v_mul174 + v_mul177
            let v_arrayidx179: Int32 = (v_add_ptr162) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx179, Float(v_add178))
            v_inc181 = v_i_4 &+ 1
            v_i_4 = v_inc181
            block = 24
            continue
        case 26: // if.end184
            let v_pcm186: Int32 = (v_v) &+ (8)
            let v_value320: Int32 = load(v_pcm186, Int32.self)
            let v_arrayidx187: Int32 = (v_value320) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value322: Int32 = load(v_arrayidx187, Int32.self)
            v_add_ptr188 = (v_value322) &+ (Int32(truncatingIfNeeded: v_shr27_) &* 4)
            let v_pcm190: Int32 = (v_vb)
            let v_value325: Int32 = load(v_pcm190, Int32.self)
            let v_arrayidx191: Int32 = (v_value325) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value327: Int32 = load(v_arrayidx191, Int32.self)
            v_add_ptr192 = (v_value327) &+ (Int32(truncatingIfNeeded: v_shr) &* 4)
            v_i_5 = 0
            block = 27
            continue
        case 27: // for.cond193
            let v_cmp194: Bool = v_i_5 < v_shr
            if v_cmp194 {
                block = 28
                continue
            }
            block = 29
            continue
        case 28: // for.body196
            let v_arrayidx197: Int32 = (v_add_ptr192) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value337: Float = load(v_arrayidx197, Float.self)
            let v_arrayidx198: Int32 = (v_add_ptr188) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            store(v_arrayidx198, Float(v_value337))
            v_inc200 = v_i_5 &+ 1
            v_i_5 = v_inc200
            block = 27
            continue
        case 29: // for.inc202
            v_inc203 = v_j_0 &+ 1
            v_j_0 = v_inc203
            block = 8
            continue
        case 30: // for.end204
            let v_centerW205: Int32 = (v_v) &+ (48)
            let v_value343: Int32 = load(v_centerW205, Int32.self)
            let v_tobool206: Bool = v_value343 != 0
            if v_tobool206 {
                block = 31
                continue
            }
            block = 32
            continue
        case 31: // if.then207
            let v_centerW208: Int32 = (v_v) &+ (48)
            store(v_centerW208, Int32(0))
            block = 33
            continue
        case 32: // if.else209
            let v_centerW210: Int32 = (v_v) &+ (48)
            store(v_centerW210, Int32(v_shr27))
            block = 33
            continue
        case 33: // if.end211
            let v_pcm_returned212: Int32 = (v_v) &+ (24)
            let v_value356: Int32 = load(v_pcm_returned212, Int32.self)
            let v_cmp213: Bool = v_value356 == -1
            if v_cmp213 {
                block = 34
                continue
            }
            block = 35
            continue
        case 34: // if.then215
            let v_pcm_returned216: Int32 = (v_v) &+ (24)
            store(v_pcm_returned216, Int32(v_shr27_))
            let v_pcm_current217: Int32 = (v_v) &+ (20)
            store(v_pcm_current217, Int32(v_shr27_))
            block = 36
            continue
        case 35: // if.else218
            let v_pcm_returned219: Int32 = (v_v) &+ (24)
            store(v_pcm_returned219, Int32(v__shr27))
            let v_blocksizes220: Int32 = (v_value5)
            let v_lW221: Int32 = (v_v) &+ (36)
            let v_value370: Int32 = load(v_lW221, Int32.self)
            let v_arrayidx222: Int32 = (v_blocksizes220) &+ (Int32(truncatingIfNeeded: v_value370) &* 4)
            let v_value372: Int32 = load(v_arrayidx222, Int32.self)
            let v_div223: Int32 = v_value372 / 4
            let v_blocksizes224: Int32 = (v_value5)
            let v_W225: Int32 = (v_v) &+ (40)
            let v_value376: Int32 = load(v_W225, Int32.self)
            let v_arrayidx226: Int32 = (v_blocksizes224) &+ (Int32(truncatingIfNeeded: v_value376) &* 4)
            let v_value378: Int32 = load(v_arrayidx226, Int32.self)
            let v_div227: Int32 = v_value378 / 4
            let v_add228: Int32 = v_div223 &+ v_div227
            let v_shr229: Int32 = v_add228 >> v_value9
            let v_add230: Int32 = v__shr27 &+ v_shr229
            let v_pcm_current231: Int32 = (v_v) &+ (20)
            store(v_pcm_current231, Int32(v_add230))
            block = 36
            continue
        case 36: // if.end233
            let v_sample_count234: Int32 = (v_value7) &+ (128)
            let v_value387: Int64 = load(v_sample_count234, Int64.self)
            let v_cmp235: Bool = v_value387 == -1
            if v_cmp235 {
                block = 37
                continue
            }
            block = 38
            continue
        case 37: // if.then237
            let v_sample_count238: Int32 = (v_value7) &+ (128)
            store(v_sample_count238, Int64(0))
            block = 39
            continue
        case 38: // if.else239
            let v_blocksizes240: Int32 = (v_value5)
            let v_lW241: Int32 = (v_v) &+ (36)
            let v_value398: Int32 = load(v_lW241, Int32.self)
            let v_arrayidx242: Int32 = (v_blocksizes240) &+ (Int32(truncatingIfNeeded: v_value398) &* 4)
            let v_value400: Int32 = load(v_arrayidx242, Int32.self)
            let v_div243: Int32 = v_value400 / 4
            let v_blocksizes244: Int32 = (v_value5)
            let v_W245: Int32 = (v_v) &+ (40)
            let v_value404: Int32 = load(v_W245, Int32.self)
            let v_arrayidx246: Int32 = (v_blocksizes244) &+ (Int32(truncatingIfNeeded: v_value404) &* 4)
            let v_value406: Int32 = load(v_arrayidx246, Int32.self)
            let v_div247: Int32 = v_value406 / 4
            let v_add248: Int32 = v_div243 &+ v_div247
            let v_conv249: Int64 = Int64(truncatingIfNeeded: v_add248)
            let v_sample_count250: Int32 = (v_value7) &+ (128)
            let v_value411: Int64 = load(v_sample_count250, Int64.self)
            let v_add251: Int64 = v_value411 &+ v_conv249
            store(v_sample_count250, Int64(v_add251))
            block = 39
            continue
        case 39: // if.end252
            let v_granulepos253: Int32 = (v_v) &+ (56)
            let v_value416: Int64 = load(v_granulepos253, Int64.self)
            let v_cmp254: Bool = v_value416 == -1
            if v_cmp254 {
                block = 40
                continue
            }
            block = 48
            continue
        case 40: // if.then256
            let v_granulepos257: Int32 = (v_vb) &+ (48)
            let v_value422: Int64 = load(v_granulepos257, Int64.self)
            let v_cmp258: Bool = v_value422 != -1
            if v_cmp258 {
                block = 41
                continue
            }
            block = 57
            continue
        case 41: // if.then260
            let v_granulepos261: Int32 = (v_vb) &+ (48)
            let v_value428: Int64 = load(v_granulepos261, Int64.self)
            let v_granulepos262: Int32 = (v_v) &+ (56)
            store(v_granulepos262, Int64(v_value428))
            let v_sample_count263: Int32 = (v_value7) &+ (128)
            let v_value432: Int64 = load(v_sample_count263, Int64.self)
            let v_granulepos264: Int32 = (v_v) &+ (56)
            let v_value434: Int64 = load(v_granulepos264, Int64.self)
            let v_cmp265: Bool = v_value432 > v_value434
            if v_cmp265 {
                block = 42
                continue
            }
            block = 57
            continue
        case 42: // if.then267
            let v_sample_count268: Int32 = (v_value7) &+ (128)
            let v_value439: Int64 = load(v_sample_count268, Int64.self)
            let v_granulepos269: Int32 = (v_vb) &+ (48)
            let v_value441: Int64 = load(v_granulepos269, Int64.self)
            let v_sub270: Int64 = v_value439 &- v_value441
            let v_conv271: Int32 = Int32(truncatingIfNeeded: v_sub270)
            let v_cmp272: Bool = v_conv271 < 0
            v_spec_select = v_cmp272 ? 0 : v_conv271
            let v_eofflag: Int32 = (v_vb) &+ (44)
            let v_value447: Int32 = load(v_eofflag, Int32.self)
            let v_tobool276: Bool = v_value447 != 0
            if v_tobool276 {
                block = 43
                continue
            }
            block = 46
            continue
        case 43: // if.then277
            let v_pcm_current278: Int32 = (v_v) &+ (20)
            let v_value453: Int32 = load(v_pcm_current278, Int32.self)
            let v_pcm_returned279: Int32 = (v_v) &+ (24)
            let v_value455: Int32 = load(v_pcm_returned279, Int32.self)
            let v_sub280: Int32 = v_value453 &- v_value455
            let v_shl: Int32 = v_sub280 << v_value9
            let v_cmp281: Bool = v_spec_select > v_shl
            if v_cmp281 {
                block = 44
                continue
            }
            v_extra_1 = v_spec_select
            block = 45
            continue
        case 44: // if.then283
            let v_pcm_current284: Int32 = (v_v) &+ (20)
            let v_value463: Int32 = load(v_pcm_current284, Int32.self)
            let v_pcm_returned285: Int32 = (v_v) &+ (24)
            let v_value465: Int32 = load(v_pcm_returned285, Int32.self)
            let v_sub286: Int32 = v_value463 &- v_value465
            v_shl287 = v_sub286 << v_value9
            v_extra_1 = v_shl287
            block = 45
            continue
        case 45: // if.end288
            let v_shr289: Int32 = v_extra_1 >> v_value9
            let v_pcm_current290: Int32 = (v_v) &+ (20)
            let v_value472: Int32 = load(v_pcm_current290, Int32.self)
            let v_sub291: Int32 = v_value472 &- v_shr289
            store(v_pcm_current290, Int32(v_sub291))
            block = 57
            continue
        case 46: // if.else292
            let v_shr293: Int32 = v_spec_select >> v_value9
            let v_pcm_returned294: Int32 = (v_v) &+ (24)
            let v_value478: Int32 = load(v_pcm_returned294, Int32.self)
            let v_add295: Int32 = v_value478 &+ v_shr293
            store(v_pcm_returned294, Int32(v_add295))
            let v_pcm_returned296: Int32 = (v_v) &+ (24)
            let v_value482: Int32 = load(v_pcm_returned296, Int32.self)
            let v_pcm_current297: Int32 = (v_v) &+ (20)
            let v_value484: Int32 = load(v_pcm_current297, Int32.self)
            let v_cmp298: Bool = v_value482 > v_value484
            if v_cmp298 {
                block = 47
                continue
            }
            block = 57
            continue
        case 47: // if.then300
            let v_pcm_current301: Int32 = (v_v) &+ (20)
            let v_value489: Int32 = load(v_pcm_current301, Int32.self)
            let v_pcm_returned302: Int32 = (v_v) &+ (24)
            store(v_pcm_returned302, Int32(v_value489))
            block = 57
            continue
        case 48: // if.else307
            let v_blocksizes308: Int32 = (v_value5)
            let v_lW309: Int32 = (v_v) &+ (36)
            let v_value495: Int32 = load(v_lW309, Int32.self)
            let v_arrayidx310: Int32 = (v_blocksizes308) &+ (Int32(truncatingIfNeeded: v_value495) &* 4)
            let v_value497: Int32 = load(v_arrayidx310, Int32.self)
            let v_div311: Int32 = v_value497 / 4
            let v_blocksizes312: Int32 = (v_value5)
            let v_W313: Int32 = (v_v) &+ (40)
            let v_value501: Int32 = load(v_W313, Int32.self)
            let v_arrayidx314: Int32 = (v_blocksizes312) &+ (Int32(truncatingIfNeeded: v_value501) &* 4)
            let v_value503: Int32 = load(v_arrayidx314, Int32.self)
            let v_div315: Int32 = v_value503 / 4
            let v_add316: Int32 = v_div311 &+ v_div315
            let v_conv317: Int64 = Int64(truncatingIfNeeded: v_add316)
            let v_granulepos318: Int32 = (v_v) &+ (56)
            let v_value508: Int64 = load(v_granulepos318, Int64.self)
            let v_add319: Int64 = v_value508 &+ v_conv317
            store(v_granulepos318, Int64(v_add319))
            let v_granulepos320: Int32 = (v_vb) &+ (48)
            let v_value512: Int64 = load(v_granulepos320, Int64.self)
            let v_cmp321: Bool = v_value512 != -1
            if v_cmp321 {
                block = 49
                continue
            }
            block = 57
            continue
        case 49: // land.lhs.true323
            let v_granulepos324: Int32 = (v_v) &+ (56)
            let v_value517: Int64 = load(v_granulepos324, Int64.self)
            let v_granulepos325: Int32 = (v_vb) &+ (48)
            let v_value519: Int64 = load(v_granulepos325, Int64.self)
            let v_cmp326: Bool = v_value517 != v_value519
            if v_cmp326 {
                block = 50
                continue
            }
            block = 57
            continue
        case 50: // if.then328
            let v_granulepos329: Int32 = (v_v) &+ (56)
            let v_value524: Int64 = load(v_granulepos329, Int64.self)
            let v_granulepos330: Int32 = (v_vb) &+ (48)
            let v_value526: Int64 = load(v_granulepos330, Int64.self)
            let v_cmp331: Bool = v_value524 > v_value526
            if v_cmp331 {
                block = 51
                continue
            }
            block = 56
            continue
        case 51: // if.then333
            let v_granulepos335: Int32 = (v_v) &+ (56)
            let v_value532: Int64 = load(v_granulepos335, Int64.self)
            let v_granulepos336: Int32 = (v_vb) &+ (48)
            let v_value534: Int64 = load(v_granulepos336, Int64.self)
            let v_sub337: Int64 = v_value532 &- v_value534
            v_conv338 = Int32(truncatingIfNeeded: v_sub337)
            let v_tobool339: Bool = v_conv338 != 0
            if v_tobool339 {
                block = 52
                continue
            }
            block = 56
            continue
        case 52: // if.then340
            let v_eofflag341: Int32 = (v_vb) &+ (44)
            let v_value541: Int32 = load(v_eofflag341, Int32.self)
            let v_tobool342: Bool = v_value541 != 0
            if v_tobool342 {
                block = 53
                continue
            }
            block = 56
            continue
        case 53: // if.then343
            let v_pcm_current344: Int32 = (v_v) &+ (20)
            let v_value546: Int32 = load(v_pcm_current344, Int32.self)
            let v_pcm_returned345: Int32 = (v_v) &+ (24)
            let v_value548: Int32 = load(v_pcm_returned345, Int32.self)
            let v_sub346: Int32 = v_value546 &- v_value548
            let v_shl347: Int32 = v_sub346 << v_value9
            let v_cmp348: Bool = v_conv338 > v_shl347
            if v_cmp348 {
                block = 54
                continue
            }
            v_extra334_0 = v_conv338
            block = 55
            continue
        case 54: // if.then350
            let v_pcm_current351: Int32 = (v_v) &+ (20)
            let v_value556: Int32 = load(v_pcm_current351, Int32.self)
            let v_pcm_returned352: Int32 = (v_v) &+ (24)
            let v_value558: Int32 = load(v_pcm_returned352, Int32.self)
            let v_sub353: Int32 = v_value556 &- v_value558
            v_shl354 = v_sub353 << v_value9
            v_extra334_0 = v_shl354
            block = 55
            continue
        case 55: // if.end355
            let v_cmp356: Bool = v_extra334_0 < 0
            let v_spec_select207: Int32 = v_cmp356 ? 0 : v_extra334_0
            let v_shr360: Int32 = v_spec_select207 >> v_value9
            let v_pcm_current361: Int32 = (v_v) &+ (20)
            let v_value567: Int32 = load(v_pcm_current361, Int32.self)
            let v_sub362: Int32 = v_value567 &- v_shr360
            store(v_pcm_current361, Int32(v_sub362))
            block = 56
            continue
        case 56: // if.end365
            let v_granulepos366: Int32 = (v_vb) &+ (48)
            let v_value572: Int64 = load(v_granulepos366, Int64.self)
            let v_granulepos367: Int32 = (v_v) &+ (56)
            store(v_granulepos367, Int64(v_value572))
            block = 57
            continue
        case 57: // if.end369
            let v_eofflag370: Int32 = (v_vb) &+ (44)
            let v_value577: Int32 = load(v_eofflag370, Int32.self)
            let v_tobool371: Bool = v_value577 != 0
            if v_tobool371 {
                block = 58
                continue
            }
            v_retval_0 = 0
            block = 59
            continue
        case 58: // if.then372
            let v_eofflag373: Int32 = (v_v) &+ (32)
            store(v_eofflag373, Int32(1))
            v_retval_0 = 0
            block = 59
            continue
        case 59: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_synthesis_init(_ v_v: Int32, _ v_vi: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    let v_call: Int32 = watch__vds_shared_init(v_v, v_vi, 0)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        watch_vorbis_dsp_clear(v_v)
        v_retval_0 = 1
    } else {
        _ = watch_vorbis_synthesis_restart(v_v)
        v_retval_0 = 0
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_synthesis_lapout(_ v_v: Int32, _ v_pcm: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_add_ptr78: Int32 = 0
    var v_dec: Int32 = 0
    var v_dec86: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i100_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc111: Int32 = 0
    var v_inc25: Int32 = 0
    var v_inc54: Int32 = 0
    var v_inc89: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr5: Int32 = 0
    var v_shr9: Int32 = 0
    var v_sub117: Int32 = 0
    var v_sub45: Int32 = 0
    var v_sub79: Int32 = 0
    var v_value102: Int32 = 0
    var v_value157: Int32 = 0
    var v_value3: Int32 = 0
    var v_value50: Int32 = 0
    let v_vi1: Int32 = (v_v) &+ (4)
    v_value3 = load(v_vi1, Int32.self)
    let v_codec_setup: Int32 = (v_value3) &+ (28)
    let v_value5: Int32 = load(v_codec_setup, Int32.self)
    let v_halfrate_flag: Int32 = (v_value5) &+ (3656)
    let v_value7: Int32 = load(v_halfrate_flag, Int32.self)
    let v_blocksizes: Int32 = (v_value5)
    let v_W: Int32 = (v_v) &+ (40)
    let v_value10: Int32 = load(v_W, Int32.self)
    let v_arrayidx: Int32 = (v_blocksizes) &+ (Int32(truncatingIfNeeded: v_value10) &* 4)
    let v_value12: Int32 = load(v_arrayidx, Int32.self)
    let v_add: Int32 = v_value7 &+ 1
    v_shr = v_value12 >> v_add
    let v_blocksizes2: Int32 = (v_value5)
    let v_arrayidx3: Int32 = (v_blocksizes2)
    let v_value17: Int32 = load(v_arrayidx3, Int32.self)
    let v_add4: Int32 = v_value7 &+ 1
    v_shr5 = v_value17 >> v_add4
    let v_blocksizes6: Int32 = (v_value5)
    let v_arrayidx7: Int32 = (v_blocksizes6) &+ (4)
    let v_value22: Int32 = load(v_arrayidx7, Int32.self)
    let v_add8: Int32 = v_value7 &+ 1
    v_shr9 = v_value22 >> v_add8
    let v_pcm_returned: Int32 = (v_v) &+ (24)
    let v_value26: Int32 = load(v_pcm_returned, Int32.self)
    let v_cmp: Bool = v_value26 < 0
    if v_cmp {
        v_retval_0 = 0
    } else {
        let v_centerW: Int32 = (v_v) &+ (48)
        let v_value33: Int32 = load(v_centerW, Int32.self)
        let v_cmp10: Bool = v_value33 == v_shr9
        if v_cmp10 {
            v_j_0 = 0
            loop2: while true {
                let v_channels: Int32 = (v_value3) &+ (4)
                let v_value42: Int32 = load(v_channels, Int32.self)
                let v_cmp12: Bool = v_j_0 < v_value42
                if v_cmp12 {
                    let v_pcm13: Int32 = (v_v) &+ (8)
                    let v_value48: Int32 = load(v_pcm13, Int32.self)
                    let v_arrayidx14: Int32 = (v_value48) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    v_value50 = load(v_arrayidx14, Int32.self)
                    v_i_0 = 0
                    loop4: while true {
                        let v_cmp16: Bool = v_i_0 < v_shr9
                        if v_cmp16 {
                            let v_arrayidx18: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                            let v_value59: Float = load(v_arrayidx18, Float.self)
                            let v_add19: Int32 = v_i_0 &+ v_shr9
                            let v_arrayidx20: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_add19) &* 4)
                            let v_value62: Float = load(v_arrayidx20, Float.self)
                            let v_arrayidx21: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                            store(v_arrayidx21, Float(v_value62))
                            let v_add22: Int32 = v_i_0 &+ v_shr9
                            let v_arrayidx23: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_add22) &* 4)
                            store(v_arrayidx23, Float(v_value59))
                            v_inc = v_i_0 &+ 1
                            v_i_0 = v_inc
                            continue loop4
                        } else {
                            break loop4
                        }
                    }
                    v_inc25 = v_j_0 &+ 1
                    v_j_0 = v_inc25
                    continue loop2
                } else {
                    break loop2
                }
            }
            let v_pcm_current: Int32 = (v_v) &+ (20)
            let v_value71: Int32 = load(v_pcm_current, Int32.self)
            let v_sub: Int32 = v_value71 &- v_shr9
            store(v_pcm_current, Int32(v_sub))
            let v_pcm_returned27: Int32 = (v_v) &+ (24)
            let v_value75: Int32 = load(v_pcm_returned27, Int32.self)
            let v_sub28: Int32 = v_value75 &- v_shr9
            store(v_pcm_returned27, Int32(v_sub28))
            let v_centerW29: Int32 = (v_v) &+ (48)
            store(v_centerW29, Int32(0))
        } else {
        }
        let v_lW: Int32 = (v_v) &+ (36)
        let v_value82: Int32 = load(v_lW, Int32.self)
        let v_W31: Int32 = (v_v) &+ (40)
        let v_value84: Int32 = load(v_W31, Int32.self)
        let v_xor: Int32 = v_value82 ^ v_value84
        let v_cmp32: Bool = v_xor == 1
        if v_cmp32 {
            v_j_1 = 0
            loop9: while true {
                let v_channels35: Int32 = (v_value3) &+ (4)
                let v_value94: Int32 = load(v_channels35, Int32.self)
                let v_cmp36: Bool = v_j_1 < v_value94
                if v_cmp36 {
                    let v_pcm38: Int32 = (v_v) &+ (8)
                    let v_value100: Int32 = load(v_pcm38, Int32.self)
                    let v_arrayidx39: Int32 = (v_value100) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                    v_value102 = load(v_arrayidx39, Int32.self)
                    let v_pcm40: Int32 = (v_v) &+ (8)
                    let v_value104: Int32 = load(v_pcm40, Int32.self)
                    let v_arrayidx41: Int32 = (v_value104) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                    let v_value106: Int32 = load(v_arrayidx41, Int32.self)
                    let v_sub42: Int32 = v_shr9 &- v_shr5
                    let v_div: Int32 = v_sub42 / 2
                    v_add_ptr = (v_value106) &+ (Int32(truncatingIfNeeded: v_div) &* 4)
                    let v_add43: Int32 = v_shr9 &+ v_shr5
                    let v_div44: Int32 = v_add43 / 2
                    v_sub45 = v_div44 &- 1
                    v_i_1 = v_sub45
                    loop11: while true {
                        let v_cmp47: Bool = v_i_1 >= 0
                        if v_cmp47 {
                            let v_arrayidx49: Int32 = (v_value102) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                            let v_value121: Float = load(v_arrayidx49, Float.self)
                            let v_arrayidx50: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                            store(v_arrayidx50, Float(v_value121))
                            v_dec = v_i_1 &+ -1
                            v_i_1 = v_dec
                            continue loop11
                        } else {
                            break loop11
                        }
                    }
                    v_inc54 = v_j_1 &+ 1
                    v_j_1 = v_inc54
                    continue loop9
                } else {
                    break loop9
                }
            }
            let v_sub56: Int32 = v_shr9 &- v_shr5
            let v_div57: Int32 = v_sub56 / 2
            let v_pcm_returned58: Int32 = (v_v) &+ (24)
            let v_value129: Int32 = load(v_pcm_returned58, Int32.self)
            let v_add59: Int32 = v_value129 &+ v_div57
            store(v_pcm_returned58, Int32(v_add59))
            let v_sub60: Int32 = v_shr9 &- v_shr5
            let v_div61: Int32 = v_sub60 / 2
            let v_pcm_current62: Int32 = (v_v) &+ (20)
            let v_value135: Int32 = load(v_pcm_current62, Int32.self)
            let v_add63: Int32 = v_value135 &+ v_div61
            store(v_pcm_current62, Int32(v_add63))
        } else {
            let v_lW64: Int32 = (v_v) &+ (36)
            let v_value141: Int32 = load(v_lW64, Int32.self)
            let v_cmp65: Bool = v_value141 == 0
            if v_cmp65 {
                v_j_2 = 0
                loop16: while true {
                    let v_channels68: Int32 = (v_value3) &+ (4)
                    let v_value149: Int32 = load(v_channels68, Int32.self)
                    let v_cmp69: Bool = v_j_2 < v_value149
                    if v_cmp69 {
                        let v_pcm72: Int32 = (v_v) &+ (8)
                        let v_value155: Int32 = load(v_pcm72, Int32.self)
                        let v_arrayidx73: Int32 = (v_value155) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
                        v_value157 = load(v_arrayidx73, Int32.self)
                        let v_pcm75: Int32 = (v_v) &+ (8)
                        let v_value159: Int32 = load(v_pcm75, Int32.self)
                        let v_arrayidx76: Int32 = (v_value159) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
                        let v_value161: Int32 = load(v_arrayidx76, Int32.self)
                        let v_add_ptr77: Int32 = (v_value161) &+ (Int32(truncatingIfNeeded: v_shr9) &* 4)
                        let v_idx_neg: Int32 = 0 &- v_shr5
                        v_add_ptr78 = (v_add_ptr77) &+ (Int32(truncatingIfNeeded: v_idx_neg) &* 4)
                        v_sub79 = v_shr5 &- 1
                        v_i_2 = v_sub79
                        loop18: while true {
                            let v_cmp81: Bool = v_i_2 >= 0
                            if v_cmp81 {
                                let v_arrayidx83: Int32 = (v_value157) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                                let v_value174: Float = load(v_arrayidx83, Float.self)
                                let v_arrayidx84: Int32 = (v_add_ptr78) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
                                store(v_arrayidx84, Float(v_value174))
                                v_dec86 = v_i_2 &+ -1
                                v_i_2 = v_dec86
                                continue loop18
                            } else {
                                break loop18
                            }
                        }
                        v_inc89 = v_j_2 &+ 1
                        v_j_2 = v_inc89
                        continue loop16
                    } else {
                        break loop16
                    }
                }
                let v_sub91: Int32 = v_shr9 &- v_shr5
                let v_pcm_returned92: Int32 = (v_v) &+ (24)
                let v_value181: Int32 = load(v_pcm_returned92, Int32.self)
                let v_add93: Int32 = v_value181 &+ v_sub91
                store(v_pcm_returned92, Int32(v_add93))
                let v_sub94: Int32 = v_shr9 &- v_shr5
                let v_pcm_current95: Int32 = (v_v) &+ (20)
                let v_value186: Int32 = load(v_pcm_current95, Int32.self)
                let v_add96: Int32 = v_value186 &+ v_sub94
                store(v_pcm_current95, Int32(v_add96))
            } else {
            }
        }
        let v_tobool: Bool = v_pcm != 0
        if v_tobool {
            v_i100_0 = 0
            loop23: while true {
                let v_channels102: Int32 = (v_value3) &+ (4)
                let v_value198: Int32 = load(v_channels102, Int32.self)
                let v_cmp103: Bool = v_i100_0 < v_value198
                if v_cmp103 {
                    let v_pcm105: Int32 = (v_v) &+ (8)
                    let v_value203: Int32 = load(v_pcm105, Int32.self)
                    let v_arrayidx106: Int32 = (v_value203) &+ (Int32(truncatingIfNeeded: v_i100_0) &* 4)
                    let v_value205: Int32 = load(v_arrayidx106, Int32.self)
                    let v_pcm_returned107: Int32 = (v_v) &+ (24)
                    let v_value207: Int32 = load(v_pcm_returned107, Int32.self)
                    let v_add_ptr108: Int32 = (v_value205) &+ (Int32(truncatingIfNeeded: v_value207) &* 4)
                    let v_pcmret: Int32 = (v_v) &+ (12)
                    let v_value210: Int32 = load(v_pcmret, Int32.self)
                    let v_arrayidx109: Int32 = (v_value210) &+ (Int32(truncatingIfNeeded: v_i100_0) &* 4)
                    store(v_arrayidx109, Int32(v_add_ptr108))
                    v_inc111 = v_i100_0 &+ 1
                    v_i100_0 = v_inc111
                    continue loop23
                } else {
                    break loop23
                }
            }
            let v_pcmret113: Int32 = (v_v) &+ (12)
            let v_value215: Int32 = load(v_pcmret113, Int32.self)
            store(v_pcm, Int32(v_value215))
        } else {
        }
        let v_add115: Int32 = v_shr9 &+ v_shr
        let v_pcm_returned116: Int32 = (v_v) &+ (24)
        let v_value220: Int32 = load(v_pcm_returned116, Int32.self)
        v_sub117 = v_add115 &- v_value220
        v_retval_0 = v_sub117
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_synthesis_pcmout(_ v_v: Int32, _ v_pcm: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_sub: Int32 = 0
    var v_value3: Int32 = 0
    let v_vi1: Int32 = (v_v) &+ (4)
    v_value3 = load(v_vi1, Int32.self)
    let v_pcm_returned: Int32 = (v_v) &+ (24)
    let v_value5: Int32 = load(v_pcm_returned, Int32.self)
    let v_cmp: Bool = v_value5 > -1
    if v_cmp {
        let v_pcm_returned2: Int32 = (v_v) &+ (24)
        let v_value12: Int32 = load(v_pcm_returned2, Int32.self)
        let v_pcm_current: Int32 = (v_v) &+ (20)
        let v_value14: Int32 = load(v_pcm_current, Int32.self)
        let v_cmp3: Bool = v_value12 < v_value14
        if v_cmp3 {
            let v_tobool: Bool = v_pcm != 0
            if v_tobool {
                v_i_0 = 0
                loop3: while true {
                    let v_channels: Int32 = (v_value3) &+ (4)
                    let v_value26: Int32 = load(v_channels, Int32.self)
                    let v_cmp5: Bool = v_i_0 < v_value26
                    if v_cmp5 {
                        let v_pcm6: Int32 = (v_v) &+ (8)
                        let v_value31: Int32 = load(v_pcm6, Int32.self)
                        let v_arrayidx: Int32 = (v_value31) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                        let v_value33: Int32 = load(v_arrayidx, Int32.self)
                        let v_pcm_returned7: Int32 = (v_v) &+ (24)
                        let v_value35: Int32 = load(v_pcm_returned7, Int32.self)
                        let v_add_ptr: Int32 = (v_value33) &+ (Int32(truncatingIfNeeded: v_value35) &* 4)
                        let v_pcmret: Int32 = (v_v) &+ (12)
                        let v_value38: Int32 = load(v_pcmret, Int32.self)
                        let v_arrayidx8: Int32 = (v_value38) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                        store(v_arrayidx8, Int32(v_add_ptr))
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop3
                    } else {
                        break loop3
                    }
                }
                let v_pcmret9: Int32 = (v_v) &+ (12)
                let v_value43: Int32 = load(v_pcmret9, Int32.self)
                store(v_pcm, Int32(v_value43))
            } else {
            }
            let v_pcm_current10: Int32 = (v_v) &+ (20)
            let v_value47: Int32 = load(v_pcm_current10, Int32.self)
            let v_pcm_returned11: Int32 = (v_v) &+ (24)
            let v_value49: Int32 = load(v_pcm_returned11, Int32.self)
            v_sub = v_value47 &- v_value49
            v_retval_0 = v_sub
        } else {
            v_retval_0 = 0
        }
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_synthesis_read(_ v_v: Int32, _ v_n: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_tobool: Bool = v_n != 0
            if v_tobool {
                block = 1
                continue
            }
            block = 2
            continue
        case 1: // land.lhs.true
            let v_pcm_returned: Int32 = (v_v) &+ (24)
            let v_value8: Int32 = load(v_pcm_returned, Int32.self)
            let v_add: Int32 = v_value8 &+ v_n
            let v_pcm_current: Int32 = (v_v) &+ (20)
            let v_value11: Int32 = load(v_pcm_current, Int32.self)
            let v_cmp: Bool = v_add > v_value11
            if v_cmp {
                v_retval_0 = -131
                block = 3
                continue
            }
            block = 2
            continue
        case 2: // if.end
            let v_pcm_returned1: Int32 = (v_v) &+ (24)
            let v_value16: Int32 = load(v_pcm_returned1, Int32.self)
            let v_add2: Int32 = v_value16 &+ v_n
            store(v_pcm_returned1, Int32(v_add2))
            v_retval_0 = 0
            block = 3
            continue
        case 3: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_synthesis_restart(_ v_v: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var v_value13: Int32 = 0
    var v_value2: Int32 = 0
    let v_vi1: Int32 = (v_v) &+ (4)
    v_value2 = load(v_vi1, Int32.self)
    let v_backend_state: Int32 = (v_v) &+ (104)
    let v_value4: Int32 = load(v_backend_state, Int32.self)
    let v_tobool: Bool = v_value4 != 0
    let v_tobool2: Bool = v_value2 != 0
    let v_or_cond: Bool = v_tobool ? v_tobool2 : false
    if v_or_cond {
        let v_codec_setup: Int32 = (v_value2) &+ (28)
        v_value13 = load(v_codec_setup, Int32.self)
        let v_tobool5: Bool = v_value13 != 0
        if v_tobool5 {
            let v_halfrate_flag: Int32 = (v_value13) &+ (3656)
            let v_value18: Int32 = load(v_halfrate_flag, Int32.self)
            let v_blocksizes: Int32 = (v_value13)
            let v_arrayidx: Int32 = (v_blocksizes) &+ (4)
            let v_value21: Int32 = load(v_arrayidx, Int32.self)
            let v_add: Int32 = v_value18 &+ 1
            let v_shr: Int32 = v_value21 >> v_add
            let v_centerW: Int32 = (v_v) &+ (48)
            store(v_centerW, Int32(v_shr))
            let v_centerW8: Int32 = (v_v) &+ (48)
            let v_value27: Int32 = load(v_centerW8, Int32.self)
            let v_shr9: Int32 = v_value27 >> v_value18
            let v_pcm_current: Int32 = (v_v) &+ (20)
            store(v_pcm_current, Int32(v_shr9))
            let v_pcm_returned: Int32 = (v_v) &+ (24)
            store(v_pcm_returned, Int32(-1))
            let v_granulepos: Int32 = (v_v) &+ (56)
            store(v_granulepos, Int64(-1))
            let v_sequence: Int32 = (v_v) &+ (64)
            store(v_sequence, Int64(-1))
            let v_eofflag: Int32 = (v_v) &+ (32)
            store(v_eofflag, Int32(0))
            let v_backend_state10: Int32 = (v_v) &+ (104)
            let v_value40: Int32 = load(v_backend_state10, Int32.self)
            let v_sample_count: Int32 = (v_value40) &+ (128)
            store(v_sample_count, Int64(-1))
            v_retval_0 = 0
        } else {
            v_retval_0 = -1
        }
    } else {
        v_retval_0 = -1
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_window(_ v_v: Int32, _ v_W: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    let v_vi1: Int32 = (v_v) &+ (4)
    let v_value3: Int32 = load(v_vi1, Int32.self)
    let v_codec_setup: Int32 = (v_value3) &+ (28)
    let v_value5: Int32 = load(v_codec_setup, Int32.self)
    let v_halfrate_flag: Int32 = (v_value5) &+ (3656)
    v_value7 = load(v_halfrate_flag, Int32.self)
    let v_backend_state: Int32 = (v_v) &+ (104)
    v_value9 = load(v_backend_state, Int32.self)
    let v_window: Int32 = (v_value9) &+ (4)
    let v_arrayidx: Int32 = (v_window) &+ (Int32(truncatingIfNeeded: v_W) &* 4)
    let v_value12: Int32 = load(v_arrayidx, Int32.self)
    let v_sub: Int32 = v_value12 &- 1
    let v_cmp: Bool = v_sub < 0
    if v_cmp {
        v_retval_0 = 0
    } else {
        let v_window2: Int32 = (v_value9) &+ (4)
        let v_arrayidx3: Int32 = (v_window2) &+ (Int32(truncatingIfNeeded: v_W) &* 4)
        let v_value21: Int32 = load(v_arrayidx3, Int32.self)
        let v_sub4: Int32 = v_value21 &- v_value7
        v_call = watch__vorbis_window_get(v_sub4)
        v_retval_0 = v_call
    }
    return v_retval_0
}

#endif
