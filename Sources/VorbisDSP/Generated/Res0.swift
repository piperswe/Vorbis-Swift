// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/res0.c
extension Kernel {
    func port__01class(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_ch: Int32) throws -> Int64 {
        var v_add49: Int32 = 0
        var v_call: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv24: Int32 = 0
        var v_conv5: Float = 0
        var v_conv55: Int32 = 0
        var v_div: Int32 = 0
        var v_ent_0: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc51: Int64 = 0
        var v_inc75: Int64 = 0
        var v_inc80: Int64 = 0
        var v_inc83: Int64 = 0
        var v_j_0: Int64 = 0
        var v_k_0: Int64 = 0
        var v_k_1: Int64 = 0
        var v_max_0: Int32 = 0
        var v_max_1: Int32 = 0
        var v_value100: Int32 = 0
        var v_value5: Int64 = 0
        var v_value7: Int32 = 0
        var v_value9: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_info1: Int64 = try displaced(v_vl, 0)
                v_value5 = try load(v_info1, Int64.self)
                let v_grouping: Int64 = try displaced(v_value5, 16)
                v_value7 = try load(v_grouping, Int32.self)
                let v_partitions: Int64 = try displaced(v_value5, 20)
                v_value9 = try load(v_partitions, Int32.self)
                let v_end: Int64 = try displaced(v_value5, 8)
                let v_value11: Int64 = try load(v_end, Int64.self)
                let v_begin: Int64 = try displaced(v_value5, 0)
                let v_value13: Int64 = try load(v_begin, Int64.self)
                let v_sub: Int64 = v_value11 &- v_value13
                v_conv = Int32(truncatingIfNeeded: v_sub)
                v_div = try signedDivision(v_conv, v_value7, remainder: false)
                let v_conv2: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul: Int64 = v_conv2 &* 8
                v_call = try port__vorbis_block_alloc(v_vb, v_mul)
                let v_conv3: Double = Double(v_value7)
                let v_div4: Double = Double(bitPattern: 4636737291354636288) / v_conv3
                v_conv5 = Float(v_div4)
                v_i_0 = 0
                block = 1
                continue
            case 1: // for.cond
                let v_conv6: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp: Bool = v_i_0 < v_conv6
                if v_cmp {
                    block = 2
                    continue
                }
                v_i_1 = 0
                block = 3
                continue
            case 2: // for.body
                let v_div8: Int32 = try signedDivision(v_conv, v_value7, remainder: false)
                let v_conv9: Int64 = Int64(truncatingIfNeeded: v_div8)
                let v_mul10: Int64 = v_conv9 &* 8
                let v_call11: Int64 = try port__vorbis_block_alloc(v_vb, v_mul10)
                let v_arrayidx: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_i_0), 8)))
                try store(v_arrayidx, Int64(v_call11))
                let v_arrayidx12: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_i_0), 8)))
                let v_value41: Int64 = try load(v_arrayidx12, Int64.self)
                let v_div13: Int32 = try signedDivision(v_conv, v_value7, remainder: false)
                let v_conv14: Int64 = Int64(truncatingIfNeeded: v_div13)
                let v_mul15: Int64 = v_conv14 &* 8
                try port_llvm_memset_p0_i64(v_value41, 0, v_mul15, false)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 3: // for.cond16
                let v_conv17: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_cmp18: Bool = v_i_1 < v_conv17
                if v_cmp18 {
                    block = 4
                    continue
                }
                block = 18
                continue
            case 4: // for.body20
                let v_conv21: Int64 = Int64(truncatingIfNeeded: v_value7)
                let v_mul22: Int64 = v_i_1 &* v_conv21
                let v_begin23: Int64 = try displaced(v_value5, 0)
                let v_value59: Int64 = try load(v_begin23, Int64.self)
                let v_add: Int64 = v_mul22 &+ v_value59
                v_conv24 = Int32(truncatingIfNeeded: v_add)
                v_j_0 = 0
                block = 5
                continue
            case 5: // for.cond25
                let v_conv26: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp27: Bool = v_j_0 < v_conv26
                if v_cmp27 {
                    (v_k_0, v_max_0, v_ent_0) = (0, 0, 0)
                    block = 6
                    continue
                }
                block = 17
                continue
            case 6: // for.cond30
                let v_conv31: Int64 = Int64(truncatingIfNeeded: v_value7)
                let v_cmp32: Bool = v_k_0 < v_conv31
                if v_cmp32 {
                    block = 7
                    continue
                }
                block = 10
                continue
            case 7: // for.body34
                let v_arrayidx35: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_j_0), 8)))
                let v_value84: Int64 = try load(v_arrayidx35, Int64.self)
                let v_conv36: Int64 = Int64(truncatingIfNeeded: v_conv24)
                let v_add37: Int64 = v_conv36 &+ v_k_0
                let v_arrayidx38: Int64 = try displaced(v_value84, addOffset(0, scaled(Int64(v_add37), 4)))
                let v_value88: Int32 = try load(v_arrayidx38, Int32.self)
                let v_value89: Int32 = try port_llvm_abs_i32(v_value88, true)
                let v_cmp39: Bool = v_value89 > v_max_0
                if v_cmp39 {
                    block = 8
                    continue
                }
                v_max_1 = v_max_0
                block = 9
                continue
            case 8: // if.then
                let v_arrayidx41: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_j_0), 8)))
                let v_value95: Int64 = try load(v_arrayidx41, Int64.self)
                let v_conv42: Int64 = Int64(truncatingIfNeeded: v_conv24)
                let v_add43: Int64 = v_conv42 &+ v_k_0
                let v_arrayidx44: Int64 = try displaced(v_value95, addOffset(0, scaled(Int64(v_add43), 4)))
                let v_value99: Int32 = try load(v_arrayidx44, Int32.self)
                v_value100 = try port_llvm_abs_i32(v_value99, true)
                v_max_1 = v_value100
                block = 9
                continue
            case 9: // if.end
                let v_arrayidx45: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_j_0), 8)))
                let v_value103: Int64 = try load(v_arrayidx45, Int64.self)
                let v_conv46: Int64 = Int64(truncatingIfNeeded: v_conv24)
                let v_add47: Int64 = v_conv46 &+ v_k_0
                let v_arrayidx48: Int64 = try displaced(v_value103, addOffset(0, scaled(Int64(v_add47), 4)))
                let v_value107: Int32 = try load(v_arrayidx48, Int32.self)
                let v_value108: Int32 = try port_llvm_abs_i32(v_value107, true)
                v_add49 = v_ent_0 &+ v_value108
                v_inc51 = v_k_0 &+ 1
                (v_k_0, v_max_0, v_ent_0) = (v_inc51, v_max_1, v_add49)
                block = 6
                continue
            case 10: // for.end52
                let v_conv53: Float = Float(v_ent_0)
                let v_mul54: Float = v_conv53 * v_conv5
                v_conv55 = truncateInteger(v_mul54, Int32.self)
                v_k_1 = 0
                block = 11
                continue
            case 11: // for.cond56
                let v_sub57: Int32 = v_value9 &- 1
                let v_conv58: Int64 = Int64(truncatingIfNeeded: v_sub57)
                let v_cmp59: Bool = v_k_1 < v_conv58
                if v_cmp59 {
                    block = 12
                    continue
                }
                block = 16
                continue
            case 12: // for.body61
                let v_classmetric1: Int64 = try displaced(v_value5, 2336)
                let v_arrayidx62: Int64 = try displaced(v_classmetric1, addOffset(0, scaled(Int64(v_k_1), 4)))
                let v_value125: Int32 = try load(v_arrayidx62, Int32.self)
                let v_cmp63: Bool = v_max_0 <= v_value125
                if v_cmp63 {
                    block = 13
                    continue
                }
                block = 15
                continue
            case 13: // land.lhs.true
                let v_classmetric2: Int64 = try displaced(v_value5, 2592)
                let v_arrayidx65: Int64 = try displaced(v_classmetric2, addOffset(0, scaled(Int64(v_k_1), 4)))
                let v_value131: Int32 = try load(v_arrayidx65, Int32.self)
                let v_cmp66: Bool = v_value131 < 0
                if v_cmp66 {
                    block = 16
                    continue
                }
                block = 14
                continue
            case 14: // lor.lhs.false
                let v_classmetric268: Int64 = try displaced(v_value5, 2592)
                let v_arrayidx69: Int64 = try displaced(v_classmetric268, addOffset(0, scaled(Int64(v_k_1), 4)))
                let v_value137: Int32 = try load(v_arrayidx69, Int32.self)
                let v_cmp70: Bool = v_conv55 < v_value137
                if v_cmp70 {
                    block = 16
                    continue
                }
                block = 15
                continue
            case 15: // for.inc74
                v_inc75 = v_k_1 &+ 1
                v_k_1 = v_inc75
                block = 11
                continue
            case 16: // for.end76
                let v_arrayidx77: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_j_0), 8)))
                let v_value142: Int64 = try load(v_arrayidx77, Int64.self)
                let v_arrayidx78: Int64 = try displaced(v_value142, addOffset(0, scaled(Int64(v_i_1), 8)))
                try store(v_arrayidx78, Int64(v_k_1))
                v_inc80 = v_j_0 &+ 1
                v_j_0 = v_inc80
                block = 5
                continue
            case 17: // for.inc82
                v_inc83 = v_i_1 &+ 1
                v_i_1 = v_inc83
                block = 3
                continue
            case 18: // for.end84
                let v_frames: Int64 = try displaced(v_vl, 72)
                let v_value148: Int64 = try load(v_frames, Int64.self)
                let v_inc85: Int64 = v_value148 &+ 1
                try store(v_frames, Int64(v_inc85))
                return v_call
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__01forward(_ v_opb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_ch: Int32, _ v_partword: Int64, _ v_encode: Int64) throws -> Int32 {
        var v_add32: Int64 = 0
        var v_add57: Int64 = 0
        var v_conv: Int32 = 0
        var v_div: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc102: Int64 = 0
        var v_inc43: Int64 = 0
        var v_inc94: Int64 = 0
        var v_inc97: Int64 = 0
        var v_inc98: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_k_0: Int64 = 0
        var v_k_1: Int64 = 0
        var v_mul: Int64 = 0
        var v_resbits: Int64 = 0
        var v_resvals: Int64 = 0
        var v_s_0: Int64 = 0
        var v_val_0: Int64 = 0
        var v_val_1: Int64 = 0
        var v_value11: Int32 = 0
        var v_value13: Int32 = 0
        var v_value174: Int64 = 0
        var v_value65: Int64 = 0
        var v_value9: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_resbits = try allocate(scaled(Int64(1), 1024))
        stack.append(v_resbits)
        v_resvals = try allocate(scaled(Int64(1), 1024))
        stack.append(v_resvals)
        let v_info1: Int64 = try displaced(v_vl, 0)
        v_value9 = try load(v_info1, Int64.self)
        let v_grouping: Int64 = try displaced(v_value9, 16)
        v_value11 = try load(v_grouping, Int32.self)
        let v_partitions: Int64 = try displaced(v_value9, 20)
        v_value13 = try load(v_partitions, Int32.self)
        let v_phrasebook: Int64 = try displaced(v_vl, 24)
        let v_value15: Int64 = try load(v_phrasebook, Int64.self)
        let v_dim: Int64 = try displaced(v_value15, 0)
        let v_value17: Int64 = try load(v_dim, Int64.self)
        v_conv = Int32(truncatingIfNeeded: v_value17)
        let v_end: Int64 = try displaced(v_value9, 8)
        let v_value20: Int64 = try load(v_end, Int64.self)
        let v_begin: Int64 = try displaced(v_value9, 0)
        let v_value22: Int64 = try load(v_begin, Int64.self)
        let v_sub: Int64 = v_value20 &- v_value22
        let v_conv2: Int32 = Int32(truncatingIfNeeded: v_sub)
        v_div = try signedDivision(v_conv2, v_value11, remainder: false)
        let v_arraydecay: Int64 = try displaced(v_resbits, 0)
        try port_llvm_memset_p0_i64(v_arraydecay, 0, 1024, false)
        let v_arraydecay3: Int64 = try displaced(v_resvals, 0)
        try port_llvm_memset_p0_i64(v_arraydecay3, 0, 1024, false)
        v_s_0 = 0
        loop1: while true {
            let v_stages: Int64 = try displaced(v_vl, 12)
            let v_value38: Int32 = try load(v_stages, Int32.self)
            let v_conv4: Int64 = Int64(truncatingIfNeeded: v_value38)
            let v_cmp: Bool = v_s_0 < v_conv4
            if v_cmp {
                v_i_0 = 0
                loop2: while true {
                    let v_conv7: Int64 = Int64(truncatingIfNeeded: v_div)
                    let v_cmp8: Bool = v_i_0 < v_conv7
                    if v_cmp8 {
                        let v_cmp11: Bool = v_s_0 == 0
                        if v_cmp11 {
                            v_j_0 = 0
                            loop4: while true {
                                let v_conv14: Int64 = Int64(truncatingIfNeeded: v_ch)
                                let v_cmp15: Bool = v_j_0 < v_conv14
                                if v_cmp15 {
                                    let v_arrayidx: Int64 = try displaced(v_partword, addOffset(0, scaled(Int64(v_j_0), 8)))
                                    let v_value63: Int64 = try load(v_arrayidx, Int64.self)
                                    let v_arrayidx18: Int64 = try displaced(v_value63, addOffset(0, scaled(Int64(v_i_0), 8)))
                                    v_value65 = try load(v_arrayidx18, Int64.self)
                                    (v_val_0, v_k_0) = (v_value65, 1)
                                    loop6: while true {
                                        let v_conv20: Int64 = Int64(truncatingIfNeeded: v_conv)
                                        let v_cmp21: Bool = v_k_0 < v_conv20
                                        if v_cmp21 {
                                            let v_conv24: Int64 = Int64(truncatingIfNeeded: v_value13)
                                            v_mul = v_val_0 &* v_conv24
                                            let v_add: Int64 = v_i_0 &+ v_k_0
                                            let v_conv25: Int64 = Int64(truncatingIfNeeded: v_div)
                                            let v_cmp26: Bool = v_add < v_conv25
                                            if v_cmp26 {
                                                let v_arrayidx29: Int64 = try displaced(v_partword, addOffset(0, scaled(Int64(v_j_0), 8)))
                                                let v_value86: Int64 = try load(v_arrayidx29, Int64.self)
                                                let v_add30: Int64 = v_i_0 &+ v_k_0
                                                let v_arrayidx31: Int64 = try displaced(v_value86, addOffset(0, scaled(Int64(v_add30), 8)))
                                                let v_value89: Int64 = try load(v_arrayidx31, Int64.self)
                                                v_add32 = v_mul &+ v_value89
                                                v_val_1 = v_add32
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
                                    let v_phrasebook33: Int64 = try displaced(v_vl, 24)
                                    let v_value94: Int64 = try load(v_phrasebook33, Int64.self)
                                    let v_entries: Int64 = try displaced(v_value94, 8)
                                    let v_value96: Int64 = try load(v_entries, Int64.self)
                                    let v_cmp34: Bool = v_val_0 < v_value96
                                    if v_cmp34 {
                                        let v_phrasebook37: Int64 = try displaced(v_vl, 24)
                                        let v_value101: Int64 = try load(v_phrasebook37, Int64.self)
                                        let v_conv38: Int32 = Int32(truncatingIfNeeded: v_val_0)
                                        let v_call: Int32 = try port_vorbis_book_encode(v_value101, v_conv38, v_opb)
                                        let v_conv39: Int64 = Int64(truncatingIfNeeded: v_call)
                                        let v_phrasebits: Int64 = try displaced(v_vl, 64)
                                        let v_value107: Int64 = try load(v_phrasebits, Int64.self)
                                        let v_add40: Int64 = v_value107 &+ v_conv39
                                        try store(v_phrasebits, Int64(v_add40))
                                    } else {
                                    }
                                    v_inc43 = v_j_0 &+ 1
                                    v_j_0 = v_inc43
                                    continue loop4
                                } else {
                                    break loop4
                                }
                            }
                        } else {
                        }
                        (v_k_1, v_i_1) = (0, v_i_0)
                        loop14: while true {
                            let v_conv47: Int64 = Int64(truncatingIfNeeded: v_conv)
                            let v_cmp48: Bool = v_k_1 < v_conv47
                            let v_conv50: Int64 = Int64(truncatingIfNeeded: v_div)
                            let v_cmp51: Bool = v_i_1 < v_conv50
                            let v_value121: Bool = v_cmp48 ? v_cmp51 : false
                            if v_value121 {
                                let v_conv54: Int64 = Int64(truncatingIfNeeded: v_value11)
                                let v_mul55: Int64 = v_i_1 &* v_conv54
                                let v_begin56: Int64 = try displaced(v_value9, 0)
                                let v_value127: Int64 = try load(v_begin56, Int64.self)
                                v_add57 = v_mul55 &+ v_value127
                                v_j_1 = 0
                                loop16: while true {
                                    let v_conv59: Int64 = Int64(truncatingIfNeeded: v_ch)
                                    let v_cmp60: Bool = v_j_1 < v_conv59
                                    if v_cmp60 {
                                        let v_cmp63: Bool = v_s_0 == 0
                                        if v_cmp63 {
                                            let v_conv66: Int64 = Int64(truncatingIfNeeded: v_value11)
                                            let v_arrayidx67: Int64 = try displaced(v_partword, addOffset(0, scaled(Int64(v_j_1), 8)))
                                            let v_value144: Int64 = try load(v_arrayidx67, Int64.self)
                                            let v_arrayidx68: Int64 = try displaced(v_value144, addOffset(0, scaled(Int64(v_i_1), 8)))
                                            let v_value146: Int64 = try load(v_arrayidx68, Int64.self)
                                            let v_arrayidx69: Int64 = try displaced(v_resvals, addOffset(0, scaled(Int64(v_value146), 8)))
                                            let v_value148: Int64 = try load(v_arrayidx69, Int64.self)
                                            let v_add70: Int64 = v_value148 &+ v_conv66
                                            try store(v_arrayidx69, Int64(v_add70))
                                        } else {
                                        }
                                        let v_secondstages: Int64 = try displaced(v_value9, 32)
                                        let v_arrayidx72: Int64 = try displaced(v_partword, addOffset(0, scaled(Int64(v_j_1), 8)))
                                        let v_value154: Int64 = try load(v_arrayidx72, Int64.self)
                                        let v_arrayidx73: Int64 = try displaced(v_value154, addOffset(0, scaled(Int64(v_i_1), 8)))
                                        let v_value156: Int64 = try load(v_arrayidx73, Int64.self)
                                        let v_arrayidx74: Int64 = try displaced(v_secondstages, addOffset(0, scaled(Int64(v_value156), 4)))
                                        let v_value158: Int32 = try load(v_arrayidx74, Int32.self)
                                        let v_sh_prom: Int32 = Int32(truncatingIfNeeded: v_s_0)
                                        let v_shl: Int32 = 1 << v_sh_prom
                                        let v_and: Int32 = v_value158 & v_shl
                                        let v_tobool: Bool = v_and != 0
                                        if v_tobool {
                                            let v_partbooks: Int64 = try displaced(v_vl, 32)
                                            let v_value166: Int64 = try load(v_partbooks, Int64.self)
                                            let v_arrayidx76: Int64 = try displaced(v_partword, addOffset(0, scaled(Int64(v_j_1), 8)))
                                            let v_value168: Int64 = try load(v_arrayidx76, Int64.self)
                                            let v_arrayidx77: Int64 = try displaced(v_value168, addOffset(0, scaled(Int64(v_i_1), 8)))
                                            let v_value170: Int64 = try load(v_arrayidx77, Int64.self)
                                            let v_arrayidx78: Int64 = try displaced(v_value166, addOffset(0, scaled(Int64(v_value170), 8)))
                                            let v_value172: Int64 = try load(v_arrayidx78, Int64.self)
                                            let v_arrayidx79: Int64 = try displaced(v_value172, addOffset(0, scaled(Int64(v_s_0), 8)))
                                            v_value174 = try load(v_arrayidx79, Int64.self)
                                            let v_tobool80: Bool = v_value174 != 0
                                            if v_tobool80 {
                                                let v_arrayidx82: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_j_1), 8)))
                                                let v_value179: Int64 = try load(v_arrayidx82, Int64.self)
                                                let v_add_ptr: Int64 = try displaced(v_value179, addOffset(0, scaled(Int64(v_add57), 4)))
                                                let v_call83: Int32 = try dispatch_Int64_Int64_Int32_Int64_Int32(v_encode, v_opb, v_add_ptr, v_value11, v_value174)
                                                let v_conv84: Int64 = Int64(truncatingIfNeeded: v_call83)
                                                let v_postbits: Int64 = try displaced(v_vl, 56)
                                                let v_value184: Int64 = try load(v_postbits, Int64.self)
                                                let v_add85: Int64 = v_value184 &+ v_conv84
                                                try store(v_postbits, Int64(v_add85))
                                                let v_conv86: Int64 = Int64(truncatingIfNeeded: v_call83)
                                                let v_arrayidx87: Int64 = try displaced(v_partword, addOffset(0, scaled(Int64(v_j_1), 8)))
                                                let v_value189: Int64 = try load(v_arrayidx87, Int64.self)
                                                let v_arrayidx88: Int64 = try displaced(v_value189, addOffset(0, scaled(Int64(v_i_1), 8)))
                                                let v_value191: Int64 = try load(v_arrayidx88, Int64.self)
                                                let v_arrayidx89: Int64 = try displaced(v_resbits, addOffset(0, scaled(Int64(v_value191), 8)))
                                                let v_value193: Int64 = try load(v_arrayidx89, Int64.self)
                                                let v_add90: Int64 = v_value193 &+ v_conv86
                                                try store(v_arrayidx89, Int64(v_add90))
                                            } else {
                                            }
                                        } else {
                                        }
                                        v_inc94 = v_j_1 &+ 1
                                        v_j_1 = v_inc94
                                        continue loop16
                                    } else {
                                        break loop16
                                    }
                                }
                                v_inc97 = v_k_1 &+ 1
                                v_inc98 = v_i_1 &+ 1
                                (v_k_1, v_i_1) = (v_inc97, v_inc98)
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
                v_inc102 = v_s_0 &+ 1
                v_s_0 = v_inc102
                continue loop1
            } else {
                break loop1
            }
        }
        return 0
    }

    func port__01inverse(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_ch: Int32, _ v_decodepart: Int64) throws -> Int32 {
        var v_add76: Int64 = 0
        var v_cond: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv40: Int32 = 0
        var v_conv6: Int64 = 0
        var v_conv9: Int32 = 0
        var v_div: Int32 = 0
        var v_div13: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc101: Int64 = 0
        var v_inc104: Int64 = 0
        var v_inc105: Int64 = 0
        var v_inc108: Int64 = 0
        var v_inc111: Int64 = 0
        var v_inc57: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_j_2: Int64 = 0
        var v_k_0: Int64 = 0
        var v_l_0: Int64 = 0
        var v_s_0: Int64 = 0
        var v_shr: Int32 = 0
        var v_value177: Int64 = 0
        var v_value26: Int64 = 0
        var v_value48: Int64 = 0
        var v_value6: Int64 = 0
        var v_value8: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_info1: Int64 = try displaced(v_vl, 0)
                v_value6 = try load(v_info1, Int64.self)
                let v_grouping: Int64 = try displaced(v_value6, 16)
                v_value8 = try load(v_grouping, Int32.self)
                let v_phrasebook: Int64 = try displaced(v_vl, 24)
                let v_value10: Int64 = try load(v_phrasebook, Int64.self)
                let v_dim: Int64 = try displaced(v_value10, 0)
                let v_value12: Int64 = try load(v_dim, Int64.self)
                v_conv = Int32(truncatingIfNeeded: v_value12)
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                let v_value15: Int32 = try load(v_pcmend, Int32.self)
                v_shr = v_value15 >> 1
                let v_end2: Int64 = try displaced(v_value6, 8)
                let v_value18: Int64 = try load(v_end2, Int64.self)
                let v_conv3: Int64 = Int64(truncatingIfNeeded: v_shr)
                let v_cmp: Bool = v_value18 < v_conv3
                if v_cmp {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // cond.true
                let v_end5: Int64 = try displaced(v_value6, 8)
                v_value26 = try load(v_end5, Int64.self)
                v_cond = v_value26
                block = 3
                continue
            case 2: // cond.false
                v_conv6 = Int64(truncatingIfNeeded: v_shr)
                v_cond = v_conv6
                block = 3
                continue
            case 3: // cond.end
                let v_conv7: Int32 = Int32(truncatingIfNeeded: v_cond)
                let v_conv8: Int64 = Int64(truncatingIfNeeded: v_conv7)
                let v_begin: Int64 = try displaced(v_value6, 0)
                let v_value35: Int64 = try load(v_begin, Int64.self)
                let v_sub: Int64 = v_conv8 &- v_value35
                v_conv9 = Int32(truncatingIfNeeded: v_sub)
                let v_cmp10: Bool = v_conv9 > 0
                if v_cmp10 {
                    block = 4
                    continue
                }
                block = 25
                continue
            case 4: // if.then
                v_div = try signedDivision(v_conv9, v_value8, remainder: false)
                let v_add: Int32 = v_div &+ v_conv
                let v_sub12: Int32 = v_add &- 1
                v_div13 = try signedDivision(v_sub12, v_conv, remainder: false)
                let v_conv14: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_mul: Int64 = v_conv14 &* 8
                v_value48 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value48)
                v_j_0 = 0
                block = 5
                continue
            case 5: // for.cond
                let v_conv15: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp16: Bool = v_j_0 < v_conv15
                if v_cmp16 {
                    block = 6
                    continue
                }
                v_s_0 = 0
                block = 7
                continue
            case 6: // for.body
                let v_conv18: Int64 = Int64(truncatingIfNeeded: v_div13)
                let v_mul19: Int64 = v_conv18 &* 8
                let v_call: Int64 = try port__vorbis_block_alloc(v_vb, v_mul19)
                let v_arrayidx: Int64 = try displaced(v_value48, addOffset(0, scaled(Int64(v_j_0), 8)))
                try store(v_arrayidx, Int64(v_call))
                v_inc = v_j_0 &+ 1
                v_j_0 = v_inc
                block = 5
                continue
            case 7: // for.cond20
                let v_stages: Int64 = try displaced(v_vl, 12)
                let v_value69: Int32 = try load(v_stages, Int32.self)
                let v_conv21: Int64 = Int64(truncatingIfNeeded: v_value69)
                let v_cmp22: Bool = v_s_0 < v_conv21
                if v_cmp22 {
                    (v_l_0, v_i_0) = (0, 0)
                    block = 8
                    continue
                }
                block = 25
                continue
            case 8: // for.cond25
                let v_conv26: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_cmp27: Bool = v_i_0 < v_conv26
                if v_cmp27 {
                    block = 9
                    continue
                }
                block = 24
                continue
            case 9: // for.body29
                let v_cmp30: Bool = v_s_0 == 0
                if v_cmp30 {
                    v_j_1 = 0
                    block = 10
                    continue
                }
                block = 15
                continue
            case 10: // for.cond33
                let v_conv34: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp35: Bool = v_j_1 < v_conv34
                if v_cmp35 {
                    block = 11
                    continue
                }
                block = 15
                continue
            case 11: // for.body37
                let v_phrasebook38: Int64 = try displaced(v_vl, 24)
                let v_value95: Int64 = try load(v_phrasebook38, Int64.self)
                let v_opb: Int64 = try displaced(v_vb, 8)
                let v_call39: Int64 = try port_vorbis_book_decode(v_value95, v_opb)
                v_conv40 = Int32(truncatingIfNeeded: v_call39)
                let v_cmp41: Bool = v_conv40 == -1
                if v_cmp41 {
                    block = 25
                    continue
                }
                block = 12
                continue
            case 12: // lor.lhs.false
                let v_partvals43: Int64 = try displaced(v_value6, 24)
                let v_value104: Int32 = try load(v_partvals43, Int32.self)
                let v_cmp44: Bool = v_conv40 >= v_value104
                if v_cmp44 {
                    block = 25
                    continue
                }
                block = 13
                continue
            case 13: // if.end
                let v_decodemap: Int64 = try displaced(v_vl, 48)
                let v_value109: Int64 = try load(v_decodemap, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv40)
                let v_arrayidx47: Int64 = try displaced(v_value109, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value112: Int64 = try load(v_arrayidx47, Int64.self)
                let v_arrayidx48: Int64 = try displaced(v_value48, addOffset(0, scaled(Int64(v_j_1), 8)))
                let v_value114: Int64 = try load(v_arrayidx48, Int64.self)
                let v_arrayidx49: Int64 = try displaced(v_value114, addOffset(0, scaled(Int64(v_l_0), 8)))
                try store(v_arrayidx49, Int64(v_value112))
                let v_arrayidx50: Int64 = try displaced(v_value48, addOffset(0, scaled(Int64(v_j_1), 8)))
                let v_value118: Int64 = try load(v_arrayidx50, Int64.self)
                let v_arrayidx51: Int64 = try displaced(v_value118, addOffset(0, scaled(Int64(v_l_0), 8)))
                let v_value120: Int64 = try load(v_arrayidx51, Int64.self)
                let v_cmp52: Bool = v_value120 == 0
                if v_cmp52 {
                    block = 25
                    continue
                }
                block = 14
                continue
            case 14: // for.inc56
                v_inc57 = v_j_1 &+ 1
                v_j_1 = v_inc57
                block = 10
                continue
            case 15: // if.end59
                (v_k_0, v_i_1) = (0, v_i_0)
                block = 16
                continue
            case 16: // for.cond60
                let v_conv61: Int64 = Int64(truncatingIfNeeded: v_conv)
                let v_cmp62: Bool = v_k_0 < v_conv61
                let v_conv64: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_cmp65: Bool = v_i_1 < v_conv64
                let v_value134: Bool = v_cmp62 ? v_cmp65 : false
                if v_value134 {
                    v_j_2 = 0
                    block = 17
                    continue
                }
                block = 23
                continue
            case 17: // for.cond68
                let v_conv69: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp70: Bool = v_j_2 < v_conv69
                if v_cmp70 {
                    block = 18
                    continue
                }
                block = 22
                continue
            case 18: // for.body72
                let v_begin73: Int64 = try displaced(v_value6, 0)
                let v_value145: Int64 = try load(v_begin73, Int64.self)
                let v_conv74: Int64 = Int64(truncatingIfNeeded: v_value8)
                let v_mul75: Int64 = v_i_1 &* v_conv74
                v_add76 = v_value145 &+ v_mul75
                let v_secondstages: Int64 = try displaced(v_value6, 32)
                let v_arrayidx77: Int64 = try displaced(v_value48, addOffset(0, scaled(Int64(v_j_2), 8)))
                let v_value151: Int64 = try load(v_arrayidx77, Int64.self)
                let v_arrayidx78: Int64 = try displaced(v_value151, addOffset(0, scaled(Int64(v_l_0), 8)))
                let v_value153: Int64 = try load(v_arrayidx78, Int64.self)
                let v_arrayidx79: Int64 = try displaced(v_value153, addOffset(0, scaled(Int64(v_k_0), 4)))
                let v_value155: Int32 = try load(v_arrayidx79, Int32.self)
                let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_value155)
                let v_arrayidx81: Int64 = try displaced(v_secondstages, addOffset(0, scaled(Int64(v_idxprom80), 4)))
                let v_value158: Int32 = try load(v_arrayidx81, Int32.self)
                let v_sh_prom: Int32 = Int32(truncatingIfNeeded: v_s_0)
                let v_shl: Int32 = 1 << v_sh_prom
                let v_and: Int32 = v_value158 & v_shl
                let v_tobool: Bool = v_and != 0
                if v_tobool {
                    block = 19
                    continue
                }
                block = 21
                continue
            case 19: // if.then82
                let v_partbooks: Int64 = try displaced(v_vl, 32)
                let v_value166: Int64 = try load(v_partbooks, Int64.self)
                let v_arrayidx83: Int64 = try displaced(v_value48, addOffset(0, scaled(Int64(v_j_2), 8)))
                let v_value168: Int64 = try load(v_arrayidx83, Int64.self)
                let v_arrayidx84: Int64 = try displaced(v_value168, addOffset(0, scaled(Int64(v_l_0), 8)))
                let v_value170: Int64 = try load(v_arrayidx84, Int64.self)
                let v_arrayidx85: Int64 = try displaced(v_value170, addOffset(0, scaled(Int64(v_k_0), 4)))
                let v_value172: Int32 = try load(v_arrayidx85, Int32.self)
                let v_idxprom86: Int64 = Int64(truncatingIfNeeded: v_value172)
                let v_arrayidx87: Int64 = try displaced(v_value166, addOffset(0, scaled(Int64(v_idxprom86), 8)))
                let v_value175: Int64 = try load(v_arrayidx87, Int64.self)
                let v_arrayidx88: Int64 = try displaced(v_value175, addOffset(0, scaled(Int64(v_s_0), 8)))
                v_value177 = try load(v_arrayidx88, Int64.self)
                let v_tobool89: Bool = v_value177 != 0
                if v_tobool89 {
                    block = 20
                    continue
                }
                block = 21
                continue
            case 20: // if.then90
                let v_arrayidx91: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_j_2), 8)))
                let v_value182: Int64 = try load(v_arrayidx91, Int64.self)
                let v_add_ptr: Int64 = try displaced(v_value182, addOffset(0, scaled(Int64(v_add76), 4)))
                let v_opb92: Int64 = try displaced(v_vb, 8)
                let v_call93: Int64 = try dispatch_Int64_Int64_Int64_Int32_Int64(v_decodepart, v_value177, v_add_ptr, v_opb92, v_value8)
                let v_cmp94: Bool = v_call93 == -1
                if v_cmp94 {
                    block = 25
                    continue
                }
                block = 21
                continue
            case 21: // for.inc100
                v_inc101 = v_j_2 &+ 1
                v_j_2 = v_inc101
                block = 17
                continue
            case 22: // for.inc103
                v_inc104 = v_k_0 &+ 1
                v_inc105 = v_i_1 &+ 1
                (v_k_0, v_i_1) = (v_inc104, v_inc105)
                block = 16
                continue
            case 23: // for.inc107
                v_inc108 = v_l_0 &+ 1
                (v_l_0, v_i_0) = (v_inc108, v_i_1)
                block = 8
                continue
            case 24: // for.inc110
                v_inc111 = v_s_0 &+ 1
                v_s_0 = v_inc111
                block = 7
                continue
            case 25: // eopbreak
                return 0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__2class(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_ch: Int32) throws -> Int64 {
        var v_add: Int64 = 0
        var v_angmax_0: Int32 = 0
        var v_angmax_1: Int32 = 0
        var v_angmax_2: Int32 = 0
        var v_call: Int64 = 0
        var v_div: Int32 = 0
        var v_div9: Int64 = 0
        var v_i_0: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc36: Int64 = 0
        var v_inc55: Int64 = 0
        var v_inc60: Int64 = 0
        var v_j_0: Int64 = 0
        var v_j_1: Int64 = 0
        var v_k_0: Int64 = 0
        var v_l_0: Int64 = 0
        var v_l_1: Int64 = 0
        var v_magmax_0: Int32 = 0
        var v_magmax_1: Int32 = 0
        var v_value5: Int64 = 0
        var v_value7: Int32 = 0
        var v_value74: Int32 = 0
        var v_value9: Int32 = 0
        var v_value98: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_info1: Int64 = try displaced(v_vl, 0)
                v_value5 = try load(v_info1, Int64.self)
                let v_grouping: Int64 = try displaced(v_value5, 16)
                v_value7 = try load(v_grouping, Int32.self)
                let v_partitions: Int64 = try displaced(v_value5, 20)
                v_value9 = try load(v_partitions, Int32.self)
                let v_end: Int64 = try displaced(v_value5, 8)
                let v_value11: Int64 = try load(v_end, Int64.self)
                let v_begin: Int64 = try displaced(v_value5, 0)
                let v_value13: Int64 = try load(v_begin, Int64.self)
                let v_sub: Int64 = v_value11 &- v_value13
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_sub)
                v_div = try signedDivision(v_conv, v_value7, remainder: false)
                v_call = try port__vorbis_block_alloc(v_vb, 8)
                let v_conv2: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_mul: Int64 = v_conv2 &* 8
                let v_call3: Int64 = try port__vorbis_block_alloc(v_vb, v_mul)
                let v_arrayidx: Int64 = try displaced(v_call, 0)
                try store(v_arrayidx, Int64(v_call3))
                let v_arrayidx4: Int64 = try displaced(v_call, 0)
                let v_value25: Int64 = try load(v_arrayidx4, Int64.self)
                let v_conv5: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_mul6: Int64 = v_conv5 &* 8
                try port_llvm_memset_p0_i64(v_value25, 0, v_mul6, false)
                let v_begin7: Int64 = try displaced(v_value5, 0)
                let v_value31: Int64 = try load(v_begin7, Int64.self)
                let v_conv8: Int64 = Int64(truncatingIfNeeded: v_ch)
                v_div9 = try signedDivision(v_value31, v_conv8, remainder: false)
                (v_l_0, v_i_0) = (v_div9, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_conv10: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_cmp: Bool = v_i_0 < v_conv10
                if v_cmp {
                    (v_l_1, v_j_0, v_magmax_0, v_angmax_0) = (v_l_0, 0, 0, 0)
                    block = 2
                    continue
                }
                block = 16
                continue
            case 2: // for.cond12
                let v_conv13: Int64 = Int64(truncatingIfNeeded: v_value7)
                let v_cmp14: Bool = v_j_0 < v_conv13
                if v_cmp14 {
                    block = 3
                    continue
                }
                v_j_1 = 0
                block = 11
                continue
            case 3: // for.body16
                let v_arrayidx17: Int64 = try displaced(v_in, 0)
                let v_value61: Int64 = try load(v_arrayidx17, Int64.self)
                let v_arrayidx18: Int64 = try displaced(v_value61, addOffset(0, scaled(Int64(v_l_1), 4)))
                let v_value63: Int32 = try load(v_arrayidx18, Int32.self)
                let v_value64: Int32 = try port_llvm_abs_i32(v_value63, true)
                let v_cmp19: Bool = v_value64 > v_magmax_0
                if v_cmp19 {
                    block = 4
                    continue
                }
                v_magmax_1 = v_magmax_0
                block = 5
                continue
            case 4: // if.then
                let v_arrayidx21: Int64 = try displaced(v_in, 0)
                let v_value71: Int64 = try load(v_arrayidx21, Int64.self)
                let v_arrayidx22: Int64 = try displaced(v_value71, addOffset(0, scaled(Int64(v_l_1), 4)))
                let v_value73: Int32 = try load(v_arrayidx22, Int32.self)
                v_value74 = try port_llvm_abs_i32(v_value73, true)
                v_magmax_1 = v_value74
                block = 5
                continue
            case 5: // if.end
                (v_k_0, v_angmax_1) = (1, v_angmax_0)
                block = 6
                continue
            case 6: // for.cond23
                let v_conv24: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp25: Bool = v_k_0 < v_conv24
                if v_cmp25 {
                    block = 7
                    continue
                }
                block = 10
                continue
            case 7: // for.body27
                let v_arrayidx28: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_k_0), 8)))
                let v_value87: Int64 = try load(v_arrayidx28, Int64.self)
                let v_arrayidx29: Int64 = try displaced(v_value87, addOffset(0, scaled(Int64(v_l_1), 4)))
                let v_value89: Int32 = try load(v_arrayidx29, Int32.self)
                let v_value90: Int32 = try port_llvm_abs_i32(v_value89, true)
                let v_cmp30: Bool = v_value90 > v_angmax_1
                if v_cmp30 {
                    block = 8
                    continue
                }
                v_angmax_2 = v_angmax_1
                block = 9
                continue
            case 8: // if.then32
                let v_arrayidx33: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_k_0), 8)))
                let v_value95: Int64 = try load(v_arrayidx33, Int64.self)
                let v_arrayidx34: Int64 = try displaced(v_value95, addOffset(0, scaled(Int64(v_l_1), 4)))
                let v_value97: Int32 = try load(v_arrayidx34, Int32.self)
                v_value98 = try port_llvm_abs_i32(v_value97, true)
                v_angmax_2 = v_value98
                block = 9
                continue
            case 9: // for.inc
                v_inc = v_k_0 &+ 1
                (v_k_0, v_angmax_1) = (v_inc, v_angmax_2)
                block = 6
                continue
            case 10: // for.end
                v_inc36 = v_l_1 &+ 1
                let v_conv38: Int64 = Int64(truncatingIfNeeded: v_ch)
                v_add = v_j_0 &+ v_conv38
                (v_l_1, v_j_0, v_magmax_0, v_angmax_0) = (v_inc36, v_add, v_magmax_1, v_angmax_1)
                block = 2
                continue
            case 11: // for.cond40
                let v_sub41: Int32 = v_value9 &- 1
                let v_conv42: Int64 = Int64(truncatingIfNeeded: v_sub41)
                let v_cmp43: Bool = v_j_1 < v_conv42
                if v_cmp43 {
                    block = 12
                    continue
                }
                block = 15
                continue
            case 12: // for.body45
                let v_classmetric1: Int64 = try displaced(v_value5, 2336)
                let v_arrayidx46: Int64 = try displaced(v_classmetric1, addOffset(0, scaled(Int64(v_j_1), 4)))
                let v_value113: Int32 = try load(v_arrayidx46, Int32.self)
                let v_cmp47: Bool = v_magmax_0 <= v_value113
                if v_cmp47 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // land.lhs.true
                let v_classmetric2: Int64 = try displaced(v_value5, 2592)
                let v_arrayidx49: Int64 = try displaced(v_classmetric2, addOffset(0, scaled(Int64(v_j_1), 4)))
                let v_value119: Int32 = try load(v_arrayidx49, Int32.self)
                let v_cmp50: Bool = v_angmax_0 <= v_value119
                if v_cmp50 {
                    block = 15
                    continue
                }
                block = 14
                continue
            case 14: // for.inc54
                v_inc55 = v_j_1 &+ 1
                v_j_1 = v_inc55
                block = 11
                continue
            case 15: // for.end56
                let v_arrayidx57: Int64 = try displaced(v_call, 0)
                let v_value124: Int64 = try load(v_arrayidx57, Int64.self)
                let v_arrayidx58: Int64 = try displaced(v_value124, addOffset(0, scaled(Int64(v_i_0), 8)))
                try store(v_arrayidx58, Int64(v_j_1))
                v_inc60 = v_i_0 &+ 1
                (v_l_0, v_i_0) = (v_l_1, v_inc60)
                block = 1
                continue
            case 16: // for.end61
                let v_frames: Int64 = try displaced(v_vl, 72)
                let v_value129: Int64 = try load(v_frames, Int64.self)
                let v_inc62: Int64 = v_value129 &+ 1
                try store(v_frames, Int64(v_inc62))
                return v_call
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__encodepart(_ v_opb: Int64, _ v_vec: Int64, _ v_n: Int32, _ v_book: Int64) throws -> Int32 {
        var v_add: Int32 = 0
        var v_bits_0: Int32 = 0
        var v_conv: Int32 = 0
        var v_div: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        let v_dim1: Int64 = try displaced(v_book, 0)
        let v_value5: Int64 = try load(v_dim1, Int64.self)
        v_conv = Int32(truncatingIfNeeded: v_value5)
        v_div = try signedDivision(v_n, v_conv, remainder: false)
        (v_bits_0, v_i_0) = (0, 0)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_div
            if v_cmp {
                let v_mul: Int32 = v_i_0 &* v_conv
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_mul)
                let v_add_ptr: Int64 = try displaced(v_vec, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_call: Int32 = try port_local_book_besterror(v_book, v_add_ptr)
                let v_call4: Int32 = try port_vorbis_book_encode(v_book, v_call, v_opb)
                v_add = v_bits_0 &+ v_call4
                v_inc = v_i_0 &+ 1
                (v_bits_0, v_i_0) = (v_add, v_inc)
                continue loop1
            } else {
                break loop1
            }
        }
        return v_bits_0
    }

    func port_icount(_ v_v: Int32) throws -> Int32 {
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

    func port_local_book_besterror(_ v_book: Int64, _ v_a: Int64) throws -> Int32 {
        var v_a_addr_0: Int64 = 0
        var v_add110: Int32 = 0
        var v_add26: Int32 = 0
        var v_add66: Int32 = 0
        var v_add87: Int32 = 0
        var v_best_0: Int32 = 0
        var v_best_2: Int32 = 0
        var v_cond: Int32 = 0
        var v_cond51: Int32 = 0
        var v_conv: Int32 = 0
        var v_dec: Int32 = 0
        var v_dec36: Int32 = 0
        var v_div: Int32 = 0
        var v_e: Int64 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc112: Int32 = 0
        var v_inc126: Int32 = 0
        var v_inc145: Int32 = 0
        var v_inc159: Int32 = 0
        var v_inc72: Int32 = 0
        var v_incdec_ptr: Int64 = 0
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
        var v_p: Int64 = 0
        var v_shl12: Int32 = 0
        var v_shl49: Int32 = 0
        var v_shr: Int32 = 0
        var v_sub10: Int32 = 0
        var v_sub39: Int32 = 0
        var v_sub46: Int32 = 0
        var v_this_0: Int32 = 0
        var v_value10: Int32 = 0
        var v_value115: Int64 = 0
        var v_value12: Int32 = 0
        var v_value8: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_p = try allocate(scaled(Int64(1), 32))
        stack.append(v_p)
        v_e = try allocate(scaled(Int64(1), 32))
        stack.append(v_e)
        let v_dim1: Int64 = try displaced(v_book, 0)
        let v_value5: Int64 = try load(v_dim1, Int64.self)
        v_conv = Int32(truncatingIfNeeded: v_value5)
        let v_minval2: Int64 = try displaced(v_book, 84)
        v_value8 = try load(v_minval2, Int32.self)
        let v_delta: Int64 = try displaced(v_book, 88)
        v_value10 = try load(v_delta, Int32.self)
        let v_quantvals: Int64 = try displaced(v_book, 80)
        v_value12 = try load(v_quantvals, Int32.self)
        v_shr = v_value12 >> 1
        try port_llvm_memset_p0_i64(v_p, 0, 32, false)
        let v_cmp: Bool = v_value10 != 1
        if v_cmp {
            (v_index_0, v_o_0, v_i_0) = (0, v_conv, 0)
            loop1: while true {
                let v_cmp4: Bool = v_i_0 < v_conv
                if v_cmp4 {
                    v_dec = v_o_0 &+ -1
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_dec)
                    let v_arrayidx: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom), 4)))
                    let v_value34: Int32 = try load(v_arrayidx, Int32.self)
                    let v_sub: Int32 = v_value34 &- v_value8
                    let v_shr6: Int32 = v_value10 >> 1
                    let v_add: Int32 = v_sub &+ v_shr6
                    v_div = try signedDivision(v_add, v_value10, remainder: false)
                    let v_cmp7: Bool = v_div < v_shr
                    if v_cmp7 {
                        let v_sub9: Int32 = v_shr &- v_div
                        let v_shl: Int32 = v_sub9 << 1
                        v_sub10 = v_shl &- 1
                        v_cond = v_sub10
                    } else {
                        let v_sub11: Int32 = v_div &- v_shr
                        v_shl12 = v_sub11 << 1
                        v_cond = v_shl12
                    }
                    let v_mul: Int32 = v_index_0 &* v_value12
                    let v_cmp13: Bool = v_cond < 0
                    let v_cmp17: Bool = v_cond >= v_value12
                    let v_sub20: Int32 = v_value12 &- 1
                    let v_cond23: Int32 = v_cmp17 ? v_sub20 : v_cond
                    let v_cond25: Int32 = v_cmp13 ? 0 : v_cond23
                    v_add26 = v_mul &+ v_cond25
                    let v_mul27: Int32 = v_div &* v_value10
                    let v_add28: Int32 = v_mul27 &+ v_value8
                    let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_dec)
                    let v_arrayidx30: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom29), 4)))
                    try store(v_arrayidx30, Int32(v_add28))
                    v_inc = v_i_0 &+ 1
                    (v_index_0, v_o_0, v_i_0) = (v_add26, v_dec, v_inc)
                    continue loop1
                } else {
                    v_index_2 = v_index_0
                    break loop1
                }
            }
        } else {
            (v_index_1, v_o_1, v_i_1) = (0, v_conv, 0)
            loop6: while true {
                let v_cmp32: Bool = v_i_1 < v_conv
                if v_cmp32 {
                    v_dec36 = v_o_1 &+ -1
                    let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_dec36)
                    let v_arrayidx38: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom37), 4)))
                    let v_value75: Int32 = try load(v_arrayidx38, Int32.self)
                    v_sub39 = v_value75 &- v_value8
                    let v_cmp41: Bool = v_sub39 < v_shr
                    if v_cmp41 {
                        let v_sub44: Int32 = v_shr &- v_sub39
                        let v_shl45: Int32 = v_sub44 << 1
                        v_sub46 = v_shl45 &- 1
                        v_cond51 = v_sub46
                    } else {
                        let v_sub48: Int32 = v_sub39 &- v_shr
                        v_shl49 = v_sub48 << 1
                        v_cond51 = v_shl49
                    }
                    let v_mul52: Int32 = v_index_1 &* v_value12
                    let v_cmp53: Bool = v_cond51 < 0
                    let v_cmp57: Bool = v_cond51 >= v_value12
                    let v_sub60: Int32 = v_value12 &- 1
                    let v_cond63: Int32 = v_cmp57 ? v_sub60 : v_cond51
                    let v_cond65: Int32 = v_cmp53 ? 0 : v_cond63
                    v_add66 = v_mul52 &+ v_cond65
                    let v_mul67: Int32 = v_sub39 &* v_value10
                    let v_add68: Int32 = v_mul67 &+ v_value8
                    let v_idxprom69: Int64 = Int64(truncatingIfNeeded: v_dec36)
                    let v_arrayidx70: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom69), 4)))
                    try store(v_arrayidx70, Int32(v_add68))
                    v_inc72 = v_i_1 &+ 1
                    (v_index_1, v_o_1, v_i_1) = (v_add66, v_dec36, v_inc72)
                    continue loop6
                } else {
                    v_index_2 = v_index_1
                    break loop6
                }
            }
        }
        let v_c: Int64 = try displaced(v_book, 24)
        let v_value103: Int64 = try load(v_c, Int64.self)
        let v_lengthlist: Int64 = try displaced(v_value103, 16)
        let v_value105: Int64 = try load(v_lengthlist, Int64.self)
        let v_idxprom74: Int64 = Int64(truncatingIfNeeded: v_index_2)
        let v_arrayidx75: Int64 = try displaced(v_value105, addOffset(0, scaled(Int64(v_idxprom74), 1)))
        let v_value108: Int8 = try load(v_arrayidx75, Int8.self)
        let v_conv76: Int32 = Int32(truncatingIfNeeded: v_value108)
        let v_cmp77: Bool = v_conv76 <= 0
        if v_cmp77 {
            let v_c81: Int64 = try displaced(v_book, 24)
            v_value115 = try load(v_c81, Int64.self)
            try port_llvm_memset_p0_i64(v_e, 0, 32, false)
            let v_minval82: Int64 = try displaced(v_book, 84)
            let v_value118: Int32 = try load(v_minval82, Int32.self)
            let v_delta83: Int64 = try displaced(v_book, 88)
            let v_value120: Int32 = try load(v_delta83, Int32.self)
            let v_quantvals84: Int64 = try displaced(v_book, 80)
            let v_value122: Int32 = try load(v_quantvals84, Int32.self)
            let v_sub85: Int32 = v_value122 &- 1
            let v_mul86: Int32 = v_value120 &* v_sub85
            v_add87 = v_value118 &+ v_mul86
            (v_index_3, v_best_0, v_i_2) = (v_index_2, -1, 0)
            loop13: while true {
                let v_conv89: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_entries: Int64 = try displaced(v_book, 8)
                let v_value137: Int64 = try load(v_entries, Int64.self)
                let v_cmp90: Bool = v_conv89 < v_value137
                if v_cmp90 {
                    let v_lengthlist93: Int64 = try displaced(v_value115, 16)
                    let v_value142: Int64 = try load(v_lengthlist93, Int64.self)
                    let v_idxprom94: Int64 = Int64(truncatingIfNeeded: v_i_2)
                    let v_arrayidx95: Int64 = try displaced(v_value142, addOffset(0, scaled(Int64(v_idxprom94), 1)))
                    let v_value145: Int8 = try load(v_arrayidx95, Int8.self)
                    let v_conv96: Int32 = Int32(truncatingIfNeeded: v_value145)
                    let v_cmp97: Bool = v_conv96 > 0
                    if v_cmp97 {
                        (v_j_0, v_this_0) = (0, 0)
                        loop15: while true {
                            let v_cmp101: Bool = v_j_0 < v_conv
                            if v_cmp101 {
                                let v_idxprom104: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                let v_arrayidx105: Int64 = try displaced(v_e, addOffset(0, scaled(Int64(v_idxprom104), 4)))
                                let v_value161: Int32 = try load(v_arrayidx105, Int32.self)
                                let v_idxprom106: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                let v_arrayidx107: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom106), 4)))
                                let v_value164: Int32 = try load(v_arrayidx107, Int32.self)
                                let v_sub108: Int32 = v_value161 &- v_value164
                                let v_mul109: Int32 = v_sub108 &* v_sub108
                                v_add110 = v_this_0 &+ v_mul109
                                v_inc112 = v_j_0 &+ 1
                                (v_j_0, v_this_0) = (v_inc112, v_add110)
                                continue loop15
                            } else {
                                break loop15
                            }
                        }
                        let v_cmp114: Bool = v_best_0 == -1
                        let v_cmp116: Bool = v_this_0 < v_best_0
                        let v_or_cond: Bool = v_cmp114 ? true : v_cmp116
                        if v_or_cond {
                            let v_arraydecay: Int64 = try displaced(v_p, 0)
                            let v_arraydecay119: Int64 = try displaced(v_e, 0)
                            try port_llvm_memcpy_p0_p0_i64(v_arraydecay, v_arraydecay119, 32, false)
                            (v_index_5, v_best_2) = (v_i_2, v_this_0)
                        } else {
                            (v_index_5, v_best_2) = (v_index_3, v_best_0)
                        }
                    } else {
                        (v_index_5, v_best_2) = (v_index_3, v_best_0)
                    }
                    v_j_1 = 0
                    loop20: while true {
                        let v_idxprom122: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx123: Int64 = try displaced(v_e, addOffset(0, scaled(Int64(v_idxprom122), 4)))
                        let v_value185: Int32 = try load(v_arrayidx123, Int32.self)
                        let v_cmp124: Bool = v_value185 >= v_add87
                        if v_cmp124 {
                            v_inc126 = v_j_1 &+ 1
                            let v_idxprom127: Int64 = Int64(truncatingIfNeeded: v_j_1)
                            let v_arrayidx128: Int64 = try displaced(v_e, addOffset(0, scaled(Int64(v_idxprom127), 4)))
                            try store(v_arrayidx128, Int32(0))
                            v_j_1 = v_inc126
                            continue loop20
                        } else {
                            break loop20
                        }
                    }
                    let v_idxprom129: Int64 = Int64(truncatingIfNeeded: v_j_1)
                    let v_arrayidx130: Int64 = try displaced(v_e, addOffset(0, scaled(Int64(v_idxprom129), 4)))
                    let v_value195: Int32 = try load(v_arrayidx130, Int32.self)
                    let v_cmp131: Bool = v_value195 >= 0
                    if v_cmp131 {
                        let v_delta134: Int64 = try displaced(v_book, 88)
                        let v_value200: Int32 = try load(v_delta134, Int32.self)
                        let v_idxprom135: Int64 = Int64(truncatingIfNeeded: v_j_1)
                        let v_arrayidx136: Int64 = try displaced(v_e, addOffset(0, scaled(Int64(v_idxprom135), 4)))
                        let v_value203: Int32 = try load(v_arrayidx136, Int32.self)
                        let v_add137: Int32 = v_value203 &+ v_value200
                        try store(v_arrayidx136, Int32(v_add137))
                    } else {
                    }
                    let v_idxprom139: Int64 = Int64(truncatingIfNeeded: v_j_1)
                    let v_arrayidx140: Int64 = try displaced(v_e, addOffset(0, scaled(Int64(v_idxprom139), 4)))
                    let v_value209: Int32 = try load(v_arrayidx140, Int32.self)
                    let v_sub141: Int32 = 0 &- v_value209
                    let v_idxprom142: Int64 = Int64(truncatingIfNeeded: v_j_1)
                    let v_arrayidx143: Int64 = try displaced(v_e, addOffset(0, scaled(Int64(v_idxprom142), 4)))
                    try store(v_arrayidx143, Int32(v_sub141))
                    v_inc145 = v_i_2 &+ 1
                    (v_index_3, v_best_0, v_i_2) = (v_index_5, v_best_2, v_inc145)
                    continue loop13
                } else {
                    v_index_6 = v_index_3
                    break loop13
                }
            }
        } else {
            v_index_6 = v_index_2
        }
        let v_cmp148: Bool = v_index_6 > -1
        if v_cmp148 {
            (v_i_3, v_a_addr_0) = (0, v_a)
            loop26: while true {
                let v_cmp152: Bool = v_i_3 < v_conv
                if v_cmp152 {
                    let v_idxprom155: Int64 = Int64(truncatingIfNeeded: v_i_3)
                    let v_arrayidx156: Int64 = try displaced(v_p, addOffset(0, scaled(Int64(v_idxprom155), 4)))
                    let v_value229: Int32 = try load(v_arrayidx156, Int32.self)
                    v_incdec_ptr = try displaced(v_a_addr_0, 4)
                    let v_value230: Int32 = try load(v_a_addr_0, Int32.self)
                    let v_sub157: Int32 = v_value230 &- v_value229
                    try store(v_a_addr_0, Int32(v_sub157))
                    v_inc159 = v_i_3 &+ 1
                    (v_i_3, v_a_addr_0) = (v_inc159, v_incdec_ptr)
                    continue loop26
                } else {
                    break loop26
                }
            }
        } else {
        }
        return v_index_6
    }

    func port_res0_free_info(_ v_i: Int64) throws -> Void {
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            try port_llvm_memset_p0_i64(v_i, 0, 2848, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port_res0_free_look(_ v_i: Int64) throws -> Void {
        residueDecodingPlans.removeValue(forKey: v_i)
        residueForwardPaths.removeValue(forKey: v_i)
        var v_inc: Int32 = 0
        var v_inc13: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        let v_tobool: Bool = v_i != 0
        if v_tobool {
            v_j_0 = 0
            loop1: while true {
                let v_parts: Int64 = try displaced(v_i, 8)
                let v_value10: Int32 = try load(v_parts, Int32.self)
                let v_cmp: Bool = v_j_0 < v_value10
                if v_cmp {
                    let v_partbooks: Int64 = try displaced(v_i, 32)
                    let v_value16: Int64 = try load(v_partbooks, Int64.self)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx: Int64 = try displaced(v_value16, addOffset(0, scaled(Int64(v_idxprom), 8)))
                    let v_value19: Int64 = try load(v_arrayidx, Int64.self)
                    let v_tobool1: Bool = v_value19 != 0
                    if v_tobool1 {
                        let v_partbooks3: Int64 = try displaced(v_i, 32)
                        let v_value24: Int64 = try load(v_partbooks3, Int64.self)
                        let v_idxprom4: Int64 = Int64(truncatingIfNeeded: v_j_0)
                        let v_arrayidx5: Int64 = try displaced(v_value24, addOffset(0, scaled(Int64(v_idxprom4), 8)))
                        let v_value27: Int64 = try load(v_arrayidx5, Int64.self)
                        try port_free(v_value27)
                    } else {
                    }
                    v_inc = v_j_0 &+ 1
                    v_j_0 = v_inc
                    continue loop1
                } else {
                    break loop1
                }
            }
            let v_partbooks6: Int64 = try displaced(v_i, 32)
            let v_value33: Int64 = try load(v_partbooks6, Int64.self)
            try port_free(v_value33)
            v_j_1 = 0
            loop6: while true {
                let v_partvals: Int64 = try displaced(v_i, 40)
                let v_value41: Int32 = try load(v_partvals, Int32.self)
                let v_cmp8: Bool = v_j_1 < v_value41
                if v_cmp8 {
                    let v_decodemap: Int64 = try displaced(v_i, 48)
                    let v_value46: Int64 = try load(v_decodemap, Int64.self)
                    let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_j_1)
                    let v_arrayidx11: Int64 = try displaced(v_value46, addOffset(0, scaled(Int64(v_idxprom10), 8)))
                    let v_value49: Int64 = try load(v_arrayidx11, Int64.self)
                    try port_free(v_value49)
                    v_inc13 = v_j_1 &+ 1
                    v_j_1 = v_inc13
                    continue loop6
                } else {
                    break loop6
                }
            }
            let v_decodemap15: Int64 = try displaced(v_i, 48)
            let v_value53: Int64 = try load(v_decodemap15, Int64.self)
            try port_free(v_value53)
            try port_llvm_memset_p0_i64(v_i, 0, 80, false)
            try port_free(v_i)
        } else {
        }
        return
    }

    func port_res0_inverse(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_nonzero: Int64, _ v_ch: Int32) throws -> Int32 {
        var v_call: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc5: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_used_0: Int32 = 0
        var v_used_1: Int32 = 0
        (v_i_0, v_used_0) = (0, 0)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_ch
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value19: Int32 = try load(v_arrayidx, Int32.self)
                let v_tobool: Bool = v_value19 != 0
                if v_tobool {
                    let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx2: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom1), 8)))
                    let v_value25: Int64 = try load(v_arrayidx2, Int64.self)
                    v_inc = v_used_0 &+ 1
                    let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_used_0)
                    let v_arrayidx4: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom3), 8)))
                    try store(v_arrayidx4, Int64(v_value25))
                    v_used_1 = v_inc
                } else {
                    v_used_1 = v_used_0
                }
                v_inc5 = v_i_0 &+ 1
                (v_i_0, v_used_0) = (v_inc5, v_used_1)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_tobool6: Bool = v_used_0 != 0
        if v_tobool6 {
            v_call = try port__01inverse(v_vb, v_vl, v_in, v_used_0, -145)
            v_retval_0 = v_call
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_res0_look(_ v_vd: Int64, _ v_vr: Int64) throws -> Int64 {
        var v_acc_0: Int32 = 0
        var v_acc_1: Int32 = 0
        var v_acc_2: Int32 = 0
        var v_acc_3: Int32 = 0
        var v_call: Int64 = 0
        var v_call11: Int32 = 0
        var v_conv: Int32 = 0
        var v_conv64: Int64 = 0
        var v_conv67: Int64 = 0
        var v_div82: Int64 = 0
        var v_inc: Int32 = 0
        var v_inc40: Int32 = 0
        var v_inc43: Int32 = 0
        var v_inc52: Int32 = 0
        var v_inc90: Int32 = 0
        var v_inc93: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_k_0: Int32 = 0
        var v_k_1: Int32 = 0
        var v_maxstage_0: Int32 = 0
        var v_maxstage_2: Int32 = 0
        var v_mult_0: Int64 = 0
        var v_spec_select: Int32 = 0
        var v_sub: Int64 = 0
        var v_val_0: Int64 = 0
        var v_value7: Int64 = 0
        v_call = try port_calloc(1, 80)
        let v_vi: Int64 = try displaced(v_vd, 8)
        let v_value5: Int64 = try load(v_vi, Int64.self)
        let v_codec_setup: Int64 = try displaced(v_value5, 48)
        v_value7 = try load(v_codec_setup, Int64.self)
        let v_info1: Int64 = try displaced(v_call, 0)
        try store(v_info1, Int64(v_vr))
        let v_partitions: Int64 = try displaced(v_vr, 20)
        let v_value11: Int32 = try load(v_partitions, Int32.self)
        let v_parts: Int64 = try displaced(v_call, 8)
        try store(v_parts, Int32(v_value11))
        let v_fullbooks: Int64 = try displaced(v_value7, 4904)
        let v_value15: Int64 = try load(v_fullbooks, Int64.self)
        let v_fullbooks2: Int64 = try displaced(v_call, 16)
        try store(v_fullbooks2, Int64(v_value15))
        let v_fullbooks3: Int64 = try displaced(v_value7, 4904)
        let v_value19: Int64 = try load(v_fullbooks3, Int64.self)
        let v_groupbook: Int64 = try displaced(v_vr, 28)
        let v_value21: Int32 = try load(v_groupbook, Int32.self)
        let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value21)
        let v_add_ptr: Int64 = try displaced(v_value19, addOffset(0, scaled(Int64(v_idx_ext), 96)))
        let v_phrasebook: Int64 = try displaced(v_call, 24)
        try store(v_phrasebook, Int64(v_add_ptr))
        let v_phrasebook4: Int64 = try displaced(v_call, 24)
        let v_value27: Int64 = try load(v_phrasebook4, Int64.self)
        let v_dim5: Int64 = try displaced(v_value27, 0)
        let v_value29: Int64 = try load(v_dim5, Int64.self)
        v_conv = Int32(truncatingIfNeeded: v_value29)
        let v_parts6: Int64 = try displaced(v_call, 8)
        let v_value32: Int32 = try load(v_parts6, Int32.self)
        let v_conv7: Int64 = Int64(truncatingIfNeeded: v_value32)
        let v_call8: Int64 = try port_calloc(v_conv7, 8)
        let v_partbooks: Int64 = try displaced(v_call, 32)
        try store(v_partbooks, Int64(v_call8))
        (v_acc_0, v_maxstage_0, v_j_0) = (0, 0, 0)
        loop1: while true {
            let v_parts9: Int64 = try displaced(v_call, 8)
            let v_value48: Int32 = try load(v_parts9, Int32.self)
            let v_cmp: Bool = v_j_0 < v_value48
            if v_cmp {
                let v_secondstages: Int64 = try displaced(v_vr, 32)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_secondstages, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value56: Int32 = try load(v_arrayidx, Int32.self)
                v_call11 = try port_ov_ilog(v_value56)
                let v_tobool: Bool = v_call11 != 0
                if v_tobool {
                    let v_cmp12: Bool = v_call11 > v_maxstage_0
                    v_spec_select = v_cmp12 ? v_call11 : v_maxstage_0
                    let v_conv15: Int64 = Int64(truncatingIfNeeded: v_call11)
                    let v_call16: Int64 = try port_calloc(v_conv15, 8)
                    let v_partbooks17: Int64 = try displaced(v_call, 32)
                    let v_value67: Int64 = try load(v_partbooks17, Int64.self)
                    let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx19: Int64 = try displaced(v_value67, addOffset(0, scaled(Int64(v_idxprom18), 8)))
                    try store(v_arrayidx19, Int64(v_call16))
                    (v_acc_1, v_k_0) = (v_acc_0, 0)
                    loop4: while true {
                        let v_cmp21: Bool = v_k_0 < v_call11
                        if v_cmp21 {
                            let v_secondstages24: Int64 = try displaced(v_vr, 32)
                            let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_j_0)
                            let v_arrayidx26: Int64 = try displaced(v_secondstages24, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                            let v_value84: Int32 = try load(v_arrayidx26, Int32.self)
                            let v_shl: Int32 = 1 << v_k_0
                            let v_and: Int32 = v_value84 & v_shl
                            let v_tobool27: Bool = v_and != 0
                            if v_tobool27 {
                                let v_fullbooks29: Int64 = try displaced(v_value7, 4904)
                                let v_value91: Int64 = try load(v_fullbooks29, Int64.self)
                                let v_booklist: Int64 = try displaced(v_vr, 288)
                                v_inc = v_acc_1 &+ 1
                                let v_idxprom30: Int64 = Int64(truncatingIfNeeded: v_acc_1)
                                let v_arrayidx31: Int64 = try displaced(v_booklist, addOffset(0, scaled(Int64(v_idxprom30), 4)))
                                let v_value96: Int32 = try load(v_arrayidx31, Int32.self)
                                let v_idx_ext32: Int64 = Int64(truncatingIfNeeded: v_value96)
                                let v_add_ptr33: Int64 = try displaced(v_value91, addOffset(0, scaled(Int64(v_idx_ext32), 96)))
                                let v_partbooks34: Int64 = try displaced(v_call, 32)
                                let v_value100: Int64 = try load(v_partbooks34, Int64.self)
                                let v_idxprom35: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                let v_arrayidx36: Int64 = try displaced(v_value100, addOffset(0, scaled(Int64(v_idxprom35), 8)))
                                let v_value103: Int64 = try load(v_arrayidx36, Int64.self)
                                let v_idxprom37: Int64 = Int64(truncatingIfNeeded: v_k_0)
                                let v_arrayidx38: Int64 = try displaced(v_value103, addOffset(0, scaled(Int64(v_idxprom37), 8)))
                                try store(v_arrayidx38, Int64(v_add_ptr33))
                                v_acc_2 = v_inc
                            } else {
                                v_acc_2 = v_acc_1
                            }
                            v_inc40 = v_k_0 &+ 1
                            (v_acc_1, v_k_0) = (v_acc_2, v_inc40)
                            continue loop4
                        } else {
                            (v_acc_3, v_maxstage_2) = (v_acc_1, v_spec_select)
                            break loop4
                        }
                    }
                } else {
                    (v_acc_3, v_maxstage_2) = (v_acc_0, v_maxstage_0)
                }
                v_inc43 = v_j_0 &+ 1
                (v_acc_0, v_maxstage_0, v_j_0) = (v_acc_3, v_maxstage_2, v_inc43)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_partvals: Int64 = try displaced(v_call, 40)
        try store(v_partvals, Int32(1))
        v_j_1 = 0
        loop10: while true {
            let v_cmp46: Bool = v_j_1 < v_conv
            if v_cmp46 {
                let v_parts49: Int64 = try displaced(v_call, 8)
                let v_value121: Int32 = try load(v_parts49, Int32.self)
                let v_partvals50: Int64 = try displaced(v_call, 40)
                let v_value123: Int32 = try load(v_partvals50, Int32.self)
                let v_mul: Int32 = v_value123 &* v_value121
                try store(v_partvals50, Int32(v_mul))
                v_inc52 = v_j_1 &+ 1
                v_j_1 = v_inc52
                continue loop10
            } else {
                break loop10
            }
        }
        let v_stages54: Int64 = try displaced(v_call, 12)
        try store(v_stages54, Int32(v_maxstage_0))
        let v_partvals55: Int64 = try displaced(v_call, 40)
        let v_value130: Int32 = try load(v_partvals55, Int32.self)
        let v_conv56: Int64 = Int64(truncatingIfNeeded: v_value130)
        let v_mul57: Int64 = v_conv56 &* 8
        let v_call58: Int64 = try port_malloc(v_mul57)
        let v_decodemap: Int64 = try displaced(v_call, 48)
        try store(v_decodemap, Int64(v_call58))
        v_j_2 = 0
        loop13: while true {
            let v_partvals60: Int64 = try displaced(v_call, 40)
            let v_value143: Int32 = try load(v_partvals60, Int32.self)
            let v_cmp61: Bool = v_j_2 < v_value143
            if v_cmp61 {
                v_conv64 = Int64(truncatingIfNeeded: v_j_2)
                let v_partvals65: Int64 = try displaced(v_call, 40)
                let v_value150: Int32 = try load(v_partvals65, Int32.self)
                let v_parts66: Int64 = try displaced(v_call, 8)
                let v_value152: Int32 = try load(v_parts66, Int32.self)
                let v_div: Int32 = try signedDivision(v_value150, v_value152, remainder: false)
                v_conv67 = Int64(truncatingIfNeeded: v_div)
                let v_conv68: Int64 = Int64(truncatingIfNeeded: v_conv)
                let v_mul69: Int64 = v_conv68 &* 4
                let v_call70: Int64 = try port_malloc(v_mul69)
                let v_decodemap71: Int64 = try displaced(v_call, 48)
                let v_value159: Int64 = try load(v_decodemap71, Int64.self)
                let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx73: Int64 = try displaced(v_value159, addOffset(0, scaled(Int64(v_idxprom72), 8)))
                try store(v_arrayidx73, Int64(v_call70))
                (v_k_1, v_val_0, v_mult_0) = (0, v_conv64, v_conv67)
                loop15: while true {
                    let v_cmp75: Bool = v_k_1 < v_conv
                    if v_cmp75 {
                        let v_div78: Int64 = try signedDivision(v_val_0, v_mult_0, remainder: false)
                        let v_mul79: Int64 = v_div78 &* v_mult_0
                        v_sub = v_val_0 &- v_mul79
                        let v_parts80: Int64 = try displaced(v_call, 8)
                        let v_value177: Int32 = try load(v_parts80, Int32.self)
                        let v_conv81: Int64 = Int64(truncatingIfNeeded: v_value177)
                        v_div82 = try signedDivision(v_mult_0, v_conv81, remainder: false)
                        let v_conv83: Int32 = Int32(truncatingIfNeeded: v_div78)
                        let v_decodemap84: Int64 = try displaced(v_call, 48)
                        let v_value181: Int64 = try load(v_decodemap84, Int64.self)
                        let v_idxprom85: Int64 = Int64(truncatingIfNeeded: v_j_2)
                        let v_arrayidx86: Int64 = try displaced(v_value181, addOffset(0, scaled(Int64(v_idxprom85), 8)))
                        let v_value184: Int64 = try load(v_arrayidx86, Int64.self)
                        let v_idxprom87: Int64 = Int64(truncatingIfNeeded: v_k_1)
                        let v_arrayidx88: Int64 = try displaced(v_value184, addOffset(0, scaled(Int64(v_idxprom87), 4)))
                        try store(v_arrayidx88, Int32(v_conv83))
                        v_inc90 = v_k_1 &+ 1
                        (v_k_1, v_val_0, v_mult_0) = (v_inc90, v_sub, v_div82)
                        continue loop15
                    } else {
                        break loop15
                    }
                }
                v_inc93 = v_j_2 &+ 1
                v_j_2 = v_inc93
                continue loop13
            } else {
                break loop13
            }
        }
        return v_call
    }

    func port_res0_pack(_ v_vr: Int64, _ v_opb: Int64) throws -> Void {
        var v_acc_0: Int32 = 0
        var v_add: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc32: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        let v_begin: Int64 = try displaced(v_vr, 0)
        let v_value3: Int64 = try load(v_begin, Int64.self)
        try port_oggpack_write(v_opb, v_value3, 24)
        let v_end: Int64 = try displaced(v_vr, 8)
        let v_value7: Int64 = try load(v_end, Int64.self)
        try port_oggpack_write(v_opb, v_value7, 24)
        let v_grouping: Int64 = try displaced(v_vr, 16)
        let v_value10: Int32 = try load(v_grouping, Int32.self)
        let v_sub: Int32 = v_value10 &- 1
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_sub)
        try port_oggpack_write(v_opb, v_conv, 24)
        let v_partitions: Int64 = try displaced(v_vr, 20)
        let v_value15: Int32 = try load(v_partitions, Int32.self)
        let v_sub1: Int32 = v_value15 &- 1
        let v_conv2: Int64 = Int64(truncatingIfNeeded: v_sub1)
        try port_oggpack_write(v_opb, v_conv2, 6)
        let v_groupbook: Int64 = try displaced(v_vr, 28)
        let v_value20: Int32 = try load(v_groupbook, Int32.self)
        let v_conv3: Int64 = Int64(truncatingIfNeeded: v_value20)
        try port_oggpack_write(v_opb, v_conv3, 8)
        (v_j_0, v_acc_0) = (0, 0)
        loop1: while true {
            let v_partitions4: Int64 = try displaced(v_vr, 20)
            let v_value32: Int32 = try load(v_partitions4, Int32.self)
            let v_cmp: Bool = v_j_0 < v_value32
            if v_cmp {
                let v_secondstages: Int64 = try displaced(v_vr, 32)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_secondstages, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value40: Int32 = try load(v_arrayidx, Int32.self)
                let v_call: Int32 = try port_ov_ilog(v_value40)
                let v_cmp6: Bool = v_call > 3
                if v_cmp6 {
                    let v_secondstages8: Int64 = try displaced(v_vr, 32)
                    let v_idxprom9: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx10: Int64 = try displaced(v_secondstages8, addOffset(0, scaled(Int64(v_idxprom9), 4)))
                    let v_value50: Int32 = try load(v_arrayidx10, Int32.self)
                    let v_conv11: Int64 = Int64(truncatingIfNeeded: v_value50)
                    try port_oggpack_write(v_opb, v_conv11, 3)
                    try port_oggpack_write(v_opb, 1, 1)
                    let v_secondstages12: Int64 = try displaced(v_vr, 32)
                    let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx14: Int64 = try displaced(v_secondstages12, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                    let v_value57: Int32 = try load(v_arrayidx14, Int32.self)
                    let v_shr: Int32 = v_value57 >> 3
                    let v_conv15: Int64 = Int64(truncatingIfNeeded: v_shr)
                    try port_oggpack_write(v_opb, v_conv15, 5)
                } else {
                    let v_secondstages16: Int64 = try displaced(v_vr, 32)
                    let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_j_0)
                    let v_arrayidx18: Int64 = try displaced(v_secondstages16, addOffset(0, scaled(Int64(v_idxprom17), 4)))
                    let v_value65: Int32 = try load(v_arrayidx18, Int32.self)
                    let v_conv19: Int64 = Int64(truncatingIfNeeded: v_value65)
                    try port_oggpack_write(v_opb, v_conv19, 4)
                }
                let v_secondstages20: Int64 = try displaced(v_vr, 32)
                let v_idxprom21: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx22: Int64 = try displaced(v_secondstages20, addOffset(0, scaled(Int64(v_idxprom21), 4)))
                let v_value72: Int32 = try load(v_arrayidx22, Int32.self)
                let v_call23: Int32 = try port_icount(v_value72)
                v_add = v_acc_0 &+ v_call23
                v_inc = v_j_0 &+ 1
                (v_j_0, v_acc_0) = (v_inc, v_add)
                continue loop1
            } else {
                v_j_1 = 0
                break loop1
            }
        }
        loop6: while true {
            let v_cmp25: Bool = v_j_1 < v_acc_0
            if v_cmp25 {
                let v_booklist: Int64 = try displaced(v_vr, 288)
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx29: Int64 = try displaced(v_booklist, addOffset(0, scaled(Int64(v_idxprom28), 4)))
                let v_value85: Int32 = try load(v_arrayidx29, Int32.self)
                let v_conv30: Int64 = Int64(truncatingIfNeeded: v_value85)
                try port_oggpack_write(v_opb, v_conv30, 8)
                v_inc32 = v_j_1 &+ 1
                v_j_1 = v_inc32
                continue loop6
            } else {
                break loop6
            }
        }
        return
    }

    func port_res0_unpack(_ v_vi: Int64, _ v_opb: Int64) throws -> Int64 {
        var v_acc_0: Int32 = 0
        var v_add31: Int32 = 0
        var v_call: Int64 = 0
        var v_cascade_0: Int32 = 0
        var v_conv15: Int32 = 0
        var v_conv17: Int32 = 0
        var v_conv24: Int32 = 0
        var v_conv37: Int32 = 0
        var v_conv81: Int32 = 0
        var v_conv87: Int32 = 0
        var v_dec: Int32 = 0
        var v_dim_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc45: Int32 = 0
        var v_inc74: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_mul: Int32 = 0
        var v_or: Int32 = 0
        var v_partvals_0: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_value5: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_call = try port_calloc(1, 2848)
                let v_codec_setup: Int64 = try displaced(v_vi, 48)
                v_value5 = try load(v_codec_setup, Int64.self)
                let v_call1: Int64 = try port_oggpack_read(v_opb, 24)
                let v_begin: Int64 = try displaced(v_call, 0)
                try store(v_begin, Int64(v_call1))
                let v_call2: Int64 = try port_oggpack_read(v_opb, 24)
                let v_end: Int64 = try displaced(v_call, 8)
                try store(v_end, Int64(v_call2))
                let v_call3: Int64 = try port_oggpack_read(v_opb, 24)
                let v_add: Int64 = v_call3 &+ 1
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_add)
                let v_grouping: Int64 = try displaced(v_call, 16)
                try store(v_grouping, Int32(v_conv))
                let v_call4: Int64 = try port_oggpack_read(v_opb, 6)
                let v_add5: Int64 = v_call4 &+ 1
                let v_conv6: Int32 = Int32(truncatingIfNeeded: v_add5)
                let v_partitions: Int64 = try displaced(v_call, 20)
                try store(v_partitions, Int32(v_conv6))
                let v_call7: Int64 = try port_oggpack_read(v_opb, 8)
                let v_conv8: Int32 = Int32(truncatingIfNeeded: v_call7)
                let v_groupbook: Int64 = try displaced(v_call, 28)
                try store(v_groupbook, Int32(v_conv8))
                let v_groupbook9: Int64 = try displaced(v_call, 28)
                let v_value28: Int32 = try load(v_groupbook9, Int32.self)
                let v_cmp: Bool = v_value28 < 0
                if v_cmp {
                    block = 20
                    continue
                }
                (v_acc_0, v_j_0) = (0, 0)
                block = 1
                continue
            case 1: // for.cond
                let v_partitions11: Int64 = try displaced(v_call, 20)
                let v_value40: Int32 = try load(v_partitions11, Int32.self)
                let v_cmp12: Bool = v_j_0 < v_value40
                if v_cmp12 {
                    block = 2
                    continue
                }
                v_j_1 = 0
                block = 7
                continue
            case 2: // for.body
                let v_call14: Int64 = try port_oggpack_read(v_opb, 3)
                v_conv15 = Int32(truncatingIfNeeded: v_call14)
                let v_call16: Int64 = try port_oggpack_read(v_opb, 1)
                v_conv17 = Int32(truncatingIfNeeded: v_call16)
                let v_cmp18: Bool = v_conv17 < 0
                if v_cmp18 {
                    block = 20
                    continue
                }
                block = 3
                continue
            case 3: // if.end21
                let v_tobool: Bool = v_conv17 != 0
                if v_tobool {
                    block = 4
                    continue
                }
                v_cascade_0 = v_conv15
                block = 6
                continue
            case 4: // if.then22
                let v_call23: Int64 = try port_oggpack_read(v_opb, 5)
                v_conv24 = Int32(truncatingIfNeeded: v_call23)
                let v_cmp25: Bool = v_conv24 < 0
                if v_cmp25 {
                    block = 20
                    continue
                }
                block = 5
                continue
            case 5: // if.end28
                let v_shl: Int32 = v_conv24 << 3
                v_or = v_conv15 | v_shl
                v_cascade_0 = v_or
                block = 6
                continue
            case 6: // if.end29
                let v_secondstages: Int64 = try displaced(v_call, 32)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_secondstages, addOffset(0, scaled(Int64(v_idxprom), 4)))
                try store(v_arrayidx, Int32(v_cascade_0))
                let v_call30: Int32 = try port_icount(v_cascade_0)
                v_add31 = v_acc_0 &+ v_call30
                v_inc = v_j_0 &+ 1
                (v_acc_0, v_j_0) = (v_add31, v_inc)
                block = 1
                continue
            case 7: // for.cond32
                let v_cmp33: Bool = v_j_1 < v_acc_0
                if v_cmp33 {
                    block = 8
                    continue
                }
                block = 10
                continue
            case 8: // for.body35
                let v_call36: Int64 = try port_oggpack_read(v_opb, 8)
                v_conv37 = Int32(truncatingIfNeeded: v_call36)
                let v_cmp38: Bool = v_conv37 < 0
                if v_cmp38 {
                    block = 20
                    continue
                }
                block = 9
                continue
            case 9: // if.end41
                let v_booklist: Int64 = try displaced(v_call, 288)
                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx43: Int64 = try displaced(v_booklist, addOffset(0, scaled(Int64(v_idxprom42), 4)))
                try store(v_arrayidx43, Int32(v_conv37))
                v_inc45 = v_j_1 &+ 1
                v_j_1 = v_inc45
                block = 7
                continue
            case 10: // for.end46
                let v_groupbook47: Int64 = try displaced(v_call, 28)
                let v_value88: Int32 = try load(v_groupbook47, Int32.self)
                let v_books: Int64 = try displaced(v_value5, 32)
                let v_value90: Int32 = try load(v_books, Int32.self)
                let v_cmp48: Bool = v_value88 >= v_value90
                if v_cmp48 {
                    block = 20
                    continue
                }
                v_j_2 = 0
                block = 11
                continue
            case 11: // for.cond52
                let v_cmp53: Bool = v_j_2 < v_acc_0
                if v_cmp53 {
                    block = 12
                    continue
                }
                block = 15
                continue
            case 12: // for.body55
                let v_booklist56: Int64 = try displaced(v_call, 288)
                let v_idxprom57: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx58: Int64 = try displaced(v_booklist56, addOffset(0, scaled(Int64(v_idxprom57), 4)))
                let v_value104: Int32 = try load(v_arrayidx58, Int32.self)
                let v_books59: Int64 = try displaced(v_value5, 32)
                let v_value106: Int32 = try load(v_books59, Int32.self)
                let v_cmp60: Bool = v_value104 >= v_value106
                if v_cmp60 {
                    block = 20
                    continue
                }
                block = 13
                continue
            case 13: // if.end63
                let v_book_param: Int64 = try displaced(v_value5, 2856)
                let v_booklist64: Int64 = try displaced(v_call, 288)
                let v_idxprom65: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx66: Int64 = try displaced(v_booklist64, addOffset(0, scaled(Int64(v_idxprom65), 4)))
                let v_value114: Int32 = try load(v_arrayidx66, Int32.self)
                let v_idxprom67: Int64 = Int64(truncatingIfNeeded: v_value114)
                let v_arrayidx68: Int64 = try displaced(v_book_param, addOffset(0, scaled(Int64(v_idxprom67), 8)))
                let v_value117: Int64 = try load(v_arrayidx68, Int64.self)
                let v_maptype: Int64 = try displaced(v_value117, 24)
                let v_value119: Int32 = try load(v_maptype, Int32.self)
                let v_cmp69: Bool = v_value119 == 0
                if v_cmp69 {
                    block = 20
                    continue
                }
                block = 14
                continue
            case 14: // for.inc73
                v_inc74 = v_j_2 &+ 1
                v_j_2 = v_inc74
                block = 11
                continue
            case 15: // for.end75
                let v_book_param76: Int64 = try displaced(v_value5, 2856)
                let v_groupbook77: Int64 = try displaced(v_call, 28)
                let v_value125: Int32 = try load(v_groupbook77, Int32.self)
                let v_idxprom78: Int64 = Int64(truncatingIfNeeded: v_value125)
                let v_arrayidx79: Int64 = try displaced(v_book_param76, addOffset(0, scaled(Int64(v_idxprom78), 8)))
                let v_value128: Int64 = try load(v_arrayidx79, Int64.self)
                let v_entries80: Int64 = try displaced(v_value128, 8)
                let v_value130: Int64 = try load(v_entries80, Int64.self)
                v_conv81 = Int32(truncatingIfNeeded: v_value130)
                let v_book_param82: Int64 = try displaced(v_value5, 2856)
                let v_groupbook83: Int64 = try displaced(v_call, 28)
                let v_value134: Int32 = try load(v_groupbook83, Int32.self)
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_value134)
                let v_arrayidx85: Int64 = try displaced(v_book_param82, addOffset(0, scaled(Int64(v_idxprom84), 8)))
                let v_value137: Int64 = try load(v_arrayidx85, Int64.self)
                let v_dim86: Int64 = try displaced(v_value137, 0)
                let v_value139: Int64 = try load(v_dim86, Int64.self)
                v_conv87 = Int32(truncatingIfNeeded: v_value139)
                let v_cmp88: Bool = v_conv87 < 1
                if v_cmp88 {
                    block = 20
                    continue
                }
                (v_dim_0, v_partvals_0) = (v_conv87, 1)
                block = 16
                continue
            case 16: // while.cond
                let v_cmp92: Bool = v_dim_0 > 0
                if v_cmp92 {
                    block = 17
                    continue
                }
                block = 19
                continue
            case 17: // while.body
                let v_partitions94: Int64 = try displaced(v_call, 20)
                let v_value154: Int32 = try load(v_partitions94, Int32.self)
                v_mul = v_partvals_0 &* v_value154
                let v_cmp95: Bool = v_mul > v_conv81
                if v_cmp95 {
                    block = 20
                    continue
                }
                block = 18
                continue
            case 18: // if.end98
                v_dec = v_dim_0 &+ -1
                (v_dim_0, v_partvals_0) = (v_dec, v_mul)
                block = 16
                continue
            case 19: // while.end
                let v_partvals99: Int64 = try displaced(v_call, 24)
                try store(v_partvals99, Int32(v_partvals_0))
                v_retval_0 = v_call
                block = 21
                continue
            case 20: // errout
                try port_res0_free_info(v_call)
                v_retval_0 = 0
                block = 21
                continue
            case 21: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port_res1_class(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_nonzero: Int64, _ v_ch: Int32) throws -> Int64 {
        var v_call: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc5: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_used_0: Int32 = 0
        var v_used_1: Int32 = 0
        (v_i_0, v_used_0) = (0, 0)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_ch
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value19: Int32 = try load(v_arrayidx, Int32.self)
                let v_tobool: Bool = v_value19 != 0
                if v_tobool {
                    let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx2: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom1), 8)))
                    let v_value25: Int64 = try load(v_arrayidx2, Int64.self)
                    v_inc = v_used_0 &+ 1
                    let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_used_0)
                    let v_arrayidx4: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom3), 8)))
                    try store(v_arrayidx4, Int64(v_value25))
                    v_used_1 = v_inc
                } else {
                    v_used_1 = v_used_0
                }
                v_inc5 = v_i_0 &+ 1
                (v_i_0, v_used_0) = (v_inc5, v_used_1)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_tobool6: Bool = v_used_0 != 0
        if v_tobool6 {
            v_call = try port__01class(v_vb, v_vl, v_in, v_used_0)
            v_retval_0 = v_call
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_res1_forward(_ v_opb: Int64, _ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_nonzero: Int64, _ v_ch: Int32, _ v_partword: Int64, _ v_submap: Int32) throws -> Int32 {
        var v_call: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc5: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_used_0: Int32 = 0
        var v_used_1: Int32 = 0
        (v_i_0, v_used_0) = (0, 0)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_ch
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value22: Int32 = try load(v_arrayidx, Int32.self)
                let v_tobool: Bool = v_value22 != 0
                if v_tobool {
                    let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx2: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom1), 8)))
                    let v_value28: Int64 = try load(v_arrayidx2, Int64.self)
                    v_inc = v_used_0 &+ 1
                    let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_used_0)
                    let v_arrayidx4: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom3), 8)))
                    try store(v_arrayidx4, Int64(v_value28))
                    v_used_1 = v_inc
                } else {
                    v_used_1 = v_used_0
                }
                v_inc5 = v_i_0 &+ 1
                (v_i_0, v_used_0) = (v_inc5, v_used_1)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_tobool6: Bool = v_used_0 != 0
        if v_tobool6 {
            v_call = try port__01forward(v_opb, v_vl, v_in, v_used_0, v_partword, -100)
            v_retval_0 = v_call
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_res1_inverse(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_nonzero: Int64, _ v_ch: Int32) throws -> Int32 {
        var v_call: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc5: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_used_0: Int32 = 0
        var v_used_1: Int32 = 0
        (v_i_0, v_used_0) = (0, 0)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_ch
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value19: Int32 = try load(v_arrayidx, Int32.self)
                let v_tobool: Bool = v_value19 != 0
                if v_tobool {
                    let v_idxprom1: Int64 = Int64(truncatingIfNeeded: v_i_0)
                    let v_arrayidx2: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom1), 8)))
                    let v_value25: Int64 = try load(v_arrayidx2, Int64.self)
                    v_inc = v_used_0 &+ 1
                    let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_used_0)
                    let v_arrayidx4: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_idxprom3), 8)))
                    try store(v_arrayidx4, Int64(v_value25))
                    v_used_1 = v_inc
                } else {
                    v_used_1 = v_used_0
                }
                v_inc5 = v_i_0 &+ 1
                (v_i_0, v_used_0) = (v_inc5, v_used_1)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_tobool6: Bool = v_used_0 != 0
        if v_tobool6 {
            v_call = try port__01inverse(v_vb, v_vl, v_in, v_used_0, -144)
            v_retval_0 = v_call
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_res2_class(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_nonzero: Int64, _ v_ch: Int32) throws -> Int64 {
        var v_call: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc1: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_spec_select: Int32 = 0
        var v_used_0: Int32 = 0
        (v_i_0, v_used_0) = (0, 0)
        loop1: while true {
            let v_cmp: Bool = v_i_0 < v_ch
            if v_cmp {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value18: Int32 = try load(v_arrayidx, Int32.self)
                let v_tobool: Bool = v_value18 != 0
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
            v_call = try classifyInterleavedResidue(v_vb, v_vl, v_in, v_ch)
            v_retval_0 = v_call
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_res2_forward(_ v_opb: Int64, _ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_nonzero: Int64, _ v_ch: Int32, _ v_partword: Int64, _ v_submap: Int32) throws -> Int32 {
        if let result = try forwardInterleavedResidue(v_opb, v_vb, v_vl, v_in, v_nonzero, v_ch, v_partword) { return result }
        var v_add: Int64 = 0
        var v_call19: Int32 = 0
        var v_conv: Int64 = 0
        var v_i_0: Int64 = 0
        var v_inc12: Int64 = 0
        var v_inc15: Int64 = 0
        var v_j_0: Int64 = 0
        var v_k_0: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_spec_select: Int64 = 0
        var v_used_0: Int64 = 0
        var v_value33: Int64 = 0
        var v_work: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_work = try allocate(scaled(Int64(1), 8))
        stack.append(v_work)
        let v_pcmend: Int64 = try displaced(v_vb, 72)
        let v_value10: Int32 = try load(v_pcmend, Int32.self)
        let v_div: Int32 = try signedDivision(v_value10, 2, remainder: false)
        v_conv = Int64(truncatingIfNeeded: v_div)
        let v_conv1: Int64 = Int64(truncatingIfNeeded: v_ch)
        let v_mul: Int64 = v_conv1 &* v_conv
        let v_mul2: Int64 = v_mul &* 4
        let v_call: Int64 = try port__vorbis_block_alloc(v_vb, v_mul2)
        try store(v_work, Int64(v_call))
        (v_i_0, v_used_0) = (0, 0)
        loop1: while true {
            let v_conv3: Int64 = Int64(truncatingIfNeeded: v_ch)
            let v_cmp: Bool = v_i_0 < v_conv3
            if v_cmp {
                let v_arrayidx: Int64 = try displaced(v_in, addOffset(0, scaled(Int64(v_i_0), 8)))
                v_value33 = try load(v_arrayidx, Int64.self)
                let v_arrayidx5: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value35: Int32 = try load(v_arrayidx5, Int32.self)
                let v_tobool: Bool = v_value35 != 0
                let v_inc: Int64 = v_used_0 &+ 1
                v_spec_select = v_tobool ? v_inc : v_used_0
                (v_j_0, v_k_0) = (0, v_i_0)
                loop3: while true {
                    let v_cmp7: Bool = v_j_0 < v_conv
                    if v_cmp7 {
                        let v_arrayidx10: Int64 = try displaced(v_value33, addOffset(0, scaled(Int64(v_j_0), 4)))
                        let v_value48: Int32 = try load(v_arrayidx10, Int32.self)
                        let v_value49: Int64 = try load(v_work, Int64.self)
                        let v_arrayidx11: Int64 = try displaced(v_value49, addOffset(0, scaled(Int64(v_k_0), 4)))
                        try store(v_arrayidx11, Int32(v_value48))
                        v_inc12 = v_j_0 &+ 1
                        let v_conv13: Int64 = Int64(truncatingIfNeeded: v_ch)
                        v_add = v_k_0 &+ v_conv13
                        (v_j_0, v_k_0) = (v_inc12, v_add)
                        continue loop3
                    } else {
                        break loop3
                    }
                }
                v_inc15 = v_i_0 &+ 1
                (v_i_0, v_used_0) = (v_inc15, v_spec_select)
                continue loop1
            } else {
                break loop1
            }
        }
        let v_tobool17: Bool = v_used_0 != 0
        if v_tobool17 {
            v_call19 = try port__01forward(v_opb, v_vl, v_work, 1, v_partword, -100)
            v_retval_0 = v_call19
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    func port_res2_inverse(_ v_vb: Int64, _ v_vl: Int64, _ v_in: Int64, _ v_nonzero: Int64, _ v_ch: Int32) throws -> Int32 {
        var v_call: Int64 = 0
        var v_cond: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv40: Int32 = 0
        var v_conv6: Int64 = 0
        var v_conv9: Int32 = 0
        var v_div: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc90: Int64 = 0
        var v_inc91: Int64 = 0
        var v_inc94: Int64 = 0
        var v_inc97: Int64 = 0
        var v_k_0: Int64 = 0
        var v_l_0: Int64 = 0
        var v_s_0: Int64 = 0
        var v_shr: Int32 = 0
        var v_value154: Int64 = 0
        var v_value27: Int64 = 0
        var v_value6: Int64 = 0
        var v_value8: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_info1: Int64 = try displaced(v_vl, 0)
                v_value6 = try load(v_info1, Int64.self)
                let v_grouping: Int64 = try displaced(v_value6, 16)
                v_value8 = try load(v_grouping, Int32.self)
                let v_phrasebook: Int64 = try displaced(v_vl, 24)
                let v_value10: Int64 = try load(v_phrasebook, Int64.self)
                let v_dim: Int64 = try displaced(v_value10, 0)
                let v_value12: Int64 = try load(v_dim, Int64.self)
                v_conv = Int32(truncatingIfNeeded: v_value12)
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                let v_value15: Int32 = try load(v_pcmend, Int32.self)
                let v_mul: Int32 = v_value15 &* v_ch
                v_shr = v_mul >> 1
                let v_end2: Int64 = try displaced(v_value6, 8)
                let v_value19: Int64 = try load(v_end2, Int64.self)
                let v_conv3: Int64 = Int64(truncatingIfNeeded: v_shr)
                let v_cmp: Bool = v_value19 < v_conv3
                if v_cmp {
                    block = 1
                    continue
                }
                block = 2
                continue
            case 1: // cond.true
                let v_end5: Int64 = try displaced(v_value6, 8)
                v_value27 = try load(v_end5, Int64.self)
                v_cond = v_value27
                block = 3
                continue
            case 2: // cond.false
                v_conv6 = Int64(truncatingIfNeeded: v_shr)
                v_cond = v_conv6
                block = 3
                continue
            case 3: // cond.end
                let v_conv7: Int32 = Int32(truncatingIfNeeded: v_cond)
                let v_conv8: Int64 = Int64(truncatingIfNeeded: v_conv7)
                let v_begin: Int64 = try displaced(v_value6, 0)
                let v_value36: Int64 = try load(v_begin, Int64.self)
                let v_sub: Int64 = v_conv8 &- v_value36
                v_conv9 = Int32(truncatingIfNeeded: v_sub)
                let v_cmp10: Bool = v_conv9 > 0
                if v_cmp10 {
                    block = 4
                    continue
                }
                block = 23
                continue
            case 4: // if.then
                v_div = try signedDivision(v_conv9, v_value8, remainder: false)
                let v_add: Int32 = v_div &+ v_conv
                let v_sub12: Int32 = v_add &- 1
                let v_div13: Int32 = try signedDivision(v_sub12, v_conv, remainder: false)
                let v_conv14: Int64 = Int64(truncatingIfNeeded: v_div13)
                let v_mul15: Int64 = v_conv14 &* 8
                v_call = try port__vorbis_block_alloc(v_vb, v_mul15)
                v_i_0 = 0
                block = 5
                continue
            case 5: // for.cond
                let v_conv16: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp17: Bool = v_i_0 < v_conv16
                if v_cmp17 {
                    block = 6
                    continue
                }
                block = 8
                continue
            case 6: // for.body
                let v_arrayidx: Int64 = try displaced(v_nonzero, addOffset(0, scaled(Int64(v_i_0), 4)))
                let v_value62: Int32 = try load(v_arrayidx, Int32.self)
                let v_tobool: Bool = v_value62 != 0
                if v_tobool {
                    block = 8
                    continue
                }
                block = 7
                continue
            case 7: // for.inc
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 5
                continue
            case 8: // for.end
                let v_conv20: Int64 = Int64(truncatingIfNeeded: v_ch)
                let v_cmp21: Bool = v_i_0 == v_conv20
                if v_cmp21 {
                    block = 23
                    continue
                }
                v_s_0 = 0
                block = 9
                continue
            case 9: // for.cond25
                let v_stages: Int64 = try displaced(v_vl, 12)
                let v_value74: Int32 = try load(v_stages, Int32.self)
                let v_conv26: Int64 = Int64(truncatingIfNeeded: v_value74)
                let v_cmp27: Bool = v_s_0 < v_conv26
                if v_cmp27 {
                    (v_l_0, v_i_1) = (0, 0)
                    block = 10
                    continue
                }
                block = 23
                continue
            case 10: // for.cond30
                let v_conv31: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_cmp32: Bool = v_i_1 < v_conv31
                if v_cmp32 {
                    block = 11
                    continue
                }
                block = 22
                continue
            case 11: // for.body34
                let v_cmp35: Bool = v_s_0 == 0
                if v_cmp35 {
                    block = 12
                    continue
                }
                block = 15
                continue
            case 12: // if.then37
                let v_phrasebook38: Int64 = try displaced(v_vl, 24)
                let v_value93: Int64 = try load(v_phrasebook38, Int64.self)
                let v_opb: Int64 = try displaced(v_vb, 8)
                let v_call39: Int64 = try port_vorbis_book_decode(v_value93, v_opb)
                v_conv40 = Int32(truncatingIfNeeded: v_call39)
                let v_cmp41: Bool = v_conv40 == -1
                if v_cmp41 {
                    block = 23
                    continue
                }
                block = 13
                continue
            case 13: // lor.lhs.false
                let v_partvals43: Int64 = try displaced(v_value6, 24)
                let v_value102: Int32 = try load(v_partvals43, Int32.self)
                let v_cmp44: Bool = v_conv40 >= v_value102
                if v_cmp44 {
                    block = 23
                    continue
                }
                block = 14
                continue
            case 14: // if.end47
                let v_decodemap: Int64 = try displaced(v_vl, 48)
                let v_value107: Int64 = try load(v_decodemap, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv40)
                let v_arrayidx48: Int64 = try displaced(v_value107, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value110: Int64 = try load(v_arrayidx48, Int64.self)
                let v_arrayidx49: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_l_0), 8)))
                try store(v_arrayidx49, Int64(v_value110))
                let v_arrayidx50: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_l_0), 8)))
                let v_value114: Int64 = try load(v_arrayidx50, Int64.self)
                let v_cmp51: Bool = v_value114 == 0
                if v_cmp51 {
                    block = 23
                    continue
                }
                block = 15
                continue
            case 15: // if.end55
                (v_k_0, v_i_2) = (0, v_i_1)
                block = 16
                continue
            case 16: // for.cond56
                let v_conv57: Int64 = Int64(truncatingIfNeeded: v_conv)
                let v_cmp58: Bool = v_k_0 < v_conv57
                let v_conv60: Int64 = Int64(truncatingIfNeeded: v_div)
                let v_cmp61: Bool = v_i_2 < v_conv60
                let v_value127: Bool = v_cmp58 ? v_cmp61 : false
                if v_value127 {
                    block = 17
                    continue
                }
                block = 21
                continue
            case 17: // for.body63
                let v_secondstages: Int64 = try displaced(v_value6, 32)
                let v_arrayidx64: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_l_0), 8)))
                let v_value132: Int64 = try load(v_arrayidx64, Int64.self)
                let v_arrayidx65: Int64 = try displaced(v_value132, addOffset(0, scaled(Int64(v_k_0), 4)))
                let v_value134: Int32 = try load(v_arrayidx65, Int32.self)
                let v_idxprom66: Int64 = Int64(truncatingIfNeeded: v_value134)
                let v_arrayidx67: Int64 = try displaced(v_secondstages, addOffset(0, scaled(Int64(v_idxprom66), 4)))
                let v_value137: Int32 = try load(v_arrayidx67, Int32.self)
                let v_sh_prom: Int32 = Int32(truncatingIfNeeded: v_s_0)
                let v_shl: Int32 = 1 << v_sh_prom
                let v_and: Int32 = v_value137 & v_shl
                let v_tobool68: Bool = v_and != 0
                if v_tobool68 {
                    block = 18
                    continue
                }
                block = 20
                continue
            case 18: // if.then69
                let v_partbooks: Int64 = try displaced(v_vl, 32)
                let v_value145: Int64 = try load(v_partbooks, Int64.self)
                let v_arrayidx70: Int64 = try displaced(v_call, addOffset(0, scaled(Int64(v_l_0), 8)))
                let v_value147: Int64 = try load(v_arrayidx70, Int64.self)
                let v_arrayidx71: Int64 = try displaced(v_value147, addOffset(0, scaled(Int64(v_k_0), 4)))
                let v_value149: Int32 = try load(v_arrayidx71, Int32.self)
                let v_idxprom72: Int64 = Int64(truncatingIfNeeded: v_value149)
                let v_arrayidx73: Int64 = try displaced(v_value145, addOffset(0, scaled(Int64(v_idxprom72), 8)))
                let v_value152: Int64 = try load(v_arrayidx73, Int64.self)
                let v_arrayidx74: Int64 = try displaced(v_value152, addOffset(0, scaled(Int64(v_s_0), 8)))
                v_value154 = try load(v_arrayidx74, Int64.self)
                let v_tobool75: Bool = v_value154 != 0
                if v_tobool75 {
                    block = 19
                    continue
                }
                block = 20
                continue
            case 19: // if.then76
                let v_conv77: Int64 = Int64(truncatingIfNeeded: v_value8)
                let v_mul78: Int64 = v_i_2 &* v_conv77
                let v_begin79: Int64 = try displaced(v_value6, 0)
                let v_value161: Int64 = try load(v_begin79, Int64.self)
                let v_add80: Int64 = v_mul78 &+ v_value161
                let v_opb81: Int64 = try displaced(v_vb, 8)
                let v_call82: Int64 = try port_vorbis_book_decodevv_add(v_value154, v_in, v_add80, v_ch, v_opb81, v_value8)
                let v_cmp83: Bool = v_call82 == -1
                if v_cmp83 {
                    block = 23
                    continue
                }
                block = 20
                continue
            case 20: // for.inc89
                v_inc90 = v_k_0 &+ 1
                v_inc91 = v_i_2 &+ 1
                (v_k_0, v_i_2) = (v_inc90, v_inc91)
                block = 16
                continue
            case 21: // for.inc93
                v_inc94 = v_l_0 &+ 1
                (v_l_0, v_i_1) = (v_inc94, v_i_2)
                block = 10
                continue
            case 22: // for.inc96
                v_inc97 = v_s_0 &+ 1
                v_s_0 = v_inc97
                block = 9
                continue
            case 23: // return
                return 0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }
}
