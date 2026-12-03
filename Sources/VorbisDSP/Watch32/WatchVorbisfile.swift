// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__add_serialno(_ v_og: Int32, _ v_serialno_list: Int32, _ v_n: Int32) -> Void {
    var v_call: Int32 = 0
    v_call = watch_ogg_page_serialno(v_og)
    let v_value5: Int32 = load(v_n, Int32.self)
    let v_inc: Int32 = v_value5 &+ 1
    store(v_n, Int32(v_inc))
    let v_value8: Int32 = load(v_serialno_list, Int32.self)
    let v_tobool: Bool = v_value8 != 0
    if v_tobool {
        let v_value14: Int32 = load(v_serialno_list, Int32.self)
        let v_value15: Int32 = load(v_n, Int32.self)
        let v_mul: Int32 = 4 &* v_value15
        let v_call1: Int32 = watch_realloc(v_value14, v_mul)
        store(v_serialno_list, Int32(v_call1))
    } else {
        let v_call2: Int32 = watch_malloc(4)
        store(v_serialno_list, Int32(v_call2))
    }
    let v_value26: Int32 = load(v_serialno_list, Int32.self)
    let v_value27: Int32 = load(v_n, Int32.self)
    let v_sub: Int32 = v_value27 &- 1
    let v_arrayidx: Int32 = (v_value26) &+ (Int32(truncatingIfNeeded: v_sub) &* 4)
    store(v_arrayidx, Int32(v_call))
    return
}

func watch__bisect_forward_serialno(_ v_vf: Int32, _ v_begin: Int64, _ v_searched: Int64, _ v_end: Int64, _ v_endgran: Int64, _ v_endserial: Int32, _ v_currentno_list: Int32, _ v_currentnos: Int32, _ v_m: Int32) -> Int32 {
    var v_bisect_0: Int64 = 0
    var v_call101: Int64 = 0
    var v_call2: Int64 = 0
    var v_call63: Int64 = 0
    var v_call84: Int64 = 0
    var v_conv: Int64 = 0
    var v_conv105: Int64 = 0
    var v_conv108: Int32 = 0
    var v_conv61: Int32 = 0
    var v_conv87: Int64 = 0
    var v_conv90: Int32 = 0
    var v_conv93: Int64 = 0
    var v_conv96: Int32 = 0
    var v_div: Int64 = 0
    var v_endgran_addr: Int32 = 0
    var v_endsearched_0: Int64 = 0
    var v_endsearched_1: Int64 = 0
    var v_endserial_addr: Int32 = 0
    var v_next_0: Int64 = 0
    var v_next_2: Int64 = 0
    var v_next_serialno_list: Int32 = 0
    var v_next_serialnos: Int32 = 0
    var v_og: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_searched_addr_0: Int64 = 0
    var v_searched_addr_1: Int64 = 0
    var v_searched_addr_2: Int64 = 0
    var v_searched_addr_3: Int64 = 0
    var v_searchgran: Int32 = 0
    var v_spec_select: Int64 = 0
    var v_testserial: Int32 = 0
    var v_value194: Int64 = 0
    var v_value225: Int32 = 0
    var v_value227: Int64 = 0
    var v_value23: Int32 = 0
    var v_vc48: Int32 = 0
    var v_vi47: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_endgran_addr = Int32(truncatingIfNeeded: stack.allocate(8 * Int(1)))
            v_endserial_addr = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_searchgran = Int32(truncatingIfNeeded: stack.allocate(8 * Int(1)))
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_next_serialno_list = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_next_serialnos = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_vi47 = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            v_vc48 = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_testserial = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            store(v_endgran_addr, Int64(v_endgran))
            store(v_endserial_addr, Int32(v_endserial))
            store(v_searchgran, Int64(-1))
            let v_os: Int32 = (v_vf) &+ (120)
            let v_serialno1: Int32 = (v_os) &+ (336)
            v_value23 = load(v_serialno1, Int32.self)
            let v_value24: Int32 = load(v_endserial_addr, Int32.self)
            let v_call: Int32 = watch__lookup_serialno(v_value24, v_currentno_list, v_currentnos)
            let v_tobool: Bool = v_call != 0
            if v_tobool {
                v_searched_addr_0 = v_end
                block = 1
                continue
            }
            block = 10
            continue
        case 1: // while.cond
            let v_value35: Int32 = load(v_endserial_addr, Int32.self)
            let v_cmp: Bool = v_value35 != v_value23
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // while.body
            store(v_endserial_addr, Int32(v_value23))
            v_call2 = watch__get_prev_page_serial(v_vf, v_searched_addr_0, v_currentno_list, v_currentnos, v_endserial_addr, v_endgran_addr)
            v_searched_addr_0 = v_call2
            block = 1
            continue
        case 3: // while.end
            let v_add: Int32 = v_m &+ 1
            let v_links: Int32 = (v_vf) &+ (52)
            store(v_links, Int32(v_add))
            let v_offsets: Int32 = (v_vf) &+ (56)
            let v_value46: Int32 = load(v_offsets, Int32.self)
            let v_tobool3: Bool = v_value46 != 0
            if v_tobool3 {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // if.then4
            let v_offsets5: Int32 = (v_vf) &+ (56)
            let v_value52: Int32 = load(v_offsets5, Int32.self)
            watch_free(v_value52)
            block = 5
            continue
        case 5: // if.end
            let v_serialnos: Int32 = (v_vf) &+ (64)
            let v_value57: Int32 = load(v_serialnos, Int32.self)
            let v_tobool6: Bool = v_value57 != 0
            if v_tobool6 {
                block = 6
                continue
            }
            block = 7
            continue
        case 6: // if.then7
            let v_serialnos8: Int32 = (v_vf) &+ (64)
            let v_value63: Int32 = load(v_serialnos8, Int32.self)
            watch_free(v_value63)
            block = 7
            continue
        case 7: // if.end9
            let v_dataoffsets: Int32 = (v_vf) &+ (60)
            let v_value67: Int32 = load(v_dataoffsets, Int32.self)
            let v_tobool10: Bool = v_value67 != 0
            if v_tobool10 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // if.then11
            let v_dataoffsets12: Int32 = (v_vf) &+ (60)
            let v_value73: Int32 = load(v_dataoffsets12, Int32.self)
            watch_free(v_value73)
            block = 9
            continue
        case 9: // if.end13
            let v_links14: Int32 = (v_vf) &+ (52)
            let v_value77: Int32 = load(v_links14, Int32.self)
            let v_add15: Int32 = v_value77 &+ 1
            let v_mul: Int32 = v_add15 &* 8
            let v_call16: Int32 = watch_malloc(v_mul)
            let v_offsets17: Int32 = (v_vf) &+ (56)
            store(v_offsets17, Int32(v_call16))
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value85: Int32 = load(v_vi, Int32.self)
            let v_links18: Int32 = (v_vf) &+ (52)
            let v_value87: Int32 = load(v_links18, Int32.self)
            let v_mul19: Int32 = v_value87 &* 32
            let v_call20: Int32 = watch_realloc(v_value85, v_mul19)
            let v_vi21: Int32 = (v_vf) &+ (72)
            store(v_vi21, Int32(v_call20))
            let v_vc: Int32 = (v_vf) &+ (76)
            let v_value94: Int32 = load(v_vc, Int32.self)
            let v_links22: Int32 = (v_vf) &+ (52)
            let v_value96: Int32 = load(v_links22, Int32.self)
            let v_mul23: Int32 = v_value96 &* 16
            let v_call24: Int32 = watch_realloc(v_value94, v_mul23)
            let v_vc25: Int32 = (v_vf) &+ (76)
            store(v_vc25, Int32(v_call24))
            let v_links26: Int32 = (v_vf) &+ (52)
            let v_value102: Int32 = load(v_links26, Int32.self)
            let v_mul27: Int32 = v_value102 &* 4
            let v_call28: Int32 = watch_malloc(v_mul27)
            let v_serialnos29: Int32 = (v_vf) &+ (64)
            store(v_serialnos29, Int32(v_call28))
            let v_links30: Int32 = (v_vf) &+ (52)
            let v_value108: Int32 = load(v_links30, Int32.self)
            let v_mul31: Int32 = v_value108 &* 8
            let v_call32: Int32 = watch_malloc(v_mul31)
            let v_dataoffsets33: Int32 = (v_vf) &+ (60)
            store(v_dataoffsets33, Int32(v_call32))
            let v_links34: Int32 = (v_vf) &+ (52)
            let v_value114: Int32 = load(v_links34, Int32.self)
            let v_mul35: Int32 = v_value114 &* 2
            let v_mul36: Int32 = v_mul35 &* 8
            let v_call37: Int32 = watch_malloc(v_mul36)
            let v_pcmlengths: Int32 = (v_vf) &+ (68)
            store(v_pcmlengths, Int32(v_call37))
            let v_offsets38: Int32 = (v_vf) &+ (56)
            let v_value121: Int32 = load(v_offsets38, Int32.self)
            let v_add39: Int32 = v_m &+ 1
            let v_arrayidx: Int32 = (v_value121) &+ (Int32(truncatingIfNeeded: v_add39) &* 8)
            store(v_arrayidx, Int64(v_end))
            let v_offsets40: Int32 = (v_vf) &+ (56)
            let v_value126: Int32 = load(v_offsets40, Int32.self)
            let v_arrayidx41: Int32 = (v_value126) &+ (Int32(truncatingIfNeeded: v_m) &* 8)
            store(v_arrayidx41, Int64(v_begin))
            let v_value129: Int64 = load(v_endgran_addr, Int64.self)
            let v_cmp42: Bool = v_value129 < 0
            let v_value131: Int64 = load(v_endgran_addr, Int64.self)
            let v_cond: Int64 = v_cmp42 ? 0 : v_value131
            let v_pcmlengths43: Int32 = (v_vf) &+ (68)
            let v_value134: Int32 = load(v_pcmlengths43, Int32.self)
            let v_mul44: Int32 = v_m &* 2
            let v_add45: Int32 = v_mul44 &+ 1
            let v_arrayidx46: Int32 = (v_value134) &+ (Int32(truncatingIfNeeded: v_add45) &* 8)
            store(v_arrayidx46, Int64(v_cond))
            v_retval_0 = 0
            block = 34
            continue
        case 10: // if.else
            store(v_next_serialno_list, Int32(0))
            store(v_next_serialnos, Int32(0))
            let v_add49: Int32 = v_value23 &+ 1
            store(v_testserial, Int32(v_add49))
            (v_searched_addr_1, v_endsearched_0, v_next_0) = (v_searched, v_end, v_end)
            block = 11
            continue
        case 11: // while.cond50
            let v_cmp51: Bool = v_searched_addr_1 < v_endsearched_0
            if v_cmp51 {
                block = 12
                continue
            }
            v_searched_addr_3 = v_next_0
            block = 22
            continue
        case 12: // while.body52
            let v_sub: Int64 = v_endsearched_0 &- v_searched_addr_1
            let v_cmp53: Bool = v_sub < 65536
            if v_cmp53 {
                v_bisect_0 = v_searched_addr_1
                block = 14
                continue
            }
            block = 13
            continue
        case 13: // if.else55
            let v_add56: Int64 = v_searched_addr_1 &+ v_endsearched_0
            v_div = v_add56 / 2
            v_bisect_0 = v_div
            block = 14
            continue
        case 14: // if.end57
            let v_call58: Int32 = watch__seek_helper(v_vf, v_bisect_0)
            v_conv = Int64(truncatingIfNeeded: v_call58)
            let v_tobool59: Bool = v_conv != 0
            if v_tobool59 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then60
            v_conv61 = Int32(truncatingIfNeeded: v_conv)
            v_retval_0 = v_conv61
            block = 34
            continue
        case 16: // if.end62
            v_call63 = watch__get_next_page(v_vf, v_og, -1)
            let v_cmp64: Bool = v_call63 == -128
            if v_cmp64 {
                v_retval_0 = -128
                block = 34
                continue
            }
            block = 17
            continue
        case 17: // if.end67
            let v_cmp68: Bool = v_call63 < 0
            if v_cmp68 {
                block = 19
                continue
            }
            block = 18
            continue
        case 18: // lor.lhs.false
            let v_call70: Int32 = watch__lookup_page_serialno(v_og, v_currentno_list, v_currentnos)
            let v_tobool71: Bool = v_call70 != 0
            if v_tobool71 {
                block = 20
                continue
            }
            block = 19
            continue
        case 19: // if.then72
            let v_cmp73: Bool = v_call63 >= 0
            v_spec_select = v_cmp73 ? v_call63 : v_next_0
            (v_searched_addr_2, v_endsearched_1, v_next_2) = (v_searched_addr_1, v_bisect_0, v_spec_select)
            block = 21
            continue
        case 20: // if.else77
            let v_offset: Int32 = (v_vf) &+ (8)
            v_value194 = load(v_offset, Int64.self)
            (v_searched_addr_2, v_endsearched_1, v_next_2) = (v_value194, v_endsearched_0, v_next_0)
            block = 21
            continue
        case 21: // if.end78
            (v_searched_addr_1, v_endsearched_0, v_next_0) = (v_searched_addr_2, v_endsearched_1, v_next_2)
            block = 11
            continue
        case 22: // while.cond80
            let v_value200: Int32 = load(v_testserial, Int32.self)
            let v_cmp81: Bool = v_value200 != v_value23
            if v_cmp81 {
                block = 23
                continue
            }
            block = 24
            continue
        case 23: // while.body83
            store(v_testserial, Int32(v_value23))
            v_call84 = watch__get_prev_page_serial(v_vf, v_searched_addr_3, v_currentno_list, v_currentnos, v_testserial, v_searchgran)
            v_searched_addr_3 = v_call84
            block = 22
            continue
        case 24: // while.end85
            let v_call86: Int32 = watch__seek_helper(v_vf, v_next_0)
            v_conv87 = Int64(truncatingIfNeeded: v_call86)
            let v_tobool88: Bool = v_conv87 != 0
            if v_tobool88 {
                block = 25
                continue
            }
            block = 26
            continue
        case 25: // if.then89
            v_conv90 = Int32(truncatingIfNeeded: v_conv87)
            v_retval_0 = v_conv90
            block = 34
            continue
        case 26: // if.end91
            let v_call92: Int32 = watch__fetch_headers(v_vf, v_vi47, v_vc48, v_next_serialno_list, v_next_serialnos, 0)
            v_conv93 = Int64(truncatingIfNeeded: v_call92)
            let v_tobool94: Bool = v_conv93 != 0
            if v_tobool94 {
                block = 27
                continue
            }
            block = 28
            continue
        case 27: // if.then95
            v_conv96 = Int32(truncatingIfNeeded: v_conv93)
            v_retval_0 = v_conv96
            block = 34
            continue
        case 28: // if.end97
            let v_os98: Int32 = (v_vf) &+ (120)
            let v_serialno99: Int32 = (v_os98) &+ (336)
            v_value225 = load(v_serialno99, Int32.self)
            let v_offset100: Int32 = (v_vf) &+ (8)
            v_value227 = load(v_offset100, Int64.self)
            v_call101 = watch__initial_pcmoffset(v_vf, v_vi47)
            let v_offset102: Int32 = (v_vf) &+ (8)
            let v_value231: Int64 = load(v_offset102, Int64.self)
            let v_value232: Int64 = load(v_endgran_addr, Int64.self)
            let v_value233: Int32 = load(v_endserial_addr, Int32.self)
            let v_value234: Int32 = load(v_next_serialno_list, Int32.self)
            let v_value235: Int32 = load(v_next_serialnos, Int32.self)
            let v_add103: Int32 = v_m &+ 1
            let v_call104: Int32 = watch__bisect_forward_serialno(v_vf, v_next_0, v_value231, v_end, v_value232, v_value233, v_value234, v_value235, v_add103)
            v_conv105 = Int64(truncatingIfNeeded: v_call104)
            let v_tobool106: Bool = v_conv105 != 0
            if v_tobool106 {
                block = 29
                continue
            }
            block = 30
            continue
        case 29: // if.then107
            v_conv108 = Int32(truncatingIfNeeded: v_conv105)
            v_retval_0 = v_conv108
            block = 34
            continue
        case 30: // if.end109
            let v_value246: Int32 = load(v_next_serialno_list, Int32.self)
            let v_tobool110: Bool = v_value246 != 0
            if v_tobool110 {
                block = 31
                continue
            }
            block = 32
            continue
        case 31: // if.then111
            let v_value251: Int32 = load(v_next_serialno_list, Int32.self)
            watch_free(v_value251)
            block = 32
            continue
        case 32: // if.end112
            let v_offsets113: Int32 = (v_vf) &+ (56)
            let v_value255: Int32 = load(v_offsets113, Int32.self)
            let v_add114: Int32 = v_m &+ 1
            let v_arrayidx115: Int32 = (v_value255) &+ (Int32(truncatingIfNeeded: v_add114) &* 8)
            store(v_arrayidx115, Int64(v_next_0))
            let v_serialnos116: Int32 = (v_vf) &+ (64)
            let v_value260: Int32 = load(v_serialnos116, Int32.self)
            let v_add117: Int32 = v_m &+ 1
            let v_arrayidx118: Int32 = (v_value260) &+ (Int32(truncatingIfNeeded: v_add117) &* 4)
            store(v_arrayidx118, Int32(v_value225))
            let v_dataoffsets119: Int32 = (v_vf) &+ (60)
            let v_value265: Int32 = load(v_dataoffsets119, Int32.self)
            let v_add120: Int32 = v_m &+ 1
            let v_arrayidx121: Int32 = (v_value265) &+ (Int32(truncatingIfNeeded: v_add120) &* 8)
            store(v_arrayidx121, Int64(v_value227))
            let v_vi122: Int32 = (v_vf) &+ (72)
            let v_value270: Int32 = load(v_vi122, Int32.self)
            let v_add123: Int32 = v_m &+ 1
            let v_arrayidx124: Int32 = (v_value270) &+ (Int32(truncatingIfNeeded: v_add123) &* 32)
            watch_llvm_memcpy_p0_p0_i32(v_arrayidx124, v_vi47, 32, false)
            let v_vc125: Int32 = (v_vf) &+ (76)
            let v_value276: Int32 = load(v_vc125, Int32.self)
            let v_add126: Int32 = v_m &+ 1
            let v_arrayidx127: Int32 = (v_value276) &+ (Int32(truncatingIfNeeded: v_add126) &* 16)
            watch_llvm_memcpy_p0_p0_i32(v_arrayidx127, v_vc48, 16, false)
            let v_value280: Int64 = load(v_searchgran, Int64.self)
            let v_pcmlengths128: Int32 = (v_vf) &+ (68)
            let v_value282: Int32 = load(v_pcmlengths128, Int32.self)
            let v_mul129: Int32 = v_m &* 2
            let v_add130: Int32 = v_mul129 &+ 1
            let v_arrayidx131: Int32 = (v_value282) &+ (Int32(truncatingIfNeeded: v_add130) &* 8)
            store(v_arrayidx131, Int64(v_value280))
            let v_pcmlengths132: Int32 = (v_vf) &+ (68)
            let v_value288: Int32 = load(v_pcmlengths132, Int32.self)
            let v_mul133: Int32 = v_m &* 2
            let v_add134: Int32 = v_mul133 &+ 2
            let v_arrayidx135: Int32 = (v_value288) &+ (Int32(truncatingIfNeeded: v_add134) &* 8)
            store(v_arrayidx135, Int64(v_call101))
            let v_pcmlengths136: Int32 = (v_vf) &+ (68)
            let v_value294: Int32 = load(v_pcmlengths136, Int32.self)
            let v_mul137: Int32 = v_m &* 2
            let v_add138: Int32 = v_mul137 &+ 3
            let v_arrayidx139: Int32 = (v_value294) &+ (Int32(truncatingIfNeeded: v_add138) &* 8)
            let v_value298: Int64 = load(v_arrayidx139, Int64.self)
            let v_sub140: Int64 = v_value298 &- v_call101
            store(v_arrayidx139, Int64(v_sub140))
            let v_pcmlengths141: Int32 = (v_vf) &+ (68)
            let v_value302: Int32 = load(v_pcmlengths141, Int32.self)
            let v_mul142: Int32 = v_m &* 2
            let v_add143: Int32 = v_mul142 &+ 3
            let v_arrayidx144: Int32 = (v_value302) &+ (Int32(truncatingIfNeeded: v_add143) &* 8)
            let v_value306: Int64 = load(v_arrayidx144, Int64.self)
            let v_cmp145: Bool = v_value306 < 0
            if v_cmp145 {
                block = 33
                continue
            }
            v_retval_0 = 0
            block = 34
            continue
        case 33: // if.then147
            let v_pcmlengths148: Int32 = (v_vf) &+ (68)
            let v_value311: Int32 = load(v_pcmlengths148, Int32.self)
            let v_mul149: Int32 = v_m &* 2
            let v_add150: Int32 = v_mul149 &+ 3
            let v_arrayidx151: Int32 = (v_value311) &+ (Int32(truncatingIfNeeded: v_add150) &* 8)
            store(v_arrayidx151, Int64(0))
            v_retval_0 = 0
            block = 34
            continue
        case 34: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__decode_clear(_ v_vf: Int32) -> Void {
    let v_vd: Int32 = (v_vf) &+ (480)
    watch_vorbis_dsp_clear(v_vd)
    let v_vb: Int32 = (v_vf) &+ (592)
    _ = watch_vorbis_block_clear(v_vb)
    let v_ready_state: Int32 = (v_vf) &+ (88)
    store(v_ready_state, Int32(2))
    return
}

func watch__fetch_and_process_packet(_ v_vf: Int32, _ v_op_in: Int32, _ v_readp: Int32, _ v_spanp: Int32) -> Int32 {
    var v_add63: Int64 = 0
    var v_call: Int32 = 0
    var v_call10: Int32 = 0
    var v_call123: Int32 = 0
    var v_call151: Int32 = 0
    var v_call7: Int32 = 0
    var v_cond39: Int32 = 0
    var v_granulepos_0: Int64 = 0
    var v_granulepos_2: Int64 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc134: Int32 = 0
    var v_link115_0: Int32 = 0
    var v_og: Int32 = 0
    var v_op: Int32 = 0
    var v_op_in_addr_0: Int32 = 0
    var v_op_in_addr_1: Int32 = 0
    var v_op_in_addr_1_op: Int32 = 0
    var v_op_in_addr_2: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_sub: Int64 = 0
    var v_sub56: Int64 = 0
    var v_value49: Int64 = 0
    var v_value97: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_op = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            v_op_in_addr_0 = v_op_in
            block = 1
            continue
        case 1: // while.body
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value14: Int32 = load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value14 == 3
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // if.then
            v_call = watch__make_decode_ready(v_vf)
            let v_cmp1: Bool = v_call < 0
            if v_cmp1 {
                v_retval_0 = v_call
                block = 40
                continue
            }
            block = 3
            continue
        case 3: // if.end3
            let v_ready_state4: Int32 = (v_vf) &+ (88)
            let v_value25: Int32 = load(v_ready_state4, Int32.self)
            let v_cmp5: Bool = v_value25 == 4
            if v_cmp5 {
                block = 4
                continue
            }
            v_op_in_addr_2 = v_op_in_addr_0
            block = 19
            continue
        case 4: // if.then6
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value31: Int32 = load(v_vi, Int32.self)
            v_call7 = watch_vorbis_synthesis_halfrate_p(v_value31)
            v_op_in_addr_1 = v_op_in_addr_0
            block = 5
            continue
        case 5: // while.body9
            let v_tobool: Bool = v_op_in_addr_1 != 0
            v_op_in_addr_1_op = v_tobool ? v_op_in_addr_1 : v_op
            let v_os: Int32 = (v_vf) &+ (120)
            v_call10 = watch_ogg_stream_packetout(v_os, v_op_in_addr_1_op)
            let v_cmp11: Bool = v_call10 == -1
            if v_cmp11 {
                v_retval_0 = -3
                block = 40
                continue
            }
            block = 6
            continue
        case 6: // if.end13
            let v_cmp14: Bool = v_call10 > 0
            if v_cmp14 {
                block = 7
                continue
            }
            v_op_in_addr_2 = 0
            block = 19
            continue
        case 7: // if.then15
            let v_granulepos16: Int32 = (v_op_in_addr_1_op) &+ (16)
            v_value49 = load(v_granulepos16, Int64.self)
            let v_vb: Int32 = (v_vf) &+ (592)
            let v_call17: Int32 = watch_vorbis_synthesis(v_vb, v_op_in_addr_1_op)
            let v_tobool18: Bool = v_call17 != 0
            if v_tobool18 {
                v_op_in_addr_1 = 0
                block = 5
                continue
            }
            block = 8
            continue
        case 8: // if.then19
            let v_vd: Int32 = (v_vf) &+ (480)
            let v_call20: Int32 = watch_vorbis_synthesis_pcmout(v_vd, 0)
            let v_tobool21: Bool = v_call20 != 0
            if v_tobool21 {
                v_retval_0 = -129
                block = 40
                continue
            }
            block = 9
            continue
        case 9: // if.end23
            let v_vd24: Int32 = (v_vf) &+ (480)
            let v_vb25: Int32 = (v_vf) &+ (592)
            _ = watch_vorbis_synthesis_blockin(v_vd24, v_vb25)
            let v_vd27: Int32 = (v_vf) &+ (480)
            let v_call28: Int32 = watch_vorbis_synthesis_pcmout(v_vd27, 0)
            let v_shl: Int32 = v_call28 << v_call7
            let v_conv: Double = Double(v_shl)
            let v_samptrack: Int32 = (v_vf) &+ (112)
            let v_value71: Double = load(v_samptrack, Double.self)
            let v_add: Double = v_value71 + v_conv
            store(v_samptrack, Double(v_add))
            let v_bytes: Int32 = (v_op_in_addr_1_op) &+ (4)
            let v_value75: Int32 = load(v_bytes, Int32.self)
            let v_mul: Int32 = v_value75 &* 8
            let v_conv29: Double = Double(v_mul)
            let v_bittrack: Int32 = (v_vf) &+ (104)
            let v_value79: Double = load(v_bittrack, Double.self)
            let v_add30: Double = v_value79 + v_conv29
            store(v_bittrack, Double(v_add30))
            let v_cmp31: Bool = v_value49 != -1
            if v_cmp31 {
                block = 10
                continue
            }
            v_retval_0 = 1
            block = 40
            continue
        case 10: // land.lhs.true
            let v_e_o_s: Int32 = (v_op_in_addr_1_op) &+ (12)
            let v_value86: Int32 = load(v_e_o_s, Int32.self)
            let v_tobool33: Bool = v_value86 != 0
            if v_tobool33 {
                v_retval_0 = 1
                block = 40
                continue
            }
            block = 11
            continue
        case 11: // if.then34
            let v_seekable: Int32 = (v_vf) &+ (4)
            let v_value91: Int32 = load(v_seekable, Int32.self)
            let v_tobool35: Bool = v_value91 != 0
            if v_tobool35 {
                block = 12
                continue
            }
            v_cond39 = 0
            block = 13
            continue
        case 12: // cond.true36
            let v_current_link: Int32 = (v_vf) &+ (96)
            v_value97 = load(v_current_link, Int32.self)
            v_cond39 = v_value97
            block = 13
            continue
        case 13: // cond.end38
            let v_seekable40: Int32 = (v_vf) &+ (4)
            let v_value101: Int32 = load(v_seekable40, Int32.self)
            let v_tobool41: Bool = v_value101 != 0
            let v_cmp43: Bool = v_cond39 > 0
            let v_or_cond: Bool = v_tobool41 ? v_cmp43 : false
            if v_or_cond {
                block = 14
                continue
            }
            v_granulepos_0 = v_value49
            block = 15
            continue
        case 14: // if.then45
            let v_pcmlengths: Int32 = (v_vf) &+ (68)
            let v_value109: Int32 = load(v_pcmlengths, Int32.self)
            let v_mul46: Int32 = v_cond39 &* 2
            let v_arrayidx: Int32 = (v_value109) &+ (Int32(truncatingIfNeeded: v_mul46) &* 8)
            let v_value112: Int64 = load(v_arrayidx, Int64.self)
            v_sub = v_value49 &- v_value112
            v_granulepos_0 = v_sub
            block = 15
            continue
        case 15: // if.end47
            let v_cmp48: Bool = v_granulepos_0 < 0
            let v_spec_select: Int64 = v_cmp48 ? 0 : v_granulepos_0
            let v_vd52: Int32 = (v_vf) &+ (480)
            let v_call53: Int32 = watch_vorbis_synthesis_pcmout(v_vd52, 0)
            let v_shl54: Int32 = v_call53 << v_call7
            let v_conv55: Int64 = Int64(truncatingIfNeeded: v_shl54)
            v_sub56 = v_spec_select &- v_conv55
            (v_i_0, v_granulepos_2) = (0, v_sub56)
            block = 16
            continue
        case 16: // for.cond
            let v_cmp57: Bool = v_i_0 < v_cond39
            if v_cmp57 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // for.body
            let v_pcmlengths59: Int32 = (v_vf) &+ (68)
            let v_value134: Int32 = load(v_pcmlengths59, Int32.self)
            let v_mul60: Int32 = v_i_0 &* 2
            let v_add61: Int32 = v_mul60 &+ 1
            let v_arrayidx62: Int32 = (v_value134) &+ (Int32(truncatingIfNeeded: v_add61) &* 8)
            let v_value138: Int64 = load(v_arrayidx62, Int64.self)
            v_add63 = v_granulepos_2 &+ v_value138
            v_inc = v_i_0 &+ 1
            (v_i_0, v_granulepos_2) = (v_inc, v_add63)
            block = 16
            continue
        case 18: // for.end
            let v_pcm_offset: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset, Int64(v_granulepos_2))
            v_retval_0 = 1
            block = 40
            continue
        case 19: // if.end67
            let v_ready_state68: Int32 = (v_vf) &+ (88)
            let v_value144: Int32 = load(v_ready_state68, Int32.self)
            let v_cmp69: Bool = v_value144 >= 2
            if v_cmp69 {
                block = 20
                continue
            }
            block = 28
            continue
        case 20: // while.body74
            let v_tobool75: Bool = v_readp != 0
            if v_tobool75 {
                block = 21
                continue
            }
            v_retval_0 = 0
            block = 40
            continue
        case 21: // if.end77
            let v_call78: Int64 = watch__get_next_page(v_vf, v_og, -1)
            let v_cmp79: Bool = v_call78 < 0
            if v_cmp79 {
                v_retval_0 = -2
                block = 40
                continue
            }
            block = 22
            continue
        case 22: // if.end82
            let v_header_len: Int32 = (v_og) &+ (4)
            let v_value158: Int32 = load(v_header_len, Int32.self)
            let v_mul83: Int32 = v_value158 &* 8
            let v_conv84: Double = Double(v_mul83)
            let v_bittrack85: Int32 = (v_vf) &+ (104)
            let v_value162: Double = load(v_bittrack85, Double.self)
            let v_add86: Double = v_value162 + v_conv84
            store(v_bittrack85, Double(v_add86))
            let v_ready_state87: Int32 = (v_vf) &+ (88)
            let v_value166: Int32 = load(v_ready_state87, Int32.self)
            let v_cmp88: Bool = v_value166 == 4
            if v_cmp88 {
                block = 23
                continue
            }
            block = 28
            continue
        case 23: // if.then90
            let v_current_serialno: Int32 = (v_vf) &+ (92)
            let v_value171: Int32 = load(v_current_serialno, Int32.self)
            let v_call91: Int32 = watch_ogg_page_serialno(v_og)
            let v_cmp92: Bool = v_value171 != v_call91
            if v_cmp92 {
                block = 24
                continue
            }
            block = 28
            continue
        case 24: // if.then94
            let v_call95: Int32 = watch_ogg_page_bos(v_og)
            let v_tobool96: Bool = v_call95 != 0
            if v_tobool96 {
                block = 25
                continue
            }
            block = 20
            continue
        case 25: // if.then97
            let v_tobool98: Bool = v_spanp != 0
            if v_tobool98 {
                block = 26
                continue
            }
            v_retval_0 = -2
            block = 40
            continue
        case 26: // if.end100
            watch__decode_clear(v_vf)
            let v_seekable101: Int32 = (v_vf) &+ (4)
            let v_value188: Int32 = load(v_seekable101, Int32.self)
            let v_tobool102: Bool = v_value188 != 0
            if v_tobool102 {
                block = 28
                continue
            }
            block = 27
            continue
        case 27: // if.then103
            let v_vi104: Int32 = (v_vf) &+ (72)
            let v_value193: Int32 = load(v_vi104, Int32.self)
            watch_vorbis_info_clear(v_value193)
            let v_vc: Int32 = (v_vf) &+ (76)
            let v_value197: Int32 = load(v_vc, Int32.self)
            watch_vorbis_comment_clear(v_value197)
            block = 28
            continue
        case 28: // if.end110
            let v_ready_state111: Int32 = (v_vf) &+ (88)
            let v_value202: Int32 = load(v_ready_state111, Int32.self)
            let v_cmp112: Bool = v_value202 != 4
            if v_cmp112 {
                block = 29
                continue
            }
            block = 39
            continue
        case 29: // if.then114
            let v_ready_state116: Int32 = (v_vf) &+ (88)
            let v_value207: Int32 = load(v_ready_state116, Int32.self)
            let v_cmp117: Bool = v_value207 < 3
            if v_cmp117 {
                block = 30
                continue
            }
            block = 39
            continue
        case 30: // if.then119
            let v_seekable120: Int32 = (v_vf) &+ (4)
            let v_value212: Int32 = load(v_seekable120, Int32.self)
            let v_tobool121: Bool = v_value212 != 0
            if v_tobool121 {
                block = 31
                continue
            }
            block = 37
            continue
        case 31: // if.then122
            v_call123 = watch_ogg_page_serialno(v_og)
            v_link115_0 = 0
            block = 32
            continue
        case 32: // for.cond124
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value224: Int32 = load(v_links, Int32.self)
            let v_cmp125: Bool = v_link115_0 < v_value224
            if v_cmp125 {
                block = 33
                continue
            }
            block = 35
            continue
        case 33: // for.body127
            let v_serialnos: Int32 = (v_vf) &+ (64)
            let v_value229: Int32 = load(v_serialnos, Int32.self)
            let v_arrayidx128: Int32 = (v_value229) &+ (Int32(truncatingIfNeeded: v_link115_0) &* 4)
            let v_value231: Int32 = load(v_arrayidx128, Int32.self)
            let v_cmp129: Bool = v_value231 == v_call123
            if v_cmp129 {
                block = 35
                continue
            }
            block = 34
            continue
        case 34: // for.inc133
            v_inc134 = v_link115_0 &+ 1
            v_link115_0 = v_inc134
            block = 32
            continue
        case 35: // for.end135
            let v_links136: Int32 = (v_vf) &+ (52)
            let v_value236: Int32 = load(v_links136, Int32.self)
            let v_cmp137: Bool = v_link115_0 == v_value236
            if v_cmp137 {
                v_op_in_addr_0 = v_op_in_addr_2
                block = 1
                continue
            }
            block = 36
            continue
        case 36: // if.end140
            let v_current_serialno141: Int32 = (v_vf) &+ (92)
            store(v_current_serialno141, Int32(v_call123))
            let v_current_link142: Int32 = (v_vf) &+ (96)
            store(v_current_link142, Int32(v_link115_0))
            let v_os143: Int32 = (v_vf) &+ (120)
            let v_current_serialno144: Int32 = (v_vf) &+ (92)
            let v_value246: Int32 = load(v_current_serialno144, Int32.self)
            _ = watch_ogg_stream_reset_serialno(v_os143, v_value246)
            let v_ready_state146: Int32 = (v_vf) &+ (88)
            store(v_ready_state146, Int32(3))
            block = 39
            continue
        case 37: // if.else147
            let v_vi149: Int32 = (v_vf) &+ (72)
            let v_value253: Int32 = load(v_vi149, Int32.self)
            let v_vc150: Int32 = (v_vf) &+ (76)
            let v_value255: Int32 = load(v_vc150, Int32.self)
            v_call151 = watch__fetch_headers(v_vf, v_value253, v_value255, 0, 0, v_og)
            let v_tobool152: Bool = v_call151 != 0
            if v_tobool152 {
                v_retval_0 = v_call151
                block = 40
                continue
            }
            block = 38
            continue
        case 38: // if.end154
            let v_os155: Int32 = (v_vf) &+ (120)
            let v_serialno156: Int32 = (v_os155) &+ (336)
            let v_value263: Int32 = load(v_serialno156, Int32.self)
            let v_current_serialno157: Int32 = (v_vf) &+ (92)
            store(v_current_serialno157, Int32(v_value263))
            let v_current_link158: Int32 = (v_vf) &+ (96)
            let v_value267: Int32 = load(v_current_link158, Int32.self)
            let v_inc159: Int32 = v_value267 &+ 1
            store(v_current_link158, Int32(v_inc159))
            block = 39
            continue
        case 39: // if.end162
            let v_os163: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os163, v_og)
            v_op_in_addr_0 = v_op_in_addr_2
            block = 1
            continue
        case 40: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__fetch_headers(_ v_vf: Int32, _ v_vi: Int32, _ v_vc: Int32, _ v_serialno_list: Int32, _ v_serialno_n: Int32, _ v_og_ptr: Int32) -> Int32 {
    var v_allbos_0: Int32 = 0
    var v_allbos_1: Int32 = 0
    var v_allbos_2: Int32 = 0
    var v_call: Int64 = 0
    var v_call39: Int64 = 0
    var v_call76: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_og: Int32 = 0
    var v_og_ptr_addr_0: Int32 = 0
    var v_op: Int32 = 0
    var v_ret_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_op = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            let v_tobool: Bool = v_og_ptr != 0
            if v_tobool {
                v_og_ptr_addr_0 = v_og_ptr
                block = 3
                continue
            }
            block = 1
            continue
        case 1: // if.then
            v_call = watch__get_next_page(v_vf, v_og, 65536)
            let v_cmp: Bool = v_call == -128
            if v_cmp {
                v_retval_0 = -128
                block = 37
                continue
            }
            block = 2
            continue
        case 2: // if.end
            let v_cmp2: Bool = v_call < 0
            if v_cmp2 {
                v_retval_0 = -132
                block = 37
                continue
            }
            v_og_ptr_addr_0 = v_og
            block = 3
            continue
        case 3: // if.end5
            watch_vorbis_info_init(v_vi)
            watch_vorbis_comment_init(v_vc)
            let v_ready_state: Int32 = (v_vf) &+ (88)
            store(v_ready_state, Int32(2))
            block = 4
            continue
        case 4: // while.cond
            let v_call6: Int32 = watch_ogg_page_bos(v_og_ptr_addr_0)
            let v_tobool7: Bool = v_call6 != 0
            if v_tobool7 {
                block = 5
                continue
            }
            block = 21
            continue
        case 5: // while.body
            let v_tobool8: Bool = v_serialno_list != 0
            if v_tobool8 {
                block = 6
                continue
            }
            block = 11
            continue
        case 6: // if.then9
            let v_value40: Int32 = load(v_serialno_list, Int32.self)
            let v_value41: Int32 = load(v_serialno_n, Int32.self)
            let v_call10: Int32 = watch__lookup_page_serialno(v_og_ptr_addr_0, v_value40, v_value41)
            let v_tobool11: Bool = v_call10 != 0
            if v_tobool11 {
                block = 7
                continue
            }
            block = 10
            continue
        case 7: // if.then12
            let v_value48: Int32 = load(v_serialno_list, Int32.self)
            let v_tobool13: Bool = v_value48 != 0
            if v_tobool13 {
                block = 8
                continue
            }
            block = 9
            continue
        case 8: // if.then14
            let v_value53: Int32 = load(v_serialno_list, Int32.self)
            watch_free(v_value53)
            block = 9
            continue
        case 9: // if.end15
            store(v_serialno_list, Int32(0))
            store(v_serialno_n, Int32(0))
            v_ret_0 = -133
            block = 36
            continue
        case 10: // if.end16
            watch__add_serialno(v_og_ptr_addr_0, v_serialno_list, v_serialno_n)
            block = 11
            continue
        case 11: // if.end17
            let v_ready_state18: Int32 = (v_vf) &+ (88)
            let v_value65: Int32 = load(v_ready_state18, Int32.self)
            let v_cmp19: Bool = v_value65 < 3
            if v_cmp19 {
                block = 12
                continue
            }
            block = 15
            continue
        case 12: // if.then20
            let v_os: Int32 = (v_vf) &+ (120)
            let v_call21: Int32 = watch_ogg_page_serialno(v_og_ptr_addr_0)
            _ = watch_ogg_stream_reset_serialno(v_os, v_call21)
            let v_os23: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os23, v_og_ptr_addr_0)
            let v_os25: Int32 = (v_vf) &+ (120)
            let v_call26: Int32 = watch_ogg_stream_packetout(v_os25, v_op)
            let v_cmp27: Bool = v_call26 > 0
            if v_cmp27 {
                block = 13
                continue
            }
            block = 15
            continue
        case 13: // land.lhs.true
            let v_call28: Int32 = watch_vorbis_synthesis_idheader(v_op)
            let v_tobool29: Bool = v_call28 != 0
            if v_tobool29 {
                block = 14
                continue
            }
            block = 15
            continue
        case 14: // if.then30
            let v_ready_state31: Int32 = (v_vf) &+ (88)
            store(v_ready_state31, Int32(3))
            let v_call32: Int32 = watch_vorbis_synthesis_headerin(v_vi, v_vc, v_op)
            let v_tobool33: Bool = v_call32 != 0
            if v_tobool33 {
                v_ret_0 = -133
                block = 36
                continue
            }
            block = 15
            continue
        case 15: // if.end37
            v_call39 = watch__get_next_page(v_vf, v_og_ptr_addr_0, 65536)
            let v_cmp40: Bool = v_call39 == -128
            if v_cmp40 {
                v_ret_0 = -128
                block = 36
                continue
            }
            block = 16
            continue
        case 16: // if.end42
            let v_cmp43: Bool = v_call39 < 0
            if v_cmp43 {
                v_ret_0 = -132
                block = 36
                continue
            }
            block = 17
            continue
        case 17: // if.end45
            let v_ready_state46: Int32 = (v_vf) &+ (88)
            let v_value103: Int32 = load(v_ready_state46, Int32.self)
            let v_cmp47: Bool = v_value103 == 3
            if v_cmp47 {
                block = 18
                continue
            }
            block = 20
            continue
        case 18: // land.lhs.true48
            let v_os49: Int32 = (v_vf) &+ (120)
            let v_serialno: Int32 = (v_os49) &+ (336)
            let v_value110: Int32 = load(v_serialno, Int32.self)
            let v_call50: Int32 = watch_ogg_page_serialno(v_og_ptr_addr_0)
            let v_cmp51: Bool = v_value110 == v_call50
            if v_cmp51 {
                block = 19
                continue
            }
            block = 20
            continue
        case 19: // if.then52
            let v_os53: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os53, v_og_ptr_addr_0)
            block = 21
            continue
        case 20: // if.end55
            block = 4
            continue
        case 21: // while.end
            let v_ready_state56: Int32 = (v_vf) &+ (88)
            let v_value120: Int32 = load(v_ready_state56, Int32.self)
            let v_cmp57: Bool = v_value120 != 3
            if v_cmp57 {
                v_ret_0 = -132
                block = 36
                continue
            }
            (v_allbos_0, v_i_0) = (0, 0)
            block = 22
            continue
        case 22: // while.cond62
            let v_cmp63: Bool = v_i_0 < 2
            if v_cmp63 {
                v_i_1 = v_i_0
                block = 23
                continue
            }
            v_retval_0 = 0
            block = 37
            continue
        case 23: // while.cond65
            let v_cmp66: Bool = v_i_1 < 2
            if v_cmp66 {
                block = 24
                continue
            }
            block = 27
            continue
        case 24: // while.body67
            let v_os68: Int32 = (v_vf) &+ (120)
            let v_call69: Int32 = watch_ogg_stream_packetout(v_os68, v_op)
            switch v_call69 {
            case 0:
                block = 27
                continue
            case -1:
                v_ret_0 = -133
                block = 36
                continue
            default:
                block = 25
                continue
            }
        case 25: // if.end75
            v_call76 = watch_vorbis_synthesis_headerin(v_vi, v_vc, v_op)
            let v_tobool77: Bool = v_call76 != 0
            if v_tobool77 {
                v_ret_0 = v_call76
                block = 36
                continue
            }
            block = 26
            continue
        case 26: // if.end79
            v_inc = v_i_1 &+ 1
            v_i_1 = v_inc
            block = 23
            continue
        case 27: // while.end80
            v_allbos_1 = v_allbos_0
            block = 28
            continue
        case 28: // while.cond81
            let v_cmp82: Bool = v_i_1 < 2
            if v_cmp82 {
                block = 29
                continue
            }
            block = 35
            continue
        case 29: // while.body83
            let v_call84: Int64 = watch__get_next_page(v_vf, v_og_ptr_addr_0, 65536)
            let v_cmp85: Bool = v_call84 < 0
            if v_cmp85 {
                v_ret_0 = -133
                block = 36
                continue
            }
            block = 30
            continue
        case 30: // if.end87
            let v_os88: Int32 = (v_vf) &+ (120)
            let v_serialno89: Int32 = (v_os88) &+ (336)
            let v_value159: Int32 = load(v_serialno89, Int32.self)
            let v_call90: Int32 = watch_ogg_page_serialno(v_og_ptr_addr_0)
            let v_cmp91: Bool = v_value159 == v_call90
            if v_cmp91 {
                block = 31
                continue
            }
            block = 32
            continue
        case 31: // if.then92
            let v_os93: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os93, v_og_ptr_addr_0)
            block = 35
            continue
        case 32: // if.end95
            let v_call96: Int32 = watch_ogg_page_bos(v_og_ptr_addr_0)
            let v_tobool97: Bool = v_call96 != 0
            if v_tobool97 {
                block = 33
                continue
            }
            v_allbos_2 = v_allbos_1
            block = 34
            continue
        case 33: // if.then98
            let v_tobool99: Bool = v_allbos_1 != 0
            if v_tobool99 {
                v_ret_0 = -133
                block = 36
                continue
            }
            v_allbos_2 = 1
            block = 34
            continue
        case 34: // if.end102
            v_allbos_1 = v_allbos_2
            block = 28
            continue
        case 35: // while.end103
            (v_allbos_0, v_i_0) = (v_allbos_1, v_i_1)
            block = 22
            continue
        case 36: // bail_header
            watch_vorbis_info_clear(v_vi)
            watch_vorbis_comment_clear(v_vc)
            let v_ready_state105: Int32 = (v_vf) &+ (88)
            store(v_ready_state105, Int32(2))
            v_retval_0 = v_ret_0
            block = 37
            continue
        case 37: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__fseek64_wrap(_ v_f: Int32, _ v_off: Int64, _ v_whence: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_cmp: Bool = v_f == 0
    if v_cmp {
        v_retval_0 = -1
    } else {
        let v_conv: Int32 = Int32(truncatingIfNeeded: v_off)
        v_call = watch_fseek(v_f, v_conv, v_whence)
        v_retval_0 = v_call
    }
    return v_retval_0
}

func watch__get_data(_ v_vf: Int32) -> Int32 {
    var v_call7: Int32 = 0
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_call: Int32 = watch___error()
            store(v_call, Int32(0))
            let v_callbacks: Int32 = (v_vf) &+ (704)
            let v_read_func: Int32 = (v_callbacks)
            let v_value6: Int32 = load(v_read_func, Int32.self)
            let v_tobool: Bool = v_value6 != 0
            if v_tobool {
                block = 1
                continue
            }
            v_retval_0 = -1
            block = 7
            continue
        case 1: // if.end
            let v_datasource: Int32 = (v_vf)
            let v_value13: Int32 = load(v_datasource, Int32.self)
            let v_tobool1: Bool = v_value13 != 0
            if v_tobool1 {
                block = 2
                continue
            }
            v_retval_0 = 0
            block = 7
            continue
        case 2: // if.then2
            let v_oy: Int32 = (v_vf) &+ (24)
            let v_call3: Int32 = watch_ogg_sync_buffer(v_oy, 2048)
            let v_callbacks4: Int32 = (v_vf) &+ (704)
            let v_read_func5: Int32 = (v_callbacks4)
            let v_value22: Int32 = load(v_read_func5, Int32.self)
            let v_datasource6: Int32 = (v_vf)
            let v_value24: Int32 = load(v_datasource6, Int32.self)
            v_call7 = unsafeBitCast(Int(truncatingIfNeeded: v_value22), to: (@convention(c) (Int32, Int32, Int32, Int32) -> Int32).self)(v_call3, 1, 2048, v_value24)
            let v_cmp: Bool = v_call7 > 0
            if v_cmp {
                block = 3
                continue
            }
            block = 4
            continue
        case 3: // if.then8
            let v_oy9: Int32 = (v_vf) &+ (24)
            _ = watch_ogg_sync_wrote(v_oy9, v_call7)
            block = 4
            continue
        case 4: // if.end11
            let v_cmp12: Bool = v_call7 == 0
            if v_cmp12 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // land.lhs.true
            let v_call13: Int32 = watch___error()
            let v_value39: Int32 = load(v_call13, Int32.self)
            let v_tobool14: Bool = v_value39 != 0
            if v_tobool14 {
                v_retval_0 = -1
                block = 7
                continue
            }
            block = 6
            continue
        case 6: // if.end16
            v_retval_0 = v_call7
            block = 7
            continue
        case 7: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__get_next_page(_ v_vf: Int32, _ v_og: Int32, _ v_boundary: Int64) -> Int64 {
    var v_add: Int64 = 0
    var v_boundary_addr_0: Int64 = 0
    var v_call: Int32 = 0
    var v_call14: Int32 = 0
    var v_retval_0: Int64 = 0
    var v_value53: Int64 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_cmp: Bool = v_boundary > 0
            if v_cmp {
                block = 1
                continue
            }
            v_boundary_addr_0 = v_boundary
            block = 2
            continue
        case 1: // if.then
            let v_offset: Int32 = (v_vf) &+ (8)
            let v_value9: Int64 = load(v_offset, Int64.self)
            v_add = v_boundary &+ v_value9
            v_boundary_addr_0 = v_add
            block = 2
            continue
        case 2: // if.end
            block = 3
            continue
        case 3: // while.body
            let v_cmp1: Bool = v_boundary_addr_0 > 0
            if v_cmp1 {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // land.lhs.true
            let v_offset2: Int32 = (v_vf) &+ (8)
            let v_value20: Int64 = load(v_offset2, Int64.self)
            let v_cmp3: Bool = v_value20 >= v_boundary_addr_0
            if v_cmp3 {
                v_retval_0 = -1
                block = 13
                continue
            }
            block = 5
            continue
        case 5: // if.end5
            let v_oy: Int32 = (v_vf) &+ (24)
            v_call = watch_ogg_sync_pageseek(v_oy, v_og)
            let v_cmp6: Bool = v_call < 0
            if v_cmp6 {
                block = 6
                continue
            }
            block = 7
            continue
        case 6: // if.then7
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_call)
            let v_offset8: Int32 = (v_vf) &+ (8)
            let v_value33: Int64 = load(v_offset8, Int64.self)
            let v_sub: Int64 = v_value33 &- v_conv
            store(v_offset8, Int64(v_sub))
            block = 12
            continue
        case 7: // if.else
            let v_cmp9: Bool = v_call == 0
            if v_cmp9 {
                block = 8
                continue
            }
            block = 11
            continue
        case 8: // if.then11
            let v_tobool: Bool = v_boundary_addr_0 != 0
            if v_tobool {
                block = 9
                continue
            }
            v_retval_0 = -1
            block = 13
            continue
        case 9: // if.end13
            v_call14 = watch__get_data(v_vf)
            let v_cmp15: Bool = v_call14 == 0
            if v_cmp15 {
                v_retval_0 = -2
                block = 13
                continue
            }
            block = 10
            continue
        case 10: // if.end18
            let v_cmp19: Bool = v_call14 < 0
            if v_cmp19 {
                v_retval_0 = -128
                block = 13
                continue
            }
            block = 12
            continue
        case 11: // if.else23
            let v_offset25: Int32 = (v_vf) &+ (8)
            v_value53 = load(v_offset25, Int64.self)
            let v_conv26: Int64 = Int64(truncatingIfNeeded: v_call)
            let v_offset27: Int32 = (v_vf) &+ (8)
            let v_value56: Int64 = load(v_offset27, Int64.self)
            let v_add28: Int64 = v_value56 &+ v_conv26
            store(v_offset27, Int64(v_add28))
            v_retval_0 = v_value53
            block = 13
            continue
        case 12: // if.end30
            block = 3
            continue
        case 13: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__get_prev_page(_ v_vf: Int32, _ v_begin: Int64, _ v_og: Int32) -> Int64 {
    var v_begin_addr_0: Int64 = 0
    var v_call11: Int64 = 0
    var v_conv: Int64 = 0
    var v_conv25: Int64 = 0
    var v_offset_0: Int64 = 0
    var v_offset_1: Int64 = 0
    var v_retval_0: Int64 = 0
    var v_spec_select: Int64 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            (v_begin_addr_0, v_offset_0) = (v_begin, -1)
            block = 1
            continue
        case 1: // while.cond
            let v_cmp: Bool = v_offset_0 == -1
            if v_cmp {
                block = 2
                continue
            }
            block = 7
            continue
        case 2: // while.body
            let v_sub: Int64 = v_begin_addr_0 &- 65536
            let v_cmp1: Bool = v_sub < 0
            v_spec_select = v_cmp1 ? 0 : v_sub
            let v_call: Int32 = watch__seek_helper(v_vf, v_spec_select)
            v_conv = Int64(truncatingIfNeeded: v_call)
            let v_tobool: Bool = v_conv != 0
            if v_tobool {
                v_retval_0 = v_conv
                block = 11
                continue
            }
            v_offset_1 = v_offset_0
            block = 3
            continue
        case 3: // while.cond4
            let v_offset5: Int32 = (v_vf) &+ (8)
            let v_value27: Int64 = load(v_offset5, Int64.self)
            let v_cmp6: Bool = v_value27 < v_begin
            if v_cmp6 {
                block = 4
                continue
            }
            block = 6
            continue
        case 4: // while.body8
            watch_llvm_memset_p0_i32(v_og, 0, 16, false)
            let v_offset9: Int32 = (v_vf) &+ (8)
            let v_value34: Int64 = load(v_offset9, Int64.self)
            let v_sub10: Int64 = v_begin &- v_value34
            v_call11 = watch__get_next_page(v_vf, v_og, v_sub10)
            let v_cmp12: Bool = v_call11 == -128
            if v_cmp12 {
                v_retval_0 = -128
                block = 11
                continue
            }
            block = 5
            continue
        case 5: // if.end15
            let v_cmp16: Bool = v_call11 < 0
            if v_cmp16 {
                block = 6
                continue
            }
            v_offset_1 = v_call11
            block = 3
            continue
        case 6: // while.end
            (v_begin_addr_0, v_offset_0) = (v_spec_select, v_offset_1)
            block = 1
            continue
        case 7: // while.end20
            let v_header_len: Int32 = (v_og) &+ (4)
            let v_value43: Int32 = load(v_header_len, Int32.self)
            let v_cmp21: Bool = v_value43 == 0
            if v_cmp21 {
                block = 8
                continue
            }
            block = 10
            continue
        case 8: // if.then23
            let v_call24: Int32 = watch__seek_helper(v_vf, v_offset_0)
            v_conv25 = Int64(truncatingIfNeeded: v_call24)
            let v_tobool26: Bool = v_conv25 != 0
            if v_tobool26 {
                v_retval_0 = v_conv25
                block = 11
                continue
            }
            block = 9
            continue
        case 9: // if.end28
            let v_call29: Int64 = watch__get_next_page(v_vf, v_og, 65536)
            let v_cmp30: Bool = v_call29 < 0
            if v_cmp30 {
                v_retval_0 = -129
                block = 11
                continue
            }
            block = 10
            continue
        case 10: // if.end34
            v_retval_0 = v_offset_0
            block = 11
            continue
        case 11: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__get_prev_page_serial(_ v_vf: Int32, _ v_begin: Int64, _ v_serial_list: Int32, _ v_serial_n: Int32, _ v_serialno: Int32, _ v_granpos: Int32) -> Int64 {
    var v_begin_addr_0: Int64 = 0
    var v_call11: Int64 = 0
    var v_call21: Int64 = 0
    var v_conv: Int64 = 0
    var v_conv20: Int64 = 0
    var v_offset_0: Int64 = 0
    var v_offset_1: Int64 = 0
    var v_og: Int32 = 0
    var v_prefoffset_0: Int64 = 0
    var v_prefoffset_1: Int64 = 0
    var v_prefoffset_2: Int64 = 0
    var v_ret_gran_0: Int64 = 0
    var v_ret_gran_1: Int64 = 0
    var v_ret_serialno_0: Int64 = 0
    var v_ret_serialno_1: Int64 = 0
    var v_retval_0: Int64 = 0
    var v_spec_select: Int64 = 0
    var v_spec_select22: Int64 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            (v_begin_addr_0, v_prefoffset_0, v_offset_0, v_ret_serialno_0, v_ret_gran_0) = (v_begin, -1, -1, -1, -1)
            block = 1
            continue
        case 1: // while.cond
            let v_cmp: Bool = v_offset_0 == -1
            if v_cmp {
                block = 2
                continue
            }
            block = 12
            continue
        case 2: // while.body
            let v_sub: Int64 = v_begin_addr_0 &- 65536
            let v_cmp1: Bool = v_sub < 0
            v_spec_select = v_cmp1 ? 0 : v_sub
            let v_call: Int32 = watch__seek_helper(v_vf, v_spec_select)
            v_conv = Int64(truncatingIfNeeded: v_call)
            let v_tobool: Bool = v_conv != 0
            if v_tobool {
                v_retval_0 = v_conv
                block = 14
                continue
            }
            (v_prefoffset_1, v_offset_1, v_ret_serialno_1, v_ret_gran_1) = (v_prefoffset_0, v_offset_0, v_ret_serialno_0, v_ret_gran_0)
            block = 3
            continue
        case 3: // while.cond4
            let v_offset5: Int32 = (v_vf) &+ (8)
            let v_value40: Int64 = load(v_offset5, Int64.self)
            let v_cmp6: Bool = v_value40 < v_begin
            if v_cmp6 {
                block = 4
                continue
            }
            block = 9
            continue
        case 4: // while.body8
            let v_offset9: Int32 = (v_vf) &+ (8)
            let v_value46: Int64 = load(v_offset9, Int64.self)
            let v_sub10: Int64 = v_begin &- v_value46
            v_call11 = watch__get_next_page(v_vf, v_og, v_sub10)
            let v_cmp12: Bool = v_call11 == -128
            if v_cmp12 {
                v_retval_0 = -128
                block = 14
                continue
            }
            block = 5
            continue
        case 5: // if.end15
            let v_cmp16: Bool = v_call11 < 0
            if v_cmp16 {
                block = 9
                continue
            }
            block = 6
            continue
        case 6: // if.else
            let v_call19: Int32 = watch_ogg_page_serialno(v_og)
            v_conv20 = Int64(truncatingIfNeeded: v_call19)
            v_call21 = watch_ogg_page_granulepos(v_og)
            let v_value58: Int32 = load(v_serialno, Int32.self)
            let v_conv22: Int64 = Int64(truncatingIfNeeded: v_value58)
            let v_cmp23: Bool = v_conv20 == v_conv22
            if v_cmp23 {
                block = 7
                continue
            }
            v_prefoffset_2 = v_prefoffset_1
            block = 8
            continue
        case 7: // if.then25
            store(v_granpos, Int64(v_call21))
            v_prefoffset_2 = v_call11
            block = 8
            continue
        case 8: // if.end26
            let v_conv27: Int32 = Int32(truncatingIfNeeded: v_conv20)
            let v_call28: Int32 = watch__lookup_serialno(v_conv27, v_serial_list, v_serial_n)
            let v_tobool29: Bool = v_call28 != 0
            v_spec_select22 = v_tobool29 ? v_prefoffset_2 : -1
            (v_prefoffset_1, v_offset_1, v_ret_serialno_1, v_ret_gran_1) = (v_spec_select22, v_call11, v_conv20, v_call21)
            block = 3
            continue
        case 9: // while.end
            let v_tobool33: Bool = v_spec_select != 0
            if v_tobool33 {
                block = 11
                continue
            }
            block = 10
            continue
        case 10: // land.lhs.true
            let v_offset34: Int32 = (v_vf) &+ (8)
            let v_value75: Int64 = load(v_offset34, Int64.self)
            let v_cmp35: Bool = v_value75 < 0
            if v_cmp35 {
                v_retval_0 = -137
                block = 14
                continue
            }
            block = 11
            continue
        case 11: // if.end38
            (v_begin_addr_0, v_prefoffset_0, v_offset_0, v_ret_serialno_0, v_ret_gran_0) = (v_spec_select, v_prefoffset_1, v_offset_1, v_ret_serialno_1, v_ret_gran_1)
            block = 1
            continue
        case 12: // while.end39
            let v_cmp40: Bool = v_prefoffset_0 >= 0
            if v_cmp40 {
                v_retval_0 = v_prefoffset_0
                block = 14
                continue
            }
            block = 13
            continue
        case 13: // if.end43
            let v_conv44: Int32 = Int32(truncatingIfNeeded: v_ret_serialno_0)
            store(v_serialno, Int32(v_conv44))
            store(v_granpos, Int64(v_ret_gran_0))
            v_retval_0 = v_offset_0
            block = 14
            continue
        case 14: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__initial_pcmoffset(_ v_vf: Int32, _ v_vi: Int32) -> Int64 {
    var v_accumulated_0: Int64 = 0
    var v_accumulated_1: Int64 = 0
    var v_accumulated_2: Int64 = 0
    var v_accumulated_4: Int64 = 0
    var v_accumulated_5: Int64 = 0
    var v_call13: Int32 = 0
    var v_call18: Int32 = 0
    var v_lastblock_0: Int32 = 0
    var v_lastblock_1: Int32 = 0
    var v_lastblock_3: Int32 = 0
    var v_og: Int32 = 0
    var v_op: Int32 = 0
    var v_sub: Int64 = 0
    var v_value6: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_op = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            let v_os: Int32 = (v_vf) &+ (120)
            let v_serialno1: Int32 = (v_os) &+ (336)
            v_value6 = load(v_serialno1, Int32.self)
            (v_lastblock_0, v_accumulated_0) = (-1, 0)
            block = 1
            continue
        case 1: // while.body
            let v_call: Int64 = watch__get_next_page(v_vf, v_og, -1)
            let v_cmp: Bool = v_call < 0
            if v_cmp {
                v_accumulated_5 = v_accumulated_0
                block = 12
                continue
            }
            block = 2
            continue
        case 2: // if.end
            let v_call2: Int32 = watch_ogg_page_bos(v_og)
            let v_tobool: Bool = v_call2 != 0
            if v_tobool {
                v_accumulated_5 = v_accumulated_0
                block = 12
                continue
            }
            block = 3
            continue
        case 3: // if.end4
            let v_call5: Int32 = watch_ogg_page_serialno(v_og)
            let v_cmp6: Bool = v_call5 != v_value6
            if v_cmp6 {
                block = 1
                continue
            }
            block = 4
            continue
        case 4: // if.end8
            let v_os9: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os9, v_og)
            (v_lastblock_1, v_accumulated_1) = (v_lastblock_0, v_accumulated_0)
            block = 5
            continue
        case 5: // while.cond11
            let v_os12: Int32 = (v_vf) &+ (120)
            v_call13 = watch_ogg_stream_packetout(v_os12, v_op)
            let v_tobool14: Bool = v_call13 != 0
            if v_tobool14 {
                block = 6
                continue
            }
            block = 10
            continue
        case 6: // while.body15
            let v_cmp16: Bool = v_call13 > 0
            if v_cmp16 {
                block = 7
                continue
            }
            (v_lastblock_3, v_accumulated_4) = (v_lastblock_1, v_accumulated_1)
            block = 9
            continue
        case 7: // if.then17
            v_call18 = watch_vorbis_packet_blocksize(v_vi, v_op)
            let v_cmp19: Bool = v_call18 >= 0
            if v_cmp19 {
                block = 8
                continue
            }
            (v_lastblock_3, v_accumulated_4) = (v_lastblock_1, v_accumulated_1)
            block = 9
            continue
        case 8: // if.then20
            let v_cmp21: Bool = v_lastblock_1 != -1
            let v_add: Int32 = v_lastblock_1 &+ v_call18
            let v_shr: Int32 = v_add >> 2
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_shr)
            let v_add23: Int64 = v_accumulated_1 &+ v_conv
            v_accumulated_2 = v_cmp21 ? v_add23 : v_accumulated_1
            (v_lastblock_3, v_accumulated_4) = (v_call18, v_accumulated_2)
            block = 9
            continue
        case 9: // if.end26
            (v_lastblock_1, v_accumulated_1) = (v_lastblock_3, v_accumulated_4)
            block = 5
            continue
        case 10: // while.end
            let v_call27: Int64 = watch_ogg_page_granulepos(v_og)
            let v_cmp28: Bool = v_call27 != -1
            if v_cmp28 {
                block = 11
                continue
            }
            (v_lastblock_0, v_accumulated_0) = (v_lastblock_1, v_accumulated_1)
            block = 1
            continue
        case 11: // if.then30
            let v_call31: Int64 = watch_ogg_page_granulepos(v_og)
            v_sub = v_call31 &- v_accumulated_1
            v_accumulated_5 = v_sub
            block = 12
            continue
        case 12: // while.end33
            let v_cmp34: Bool = v_accumulated_5 < 0
            let v_spec_select: Int64 = v_cmp34 ? 0 : v_accumulated_5
            return v_spec_select
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__lookup_page_serialno(_ v_og: Int32, _ v_serialno_list: Int32, _ v_n: Int32) -> Int32 {
    let v_call: Int32 = watch_ogg_page_serialno(v_og)
    let v_call1: Int32 = watch__lookup_serialno(v_call, v_serialno_list, v_n)
    return v_call1
}

func watch__lookup_serialno(_ v_s: Int32, _ v_serialno_list: Int32, _ v_n: Int32) -> Int32 {
    var v_dec: Int32 = 0
    var v_incdec_ptr: Int32 = 0
    var v_n_addr_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_serialno_list_addr_0: Int32 = 0
    let v_tobool: Bool = v_serialno_list != 0
    if v_tobool {
        (v_serialno_list_addr_0, v_n_addr_0) = (v_serialno_list, v_n)
        loop1: while true {
            v_dec = v_n_addr_0 &+ -1
            let v_tobool1: Bool = v_n_addr_0 != 0
            if v_tobool1 {
                let v_value16: Int32 = load(v_serialno_list_addr_0, Int32.self)
                let v_cmp: Bool = v_value16 == v_s
                if v_cmp {
                    v_retval_0 = 1
                    break loop1
                } else {
                    v_incdec_ptr = (v_serialno_list_addr_0) &+ (4)
                    (v_serialno_list_addr_0, v_n_addr_0) = (v_incdec_ptr, v_dec)
                    continue loop1
                }
            } else {
                v_retval_0 = 0
                break loop1
            }
        }
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch__make_decode_ready(_ v_vf: Int32) -> Int32 {
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value2: Int32 = load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value2 > 3
            if v_cmp {
                v_retval_0 = 0
                block = 6
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_ready_state1: Int32 = (v_vf) &+ (88)
            let v_value9: Int32 = load(v_ready_state1, Int32.self)
            let v_cmp2: Bool = v_value9 < 3
            if v_cmp2 {
                v_retval_0 = -129
                block = 6
                continue
            }
            block = 2
            continue
        case 2: // if.end4
            let v_seekable: Int32 = (v_vf) &+ (4)
            let v_value14: Int32 = load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value14 != 0
            if v_tobool {
                block = 3
                continue
            }
            block = 4
            continue
        case 3: // if.then5
            let v_vd: Int32 = (v_vf) &+ (480)
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value21: Int32 = load(v_vi, Int32.self)
            let v_current_link: Int32 = (v_vf) &+ (96)
            let v_value23: Int32 = load(v_current_link, Int32.self)
            let v_add_ptr: Int32 = (v_value21) &+ (Int32(truncatingIfNeeded: v_value23) &* 32)
            let v_call: Int32 = watch_vorbis_synthesis_init(v_vd, v_add_ptr)
            let v_tobool6: Bool = v_call != 0
            if v_tobool6 {
                v_retval_0 = -137
                block = 6
                continue
            }
            block = 5
            continue
        case 4: // if.else
            let v_vd9: Int32 = (v_vf) &+ (480)
            let v_vi10: Int32 = (v_vf) &+ (72)
            let v_value32: Int32 = load(v_vi10, Int32.self)
            let v_call11: Int32 = watch_vorbis_synthesis_init(v_vd9, v_value32)
            let v_tobool12: Bool = v_call11 != 0
            if v_tobool12 {
                v_retval_0 = -137
                block = 6
                continue
            }
            block = 5
            continue
        case 5: // if.end15
            let v_vd16: Int32 = (v_vf) &+ (480)
            let v_vb: Int32 = (v_vf) &+ (592)
            _ = watch_vorbis_block_init(v_vd16, v_vb)
            let v_ready_state18: Int32 = (v_vf) &+ (88)
            store(v_ready_state18, Int32(4))
            let v_bittrack: Int32 = (v_vf) &+ (104)
            store(v_bittrack, Double(Double(bitPattern: 0)))
            let v_samptrack: Int32 = (v_vf) &+ (112)
            store(v_samptrack, Double(Double(bitPattern: 0)))
            v_retval_0 = 0
            block = 6
            continue
        case 6: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__open_seekable2(_ v_vf: Int32) -> Int32 {
    var v_call: Int64 = 0
    var v_call23: Int64 = 0
    var v_call54: Int32 = 0
    var v_conv27: Int32 = 0
    var v_endgran: Int32 = 0
    var v_endserial: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value14: Int32 = 0
    var v_value6: Int64 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_endgran = Int32(truncatingIfNeeded: stack.allocate(8 * Int(1)))
            v_endserial = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            let v_dataoffsets: Int32 = (v_vf) &+ (60)
            let v_value4: Int32 = load(v_dataoffsets, Int32.self)
            let v_arrayidx: Int32 = (v_value4)
            v_value6 = load(v_arrayidx, Int64.self)
            store(v_endgran, Int64(-1))
            let v_os: Int32 = (v_vf) &+ (120)
            let v_serialno: Int32 = (v_os) &+ (336)
            let v_value10: Int32 = load(v_serialno, Int32.self)
            store(v_endserial, Int32(v_value10))
            let v_os2: Int32 = (v_vf) &+ (120)
            let v_serialno3: Int32 = (v_os2) &+ (336)
            v_value14 = load(v_serialno3, Int32.self)
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value16: Int32 = load(v_vi, Int32.self)
            v_call = watch__initial_pcmoffset(v_vf, v_value16)
            let v_callbacks: Int32 = (v_vf) &+ (704)
            let v_seek_func: Int32 = (v_callbacks) &+ (4)
            let v_value21: Int32 = load(v_seek_func, Int32.self)
            let v_tobool: Bool = v_value21 != 0
            if v_tobool {
                block = 1
                continue
            }
            block = 3
            continue
        case 1: // land.lhs.true
            let v_callbacks4: Int32 = (v_vf) &+ (704)
            let v_tell_func: Int32 = (v_callbacks4) &+ (12)
            let v_value29: Int32 = load(v_tell_func, Int32.self)
            let v_tobool5: Bool = v_value29 != 0
            if v_tobool5 {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // if.then
            let v_callbacks6: Int32 = (v_vf) &+ (704)
            let v_seek_func7: Int32 = (v_callbacks6) &+ (4)
            let v_value35: Int32 = load(v_seek_func7, Int32.self)
            let v_datasource: Int32 = (v_vf)
            let v_value37: Int32 = load(v_datasource, Int32.self)
            _ = unsafeBitCast(Int(truncatingIfNeeded: v_value35), to: (@convention(c) (Int32, Int64, Int32) -> Int32).self)(v_value37, 0, 2)
            let v_callbacks9: Int32 = (v_vf) &+ (704)
            let v_tell_func10: Int32 = (v_callbacks9) &+ (12)
            let v_value41: Int32 = load(v_tell_func10, Int32.self)
            let v_datasource11: Int32 = (v_vf)
            let v_value43: Int32 = load(v_datasource11, Int32.self)
            let v_call12: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value41), to: (@convention(c) (Int32) -> Int32).self)(v_value43)
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_call12)
            let v_end13: Int32 = (v_vf) &+ (16)
            store(v_end13, Int64(v_conv))
            let v_offset: Int32 = (v_vf) &+ (8)
            store(v_offset, Int64(v_conv))
            block = 4
            continue
        case 3: // if.else
            let v_end14: Int32 = (v_vf) &+ (16)
            store(v_end14, Int64(-1))
            let v_offset15: Int32 = (v_vf) &+ (8)
            store(v_offset15, Int64(-1))
            block = 4
            continue
        case 4: // if.end
            let v_end16: Int32 = (v_vf) &+ (16)
            let v_value58: Int64 = load(v_end16, Int64.self)
            let v_cmp: Bool = v_value58 == -1
            if v_cmp {
                v_retval_0 = -131
                block = 11
                continue
            }
            block = 5
            continue
        case 5: // if.end19
            let v_end20: Int32 = (v_vf) &+ (16)
            let v_value64: Int64 = load(v_end20, Int64.self)
            let v_serialnos: Int32 = (v_vf) &+ (64)
            let v_value66: Int32 = load(v_serialnos, Int32.self)
            let v_add_ptr: Int32 = (v_value66) &+ (8)
            let v_serialnos21: Int32 = (v_vf) &+ (64)
            let v_value69: Int32 = load(v_serialnos21, Int32.self)
            let v_arrayidx22: Int32 = (v_value69) &+ (4)
            let v_value71: Int32 = load(v_arrayidx22, Int32.self)
            v_call23 = watch__get_prev_page_serial(v_vf, v_value64, v_add_ptr, v_value71, v_endserial, v_endgran)
            let v_cmp24: Bool = v_call23 < 0
            if v_cmp24 {
                block = 6
                continue
            }
            block = 7
            continue
        case 6: // if.then26
            v_conv27 = Int32(truncatingIfNeeded: v_call23)
            v_retval_0 = v_conv27
            block = 11
            continue
        case 7: // if.end28
            let v_value80: Int64 = load(v_endgran, Int64.self)
            let v_value81: Int32 = load(v_endserial, Int32.self)
            let v_serialnos29: Int32 = (v_vf) &+ (64)
            let v_value83: Int32 = load(v_serialnos29, Int32.self)
            let v_add_ptr30: Int32 = (v_value83) &+ (8)
            let v_serialnos31: Int32 = (v_vf) &+ (64)
            let v_value86: Int32 = load(v_serialnos31, Int32.self)
            let v_arrayidx32: Int32 = (v_value86) &+ (4)
            let v_value88: Int32 = load(v_arrayidx32, Int32.self)
            let v_call33: Int32 = watch__bisect_forward_serialno(v_vf, 0, v_value6, v_call23, v_value80, v_value81, v_add_ptr30, v_value88, 0)
            let v_cmp34: Bool = v_call33 < 0
            if v_cmp34 {
                v_retval_0 = -128
                block = 11
                continue
            }
            block = 8
            continue
        case 8: // if.end37
            let v_offsets: Int32 = (v_vf) &+ (56)
            let v_value95: Int32 = load(v_offsets, Int32.self)
            let v_arrayidx38: Int32 = (v_value95)
            store(v_arrayidx38, Int64(0))
            let v_serialnos39: Int32 = (v_vf) &+ (64)
            let v_value99: Int32 = load(v_serialnos39, Int32.self)
            let v_arrayidx40: Int32 = (v_value99)
            store(v_arrayidx40, Int32(v_value14))
            let v_dataoffsets41: Int32 = (v_vf) &+ (60)
            let v_value103: Int32 = load(v_dataoffsets41, Int32.self)
            let v_arrayidx42: Int32 = (v_value103)
            store(v_arrayidx42, Int64(v_value6))
            let v_pcmlengths: Int32 = (v_vf) &+ (68)
            let v_value107: Int32 = load(v_pcmlengths, Int32.self)
            let v_arrayidx43: Int32 = (v_value107)
            store(v_arrayidx43, Int64(v_call))
            let v_pcmlengths44: Int32 = (v_vf) &+ (68)
            let v_value111: Int32 = load(v_pcmlengths44, Int32.self)
            let v_arrayidx45: Int32 = (v_value111) &+ (8)
            let v_value113: Int64 = load(v_arrayidx45, Int64.self)
            let v_sub: Int64 = v_value113 &- v_call
            store(v_arrayidx45, Int64(v_sub))
            let v_pcmlengths46: Int32 = (v_vf) &+ (68)
            let v_value117: Int32 = load(v_pcmlengths46, Int32.self)
            let v_arrayidx47: Int32 = (v_value117) &+ (8)
            let v_value119: Int64 = load(v_arrayidx47, Int64.self)
            let v_cmp48: Bool = v_value119 < 0
            if v_cmp48 {
                block = 9
                continue
            }
            block = 10
            continue
        case 9: // if.then50
            let v_pcmlengths51: Int32 = (v_vf) &+ (68)
            let v_value125: Int32 = load(v_pcmlengths51, Int32.self)
            let v_arrayidx52: Int32 = (v_value125) &+ (8)
            store(v_arrayidx52, Int64(0))
            block = 10
            continue
        case 10: // if.end53
            v_call54 = watch_ov_raw_seek(v_vf, v_value6)
            v_retval_0 = v_call54
            block = 11
            continue
        case 11: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__ov_64_seek_lap(_ v_vf: Int32, _ v_pos: Int64, _ v_localseek: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call10: Int32 = 0
    var v_call14: Int32 = 0
    var v_call3: Int32 = 0
    var v_call4: Int32 = 0
    var v_call6: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_pcm: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_value21: Int32 = 0
    var v_value30: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_pcm = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value5: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value5 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        v_call = watch__ov_initset(v_vf)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            v_retval_0 = v_call
        } else {
            v_call3 = watch_ov_info(v_vf, -1)
            v_call4 = watch_ov_halfrate_p(v_vf)
            let v_channels: Int32 = (v_call3) &+ (4)
            v_value21 = load(v_channels, Int32.self)
            let v_call5: Int32 = watch_vorbis_info_blocksize(v_call3, 0)
            let v_add: Int32 = 1 &+ v_call4
            v_shr = v_call5 >> v_add
            let v_vd: Int32 = (v_vf) &+ (480)
            v_call6 = watch_vorbis_window(v_vd, 0)
            let v_mul: Int32 = 4 &* v_value21
            v_value30 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            v_i_0 = 0
            loop3: while true {
                let v_cmp7: Bool = v_i_0 < v_value21
                if v_cmp7 {
                    let v_mul8: Int32 = 4 &* v_shr
                    let v_value40: Int32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul8)))
                    let v_arrayidx: Int32 = (v_value30) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx, Int32(v_value40))
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop3
                } else {
                    break loop3
                }
            }
            let v_vd9: Int32 = (v_vf) &+ (480)
            watch__ov_getlap(v_vf, v_call3, v_vd9, v_value30, v_shr)
            v_call10 = unsafeBitCast(Int(truncatingIfNeeded: v_localseek), to: (@convention(c) (Int32, Int64) -> Int32).self)(v_vf, v_pos)
            let v_tobool11: Bool = v_call10 != 0
            if v_tobool11 {
                v_retval_0 = v_call10
            } else {
                v_call14 = watch__ov_initprime(v_vf)
                let v_tobool15: Bool = v_call14 != 0
                if v_tobool15 {
                    v_retval_0 = v_call14
                } else {
                    let v_call18: Int32 = watch_ov_info(v_vf, -1)
                    let v_channels19: Int32 = (v_call18) &+ (4)
                    let v_value58: Int32 = load(v_channels19, Int32.self)
                    let v_call20: Int32 = watch_vorbis_info_blocksize(v_call18, 0)
                    let v_add21: Int32 = 1 &+ v_call4
                    let v_shr22: Int32 = v_call20 >> v_add21
                    let v_vd23: Int32 = (v_vf) &+ (480)
                    let v_call24: Int32 = watch_vorbis_window(v_vd23, 0)
                    let v_vd25: Int32 = (v_vf) &+ (480)
                    _ = watch_vorbis_synthesis_lapout(v_vd25, v_pcm)
                    let v_value67: Int32 = load(v_pcm, Int32.self)
                    watch__ov_splice(v_value67, v_value30, v_shr, v_shr22, v_value21, v_value58, v_call6, v_call24)
                    v_retval_0 = 0
                }
            }
        }
    }
    return v_retval_0
}

func watch__ov_d_seek_lap(_ v_vf: Int32, _ v_pos: Double, _ v_localseek: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call10: Int32 = 0
    var v_call14: Int32 = 0
    var v_call3: Int32 = 0
    var v_call4: Int32 = 0
    var v_call6: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_pcm: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_value21: Int32 = 0
    var v_value30: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_pcm = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value5: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value5 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        v_call = watch__ov_initset(v_vf)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            v_retval_0 = v_call
        } else {
            v_call3 = watch_ov_info(v_vf, -1)
            v_call4 = watch_ov_halfrate_p(v_vf)
            let v_channels: Int32 = (v_call3) &+ (4)
            v_value21 = load(v_channels, Int32.self)
            let v_call5: Int32 = watch_vorbis_info_blocksize(v_call3, 0)
            let v_add: Int32 = 1 &+ v_call4
            v_shr = v_call5 >> v_add
            let v_vd: Int32 = (v_vf) &+ (480)
            v_call6 = watch_vorbis_window(v_vd, 0)
            let v_mul: Int32 = 4 &* v_value21
            v_value30 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            v_i_0 = 0
            loop3: while true {
                let v_cmp7: Bool = v_i_0 < v_value21
                if v_cmp7 {
                    let v_mul8: Int32 = 4 &* v_shr
                    let v_value40: Int32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul8)))
                    let v_arrayidx: Int32 = (v_value30) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx, Int32(v_value40))
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop3
                } else {
                    break loop3
                }
            }
            let v_vd9: Int32 = (v_vf) &+ (480)
            watch__ov_getlap(v_vf, v_call3, v_vd9, v_value30, v_shr)
            v_call10 = unsafeBitCast(Int(truncatingIfNeeded: v_localseek), to: (@convention(c) (Int32, Double) -> Int32).self)(v_vf, v_pos)
            let v_tobool11: Bool = v_call10 != 0
            if v_tobool11 {
                v_retval_0 = v_call10
            } else {
                v_call14 = watch__ov_initprime(v_vf)
                let v_tobool15: Bool = v_call14 != 0
                if v_tobool15 {
                    v_retval_0 = v_call14
                } else {
                    let v_call18: Int32 = watch_ov_info(v_vf, -1)
                    let v_channels19: Int32 = (v_call18) &+ (4)
                    let v_value58: Int32 = load(v_channels19, Int32.self)
                    let v_call20: Int32 = watch_vorbis_info_blocksize(v_call18, 0)
                    let v_add21: Int32 = 1 &+ v_call4
                    let v_shr22: Int32 = v_call20 >> v_add21
                    let v_vd23: Int32 = (v_vf) &+ (480)
                    let v_call24: Int32 = watch_vorbis_window(v_vd23, 0)
                    let v_vd25: Int32 = (v_vf) &+ (480)
                    _ = watch_vorbis_synthesis_lapout(v_vd25, v_pcm)
                    let v_value67: Int32 = load(v_pcm, Int32.self)
                    watch__ov_splice(v_value67, v_value30, v_shr, v_shr22, v_value21, v_value58, v_call6, v_call24)
                    v_retval_0 = 0
                }
            }
        }
    }
    return v_retval_0
}

func watch__ov_getlap(_ v_vf: Int32, _ v_vi: Int32, _ v_vd: Int32, _ v_lappcm: Int32, _ v_lapsize: Int32) -> Void {
    var v_add: Int32 = 0
    var v_call: Int32 = 0
    var v_call16: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc28: Int32 = 0
    var v_inc45: Int32 = 0
    var v_lapcount_0: Int32 = 0
    var v_lapcount_1: Int32 = 0
    var v_pcm: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_spec_select42: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_pcm = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_lapcount_0 = 0
            block = 1
            continue
        case 1: // while.cond
            let v_cmp: Bool = v_lapcount_0 < v_lapsize
            if v_cmp {
                block = 2
                continue
            }
            block = 9
            continue
        case 2: // while.body
            v_call = watch_vorbis_synthesis_pcmout(v_vd, v_pcm)
            let v_tobool: Bool = v_call != 0
            if v_tobool {
                block = 3
                continue
            }
            block = 7
            continue
        case 3: // if.then
            let v_sub: Int32 = v_lapsize &- v_lapcount_0
            let v_cmp1: Bool = v_call > v_sub
            let v_sub3: Int32 = v_lapsize &- v_lapcount_0
            v_spec_select = v_cmp1 ? v_sub3 : v_call
            v_i_0 = 0
            block = 4
            continue
        case 4: // for.cond
            let v_channels: Int32 = (v_vi) &+ (4)
            let v_value32: Int32 = load(v_channels, Int32.self)
            let v_cmp4: Bool = v_i_0 < v_value32
            if v_cmp4 {
                block = 5
                continue
            }
            block = 6
            continue
        case 5: // for.body
            let v_arrayidx: Int32 = (v_lappcm) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value37: Int32 = load(v_arrayidx, Int32.self)
            let v_add_ptr: Int32 = (v_value37) &+ (Int32(truncatingIfNeeded: v_lapcount_0) &* 4)
            let v_value39: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx5: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value41: Int32 = load(v_arrayidx5, Int32.self)
            let v_mul: Int32 = 4 &* v_spec_select
            watch_llvm_memcpy_p0_p0_i32(v_add_ptr, v_value41, v_mul, false)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 4
            continue
        case 6: // for.end
            v_add = v_lapcount_0 &+ v_spec_select
            _ = watch_vorbis_synthesis_read(v_vd, v_spec_select)
            v_lapcount_1 = v_add
            block = 8
            continue
        case 7: // if.else
            let v_call7: Int32 = watch__fetch_and_process_packet(v_vf, 0, 1, 0)
            let v_cmp8: Bool = v_call7 == -2
            if v_cmp8 {
                block = 9
                continue
            }
            v_lapcount_1 = v_lapcount_0
            block = 8
            continue
        case 8: // if.end11
            v_lapcount_0 = v_lapcount_1
            block = 1
            continue
        case 9: // while.end
            let v_cmp12: Bool = v_lapcount_0 < v_lapsize
            if v_cmp12 {
                block = 10
                continue
            }
            block = 17
            continue
        case 10: // if.then13
            let v_vd15: Int32 = (v_vf) &+ (480)
            v_call16 = watch_vorbis_synthesis_lapout(v_vd15, v_pcm)
            let v_cmp17: Bool = v_call16 == 0
            if v_cmp17 {
                v_i_1 = 0
                block = 11
                continue
            }
            block = 13
            continue
        case 11: // for.cond19
            let v_channels20: Int32 = (v_vi) &+ (4)
            let v_value70: Int32 = load(v_channels20, Int32.self)
            let v_cmp21: Bool = v_i_1 < v_value70
            if v_cmp21 {
                block = 12
                continue
            }
            block = 17
            continue
        case 12: // for.body22
            let v_arrayidx23: Int32 = (v_lappcm) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value74: Int32 = load(v_arrayidx23, Int32.self)
            let v_add_ptr24: Int32 = (v_value74) &+ (Int32(truncatingIfNeeded: v_lapcount_0) &* 4)
            let v_mul25: Int32 = 4 &* v_lapsize
            let v_sub26: Int32 = v_mul25 &- v_lapcount_0
            watch_llvm_memset_p0_i32(v_add_ptr24, 0, v_sub26, false)
            v_inc28 = v_i_1 &+ 1
            v_i_1 = v_inc28
            block = 11
            continue
        case 13: // if.else30
            let v_sub31: Int32 = v_lapsize &- v_lapcount_0
            let v_cmp32: Bool = v_call16 > v_sub31
            let v_sub34: Int32 = v_lapsize &- v_lapcount_0
            v_spec_select42 = v_cmp32 ? v_sub34 : v_call16
            v_i_2 = 0
            block = 14
            continue
        case 14: // for.cond36
            let v_channels37: Int32 = (v_vi) &+ (4)
            let v_value91: Int32 = load(v_channels37, Int32.self)
            let v_cmp38: Bool = v_i_2 < v_value91
            if v_cmp38 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // for.body39
            let v_arrayidx40: Int32 = (v_lappcm) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value96: Int32 = load(v_arrayidx40, Int32.self)
            let v_add_ptr41: Int32 = (v_value96) &+ (Int32(truncatingIfNeeded: v_lapcount_0) &* 4)
            let v_value98: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx42: Int32 = (v_value98) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            let v_value100: Int32 = load(v_arrayidx42, Int32.self)
            let v_mul43: Int32 = 4 &* v_spec_select42
            watch_llvm_memcpy_p0_p0_i32(v_add_ptr41, v_value100, v_mul43, false)
            v_inc45 = v_i_2 &+ 1
            v_i_2 = v_inc45
            block = 14
            continue
        case 16: // for.end46
            let _: Int32 = v_lapcount_0 &+ v_spec_select42
            block = 17
            continue
        case 17: // if.end49
            return
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__ov_initprime(_ v_vf: Int32) -> Int32 {
    var v_call4: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_vd1: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_vd1 = (v_vf) &+ (480)
            block = 1
            continue
        case 1: // while.body
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value6: Int32 = load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value6 == 4
            if v_cmp {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // if.then
            let v_call: Int32 = watch_vorbis_synthesis_pcmout(v_vd1, 0)
            let v_tobool: Bool = v_call != 0
            if v_tobool {
                v_retval_0 = 0
                block = 4
                continue
            }
            block = 3
            continue
        case 3: // if.end3
            v_call4 = watch__fetch_and_process_packet(v_vf, 0, 1, 0)
            let v_cmp5: Bool = v_call4 < 0
            let v_cmp6: Bool = v_call4 != -3
            let v_or_cond: Bool = v_cmp5 && v_cmp6
            if v_or_cond {
                v_retval_0 = v_call4
                block = 4
                continue
            }
            block = 1
            continue
        case 4: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__ov_initset(_ v_vf: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_retval_0: Int32 = 0
    loop1: while true {
        let v_ready_state: Int32 = (v_vf) &+ (88)
        let v_value5: Int32 = load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value5 == 4
        if v_cmp {
            v_retval_0 = 0
            break loop1
        } else {
            v_call = watch__fetch_and_process_packet(v_vf, 0, 1, 0)
            let v_cmp1: Bool = v_call < 0
            let v_cmp2: Bool = v_call != -3
            let v_or_cond: Bool = v_cmp1 && v_cmp2
            if v_or_cond {
                v_retval_0 = v_call
                break loop1
            } else {
                continue loop1
            }
        }
    }
    return v_retval_0
}

func watch__ov_open1(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32, _ v_callbacks_coerce: SIMD4<Int32>) -> Int32 {
    var v_call: Int32 = 0
    var v_call19: Int32 = 0
    var v_callbacks_coerce_fca_0_extract: Int32 = 0
    var v_callbacks_coerce_fca_2_extract: Int32 = 0
    var v_callbacks_coerce_fca_3_extract: Int32 = 0
    var v_cond: Int32 = 0
    var v_serialno_list: Int32 = 0
    var v_serialno_list_size: Int32 = 0
    var v_value9: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_serialno_list = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    v_serialno_list_size = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    v_callbacks_coerce_fca_0_extract = v_callbacks_coerce[0]
    let v_callbacks_coerce_fca_1_extract: Int32 = v_callbacks_coerce[1]
    v_value9 = Int32(truncatingIfNeeded: v_callbacks_coerce_fca_1_extract)
    v_callbacks_coerce_fca_2_extract = v_callbacks_coerce[2]
    v_callbacks_coerce_fca_3_extract = v_callbacks_coerce[3]
    let v_tobool: Bool = v_f != 0
    let v_tobool1: Bool = v_value9 != 0
    let v_or_cond: Bool = v_tobool ? v_tobool1 : false
    if v_or_cond {
        v_call = unsafeBitCast(Int(truncatingIfNeeded: v_value9), to: (@convention(c) (Int32, Int64, Int32) -> Int32).self)(v_f, 0, 1)
        v_cond = v_call
    } else {
        v_cond = -1
    }
    store(v_serialno_list, Int32(0))
    store(v_serialno_list_size, Int32(0))
    watch_llvm_memset_p0_i32(v_vf, 0, 720, false)
    let v_datasource: Int32 = (v_vf)
    store(v_datasource, Int32(v_f))
    let v_callbacks3: Int32 = (v_vf) &+ (704)
    store(v_callbacks3, Int32(v_callbacks_coerce_fca_0_extract))
    let v_callbacks_sroa_2_0_callbacks3_sroa_idx: Int32 = (v_callbacks3) &+ (4)
    store(v_callbacks_sroa_2_0_callbacks3_sroa_idx, Int32(v_value9))
    let v_callbacks_sroa_5_0_callbacks3_sroa_idx: Int32 = (v_callbacks3) &+ (8)
    store(v_callbacks_sroa_5_0_callbacks3_sroa_idx, Int32(v_callbacks_coerce_fca_2_extract))
    let v_callbacks_sroa_6_0_callbacks3_sroa_idx: Int32 = (v_callbacks3) &+ (12)
    store(v_callbacks_sroa_6_0_callbacks3_sroa_idx, Int32(v_callbacks_coerce_fca_3_extract))
    let v_oy: Int32 = (v_vf) &+ (24)
    _ = watch_ogg_sync_init(v_oy)
    let v_tobool5: Bool = v_initial != 0
    if v_tobool5 {
        let v_oy6: Int32 = (v_vf) &+ (24)
        let v_call7: Int32 = watch_ogg_sync_buffer(v_oy6, v_ibytes)
        watch_llvm_memcpy_p0_p0_i32(v_call7, v_initial, v_ibytes, false)
        let v_oy8: Int32 = (v_vf) &+ (24)
        _ = watch_ogg_sync_wrote(v_oy8, v_ibytes)
    } else {
    }
    let v_cmp: Bool = v_cond != -1
    if v_cmp {
        let v_seekable: Int32 = (v_vf) &+ (4)
        store(v_seekable, Int32(1))
    } else {
    }
    let v_links: Int32 = (v_vf) &+ (52)
    store(v_links, Int32(1))
    let v_links12: Int32 = (v_vf) &+ (52)
    let v_value62: Int32 = load(v_links12, Int32.self)
    let v_call13: Int32 = watch_calloc(v_value62, 32)
    let v_vi: Int32 = (v_vf) &+ (72)
    store(v_vi, Int32(v_call13))
    let v_links14: Int32 = (v_vf) &+ (52)
    let v_value68: Int32 = load(v_links14, Int32.self)
    let v_call15: Int32 = watch_calloc(v_value68, 16)
    let v_vc: Int32 = (v_vf) &+ (76)
    store(v_vc, Int32(v_call15))
    let v_os: Int32 = (v_vf) &+ (120)
    _ = watch_ogg_stream_init(v_os, -1)
    let v_vi17: Int32 = (v_vf) &+ (72)
    let v_value76: Int32 = load(v_vi17, Int32.self)
    let v_vc18: Int32 = (v_vf) &+ (76)
    let v_value78: Int32 = load(v_vc18, Int32.self)
    v_call19 = watch__fetch_headers(v_vf, v_value76, v_value78, v_serialno_list, v_serialno_list_size, 0)
    let v_cmp20: Bool = v_call19 < 0
    if v_cmp20 {
        let v_datasource22: Int32 = (v_vf)
        store(v_datasource22, Int32(0))
        _ = watch_ov_clear(v_vf)
    } else {
        let v_value91: Int32 = load(v_serialno_list_size, Int32.self)
        let v_add: Int32 = v_value91 &+ 2
        let v_call24: Int32 = watch_calloc(v_add, 4)
        let v_serialnos: Int32 = (v_vf) &+ (64)
        store(v_serialnos, Int32(v_call24))
        let v_os25: Int32 = (v_vf) &+ (120)
        let v_serialno: Int32 = (v_os25) &+ (336)
        let v_value98: Int32 = load(v_serialno, Int32.self)
        let v_current_serialno: Int32 = (v_vf) &+ (92)
        store(v_current_serialno, Int32(v_value98))
        let v_serialnos26: Int32 = (v_vf) &+ (64)
        let v_value102: Int32 = load(v_serialnos26, Int32.self)
        let v_arrayidx: Int32 = (v_value102)
        store(v_arrayidx, Int32(v_value98))
        let v_value105: Int32 = load(v_serialno_list_size, Int32.self)
        let v_serialnos27: Int32 = (v_vf) &+ (64)
        let v_value107: Int32 = load(v_serialnos27, Int32.self)
        let v_arrayidx28: Int32 = (v_value107) &+ (4)
        store(v_arrayidx28, Int32(v_value105))
        let v_serialnos29: Int32 = (v_vf) &+ (64)
        let v_value111: Int32 = load(v_serialnos29, Int32.self)
        let v_add_ptr: Int32 = (v_value111) &+ (8)
        let v_value113: Int32 = load(v_serialno_list, Int32.self)
        let v_value114: Int32 = load(v_serialno_list_size, Int32.self)
        let v_mul: Int32 = v_value114 &* 4
        watch_llvm_memcpy_p0_p0_i32(v_add_ptr, v_value113, v_mul, false)
        let v_call30: Int32 = watch_calloc(1, 8)
        let v_offsets: Int32 = (v_vf) &+ (56)
        store(v_offsets, Int32(v_call30))
        let v_call31: Int32 = watch_calloc(1, 8)
        let v_dataoffsets: Int32 = (v_vf) &+ (60)
        store(v_dataoffsets, Int32(v_call31))
        let v_offsets32: Int32 = (v_vf) &+ (56)
        let v_value124: Int32 = load(v_offsets32, Int32.self)
        let v_arrayidx33: Int32 = (v_value124)
        store(v_arrayidx33, Int64(0))
        let v_offset: Int32 = (v_vf) &+ (8)
        let v_value128: Int64 = load(v_offset, Int64.self)
        let v_dataoffsets34: Int32 = (v_vf) &+ (60)
        let v_value130: Int32 = load(v_dataoffsets34, Int32.self)
        let v_arrayidx35: Int32 = (v_value130)
        store(v_arrayidx35, Int64(v_value128))
        let v_ready_state: Int32 = (v_vf) &+ (88)
        store(v_ready_state, Int32(1))
    }
    let v_value136: Int32 = load(v_serialno_list, Int32.self)
    let v_tobool37: Bool = v_value136 != 0
    if v_tobool37 {
        let v_value141: Int32 = load(v_serialno_list, Int32.self)
        watch_free(v_value141)
    } else {
    }
    return v_call19
}

func watch__ov_open2(_ v_vf: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value2: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value2 != 1
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_ready_state1: Int32 = (v_vf) &+ (88)
        store(v_ready_state1, Int32(2))
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value11: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value11 != 0
        if v_tobool {
            v_call = watch__open_seekable2(v_vf)
            let v_tobool3: Bool = v_call != 0
            if v_tobool3 {
                let v_datasource: Int32 = (v_vf)
                store(v_datasource, Int32(0))
                _ = watch_ov_clear(v_vf)
                v_retval_0 = v_call
            } else {
                v_retval_0 = v_call
            }
        } else {
            let v_ready_state7: Int32 = (v_vf) &+ (88)
            store(v_ready_state7, Int32(3))
            v_retval_0 = 0
        }
    }
    return v_retval_0
}

func watch__ov_splice(_ v_pcm: Int32, _ v_lappcm: Int32, _ v_n1: Int32, _ v_n2: Int32, _ v_ch1: Int32, _ v_ch2: Int32, _ v_w1: Int32, _ v_w2: Int32) -> Void {
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc16: Int32 = 0
    var v_inc36: Int32 = 0
    var v_inc39: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_spec_select31: Int32 = 0
    var v_value24: Int32 = 0
    var v_value26: Int32 = 0
    var v_value61: Int32 = 0
    let v_cmp: Bool = v_n1 > v_n2
    v_spec_select = v_cmp ? v_n2 : v_n1
    v_spec_select31 = v_cmp ? v_w2 : v_w1
    v_j_0 = 0
    loop1: while true {
        let v_cmp1: Bool = v_j_0 < v_ch1
        let v_cmp2: Bool = v_j_0 < v_ch2
        let v_spec_select32: Bool = v_cmp1 ? v_cmp2 : false
        if v_spec_select32 {
            let v_arrayidx: Int32 = (v_lappcm) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            v_value24 = load(v_arrayidx, Int32.self)
            let v_arrayidx3: Int32 = (v_pcm) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            v_value26 = load(v_arrayidx3, Int32.self)
            v_i_0 = 0
            loop3: while true {
                let v_cmp5: Bool = v_i_0 < v_spec_select
                if v_cmp5 {
                    let v_arrayidx7: Int32 = (v_spec_select31) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value35: Float = load(v_arrayidx7, Float.self)
                    let v_arrayidx8: Int32 = (v_spec_select31) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value37: Float = load(v_arrayidx8, Float.self)
                    let v_mul: Float = v_value35 * v_value37
                    let v_conv: Double = Double(v_mul)
                    let v_sub: Double = Double(bitPattern: 4607182418800017408) - v_conv
                    let v_conv9: Float = Float(v_sub)
                    let v_arrayidx10: Int32 = (v_value26) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value43: Float = load(v_arrayidx10, Float.self)
                    let v_mul11: Float = v_value43 * v_mul
                    let v_arrayidx12: Int32 = (v_value24) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    let v_value46: Float = load(v_arrayidx12, Float.self)
                    let v_mul13: Float = v_value46 * v_conv9
                    let v_add: Float = v_mul11 + v_mul13
                    let v_arrayidx14: Int32 = (v_value26) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                    store(v_arrayidx14, Float(v_add))
                    v_inc = v_i_0 &+ 1
                    v_i_0 = v_inc
                    continue loop3
                } else {
                    break loop3
                }
            }
            v_inc16 = v_j_0 &+ 1
            v_j_0 = v_inc16
            continue loop1
        } else {
            v_j_1 = v_j_0
            break loop1
        }
    }
    loop6: while true {
        let v_cmp19: Bool = v_j_1 < v_ch2
        if v_cmp19 {
            let v_arrayidx23: Int32 = (v_pcm) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            v_value61 = load(v_arrayidx23, Int32.self)
            v_i_1 = 0
            loop8: while true {
                let v_cmp25: Bool = v_i_1 < v_spec_select
                if v_cmp25 {
                    let v_arrayidx29: Int32 = (v_spec_select31) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value70: Float = load(v_arrayidx29, Float.self)
                    let v_arrayidx30: Int32 = (v_spec_select31) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value72: Float = load(v_arrayidx30, Float.self)
                    let v_mul31: Float = v_value70 * v_value72
                    let v_arrayidx32: Int32 = (v_value61) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    let v_value75: Float = load(v_arrayidx32, Float.self)
                    let v_mul33: Float = v_value75 * v_mul31
                    let v_arrayidx34: Int32 = (v_value61) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                    store(v_arrayidx34, Float(v_mul33))
                    v_inc36 = v_i_1 &+ 1
                    v_i_1 = v_inc36
                    continue loop8
                } else {
                    break loop8
                }
            }
            v_inc39 = v_j_1 &+ 1
            v_j_1 = v_inc39
            continue loop6
        } else {
            break loop6
        }
    }
    return
}

func watch__seek_helper(_ v_vf: Int32, _ v_offset: Int64) -> Int32 {
    var v_retval_0: Int32 = 0
    let v_datasource: Int32 = (v_vf)
    let v_value3: Int32 = load(v_datasource, Int32.self)
    let v_tobool: Bool = v_value3 != 0
    if v_tobool {
        let v_offset1: Int32 = (v_vf) &+ (8)
        let v_value10: Int64 = load(v_offset1, Int64.self)
        let v_cmp: Bool = v_value10 != v_offset
        if v_cmp {
            let v_callbacks: Int32 = (v_vf) &+ (704)
            let v_seek_func: Int32 = (v_callbacks) &+ (4)
            let v_value16: Int32 = load(v_seek_func, Int32.self)
            let v_tobool3: Bool = v_value16 != 0
            if v_tobool3 {
                let v_callbacks4: Int32 = (v_vf) &+ (704)
                let v_seek_func5: Int32 = (v_callbacks4) &+ (4)
                let v_value22: Int32 = load(v_seek_func5, Int32.self)
                let v_datasource6: Int32 = (v_vf)
                let v_value24: Int32 = load(v_datasource6, Int32.self)
                let v_call: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_value22), to: (@convention(c) (Int32, Int64, Int32) -> Int32).self)(v_value24, v_offset, 0)
                let v_cmp7: Bool = v_call == -1
                if v_cmp7 {
                    v_retval_0 = -128
                } else {
                    let v_offset9: Int32 = (v_vf) &+ (8)
                    store(v_offset9, Int64(v_offset))
                    let v_oy: Int32 = (v_vf) &+ (24)
                    _ = watch_ogg_sync_reset(v_oy)
                    v_retval_0 = 0
                }
            } else {
                v_retval_0 = -128
            }
        } else {
            v_retval_0 = 0
        }
    } else {
        v_retval_0 = -129
    }
    return v_retval_0
}

func watch_host_is_big_endian() -> Int32 {
    let v_conv: Int32 = Int32(truncatingIfNeeded: UInt8(bitPattern: -50))
    let v_cmp: Bool = v_conv == 254
    let v__: Int32 = v_cmp ? 1 : 0
    return v__
}

@_spi(Port) public func watch_ov_bitrate(_ v_vf: Int32, _ v_i: Int32) -> Int32 {
    var v_add13: Int64 = 0
    var v_bits_0: Int64 = 0
    var v_call: Int32 = 0
    var v_conv17: Int32 = 0
    var v_conv31: Int32 = 0
    var v_div58: Int32 = 0
    var v_i9_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value133: Int32 = 0
    var v_value97: Int32 = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value3: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value3 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_links: Int32 = (v_vf) &+ (52)
        let v_value10: Int32 = load(v_links, Int32.self)
        let v_cmp1: Bool = v_i >= v_value10
        if v_cmp1 {
            v_retval_0 = -131
        } else {
            let v_seekable: Int32 = (v_vf) &+ (4)
            let v_value15: Int32 = load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value15 == 0
            let v_cmp4: Bool = v_i != 0
            let v_or_cond: Bool = v_tobool && v_cmp4
            if v_or_cond {
                v_call = watch_ov_bitrate(v_vf, 0)
                v_retval_0 = v_call
            } else {
                let v_cmp7: Bool = v_i < 0
                if v_cmp7 {
                    (v_bits_0, v_i9_0) = (0, 0)
                    loop5: while true {
                        let v_links10: Int32 = (v_vf) &+ (52)
                        let v_value35: Int32 = load(v_links10, Int32.self)
                        let v_cmp11: Bool = v_i9_0 < v_value35
                        if v_cmp11 {
                            let v_offsets: Int32 = (v_vf) &+ (56)
                            let v_value40: Int32 = load(v_offsets, Int32.self)
                            let v_add: Int32 = v_i9_0 &+ 1
                            let v_arrayidx: Int32 = (v_value40) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
                            let v_value43: Int64 = load(v_arrayidx, Int64.self)
                            let v_dataoffsets: Int32 = (v_vf) &+ (60)
                            let v_value45: Int32 = load(v_dataoffsets, Int32.self)
                            let v_arrayidx12: Int32 = (v_value45) &+ (Int32(truncatingIfNeeded: v_i9_0) &* 8)
                            let v_value47: Int64 = load(v_arrayidx12, Int64.self)
                            let v_sub: Int64 = v_value43 &- v_value47
                            let v_mul: Int64 = v_sub &* 8
                            v_add13 = v_bits_0 &+ v_mul
                            v_inc = v_i9_0 &+ 1
                            (v_bits_0, v_i9_0) = (v_add13, v_inc)
                            continue loop5
                        } else {
                            break loop5
                        }
                    }
                    let v_conv: Double = Double(v_bits_0)
                    let v_call14: Double = watch_ov_time_total(v_vf, -1)
                    let v_div: Double = v_conv / v_call14
                    let v_conv15: Float = Float(v_div)
                    let v_conv16: Double = Double(v_conv15)
                    let v_value57: Double = watch_llvm_rint_f64(v_conv16)
                    v_conv17 = truncateInteger(v_value57, Int32.self)
                    v_retval_0 = v_conv17
                } else {
                    let v_seekable18: Int32 = (v_vf) &+ (4)
                    let v_value62: Int32 = load(v_seekable18, Int32.self)
                    let v_tobool19: Bool = v_value62 != 0
                    if v_tobool19 {
                        let v_offsets21: Int32 = (v_vf) &+ (56)
                        let v_value68: Int32 = load(v_offsets21, Int32.self)
                        let v_add22: Int32 = v_i &+ 1
                        let v_arrayidx23: Int32 = (v_value68) &+ (Int32(truncatingIfNeeded: v_add22) &* 8)
                        let v_value71: Int64 = load(v_arrayidx23, Int64.self)
                        let v_dataoffsets24: Int32 = (v_vf) &+ (60)
                        let v_value73: Int32 = load(v_dataoffsets24, Int32.self)
                        let v_arrayidx25: Int32 = (v_value73) &+ (Int32(truncatingIfNeeded: v_i) &* 8)
                        let v_value75: Int64 = load(v_arrayidx25, Int64.self)
                        let v_sub26: Int64 = v_value71 &- v_value75
                        let v_mul27: Int64 = v_sub26 &* 8
                        let v_conv28: Double = Double(v_mul27)
                        let v_call29: Double = watch_ov_time_total(v_vf, v_i)
                        let v_div30: Double = v_conv28 / v_call29
                        let v_value81: Double = watch_llvm_rint_f64(v_div30)
                        v_conv31 = truncateInteger(v_value81, Int32.self)
                        v_retval_0 = v_conv31
                    } else {
                        let v_vi: Int32 = (v_vf) &+ (72)
                        let v_value85: Int32 = load(v_vi, Int32.self)
                        let v_arrayidx33: Int32 = (v_value85) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                        let v_bitrate_nominal: Int32 = (v_arrayidx33) &+ (16)
                        let v_value88: Int32 = load(v_bitrate_nominal, Int32.self)
                        let v_cmp34: Bool = v_value88 > 0
                        if v_cmp34 {
                            let v_vi37: Int32 = (v_vf) &+ (72)
                            let v_value94: Int32 = load(v_vi37, Int32.self)
                            let v_arrayidx38: Int32 = (v_value94) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                            let v_bitrate_nominal39: Int32 = (v_arrayidx38) &+ (16)
                            v_value97 = load(v_bitrate_nominal39, Int32.self)
                            v_retval_0 = v_value97
                        } else {
                            let v_vi41: Int32 = (v_vf) &+ (72)
                            let v_value100: Int32 = load(v_vi41, Int32.self)
                            let v_arrayidx42: Int32 = (v_value100) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                            let v_bitrate_upper: Int32 = (v_arrayidx42) &+ (12)
                            let v_value103: Int32 = load(v_bitrate_upper, Int32.self)
                            let v_cmp43: Bool = v_value103 > 0
                            if v_cmp43 {
                                let v_vi46: Int32 = (v_vf) &+ (72)
                                let v_value108: Int32 = load(v_vi46, Int32.self)
                                let v_arrayidx47: Int32 = (v_value108) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                                let v_bitrate_lower: Int32 = (v_arrayidx47) &+ (20)
                                let v_value111: Int32 = load(v_bitrate_lower, Int32.self)
                                let v_cmp48: Bool = v_value111 > 0
                                if v_cmp48 {
                                    let v_vi51: Int32 = (v_vf) &+ (72)
                                    let v_value117: Int32 = load(v_vi51, Int32.self)
                                    let v_arrayidx52: Int32 = (v_value117) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                                    let v_bitrate_upper53: Int32 = (v_arrayidx52) &+ (12)
                                    let v_value120: Int32 = load(v_bitrate_upper53, Int32.self)
                                    let v_vi54: Int32 = (v_vf) &+ (72)
                                    let v_value122: Int32 = load(v_vi54, Int32.self)
                                    let v_arrayidx55: Int32 = (v_value122) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                                    let v_bitrate_lower56: Int32 = (v_arrayidx55) &+ (20)
                                    let v_value125: Int32 = load(v_bitrate_lower56, Int32.self)
                                    let v_add57: Int32 = v_value120 &+ v_value125
                                    v_div58 = v_add57 / 2
                                    v_retval_0 = v_div58
                                } else {
                                    let v_vi60: Int32 = (v_vf) &+ (72)
                                    let v_value130: Int32 = load(v_vi60, Int32.self)
                                    let v_arrayidx61: Int32 = (v_value130) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                                    let v_bitrate_upper62: Int32 = (v_arrayidx61) &+ (12)
                                    v_value133 = load(v_bitrate_upper62, Int32.self)
                                    v_retval_0 = v_value133
                                }
                            } else {
                                v_retval_0 = -1
                            }
                        }
                    }
                }
            }
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_bitrate_instant(_ v_vf: Int32) -> Int32 {
    var v_cond: Int32 = 0
    var v_conv5: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value9: Int32 = 0
    let v_seekable: Int32 = (v_vf) &+ (4)
    let v_value2: Int32 = load(v_seekable, Int32.self)
    let v_tobool: Bool = v_value2 != 0
    if v_tobool {
        let v_current_link: Int32 = (v_vf) &+ (96)
        v_value9 = load(v_current_link, Int32.self)
        v_cond = v_value9
    } else {
        v_cond = 0
    }
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value13: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value13 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_samptrack: Int32 = (v_vf) &+ (112)
        let v_value19: Double = load(v_samptrack, Double.self)
        let v_cmp1: Bool = v_value19 == Double(bitPattern: 0)
        if v_cmp1 {
            v_retval_0 = -1
        } else {
            let v_bittrack: Int32 = (v_vf) &+ (104)
            let v_value24: Double = load(v_bittrack, Double.self)
            let v_samptrack4: Int32 = (v_vf) &+ (112)
            let v_value26: Double = load(v_samptrack4, Double.self)
            let v_div: Double = v_value24 / v_value26
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value29: Int32 = load(v_vi, Int32.self)
            let v_arrayidx: Int32 = (v_value29) &+ (Int32(truncatingIfNeeded: v_cond) &* 32)
            let v_rate: Int32 = (v_arrayidx) &+ (8)
            let v_value32: Int32 = load(v_rate, Int32.self)
            let v_conv: Double = Double(v_value32)
            let v_mul: Double = v_div * v_conv
            let v_add: Double = v_mul + Double(bitPattern: 4602678819172646912)
            v_conv5 = truncateInteger(v_add, Int32.self)
            let v_bittrack6: Int32 = (v_vf) &+ (104)
            store(v_bittrack6, Double(Double(bitPattern: 0)))
            let v_samptrack7: Int32 = (v_vf) &+ (112)
            store(v_samptrack7, Double(Double(bitPattern: 0)))
            v_retval_0 = v_conv5
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_clear(_ v_vf: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    let v_tobool: Bool = v_vf != 0
    if v_tobool {
        let v_vb: Int32 = (v_vf) &+ (592)
        _ = watch_vorbis_block_clear(v_vb)
        let v_vd: Int32 = (v_vf) &+ (480)
        watch_vorbis_dsp_clear(v_vd)
        let v_os: Int32 = (v_vf) &+ (120)
        _ = watch_ogg_stream_clear(v_os)
        let v_vi: Int32 = (v_vf) &+ (72)
        let v_value16: Int32 = load(v_vi, Int32.self)
        let v_tobool2: Bool = v_value16 != 0
        if v_tobool2 {
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value22: Int32 = load(v_links, Int32.self)
            let v_tobool3: Bool = v_value22 != 0
            if v_tobool3 {
                v_i_0 = 0
                loop3: while true {
                    let v_links5: Int32 = (v_vf) &+ (52)
                    let v_value30: Int32 = load(v_links5, Int32.self)
                    let v_cmp: Bool = v_i_0 < v_value30
                    if v_cmp {
                        let v_vi6: Int32 = (v_vf) &+ (72)
                        let v_value35: Int32 = load(v_vi6, Int32.self)
                        let v_add_ptr: Int32 = (v_value35) &+ (Int32(truncatingIfNeeded: v_i_0) &* 32)
                        watch_vorbis_info_clear(v_add_ptr)
                        let v_vc: Int32 = (v_vf) &+ (76)
                        let v_value40: Int32 = load(v_vc, Int32.self)
                        let v_add_ptr7: Int32 = (v_value40) &+ (Int32(truncatingIfNeeded: v_i_0) &* 16)
                        watch_vorbis_comment_clear(v_add_ptr7)
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop3
                    } else {
                        break loop3
                    }
                }
                let v_vi8: Int32 = (v_vf) &+ (72)
                let v_value46: Int32 = load(v_vi8, Int32.self)
                watch_free(v_value46)
                let v_vc9: Int32 = (v_vf) &+ (76)
                let v_value50: Int32 = load(v_vc9, Int32.self)
                watch_free(v_value50)
            } else {
            }
        } else {
        }
        let v_dataoffsets: Int32 = (v_vf) &+ (60)
        let v_value54: Int32 = load(v_dataoffsets, Int32.self)
        let v_tobool10: Bool = v_value54 != 0
        if v_tobool10 {
            let v_dataoffsets12: Int32 = (v_vf) &+ (60)
            let v_value60: Int32 = load(v_dataoffsets12, Int32.self)
            watch_free(v_value60)
        } else {
        }
        let v_pcmlengths: Int32 = (v_vf) &+ (68)
        let v_value64: Int32 = load(v_pcmlengths, Int32.self)
        let v_tobool14: Bool = v_value64 != 0
        if v_tobool14 {
            let v_pcmlengths16: Int32 = (v_vf) &+ (68)
            let v_value70: Int32 = load(v_pcmlengths16, Int32.self)
            watch_free(v_value70)
        } else {
        }
        let v_serialnos: Int32 = (v_vf) &+ (64)
        let v_value74: Int32 = load(v_serialnos, Int32.self)
        let v_tobool18: Bool = v_value74 != 0
        if v_tobool18 {
            let v_serialnos20: Int32 = (v_vf) &+ (64)
            let v_value80: Int32 = load(v_serialnos20, Int32.self)
            watch_free(v_value80)
        } else {
        }
        let v_offsets: Int32 = (v_vf) &+ (56)
        let v_value84: Int32 = load(v_offsets, Int32.self)
        let v_tobool22: Bool = v_value84 != 0
        if v_tobool22 {
            let v_offsets24: Int32 = (v_vf) &+ (56)
            let v_value90: Int32 = load(v_offsets24, Int32.self)
            watch_free(v_value90)
        } else {
        }
        let v_oy: Int32 = (v_vf) &+ (24)
        _ = watch_ogg_sync_clear(v_oy)
        let v_datasource: Int32 = (v_vf)
        let v_value97: Int32 = load(v_datasource, Int32.self)
        let v_tobool27: Bool = v_value97 != 0
        if v_tobool27 {
            let v_callbacks: Int32 = (v_vf) &+ (704)
            let v_close_func: Int32 = (v_callbacks) &+ (8)
            let v_value104: Int32 = load(v_close_func, Int32.self)
            let v_tobool29: Bool = v_value104 != 0
            if v_tobool29 {
                let v_callbacks31: Int32 = (v_vf) &+ (704)
                let v_close_func32: Int32 = (v_callbacks31) &+ (8)
                let v_value110: Int32 = load(v_close_func32, Int32.self)
                let v_datasource33: Int32 = (v_vf)
                let v_value112: Int32 = load(v_datasource33, Int32.self)
                _ = unsafeBitCast(Int(truncatingIfNeeded: v_value110), to: (@convention(c) (Int32) -> Int32).self)(v_value112)
            } else {
            }
        } else {
        }
        watch_llvm_memset_p0_i32(v_vf, 0, 720, false)
    } else {
    }
    return 0
}

@_spi(Port) public func watch_ov_comment(_ v_vf: Int32, _ v_link: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_add_ptr10: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value27: Int32 = 0
    var v_value39: Int32 = 0
    let v_seekable: Int32 = (v_vf) &+ (4)
    let v_value3: Int32 = load(v_seekable, Int32.self)
    let v_tobool: Bool = v_value3 != 0
    if v_tobool {
        let v_cmp: Bool = v_link < 0
        if v_cmp {
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value14: Int32 = load(v_ready_state, Int32.self)
            let v_cmp2: Bool = v_value14 >= 3
            if v_cmp2 {
                let v_vc: Int32 = (v_vf) &+ (76)
                let v_value20: Int32 = load(v_vc, Int32.self)
                let v_current_link: Int32 = (v_vf) &+ (96)
                let v_value22: Int32 = load(v_current_link, Int32.self)
                v_add_ptr = (v_value20) &+ (Int32(truncatingIfNeeded: v_value22) &* 16)
                v_retval_0 = v_add_ptr
            } else {
                let v_vc4: Int32 = (v_vf) &+ (76)
                v_value27 = load(v_vc4, Int32.self)
                v_retval_0 = v_value27
            }
        } else {
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value30: Int32 = load(v_links, Int32.self)
            let v_cmp6: Bool = v_link >= v_value30
            if v_cmp6 {
                v_retval_0 = 0
            } else {
                let v_vc9: Int32 = (v_vf) &+ (76)
                let v_value35: Int32 = load(v_vc9, Int32.self)
                v_add_ptr10 = (v_value35) &+ (Int32(truncatingIfNeeded: v_link) &* 16)
                v_retval_0 = v_add_ptr10
            }
        }
    } else {
        let v_vc12: Int32 = (v_vf) &+ (76)
        v_value39 = load(v_vc12, Int32.self)
        v_retval_0 = v_value39
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_crosslap(_ v_vf1: Int32, _ v_vf2: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call10: Int32 = 0
    var v_call14: Int32 = 0
    var v_call15: Int32 = 0
    var v_call22: Int32 = 0
    var v_call24: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_pcm: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_shr21: Int32 = 0
    var v_value37: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_pcm = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    let v_cmp: Bool = v_vf1 == v_vf2
    if v_cmp {
        v_retval_0 = 0
    } else {
        let v_ready_state: Int32 = (v_vf1) &+ (88)
        let v_value9: Int32 = load(v_ready_state, Int32.self)
        let v_cmp1: Bool = v_value9 < 2
        if v_cmp1 {
            v_retval_0 = -131
        } else {
            let v_ready_state4: Int32 = (v_vf2) &+ (88)
            let v_value14: Int32 = load(v_ready_state4, Int32.self)
            let v_cmp5: Bool = v_value14 < 2
            if v_cmp5 {
                v_retval_0 = -131
            } else {
                v_call = watch__ov_initset(v_vf1)
                let v_tobool: Bool = v_call != 0
                if v_tobool {
                    v_retval_0 = v_call
                } else {
                    v_call10 = watch__ov_initprime(v_vf2)
                    let v_tobool11: Bool = v_call10 != 0
                    if v_tobool11 {
                        v_retval_0 = v_call10
                    } else {
                        v_call14 = watch_ov_info(v_vf1, -1)
                        v_call15 = watch_ov_info(v_vf2, -1)
                        let v_call16: Int32 = watch_ov_halfrate_p(v_vf1)
                        let v_call17: Int32 = watch_ov_halfrate_p(v_vf2)
                        let v_channels: Int32 = (v_call14) &+ (4)
                        let v_value35: Int32 = load(v_channels, Int32.self)
                        let v_mul: Int32 = 4 &* v_value35
                        v_value37 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
                        let v_call18: Int32 = watch_vorbis_info_blocksize(v_call14, 0)
                        let v_add: Int32 = 1 &+ v_call16
                        v_shr = v_call18 >> v_add
                        let v_call19: Int32 = watch_vorbis_info_blocksize(v_call15, 0)
                        let v_add20: Int32 = 1 &+ v_call17
                        v_shr21 = v_call19 >> v_add20
                        let v_vd: Int32 = (v_vf1) &+ (480)
                        v_call22 = watch_vorbis_window(v_vd, 0)
                        let v_vd23: Int32 = (v_vf2) &+ (480)
                        v_call24 = watch_vorbis_window(v_vd23, 0)
                        v_i_0 = 0
                        loop6: while true {
                            let v_channels25: Int32 = (v_call14) &+ (4)
                            let v_value56: Int32 = load(v_channels25, Int32.self)
                            let v_cmp26: Bool = v_i_0 < v_value56
                            if v_cmp26 {
                                let v_mul27: Int32 = 4 &* v_shr
                                let v_value61: Int32 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul27)))
                                let v_arrayidx: Int32 = (v_value37) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                                store(v_arrayidx, Int32(v_value61))
                                v_inc = v_i_0 &+ 1
                                v_i_0 = v_inc
                                continue loop6
                            } else {
                                break loop6
                            }
                        }
                        let v_vd28: Int32 = (v_vf1) &+ (480)
                        watch__ov_getlap(v_vf1, v_call14, v_vd28, v_value37, v_shr)
                        let v_vd29: Int32 = (v_vf2) &+ (480)
                        _ = watch_vorbis_synthesis_lapout(v_vd29, v_pcm)
                        let v_value71: Int32 = load(v_pcm, Int32.self)
                        let v_channels31: Int32 = (v_call14) &+ (4)
                        let v_value73: Int32 = load(v_channels31, Int32.self)
                        let v_channels32: Int32 = (v_call15) &+ (4)
                        let v_value75: Int32 = load(v_channels32, Int32.self)
                        watch__ov_splice(v_value71, v_value37, v_shr, v_shr21, v_value73, v_value75, v_call22, v_call24)
                        v_retval_0 = 0
                    }
                }
            }
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_fopen(_ v_path: Int32, _ v_vf: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call1: Int32 = 0
    var v_retval_0: Int32 = 0
    v_call = watch___fopen(v_path, watchTableBase + 514816)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        v_call1 = watch_ov_open(v_call, v_vf, 0, 0)
        let v_tobool2: Bool = v_call1 != 0
        if v_tobool2 {
            _ = watch_fclose(v_call)
            v_retval_0 = v_call1
        } else {
            v_retval_0 = v_call1
        }
    } else {
        v_retval_0 = -1
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_halfrate(_ v_vf: Int32, _ v_flag: Int32) -> Int32 {
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value3: Int32 = load(v_vi, Int32.self)
            let v_cmp: Bool = v_value3 == 0
            if v_cmp {
                v_retval_0 = -131
                block = 10
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value10: Int32 = load(v_ready_state, Int32.self)
            let v_cmp1: Bool = v_value10 > 3
            if v_cmp1 {
                block = 2
                continue
            }
            block = 4
            continue
        case 2: // if.then2
            let v_vd: Int32 = (v_vf) &+ (480)
            watch_vorbis_dsp_clear(v_vd)
            let v_vb: Int32 = (v_vf) &+ (592)
            _ = watch_vorbis_block_clear(v_vb)
            let v_ready_state3: Int32 = (v_vf) &+ (88)
            store(v_ready_state3, Int32(3))
            let v_pcm_offset: Int32 = (v_vf) &+ (80)
            let v_value24: Int64 = load(v_pcm_offset, Int64.self)
            let v_cmp4: Bool = v_value24 >= 0
            if v_cmp4 {
                block = 3
                continue
            }
            block = 4
            continue
        case 3: // if.then5
            let v_pcm_offset6: Int32 = (v_vf) &+ (80)
            let v_value29: Int64 = load(v_pcm_offset6, Int64.self)
            let v_pcm_offset7: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset7, Int64(-1))
            _ = watch_ov_pcm_seek(v_vf, v_value29)
            block = 4
            continue
        case 4: // if.end10
            v_i_0 = 0
            block = 5
            continue
        case 5: // for.cond
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value41: Int32 = load(v_links, Int32.self)
            let v_cmp11: Bool = v_i_0 < v_value41
            if v_cmp11 {
                block = 6
                continue
            }
            v_retval_0 = 0
            block = 10
            continue
        case 6: // for.body
            let v_vi12: Int32 = (v_vf) &+ (72)
            let v_value46: Int32 = load(v_vi12, Int32.self)
            let v_add_ptr: Int32 = (v_value46) &+ (Int32(truncatingIfNeeded: v_i_0) &* 32)
            let v_call13: Int32 = watch_vorbis_synthesis_halfrate(v_add_ptr, v_flag)
            let v_tobool: Bool = v_call13 != 0
            if v_tobool {
                block = 7
                continue
            }
            block = 9
            continue
        case 7: // if.then14
            let v_tobool15: Bool = v_flag != 0
            if v_tobool15 {
                block = 8
                continue
            }
            v_retval_0 = -131
            block = 10
            continue
        case 8: // if.then16
            _ = watch_ov_halfrate(v_vf, 0)
            v_retval_0 = -131
            block = 10
            continue
        case 9: // for.inc
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 5
            continue
        case 10: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_ov_halfrate_p(_ v_vf: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_vi: Int32 = (v_vf) &+ (72)
    let v_value2: Int32 = load(v_vi, Int32.self)
    let v_cmp: Bool = v_value2 == 0
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_vi1: Int32 = (v_vf) &+ (72)
        let v_value9: Int32 = load(v_vi1, Int32.self)
        v_call = watch_vorbis_synthesis_halfrate_p(v_value9)
        v_retval_0 = v_call
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_info(_ v_vf: Int32, _ v_link: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_add_ptr10: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value27: Int32 = 0
    var v_value39: Int32 = 0
    let v_seekable: Int32 = (v_vf) &+ (4)
    let v_value3: Int32 = load(v_seekable, Int32.self)
    let v_tobool: Bool = v_value3 != 0
    if v_tobool {
        let v_cmp: Bool = v_link < 0
        if v_cmp {
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value14: Int32 = load(v_ready_state, Int32.self)
            let v_cmp2: Bool = v_value14 >= 3
            if v_cmp2 {
                let v_vi: Int32 = (v_vf) &+ (72)
                let v_value20: Int32 = load(v_vi, Int32.self)
                let v_current_link: Int32 = (v_vf) &+ (96)
                let v_value22: Int32 = load(v_current_link, Int32.self)
                v_add_ptr = (v_value20) &+ (Int32(truncatingIfNeeded: v_value22) &* 32)
                v_retval_0 = v_add_ptr
            } else {
                let v_vi4: Int32 = (v_vf) &+ (72)
                v_value27 = load(v_vi4, Int32.self)
                v_retval_0 = v_value27
            }
        } else {
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value30: Int32 = load(v_links, Int32.self)
            let v_cmp6: Bool = v_link >= v_value30
            if v_cmp6 {
                v_retval_0 = 0
            } else {
                let v_vi9: Int32 = (v_vf) &+ (72)
                let v_value35: Int32 = load(v_vi9, Int32.self)
                v_add_ptr10 = (v_value35) &+ (Int32(truncatingIfNeeded: v_link) &* 32)
                v_retval_0 = v_add_ptr10
            }
        }
    } else {
        let v_vi12: Int32 = (v_vf) &+ (72)
        v_value39 = load(v_vi12, Int32.self)
        v_retval_0 = v_value39
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_open(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32) -> Int32 {
    let v_callbacks_sroa_0_0_copyload: Int32 = load(watchTableBase + 514800, Int32.self)
    let v_callbacks_sroa_2_0_copyload: Int32 = load(watchTableBase + 514804, Int32.self)
    let v_callbacks_sroa_3_0_copyload: Int32 = load(watchTableBase + 514808, Int32.self)
    let v_callbacks_sroa_4_0_copyload: Int32 = load(watchTableBase + 514812, Int32.self)
    let v__fca_0_insert: SIMD4<Int32> = replacingLane(SIMD4<Int32>.zero, 0, v_callbacks_sroa_0_0_copyload)
    let v__fca_1_insert: SIMD4<Int32> = replacingLane(v__fca_0_insert, 1, v_callbacks_sroa_2_0_copyload)
    let v__fca_2_insert: SIMD4<Int32> = replacingLane(v__fca_1_insert, 2, v_callbacks_sroa_3_0_copyload)
    let v__fca_3_insert: SIMD4<Int32> = replacingLane(v__fca_2_insert, 3, v_callbacks_sroa_4_0_copyload)
    let v_call: Int32 = watch_ov_open_callbacks(v_f, v_vf, v_initial, v_ibytes, v__fca_3_insert)
    return v_call
}

@_spi(Port) public func watch_ov_open_callbacks(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32, _ v_callbacks_coerce: SIMD4<Int32>) -> Int32 {
    var v_call: Int32 = 0
    var v_call1: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_callbacks_coerce_fca_0_extract: Int32 = v_callbacks_coerce[0]
    let v_callbacks_coerce_fca_1_extract: Int32 = v_callbacks_coerce[1]
    let v_callbacks_coerce_fca_2_extract: Int32 = v_callbacks_coerce[2]
    let v_callbacks_coerce_fca_3_extract: Int32 = v_callbacks_coerce[3]
    let v__fca_0_insert: SIMD4<Int32> = replacingLane(SIMD4<Int32>.zero, 0, v_callbacks_coerce_fca_0_extract)
    let v__fca_1_insert: SIMD4<Int32> = replacingLane(v__fca_0_insert, 1, v_callbacks_coerce_fca_1_extract)
    let v__fca_2_insert: SIMD4<Int32> = replacingLane(v__fca_1_insert, 2, v_callbacks_coerce_fca_2_extract)
    let v__fca_3_insert: SIMD4<Int32> = replacingLane(v__fca_2_insert, 3, v_callbacks_coerce_fca_3_extract)
    v_call = watch__ov_open1(v_f, v_vf, v_initial, v_ibytes, v__fca_3_insert)
    let v_tobool: Bool = v_call != 0
    if v_tobool {
        v_retval_0 = v_call
    } else {
        v_call1 = watch__ov_open2(v_vf)
        v_retval_0 = v_call1
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_pcm_seek(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    var v_call: Int32 = 0
    var v_call1: Int32 = 0
    var v_call106: Int32 = 0
    var v_call5: Int32 = 0
    var v_call74: Int32 = 0
    var v_call8: Int32 = 0
    var v_call97: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc85: Int32 = 0
    var v_lastblock_0: Int32 = 0
    var v_lastblock_1: Int32 = 0
    var v_lastblock_2: Int32 = 0
    var v_link_0: Int32 = 0
    var v_og: Int32 = 0
    var v_op: Int32 = 0
    var v_retval_0: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_op = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_call = watch_ov_pcm_seek_page(v_vf, v_pos)
            let v_cmp: Bool = v_call < 0
            if v_cmp {
                v_retval_0 = v_call
                block = 33
                continue
            }
            block = 1
            continue
        case 1: // if.end
            v_call1 = watch__make_decode_ready(v_vf)
            let v_tobool: Bool = v_call1 != 0
            if v_tobool {
                v_retval_0 = v_call1
                block = 33
                continue
            }
            v_lastblock_0 = 0
            block = 2
            continue
        case 2: // while.body
            let v_os: Int32 = (v_vf) &+ (120)
            v_call5 = watch_ogg_stream_packetpeek(v_os, v_op)
            let v_cmp6: Bool = v_call5 > 0
            if v_cmp6 {
                block = 3
                continue
            }
            block = 14
            continue
        case 3: // if.then7
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value29: Int32 = load(v_vi, Int32.self)
            let v_current_link: Int32 = (v_vf) &+ (96)
            let v_value31: Int32 = load(v_current_link, Int32.self)
            let v_add_ptr: Int32 = (v_value29) &+ (Int32(truncatingIfNeeded: v_value31) &* 32)
            v_call8 = watch_vorbis_packet_blocksize(v_add_ptr, v_op)
            let v_cmp9: Bool = v_call8 < 0
            if v_cmp9 {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // if.then10
            let v_os11: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_packetout(v_os11, 0)
            block = 2
            continue
        case 5: // if.end13
            let v_tobool14: Bool = v_lastblock_0 != 0
            if v_tobool14 {
                block = 6
                continue
            }
            block = 7
            continue
        case 6: // if.then15
            let v_add: Int32 = v_lastblock_0 &+ v_call8
            let v_shr: Int32 = v_add >> 2
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_shr)
            let v_pcm_offset: Int32 = (v_vf) &+ (80)
            let v_value50: Int64 = load(v_pcm_offset, Int64.self)
            let v_add16: Int64 = v_value50 &+ v_conv
            store(v_pcm_offset, Int64(v_add16))
            block = 7
            continue
        case 7: // if.end17
            let v_pcm_offset18: Int32 = (v_vf) &+ (80)
            let v_value55: Int64 = load(v_pcm_offset18, Int64.self)
            let v_vi19: Int32 = (v_vf) &+ (72)
            let v_value57: Int32 = load(v_vi19, Int32.self)
            let v_call20: Int32 = watch_vorbis_info_blocksize(v_value57, 1)
            let v_add21: Int32 = v_call8 &+ v_call20
            let v_shr22: Int32 = v_add21 >> 2
            let v_conv23: Int64 = Int64(truncatingIfNeeded: v_shr22)
            let v_add24: Int64 = v_value55 &+ v_conv23
            let v_cmp25: Bool = v_add24 >= v_pos
            if v_cmp25 {
                block = 27
                continue
            }
            block = 8
            continue
        case 8: // if.end28
            let v_os29: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_packetout(v_os29, 0)
            let v_vb: Int32 = (v_vf) &+ (592)
            _ = watch_vorbis_synthesis_trackonly(v_vb, v_op)
            let v_vd: Int32 = (v_vf) &+ (480)
            let v_vb32: Int32 = (v_vf) &+ (592)
            _ = watch_vorbis_synthesis_blockin(v_vd, v_vb32)
            let v_granulepos: Int32 = (v_op) &+ (16)
            let v_value78: Int64 = load(v_granulepos, Int64.self)
            let v_cmp34: Bool = v_value78 > -1
            if v_cmp34 {
                block = 9
                continue
            }
            v_lastblock_2 = v_call8
            block = 26
            continue
        case 9: // if.then36
            let v_granulepos37: Int32 = (v_op) &+ (16)
            let v_value83: Int64 = load(v_granulepos37, Int64.self)
            let v_pcmlengths: Int32 = (v_vf) &+ (68)
            let v_value85: Int32 = load(v_pcmlengths, Int32.self)
            let v_current_link38: Int32 = (v_vf) &+ (96)
            let v_value87: Int32 = load(v_current_link38, Int32.self)
            let v_mul: Int32 = v_value87 &* 2
            let v_arrayidx: Int32 = (v_value85) &+ (Int32(truncatingIfNeeded: v_mul) &* 8)
            let v_value90: Int64 = load(v_arrayidx, Int64.self)
            let v_sub: Int64 = v_value83 &- v_value90
            let v_pcm_offset39: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset39, Int64(v_sub))
            let v_pcm_offset40: Int32 = (v_vf) &+ (80)
            let v_value95: Int64 = load(v_pcm_offset40, Int64.self)
            let v_cmp41: Bool = v_value95 < 0
            if v_cmp41 {
                block = 10
                continue
            }
            block = 11
            continue
        case 10: // if.then43
            let v_pcm_offset44: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset44, Int64(0))
            block = 11
            continue
        case 11: // if.end45
            v_i_0 = 0
            block = 12
            continue
        case 12: // for.cond
            let v_current_link46: Int32 = (v_vf) &+ (96)
            let v_value109: Int32 = load(v_current_link46, Int32.self)
            let v_cmp47: Bool = v_i_0 < v_value109
            if v_cmp47 {
                block = 13
                continue
            }
            v_lastblock_2 = v_call8
            block = 26
            continue
        case 13: // for.body
            let v_pcmlengths49: Int32 = (v_vf) &+ (68)
            let v_value113: Int32 = load(v_pcmlengths49, Int32.self)
            let v_mul50: Int32 = v_i_0 &* 2
            let v_add51: Int32 = v_mul50 &+ 1
            let v_arrayidx52: Int32 = (v_value113) &+ (Int32(truncatingIfNeeded: v_add51) &* 8)
            let v_value117: Int64 = load(v_arrayidx52, Int64.self)
            let v_pcm_offset53: Int32 = (v_vf) &+ (80)
            let v_value119: Int64 = load(v_pcm_offset53, Int64.self)
            let v_add54: Int64 = v_value119 &+ v_value117
            store(v_pcm_offset53, Int64(v_add54))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 12
            continue
        case 14: // if.else
            let v_cmp56: Bool = v_call5 < 0
            let v_cmp58: Bool = v_call5 != -3
            let v_or_cond: Bool = v_cmp56 && v_cmp58
            if v_or_cond {
                block = 27
                continue
            }
            block = 15
            continue
        case 15: // if.end61
            let v_call62: Int64 = watch__get_next_page(v_vf, v_og, -1)
            let v_cmp63: Bool = v_call62 < 0
            if v_cmp63 {
                block = 27
                continue
            }
            block = 16
            continue
        case 16: // if.end66
            let v_call67: Int32 = watch_ogg_page_bos(v_og)
            let v_tobool68: Bool = v_call67 != 0
            if v_tobool68 {
                block = 17
                continue
            }
            block = 18
            continue
        case 17: // if.then69
            watch__decode_clear(v_vf)
            block = 18
            continue
        case 18: // if.end70
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value143: Int32 = load(v_ready_state, Int32.self)
            let v_cmp71: Bool = v_value143 < 3
            if v_cmp71 {
                block = 19
                continue
            }
            v_lastblock_1 = v_lastblock_0
            block = 25
            continue
        case 19: // if.then73
            v_call74 = watch_ogg_page_serialno(v_og)
            v_link_0 = 0
            block = 20
            continue
        case 20: // for.cond75
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value156: Int32 = load(v_links, Int32.self)
            let v_cmp76: Bool = v_link_0 < v_value156
            if v_cmp76 {
                block = 21
                continue
            }
            block = 23
            continue
        case 21: // for.body78
            let v_serialnos: Int32 = (v_vf) &+ (64)
            let v_value161: Int32 = load(v_serialnos, Int32.self)
            let v_arrayidx79: Int32 = (v_value161) &+ (Int32(truncatingIfNeeded: v_link_0) &* 4)
            let v_value163: Int32 = load(v_arrayidx79, Int32.self)
            let v_cmp80: Bool = v_value163 == v_call74
            if v_cmp80 {
                block = 23
                continue
            }
            block = 22
            continue
        case 22: // for.inc84
            v_inc85 = v_link_0 &+ 1
            v_link_0 = v_inc85
            block = 20
            continue
        case 23: // for.end86
            let v_links87: Int32 = (v_vf) &+ (52)
            let v_value168: Int32 = load(v_links87, Int32.self)
            let v_cmp88: Bool = v_link_0 == v_value168
            if v_cmp88 {
                block = 2
                continue
            }
            block = 24
            continue
        case 24: // if.end91
            let v_current_link92: Int32 = (v_vf) &+ (96)
            store(v_current_link92, Int32(v_link_0))
            let v_ready_state93: Int32 = (v_vf) &+ (88)
            store(v_ready_state93, Int32(3))
            let v_call94: Int32 = watch_ogg_page_serialno(v_og)
            let v_current_serialno: Int32 = (v_vf) &+ (92)
            store(v_current_serialno, Int32(v_call94))
            let v_os95: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_reset_serialno(v_os95, v_call74)
            v_call97 = watch__make_decode_ready(v_vf)
            let v_tobool98: Bool = v_call97 != 0
            if v_tobool98 {
                v_retval_0 = v_call97
                block = 33
                continue
            }
            v_lastblock_1 = 0
            block = 25
            continue
        case 25: // if.end101
            let v_os102: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os102, v_og)
            v_lastblock_2 = v_lastblock_1
            block = 26
            continue
        case 26: // if.end104
            v_lastblock_0 = v_lastblock_2
            block = 2
            continue
        case 27: // while.end
            let v_bittrack: Int32 = (v_vf) &+ (104)
            store(v_bittrack, Double(Double(bitPattern: 0)))
            let v_samptrack: Int32 = (v_vf) &+ (112)
            store(v_samptrack, Double(Double(bitPattern: 0)))
            let v_vi105: Int32 = (v_vf) &+ (72)
            let v_value196: Int32 = load(v_vi105, Int32.self)
            v_call106 = watch_vorbis_synthesis_halfrate_p(v_value196)
            block = 28
            continue
        case 28: // while.cond
            let v_pcm_offset107: Int32 = (v_vf) &+ (80)
            let v_value202: Int64 = load(v_pcm_offset107, Int64.self)
            let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call106))
            let v_shr108: Int64 = v_pos >> v_sh_prom
            let v_sh_prom109: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call106))
            let v_shl: Int64 = v_shr108 << v_sh_prom109
            let v_cmp110: Bool = v_value202 < v_shl
            if v_cmp110 {
                block = 29
                continue
            }
            v_retval_0 = 0
            block = 33
            continue
        case 29: // while.body112
            let v_pcm_offset113: Int32 = (v_vf) &+ (80)
            let v_value211: Int64 = load(v_pcm_offset113, Int64.self)
            let v_sub114: Int64 = v_pos &- v_value211
            let v_sh_prom115: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call106))
            let v_shr116: Int64 = v_sub114 >> v_sh_prom115
            let v_vd117: Int32 = (v_vf) &+ (480)
            let v_call118: Int32 = watch_vorbis_synthesis_pcmout(v_vd117, 0)
            let v_conv119: Int64 = Int64(truncatingIfNeeded: v_call118)
            let v_cmp120: Bool = v_conv119 > v_shr116
            let v_conv123: Int32 = Int32(truncatingIfNeeded: v_shr116)
            let v_spec_select: Int32 = v_cmp120 ? v_conv123 : v_call118
            let v_vd125: Int32 = (v_vf) &+ (480)
            _ = watch_vorbis_synthesis_read(v_vd125, v_spec_select)
            let v_shl127: Int32 = v_spec_select << v_call106
            let v_conv128: Int64 = Int64(truncatingIfNeeded: v_shl127)
            let v_pcm_offset129: Int32 = (v_vf) &+ (80)
            let v_value228: Int64 = load(v_pcm_offset129, Int64.self)
            let v_add130: Int64 = v_value228 &+ v_conv128
            store(v_pcm_offset129, Int64(v_add130))
            let v_conv131: Int64 = Int64(truncatingIfNeeded: v_spec_select)
            let v_cmp132: Bool = v_conv131 < v_shr116
            if v_cmp132 {
                block = 30
                continue
            }
            block = 32
            continue
        case 30: // if.then134
            let v_call135: Int32 = watch__fetch_and_process_packet(v_vf, 0, 1, 1)
            let v_cmp136: Bool = v_call135 <= 0
            if v_cmp136 {
                block = 31
                continue
            }
            block = 32
            continue
        case 31: // if.then138
            let v_call139: Int64 = watch_ov_pcm_total(v_vf, -1)
            let v_pcm_offset140: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset140, Int64(v_call139))
            block = 32
            continue
        case 32: // if.end142
            block = 28
            continue
        case 33: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_ov_pcm_seek_lap(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    let v_call: Int32 = watch__ov_64_seek_lap(v_vf, v_pos, Int32(truncatingIfNeeded: unsafeBitCast(watch_ov_pcm_seek as @convention(c) (Int32, Int64) -> Int32, to: Int.self)))
    return v_call
}

@_spi(Port) public func watch_ov_pcm_seek_page(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    var v_add22: Int64 = 0
    var v_add24: Int64 = 0
    var v_begin_0: Int64 = 0
    var v_begin_1: Int64 = 0
    var v_begin_3: Int64 = 0
    var v_begin_4: Int64 = 0
    var v_begintime_0: Int64 = 0
    var v_begintime_1: Int64 = 0
    var v_begintime_3: Int64 = 0
    var v_begintime_4: Int64 = 0
    var v_best_0: Int64 = 0
    var v_best_1: Int64 = 0
    var v_best_3: Int64 = 0
    var v_best_4: Int64 = 0
    var v_bisect_1: Int64 = 0
    var v_bisect_2: Int64 = 0
    var v_bisect_8: Int64 = 0
    var v_call: Int64 = 0
    var v_call105: Int64 = 0
    var v_call185: Int64 = 0
    var v_call222: Int64 = 0
    var v_call239: Int32 = 0
    var v_call31: Int64 = 0
    var v_call69: Int64 = 0
    var v_conv: Int64 = 0
    var v_conv136: Int64 = 0
    var v_conv180: Int64 = 0
    var v_conv212: Int64 = 0
    var v_conv283: Int32 = 0
    var v_conv60: Int64 = 0
    var v_conv93: Int64 = 0
    var v_dec: Int32 = 0
    var v_end_0: Int64 = 0
    var v_end_1: Int64 = 0
    var v_end_5: Int64 = 0
    var v_end_6: Int64 = 0
    var v_endtime_0: Int64 = 0
    var v_endtime_1: Int64 = 0
    var v_got_page_0: Int32 = 0
    var v_got_page_1: Int32 = 0
    var v_got_page_2: Int32 = 0
    var v_got_page_3: Int32 = 0
    var v_got_page_4: Int32 = 0
    var v_link_0: Int32 = 0
    var v_og: Int32 = 0
    var v_og178: Int32 = 0
    var v_op: Int32 = 0
    var v_result_0: Int64 = 0
    var v_result_1: Int64 = 0
    var v_result_10: Int64 = 0
    var v_result_2: Int64 = 0
    var v_result_6: Int64 = 0
    var v_result_7: Int64 = 0
    var v_result_8: Int64 = 0
    var v_result_9: Int64 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int64 = 0
    var v_spec_select153: Int64 = 0
    var v_spec_select154: Int64 = 0
    var v_sub: Int32 = 0
    var v_sub8: Int64 = 0
    var v_total_0: Int64 = 0
    var v_total_1: Int64 = 0
    var v_value198: Int64 = 0
    var v_value52: Int64 = 0
    var v_value56: Int64 = 0
    var v_value61: Int64 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_og178 = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_op = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            v_call = watch_ov_pcm_total(v_vf, -1)
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value8: Int32 = load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value8 < 2
            if v_cmp {
                v_retval_0 = -131
                block = 62
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_seekable: Int32 = (v_vf) &+ (4)
            let v_value15: Int32 = load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value15 != 0
            if v_tobool {
                block = 2
                continue
            }
            v_retval_0 = -138
            block = 62
            continue
        case 2: // if.end2
            let v_cmp3: Bool = v_pos < 0
            let v_cmp4: Bool = v_pos > v_call
            let v_or_cond: Bool = v_cmp3 ? true : v_cmp4
            if v_or_cond {
                v_retval_0 = -131
                block = 62
                continue
            }
            block = 3
            continue
        case 3: // if.end6
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value25: Int32 = load(v_links, Int32.self)
            v_sub = v_value25 &- 1
            (v_total_0, v_link_0) = (v_call, v_sub)
            block = 4
            continue
        case 4: // for.cond
            let v_cmp7: Bool = v_link_0 >= 0
            if v_cmp7 {
                block = 5
                continue
            }
            v_total_1 = v_total_0
            block = 7
            continue
        case 5: // for.body
            let v_pcmlengths: Int32 = (v_vf) &+ (68)
            let v_value39: Int32 = load(v_pcmlengths, Int32.self)
            let v_mul: Int32 = v_link_0 &* 2
            let v_add: Int32 = v_mul &+ 1
            let v_arrayidx: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
            let v_value43: Int64 = load(v_arrayidx, Int64.self)
            v_sub8 = v_total_0 &- v_value43
            let v_cmp9: Bool = v_pos >= v_sub8
            if v_cmp9 {
                v_total_1 = v_sub8
                block = 7
                continue
            }
            block = 6
            continue
        case 6: // for.inc
            v_dec = v_link_0 &+ -1
            (v_total_0, v_link_0) = (v_sub8, v_dec)
            block = 4
            continue
        case 7: // for.end
            let v_offsets: Int32 = (v_vf) &+ (56)
            let v_value49: Int32 = load(v_offsets, Int32.self)
            let v_add12: Int32 = v_link_0 &+ 1
            let v_arrayidx13: Int32 = (v_value49) &+ (Int32(truncatingIfNeeded: v_add12) &* 8)
            v_value52 = load(v_arrayidx13, Int64.self)
            let v_dataoffsets: Int32 = (v_vf) &+ (60)
            let v_value54: Int32 = load(v_dataoffsets, Int32.self)
            let v_arrayidx14: Int32 = (v_value54) &+ (Int32(truncatingIfNeeded: v_link_0) &* 8)
            v_value56 = load(v_arrayidx14, Int64.self)
            let v_pcmlengths15: Int32 = (v_vf) &+ (68)
            let v_value58: Int32 = load(v_pcmlengths15, Int32.self)
            let v_mul16: Int32 = v_link_0 &* 2
            let v_arrayidx17: Int32 = (v_value58) &+ (Int32(truncatingIfNeeded: v_mul16) &* 8)
            v_value61 = load(v_arrayidx17, Int64.self)
            let v_pcmlengths18: Int32 = (v_vf) &+ (68)
            let v_value63: Int32 = load(v_pcmlengths18, Int32.self)
            let v_mul19: Int32 = v_link_0 &* 2
            let v_add20: Int32 = v_mul19 &+ 1
            let v_arrayidx21: Int32 = (v_value63) &+ (Int32(truncatingIfNeeded: v_add20) &* 8)
            let v_value67: Int64 = load(v_arrayidx21, Int64.self)
            v_add22 = v_value67 &+ v_value61
            let v_sub23: Int64 = v_pos &- v_total_1
            v_add24 = v_sub23 &+ v_value61
            let v_cmp25: Bool = v_value56 == v_value52
            if v_cmp25 {
                block = 8
                continue
            }
            (v_result_0, v_got_page_0) = (0, 0)
            block = 10
            continue
        case 8: // if.then26
            let v_call27: Int32 = watch__seek_helper(v_vf, v_value56)
            v_conv = Int64(truncatingIfNeeded: v_call27)
            let v_tobool28: Bool = v_conv != 0
            if v_tobool28 {
                v_result_10 = v_conv
                block = 61
                continue
            }
            block = 9
            continue
        case 9: // if.end30
            v_call31 = watch__get_next_page(v_vf, v_og, 1)
            let v_cmp32: Bool = v_call31 < 0
            if v_cmp32 {
                v_result_10 = v_call31
                block = 61
                continue
            }
            (v_result_0, v_got_page_0) = (v_call31, 1)
            block = 10
            continue
        case 10: // if.end36
            (v_result_1, v_end_0, v_begin_0, v_begintime_0, v_endtime_0, v_best_0, v_got_page_1) = (v_result_0, v_value52, v_value56, v_value61, v_add22, -1, v_got_page_0)
            block = 11
            continue
        case 11: // while.cond
            let v_cmp37: Bool = v_begin_0 < v_end_0
            if v_cmp37 {
                block = 12
                continue
            }
            block = 30
            continue
        case 12: // while.body
            let v_sub39: Int64 = v_end_0 &- v_begin_0
            let v_cmp40: Bool = v_sub39 < 65536
            if v_cmp40 {
                v_bisect_1 = v_begin_0
                block = 14
                continue
            }
            block = 13
            continue
        case 13: // if.else
            let v_sub43: Int64 = v_add24 &- v_begintime_0
            let v_conv44: Double = Double(v_sub43)
            let v_sub45: Int64 = v_end_0 &- v_begin_0
            let v_conv46: Double = Double(v_sub45)
            let v_mul47: Double = v_conv44 * v_conv46
            let v_sub48: Int64 = v_endtime_0 &- v_begintime_0
            let v_conv49: Double = Double(v_sub48)
            let v_div: Double = v_mul47 / v_conv49
            let v_conv50: Int64 = truncateInteger(v_div, Int64.self)
            let v_add51: Int64 = v_begin_0 &+ v_conv50
            let v_sub52: Int64 = v_add51 &- 65536
            let v_add53: Int64 = v_begin_0 &+ 65536
            let v_cmp54: Bool = v_sub52 < v_add53
            v_spec_select = v_cmp54 ? v_begin_0 : v_sub52
            v_bisect_1 = v_spec_select
            block = 14
            continue
        case 14: // if.end58
            let v_call59: Int32 = watch__seek_helper(v_vf, v_bisect_1)
            v_conv60 = Int64(truncatingIfNeeded: v_call59)
            let v_tobool61: Bool = v_conv60 != 0
            if v_tobool61 {
                v_result_10 = v_conv60
                block = 61
                continue
            }
            (v_result_2, v_end_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_bisect_2) = (v_conv60, v_end_0, v_begin_0, v_begintime_0, v_best_0, v_got_page_1, v_bisect_1)
            block = 15
            continue
        case 15: // while.cond64
            let v_cmp65: Bool = v_begin_1 < v_end_1
            if v_cmp65 {
                block = 16
                continue
            }
            (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4) = (v_result_2, v_end_1, v_begin_1, v_begintime_1, v_endtime_0, v_best_1, v_got_page_2)
            block = 29
            continue
        case 16: // while.body67
            let v_offset: Int32 = (v_vf) &+ (8)
            let v_value157: Int64 = load(v_offset, Int64.self)
            let v_sub68: Int64 = v_end_1 &- v_value157
            v_call69 = watch__get_next_page(v_vf, v_og, v_sub68)
            let v_cmp70: Bool = v_call69 == -128
            if v_cmp70 {
                v_result_10 = v_call69
                block = 61
                continue
            }
            block = 17
            continue
        case 17: // if.end73
            let v_cmp74: Bool = v_call69 < 0
            if v_cmp74 {
                block = 18
                continue
            }
            block = 21
            continue
        case 18: // if.then76
            let v_add77: Int64 = v_begin_1 &+ 1
            let v_cmp78: Bool = v_bisect_2 <= v_add77
            if v_cmp78 {
                (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_call69, v_begin_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_bisect_2)
                block = 28
                continue
            }
            block = 19
            continue
        case 19: // if.else81
            let v_cmp82: Bool = v_bisect_2 == 0
            if v_cmp82 {
                v_result_10 = v_call69
                block = 61
                continue
            }
            block = 20
            continue
        case 20: // if.end85
            let v_sub86: Int64 = v_bisect_2 &- 65536
            let v_cmp87: Bool = v_sub86 <= v_begin_1
            let v_add90: Int64 = v_begin_1 &+ 1
            v_spec_select153 = v_cmp87 ? v_add90 : v_sub86
            let v_call92: Int32 = watch__seek_helper(v_vf, v_spec_select153)
            v_conv93 = Int64(truncatingIfNeeded: v_call92)
            let v_tobool94: Bool = v_conv93 != 0
            if v_tobool94 {
                v_result_10 = v_conv93
                block = 61
                continue
            }
            (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_conv93, v_end_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_spec_select153)
            block = 28
            continue
        case 21: // if.else98
            let v_call99: Int32 = watch_ogg_page_serialno(v_og)
            let v_serialnos: Int32 = (v_vf) &+ (64)
            let v_value183: Int32 = load(v_serialnos, Int32.self)
            let v_arrayidx100: Int32 = (v_value183) &+ (Int32(truncatingIfNeeded: v_link_0) &* 4)
            let v_value185: Int32 = load(v_arrayidx100, Int32.self)
            let v_cmp101: Bool = v_call99 != v_value185
            if v_cmp101 {
                (v_result_2, v_got_page_2) = (v_call69, 1)
                block = 15
                continue
            }
            block = 22
            continue
        case 22: // if.end104
            v_call105 = watch_ogg_page_granulepos(v_og)
            let v_cmp106: Bool = v_call105 == -1
            if v_cmp106 {
                (v_result_2, v_got_page_2) = (v_call69, 1)
                block = 15
                continue
            }
            block = 23
            continue
        case 23: // if.end109
            let v_cmp110: Bool = v_call105 < v_add24
            if v_cmp110 {
                block = 24
                continue
            }
            block = 25
            continue
        case 24: // if.then112
            let v_offset113: Int32 = (v_vf) &+ (8)
            v_value198 = load(v_offset113, Int64.self)
            let v_sub114: Int64 = v_add24 &- v_call105
            let v_cmp115: Bool = v_sub114 > 44100
            if v_cmp115 {
                (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4) = (v_call69, v_end_1, v_value198, v_call105, v_endtime_0, v_call69, 1)
                block = 29
                continue
            }
            (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_call69, v_end_1, v_value198, v_call105, v_call69, 1, v_value198)
            block = 28
            continue
        case 25: // if.else119
            let v_add120: Int64 = v_begin_1 &+ 1
            let v_cmp121: Bool = v_bisect_2 <= v_add120
            if v_cmp121 {
                (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_call69, v_begin_1, v_begin_1, v_begintime_1, v_best_1, 1, v_bisect_2)
                block = 28
                continue
            }
            block = 26
            continue
        case 26: // if.else124
            let v_offset125: Int32 = (v_vf) &+ (8)
            let v_value207: Int64 = load(v_offset125, Int64.self)
            let v_cmp126: Bool = v_end_1 == v_value207
            if v_cmp126 {
                block = 27
                continue
            }
            (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4) = (v_call69, v_bisect_2, v_begin_1, v_begintime_1, v_call105, v_best_1, 1)
            block = 29
            continue
        case 27: // if.then128
            let v_sub129: Int64 = v_bisect_2 &- 65536
            let v_cmp130: Bool = v_sub129 <= v_begin_1
            let v_add133: Int64 = v_begin_1 &+ 1
            v_spec_select154 = v_cmp130 ? v_add133 : v_sub129
            let v_call135: Int32 = watch__seek_helper(v_vf, v_spec_select154)
            v_conv136 = Int64(truncatingIfNeeded: v_call135)
            let v_tobool137: Bool = v_conv136 != 0
            if v_tobool137 {
                v_result_10 = v_conv136
                block = 61
                continue
            }
            (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_conv136, v_call69, v_begin_1, v_begintime_1, v_best_1, 1, v_spec_select154)
            block = 28
            continue
        case 28: // if.end144
            (v_result_2, v_end_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_bisect_2) = (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8)
            block = 15
            continue
        case 29: // while.end
            (v_result_1, v_end_0, v_begin_0, v_begintime_0, v_endtime_0, v_best_0, v_got_page_1) = (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4)
            block = 11
            continue
        case 30: // while.end145
            let v_cmp146: Bool = v_best_0 == -1
            if v_cmp146 {
                block = 31
                continue
            }
            block = 38
            continue
        case 31: // if.then148
            let v_tobool149: Bool = v_got_page_1 != 0
            if v_tobool149 {
                block = 32
                continue
            }
            v_result_10 = v_result_1
            block = 61
            continue
        case 32: // land.lhs.true
            let v_dataoffsets150: Int32 = (v_vf) &+ (60)
            let v_value229: Int32 = load(v_dataoffsets150, Int32.self)
            let v_arrayidx151: Int32 = (v_value229) &+ (Int32(truncatingIfNeeded: v_link_0) &* 8)
            let v_value231: Int64 = load(v_arrayidx151, Int64.self)
            let v_cmp152: Bool = v_begin_0 == v_value231
            if v_cmp152 {
                block = 33
                continue
            }
            v_result_10 = v_result_1
            block = 61
            continue
        case 33: // land.lhs.true154
            let v_call155: Int32 = watch_ogg_page_serialno(v_og)
            let v_serialnos156: Int32 = (v_vf) &+ (64)
            let v_value237: Int32 = load(v_serialnos156, Int32.self)
            let v_arrayidx157: Int32 = (v_value237) &+ (Int32(truncatingIfNeeded: v_link_0) &* 4)
            let v_value239: Int32 = load(v_arrayidx157, Int32.self)
            let v_cmp158: Bool = v_call155 == v_value239
            if v_cmp158 {
                block = 34
                continue
            }
            v_result_10 = v_result_1
            block = 61
            continue
        case 34: // if.then160
            let v_pcm_offset: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset, Int64(v_total_1))
            let v_current_link: Int32 = (v_vf) &+ (96)
            let v_value246: Int32 = load(v_current_link, Int32.self)
            let v_cmp161: Bool = v_link_0 != v_value246
            if v_cmp161 {
                block = 35
                continue
            }
            block = 36
            continue
        case 35: // if.then163
            watch__decode_clear(v_vf)
            let v_current_link164: Int32 = (v_vf) &+ (96)
            store(v_current_link164, Int32(v_link_0))
            let v_serialnos165: Int32 = (v_vf) &+ (64)
            let v_value256: Int32 = load(v_serialnos165, Int32.self)
            let v_arrayidx166: Int32 = (v_value256) &+ (Int32(truncatingIfNeeded: v_link_0) &* 4)
            let v_value258: Int32 = load(v_arrayidx166, Int32.self)
            let v_current_serialno: Int32 = (v_vf) &+ (92)
            store(v_current_serialno, Int32(v_value258))
            let v_ready_state167: Int32 = (v_vf) &+ (88)
            store(v_ready_state167, Int32(3))
            block = 37
            continue
        case 36: // if.else168
            let v_vd: Int32 = (v_vf) &+ (480)
            _ = watch_vorbis_synthesis_restart(v_vd)
            block = 37
            continue
        case 37: // if.end170
            let v_os: Int32 = (v_vf) &+ (120)
            let v_current_serialno171: Int32 = (v_vf) &+ (92)
            let v_value271: Int32 = load(v_current_serialno171, Int32.self)
            _ = watch_ogg_stream_reset_serialno(v_os, v_value271)
            let v_os173: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os173, v_og)
            block = 58
            continue
        case 38: // if.else177
            let v_call179: Int32 = watch__seek_helper(v_vf, v_best_0)
            v_conv180 = Int64(truncatingIfNeeded: v_call179)
            let v_pcm_offset181: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset181, Int64(-1))
            let v_tobool182: Bool = v_conv180 != 0
            if v_tobool182 {
                v_result_10 = v_conv180
                block = 61
                continue
            }
            block = 39
            continue
        case 39: // if.end184
            v_call185 = watch__get_next_page(v_vf, v_og178, -1)
            let v_cmp186: Bool = v_call185 < 0
            if v_cmp186 {
                v_result_10 = v_call185
                block = 61
                continue
            }
            block = 40
            continue
        case 40: // if.end189
            let v_current_link190: Int32 = (v_vf) &+ (96)
            let v_value291: Int32 = load(v_current_link190, Int32.self)
            let v_cmp191: Bool = v_link_0 != v_value291
            if v_cmp191 {
                block = 41
                continue
            }
            block = 42
            continue
        case 41: // if.then193
            watch__decode_clear(v_vf)
            let v_current_link194: Int32 = (v_vf) &+ (96)
            store(v_current_link194, Int32(v_link_0))
            let v_serialnos195: Int32 = (v_vf) &+ (64)
            let v_value300: Int32 = load(v_serialnos195, Int32.self)
            let v_arrayidx196: Int32 = (v_value300) &+ (Int32(truncatingIfNeeded: v_link_0) &* 4)
            let v_value302: Int32 = load(v_arrayidx196, Int32.self)
            let v_current_serialno197: Int32 = (v_vf) &+ (92)
            store(v_current_serialno197, Int32(v_value302))
            let v_ready_state198: Int32 = (v_vf) &+ (88)
            store(v_ready_state198, Int32(3))
            block = 43
            continue
        case 42: // if.else199
            let v_vd200: Int32 = (v_vf) &+ (480)
            _ = watch_vorbis_synthesis_restart(v_vd200)
            block = 43
            continue
        case 43: // if.end202
            let v_os203: Int32 = (v_vf) &+ (120)
            let v_current_serialno204: Int32 = (v_vf) &+ (92)
            let v_value314: Int32 = load(v_current_serialno204, Int32.self)
            _ = watch_ogg_stream_reset_serialno(v_os203, v_value314)
            let v_os206: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os206, v_og178)
            block = 44
            continue
        case 44: // while.body209
            let v_os210: Int32 = (v_vf) &+ (120)
            let v_call211: Int32 = watch_ogg_stream_packetpeek(v_os210, v_op)
            v_conv212 = Int64(truncatingIfNeeded: v_call211)
            let v_cmp213: Bool = v_conv212 == 0
            if v_cmp213 {
                v_result_8 = v_best_0
                block = 45
                continue
            }
            v_result_9 = v_conv212
            block = 52
            continue
        case 45: // while.cond216
            let v_dataoffsets217: Int32 = (v_vf) &+ (60)
            let v_value332: Int32 = load(v_dataoffsets217, Int32.self)
            let v_arrayidx218: Int32 = (v_value332) &+ (Int32(truncatingIfNeeded: v_link_0) &* 8)
            let v_value334: Int64 = load(v_arrayidx218, Int64.self)
            let v_cmp219: Bool = v_result_8 > v_value334
            if v_cmp219 {
                block = 46
                continue
            }
            v_result_9 = v_result_8
            block = 52
            continue
        case 46: // while.body221
            v_call222 = watch__get_prev_page(v_vf, v_result_8, v_og178)
            let v_cmp223: Bool = v_call222 < 0
            if v_cmp223 {
                v_result_10 = v_call222
                block = 61
                continue
            }
            block = 47
            continue
        case 47: // if.end226
            let v_call227: Int32 = watch_ogg_page_serialno(v_og178)
            let v_current_serialno228: Int32 = (v_vf) &+ (92)
            let v_value344: Int32 = load(v_current_serialno228, Int32.self)
            let v_cmp229: Bool = v_call227 == v_value344
            if v_cmp229 {
                block = 48
                continue
            }
            block = 51
            continue
        case 48: // land.lhs.true231
            let v_call232: Int64 = watch_ogg_page_granulepos(v_og178)
            let v_cmp233: Bool = v_call232 > -1
            if v_cmp233 {
                block = 50
                continue
            }
            block = 49
            continue
        case 49: // lor.lhs.false235
            let v_call236: Int32 = watch_ogg_page_continued(v_og178)
            let v_tobool237: Bool = v_call236 != 0
            if v_tobool237 {
                block = 51
                continue
            }
            block = 50
            continue
        case 50: // if.then238
            v_call239 = watch_ov_raw_seek(v_vf, v_call222)
            v_retval_0 = v_call239
            block = 62
            continue
        case 51: // if.end240
            v_result_8 = v_call222
            block = 45
            continue
        case 52: // if.end242
            let v_cmp243: Bool = v_result_9 < 0
            if v_cmp243 {
                v_result_10 = -136
                block = 61
                continue
            }
            block = 53
            continue
        case 53: // if.end246
            let v_granulepos247: Int32 = (v_op) &+ (16)
            let v_value366: Int64 = load(v_granulepos247, Int64.self)
            let v_cmp248: Bool = v_value366 != -1
            if v_cmp248 {
                block = 54
                continue
            }
            block = 57
            continue
        case 54: // if.then250
            let v_granulepos251: Int32 = (v_op) &+ (16)
            let v_value372: Int64 = load(v_granulepos251, Int64.self)
            let v_pcmlengths252: Int32 = (v_vf) &+ (68)
            let v_value374: Int32 = load(v_pcmlengths252, Int32.self)
            let v_current_link253: Int32 = (v_vf) &+ (96)
            let v_value376: Int32 = load(v_current_link253, Int32.self)
            let v_mul254: Int32 = v_value376 &* 2
            let v_arrayidx255: Int32 = (v_value374) &+ (Int32(truncatingIfNeeded: v_mul254) &* 8)
            let v_value379: Int64 = load(v_arrayidx255, Int64.self)
            let v_sub256: Int64 = v_value372 &- v_value379
            let v_pcm_offset257: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset257, Int64(v_sub256))
            let v_pcm_offset258: Int32 = (v_vf) &+ (80)
            let v_value384: Int64 = load(v_pcm_offset258, Int64.self)
            let v_cmp259: Bool = v_value384 < 0
            if v_cmp259 {
                block = 55
                continue
            }
            block = 56
            continue
        case 55: // if.then261
            let v_pcm_offset262: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset262, Int64(0))
            block = 56
            continue
        case 56: // if.end263
            let v_pcm_offset264: Int32 = (v_vf) &+ (80)
            let v_value393: Int64 = load(v_pcm_offset264, Int64.self)
            let v_add265: Int64 = v_value393 &+ v_total_1
            store(v_pcm_offset264, Int64(v_add265))
            block = 58
            continue
        case 57: // if.else266
            let v_os267: Int32 = (v_vf) &+ (120)
            let v_call268: Int32 = watch_ogg_stream_packetout(v_os267, 0)
            let _: Int64 = Int64(truncatingIfNeeded: v_call268)
            block = 44
            continue
        case 58: // if.end272
            let v_pcm_offset273: Int32 = (v_vf) &+ (80)
            let v_value403: Int64 = load(v_pcm_offset273, Int64.self)
            let v_cmp274: Bool = v_value403 > v_pos
            if v_cmp274 {
                v_result_10 = -129
                block = 61
                continue
            }
            block = 59
            continue
        case 59: // lor.lhs.false276
            let v_call277: Int64 = watch_ov_pcm_total(v_vf, -1)
            let v_cmp278: Bool = v_pos > v_call277
            if v_cmp278 {
                v_result_10 = -129
                block = 61
                continue
            }
            block = 60
            continue
        case 60: // if.end281
            let v_bittrack: Int32 = (v_vf) &+ (104)
            store(v_bittrack, Double(Double(bitPattern: 0)))
            let v_samptrack: Int32 = (v_vf) &+ (112)
            store(v_samptrack, Double(Double(bitPattern: 0)))
            v_retval_0 = 0
            block = 62
            continue
        case 61: // seek_error
            let v_pcm_offset282: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset282, Int64(-1))
            watch__decode_clear(v_vf)
            v_conv283 = Int32(truncatingIfNeeded: v_result_10)
            v_retval_0 = v_conv283
            block = 62
            continue
        case 62: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_ov_pcm_seek_page_lap(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    let v_call: Int32 = watch__ov_64_seek_lap(v_vf, v_pos, Int32(truncatingIfNeeded: unsafeBitCast(watch_ov_pcm_seek_page as @convention(c) (Int32, Int64) -> Int32, to: Int.self)))
    return v_call
}

@_spi(Port) public func watch_ov_pcm_tell(_ v_vf: Int32) -> Int64 {
    var v_retval_0: Int64 = 0
    var v_value9: Int64 = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value2: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value2 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_pcm_offset: Int32 = (v_vf) &+ (80)
        v_value9 = load(v_pcm_offset, Int64.self)
        v_retval_0 = v_value9
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_pcm_total(_ v_vf: Int32, _ v_i: Int32) -> Int64 {
    var v_acc_0: Int64 = 0
    var v_add: Int64 = 0
    var v_i6_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int64 = 0
    var v_value40: Int64 = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value3: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value3 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value10: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value10 != 0
        if v_tobool {
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value15: Int32 = load(v_links, Int32.self)
            let v_cmp1: Bool = v_i >= v_value15
            if v_cmp1 {
                v_retval_0 = -131
            } else {
                let v_cmp4: Bool = v_i < 0
                if v_cmp4 {
                    (v_acc_0, v_i6_0) = (0, 0)
                    loop4: while true {
                        let v_links7: Int32 = (v_vf) &+ (52)
                        let v_value29: Int32 = load(v_links7, Int32.self)
                        let v_cmp8: Bool = v_i6_0 < v_value29
                        if v_cmp8 {
                            let v_call: Int64 = watch_ov_pcm_total(v_vf, v_i6_0)
                            v_add = v_acc_0 &+ v_call
                            v_inc = v_i6_0 &+ 1
                            (v_acc_0, v_i6_0) = (v_add, v_inc)
                            continue loop4
                        } else {
                            v_retval_0 = v_acc_0
                            break loop4
                        }
                    }
                } else {
                    let v_pcmlengths: Int32 = (v_vf) &+ (68)
                    let v_value36: Int32 = load(v_pcmlengths, Int32.self)
                    let v_mul: Int32 = v_i &* 2
                    let v_add9: Int32 = v_mul &+ 1
                    let v_arrayidx: Int32 = (v_value36) &+ (Int32(truncatingIfNeeded: v_add9) &* 8)
                    v_value40 = load(v_arrayidx, Int64.self)
                    v_retval_0 = v_value40
                }
            }
        } else {
            v_retval_0 = -131
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_raw_seek(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    var v_accblock_0: Int32 = 0
    var v_accblock_1: Int32 = 0
    var v_accblock_3: Int32 = 0
    var v_add72: Int64 = 0
    var v_call121: Int32 = 0
    var v_call152: Int32 = 0
    var v_call40: Int32 = 0
    var v_call90: Int64 = 0
    var v_conv147: Int32 = 0
    var v_firstflag_0: Int32 = 0
    var v_firstflag_1: Int32 = 0
    var v_granulepos61_1: Int64 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc132: Int32 = 0
    var v_lastblock_0: Int32 = 0
    var v_lastflag_0: Int32 = 0
    var v_link120_0: Int32 = 0
    var v_og: Int32 = 0
    var v_op: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int64 = 0
    var v_thisblock_0: Int32 = 0
    var v_value149: Int32 = 0
    var v_work_os: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_work_os = Int32(truncatingIfNeeded: stack.allocate(360 * Int(1)))
            v_og = Int32(truncatingIfNeeded: stack.allocate(16 * Int(1)))
            v_op = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value6: Int32 = load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value6 < 2
            if v_cmp {
                v_retval_0 = -131
                block = 43
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_seekable: Int32 = (v_vf) &+ (4)
            let v_value13: Int32 = load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value13 != 0
            if v_tobool {
                block = 2
                continue
            }
            v_retval_0 = -138
            block = 43
            continue
        case 2: // if.end2
            let v_cmp3: Bool = v_pos < 0
            if v_cmp3 {
                v_retval_0 = -131
                block = 43
                continue
            }
            block = 3
            continue
        case 3: // lor.lhs.false
            let v_end: Int32 = (v_vf) &+ (16)
            let v_value21: Int64 = load(v_end, Int64.self)
            let v_cmp4: Bool = v_pos > v_value21
            if v_cmp4 {
                v_retval_0 = -131
                block = 43
                continue
            }
            block = 4
            continue
        case 4: // if.end6
            let v_ready_state7: Int32 = (v_vf) &+ (88)
            let v_value26: Int32 = load(v_ready_state7, Int32.self)
            let v_cmp8: Bool = v_value26 >= 3
            if v_cmp8 {
                block = 5
                continue
            }
            block = 8
            continue
        case 5: // if.then9
            let v_offsets: Int32 = (v_vf) &+ (56)
            let v_value32: Int32 = load(v_offsets, Int32.self)
            let v_current_link: Int32 = (v_vf) &+ (96)
            let v_value34: Int32 = load(v_current_link, Int32.self)
            let v_arrayidx: Int32 = (v_value32) &+ (Int32(truncatingIfNeeded: v_value34) &* 8)
            let v_value36: Int64 = load(v_arrayidx, Int64.self)
            let v_cmp10: Bool = v_pos < v_value36
            if v_cmp10 {
                block = 7
                continue
            }
            block = 6
            continue
        case 6: // lor.lhs.false11
            let v_offsets12: Int32 = (v_vf) &+ (56)
            let v_value42: Int32 = load(v_offsets12, Int32.self)
            let v_current_link13: Int32 = (v_vf) &+ (96)
            let v_value44: Int32 = load(v_current_link13, Int32.self)
            let v_add: Int32 = v_value44 &+ 1
            let v_arrayidx14: Int32 = (v_value42) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
            let v_value47: Int64 = load(v_arrayidx14, Int64.self)
            let v_cmp15: Bool = v_pos >= v_value47
            if v_cmp15 {
                block = 7
                continue
            }
            block = 8
            continue
        case 7: // if.then16
            watch__decode_clear(v_vf)
            block = 8
            continue
        case 8: // if.end18
            let v_pcm_offset: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset, Int64(-1))
            let v_os: Int32 = (v_vf) &+ (120)
            let v_current_serialno: Int32 = (v_vf) &+ (92)
            let v_value57: Int32 = load(v_current_serialno, Int32.self)
            _ = watch_ogg_stream_reset_serialno(v_os, v_value57)
            let v_vd: Int32 = (v_vf) &+ (480)
            _ = watch_vorbis_synthesis_restart(v_vd)
            let v_call20: Int32 = watch__seek_helper(v_vf, v_pos)
            let v_tobool21: Bool = v_call20 != 0
            if v_tobool21 {
                block = 9
                continue
            }
            block = 10
            continue
        case 9: // if.then22
            let v_pcm_offset23: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset23, Int64(-1))
            watch__decode_clear(v_vf)
            v_retval_0 = -137
            block = 43
            continue
        case 10: // if.end24
            let v_current_serialno25: Int32 = (v_vf) &+ (92)
            let v_value74: Int32 = load(v_current_serialno25, Int32.self)
            _ = watch_ogg_stream_init(v_work_os, v_value74)
            _ = watch_ogg_stream_reset(v_work_os)
            (v_lastflag_0, v_firstflag_0, v_accblock_0, v_lastblock_0) = (0, 0, 0, 0)
            block = 11
            continue
        case 11: // while.body
            let v_ready_state28: Int32 = (v_vf) &+ (88)
            let v_value93: Int32 = load(v_ready_state28, Int32.self)
            let v_cmp29: Bool = v_value93 >= 3
            if v_cmp29 {
                block = 12
                continue
            }
            block = 26
            continue
        case 12: // if.then30
            let v_call31: Int32 = watch_ogg_stream_packetout(v_work_os, v_op)
            let v_cmp32: Bool = v_call31 > 0
            if v_cmp32 {
                block = 13
                continue
            }
            block = 26
            continue
        case 13: // if.then33
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value104: Int32 = load(v_vi, Int32.self)
            let v_current_link34: Int32 = (v_vf) &+ (96)
            let v_value106: Int32 = load(v_current_link34, Int32.self)
            let v_arrayidx35: Int32 = (v_value104) &+ (Int32(truncatingIfNeeded: v_value106) &* 32)
            let v_codec_setup: Int32 = (v_arrayidx35) &+ (28)
            let v_value109: Int32 = load(v_codec_setup, Int32.self)
            let v_tobool36: Bool = v_value109 != 0
            if v_tobool36 {
                block = 14
                continue
            }
            block = 25
            continue
        case 14: // if.then37
            let v_vi38: Int32 = (v_vf) &+ (72)
            let v_value115: Int32 = load(v_vi38, Int32.self)
            let v_current_link39: Int32 = (v_vf) &+ (96)
            let v_value117: Int32 = load(v_current_link39, Int32.self)
            let v_add_ptr: Int32 = (v_value115) &+ (Int32(truncatingIfNeeded: v_value117) &* 32)
            v_call40 = watch_vorbis_packet_blocksize(v_add_ptr, v_op)
            let v_cmp41: Bool = v_call40 < 0
            if v_cmp41 {
                block = 15
                continue
            }
            block = 16
            continue
        case 15: // if.then42
            let v_os43: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_packetout(v_os43, 0)
            (v_thisblock_0, v_accblock_3) = (0, v_accblock_0)
            block = 19
            continue
        case 16: // if.else
            let v_tobool45: Bool = v_lastflag_0 == 0
            let v_tobool46: Bool = v_firstflag_0 != 0
            let v_or_cond: Bool = v_tobool45 ? true : v_tobool46
            if v_or_cond {
                block = 18
                continue
            }
            block = 17
            continue
        case 17: // if.then47
            let v_os48: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_packetout(v_os48, 0)
            (v_thisblock_0, v_accblock_3) = (v_call40, v_accblock_0)
            block = 19
            continue
        case 18: // if.else50
            let v_tobool51: Bool = v_lastblock_0 != 0
            let v_add53: Int32 = v_lastblock_0 &+ v_call40
            let v_shr: Int32 = v_add53 >> 2
            let v_add54: Int32 = v_accblock_0 &+ v_shr
            v_accblock_1 = v_tobool51 ? v_add54 : v_accblock_0
            (v_thisblock_0, v_accblock_3) = (v_call40, v_accblock_1)
            block = 19
            continue
        case 19: // if.end57
            let v_granulepos: Int32 = (v_op) &+ (16)
            let v_value144: Int64 = load(v_granulepos, Int64.self)
            let v_cmp58: Bool = v_value144 != -1
            if v_cmp58 {
                block = 20
                continue
            }
            (v_accblock_0, v_lastblock_0) = (v_accblock_3, v_thisblock_0)
            block = 11
            continue
        case 20: // if.then59
            let v_current_link60: Int32 = (v_vf) &+ (96)
            v_value149 = load(v_current_link60, Int32.self)
            let v_granulepos62: Int32 = (v_op) &+ (16)
            let v_value151: Int64 = load(v_granulepos62, Int64.self)
            let v_pcmlengths: Int32 = (v_vf) &+ (68)
            let v_value153: Int32 = load(v_pcmlengths, Int32.self)
            let v_mul: Int32 = v_value149 &* 2
            let v_arrayidx63: Int32 = (v_value153) &+ (Int32(truncatingIfNeeded: v_mul) &* 8)
            let v_value156: Int64 = load(v_arrayidx63, Int64.self)
            let v_sub: Int64 = v_value151 &- v_value156
            let v_cmp64: Bool = v_sub < 0
            v_spec_select = v_cmp64 ? 0 : v_sub
            (v_i_0, v_granulepos61_1) = (0, v_spec_select)
            block = 21
            continue
        case 21: // for.cond
            let v_cmp67: Bool = v_i_0 < v_value149
            if v_cmp67 {
                block = 22
                continue
            }
            block = 23
            continue
        case 22: // for.body
            let v_pcmlengths68: Int32 = (v_vf) &+ (68)
            let v_value171: Int32 = load(v_pcmlengths68, Int32.self)
            let v_mul69: Int32 = v_i_0 &* 2
            let v_add70: Int32 = v_mul69 &+ 1
            let v_arrayidx71: Int32 = (v_value171) &+ (Int32(truncatingIfNeeded: v_add70) &* 8)
            let v_value175: Int64 = load(v_arrayidx71, Int64.self)
            v_add72 = v_granulepos61_1 &+ v_value175
            v_inc = v_i_0 &+ 1
            (v_i_0, v_granulepos61_1) = (v_inc, v_add72)
            block = 21
            continue
        case 23: // for.end
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_accblock_3)
            let v_sub73: Int64 = v_granulepos61_1 &- v_conv
            let v_pcm_offset74: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset74, Int64(v_sub73))
            let v_pcm_offset75: Int32 = (v_vf) &+ (80)
            let v_value182: Int64 = load(v_pcm_offset75, Int64.self)
            let v_cmp76: Bool = v_value182 < 0
            if v_cmp76 {
                block = 24
                continue
            }
            block = 42
            continue
        case 24: // if.then78
            let v_pcm_offset79: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset79, Int64(0))
            block = 42
            continue
        case 25: // if.else82
            let v_os83: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_packetout(v_os83, 0)
            block = 26
            continue
        case 26: // if.end87
            let v_tobool88: Bool = v_lastblock_0 != 0
            if v_tobool88 {
                block = 29
                continue
            }
            block = 27
            continue
        case 27: // if.then89
            v_call90 = watch__get_next_page(v_vf, v_og, -1)
            let v_cmp91: Bool = v_call90 < 0
            if v_cmp91 {
                block = 28
                continue
            }
            block = 30
            continue
        case 28: // if.then93
            let v_call94: Int64 = watch_ov_pcm_total(v_vf, -1)
            let v_pcm_offset95: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset95, Int64(v_call94))
            block = 42
            continue
        case 29: // if.else97
            let v_pcm_offset98: Int32 = (v_vf) &+ (80)
            store(v_pcm_offset98, Int64(-1))
            block = 42
            continue
        case 30: // if.end99
            let v_ready_state100: Int32 = (v_vf) &+ (88)
            let v_value212: Int32 = load(v_ready_state100, Int32.self)
            let v_cmp101: Bool = v_value212 >= 3
            if v_cmp101 {
                block = 31
                continue
            }
            block = 34
            continue
        case 31: // if.then103
            let v_current_serialno104: Int32 = (v_vf) &+ (92)
            let v_value218: Int32 = load(v_current_serialno104, Int32.self)
            let v_call105: Int32 = watch_ogg_page_serialno(v_og)
            let v_cmp106: Bool = v_value218 != v_call105
            if v_cmp106 {
                block = 32
                continue
            }
            block = 34
            continue
        case 32: // if.then108
            let v_call109: Int32 = watch_ogg_page_bos(v_og)
            let v_tobool110: Bool = v_call109 != 0
            if v_tobool110 {
                block = 33
                continue
            }
            block = 34
            continue
        case 33: // if.then111
            watch__decode_clear(v_vf)
            _ = watch_ogg_stream_clear(v_work_os)
            block = 34
            continue
        case 34: // if.end115
            let v_ready_state116: Int32 = (v_vf) &+ (88)
            let v_value234: Int32 = load(v_ready_state116, Int32.self)
            let v_cmp117: Bool = v_value234 < 3
            if v_cmp117 {
                block = 35
                continue
            }
            v_firstflag_1 = v_firstflag_0
            block = 41
            continue
        case 35: // if.then119
            v_call121 = watch_ogg_page_serialno(v_og)
            v_link120_0 = 0
            block = 36
            continue
        case 36: // for.cond122
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value245: Int32 = load(v_links, Int32.self)
            let v_cmp123: Bool = v_link120_0 < v_value245
            if v_cmp123 {
                block = 37
                continue
            }
            block = 39
            continue
        case 37: // for.body125
            let v_serialnos: Int32 = (v_vf) &+ (64)
            let v_value250: Int32 = load(v_serialnos, Int32.self)
            let v_arrayidx126: Int32 = (v_value250) &+ (Int32(truncatingIfNeeded: v_link120_0) &* 4)
            let v_value252: Int32 = load(v_arrayidx126, Int32.self)
            let v_cmp127: Bool = v_value252 == v_call121
            if v_cmp127 {
                block = 39
                continue
            }
            block = 38
            continue
        case 38: // for.inc131
            v_inc132 = v_link120_0 &+ 1
            v_link120_0 = v_inc132
            block = 36
            continue
        case 39: // for.end133
            let v_links134: Int32 = (v_vf) &+ (52)
            let v_value257: Int32 = load(v_links134, Int32.self)
            let v_cmp135: Bool = v_link120_0 == v_value257
            if v_cmp135 {
                block = 11
                continue
            }
            block = 40
            continue
        case 40: // if.end138
            let v_current_link139: Int32 = (v_vf) &+ (96)
            store(v_current_link139, Int32(v_link120_0))
            let v_current_serialno140: Int32 = (v_vf) &+ (92)
            store(v_current_serialno140, Int32(v_call121))
            let v_os141: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_reset_serialno(v_os141, v_call121)
            _ = watch_ogg_stream_reset_serialno(v_work_os, v_call121)
            let v_ready_state144: Int32 = (v_vf) &+ (88)
            store(v_ready_state144, Int32(3))
            let v_dataoffsets: Int32 = (v_vf) &+ (60)
            let v_value271: Int32 = load(v_dataoffsets, Int32.self)
            let v_arrayidx145: Int32 = (v_value271) &+ (Int32(truncatingIfNeeded: v_link120_0) &* 8)
            let v_value273: Int64 = load(v_arrayidx145, Int64.self)
            let v_cmp146: Bool = v_call90 <= v_value273
            v_conv147 = v_cmp146 ? 1 : 0
            v_firstflag_1 = v_conv147
            block = 41
            continue
        case 41: // if.end148
            let v_os149: Int32 = (v_vf) &+ (120)
            _ = watch_ogg_stream_pagein(v_os149, v_og)
            _ = watch_ogg_stream_pagein(v_work_os, v_og)
            v_call152 = watch_ogg_page_eos(v_og)
            (v_lastflag_0, v_firstflag_0) = (v_call152, v_firstflag_1)
            block = 11
            continue
        case 42: // while.end
            _ = watch_ogg_stream_clear(v_work_os)
            let v_bittrack: Int32 = (v_vf) &+ (104)
            store(v_bittrack, Double(Double(bitPattern: 0)))
            let v_samptrack: Int32 = (v_vf) &+ (112)
            store(v_samptrack, Double(Double(bitPattern: 0)))
            v_retval_0 = 0
            block = 43
            continue
        case 43: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_ov_raw_seek_lap(_ v_vf: Int32, _ v_pos: Int64) -> Int32 {
    let v_call: Int32 = watch__ov_64_seek_lap(v_vf, v_pos, Int32(truncatingIfNeeded: unsafeBitCast(watch_ov_raw_seek as @convention(c) (Int32, Int64) -> Int32, to: Int.self)))
    return v_call
}

@_spi(Port) public func watch_ov_raw_tell(_ v_vf: Int32) -> Int64 {
    var v_retval_0: Int64 = 0
    var v_value9: Int64 = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value2: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value2 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_offset: Int32 = (v_vf) &+ (8)
        v_value9 = load(v_offset, Int64.self)
        v_retval_0 = v_value9
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_raw_total(_ v_vf: Int32, _ v_i: Int32) -> Int64 {
    var v_acc_0: Int64 = 0
    var v_add: Int64 = 0
    var v_i6_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Int64 = 0
    var v_sub: Int64 = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value3: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value3 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value10: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value10 != 0
        if v_tobool {
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value15: Int32 = load(v_links, Int32.self)
            let v_cmp1: Bool = v_i >= v_value15
            if v_cmp1 {
                v_retval_0 = -131
            } else {
                let v_cmp4: Bool = v_i < 0
                if v_cmp4 {
                    (v_acc_0, v_i6_0) = (0, 0)
                    loop4: while true {
                        let v_links7: Int32 = (v_vf) &+ (52)
                        let v_value29: Int32 = load(v_links7, Int32.self)
                        let v_cmp8: Bool = v_i6_0 < v_value29
                        if v_cmp8 {
                            let v_call: Int64 = watch_ov_raw_total(v_vf, v_i6_0)
                            v_add = v_acc_0 &+ v_call
                            v_inc = v_i6_0 &+ 1
                            (v_acc_0, v_i6_0) = (v_add, v_inc)
                            continue loop4
                        } else {
                            v_retval_0 = v_acc_0
                            break loop4
                        }
                    }
                } else {
                    let v_offsets: Int32 = (v_vf) &+ (56)
                    let v_value36: Int32 = load(v_offsets, Int32.self)
                    let v_add9: Int32 = v_i &+ 1
                    let v_arrayidx: Int32 = (v_value36) &+ (Int32(truncatingIfNeeded: v_add9) &* 8)
                    let v_value39: Int64 = load(v_arrayidx, Int64.self)
                    let v_offsets10: Int32 = (v_vf) &+ (56)
                    let v_value41: Int32 = load(v_offsets10, Int32.self)
                    let v_arrayidx11: Int32 = (v_value41) &+ (Int32(truncatingIfNeeded: v_i) &* 8)
                    let v_value43: Int64 = load(v_arrayidx11, Int64.self)
                    v_sub = v_value39 &- v_value43
                    v_retval_0 = v_sub
                }
            }
        } else {
            v_retval_0 = -131
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_read(_ v_vf: Int32, _ v_buffer: Int32, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int32) -> Int32 {
    let v_call: Int32 = watch_ov_read_filter(v_vf, v_buffer, v_length, v_bigendianp, v_word, v_sgned, v_bitstream, 0, 0)
    return v_call
}

@_spi(Port) public func watch_ov_read_filter(_ v_vf: Int32, _ v_buffer: Int32, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int32, _ v_filter: Int32, _ v_filter_param: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_add_ptr105: Int32 = 0
    var v_add_ptr125: Int32 = 0
    var v_add_ptr90: Int32 = 0
    var v_buffer_addr_0: Int32 = 0
    var v_buffer_addr_1: Int32 = 0
    var v_buffer_addr_2: Int32 = 0
    var v_buffer_addr_3: Int32 = 0
    var v_buffer_addr_4: Int32 = 0
    var v_buffer_addr_5: Int32 = 0
    var v_call: Int32 = 0
    var v_call11: Int32 = 0
    var v_call7: Int32 = 0
    var v_cond: Int32 = 0
    var v_cond61: Int32 = 0
    var v_dest_0: Int32 = 0
    var v_dest104_0: Int32 = 0
    var v_div28: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc127: Int32 = 0
    var v_inc130: Int32 = 0
    var v_inc164: Int32 = 0
    var v_inc167: Int32 = 0
    var v_inc201: Int32 = 0
    var v_inc204: Int32 = 0
    var v_inc56: Int32 = 0
    var v_inc92: Int32 = 0
    var v_inc95: Int32 = 0
    var v_incdec_ptr: Int32 = 0
    var v_incdec_ptr162: Int32 = 0
    var v_incdec_ptr199: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_j_3: Int32 = 0
    var v_j_4: Int32 = 0
    var v_mul: Int32 = 0
    var v_mul217: Int32 = 0
    var v_pcm: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_samples_0: Int32 = 0
    var v_value132: Int32 = 0
    var v_value164: Int32 = 0
    var v_value46: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_pcm = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            v_call = watch_host_is_big_endian()
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value13: Int32 = load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value13 < 2
            let v_cmp1: Bool = v_word <= 0
            let v_or_cond105: Bool = v_cmp || v_cmp1
            if v_or_cond105 {
                v_retval_0 = -131
                block = 42
                continue
            }
            block = 1
            continue
        case 1: // while.body
            let v_ready_state4: Int32 = (v_vf) &+ (88)
            let v_value22: Int32 = load(v_ready_state4, Int32.self)
            let v_cmp5: Bool = v_value22 == 4
            if v_cmp5 {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // if.then6
            let v_vd: Int32 = (v_vf) &+ (480)
            v_call7 = watch_vorbis_synthesis_pcmout(v_vd, v_pcm)
            let v_tobool: Bool = v_call7 != 0
            if v_tobool {
                block = 5
                continue
            }
            block = 3
            continue
        case 3: // if.end10
            v_call11 = watch__fetch_and_process_packet(v_vf, 0, 1, 1)
            let v_cmp12: Bool = v_call11 == -2
            if v_cmp12 {
                v_retval_0 = 0
                block = 42
                continue
            }
            block = 4
            continue
        case 4: // if.end14
            let v_cmp15: Bool = v_call11 <= 0
            if v_cmp15 {
                v_retval_0 = v_call11
                block = 42
                continue
            }
            block = 1
            continue
        case 5: // while.end
            let v_cmp18: Bool = v_call7 > 0
            if v_cmp18 {
                block = 6
                continue
            }
            v_retval_0 = v_call7
            block = 42
            continue
        case 6: // if.then19
            let v_call20: Int32 = watch_ov_info(v_vf, -1)
            let v_channels21: Int32 = (v_call20) &+ (4)
            v_value46 = load(v_channels21, Int32.self)
            v_mul = v_word &* v_value46
            let v_cmp22: Bool = v_value46 < 1
            let v_cmp23: Bool = v_value46 > 255
            let v_or_cond: Bool = v_cmp22 || v_cmp23
            if v_or_cond {
                v_retval_0 = -131
                block = 42
                continue
            }
            block = 7
            continue
        case 7: // if.end25
            let v_div: Int32 = v_length / v_mul
            let v_cmp26: Bool = v_call7 > v_div
            if v_cmp26 {
                block = 8
                continue
            }
            v_samples_0 = v_call7
            block = 9
            continue
        case 8: // if.then27
            v_div28 = v_length / v_mul
            v_samples_0 = v_div28
            block = 9
            continue
        case 9: // if.end29
            let v_cmp30: Bool = v_samples_0 <= 0
            if v_cmp30 {
                v_retval_0 = -131
                block = 42
                continue
            }
            block = 10
            continue
        case 10: // if.end32
            let v_tobool33: Bool = v_filter != 0
            if v_tobool33 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // if.then34
            let v_value68: Int32 = load(v_pcm, Int32.self)
            unsafeBitCast(Int(truncatingIfNeeded: v_filter), to: (@convention(c) (Int32, Int32, Int32, Int32) -> Void).self)(v_value68, v_value46, v_samples_0, v_filter_param)
            block = 12
            continue
        case 12: // if.end35
            let v_cmp36: Bool = v_word == 1
            if v_cmp36 {
                block = 13
                continue
            }
            block = 18
            continue
        case 13: // if.then37
            let v_tobool38: Bool = v_sgned != 0
            let _: Int64 = v_tobool38 ? 1 : 0
            v_cond = v_tobool38 ? 0 : 128
            (v_j_0, v_buffer_addr_0) = (0, v_buffer)
            block = 14
            continue
        case 14: // for.cond
            let v_cmp39: Bool = v_j_0 < v_samples_0
            if v_cmp39 {
                (v_i_0, v_buffer_addr_1) = (0, v_buffer_addr_0)
                block = 15
                continue
            }
            block = 39
            continue
        case 15: // for.cond40
            let v_cmp41: Bool = v_i_0 < v_value46
            if v_cmp41 {
                block = 16
                continue
            }
            block = 17
            continue
        case 16: // for.body42
            let v_value95: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx: Int32 = (v_value95) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value97: Int32 = load(v_arrayidx, Int32.self)
            let v_arrayidx43: Int32 = (v_value97) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value99: Float = load(v_arrayidx43, Float.self)
            let v_mul44: Float = v_value99 * Float(bitPattern: 1124073472)
            let v_conv: Double = Double(v_mul44)
            let v_call45: Int32 = watch_vorbis_ftoi(v_conv)
            let v_cmp46: Bool = v_call45 > 127
            let v_cmp49: Bool = v_call45 < -128
            let v_spec_select: Int32 = v_cmp49 ? -128 : v_call45
            let v_val_1: Int32 = v_cmp46 ? 127 : v_spec_select
            let v_add: Int32 = v_val_1 &+ v_cond
            let v_conv54: Int8 = Int8(truncatingIfNeeded: v_add)
            v_incdec_ptr = (v_buffer_addr_1) &+ (1)
            store(v_buffer_addr_1, Int8(v_conv54))
            v_inc = v_i_0 &+ 1
            (v_i_0, v_buffer_addr_1) = (v_inc, v_incdec_ptr)
            block = 15
            continue
        case 17: // for.inc55
            v_inc56 = v_j_0 &+ 1
            (v_j_0, v_buffer_addr_0) = (v_inc56, v_buffer_addr_1)
            block = 14
            continue
        case 18: // if.else58
            let v_tobool60: Bool = v_sgned != 0
            let _: Int64 = v_tobool60 ? 1 : 0
            v_cond61 = v_tobool60 ? 0 : 32768
            let v_cmp62: Bool = v_call == v_bigendianp
            if v_cmp62 {
                block = 19
                continue
            }
            block = 30
            continue
        case 19: // if.then64
            let v_tobool65: Bool = v_sgned != 0
            if v_tobool65 {
                v_i_1 = 0
                block = 20
                continue
            }
            v_i_2 = 0
            block = 25
            continue
        case 20: // for.cond67
            let v_cmp68: Bool = v_i_1 < v_value46
            if v_cmp68 {
                block = 21
                continue
            }
            block = 39
            continue
        case 21: // for.body70
            let v_value130: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx71: Int32 = (v_value130) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            v_value132 = load(v_arrayidx71, Int32.self)
            v_add_ptr = (v_buffer) &+ (Int32(truncatingIfNeeded: v_i_1) &* 2)
            (v_j_1, v_dest_0) = (0, v_add_ptr)
            block = 22
            continue
        case 22: // for.cond72
            let v_cmp73: Bool = v_j_1 < v_samples_0
            if v_cmp73 {
                block = 23
                continue
            }
            block = 24
            continue
        case 23: // for.body75
            let v_arrayidx76: Int32 = (v_value132) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value144: Float = load(v_arrayidx76, Float.self)
            let v_mul77: Float = v_value144 * Float(bitPattern: 1191182336)
            let v_conv78: Double = Double(v_mul77)
            let v_call79: Int32 = watch_vorbis_ftoi(v_conv78)
            let v_cmp80: Bool = v_call79 > 32767
            let v_cmp84: Bool = v_call79 < -32768
            let v_spec_select101: Int32 = v_cmp84 ? -32768 : v_call79
            let v_val_3: Int32 = v_cmp80 ? 32767 : v_spec_select101
            let v_conv89: Int16 = Int16(truncatingIfNeeded: v_val_3)
            store(v_dest_0, Int16(v_conv89))
            v_add_ptr90 = (v_dest_0) &+ (Int32(truncatingIfNeeded: v_value46) &* 2)
            v_inc92 = v_j_1 &+ 1
            (v_j_1, v_dest_0) = (v_inc92, v_add_ptr90)
            block = 22
            continue
        case 24: // for.inc94
            v_inc95 = v_i_1 &+ 1
            v_i_1 = v_inc95
            block = 20
            continue
        case 25: // for.cond98
            let v_cmp99: Bool = v_i_2 < v_value46
            if v_cmp99 {
                block = 26
                continue
            }
            block = 39
            continue
        case 26: // for.body101
            let v_value162: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx103: Int32 = (v_value162) &+ (Int32(truncatingIfNeeded: v_i_2) &* 4)
            v_value164 = load(v_arrayidx103, Int32.self)
            v_add_ptr105 = (v_buffer) &+ (Int32(truncatingIfNeeded: v_i_2) &* 2)
            (v_j_2, v_dest104_0) = (0, v_add_ptr105)
            block = 27
            continue
        case 27: // for.cond106
            let v_cmp107: Bool = v_j_2 < v_samples_0
            if v_cmp107 {
                block = 28
                continue
            }
            block = 29
            continue
        case 28: // for.body109
            let v_arrayidx110: Int32 = (v_value164) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value176: Float = load(v_arrayidx110, Float.self)
            let v_mul111: Float = v_value176 * Float(bitPattern: 1191182336)
            let v_conv112: Double = Double(v_mul111)
            let v_call113: Int32 = watch_vorbis_ftoi(v_conv112)
            let v_cmp114: Bool = v_call113 > 32767
            let v_cmp118: Bool = v_call113 < -32768
            let v_spec_select102: Int32 = v_cmp118 ? -32768 : v_call113
            let v_val_5: Int32 = v_cmp114 ? 32767 : v_spec_select102
            let v_add123: Int32 = v_val_5 &+ v_cond61
            let v_conv124: Int16 = Int16(truncatingIfNeeded: v_add123)
            store(v_dest104_0, Int16(v_conv124))
            v_add_ptr125 = (v_dest104_0) &+ (Int32(truncatingIfNeeded: v_value46) &* 2)
            v_inc127 = v_j_2 &+ 1
            (v_j_2, v_dest104_0) = (v_inc127, v_add_ptr125)
            block = 27
            continue
        case 29: // for.inc129
            v_inc130 = v_i_2 &+ 1
            v_i_2 = v_inc130
            block = 25
            continue
        case 30: // if.else133
            let v_tobool134: Bool = v_bigendianp != 0
            if v_tobool134 {
                (v_j_3, v_buffer_addr_2) = (0, v_buffer)
                block = 31
                continue
            }
            (v_j_4, v_buffer_addr_4) = (0, v_buffer)
            block = 35
            continue
        case 31: // for.cond136
            let v_cmp137: Bool = v_j_3 < v_samples_0
            if v_cmp137 {
                (v_i_3, v_buffer_addr_3) = (0, v_buffer_addr_2)
                block = 32
                continue
            }
            block = 39
            continue
        case 32: // for.cond140
            let v_cmp141: Bool = v_i_3 < v_value46
            if v_cmp141 {
                block = 33
                continue
            }
            block = 34
            continue
        case 33: // for.body143
            let v_value207: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx144: Int32 = (v_value207) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
            let v_value209: Int32 = load(v_arrayidx144, Int32.self)
            let v_arrayidx145: Int32 = (v_value209) &+ (Int32(truncatingIfNeeded: v_j_3) &* 4)
            let v_value211: Float = load(v_arrayidx145, Float.self)
            let v_mul146: Float = v_value211 * Float(bitPattern: 1191182336)
            let v_conv147: Double = Double(v_mul146)
            let v_call148: Int32 = watch_vorbis_ftoi(v_conv147)
            let v_cmp149: Bool = v_call148 > 32767
            let v_cmp153: Bool = v_call148 < -32768
            let v_spec_select103: Int32 = v_cmp153 ? -32768 : v_call148
            let v_val_7: Int32 = v_cmp149 ? 32767 : v_spec_select103
            let v_add158: Int32 = v_val_7 &+ v_cond61
            let v_shr: Int32 = v_add158 >> 8
            let v_conv159: Int8 = Int8(truncatingIfNeeded: v_shr)
            let v_incdec_ptr160: Int32 = (v_buffer_addr_3) &+ (1)
            store(v_buffer_addr_3, Int8(v_conv159))
            let v_and: Int32 = v_add158 & 255
            let v_conv161: Int8 = Int8(truncatingIfNeeded: v_and)
            v_incdec_ptr162 = (v_incdec_ptr160) &+ (1)
            store(v_incdec_ptr160, Int8(v_conv161))
            v_inc164 = v_i_3 &+ 1
            (v_i_3, v_buffer_addr_3) = (v_inc164, v_incdec_ptr162)
            block = 32
            continue
        case 34: // for.inc166
            v_inc167 = v_j_3 &+ 1
            (v_j_3, v_buffer_addr_2) = (v_inc167, v_buffer_addr_3)
            block = 31
            continue
        case 35: // for.cond171
            let v_cmp172: Bool = v_j_4 < v_samples_0
            if v_cmp172 {
                (v_i_4, v_buffer_addr_5) = (0, v_buffer_addr_4)
                block = 36
                continue
            }
            block = 39
            continue
        case 36: // for.cond175
            let v_cmp176: Bool = v_i_4 < v_value46
            if v_cmp176 {
                block = 37
                continue
            }
            block = 38
            continue
        case 37: // for.body178
            let v_value243: Int32 = load(v_pcm, Int32.self)
            let v_arrayidx179: Int32 = (v_value243) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            let v_value245: Int32 = load(v_arrayidx179, Int32.self)
            let v_arrayidx180: Int32 = (v_value245) &+ (Int32(truncatingIfNeeded: v_j_4) &* 4)
            let v_value247: Float = load(v_arrayidx180, Float.self)
            let v_mul181: Float = v_value247 * Float(bitPattern: 1191182336)
            let v_conv182: Double = Double(v_mul181)
            let v_call183: Int32 = watch_vorbis_ftoi(v_conv182)
            let v_cmp184: Bool = v_call183 > 32767
            let v_cmp188: Bool = v_call183 < -32768
            let v_spec_select104: Int32 = v_cmp188 ? -32768 : v_call183
            let v_val170_1: Int32 = v_cmp184 ? 32767 : v_spec_select104
            let v_add193: Int32 = v_val170_1 &+ v_cond61
            let v_and194: Int32 = v_add193 & 255
            let v_conv195: Int8 = Int8(truncatingIfNeeded: v_and194)
            let v_incdec_ptr196: Int32 = (v_buffer_addr_5) &+ (1)
            store(v_buffer_addr_5, Int8(v_conv195))
            let v_shr197: Int32 = v_add193 >> 8
            let v_conv198: Int8 = Int8(truncatingIfNeeded: v_shr197)
            v_incdec_ptr199 = (v_incdec_ptr196) &+ (1)
            store(v_incdec_ptr196, Int8(v_conv198))
            v_inc201 = v_i_4 &+ 1
            (v_i_4, v_buffer_addr_5) = (v_inc201, v_incdec_ptr199)
            block = 36
            continue
        case 38: // for.inc203
            v_inc204 = v_j_4 &+ 1
            (v_j_4, v_buffer_addr_4) = (v_inc204, v_buffer_addr_5)
            block = 35
            continue
        case 39: // if.end208
            let v_vd209: Int32 = (v_vf) &+ (480)
            _ = watch_vorbis_synthesis_read(v_vd209, v_samples_0)
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value269: Int32 = load(v_vi, Int32.self)
            let v_call211: Int32 = watch_vorbis_synthesis_halfrate_p(v_value269)
            let v_shl: Int32 = v_samples_0 << v_call211
            let v_conv212: Int64 = Int64(truncatingIfNeeded: v_shl)
            let v_pcm_offset: Int32 = (v_vf) &+ (80)
            let v_value275: Int64 = load(v_pcm_offset, Int64.self)
            let v_add213: Int64 = v_value275 &+ v_conv212
            store(v_pcm_offset, Int64(v_add213))
            let v_tobool214: Bool = v_bitstream != 0
            if v_tobool214 {
                block = 40
                continue
            }
            block = 41
            continue
        case 40: // if.then215
            let v_current_link: Int32 = (v_vf) &+ (96)
            let v_value283: Int32 = load(v_current_link, Int32.self)
            store(v_bitstream, Int32(v_value283))
            block = 41
            continue
        case 41: // if.end216
            v_mul217 = v_samples_0 &* v_mul
            v_retval_0 = v_mul217
            block = 42
            continue
        case 42: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_ov_read_float(_ v_vf: Int32, _ v_pcm_channels: Int32, _ v_length: Int32, _ v_bitstream: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call19: Int32 = 0
    var v_call5: Int32 = 0
    var v_pcm: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_pcm = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
            let v_ready_state: Int32 = (v_vf) &+ (88)
            let v_value6: Int32 = load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value6 < 2
            if v_cmp {
                v_retval_0 = -131
                block = 9
                continue
            }
            block = 1
            continue
        case 1: // while.body
            let v_ready_state1: Int32 = (v_vf) &+ (88)
            let v_value13: Int32 = load(v_ready_state1, Int32.self)
            let v_cmp2: Bool = v_value13 == 4
            if v_cmp2 {
                block = 2
                continue
            }
            block = 7
            continue
        case 2: // if.then3
            let v_vd: Int32 = (v_vf) &+ (480)
            v_call = watch_vorbis_synthesis_pcmout(v_vd, v_pcm)
            let v_tobool: Bool = v_call != 0
            if v_tobool {
                block = 3
                continue
            }
            block = 7
            continue
        case 3: // if.then4
            let v_vi: Int32 = (v_vf) &+ (72)
            let v_value25: Int32 = load(v_vi, Int32.self)
            v_call5 = watch_vorbis_synthesis_halfrate_p(v_value25)
            let v_tobool6: Bool = v_pcm_channels != 0
            if v_tobool6 {
                block = 4
                continue
            }
            block = 5
            continue
        case 4: // if.then7
            let v_value32: Int32 = load(v_pcm, Int32.self)
            store(v_pcm_channels, Int32(v_value32))
            block = 5
            continue
        case 5: // if.end8
            let v_cmp9: Bool = v_call > v_length
            v_spec_select = v_cmp9 ? v_length : v_call
            let v_vd12: Int32 = (v_vf) &+ (480)
            _ = watch_vorbis_synthesis_read(v_vd12, v_spec_select)
            let v_shl: Int32 = v_spec_select << v_call5
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_shl)
            let v_pcm_offset: Int32 = (v_vf) &+ (80)
            let v_value43: Int64 = load(v_pcm_offset, Int64.self)
            let v_add: Int64 = v_value43 &+ v_conv
            store(v_pcm_offset, Int64(v_add))
            let v_tobool14: Bool = v_bitstream != 0
            if v_tobool14 {
                block = 6
                continue
            }
            v_retval_0 = v_spec_select
            block = 9
            continue
        case 6: // if.then15
            let v_current_link: Int32 = (v_vf) &+ (96)
            let v_value50: Int32 = load(v_current_link, Int32.self)
            store(v_bitstream, Int32(v_value50))
            v_retval_0 = v_spec_select
            block = 9
            continue
        case 7: // if.end18
            v_call19 = watch__fetch_and_process_packet(v_vf, 0, 1, 1)
            let v_cmp20: Bool = v_call19 == -2
            if v_cmp20 {
                v_retval_0 = 0
                block = 9
                continue
            }
            block = 8
            continue
        case 8: // if.end23
            let v_cmp24: Bool = v_call19 <= 0
            if v_cmp24 {
                v_retval_0 = v_call19
                block = 9
                continue
            }
            block = 1
            continue
        case 9: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_ov_seekable(_ v_vf: Int32) -> Int32 {
    let v_seekable: Int32 = (v_vf) &+ (4)
    let v_value2: Int32 = load(v_seekable, Int32.self)
    return v_value2
}

@_spi(Port) public func watch_ov_serialnumber(_ v_vf: Int32, _ v_i: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call4: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value31: Int32 = 0
    var v_value36: Int32 = 0
    let v_links: Int32 = (v_vf) &+ (52)
    let v_value3: Int32 = load(v_links, Int32.self)
    let v_cmp: Bool = v_i >= v_value3
    if v_cmp {
        let v_links1: Int32 = (v_vf) &+ (52)
        let v_value10: Int32 = load(v_links1, Int32.self)
        let v_sub: Int32 = v_value10 &- 1
        v_call = watch_ov_serialnumber(v_vf, v_sub)
        v_retval_0 = v_call
    } else {
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value17: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value17 == 0
        let v_cmp2: Bool = v_i >= 0
        let v_or_cond: Bool = v_tobool && v_cmp2
        if v_or_cond {
            v_call4 = watch_ov_serialnumber(v_vf, -1)
            v_retval_0 = v_call4
        } else {
            let v_cmp6: Bool = v_i < 0
            if v_cmp6 {
                let v_current_serialno: Int32 = (v_vf) &+ (92)
                v_value31 = load(v_current_serialno, Int32.self)
                v_retval_0 = v_value31
            } else {
                let v_serialnos: Int32 = (v_vf) &+ (64)
                let v_value34: Int32 = load(v_serialnos, Int32.self)
                let v_arrayidx: Int32 = (v_value34) &+ (Int32(truncatingIfNeeded: v_i) &* 4)
                v_value36 = load(v_arrayidx, Int32.self)
                v_retval_0 = v_value36
            }
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_streams(_ v_vf: Int32) -> Int32 {
    let v_links: Int32 = (v_vf) &+ (52)
    let v_value2: Int32 = load(v_links, Int32.self)
    return v_value2
}

@_spi(Port) public func watch_ov_test(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32) -> Int32 {
    let v_callbacks_sroa_0_0_copyload: Int32 = load(watchTableBase + 514820, Int32.self)
    let v_callbacks_sroa_2_0_copyload: Int32 = load(watchTableBase + 514824, Int32.self)
    let v_callbacks_sroa_3_0_copyload: Int32 = load(watchTableBase + 514828, Int32.self)
    let v_callbacks_sroa_4_0_copyload: Int32 = load(watchTableBase + 514832, Int32.self)
    let v__fca_0_insert: SIMD4<Int32> = replacingLane(SIMD4<Int32>.zero, 0, v_callbacks_sroa_0_0_copyload)
    let v__fca_1_insert: SIMD4<Int32> = replacingLane(v__fca_0_insert, 1, v_callbacks_sroa_2_0_copyload)
    let v__fca_2_insert: SIMD4<Int32> = replacingLane(v__fca_1_insert, 2, v_callbacks_sroa_3_0_copyload)
    let v__fca_3_insert: SIMD4<Int32> = replacingLane(v__fca_2_insert, 3, v_callbacks_sroa_4_0_copyload)
    let v_call: Int32 = watch_ov_test_callbacks(v_f, v_vf, v_initial, v_ibytes, v__fca_3_insert)
    return v_call
}

@_spi(Port) public func watch_ov_test_callbacks(_ v_f: Int32, _ v_vf: Int32, _ v_initial: Int32, _ v_ibytes: Int32, _ v_callbacks_coerce: SIMD4<Int32>) -> Int32 {
    let v_callbacks_coerce_fca_0_extract: Int32 = v_callbacks_coerce[0]
    let v_callbacks_coerce_fca_1_extract: Int32 = v_callbacks_coerce[1]
    let v_callbacks_coerce_fca_2_extract: Int32 = v_callbacks_coerce[2]
    let v_callbacks_coerce_fca_3_extract: Int32 = v_callbacks_coerce[3]
    let v__fca_0_insert: SIMD4<Int32> = replacingLane(SIMD4<Int32>.zero, 0, v_callbacks_coerce_fca_0_extract)
    let v__fca_1_insert: SIMD4<Int32> = replacingLane(v__fca_0_insert, 1, v_callbacks_coerce_fca_1_extract)
    let v__fca_2_insert: SIMD4<Int32> = replacingLane(v__fca_1_insert, 2, v_callbacks_coerce_fca_2_extract)
    let v__fca_3_insert: SIMD4<Int32> = replacingLane(v__fca_2_insert, 3, v_callbacks_coerce_fca_3_extract)
    let v_call: Int32 = watch__ov_open1(v_f, v_vf, v_initial, v_ibytes, v__fca_3_insert)
    return v_call
}

@_spi(Port) public func watch_ov_test_open(_ v_vf: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value2: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value2 != 1
    if v_cmp {
        v_retval_0 = -131
    } else {
        v_call = watch__ov_open2(v_vf)
        v_retval_0 = v_call
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_time_seek(_ v_vf: Int32, _ v_seconds: Double) -> Int32 {
    var v_add10: Double = 0
    var v_add12: Int64 = 0
    var v_call: Double = 0
    var v_call22: Int32 = 0
    var v_inc: Int32 = 0
    var v_link_0: Int32 = 0
    var v_pcm_total_0: Int64 = 0
    var v_retval_0: Int32 = 0
    var v_time_total_0: Double = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value3: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value3 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value10: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value10 != 0
        if v_tobool {
            let v_cmp3: Bool = v_seconds < Double(bitPattern: 0)
            if v_cmp3 {
                v_retval_0 = -131
            } else {
                (v_pcm_total_0, v_time_total_0, v_link_0) = (0, Double(bitPattern: 0), 0)
                loop3: while true {
                    let v_links: Int32 = (v_vf) &+ (52)
                    let v_value25: Int32 = load(v_links, Int32.self)
                    let v_cmp6: Bool = v_link_0 < v_value25
                    if v_cmp6 {
                        v_call = watch_ov_time_total(v_vf, v_link_0)
                        let v_add: Double = v_time_total_0 + v_call
                        let v_cmp7: Bool = v_seconds < v_add
                        if v_cmp7 {
                            break loop3
                        } else {
                            v_add10 = v_time_total_0 + v_call
                            let v_pcmlengths: Int32 = (v_vf) &+ (68)
                            let v_value36: Int32 = load(v_pcmlengths, Int32.self)
                            let v_mul: Int32 = v_link_0 &* 2
                            let v_add11: Int32 = v_mul &+ 1
                            let v_arrayidx: Int32 = (v_value36) &+ (Int32(truncatingIfNeeded: v_add11) &* 8)
                            let v_value40: Int64 = load(v_arrayidx, Int64.self)
                            v_add12 = v_pcm_total_0 &+ v_value40
                            v_inc = v_link_0 &+ 1
                            (v_pcm_total_0, v_time_total_0, v_link_0) = (v_add12, v_add10, v_inc)
                            continue loop3
                        }
                    } else {
                        break loop3
                    }
                }
                let v_links13: Int32 = (v_vf) &+ (52)
                let v_value43: Int32 = load(v_links13, Int32.self)
                let v_cmp14: Bool = v_link_0 == v_value43
                if v_cmp14 {
                    v_retval_0 = -131
                } else {
                    let v_conv: Double = Double(v_pcm_total_0)
                    let v_sub: Double = v_seconds - v_time_total_0
                    let v_vi: Int32 = (v_vf) &+ (72)
                    let v_value50: Int32 = load(v_vi, Int32.self)
                    let v_arrayidx17: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_link_0) &* 32)
                    let v_rate: Int32 = (v_arrayidx17) &+ (8)
                    let v_value53: Int32 = load(v_rate, Int32.self)
                    let v_conv18: Double = Double(v_value53)
                    let v_mul19: Double = v_sub * v_conv18
                    let v_add20: Double = v_conv + v_mul19
                    let v_conv21: Int64 = truncateInteger(v_add20, Int64.self)
                    v_call22 = watch_ov_pcm_seek(v_vf, v_conv21)
                    v_retval_0 = v_call22
                }
            }
        } else {
            v_retval_0 = -138
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_time_seek_lap(_ v_vf: Int32, _ v_pos: Double) -> Int32 {
    let v_call: Int32 = watch__ov_d_seek_lap(v_vf, v_pos, Int32(truncatingIfNeeded: unsafeBitCast(watch_ov_time_seek as @convention(c) (Int32, Double) -> Int32, to: Int.self)))
    return v_call
}

@_spi(Port) public func watch_ov_time_seek_page(_ v_vf: Int32, _ v_seconds: Double) -> Int32 {
    var v_add10: Double = 0
    var v_add12: Int64 = 0
    var v_call: Double = 0
    var v_call22: Int32 = 0
    var v_inc: Int32 = 0
    var v_link_0: Int32 = 0
    var v_pcm_total_0: Int64 = 0
    var v_retval_0: Int32 = 0
    var v_time_total_0: Double = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value3: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value3 < 2
    if v_cmp {
        v_retval_0 = -131
    } else {
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value10: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value10 != 0
        if v_tobool {
            let v_cmp3: Bool = v_seconds < Double(bitPattern: 0)
            if v_cmp3 {
                v_retval_0 = -131
            } else {
                (v_pcm_total_0, v_time_total_0, v_link_0) = (0, Double(bitPattern: 0), 0)
                loop3: while true {
                    let v_links: Int32 = (v_vf) &+ (52)
                    let v_value25: Int32 = load(v_links, Int32.self)
                    let v_cmp6: Bool = v_link_0 < v_value25
                    if v_cmp6 {
                        v_call = watch_ov_time_total(v_vf, v_link_0)
                        let v_add: Double = v_time_total_0 + v_call
                        let v_cmp7: Bool = v_seconds < v_add
                        if v_cmp7 {
                            break loop3
                        } else {
                            v_add10 = v_time_total_0 + v_call
                            let v_pcmlengths: Int32 = (v_vf) &+ (68)
                            let v_value36: Int32 = load(v_pcmlengths, Int32.self)
                            let v_mul: Int32 = v_link_0 &* 2
                            let v_add11: Int32 = v_mul &+ 1
                            let v_arrayidx: Int32 = (v_value36) &+ (Int32(truncatingIfNeeded: v_add11) &* 8)
                            let v_value40: Int64 = load(v_arrayidx, Int64.self)
                            v_add12 = v_pcm_total_0 &+ v_value40
                            v_inc = v_link_0 &+ 1
                            (v_pcm_total_0, v_time_total_0, v_link_0) = (v_add12, v_add10, v_inc)
                            continue loop3
                        }
                    } else {
                        break loop3
                    }
                }
                let v_links13: Int32 = (v_vf) &+ (52)
                let v_value43: Int32 = load(v_links13, Int32.self)
                let v_cmp14: Bool = v_link_0 == v_value43
                if v_cmp14 {
                    v_retval_0 = -131
                } else {
                    let v_conv: Double = Double(v_pcm_total_0)
                    let v_sub: Double = v_seconds - v_time_total_0
                    let v_vi: Int32 = (v_vf) &+ (72)
                    let v_value50: Int32 = load(v_vi, Int32.self)
                    let v_arrayidx17: Int32 = (v_value50) &+ (Int32(truncatingIfNeeded: v_link_0) &* 32)
                    let v_rate: Int32 = (v_arrayidx17) &+ (8)
                    let v_value53: Int32 = load(v_rate, Int32.self)
                    let v_conv18: Double = Double(v_value53)
                    let v_mul19: Double = v_sub * v_conv18
                    let v_add20: Double = v_conv + v_mul19
                    let v_conv21: Int64 = truncateInteger(v_add20, Int64.self)
                    v_call22 = watch_ov_pcm_seek_page(v_vf, v_conv21)
                    v_retval_0 = v_call22
                }
            }
        } else {
            v_retval_0 = -138
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_time_seek_page_lap(_ v_vf: Int32, _ v_pos: Double) -> Int32 {
    let v_call: Int32 = watch__ov_d_seek_lap(v_vf, v_pos, Int32(truncatingIfNeeded: unsafeBitCast(watch_ov_time_seek_page as @convention(c) (Int32, Double) -> Int32, to: Int.self)))
    return v_call
}

@_spi(Port) public func watch_ov_time_tell(_ v_vf: Int32) -> Double {
    var v_add15: Double = 0
    var v_call: Int64 = 0
    var v_call2: Double = 0
    var v_dec: Int32 = 0
    var v_link_0: Int32 = 0
    var v_link_1: Int32 = 0
    var v_pcm_total_0: Int64 = 0
    var v_pcm_total_2: Int64 = 0
    var v_retval_0: Double = 0
    var v_sub: Int32 = 0
    var v_sub4: Int64 = 0
    var v_sub6: Double = 0
    var v_time_total_0: Double = 0
    var v_time_total_2: Double = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value2: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value2 < 2
    if v_cmp {
        v_retval_0 = Double(bitPattern: 13862185206162653184)
    } else {
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value9: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value9 != 0
        if v_tobool {
            v_call = watch_ov_pcm_total(v_vf, -1)
            v_call2 = watch_ov_time_total(v_vf, -1)
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value19: Int32 = load(v_links, Int32.self)
            v_sub = v_value19 &- 1
            (v_link_0, v_pcm_total_0, v_time_total_0) = (v_sub, v_call, v_call2)
            loop3: while true {
                let v_cmp3: Bool = v_link_0 >= 0
                if v_cmp3 {
                    let v_pcmlengths: Int32 = (v_vf) &+ (68)
                    let v_value34: Int32 = load(v_pcmlengths, Int32.self)
                    let v_mul: Int32 = v_link_0 &* 2
                    let v_add: Int32 = v_mul &+ 1
                    let v_arrayidx: Int32 = (v_value34) &+ (Int32(truncatingIfNeeded: v_add) &* 8)
                    let v_value38: Int64 = load(v_arrayidx, Int64.self)
                    v_sub4 = v_pcm_total_0 &- v_value38
                    let v_call5: Double = watch_ov_time_total(v_vf, v_link_0)
                    v_sub6 = v_time_total_0 - v_call5
                    let v_pcm_offset: Int32 = (v_vf) &+ (80)
                    let v_value41: Int64 = load(v_pcm_offset, Int64.self)
                    let v_cmp7: Bool = v_value41 >= v_sub4
                    if v_cmp7 {
                        (v_link_1, v_pcm_total_2, v_time_total_2) = (v_link_0, v_sub4, v_sub6)
                        break loop3
                    } else {
                        v_dec = v_link_0 &+ -1
                        (v_link_0, v_pcm_total_0, v_time_total_0) = (v_dec, v_sub4, v_sub6)
                        continue loop3
                    }
                } else {
                    (v_link_1, v_pcm_total_2, v_time_total_2) = (v_link_0, v_pcm_total_0, v_time_total_0)
                    break loop3
                }
            }
        } else {
            (v_link_1, v_pcm_total_2, v_time_total_2) = (0, 0, Double(bitPattern: 0))
        }
        let v_pcm_offset11: Int32 = (v_vf) &+ (80)
        let v_value49: Int64 = load(v_pcm_offset11, Int64.self)
        let v_sub12: Int64 = v_value49 &- v_pcm_total_2
        let v_conv: Double = Double(v_sub12)
        let v_vi: Int32 = (v_vf) &+ (72)
        let v_value53: Int32 = load(v_vi, Int32.self)
        let v_arrayidx13: Int32 = (v_value53) &+ (Int32(truncatingIfNeeded: v_link_1) &* 32)
        let v_rate: Int32 = (v_arrayidx13) &+ (8)
        let v_value56: Int32 = load(v_rate, Int32.self)
        let v_conv14: Double = Double(v_value56)
        let v_div: Double = v_conv / v_conv14
        v_add15 = v_time_total_2 + v_div
        v_retval_0 = v_add15
    }
    return v_retval_0
}

@_spi(Port) public func watch_ov_time_total(_ v_vf: Int32, _ v_i: Int32) -> Double {
    var v_acc_0: Double = 0
    var v_add: Double = 0
    var v_div: Double = 0
    var v_i6_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_retval_0: Double = 0
    let v_ready_state: Int32 = (v_vf) &+ (88)
    let v_value3: Int32 = load(v_ready_state, Int32.self)
    let v_cmp: Bool = v_value3 < 2
    if v_cmp {
        v_retval_0 = Double(bitPattern: 13862185206162653184)
    } else {
        let v_seekable: Int32 = (v_vf) &+ (4)
        let v_value10: Int32 = load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value10 != 0
        if v_tobool {
            let v_links: Int32 = (v_vf) &+ (52)
            let v_value15: Int32 = load(v_links, Int32.self)
            let v_cmp1: Bool = v_i >= v_value15
            if v_cmp1 {
                v_retval_0 = Double(bitPattern: 13862185206162653184)
            } else {
                let v_cmp4: Bool = v_i < 0
                if v_cmp4 {
                    (v_acc_0, v_i6_0) = (Double(bitPattern: 0), 0)
                    loop4: while true {
                        let v_links7: Int32 = (v_vf) &+ (52)
                        let v_value29: Int32 = load(v_links7, Int32.self)
                        let v_cmp8: Bool = v_i6_0 < v_value29
                        if v_cmp8 {
                            let v_call: Double = watch_ov_time_total(v_vf, v_i6_0)
                            v_add = v_acc_0 + v_call
                            v_inc = v_i6_0 &+ 1
                            (v_acc_0, v_i6_0) = (v_add, v_inc)
                            continue loop4
                        } else {
                            v_retval_0 = v_acc_0
                            break loop4
                        }
                    }
                } else {
                    let v_pcmlengths: Int32 = (v_vf) &+ (68)
                    let v_value36: Int32 = load(v_pcmlengths, Int32.self)
                    let v_mul: Int32 = v_i &* 2
                    let v_add9: Int32 = v_mul &+ 1
                    let v_arrayidx: Int32 = (v_value36) &+ (Int32(truncatingIfNeeded: v_add9) &* 8)
                    let v_value40: Int64 = load(v_arrayidx, Int64.self)
                    let v_conv: Double = Double(v_value40)
                    let v_vi: Int32 = (v_vf) &+ (72)
                    let v_value43: Int32 = load(v_vi, Int32.self)
                    let v_arrayidx10: Int32 = (v_value43) &+ (Int32(truncatingIfNeeded: v_i) &* 32)
                    let v_rate: Int32 = (v_arrayidx10) &+ (8)
                    let v_value46: Int32 = load(v_rate, Int32.self)
                    let v_conv11: Double = Double(v_value46)
                    v_div = v_conv / v_conv11
                    v_retval_0 = v_div
                }
            }
        } else {
            v_retval_0 = Double(bitPattern: 13862185206162653184)
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_ftoi(_ v_f: Double) -> Int32 {
    let v_add: Double = v_f + Double(bitPattern: 4602678819172646912)
    let v_value2: Double = watch_llvm_floor_f64(v_add)
    let v_conv: Int32 = truncateInteger(v_value2, Int32.self)
    return v_conv
}

#endif
