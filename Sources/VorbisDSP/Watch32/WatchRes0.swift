// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch__01class(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_ch: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_add36: Int32 = 0
    var v_call: Int32 = 0
    var v_conv3: Float = 0
    var v_conv42: Int32 = 0
    var v_div: Int32 = 0
    var v_ent_0: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc38: Int32 = 0
    var v_inc61: Int32 = 0
    var v_inc66: Int32 = 0
    var v_inc69: Int32 = 0
    var v_j_0: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_max_0: Int32 = 0
    var v_max_1: Int32 = 0
    var v_sub: Int32 = 0
    var v_value5: Int32 = 0
    var v_value7: Int32 = 0
    var v_value88: Int32 = 0
    var v_value9: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_info1: Int32 = (v_vl)
            v_value5 = load(v_info1, Int32.self)
            let v_grouping: Int32 = (v_value5) &+ (8)
            v_value7 = load(v_grouping, Int32.self)
            let v_partitions: Int32 = (v_value5) &+ (12)
            v_value9 = load(v_partitions, Int32.self)
            let v_end: Int32 = (v_value5) &+ (4)
            let v_value11: Int32 = load(v_end, Int32.self)
            let v_begin: Int32 = (v_value5)
            let v_value13: Int32 = load(v_begin, Int32.self)
            v_sub = v_value11 &- v_value13
            v_div = v_sub / v_value7
            let v_mul: Int32 = v_ch &* 4
            v_call = watch__vorbis_block_alloc(v_vb, v_mul)
            let v_conv: Double = Double(v_value7)
            let v_div2: Double = Double(bitPattern: 4636737291354636288) / v_conv
            v_conv3 = Float(v_div2)
            v_i_0 = 0
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_i_0 < v_ch
            if v_cmp {
                block = 2
                continue
            }
            v_i_1 = 0
            block = 3
            continue
        case 2: // for.body
            let v_div5: Int32 = v_sub / v_value7
            let v_mul6: Int32 = v_div5 &* 4
            let v_call7: Int32 = watch__vorbis_block_alloc(v_vb, v_mul6)
            let v_arrayidx: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx, Int32(v_call7))
            let v_arrayidx8: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value37: Int32 = load(v_arrayidx8, Int32.self)
            let v_div9: Int32 = v_sub / v_value7
            let v_mul10: Int32 = v_div9 &* 4
            watch_llvm_memset_p0_i32(v_value37, 0, v_mul10, false)
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 1
            continue
        case 3: // for.cond11
            let v_cmp12: Bool = v_i_1 < v_div
            if v_cmp12 {
                block = 4
                continue
            }
            block = 18
            continue
        case 4: // for.body14
            let v_mul15: Int32 = v_i_1 &* v_value7
            let v_begin16: Int32 = (v_value5)
            let v_value52: Int32 = load(v_begin16, Int32.self)
            v_add = v_mul15 &+ v_value52
            v_j_0 = 0
            block = 5
            continue
        case 5: // for.cond17
            let v_cmp18: Bool = v_j_0 < v_ch
            if v_cmp18 {
                (v_k_0, v_max_0, v_ent_0) = (0, 0, 0)
                block = 6
                continue
            }
            block = 17
            continue
        case 6: // for.cond21
            let v_cmp22: Bool = v_k_0 < v_value7
            if v_cmp22 {
                block = 7
                continue
            }
            block = 10
            continue
        case 7: // for.body24
            let v_arrayidx25: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value74: Int32 = load(v_arrayidx25, Int32.self)
            let v_add26: Int32 = v_add &+ v_k_0
            let v_arrayidx27: Int32 = (v_value74) &+ (Int32(truncatingIfNeeded: v_add26) &* 4)
            let v_value77: Int32 = load(v_arrayidx27, Int32.self)
            let v_value78: Int32 = watch_llvm_abs_i32(v_value77, true)
            let v_cmp28: Bool = v_value78 > v_max_0
            if v_cmp28 {
                block = 8
                continue
            }
            v_max_1 = v_max_0
            block = 9
            continue
        case 8: // if.then
            let v_arrayidx30: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value84: Int32 = load(v_arrayidx30, Int32.self)
            let v_add31: Int32 = v_add &+ v_k_0
            let v_arrayidx32: Int32 = (v_value84) &+ (Int32(truncatingIfNeeded: v_add31) &* 4)
            let v_value87: Int32 = load(v_arrayidx32, Int32.self)
            v_value88 = watch_llvm_abs_i32(v_value87, true)
            v_max_1 = v_value88
            block = 9
            continue
        case 9: // if.end
            let v_arrayidx33: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value91: Int32 = load(v_arrayidx33, Int32.self)
            let v_add34: Int32 = v_add &+ v_k_0
            let v_arrayidx35: Int32 = (v_value91) &+ (Int32(truncatingIfNeeded: v_add34) &* 4)
            let v_value94: Int32 = load(v_arrayidx35, Int32.self)
            let v_value95: Int32 = watch_llvm_abs_i32(v_value94, true)
            v_add36 = v_ent_0 &+ v_value95
            v_inc38 = v_k_0 &+ 1
            (v_k_0, v_max_0, v_ent_0) = (v_inc38, v_max_1, v_add36)
            block = 6
            continue
        case 10: // for.end39
            let v_conv40: Float = Float(v_ent_0)
            let v_mul41: Float = v_conv40 * v_conv3
            v_conv42 = truncateInteger(v_mul41, Int32.self)
            v_k_1 = 0
            block = 11
            continue
        case 11: // for.cond43
            let v_sub44: Int32 = v_value9 &- 1
            let v_cmp45: Bool = v_k_1 < v_sub44
            if v_cmp45 {
                block = 12
                continue
            }
            block = 16
            continue
        case 12: // for.body47
            let v_classmetric1: Int32 = (v_value5) &+ (2328)
            let v_arrayidx48: Int32 = (v_classmetric1) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
            let v_value111: Int32 = load(v_arrayidx48, Int32.self)
            let v_cmp49: Bool = v_max_0 <= v_value111
            if v_cmp49 {
                block = 13
                continue
            }
            block = 15
            continue
        case 13: // land.lhs.true
            let v_classmetric2: Int32 = (v_value5) &+ (2584)
            let v_arrayidx51: Int32 = (v_classmetric2) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
            let v_value117: Int32 = load(v_arrayidx51, Int32.self)
            let v_cmp52: Bool = v_value117 < 0
            if v_cmp52 {
                block = 16
                continue
            }
            block = 14
            continue
        case 14: // lor.lhs.false
            let v_classmetric254: Int32 = (v_value5) &+ (2584)
            let v_arrayidx55: Int32 = (v_classmetric254) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
            let v_value123: Int32 = load(v_arrayidx55, Int32.self)
            let v_cmp56: Bool = v_conv42 < v_value123
            if v_cmp56 {
                block = 16
                continue
            }
            block = 15
            continue
        case 15: // for.inc60
            v_inc61 = v_k_1 &+ 1
            v_k_1 = v_inc61
            block = 11
            continue
        case 16: // for.end62
            let v_arrayidx63: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value128: Int32 = load(v_arrayidx63, Int32.self)
            let v_arrayidx64: Int32 = (v_value128) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            store(v_arrayidx64, Int32(v_k_1))
            v_inc66 = v_j_0 &+ 1
            v_j_0 = v_inc66
            block = 5
            continue
        case 17: // for.inc68
            v_inc69 = v_i_1 &+ 1
            v_i_1 = v_inc69
            block = 3
            continue
        case 18: // for.end70
            let v_frames: Int32 = (v_vl) &+ (40)
            let v_value134: Int32 = load(v_frames, Int32.self)
            let v_inc71: Int32 = v_value134 &+ 1
            store(v_frames, Int32(v_inc71))
            return v_call
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__01forward(_ v_opb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_ch: Int32, _ v_partword: Int32, _ v_encode: Int32) -> Int32 {
    var v_add19: Int32 = 0
    var v_add36: Int32 = 0
    var v_div: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc27: Int32 = 0
    var v_inc67: Int32 = 0
    var v_inc70: Int32 = 0
    var v_inc71: Int32 = 0
    var v_inc75: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_mul: Int32 = 0
    var v_resbits: Int32 = 0
    var v_resvals: Int32 = 0
    var v_s_0: Int32 = 0
    var v_val_0: Int32 = 0
    var v_val_1: Int32 = 0
    var v_value11: Int32 = 0
    var v_value13: Int32 = 0
    var v_value158: Int32 = 0
    var v_value17: Int32 = 0
    var v_value60: Int32 = 0
    var v_value9: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_resbits = Int32(truncatingIfNeeded: stack.allocate(512 * Int(1)))
    v_resvals = Int32(truncatingIfNeeded: stack.allocate(512 * Int(1)))
    let v_info1: Int32 = (v_vl)
    v_value9 = load(v_info1, Int32.self)
    let v_grouping: Int32 = (v_value9) &+ (8)
    v_value11 = load(v_grouping, Int32.self)
    let v_partitions: Int32 = (v_value9) &+ (12)
    v_value13 = load(v_partitions, Int32.self)
    let v_phrasebook: Int32 = (v_vl) &+ (16)
    let v_value15: Int32 = load(v_phrasebook, Int32.self)
    let v_dim: Int32 = (v_value15)
    v_value17 = load(v_dim, Int32.self)
    let v_end: Int32 = (v_value9) &+ (4)
    let v_value19: Int32 = load(v_end, Int32.self)
    let v_begin: Int32 = (v_value9)
    let v_value21: Int32 = load(v_begin, Int32.self)
    let v_sub: Int32 = v_value19 &- v_value21
    v_div = v_sub / v_value11
    let v_arraydecay: Int32 = (v_resbits)
    watch_llvm_memset_p0_i32(v_arraydecay, 0, 512, false)
    let v_arraydecay2: Int32 = (v_resvals)
    watch_llvm_memset_p0_i32(v_arraydecay2, 0, 512, false)
    v_s_0 = 0
    loop1: while true {
        let v_stages: Int32 = (v_vl) &+ (8)
        let v_value36: Int32 = load(v_stages, Int32.self)
        let v_cmp: Bool = v_s_0 < v_value36
        if v_cmp {
            v_i_0 = 0
            loop2: while true {
                let v_cmp4: Bool = v_i_0 < v_div
                if v_cmp4 {
                    let v_cmp6: Bool = v_s_0 == 0
                    if v_cmp6 {
                        v_j_0 = 0
                        loop4: while true {
                            let v_cmp8: Bool = v_j_0 < v_ch
                            if v_cmp8 {
                                let v_arrayidx: Int32 = (v_partword) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                                let v_value58: Int32 = load(v_arrayidx, Int32.self)
                                let v_arrayidx10: Int32 = (v_value58) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                                v_value60 = load(v_arrayidx10, Int32.self)
                                (v_val_0, v_k_0) = (v_value60, 1)
                                loop6: while true {
                                    let v_cmp12: Bool = v_k_0 < v_value17
                                    if v_cmp12 {
                                        v_mul = v_val_0 &* v_value13
                                        let v_add: Int32 = v_i_0 &+ v_k_0
                                        let v_cmp14: Bool = v_add < v_div
                                        if v_cmp14 {
                                            let v_arrayidx16: Int32 = (v_partword) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                                            let v_value78: Int32 = load(v_arrayidx16, Int32.self)
                                            let v_add17: Int32 = v_i_0 &+ v_k_0
                                            let v_arrayidx18: Int32 = (v_value78) &+ (Int32(truncatingIfNeeded: v_add17) &* 4)
                                            let v_value81: Int32 = load(v_arrayidx18, Int32.self)
                                            v_add19 = v_mul &+ v_value81
                                            v_val_1 = v_add19
                                        } else {
                                            v_val_1 = v_mul
                                        }
                                        v_inc = v_k_0 &+ 1
                                        (v_val_0, v_k_0) = (v_val_1, v_inc)
                                        continue loop6
                                    } else {
                                        break loop6
                                    }
                                }
                                let v_phrasebook20: Int32 = (v_vl) &+ (16)
                                let v_value86: Int32 = load(v_phrasebook20, Int32.self)
                                let v_entries: Int32 = (v_value86) &+ (4)
                                let v_value88: Int32 = load(v_entries, Int32.self)
                                let v_cmp21: Bool = v_val_0 < v_value88
                                if v_cmp21 {
                                    let v_phrasebook23: Int32 = (v_vl) &+ (16)
                                    let v_value93: Int32 = load(v_phrasebook23, Int32.self)
                                    let v_call: Int32 = watch_vorbis_book_encode(v_value93, v_val_0, v_opb)
                                    let v_phrasebits: Int32 = (v_vl) &+ (36)
                                    let v_value97: Int32 = load(v_phrasebits, Int32.self)
                                    let v_add24: Int32 = v_value97 &+ v_call
                                    store(v_phrasebits, Int32(v_add24))
                                } else {
                                }
                                v_inc27 = v_j_0 &+ 1
                                v_j_0 = v_inc27
                                continue loop4
                            } else {
                                break loop4
                            }
                        }
                    } else {
                    }
                    (v_k_1, v_i_1) = (0, v_i_0)
                    loop14: while true {
                        let v_cmp31: Bool = v_k_1 < v_value17
                        let v_cmp32: Bool = v_i_1 < v_div
                        let v_spec_select: Bool = v_cmp31 ? v_cmp32 : false
                        if v_spec_select {
                            let v_mul34: Int32 = v_i_1 &* v_value11
                            let v_begin35: Int32 = (v_value9)
                            let v_value114: Int32 = load(v_begin35, Int32.self)
                            v_add36 = v_mul34 &+ v_value114
                            v_j_1 = 0
                            loop16: while true {
                                let v_cmp38: Bool = v_j_1 < v_ch
                                if v_cmp38 {
                                    let v_cmp40: Bool = v_s_0 == 0
                                    if v_cmp40 {
                                        let v_arrayidx42: Int32 = (v_partword) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                                        let v_value129: Int32 = load(v_arrayidx42, Int32.self)
                                        let v_arrayidx43: Int32 = (v_value129) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                        let v_value131: Int32 = load(v_arrayidx43, Int32.self)
                                        let v_arrayidx44: Int32 = (v_resvals) &+ (Int32(truncatingIfNeeded: v_value131) &* 4)
                                        let v_value133: Int32 = load(v_arrayidx44, Int32.self)
                                        let v_add45: Int32 = v_value133 &+ v_value11
                                        store(v_arrayidx44, Int32(v_add45))
                                    } else {
                                    }
                                    let v_secondstages: Int32 = (v_value9) &+ (24)
                                    let v_arrayidx47: Int32 = (v_partword) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                                    let v_value139: Int32 = load(v_arrayidx47, Int32.self)
                                    let v_arrayidx48: Int32 = (v_value139) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                    let v_value141: Int32 = load(v_arrayidx48, Int32.self)
                                    let v_arrayidx49: Int32 = (v_secondstages) &+ (Int32(truncatingIfNeeded: v_value141) &* 4)
                                    let v_value143: Int32 = load(v_arrayidx49, Int32.self)
                                    let v_shl: Int32 = 1 << v_s_0
                                    let v_and: Int32 = v_value143 & v_shl
                                    let v_tobool: Bool = v_and != 0
                                    if v_tobool {
                                        let v_partbooks: Int32 = (v_vl) &+ (20)
                                        let v_value150: Int32 = load(v_partbooks, Int32.self)
                                        let v_arrayidx51: Int32 = (v_partword) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                                        let v_value152: Int32 = load(v_arrayidx51, Int32.self)
                                        let v_arrayidx52: Int32 = (v_value152) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                        let v_value154: Int32 = load(v_arrayidx52, Int32.self)
                                        let v_arrayidx53: Int32 = (v_value150) &+ (Int32(truncatingIfNeeded: v_value154) &* 4)
                                        let v_value156: Int32 = load(v_arrayidx53, Int32.self)
                                        let v_arrayidx54: Int32 = (v_value156) &+ (Int32(truncatingIfNeeded: v_s_0) &* 4)
                                        v_value158 = load(v_arrayidx54, Int32.self)
                                        let v_tobool55: Bool = v_value158 != 0
                                        if v_tobool55 {
                                            let v_arrayidx57: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                                            let v_value163: Int32 = load(v_arrayidx57, Int32.self)
                                            let v_add_ptr: Int32 = (v_value163) &+ (Int32(truncatingIfNeeded: v_add36) &* 4)
                                            let v_call58: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_encode), to: (@convention(c) (Int32, Int32, Int32, Int32) -> Int32).self)(v_opb, v_add_ptr, v_value11, v_value158)
                                            let v_postbits: Int32 = (v_vl) &+ (32)
                                            let v_value167: Int32 = load(v_postbits, Int32.self)
                                            let v_add59: Int32 = v_value167 &+ v_call58
                                            store(v_postbits, Int32(v_add59))
                                            let v_arrayidx60: Int32 = (v_partword) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                                            let v_value171: Int32 = load(v_arrayidx60, Int32.self)
                                            let v_arrayidx61: Int32 = (v_value171) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                            let v_value173: Int32 = load(v_arrayidx61, Int32.self)
                                            let v_arrayidx62: Int32 = (v_resbits) &+ (Int32(truncatingIfNeeded: v_value173) &* 4)
                                            let v_value175: Int32 = load(v_arrayidx62, Int32.self)
                                            let v_add63: Int32 = v_value175 &+ v_call58
                                            store(v_arrayidx62, Int32(v_add63))
                                        } else {
                                        }
                                    } else {
                                    }
                                    v_inc67 = v_j_1 &+ 1
                                    v_j_1 = v_inc67
                                    continue loop16
                                } else {
                                    break loop16
                                }
                            }
                            v_inc70 = v_k_1 &+ 1
                            v_inc71 = v_i_1 &+ 1
                            (v_k_1, v_i_1) = (v_inc70, v_inc71)
                            continue loop14
                        } else {
                            v_i_0 = v_i_1
                            break loop14
                        }
                    }
                    continue loop2
                } else {
                    break loop2
                }
            }
            v_inc75 = v_s_0 &+ 1
            v_s_0 = v_inc75
            continue loop1
        } else {
            break loop1
        }
    }
    return 0
}

func watch__01inverse(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_ch: Int32, _ v_decodepart: Int32) -> Int32 {
    var v_add47: Int32 = 0
    var v_call21: Int32 = 0
    var v_cond: Int32 = 0
    var v_div: Int32 = 0
    var v_div6: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc35: Int32 = 0
    var v_inc69: Int32 = 0
    var v_inc72: Int32 = 0
    var v_inc73: Int32 = 0
    var v_inc76: Int32 = 0
    var v_inc79: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_k_0: Int32 = 0
    var v_l_0: Int32 = 0
    var v_s_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_sub: Int32 = 0
    var v_value12: Int32 = 0
    var v_value154: Int32 = 0
    var v_value24: Int32 = 0
    var v_value39: Int32 = 0
    var v_value6: Int32 = 0
    var v_value8: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_info1: Int32 = (v_vl)
            v_value6 = load(v_info1, Int32.self)
            let v_grouping: Int32 = (v_value6) &+ (8)
            v_value8 = load(v_grouping, Int32.self)
            let v_phrasebook: Int32 = (v_vl) &+ (16)
            let v_value10: Int32 = load(v_phrasebook, Int32.self)
            let v_dim: Int32 = (v_value10)
            v_value12 = load(v_dim, Int32.self)
            let v_pcmend: Int32 = (v_vb) &+ (36)
            let v_value14: Int32 = load(v_pcmend, Int32.self)
            v_shr = v_value14 >> 1
            let v_end2: Int32 = (v_value6) &+ (4)
            let v_value17: Int32 = load(v_end2, Int32.self)
            let v_cmp: Bool = v_value17 < v_shr
            if v_cmp {
                block = 1
                continue
            }
            v_cond = v_shr
            block = 2
            continue
        case 1: // cond.true
            let v_end3: Int32 = (v_value6) &+ (4)
            v_value24 = load(v_end3, Int32.self)
            v_cond = v_value24
            block = 2
            continue
        case 2: // cond.end
            let v_begin: Int32 = (v_value6)
            let v_value28: Int32 = load(v_begin, Int32.self)
            v_sub = v_cond &- v_value28
            let v_cmp4: Bool = v_sub > 0
            if v_cmp4 {
                block = 3
                continue
            }
            block = 24
            continue
        case 3: // if.then
            v_div = v_sub / v_value8
            let v_add: Int32 = v_div &+ v_value12
            let v_sub5: Int32 = v_add &- 1
            v_div6 = v_sub5 / v_value12
            let v_mul: Int32 = v_ch &* 4
            v_value39 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            v_j_0 = 0
            block = 4
            continue
        case 4: // for.cond
            let v_cmp7: Bool = v_j_0 < v_ch
            if v_cmp7 {
                block = 5
                continue
            }
            v_s_0 = 0
            block = 6
            continue
        case 5: // for.body
            let v_mul8: Int32 = v_div6 &* 4
            let v_call: Int32 = watch__vorbis_block_alloc(v_vb, v_mul8)
            let v_arrayidx: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx, Int32(v_call))
            v_inc = v_j_0 &+ 1
            v_j_0 = v_inc
            block = 4
            continue
        case 6: // for.cond9
            let v_stages: Int32 = (v_vl) &+ (8)
            let v_value58: Int32 = load(v_stages, Int32.self)
            let v_cmp10: Bool = v_s_0 < v_value58
            if v_cmp10 {
                (v_l_0, v_i_0) = (0, 0)
                block = 7
                continue
            }
            block = 24
            continue
        case 7: // for.cond12
            let v_cmp13: Bool = v_i_0 < v_div
            if v_cmp13 {
                block = 8
                continue
            }
            block = 23
            continue
        case 8: // for.body14
            let v_cmp15: Bool = v_s_0 == 0
            if v_cmp15 {
                v_j_1 = 0
                block = 9
                continue
            }
            block = 14
            continue
        case 9: // for.cond17
            let v_cmp18: Bool = v_j_1 < v_ch
            if v_cmp18 {
                block = 10
                continue
            }
            block = 14
            continue
        case 10: // for.body19
            let v_phrasebook20: Int32 = (v_vl) &+ (16)
            let v_value81: Int32 = load(v_phrasebook20, Int32.self)
            let v_opb: Int32 = (v_vb) &+ (4)
            v_call21 = watch_vorbis_book_decode(v_value81, v_opb)
            let v_cmp22: Bool = v_call21 == -1
            if v_cmp22 {
                block = 24
                continue
            }
            block = 11
            continue
        case 11: // lor.lhs.false
            let v_partvals23: Int32 = (v_value6) &+ (16)
            let v_value89: Int32 = load(v_partvals23, Int32.self)
            let v_cmp24: Bool = v_call21 >= v_value89
            if v_cmp24 {
                block = 24
                continue
            }
            block = 12
            continue
        case 12: // if.end
            let v_decodemap: Int32 = (v_vl) &+ (28)
            let v_value94: Int32 = load(v_decodemap, Int32.self)
            let v_arrayidx26: Int32 = (v_value94) &+ (Int32(truncatingIfNeeded: v_call21) &* 4)
            let v_value96: Int32 = load(v_arrayidx26, Int32.self)
            let v_arrayidx27: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value98: Int32 = load(v_arrayidx27, Int32.self)
            let v_arrayidx28: Int32 = (v_value98) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            store(v_arrayidx28, Int32(v_value96))
            let v_arrayidx29: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value102: Int32 = load(v_arrayidx29, Int32.self)
            let v_arrayidx30: Int32 = (v_value102) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            let v_value104: Int32 = load(v_arrayidx30, Int32.self)
            let v_cmp31: Bool = v_value104 == 0
            if v_cmp31 {
                block = 24
                continue
            }
            block = 13
            continue
        case 13: // for.inc34
            v_inc35 = v_j_1 &+ 1
            v_j_1 = v_inc35
            block = 9
            continue
        case 14: // if.end37
            (v_k_0, v_i_1) = (0, v_i_0)
            block = 15
            continue
        case 15: // for.cond38
            let v_cmp39: Bool = v_k_0 < v_value12
            let v_cmp40: Bool = v_i_1 < v_div
            let v_spec_select: Bool = v_cmp39 ? v_cmp40 : false
            if v_spec_select {
                v_j_2 = 0
                block = 16
                continue
            }
            block = 22
            continue
        case 16: // for.cond42
            let v_cmp43: Bool = v_j_2 < v_ch
            if v_cmp43 {
                block = 17
                continue
            }
            block = 21
            continue
        case 17: // for.body44
            let v_begin45: Int32 = (v_value6)
            let v_value126: Int32 = load(v_begin45, Int32.self)
            let v_mul46: Int32 = v_i_1 &* v_value8
            v_add47 = v_value126 &+ v_mul46
            let v_secondstages: Int32 = (v_value6) &+ (24)
            let v_arrayidx48: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value131: Int32 = load(v_arrayidx48, Int32.self)
            let v_arrayidx49: Int32 = (v_value131) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            let v_value133: Int32 = load(v_arrayidx49, Int32.self)
            let v_arrayidx50: Int32 = (v_value133) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value135: Int32 = load(v_arrayidx50, Int32.self)
            let v_arrayidx51: Int32 = (v_secondstages) &+ (Int32(truncatingIfNeeded: v_value135) &* 4)
            let v_value137: Int32 = load(v_arrayidx51, Int32.self)
            let v_shl: Int32 = 1 << v_s_0
            let v_and: Int32 = v_value137 & v_shl
            let v_tobool: Bool = v_and != 0
            if v_tobool {
                block = 18
                continue
            }
            block = 20
            continue
        case 18: // if.then52
            let v_partbooks: Int32 = (v_vl) &+ (20)
            let v_value144: Int32 = load(v_partbooks, Int32.self)
            let v_arrayidx53: Int32 = (v_value39) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value146: Int32 = load(v_arrayidx53, Int32.self)
            let v_arrayidx54: Int32 = (v_value146) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            let v_value148: Int32 = load(v_arrayidx54, Int32.self)
            let v_arrayidx55: Int32 = (v_value148) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value150: Int32 = load(v_arrayidx55, Int32.self)
            let v_arrayidx56: Int32 = (v_value144) &+ (Int32(truncatingIfNeeded: v_value150) &* 4)
            let v_value152: Int32 = load(v_arrayidx56, Int32.self)
            let v_arrayidx57: Int32 = (v_value152) &+ (Int32(truncatingIfNeeded: v_s_0) &* 4)
            v_value154 = load(v_arrayidx57, Int32.self)
            let v_tobool58: Bool = v_value154 != 0
            if v_tobool58 {
                block = 19
                continue
            }
            block = 20
            continue
        case 19: // if.then59
            let v_arrayidx60: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value159: Int32 = load(v_arrayidx60, Int32.self)
            let v_add_ptr: Int32 = (v_value159) &+ (Int32(truncatingIfNeeded: v_add47) &* 4)
            let v_opb61: Int32 = (v_vb) &+ (4)
            let v_call62: Int32 = unsafeBitCast(Int(truncatingIfNeeded: v_decodepart), to: (@convention(c) (Int32, Int32, Int32, Int32) -> Int32).self)(v_value154, v_add_ptr, v_opb61, v_value8)
            let v_cmp63: Bool = v_call62 == -1
            if v_cmp63 {
                block = 24
                continue
            }
            block = 20
            continue
        case 20: // for.inc68
            v_inc69 = v_j_2 &+ 1
            v_j_2 = v_inc69
            block = 16
            continue
        case 21: // for.inc71
            v_inc72 = v_k_0 &+ 1
            v_inc73 = v_i_1 &+ 1
            (v_k_0, v_i_1) = (v_inc72, v_inc73)
            block = 15
            continue
        case 22: // for.inc75
            v_inc76 = v_l_0 &+ 1
            (v_l_0, v_i_0) = (v_inc76, v_i_1)
            block = 7
            continue
        case 23: // for.inc78
            v_inc79 = v_s_0 &+ 1
            v_s_0 = v_inc79
            block = 6
            continue
        case 24: // eopbreak
            return 0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__2class(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_ch: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_angmax_0: Int32 = 0
    var v_angmax_1: Int32 = 0
    var v_angmax_2: Int32 = 0
    var v_call: Int32 = 0
    var v_div: Int32 = 0
    var v_div6: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc25: Int32 = 0
    var v_inc39: Int32 = 0
    var v_inc44: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_k_0: Int32 = 0
    var v_l_0: Int32 = 0
    var v_l_1: Int32 = 0
    var v_magmax_0: Int32 = 0
    var v_magmax_1: Int32 = 0
    var v_value5: Int32 = 0
    var v_value68: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    var v_value91: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_info1: Int32 = (v_vl)
            v_value5 = load(v_info1, Int32.self)
            let v_grouping: Int32 = (v_value5) &+ (8)
            v_value7 = load(v_grouping, Int32.self)
            let v_partitions: Int32 = (v_value5) &+ (12)
            v_value9 = load(v_partitions, Int32.self)
            let v_end: Int32 = (v_value5) &+ (4)
            let v_value11: Int32 = load(v_end, Int32.self)
            let v_begin: Int32 = (v_value5)
            let v_value13: Int32 = load(v_begin, Int32.self)
            let v_sub: Int32 = v_value11 &- v_value13
            v_div = v_sub / v_value7
            v_call = watch__vorbis_block_alloc(v_vb, 4)
            let v_mul: Int32 = v_div &* 4
            let v_call2: Int32 = watch__vorbis_block_alloc(v_vb, v_mul)
            let v_arrayidx: Int32 = (v_call)
            store(v_arrayidx, Int32(v_call2))
            let v_arrayidx3: Int32 = (v_call)
            let v_value23: Int32 = load(v_arrayidx3, Int32.self)
            let v_mul4: Int32 = v_div &* 4
            watch_llvm_memset_p0_i32(v_value23, 0, v_mul4, false)
            let v_begin5: Int32 = (v_value5)
            let v_value28: Int32 = load(v_begin5, Int32.self)
            v_div6 = v_value28 / v_ch
            (v_l_0, v_i_0) = (v_div6, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_cmp: Bool = v_i_0 < v_div
            if v_cmp {
                (v_l_1, v_j_0, v_magmax_0, v_angmax_0) = (v_l_0, 0, 0, 0)
                block = 2
                continue
            }
            block = 16
            continue
        case 2: // for.cond7
            let v_cmp8: Bool = v_j_0 < v_value7
            if v_cmp8 {
                block = 3
                continue
            }
            v_j_1 = 0
            block = 11
            continue
        case 3: // for.body9
            let v_arrayidx10: Int32 = (v_in)
            let v_value55: Int32 = load(v_arrayidx10, Int32.self)
            let v_arrayidx11: Int32 = (v_value55) &+ (Int32(truncatingIfNeeded: v_l_1) &* 4)
            let v_value57: Int32 = load(v_arrayidx11, Int32.self)
            let v_value58: Int32 = watch_llvm_abs_i32(v_value57, true)
            let v_cmp12: Bool = v_value58 > v_magmax_0
            if v_cmp12 {
                block = 4
                continue
            }
            v_magmax_1 = v_magmax_0
            block = 5
            continue
        case 4: // if.then
            let v_arrayidx13: Int32 = (v_in)
            let v_value65: Int32 = load(v_arrayidx13, Int32.self)
            let v_arrayidx14: Int32 = (v_value65) &+ (Int32(truncatingIfNeeded: v_l_1) &* 4)
            let v_value67: Int32 = load(v_arrayidx14, Int32.self)
            v_value68 = watch_llvm_abs_i32(v_value67, true)
            v_magmax_1 = v_value68
            block = 5
            continue
        case 5: // if.end
            (v_k_0, v_angmax_1) = (1, v_angmax_0)
            block = 6
            continue
        case 6: // for.cond15
            let v_cmp16: Bool = v_k_0 < v_ch
            if v_cmp16 {
                block = 7
                continue
            }
            block = 10
            continue
        case 7: // for.body17
            let v_arrayidx18: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value80: Int32 = load(v_arrayidx18, Int32.self)
            let v_arrayidx19: Int32 = (v_value80) &+ (Int32(truncatingIfNeeded: v_l_1) &* 4)
            let v_value82: Int32 = load(v_arrayidx19, Int32.self)
            let v_value83: Int32 = watch_llvm_abs_i32(v_value82, true)
            let v_cmp20: Bool = v_value83 > v_angmax_1
            if v_cmp20 {
                block = 8
                continue
            }
            v_angmax_2 = v_angmax_1
            block = 9
            continue
        case 8: // if.then21
            let v_arrayidx22: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value88: Int32 = load(v_arrayidx22, Int32.self)
            let v_arrayidx23: Int32 = (v_value88) &+ (Int32(truncatingIfNeeded: v_l_1) &* 4)
            let v_value90: Int32 = load(v_arrayidx23, Int32.self)
            v_value91 = watch_llvm_abs_i32(v_value90, true)
            v_angmax_2 = v_value91
            block = 9
            continue
        case 9: // for.inc
            v_inc = v_k_0 &+ 1
            (v_k_0, v_angmax_1) = (v_inc, v_angmax_2)
            block = 6
            continue
        case 10: // for.end
            v_inc25 = v_l_1 &+ 1
            v_add = v_j_0 &+ v_ch
            (v_l_1, v_j_0, v_magmax_0, v_angmax_0) = (v_inc25, v_add, v_magmax_1, v_angmax_1)
            block = 2
            continue
        case 11: // for.cond28
            let v_sub29: Int32 = v_value9 &- 1
            let v_cmp30: Bool = v_j_1 < v_sub29
            if v_cmp30 {
                block = 12
                continue
            }
            block = 15
            continue
        case 12: // for.body31
            let v_classmetric1: Int32 = (v_value5) &+ (2328)
            let v_arrayidx32: Int32 = (v_classmetric1) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value104: Int32 = load(v_arrayidx32, Int32.self)
            let v_cmp33: Bool = v_magmax_0 <= v_value104
            if v_cmp33 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // land.lhs.true
            let v_classmetric2: Int32 = (v_value5) &+ (2584)
            let v_arrayidx34: Int32 = (v_classmetric2) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value110: Int32 = load(v_arrayidx34, Int32.self)
            let v_cmp35: Bool = v_angmax_0 <= v_value110
            if v_cmp35 {
                block = 15
                continue
            }
            block = 14
            continue
        case 14: // for.inc38
            v_inc39 = v_j_1 &+ 1
            v_j_1 = v_inc39
            block = 11
            continue
        case 15: // for.end40
            let v_arrayidx41: Int32 = (v_call)
            let v_value115: Int32 = load(v_arrayidx41, Int32.self)
            let v_arrayidx42: Int32 = (v_value115) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx42, Int32(v_j_1))
            v_inc44 = v_i_0 &+ 1
            (v_l_0, v_i_0) = (v_l_1, v_inc44)
            block = 1
            continue
        case 16: // for.end45
            let v_frames: Int32 = (v_vl) &+ (40)
            let v_value120: Int32 = load(v_frames, Int32.self)
            let v_inc46: Int32 = v_value120 &+ 1
            store(v_frames, Int32(v_inc46))
            return v_call
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch__encodepart(_ v_opb: Int32, _ v_vec: Int32, _ v_n: Int32, _ v_book: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_bits_0: Int32 = 0
    var v_div: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_value5: Int32 = 0
    let v_dim1: Int32 = (v_book)
    v_value5 = load(v_dim1, Int32.self)
    v_div = v_n / v_value5
    (v_bits_0, v_i_0) = (0, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_div
        if v_cmp {
            let v_mul: Int32 = v_i_0 &* v_value5
            let v_add_ptr: Int32 = (v_vec) &+ (Int32(truncatingIfNeeded: v_mul) &* 4)
            let v_call: Int32 = watch_local_book_besterror(v_book, v_add_ptr)
            let v_call3: Int32 = watch_vorbis_book_encode(v_book, v_call, v_opb)
            v_add = v_bits_0 &+ v_call3
            v_inc = v_i_0 &+ 1
            (v_bits_0, v_i_0) = (v_add, v_inc)
            continue loop1
        } else {
            break loop1
        }
    }
    return v_bits_0
}

func watch_icount(_ v_v: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_ret_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_v_addr_0: Int32 = 0
    (v_v_addr_0, v_ret_0) = (v_v, 0)
    loop1: while true {
        let v_tobool: Bool = v_v_addr_0 != 0
        if v_tobool {
            let v_and: Int32 = v_v_addr_0 & 1
            v_add = v_ret_0 &+ v_and
            v_shr = Int32(bitPattern: UInt32(bitPattern: v_v_addr_0) >> 1)
            (v_v_addr_0, v_ret_0) = (v_shr, v_add)
            continue loop1
        } else {
            break loop1
        }
    }
    return v_ret_0
}

func watch_local_book_besterror(_ v_book: Int32, _ v_a: Int32) -> Int32 {
    var v_a_addr_0: Int32 = 0
    var v_add21: Int32 = 0
    var v_add55: Int32 = 0
    var v_add73: Int32 = 0
    var v_add92: Int32 = 0
    var v_best_0: Int32 = 0
    var v_best_2: Int32 = 0
    var v_cond: Int32 = 0
    var v_cond42: Int32 = 0
    var v_dec: Int32 = 0
    var v_dec29: Int32 = 0
    var v_div: Int32 = 0
    var v_e: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc107: Int32 = 0
    var v_inc121: Int32 = 0
    var v_inc134: Int32 = 0
    var v_inc60: Int32 = 0
    var v_inc94: Int32 = 0
    var v_incdec_ptr: Int32 = 0
    var v_index_0: Int32 = 0
    var v_index_1: Int32 = 0
    var v_index_2: Int32 = 0
    var v_index_3: Int32 = 0
    var v_index_5: Int32 = 0
    var v_index_6: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_o_0: Int32 = 0
    var v_o_1: Int32 = 0
    var v_p: Int32 = 0
    var v_shl40: Int32 = 0
    var v_shl9: Int32 = 0
    var v_shr: Int32 = 0
    var v_sub31: Int32 = 0
    var v_sub37: Int32 = 0
    var v_sub7: Int32 = 0
    var v_this_0: Int32 = 0
    var v_value109: Int32 = 0
    var v_value11: Int32 = 0
    var v_value5: Int32 = 0
    var v_value7: Int32 = 0
    var v_value9: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_p = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
    v_e = Int32(truncatingIfNeeded: stack.allocate(32 * Int(1)))
    let v_dim1: Int32 = (v_book)
    v_value5 = load(v_dim1, Int32.self)
    let v_minval2: Int32 = (v_book) &+ (48)
    v_value7 = load(v_minval2, Int32.self)
    let v_delta: Int32 = (v_book) &+ (52)
    v_value9 = load(v_delta, Int32.self)
    let v_quantvals: Int32 = (v_book) &+ (44)
    v_value11 = load(v_quantvals, Int32.self)
    v_shr = v_value11 >> 1
    watch_llvm_memset_p0_i32(v_p, 0, 32, false)
    let v_cmp: Bool = v_value9 != 1
    if v_cmp {
        (v_index_0, v_o_0, v_i_0) = (0, v_value5, 0)
        loop1: while true {
            let v_cmp3: Bool = v_i_0 < v_value5
            if v_cmp3 {
                v_dec = v_o_0 &+ -1
                let v_arrayidx: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_dec) &* 4)
                let v_value32: Int32 = load(v_arrayidx, Int32.self)
                let v_sub: Int32 = v_value32 &- v_value7
                let v_shr4: Int32 = v_value9 >> 1
                let v_add: Int32 = v_sub &+ v_shr4
                v_div = v_add / v_value9
                let v_cmp5: Bool = v_div < v_shr
                if v_cmp5 {
                    let v_sub6: Int32 = v_shr &- v_div
                    let v_shl: Int32 = v_sub6 << 1
                    v_sub7 = v_shl &- 1
                    v_cond = v_sub7
                } else {
                    let v_sub8: Int32 = v_div &- v_shr
                    v_shl9 = v_sub8 << 1
                    v_cond = v_shl9
                }
                let v_mul: Int32 = v_index_0 &* v_value11
                let v_cmp10: Bool = v_cond < 0
                let v_cmp13: Bool = v_cond >= v_value11
                let v_sub15: Int32 = v_value11 &- 1
                let v_cond18: Int32 = v_cmp13 ? v_sub15 : v_cond
                let v_cond20: Int32 = v_cmp10 ? 0 : v_cond18
                v_add21 = v_mul &+ v_cond20
                let v_mul22: Int32 = v_div &* v_value9
                let v_add23: Int32 = v_mul22 &+ v_value7
                let v_arrayidx24: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_dec) &* 4)
                store(v_arrayidx24, Int32(v_add23))
                v_inc = v_i_0 &+ 1
                (v_index_0, v_o_0, v_i_0) = (v_add21, v_dec, v_inc)
                continue loop1
            } else {
                v_index_2 = v_index_0
                break loop1
            }
        }
    } else {
        (v_index_1, v_o_1, v_i_1) = (0, v_value5, 0)
        loop6: while true {
            let v_cmp26: Bool = v_i_1 < v_value5
            if v_cmp26 {
                v_dec29 = v_o_1 &+ -1
                let v_arrayidx30: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_dec29) &* 4)
                let v_value71: Int32 = load(v_arrayidx30, Int32.self)
                v_sub31 = v_value71 &- v_value7
                let v_cmp33: Bool = v_sub31 < v_shr
                if v_cmp33 {
                    let v_sub35: Int32 = v_shr &- v_sub31
                    let v_shl36: Int32 = v_sub35 << 1
                    v_sub37 = v_shl36 &- 1
                    v_cond42 = v_sub37
                } else {
                    let v_sub39: Int32 = v_sub31 &- v_shr
                    v_shl40 = v_sub39 << 1
                    v_cond42 = v_shl40
                }
                let v_mul43: Int32 = v_index_1 &* v_value11
                let v_cmp44: Bool = v_cond42 < 0
                let v_cmp47: Bool = v_cond42 >= v_value11
                let v_sub49: Int32 = v_value11 &- 1
                let v_cond52: Int32 = v_cmp47 ? v_sub49 : v_cond42
                let v_cond54: Int32 = v_cmp44 ? 0 : v_cond52
                v_add55 = v_mul43 &+ v_cond54
                let v_mul56: Int32 = v_sub31 &* v_value9
                let v_add57: Int32 = v_mul56 &+ v_value7
                let v_arrayidx58: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_dec29) &* 4)
                store(v_arrayidx58, Int32(v_add57))
                v_inc60 = v_i_1 &+ 1
                (v_index_1, v_o_1, v_i_1) = (v_add55, v_dec29, v_inc60)
                continue loop6
            } else {
                v_index_2 = v_index_1
                break loop6
            }
        }
    }
    let v_c: Int32 = (v_book) &+ (12)
    let v_value98: Int32 = load(v_c, Int32.self)
    let v_lengthlist: Int32 = (v_value98) &+ (8)
    let v_value100: Int32 = load(v_lengthlist, Int32.self)
    let v_arrayidx62: Int32 = (v_value100) &+ (Int32(truncatingIfNeeded: v_index_2) &* 1)
    let v_value102: Int8 = load(v_arrayidx62, Int8.self)
    let v_conv: Int32 = Int32(truncatingIfNeeded: v_value102)
    let v_cmp63: Bool = v_conv <= 0
    if v_cmp63 {
        let v_c67: Int32 = (v_book) &+ (12)
        v_value109 = load(v_c67, Int32.self)
        watch_llvm_memset_p0_i32(v_e, 0, 32, false)
        let v_minval68: Int32 = (v_book) &+ (48)
        let v_value112: Int32 = load(v_minval68, Int32.self)
        let v_delta69: Int32 = (v_book) &+ (52)
        let v_value114: Int32 = load(v_delta69, Int32.self)
        let v_quantvals70: Int32 = (v_book) &+ (44)
        let v_value116: Int32 = load(v_quantvals70, Int32.self)
        let v_sub71: Int32 = v_value116 &- 1
        let v_mul72: Int32 = v_value114 &* v_sub71
        v_add73 = v_value112 &+ v_mul72
        (v_index_3, v_best_0, v_i_2) = (v_index_2, -1, 0)
        loop13: while true {
            let v_entries: Int32 = (v_book) &+ (4)
            let v_value130: Int32 = load(v_entries, Int32.self)
            let v_cmp75: Bool = v_i_2 < v_value130
            if v_cmp75 {
                let v_lengthlist78: Int32 = (v_value109) &+ (8)
                let v_value135: Int32 = load(v_lengthlist78, Int32.self)
                let v_arrayidx79: Int32 = (v_value135) &+ (Int32(truncatingIfNeeded: v_i_2) &* 1)
                let v_value137: Int8 = load(v_arrayidx79, Int8.self)
                let v_conv80: Int32 = Int32(truncatingIfNeeded: v_value137)
                let v_cmp81: Bool = v_conv80 > 0
                if v_cmp81 {
                    (v_j_0, v_this_0) = (0, 0)
                    loop15: while true {
                        let v_cmp85: Bool = v_j_0 < v_value5
                        if v_cmp85 {
                            let v_arrayidx88: Int32 = (v_e) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                            let v_value152: Int32 = load(v_arrayidx88, Int32.self)
                            let v_arrayidx89: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                            let v_value154: Int32 = load(v_arrayidx89, Int32.self)
                            let v_sub90: Int32 = v_value152 &- v_value154
                            let v_mul91: Int32 = v_sub90 &* v_sub90
                            v_add92 = v_this_0 &+ v_mul91
                            v_inc94 = v_j_0 &+ 1
                            (v_j_0, v_this_0) = (v_inc94, v_add92)
                            continue loop15
                        } else {
                            break loop15
                        }
                    }
                    let v_cmp96: Bool = v_best_0 == -1
                    let v_cmp98: Bool = v_this_0 < v_best_0
                    let v_or_cond: Bool = v_cmp96 ? true : v_cmp98
                    if v_or_cond {
                        let v_arraydecay: Int32 = (v_p)
                        let v_arraydecay101: Int32 = (v_e)
                        watch_llvm_memcpy_p0_p0_i32(v_arraydecay, v_arraydecay101, 32, false)
                        (v_index_5, v_best_2) = (v_i_2, v_this_0)
                    } else {
                        (v_index_5, v_best_2) = (v_index_3, v_best_0)
                    }
                } else {
                    (v_index_5, v_best_2) = (v_index_3, v_best_0)
                }
                v_j_1 = 0
                loop20: while true {
                    let v_arrayidx104: Int32 = (v_e) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                    let v_value174: Int32 = load(v_arrayidx104, Int32.self)
                    let v_cmp105: Bool = v_value174 >= v_add73
                    if v_cmp105 {
                        v_inc107 = v_j_1 &+ 1
                        let v_arrayidx108: Int32 = (v_e) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                        store(v_arrayidx108, Int32(0))
                        v_j_1 = v_inc107
                        continue loop20
                    } else {
                        break loop20
                    }
                }
                let v_arrayidx109: Int32 = (v_e) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                let v_value182: Int32 = load(v_arrayidx109, Int32.self)
                let v_cmp110: Bool = v_value182 >= 0
                if v_cmp110 {
                    let v_delta113: Int32 = (v_book) &+ (52)
                    let v_value187: Int32 = load(v_delta113, Int32.self)
                    let v_arrayidx114: Int32 = (v_e) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                    let v_value189: Int32 = load(v_arrayidx114, Int32.self)
                    let v_add115: Int32 = v_value189 &+ v_value187
                    store(v_arrayidx114, Int32(v_add115))
                } else {
                }
                let v_arrayidx117: Int32 = (v_e) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                let v_value194: Int32 = load(v_arrayidx117, Int32.self)
                let v_sub118: Int32 = 0 &- v_value194
                let v_arrayidx119: Int32 = (v_e) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                store(v_arrayidx119, Int32(v_sub118))
                v_inc121 = v_i_2 &+ 1
                (v_index_3, v_best_0, v_i_2) = (v_index_5, v_best_2, v_inc121)
                continue loop13
            } else {
                v_index_6 = v_index_3
                break loop13
            }
        }
    } else {
        v_index_6 = v_index_2
    }
    let v_cmp124: Bool = v_index_6 > -1
    if v_cmp124 {
        (v_i_3, v_a_addr_0) = (0, v_a)
        loop26: while true {
            let v_cmp128: Bool = v_i_3 < v_value5
            if v_cmp128 {
                let v_arrayidx131: Int32 = (v_p) &+ (Int32(truncatingIfNeeded: v_i_3) &* 4)
                let v_value212: Int32 = load(v_arrayidx131, Int32.self)
                v_incdec_ptr = (v_a_addr_0) &+ (4)
                let v_value213: Int32 = load(v_a_addr_0, Int32.self)
                let v_sub132: Int32 = v_value213 &- v_value212
                store(v_a_addr_0, Int32(v_sub132))
                v_inc134 = v_i_3 &+ 1
                (v_i_3, v_a_addr_0) = (v_inc134, v_incdec_ptr)
                continue loop26
            } else {
                break loop26
            }
        }
    } else {
    }
    return v_index_6
}

func watch_res0_free_info(_ v_i: Int32) -> Void {
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        watch_llvm_memset_p0_i32(v_i, 0, 2840, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch_res0_free_look(_ v_i: Int32) -> Void {
    var v_inc: Int32 = 0
    var v_inc11: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    let v_tobool: Bool = v_i != 0
    if v_tobool {
        v_j_0 = 0
        loop1: while true {
            let v_parts: Int32 = (v_i) &+ (4)
            let v_value10: Int32 = load(v_parts, Int32.self)
            let v_cmp: Bool = v_j_0 < v_value10
            if v_cmp {
                let v_partbooks: Int32 = (v_i) &+ (20)
                let v_value16: Int32 = load(v_partbooks, Int32.self)
                let v_arrayidx: Int32 = (v_value16) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                let v_value18: Int32 = load(v_arrayidx, Int32.self)
                let v_tobool1: Bool = v_value18 != 0
                if v_tobool1 {
                    let v_partbooks3: Int32 = (v_i) &+ (20)
                    let v_value23: Int32 = load(v_partbooks3, Int32.self)
                    let v_arrayidx4: Int32 = (v_value23) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value25: Int32 = load(v_arrayidx4, Int32.self)
                    watch_free(v_value25)
                } else {
                }
                v_inc = v_j_0 &+ 1
                v_j_0 = v_inc
                continue loop1
            } else {
                break loop1
            }
        }
        let v_partbooks5: Int32 = (v_i) &+ (20)
        let v_value31: Int32 = load(v_partbooks5, Int32.self)
        watch_free(v_value31)
        v_j_1 = 0
        loop6: while true {
            let v_partvals: Int32 = (v_i) &+ (24)
            let v_value39: Int32 = load(v_partvals, Int32.self)
            let v_cmp7: Bool = v_j_1 < v_value39
            if v_cmp7 {
                let v_decodemap: Int32 = (v_i) &+ (28)
                let v_value44: Int32 = load(v_decodemap, Int32.self)
                let v_arrayidx9: Int32 = (v_value44) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
                let v_value46: Int32 = load(v_arrayidx9, Int32.self)
                watch_free(v_value46)
                v_inc11 = v_j_1 &+ 1
                v_j_1 = v_inc11
                continue loop6
            } else {
                break loop6
            }
        }
        let v_decodemap13: Int32 = (v_i) &+ (28)
        let v_value50: Int32 = load(v_decodemap13, Int32.self)
        watch_free(v_value50)
        watch_llvm_memset_p0_i32(v_i, 0, 44, false)
        watch_free(v_i)
    } else {
    }
    return
}

func watch_res0_inverse(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_nonzero: Int32, _ v_ch: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc3: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_used_0: Int32 = 0
    var v_used_1: Int32 = 0
    (v_i_0, v_used_0) = (0, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_ch
        if v_cmp {
            let v_arrayidx: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value18: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool: Bool = v_value18 != 0
            if v_tobool {
                let v_arrayidx1: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value23: Int32 = load(v_arrayidx1, Int32.self)
                v_inc = v_used_0 &+ 1
                let v_arrayidx2: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_used_0) &* 4)
                store(v_arrayidx2, Int32(v_value23))
                v_used_1 = v_inc
            } else {
                v_used_1 = v_used_0
            }
            v_inc3 = v_i_0 &+ 1
            (v_i_0, v_used_0) = (v_inc3, v_used_1)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_tobool4: Bool = v_used_0 != 0
    if v_tobool4 {
        v_call = watch__01inverse(v_vb, v_vl, v_in, v_used_0, Int32(truncatingIfNeeded: unsafeBitCast(watch_vorbis_book_decodevs_add as @convention(c) (Int32, Int32, Int32, Int32) -> Int32, to: Int.self)))
        v_retval_0 = v_call
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_res0_look(_ v_vd: Int32, _ v_vr: Int32) -> Int32 {
    var v_acc_0: Int32 = 0
    var v_acc_1: Int32 = 0
    var v_acc_2: Int32 = 0
    var v_acc_3: Int32 = 0
    var v_call: Int32 = 0
    var v_call9: Int32 = 0
    var v_div: Int32 = 0
    var v_div62: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc29: Int32 = 0
    var v_inc32: Int32 = 0
    var v_inc40: Int32 = 0
    var v_inc67: Int32 = 0
    var v_inc70: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_k_0: Int32 = 0
    var v_k_1: Int32 = 0
    var v_maxstage_0: Int32 = 0
    var v_maxstage_2: Int32 = 0
    var v_mult_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_sub: Int32 = 0
    var v_val_0: Int32 = 0
    var v_value28: Int32 = 0
    var v_value7: Int32 = 0
    v_call = watch_calloc(1, 44)
    let v_vi: Int32 = (v_vd) &+ (4)
    let v_value5: Int32 = load(v_vi, Int32.self)
    let v_codec_setup: Int32 = (v_value5) &+ (28)
    v_value7 = load(v_codec_setup, Int32.self)
    let v_info1: Int32 = (v_call)
    store(v_info1, Int32(v_vr))
    let v_partitions: Int32 = (v_vr) &+ (12)
    let v_value11: Int32 = load(v_partitions, Int32.self)
    let v_parts: Int32 = (v_call) &+ (4)
    store(v_parts, Int32(v_value11))
    let v_fullbooks: Int32 = (v_value7) &+ (2848)
    let v_value15: Int32 = load(v_fullbooks, Int32.self)
    let v_fullbooks2: Int32 = (v_call) &+ (12)
    store(v_fullbooks2, Int32(v_value15))
    let v_fullbooks3: Int32 = (v_value7) &+ (2848)
    let v_value19: Int32 = load(v_fullbooks3, Int32.self)
    let v_groupbook: Int32 = (v_vr) &+ (20)
    let v_value21: Int32 = load(v_groupbook, Int32.self)
    let v_add_ptr: Int32 = (v_value19) &+ (Int32(truncatingIfNeeded: v_value21) &* 56)
    let v_phrasebook: Int32 = (v_call) &+ (16)
    store(v_phrasebook, Int32(v_add_ptr))
    let v_phrasebook4: Int32 = (v_call) &+ (16)
    let v_value26: Int32 = load(v_phrasebook4, Int32.self)
    let v_dim5: Int32 = (v_value26)
    v_value28 = load(v_dim5, Int32.self)
    let v_parts6: Int32 = (v_call) &+ (4)
    let v_value30: Int32 = load(v_parts6, Int32.self)
    let v_call7: Int32 = watch_calloc(v_value30, 4)
    let v_partbooks: Int32 = (v_call) &+ (20)
    store(v_partbooks, Int32(v_call7))
    (v_acc_0, v_maxstage_0, v_j_0) = (0, 0, 0)
    loop1: while true {
        let v_parts8: Int32 = (v_call) &+ (4)
        let v_value45: Int32 = load(v_parts8, Int32.self)
        let v_cmp: Bool = v_j_0 < v_value45
        if v_cmp {
            let v_secondstages: Int32 = (v_vr) &+ (24)
            let v_arrayidx: Int32 = (v_secondstages) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value52: Int32 = load(v_arrayidx, Int32.self)
            v_call9 = watch_ov_ilog(v_value52)
            let v_tobool: Bool = v_call9 != 0
            if v_tobool {
                let v_cmp10: Bool = v_call9 > v_maxstage_0
                v_spec_select = v_cmp10 ? v_call9 : v_maxstage_0
                let v_call12: Int32 = watch_calloc(v_call9, 4)
                let v_partbooks13: Int32 = (v_call) &+ (20)
                let v_value62: Int32 = load(v_partbooks13, Int32.self)
                let v_arrayidx14: Int32 = (v_value62) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                store(v_arrayidx14, Int32(v_call12))
                (v_acc_1, v_k_0) = (v_acc_0, 0)
                loop4: while true {
                    let v_cmp16: Bool = v_k_0 < v_call9
                    if v_cmp16 {
                        let v_secondstages18: Int32 = (v_vr) &+ (24)
                        let v_arrayidx19: Int32 = (v_secondstages18) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                        let v_value77: Int32 = load(v_arrayidx19, Int32.self)
                        let v_shl: Int32 = 1 << v_k_0
                        let v_and: Int32 = v_value77 & v_shl
                        let v_tobool20: Bool = v_and != 0
                        if v_tobool20 {
                            let v_fullbooks22: Int32 = (v_value7) &+ (2848)
                            let v_value84: Int32 = load(v_fullbooks22, Int32.self)
                            let v_booklist: Int32 = (v_vr) &+ (280)
                            v_inc = v_acc_1 &+ 1
                            let v_arrayidx23: Int32 = (v_booklist) &+ (Int32(truncatingIfNeeded: v_acc_1) &* 4)
                            let v_value88: Int32 = load(v_arrayidx23, Int32.self)
                            let v_add_ptr24: Int32 = (v_value84) &+ (Int32(truncatingIfNeeded: v_value88) &* 56)
                            let v_partbooks25: Int32 = (v_call) &+ (20)
                            let v_value91: Int32 = load(v_partbooks25, Int32.self)
                            let v_arrayidx26: Int32 = (v_value91) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                            let v_value93: Int32 = load(v_arrayidx26, Int32.self)
                            let v_arrayidx27: Int32 = (v_value93) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                            store(v_arrayidx27, Int32(v_add_ptr24))
                            v_acc_2 = v_inc
                        } else {
                            v_acc_2 = v_acc_1
                        }
                        v_inc29 = v_k_0 &+ 1
                        (v_acc_1, v_k_0) = (v_acc_2, v_inc29)
                        continue loop4
                    } else {
                        (v_acc_3, v_maxstage_2) = (v_acc_1, v_spec_select)
                        break loop4
                    }
                }
            } else {
                (v_acc_3, v_maxstage_2) = (v_acc_0, v_maxstage_0)
            }
            v_inc32 = v_j_0 &+ 1
            (v_acc_0, v_maxstage_0, v_j_0) = (v_acc_3, v_maxstage_2, v_inc32)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_partvals: Int32 = (v_call) &+ (24)
    store(v_partvals, Int32(1))
    v_j_1 = 0
    loop10: while true {
        let v_cmp35: Bool = v_j_1 < v_value28
        if v_cmp35 {
            let v_parts37: Int32 = (v_call) &+ (4)
            let v_value110: Int32 = load(v_parts37, Int32.self)
            let v_partvals38: Int32 = (v_call) &+ (24)
            let v_value112: Int32 = load(v_partvals38, Int32.self)
            let v_mul: Int32 = v_value112 &* v_value110
            store(v_partvals38, Int32(v_mul))
            v_inc40 = v_j_1 &+ 1
            v_j_1 = v_inc40
            continue loop10
        } else {
            break loop10
        }
    }
    let v_stages42: Int32 = (v_call) &+ (8)
    store(v_stages42, Int32(v_maxstage_0))
    let v_partvals43: Int32 = (v_call) &+ (24)
    let v_value119: Int32 = load(v_partvals43, Int32.self)
    let v_mul44: Int32 = v_value119 &* 4
    let v_call45: Int32 = watch_malloc(v_mul44)
    let v_decodemap: Int32 = (v_call) &+ (28)
    store(v_decodemap, Int32(v_call45))
    v_j_2 = 0
    loop13: while true {
        let v_partvals47: Int32 = (v_call) &+ (24)
        let v_value131: Int32 = load(v_partvals47, Int32.self)
        let v_cmp48: Bool = v_j_2 < v_value131
        if v_cmp48 {
            let v_partvals50: Int32 = (v_call) &+ (24)
            let v_value137: Int32 = load(v_partvals50, Int32.self)
            let v_parts51: Int32 = (v_call) &+ (4)
            let v_value139: Int32 = load(v_parts51, Int32.self)
            v_div = v_value137 / v_value139
            let v_mul52: Int32 = v_value28 &* 4
            let v_call53: Int32 = watch_malloc(v_mul52)
            let v_decodemap54: Int32 = (v_call) &+ (28)
            let v_value144: Int32 = load(v_decodemap54, Int32.self)
            let v_arrayidx55: Int32 = (v_value144) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            store(v_arrayidx55, Int32(v_call53))
            (v_k_1, v_val_0, v_mult_0) = (0, v_j_2, v_div)
            loop15: while true {
                let v_cmp57: Bool = v_k_1 < v_value28
                if v_cmp57 {
                    let v_div59: Int32 = v_val_0 / v_mult_0
                    let v_mul60: Int32 = v_div59 &* v_mult_0
                    v_sub = v_val_0 &- v_mul60
                    let v_parts61: Int32 = (v_call) &+ (4)
                    let v_value161: Int32 = load(v_parts61, Int32.self)
                    v_div62 = v_mult_0 / v_value161
                    let v_decodemap63: Int32 = (v_call) &+ (28)
                    let v_value163: Int32 = load(v_decodemap63, Int32.self)
                    let v_arrayidx64: Int32 = (v_value163) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
                    let v_value165: Int32 = load(v_arrayidx64, Int32.self)
                    let v_arrayidx65: Int32 = (v_value165) &+ (Int32(truncatingIfNeeded: v_k_1) &* 4)
                    store(v_arrayidx65, Int32(v_div59))
                    v_inc67 = v_k_1 &+ 1
                    (v_k_1, v_val_0, v_mult_0) = (v_inc67, v_sub, v_div62)
                    continue loop15
                } else {
                    break loop15
                }
            }
            v_inc70 = v_j_2 &+ 1
            v_j_2 = v_inc70
            continue loop13
        } else {
            break loop13
        }
    }
    return v_call
}

func watch_res0_pack(_ v_vr: Int32, _ v_opb: Int32) -> Void {
    var v_acc_0: Int32 = 0
    var v_add: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc18: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    let v_begin: Int32 = (v_vr)
    let v_value3: Int32 = load(v_begin, Int32.self)
    watch_oggpack_write(v_opb, v_value3, 24)
    let v_end: Int32 = (v_vr) &+ (4)
    let v_value7: Int32 = load(v_end, Int32.self)
    watch_oggpack_write(v_opb, v_value7, 24)
    let v_grouping: Int32 = (v_vr) &+ (8)
    let v_value10: Int32 = load(v_grouping, Int32.self)
    let v_sub: Int32 = v_value10 &- 1
    watch_oggpack_write(v_opb, v_sub, 24)
    let v_partitions: Int32 = (v_vr) &+ (12)
    let v_value14: Int32 = load(v_partitions, Int32.self)
    let v_sub1: Int32 = v_value14 &- 1
    watch_oggpack_write(v_opb, v_sub1, 6)
    let v_groupbook: Int32 = (v_vr) &+ (20)
    let v_value18: Int32 = load(v_groupbook, Int32.self)
    watch_oggpack_write(v_opb, v_value18, 8)
    (v_j_0, v_acc_0) = (0, 0)
    loop1: while true {
        let v_partitions2: Int32 = (v_vr) &+ (12)
        let v_value29: Int32 = load(v_partitions2, Int32.self)
        let v_cmp: Bool = v_j_0 < v_value29
        if v_cmp {
            let v_secondstages: Int32 = (v_vr) &+ (24)
            let v_arrayidx: Int32 = (v_secondstages) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value36: Int32 = load(v_arrayidx, Int32.self)
            let v_call: Int32 = watch_ov_ilog(v_value36)
            let v_cmp3: Bool = v_call > 3
            if v_cmp3 {
                let v_secondstages4: Int32 = (v_vr) &+ (24)
                let v_arrayidx5: Int32 = (v_secondstages4) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                let v_value45: Int32 = load(v_arrayidx5, Int32.self)
                watch_oggpack_write(v_opb, v_value45, 3)
                watch_oggpack_write(v_opb, 1, 1)
                let v_secondstages6: Int32 = (v_vr) &+ (24)
                let v_arrayidx7: Int32 = (v_secondstages6) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                let v_value50: Int32 = load(v_arrayidx7, Int32.self)
                let v_shr: Int32 = v_value50 >> 3
                watch_oggpack_write(v_opb, v_shr, 5)
            } else {
                let v_secondstages8: Int32 = (v_vr) &+ (24)
                let v_arrayidx9: Int32 = (v_secondstages8) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                let v_value56: Int32 = load(v_arrayidx9, Int32.self)
                watch_oggpack_write(v_opb, v_value56, 4)
            }
            let v_secondstages10: Int32 = (v_vr) &+ (24)
            let v_arrayidx11: Int32 = (v_secondstages10) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value61: Int32 = load(v_arrayidx11, Int32.self)
            let v_call12: Int32 = watch_icount(v_value61)
            v_add = v_acc_0 &+ v_call12
            v_inc = v_j_0 &+ 1
            (v_j_0, v_acc_0) = (v_inc, v_add)
            continue loop1
        } else {
            v_j_1 = 0
            break loop1
        }
    }
    loop6: while true {
        let v_cmp14: Bool = v_j_1 < v_acc_0
        if v_cmp14 {
            let v_booklist: Int32 = (v_vr) &+ (280)
            let v_arrayidx16: Int32 = (v_booklist) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            let v_value73: Int32 = load(v_arrayidx16, Int32.self)
            watch_oggpack_write(v_opb, v_value73, 8)
            v_inc18 = v_j_1 &+ 1
            v_j_1 = v_inc18
            continue loop6
        } else {
            break loop6
        }
    }
    return
}

func watch_res0_unpack(_ v_vi: Int32, _ v_opb: Int32) -> Int32 {
    var v_acc_0: Int32 = 0
    var v_add22: Int32 = 0
    var v_call: Int32 = 0
    var v_call10: Int32 = 0
    var v_call11: Int32 = 0
    var v_call16: Int32 = 0
    var v_call26: Int32 = 0
    var v_cascade_0: Int32 = 0
    var v_dec: Int32 = 0
    var v_dim_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc32: Int32 = 0
    var v_inc54: Int32 = 0
    var v_j_0: Int32 = 0
    var v_j_1: Int32 = 0
    var v_j_2: Int32 = 0
    var v_mul: Int32 = 0
    var v_or: Int32 = 0
    var v_partvals_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value117: Int32 = 0
    var v_value124: Int32 = 0
    var v_value5: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_call = watch_calloc(1, 2840)
            let v_codec_setup: Int32 = (v_vi) &+ (28)
            v_value5 = load(v_codec_setup, Int32.self)
            let v_call1: Int32 = watch_oggpack_read(v_opb, 24)
            let v_begin: Int32 = (v_call)
            store(v_begin, Int32(v_call1))
            let v_call2: Int32 = watch_oggpack_read(v_opb, 24)
            let v_end: Int32 = (v_call) &+ (4)
            store(v_end, Int32(v_call2))
            let v_call3: Int32 = watch_oggpack_read(v_opb, 24)
            let v_add: Int32 = v_call3 &+ 1
            let v_grouping: Int32 = (v_call) &+ (8)
            store(v_grouping, Int32(v_add))
            let v_call4: Int32 = watch_oggpack_read(v_opb, 6)
            let v_add5: Int32 = v_call4 &+ 1
            let v_partitions: Int32 = (v_call) &+ (12)
            store(v_partitions, Int32(v_add5))
            let v_call6: Int32 = watch_oggpack_read(v_opb, 8)
            let v_groupbook: Int32 = (v_call) &+ (20)
            store(v_groupbook, Int32(v_call6))
            let v_groupbook7: Int32 = (v_call) &+ (20)
            let v_value25: Int32 = load(v_groupbook7, Int32.self)
            let v_cmp: Bool = v_value25 < 0
            if v_cmp {
                block = 20
                continue
            }
            (v_acc_0, v_j_0) = (0, 0)
            block = 1
            continue
        case 1: // for.cond
            let v_partitions8: Int32 = (v_call) &+ (12)
            let v_value37: Int32 = load(v_partitions8, Int32.self)
            let v_cmp9: Bool = v_j_0 < v_value37
            if v_cmp9 {
                block = 2
                continue
            }
            v_j_1 = 0
            block = 7
            continue
        case 2: // for.body
            v_call10 = watch_oggpack_read(v_opb, 3)
            v_call11 = watch_oggpack_read(v_opb, 1)
            let v_cmp12: Bool = v_call11 < 0
            if v_cmp12 {
                block = 20
                continue
            }
            block = 3
            continue
        case 3: // if.end14
            let v_tobool: Bool = v_call11 != 0
            if v_tobool {
                block = 4
                continue
            }
            v_cascade_0 = v_call10
            block = 6
            continue
        case 4: // if.then15
            v_call16 = watch_oggpack_read(v_opb, 5)
            let v_cmp17: Bool = v_call16 < 0
            if v_cmp17 {
                block = 20
                continue
            }
            block = 5
            continue
        case 5: // if.end19
            let v_shl: Int32 = v_call16 << 3
            v_or = v_call10 | v_shl
            v_cascade_0 = v_or
            block = 6
            continue
        case 6: // if.end20
            let v_secondstages: Int32 = (v_call) &+ (24)
            let v_arrayidx: Int32 = (v_secondstages) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            store(v_arrayidx, Int32(v_cascade_0))
            let v_call21: Int32 = watch_icount(v_cascade_0)
            v_add22 = v_acc_0 &+ v_call21
            v_inc = v_j_0 &+ 1
            (v_acc_0, v_j_0) = (v_add22, v_inc)
            block = 1
            continue
        case 7: // for.cond23
            let v_cmp24: Bool = v_j_1 < v_acc_0
            if v_cmp24 {
                block = 8
                continue
            }
            block = 10
            continue
        case 8: // for.body25
            v_call26 = watch_oggpack_read(v_opb, 8)
            let v_cmp27: Bool = v_call26 < 0
            if v_cmp27 {
                block = 20
                continue
            }
            block = 9
            continue
        case 9: // if.end29
            let v_booklist: Int32 = (v_call) &+ (280)
            let v_arrayidx30: Int32 = (v_booklist) &+ (Int32(truncatingIfNeeded: v_j_1) &* 4)
            store(v_arrayidx30, Int32(v_call26))
            v_inc32 = v_j_1 &+ 1
            v_j_1 = v_inc32
            block = 7
            continue
        case 10: // for.end33
            let v_groupbook34: Int32 = (v_call) &+ (20)
            let v_value79: Int32 = load(v_groupbook34, Int32.self)
            let v_books: Int32 = (v_value5) &+ (24)
            let v_value81: Int32 = load(v_books, Int32.self)
            let v_cmp35: Bool = v_value79 >= v_value81
            if v_cmp35 {
                block = 20
                continue
            }
            v_j_2 = 0
            block = 11
            continue
        case 11: // for.cond38
            let v_cmp39: Bool = v_j_2 < v_acc_0
            if v_cmp39 {
                block = 12
                continue
            }
            block = 15
            continue
        case 12: // for.body40
            let v_booklist41: Int32 = (v_call) &+ (280)
            let v_arrayidx42: Int32 = (v_booklist41) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value94: Int32 = load(v_arrayidx42, Int32.self)
            let v_books43: Int32 = (v_value5) &+ (24)
            let v_value96: Int32 = load(v_books43, Int32.self)
            let v_cmp44: Bool = v_value94 >= v_value96
            if v_cmp44 {
                block = 20
                continue
            }
            block = 13
            continue
        case 13: // if.end46
            let v_book_param: Int32 = (v_value5) &+ (1824)
            let v_booklist47: Int32 = (v_call) &+ (280)
            let v_arrayidx48: Int32 = (v_booklist47) &+ (Int32(truncatingIfNeeded: v_j_2) &* 4)
            let v_value103: Int32 = load(v_arrayidx48, Int32.self)
            let v_arrayidx49: Int32 = (v_book_param) &+ (Int32(truncatingIfNeeded: v_value103) &* 4)
            let v_value105: Int32 = load(v_arrayidx49, Int32.self)
            let v_maptype: Int32 = (v_value105) &+ (12)
            let v_value107: Int32 = load(v_maptype, Int32.self)
            let v_cmp50: Bool = v_value107 == 0
            if v_cmp50 {
                block = 20
                continue
            }
            block = 14
            continue
        case 14: // for.inc53
            v_inc54 = v_j_2 &+ 1
            v_j_2 = v_inc54
            block = 11
            continue
        case 15: // for.end55
            let v_book_param56: Int32 = (v_value5) &+ (1824)
            let v_groupbook57: Int32 = (v_call) &+ (20)
            let v_value113: Int32 = load(v_groupbook57, Int32.self)
            let v_arrayidx58: Int32 = (v_book_param56) &+ (Int32(truncatingIfNeeded: v_value113) &* 4)
            let v_value115: Int32 = load(v_arrayidx58, Int32.self)
            let v_entries59: Int32 = (v_value115) &+ (4)
            v_value117 = load(v_entries59, Int32.self)
            let v_book_param60: Int32 = (v_value5) &+ (1824)
            let v_groupbook61: Int32 = (v_call) &+ (20)
            let v_value120: Int32 = load(v_groupbook61, Int32.self)
            let v_arrayidx62: Int32 = (v_book_param60) &+ (Int32(truncatingIfNeeded: v_value120) &* 4)
            let v_value122: Int32 = load(v_arrayidx62, Int32.self)
            let v_dim63: Int32 = (v_value122)
            v_value124 = load(v_dim63, Int32.self)
            let v_cmp64: Bool = v_value124 < 1
            if v_cmp64 {
                block = 20
                continue
            }
            (v_dim_0, v_partvals_0) = (v_value124, 1)
            block = 16
            continue
        case 16: // while.cond
            let v_cmp67: Bool = v_dim_0 > 0
            if v_cmp67 {
                block = 17
                continue
            }
            block = 19
            continue
        case 17: // while.body
            let v_partitions68: Int32 = (v_call) &+ (12)
            let v_value138: Int32 = load(v_partitions68, Int32.self)
            v_mul = v_partvals_0 &* v_value138
            let v_cmp69: Bool = v_mul > v_value117
            if v_cmp69 {
                block = 20
                continue
            }
            block = 18
            continue
        case 18: // if.end71
            v_dec = v_dim_0 &+ -1
            (v_dim_0, v_partvals_0) = (v_dec, v_mul)
            block = 16
            continue
        case 19: // while.end
            let v_partvals72: Int32 = (v_call) &+ (16)
            store(v_partvals72, Int32(v_partvals_0))
            v_retval_0 = v_call
            block = 21
            continue
        case 20: // errout
            watch_res0_free_info(v_call)
            v_retval_0 = 0
            block = 21
            continue
        case 21: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

func watch_res1_class(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_nonzero: Int32, _ v_ch: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc3: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_used_0: Int32 = 0
    var v_used_1: Int32 = 0
    (v_i_0, v_used_0) = (0, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_ch
        if v_cmp {
            let v_arrayidx: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value18: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool: Bool = v_value18 != 0
            if v_tobool {
                let v_arrayidx1: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value23: Int32 = load(v_arrayidx1, Int32.self)
                v_inc = v_used_0 &+ 1
                let v_arrayidx2: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_used_0) &* 4)
                store(v_arrayidx2, Int32(v_value23))
                v_used_1 = v_inc
            } else {
                v_used_1 = v_used_0
            }
            v_inc3 = v_i_0 &+ 1
            (v_i_0, v_used_0) = (v_inc3, v_used_1)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_tobool4: Bool = v_used_0 != 0
    if v_tobool4 {
        v_call = watch__01class(v_vb, v_vl, v_in, v_used_0)
        v_retval_0 = v_call
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_res1_forward(_ v_opb: Int32, _ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_nonzero: Int32, _ v_ch: Int32, _ v_partword: Int32, _ v_submap: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc3: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_used_0: Int32 = 0
    var v_used_1: Int32 = 0
    (v_i_0, v_used_0) = (0, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_ch
        if v_cmp {
            let v_arrayidx: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value21: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool: Bool = v_value21 != 0
            if v_tobool {
                let v_arrayidx1: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value26: Int32 = load(v_arrayidx1, Int32.self)
                v_inc = v_used_0 &+ 1
                let v_arrayidx2: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_used_0) &* 4)
                store(v_arrayidx2, Int32(v_value26))
                v_used_1 = v_inc
            } else {
                v_used_1 = v_used_0
            }
            v_inc3 = v_i_0 &+ 1
            (v_i_0, v_used_0) = (v_inc3, v_used_1)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_tobool4: Bool = v_used_0 != 0
    if v_tobool4 {
        v_call = watch__01forward(v_opb, v_vl, v_in, v_used_0, v_partword, Int32(truncatingIfNeeded: unsafeBitCast(watch__encodepart as @convention(c) (Int32, Int32, Int32, Int32) -> Int32, to: Int.self)))
        v_retval_0 = v_call
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_res1_inverse(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_nonzero: Int32, _ v_ch: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc3: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_used_0: Int32 = 0
    var v_used_1: Int32 = 0
    (v_i_0, v_used_0) = (0, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_ch
        if v_cmp {
            let v_arrayidx: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value18: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool: Bool = v_value18 != 0
            if v_tobool {
                let v_arrayidx1: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
                let v_value23: Int32 = load(v_arrayidx1, Int32.self)
                v_inc = v_used_0 &+ 1
                let v_arrayidx2: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_used_0) &* 4)
                store(v_arrayidx2, Int32(v_value23))
                v_used_1 = v_inc
            } else {
                v_used_1 = v_used_0
            }
            v_inc3 = v_i_0 &+ 1
            (v_i_0, v_used_0) = (v_inc3, v_used_1)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_tobool4: Bool = v_used_0 != 0
    if v_tobool4 {
        v_call = watch__01inverse(v_vb, v_vl, v_in, v_used_0, Int32(truncatingIfNeeded: unsafeBitCast(watch_vorbis_book_decodev_add as @convention(c) (Int32, Int32, Int32, Int32) -> Int32, to: Int.self)))
        v_retval_0 = v_call
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_res2_class(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_nonzero: Int32, _ v_ch: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc1: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_used_0: Int32 = 0
    (v_i_0, v_used_0) = (0, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_ch
        if v_cmp {
            let v_arrayidx: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value17: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool: Bool = v_value17 != 0
            let v_inc: Int32 = v_used_0 &+ 1
            v_spec_select = v_tobool ? v_inc : v_used_0
            v_inc1 = v_i_0 &+ 1
            (v_i_0, v_used_0) = (v_inc1, v_spec_select)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_tobool2: Bool = v_used_0 != 0
    if v_tobool2 {
        v_call = watch__2class(v_vb, v_vl, v_in, v_ch)
        v_retval_0 = v_call
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_res2_forward(_ v_opb: Int32, _ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_nonzero: Int32, _ v_ch: Int32, _ v_partword: Int32, _ v_submap: Int32) -> Int32 {
    var v_add: Int32 = 0
    var v_call14: Int32 = 0
    var v_div: Int32 = 0
    var v_i_0: Int32 = 0
    var v_inc10: Int32 = 0
    var v_inc8: Int32 = 0
    var v_j_0: Int32 = 0
    var v_k_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_used_0: Int32 = 0
    var v_value30: Int32 = 0
    var v_work: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    v_work = Int32(truncatingIfNeeded: stack.allocate(4 * Int(1)))
    let v_pcmend: Int32 = (v_vb) &+ (36)
    let v_value10: Int32 = load(v_pcmend, Int32.self)
    v_div = v_value10 / 2
    let v_mul: Int32 = v_ch &* v_div
    let v_mul1: Int32 = v_mul &* 4
    let v_call: Int32 = watch__vorbis_block_alloc(v_vb, v_mul1)
    store(v_work, Int32(v_call))
    (v_i_0, v_used_0) = (0, 0)
    loop1: while true {
        let v_cmp: Bool = v_i_0 < v_ch
        if v_cmp {
            let v_arrayidx: Int32 = (v_in) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            v_value30 = load(v_arrayidx, Int32.self)
            let v_arrayidx2: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value32: Int32 = load(v_arrayidx2, Int32.self)
            let v_tobool: Bool = v_value32 != 0
            let v_inc: Int32 = v_used_0 &+ 1
            v_spec_select = v_tobool ? v_inc : v_used_0
            (v_j_0, v_k_0) = (0, v_i_0)
            loop3: while true {
                let v_cmp4: Bool = v_j_0 < v_div
                if v_cmp4 {
                    let v_arrayidx6: Int32 = (v_value30) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                    let v_value45: Int32 = load(v_arrayidx6, Int32.self)
                    let v_value46: Int32 = load(v_work, Int32.self)
                    let v_arrayidx7: Int32 = (v_value46) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
                    store(v_arrayidx7, Int32(v_value45))
                    v_inc8 = v_j_0 &+ 1
                    v_add = v_k_0 &+ v_ch
                    (v_j_0, v_k_0) = (v_inc8, v_add)
                    continue loop3
                } else {
                    break loop3
                }
            }
            v_inc10 = v_i_0 &+ 1
            (v_i_0, v_used_0) = (v_inc10, v_spec_select)
            continue loop1
        } else {
            break loop1
        }
    }
    let v_tobool12: Bool = v_used_0 != 0
    if v_tobool12 {
        v_call14 = watch__01forward(v_opb, v_vl, v_work, 1, v_partword, Int32(truncatingIfNeeded: unsafeBitCast(watch__encodepart as @convention(c) (Int32, Int32, Int32, Int32) -> Int32, to: Int.self)))
        v_retval_0 = v_call14
    } else {
        v_retval_0 = 0
    }
    return v_retval_0
}

func watch_res2_inverse(_ v_vb: Int32, _ v_vl: Int32, _ v_in: Int32, _ v_nonzero: Int32, _ v_ch: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_call22: Int32 = 0
    var v_cond: Int32 = 0
    var v_div: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc61: Int32 = 0
    var v_inc62: Int32 = 0
    var v_inc65: Int32 = 0
    var v_inc68: Int32 = 0
    var v_k_0: Int32 = 0
    var v_l_0: Int32 = 0
    var v_s_0: Int32 = 0
    var v_shr: Int32 = 0
    var v_sub: Int32 = 0
    var v_value12: Int32 = 0
    var v_value134: Int32 = 0
    var v_value25: Int32 = 0
    var v_value6: Int32 = 0
    var v_value8: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_info1: Int32 = (v_vl)
            v_value6 = load(v_info1, Int32.self)
            let v_grouping: Int32 = (v_value6) &+ (8)
            v_value8 = load(v_grouping, Int32.self)
            let v_phrasebook: Int32 = (v_vl) &+ (16)
            let v_value10: Int32 = load(v_phrasebook, Int32.self)
            let v_dim: Int32 = (v_value10)
            v_value12 = load(v_dim, Int32.self)
            let v_pcmend: Int32 = (v_vb) &+ (36)
            let v_value14: Int32 = load(v_pcmend, Int32.self)
            let v_mul: Int32 = v_value14 &* v_ch
            v_shr = v_mul >> 1
            let v_end2: Int32 = (v_value6) &+ (4)
            let v_value18: Int32 = load(v_end2, Int32.self)
            let v_cmp: Bool = v_value18 < v_shr
            if v_cmp {
                block = 1
                continue
            }
            v_cond = v_shr
            block = 2
            continue
        case 1: // cond.true
            let v_end3: Int32 = (v_value6) &+ (4)
            v_value25 = load(v_end3, Int32.self)
            v_cond = v_value25
            block = 2
            continue
        case 2: // cond.end
            let v_begin: Int32 = (v_value6)
            let v_value29: Int32 = load(v_begin, Int32.self)
            v_sub = v_cond &- v_value29
            let v_cmp4: Bool = v_sub > 0
            if v_cmp4 {
                block = 3
                continue
            }
            block = 22
            continue
        case 3: // if.then
            v_div = v_sub / v_value8
            let v_add: Int32 = v_div &+ v_value12
            let v_sub5: Int32 = v_add &- 1
            let v_div6: Int32 = v_sub5 / v_value12
            let v_mul7: Int32 = v_div6 &* 4
            v_call = watch__vorbis_block_alloc(v_vb, v_mul7)
            v_i_0 = 0
            block = 4
            continue
        case 4: // for.cond
            let v_cmp8: Bool = v_i_0 < v_ch
            if v_cmp8 {
                block = 5
                continue
            }
            block = 7
            continue
        case 5: // for.body
            let v_arrayidx: Int32 = (v_nonzero) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value52: Int32 = load(v_arrayidx, Int32.self)
            let v_tobool: Bool = v_value52 != 0
            if v_tobool {
                block = 7
                continue
            }
            block = 6
            continue
        case 6: // for.inc
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 4
            continue
        case 7: // for.end
            let v_cmp10: Bool = v_i_0 == v_ch
            if v_cmp10 {
                block = 22
                continue
            }
            v_s_0 = 0
            block = 8
            continue
        case 8: // for.cond13
            let v_stages: Int32 = (v_vl) &+ (8)
            let v_value63: Int32 = load(v_stages, Int32.self)
            let v_cmp14: Bool = v_s_0 < v_value63
            if v_cmp14 {
                (v_l_0, v_i_1) = (0, 0)
                block = 9
                continue
            }
            block = 22
            continue
        case 9: // for.cond16
            let v_cmp17: Bool = v_i_1 < v_div
            if v_cmp17 {
                block = 10
                continue
            }
            block = 21
            continue
        case 10: // for.body18
            let v_cmp19: Bool = v_s_0 == 0
            if v_cmp19 {
                block = 11
                continue
            }
            block = 14
            continue
        case 11: // if.then20
            let v_phrasebook21: Int32 = (v_vl) &+ (16)
            let v_value80: Int32 = load(v_phrasebook21, Int32.self)
            let v_opb: Int32 = (v_vb) &+ (4)
            v_call22 = watch_vorbis_book_decode(v_value80, v_opb)
            let v_cmp23: Bool = v_call22 == -1
            if v_cmp23 {
                block = 22
                continue
            }
            block = 12
            continue
        case 12: // lor.lhs.false
            let v_partvals24: Int32 = (v_value6) &+ (16)
            let v_value88: Int32 = load(v_partvals24, Int32.self)
            let v_cmp25: Bool = v_call22 >= v_value88
            if v_cmp25 {
                block = 22
                continue
            }
            block = 13
            continue
        case 13: // if.end27
            let v_decodemap: Int32 = (v_vl) &+ (28)
            let v_value93: Int32 = load(v_decodemap, Int32.self)
            let v_arrayidx28: Int32 = (v_value93) &+ (Int32(truncatingIfNeeded: v_call22) &* 4)
            let v_value95: Int32 = load(v_arrayidx28, Int32.self)
            let v_arrayidx29: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            store(v_arrayidx29, Int32(v_value95))
            let v_arrayidx30: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            let v_value99: Int32 = load(v_arrayidx30, Int32.self)
            let v_cmp31: Bool = v_value99 == 0
            if v_cmp31 {
                block = 22
                continue
            }
            block = 14
            continue
        case 14: // if.end34
            (v_k_0, v_i_2) = (0, v_i_1)
            block = 15
            continue
        case 15: // for.cond35
            let v_cmp36: Bool = v_k_0 < v_value12
            let v_cmp37: Bool = v_i_2 < v_div
            let v_spec_select: Bool = v_cmp36 ? v_cmp37 : false
            if v_spec_select {
                block = 16
                continue
            }
            block = 20
            continue
        case 16: // for.body38
            let v_secondstages: Int32 = (v_value6) &+ (24)
            let v_arrayidx39: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            let v_value115: Int32 = load(v_arrayidx39, Int32.self)
            let v_arrayidx40: Int32 = (v_value115) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value117: Int32 = load(v_arrayidx40, Int32.self)
            let v_arrayidx41: Int32 = (v_secondstages) &+ (Int32(truncatingIfNeeded: v_value117) &* 4)
            let v_value119: Int32 = load(v_arrayidx41, Int32.self)
            let v_shl: Int32 = 1 << v_s_0
            let v_and: Int32 = v_value119 & v_shl
            let v_tobool42: Bool = v_and != 0
            if v_tobool42 {
                block = 17
                continue
            }
            block = 19
            continue
        case 17: // if.then43
            let v_partbooks: Int32 = (v_vl) &+ (20)
            let v_value126: Int32 = load(v_partbooks, Int32.self)
            let v_arrayidx44: Int32 = (v_call) &+ (Int32(truncatingIfNeeded: v_l_0) &* 4)
            let v_value128: Int32 = load(v_arrayidx44, Int32.self)
            let v_arrayidx45: Int32 = (v_value128) &+ (Int32(truncatingIfNeeded: v_k_0) &* 4)
            let v_value130: Int32 = load(v_arrayidx45, Int32.self)
            let v_arrayidx46: Int32 = (v_value126) &+ (Int32(truncatingIfNeeded: v_value130) &* 4)
            let v_value132: Int32 = load(v_arrayidx46, Int32.self)
            let v_arrayidx47: Int32 = (v_value132) &+ (Int32(truncatingIfNeeded: v_s_0) &* 4)
            v_value134 = load(v_arrayidx47, Int32.self)
            let v_tobool48: Bool = v_value134 != 0
            if v_tobool48 {
                block = 18
                continue
            }
            block = 19
            continue
        case 18: // if.then49
            let v_mul50: Int32 = v_i_2 &* v_value8
            let v_begin51: Int32 = (v_value6)
            let v_value140: Int32 = load(v_begin51, Int32.self)
            let v_add52: Int32 = v_mul50 &+ v_value140
            let v_opb53: Int32 = (v_vb) &+ (4)
            let v_call54: Int32 = watch_vorbis_book_decodevv_add(v_value134, v_in, v_add52, v_ch, v_opb53, v_value8)
            let v_cmp55: Bool = v_call54 == -1
            if v_cmp55 {
                block = 22
                continue
            }
            block = 19
            continue
        case 19: // for.inc60
            v_inc61 = v_k_0 &+ 1
            v_inc62 = v_i_2 &+ 1
            (v_k_0, v_i_2) = (v_inc61, v_inc62)
            block = 15
            continue
        case 20: // for.inc64
            v_inc65 = v_l_0 &+ 1
            (v_l_0, v_i_1) = (v_inc65, v_i_2)
            block = 9
            continue
        case 21: // for.inc67
            v_inc68 = v_s_0 &+ 1
            v_s_0 = v_inc68
            block = 8
            continue
        case 22: // return
            return 0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

#endif
