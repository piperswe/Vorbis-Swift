// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/vorbisfile.c
extension Kernel {
    func port__add_serialno(_ v_og: Int64, _ v_serialno_list: Int64, _ v_n: Int64) throws -> Void {
        var v_conv: Int64 = 0
        let v_call: Int32 = try port_ogg_page_serialno(v_og)
        v_conv = Int64(truncatingIfNeeded: v_call)
        let v_value6: Int32 = try load(v_n, Int32.self)
        let v_inc: Int32 = v_value6 &+ 1
        try store(v_n, Int32(v_inc))
        let v_value9: Int64 = try load(v_serialno_list, Int64.self)
        let v_tobool: Bool = v_value9 != 0
        if v_tobool {
            let v_value15: Int64 = try load(v_serialno_list, Int64.self)
            let v_value16: Int32 = try load(v_n, Int32.self)
            let v_conv1: Int64 = Int64(truncatingIfNeeded: v_value16)
            let v_mul: Int64 = 8 &* v_conv1
            let v_call2: Int64 = try port_realloc(v_value15, v_mul)
            try store(v_serialno_list, Int64(v_call2))
        } else {
            let v_call3: Int64 = try port_malloc(8)
            try store(v_serialno_list, Int64(v_call3))
        }
        let v_value28: Int64 = try load(v_serialno_list, Int64.self)
        let v_value29: Int32 = try load(v_n, Int32.self)
        let v_sub: Int32 = v_value29 &- 1
        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_sub)
        let v_arrayidx: Int64 = try displaced(v_value28, addOffset(0, scaled(Int64(v_idxprom), 8)))
        try store(v_arrayidx, Int64(v_conv))
        return
    }

    func port__bisect_forward_serialno(_ v_vf: Int64, _ v_begin: Int64, _ v_searched: Int64, _ v_end: Int64, _ v_endgran: Int64, _ v_endserial: Int32, _ v_currentno_list: Int64, _ v_currentnos: Int32, _ v_m: Int64) throws -> Int32 {
        var v_bisect_0: Int64 = 0
        var v_call115: Int64 = 0
        var v_call4: Int64 = 0
        var v_call76: Int64 = 0
        var v_call97: Int64 = 0
        var v_conv: Int32 = 0
        var v_conv100: Int64 = 0
        var v_conv103: Int32 = 0
        var v_conv106: Int64 = 0
        var v_conv109: Int32 = 0
        var v_conv113: Int32 = 0
        var v_conv119: Int64 = 0
        var v_conv122: Int32 = 0
        var v_conv71: Int64 = 0
        var v_conv74: Int32 = 0
        var v_div: Int64 = 0
        var v_endgran_addr: Int64 = 0
        var v_endsearched_0: Int64 = 0
        var v_endsearched_1: Int64 = 0
        var v_endserial_addr: Int64 = 0
        var v_next_0: Int64 = 0
        var v_next_2: Int64 = 0
        var v_next_serialno_list: Int64 = 0
        var v_next_serialnos: Int64 = 0
        var v_og: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_searched_addr_0: Int64 = 0
        var v_searched_addr_1: Int64 = 0
        var v_searched_addr_2: Int64 = 0
        var v_searched_addr_3: Int64 = 0
        var v_searchgran: Int64 = 0
        var v_spec_select: Int64 = 0
        var v_testserial: Int64 = 0
        var v_value203: Int64 = 0
        var v_value237: Int64 = 0
        var v_vc58: Int64 = 0
        var v_vi57: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_endgran_addr = try allocate(scaled(Int64(1), 8))
                stack.append(v_endgran_addr)
                v_endserial_addr = try allocate(scaled(Int64(1), 4))
                stack.append(v_endserial_addr)
                v_searchgran = try allocate(scaled(Int64(1), 8))
                stack.append(v_searchgran)
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
                v_next_serialno_list = try allocate(scaled(Int64(1), 8))
                stack.append(v_next_serialno_list)
                v_next_serialnos = try allocate(scaled(Int64(1), 4))
                stack.append(v_next_serialnos)
                v_vi57 = try allocate(scaled(Int64(1), 56))
                stack.append(v_vi57)
                v_vc58 = try allocate(scaled(Int64(1), 32))
                stack.append(v_vc58)
                v_testserial = try allocate(scaled(Int64(1), 4))
                stack.append(v_testserial)
                try store(v_endgran_addr, Int64(v_endgran))
                try store(v_endserial_addr, Int32(v_endserial))
                try store(v_searchgran, Int64(-1))
                let v_os: Int64 = try displaced(v_vf, 168)
                let v_serialno1: Int64 = try displaced(v_os, 376)
                let v_value23: Int64 = try load(v_serialno1, Int64.self)
                v_conv = Int32(truncatingIfNeeded: v_value23)
                let v_value25: Int32 = try load(v_endserial_addr, Int32.self)
                let v_conv2: Int64 = Int64(truncatingIfNeeded: v_value25)
                let v_call: Int32 = try port__lookup_serialno(v_conv2, v_currentno_list, v_currentnos)
                let v_tobool: Bool = v_call != 0
                if v_tobool {
                    v_searched_addr_0 = v_end
                    block = 1
                    continue
                }
                block = 10
                continue
            case 1: // while.cond
                let v_value37: Int32 = try load(v_endserial_addr, Int32.self)
                let v_cmp: Bool = v_value37 != v_conv
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // while.body
                try store(v_endserial_addr, Int32(v_conv))
                v_call4 = try port__get_prev_page_serial(v_vf, v_searched_addr_0, v_currentno_list, v_currentnos, v_endserial_addr, v_endgran_addr)
                v_searched_addr_0 = v_call4
                block = 1
                continue
            case 3: // while.end
                let v_add: Int64 = v_m &+ 1
                let v_conv5: Int32 = Int32(truncatingIfNeeded: v_add)
                let v_links: Int64 = try displaced(v_vf, 64)
                try store(v_links, Int32(v_conv5))
                let v_offsets: Int64 = try displaced(v_vf, 72)
                let v_value49: Int64 = try load(v_offsets, Int64.self)
                let v_tobool6: Bool = v_value49 != 0
                if v_tobool6 {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // if.then7
                let v_offsets8: Int64 = try displaced(v_vf, 72)
                let v_value55: Int64 = try load(v_offsets8, Int64.self)
                try port_free(v_value55)
                block = 5
                continue
            case 5: // if.end
                let v_serialnos: Int64 = try displaced(v_vf, 88)
                let v_value60: Int64 = try load(v_serialnos, Int64.self)
                let v_tobool9: Bool = v_value60 != 0
                if v_tobool9 {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // if.then10
                let v_serialnos11: Int64 = try displaced(v_vf, 88)
                let v_value66: Int64 = try load(v_serialnos11, Int64.self)
                try port_free(v_value66)
                block = 7
                continue
            case 7: // if.end12
                let v_dataoffsets: Int64 = try displaced(v_vf, 80)
                let v_value70: Int64 = try load(v_dataoffsets, Int64.self)
                let v_tobool13: Bool = v_value70 != 0
                if v_tobool13 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // if.then14
                let v_dataoffsets15: Int64 = try displaced(v_vf, 80)
                let v_value76: Int64 = try load(v_dataoffsets15, Int64.self)
                try port_free(v_value76)
                block = 9
                continue
            case 9: // if.end16
                let v_links17: Int64 = try displaced(v_vf, 64)
                let v_value80: Int32 = try load(v_links17, Int32.self)
                let v_add18: Int32 = v_value80 &+ 1
                let v_conv19: Int64 = Int64(truncatingIfNeeded: v_add18)
                let v_mul: Int64 = v_conv19 &* 8
                let v_call20: Int64 = try port_malloc(v_mul)
                let v_offsets21: Int64 = try displaced(v_vf, 72)
                try store(v_offsets21, Int64(v_call20))
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value89: Int64 = try load(v_vi, Int64.self)
                let v_links22: Int64 = try displaced(v_vf, 64)
                let v_value91: Int32 = try load(v_links22, Int32.self)
                let v_conv23: Int64 = Int64(truncatingIfNeeded: v_value91)
                let v_mul24: Int64 = v_conv23 &* 56
                let v_call25: Int64 = try port_realloc(v_value89, v_mul24)
                let v_vi26: Int64 = try displaced(v_vf, 104)
                try store(v_vi26, Int64(v_call25))
                let v_vc: Int64 = try displaced(v_vf, 112)
                let v_value99: Int64 = try load(v_vc, Int64.self)
                let v_links27: Int64 = try displaced(v_vf, 64)
                let v_value101: Int32 = try load(v_links27, Int32.self)
                let v_conv28: Int64 = Int64(truncatingIfNeeded: v_value101)
                let v_mul29: Int64 = v_conv28 &* 32
                let v_call30: Int64 = try port_realloc(v_value99, v_mul29)
                let v_vc31: Int64 = try displaced(v_vf, 112)
                try store(v_vc31, Int64(v_call30))
                let v_links32: Int64 = try displaced(v_vf, 64)
                let v_value108: Int32 = try load(v_links32, Int32.self)
                let v_conv33: Int64 = Int64(truncatingIfNeeded: v_value108)
                let v_mul34: Int64 = v_conv33 &* 8
                let v_call35: Int64 = try port_malloc(v_mul34)
                let v_serialnos36: Int64 = try displaced(v_vf, 88)
                try store(v_serialnos36, Int64(v_call35))
                let v_links37: Int64 = try displaced(v_vf, 64)
                let v_value115: Int32 = try load(v_links37, Int32.self)
                let v_conv38: Int64 = Int64(truncatingIfNeeded: v_value115)
                let v_mul39: Int64 = v_conv38 &* 8
                let v_call40: Int64 = try port_malloc(v_mul39)
                let v_dataoffsets41: Int64 = try displaced(v_vf, 80)
                try store(v_dataoffsets41, Int64(v_call40))
                let v_links42: Int64 = try displaced(v_vf, 64)
                let v_value122: Int32 = try load(v_links42, Int32.self)
                let v_mul43: Int32 = v_value122 &* 2
                let v_conv44: Int64 = Int64(truncatingIfNeeded: v_mul43)
                let v_mul45: Int64 = v_conv44 &* 8
                let v_call46: Int64 = try port_malloc(v_mul45)
                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                try store(v_pcmlengths, Int64(v_call46))
                let v_offsets47: Int64 = try displaced(v_vf, 72)
                let v_value130: Int64 = try load(v_offsets47, Int64.self)
                let v_add48: Int64 = v_m &+ 1
                let v_arrayidx: Int64 = try displaced(v_value130, addOffset(0, scaled(Int64(v_add48), 8)))
                try store(v_arrayidx, Int64(v_end))
                let v_offsets49: Int64 = try displaced(v_vf, 72)
                let v_value135: Int64 = try load(v_offsets49, Int64.self)
                let v_arrayidx50: Int64 = try displaced(v_value135, addOffset(0, scaled(Int64(v_m), 8)))
                try store(v_arrayidx50, Int64(v_begin))
                let v_value138: Int64 = try load(v_endgran_addr, Int64.self)
                let v_cmp51: Bool = v_value138 < 0
                let v_value140: Int64 = try load(v_endgran_addr, Int64.self)
                let v_cond: Int64 = v_cmp51 ? 0 : v_value140
                let v_pcmlengths53: Int64 = try displaced(v_vf, 96)
                let v_value143: Int64 = try load(v_pcmlengths53, Int64.self)
                let v_mul54: Int64 = v_m &* 2
                let v_add55: Int64 = v_mul54 &+ 1
                let v_arrayidx56: Int64 = try displaced(v_value143, addOffset(0, scaled(Int64(v_add55), 8)))
                try store(v_arrayidx56, Int64(v_cond))
                v_retval_0 = 0
                block = 34
                continue
            case 10: // if.else
                try store(v_next_serialno_list, Int64(0))
                try store(v_next_serialnos, Int32(0))
                let v_add59: Int32 = v_conv &+ 1
                try store(v_testserial, Int32(v_add59))
                (v_searched_addr_1, v_endsearched_0, v_next_0) = (v_searched, v_end, v_end)
                block = 11
                continue
            case 11: // while.cond60
                let v_cmp61: Bool = v_searched_addr_1 < v_endsearched_0
                if v_cmp61 {
                    block = 12
                    continue
                }
                v_searched_addr_3 = v_next_0
                block = 22
                continue
            case 12: // while.body63
                let v_sub: Int64 = v_endsearched_0 &- v_searched_addr_1
                let v_cmp64: Bool = v_sub < 65536
                if v_cmp64 {
                    v_bisect_0 = v_searched_addr_1
                    block = 14
                    continue
                }
                block = 13
                continue
            case 13: // if.else67
                let v_add68: Int64 = v_searched_addr_1 &+ v_endsearched_0
                v_div = try signedDivision(v_add68, 2, remainder: false)
                v_bisect_0 = v_div
                block = 14
                continue
            case 14: // if.end69
                let v_call70: Int32 = try port__seek_helper(v_vf, v_bisect_0)
                v_conv71 = Int64(truncatingIfNeeded: v_call70)
                let v_tobool72: Bool = v_conv71 != 0
                if v_tobool72 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then73
                v_conv74 = Int32(truncatingIfNeeded: v_conv71)
                v_retval_0 = v_conv74
                block = 34
                continue
            case 16: // if.end75
                v_call76 = try port__get_next_page(v_vf, v_og, -1)
                let v_cmp77: Bool = v_call76 == -128
                if v_cmp77 {
                    v_retval_0 = -128
                    block = 34
                    continue
                }
                block = 17
                continue
            case 17: // if.end80
                let v_cmp81: Bool = v_call76 < 0
                if v_cmp81 {
                    block = 19
                    continue
                }
                block = 18
                continue
            case 18: // lor.lhs.false
                let v_call83: Int32 = try port__lookup_page_serialno(v_og, v_currentno_list, v_currentnos)
                let v_tobool84: Bool = v_call83 != 0
                if v_tobool84 {
                    block = 20
                    continue
                }
                block = 19
                continue
            case 19: // if.then85
                let v_cmp86: Bool = v_call76 >= 0
                v_spec_select = v_cmp86 ? v_call76 : v_next_0
                (v_searched_addr_2, v_endsearched_1, v_next_2) = (v_searched_addr_1, v_bisect_0, v_spec_select)
                block = 21
                continue
            case 20: // if.else90
                let v_offset: Int64 = try displaced(v_vf, 16)
                v_value203 = try load(v_offset, Int64.self)
                (v_searched_addr_2, v_endsearched_1, v_next_2) = (v_value203, v_endsearched_0, v_next_0)
                block = 21
                continue
            case 21: // if.end91
                (v_searched_addr_1, v_endsearched_0, v_next_0) = (v_searched_addr_2, v_endsearched_1, v_next_2)
                block = 11
                continue
            case 22: // while.cond93
                let v_value209: Int32 = try load(v_testserial, Int32.self)
                let v_cmp94: Bool = v_value209 != v_conv
                if v_cmp94 {
                    block = 23
                    continue
                }
                block = 24
                continue
            case 23: // while.body96
                try store(v_testserial, Int32(v_conv))
                v_call97 = try port__get_prev_page_serial(v_vf, v_searched_addr_3, v_currentno_list, v_currentnos, v_testserial, v_searchgran)
                v_searched_addr_3 = v_call97
                block = 22
                continue
            case 24: // while.end98
                let v_call99: Int32 = try port__seek_helper(v_vf, v_next_0)
                v_conv100 = Int64(truncatingIfNeeded: v_call99)
                let v_tobool101: Bool = v_conv100 != 0
                if v_tobool101 {
                    block = 25
                    continue
                }
                block = 26
                continue
            case 25: // if.then102
                v_conv103 = Int32(truncatingIfNeeded: v_conv100)
                v_retval_0 = v_conv103
                block = 34
                continue
            case 26: // if.end104
                let v_call105: Int32 = try port__fetch_headers(v_vf, v_vi57, v_vc58, v_next_serialno_list, v_next_serialnos, 0)
                v_conv106 = Int64(truncatingIfNeeded: v_call105)
                let v_tobool107: Bool = v_conv106 != 0
                if v_tobool107 {
                    block = 27
                    continue
                }
                block = 28
                continue
            case 27: // if.then108
                v_conv109 = Int32(truncatingIfNeeded: v_conv106)
                v_retval_0 = v_conv109
                block = 34
                continue
            case 28: // if.end110
                let v_os111: Int64 = try displaced(v_vf, 168)
                let v_serialno112: Int64 = try displaced(v_os111, 376)
                let v_value234: Int64 = try load(v_serialno112, Int64.self)
                v_conv113 = Int32(truncatingIfNeeded: v_value234)
                let v_offset114: Int64 = try displaced(v_vf, 16)
                v_value237 = try load(v_offset114, Int64.self)
                v_call115 = try port__initial_pcmoffset(v_vf, v_vi57)
                let v_offset116: Int64 = try displaced(v_vf, 16)
                let v_value241: Int64 = try load(v_offset116, Int64.self)
                let v_value242: Int64 = try load(v_endgran_addr, Int64.self)
                let v_value243: Int32 = try load(v_endserial_addr, Int32.self)
                let v_value244: Int64 = try load(v_next_serialno_list, Int64.self)
                let v_value245: Int32 = try load(v_next_serialnos, Int32.self)
                let v_add117: Int64 = v_m &+ 1
                let v_call118: Int32 = try port__bisect_forward_serialno(v_vf, v_next_0, v_value241, v_end, v_value242, v_value243, v_value244, v_value245, v_add117)
                v_conv119 = Int64(truncatingIfNeeded: v_call118)
                let v_tobool120: Bool = v_conv119 != 0
                if v_tobool120 {
                    block = 29
                    continue
                }
                block = 30
                continue
            case 29: // if.then121
                v_conv122 = Int32(truncatingIfNeeded: v_conv119)
                v_retval_0 = v_conv122
                block = 34
                continue
            case 30: // if.end123
                let v_value256: Int64 = try load(v_next_serialno_list, Int64.self)
                let v_tobool124: Bool = v_value256 != 0
                if v_tobool124 {
                    block = 31
                    continue
                }
                block = 32
                continue
            case 31: // if.then125
                let v_value261: Int64 = try load(v_next_serialno_list, Int64.self)
                try port_free(v_value261)
                block = 32
                continue
            case 32: // if.end126
                let v_offsets127: Int64 = try displaced(v_vf, 72)
                let v_value265: Int64 = try load(v_offsets127, Int64.self)
                let v_add128: Int64 = v_m &+ 1
                let v_arrayidx129: Int64 = try displaced(v_value265, addOffset(0, scaled(Int64(v_add128), 8)))
                try store(v_arrayidx129, Int64(v_next_0))
                let v_conv130: Int64 = Int64(truncatingIfNeeded: v_conv113)
                let v_serialnos131: Int64 = try displaced(v_vf, 88)
                let v_value271: Int64 = try load(v_serialnos131, Int64.self)
                let v_add132: Int64 = v_m &+ 1
                let v_arrayidx133: Int64 = try displaced(v_value271, addOffset(0, scaled(Int64(v_add132), 8)))
                try store(v_arrayidx133, Int64(v_conv130))
                let v_dataoffsets134: Int64 = try displaced(v_vf, 80)
                let v_value276: Int64 = try load(v_dataoffsets134, Int64.self)
                let v_add135: Int64 = v_m &+ 1
                let v_arrayidx136: Int64 = try displaced(v_value276, addOffset(0, scaled(Int64(v_add135), 8)))
                try store(v_arrayidx136, Int64(v_value237))
                let v_vi137: Int64 = try displaced(v_vf, 104)
                let v_value281: Int64 = try load(v_vi137, Int64.self)
                let v_add138: Int64 = v_m &+ 1
                let v_arrayidx139: Int64 = try displaced(v_value281, addOffset(0, scaled(Int64(v_add138), 56)))
                try port_llvm_memcpy_p0_p0_i64(v_arrayidx139, v_vi57, 56, false)
                let v_vc140: Int64 = try displaced(v_vf, 112)
                let v_value287: Int64 = try load(v_vc140, Int64.self)
                let v_add141: Int64 = v_m &+ 1
                let v_arrayidx142: Int64 = try displaced(v_value287, addOffset(0, scaled(Int64(v_add141), 32)))
                try port_llvm_memcpy_p0_p0_i64(v_arrayidx142, v_vc58, 32, false)
                let v_value291: Int64 = try load(v_searchgran, Int64.self)
                let v_pcmlengths143: Int64 = try displaced(v_vf, 96)
                let v_value293: Int64 = try load(v_pcmlengths143, Int64.self)
                let v_mul144: Int64 = v_m &* 2
                let v_add145: Int64 = v_mul144 &+ 1
                let v_arrayidx146: Int64 = try displaced(v_value293, addOffset(0, scaled(Int64(v_add145), 8)))
                try store(v_arrayidx146, Int64(v_value291))
                let v_pcmlengths147: Int64 = try displaced(v_vf, 96)
                let v_value299: Int64 = try load(v_pcmlengths147, Int64.self)
                let v_mul148: Int64 = v_m &* 2
                let v_add149: Int64 = v_mul148 &+ 2
                let v_arrayidx150: Int64 = try displaced(v_value299, addOffset(0, scaled(Int64(v_add149), 8)))
                try store(v_arrayidx150, Int64(v_call115))
                let v_pcmlengths151: Int64 = try displaced(v_vf, 96)
                let v_value305: Int64 = try load(v_pcmlengths151, Int64.self)
                let v_mul152: Int64 = v_m &* 2
                let v_add153: Int64 = v_mul152 &+ 3
                let v_arrayidx154: Int64 = try displaced(v_value305, addOffset(0, scaled(Int64(v_add153), 8)))
                let v_value309: Int64 = try load(v_arrayidx154, Int64.self)
                let v_sub155: Int64 = v_value309 &- v_call115
                try store(v_arrayidx154, Int64(v_sub155))
                let v_pcmlengths156: Int64 = try displaced(v_vf, 96)
                let v_value313: Int64 = try load(v_pcmlengths156, Int64.self)
                let v_mul157: Int64 = v_m &* 2
                let v_add158: Int64 = v_mul157 &+ 3
                let v_arrayidx159: Int64 = try displaced(v_value313, addOffset(0, scaled(Int64(v_add158), 8)))
                let v_value317: Int64 = try load(v_arrayidx159, Int64.self)
                let v_cmp160: Bool = v_value317 < 0
                if v_cmp160 {
                    block = 33
                    continue
                }
                v_retval_0 = 0
                block = 34
                continue
            case 33: // if.then162
                let v_pcmlengths163: Int64 = try displaced(v_vf, 96)
                let v_value322: Int64 = try load(v_pcmlengths163, Int64.self)
                let v_mul164: Int64 = v_m &* 2
                let v_add165: Int64 = v_mul164 &+ 3
                let v_arrayidx166: Int64 = try displaced(v_value322, addOffset(0, scaled(Int64(v_add165), 8)))
                try store(v_arrayidx166, Int64(0))
                v_retval_0 = 0
                block = 34
                continue
            case 34: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__decode_clear(_ v_vf: Int64) throws -> Void {
        let v_vd: Int64 = try displaced(v_vf, 576)
        try port_vorbis_dsp_clear(v_vd)
        let v_vb: Int64 = try displaced(v_vf, 720)
        _ = try port_vorbis_block_clear(v_vb)
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        try store(v_ready_state, Int32(2))
        return
    }

    func port__fetch_and_process_packet(_ v_vf: Int64, _ v_op_in: Int64, _ v_readp: Int32, _ v_spanp: Int32) throws -> Int32 {
        var v_add64: Int64 = 0
        var v_call: Int32 = 0
        var v_call10: Int32 = 0
        var v_call156: Int32 = 0
        var v_call7: Int32 = 0
        var v_cond39: Int32 = 0
        var v_conv126: Int64 = 0
        var v_granulepos_0: Int64 = 0
        var v_granulepos_2: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc138: Int32 = 0
        var v_link117_0: Int32 = 0
        var v_og: Int64 = 0
        var v_op: Int64 = 0
        var v_op_in_addr_0: Int64 = 0
        var v_op_in_addr_1: Int64 = 0
        var v_op_in_addr_1_op: Int64 = 0
        var v_op_in_addr_2: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_sub: Int64 = 0
        var v_sub56: Int64 = 0
        var v_value49: Int64 = 0
        var v_value97: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
                v_op = try allocate(scaled(Int64(1), 48))
                stack.append(v_op)
                v_op_in_addr_0 = v_op_in
                block = 1
                continue
            case 1: // while.body
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value14: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp: Bool = v_value14 == 3
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // if.then
                v_call = try port__make_decode_ready(v_vf)
                let v_cmp1: Bool = v_call < 0
                if v_cmp1 {
                    v_retval_0 = v_call
                    block = 40
                    continue
                }
                block = 3
                continue
            case 3: // if.end3
                let v_ready_state4: Int64 = try displaced(v_vf, 128)
                let v_value25: Int32 = try load(v_ready_state4, Int32.self)
                let v_cmp5: Bool = v_value25 == 4
                if v_cmp5 {
                    block = 4
                    continue
                }
                v_op_in_addr_2 = v_op_in_addr_0
                block = 19
                continue
            case 4: // if.then6
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value31: Int64 = try load(v_vi, Int64.self)
                v_call7 = try port_vorbis_synthesis_halfrate_p(v_value31)
                v_op_in_addr_1 = v_op_in_addr_0
                block = 5
                continue
            case 5: // while.body9
                let v_tobool: Bool = v_op_in_addr_1 != 0
                v_op_in_addr_1_op = v_tobool ? v_op_in_addr_1 : v_op
                let v_os: Int64 = try displaced(v_vf, 168)
                v_call10 = try port_ogg_stream_packetout(v_os, v_op_in_addr_1_op)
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
                let v_granulepos16: Int64 = try displaced(v_op_in_addr_1_op, 32)
                v_value49 = try load(v_granulepos16, Int64.self)
                let v_vb: Int64 = try displaced(v_vf, 720)
                let v_call17: Int32 = try port_vorbis_synthesis(v_vb, v_op_in_addr_1_op)
                let v_tobool18: Bool = v_call17 != 0
                if v_tobool18 {
                    v_op_in_addr_1 = 0
                    block = 5
                    continue
                }
                block = 8
                continue
            case 8: // if.then19
                let v_vd: Int64 = try displaced(v_vf, 576)
                let v_call20: Int32 = try port_vorbis_synthesis_pcmout(v_vd, 0)
                let v_tobool21: Bool = v_call20 != 0
                if v_tobool21 {
                    v_retval_0 = -129
                    block = 40
                    continue
                }
                block = 9
                continue
            case 9: // if.end23
                let v_vd24: Int64 = try displaced(v_vf, 576)
                let v_vb25: Int64 = try displaced(v_vf, 720)
                _ = try port_vorbis_synthesis_blockin(v_vd24, v_vb25)
                let v_vd27: Int64 = try displaced(v_vf, 576)
                let v_call28: Int32 = try port_vorbis_synthesis_pcmout(v_vd27, 0)
                let v_shl: Int32 = v_call28 << v_call7
                let v_conv: Double = Double(v_shl)
                let v_samptrack: Int64 = try displaced(v_vf, 160)
                let v_value71: Double = try load(v_samptrack, Double.self)
                let v_add: Double = v_value71 + v_conv
                try store(v_samptrack, Double(v_add))
                let v_bytes: Int64 = try displaced(v_op_in_addr_1_op, 8)
                let v_value75: Int64 = try load(v_bytes, Int64.self)
                let v_mul: Int64 = v_value75 &* 8
                let v_conv29: Double = Double(v_mul)
                let v_bittrack: Int64 = try displaced(v_vf, 152)
                let v_value79: Double = try load(v_bittrack, Double.self)
                let v_add30: Double = v_value79 + v_conv29
                try store(v_bittrack, Double(v_add30))
                let v_cmp31: Bool = v_value49 != -1
                if v_cmp31 {
                    block = 10
                    continue
                }
                v_retval_0 = 1
                block = 40
                continue
            case 10: // land.lhs.true
                let v_e_o_s: Int64 = try displaced(v_op_in_addr_1_op, 24)
                let v_value86: Int64 = try load(v_e_o_s, Int64.self)
                let v_tobool33: Bool = v_value86 != 0
                if v_tobool33 {
                    v_retval_0 = 1
                    block = 40
                    continue
                }
                block = 11
                continue
            case 11: // if.then34
                let v_seekable: Int64 = try displaced(v_vf, 8)
                let v_value91: Int32 = try load(v_seekable, Int32.self)
                let v_tobool35: Bool = v_value91 != 0
                if v_tobool35 {
                    block = 12
                    continue
                }
                v_cond39 = 0
                block = 13
                continue
            case 12: // cond.true36
                let v_current_link: Int64 = try displaced(v_vf, 144)
                v_value97 = try load(v_current_link, Int32.self)
                v_cond39 = v_value97
                block = 13
                continue
            case 13: // cond.end38
                let v_seekable40: Int64 = try displaced(v_vf, 8)
                let v_value101: Int32 = try load(v_seekable40, Int32.self)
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
                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                let v_value109: Int64 = try load(v_pcmlengths, Int64.self)
                let v_mul46: Int32 = v_cond39 &* 2
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_mul46)
                let v_arrayidx: Int64 = try displaced(v_value109, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value113: Int64 = try load(v_arrayidx, Int64.self)
                v_sub = v_value49 &- v_value113
                v_granulepos_0 = v_sub
                block = 15
                continue
            case 15: // if.end47
                let v_cmp48: Bool = v_granulepos_0 < 0
                let v_spec_select: Int64 = v_cmp48 ? 0 : v_granulepos_0
                let v_vd52: Int64 = try displaced(v_vf, 576)
                let v_call53: Int32 = try port_vorbis_synthesis_pcmout(v_vd52, 0)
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
                let v_pcmlengths59: Int64 = try displaced(v_vf, 96)
                let v_value135: Int64 = try load(v_pcmlengths59, Int64.self)
                let v_mul60: Int32 = v_i_0 &* 2
                let v_add61: Int32 = v_mul60 &+ 1
                let v_idxprom62: Int64 = Int64(truncatingIfNeeded: v_add61)
                let v_arrayidx63: Int64 = try displaced(v_value135, addOffset(0, scaled(Int64(v_idxprom62), 8)))
                let v_value140: Int64 = try load(v_arrayidx63, Int64.self)
                v_add64 = v_granulepos_2 &+ v_value140
                v_inc = v_i_0 &+ 1
                (v_i_0, v_granulepos_2) = (v_inc, v_add64)
                block = 16
                continue
            case 18: // for.end
                let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset, Int64(v_granulepos_2))
                v_retval_0 = 1
                block = 40
                continue
            case 19: // if.end68
                let v_ready_state69: Int64 = try displaced(v_vf, 128)
                let v_value146: Int32 = try load(v_ready_state69, Int32.self)
                let v_cmp70: Bool = v_value146 >= 2
                if v_cmp70 {
                    block = 20
                    continue
                }
                block = 28
                continue
            case 20: // while.body75
                let v_tobool76: Bool = v_readp != 0
                if v_tobool76 {
                    block = 21
                    continue
                }
                v_retval_0 = 0
                block = 40
                continue
            case 21: // if.end78
                let v_call79: Int64 = try port__get_next_page(v_vf, v_og, -1)
                let v_cmp80: Bool = v_call79 < 0
                if v_cmp80 {
                    v_retval_0 = -2
                    block = 40
                    continue
                }
                block = 22
                continue
            case 22: // if.end83
                let v_header_len: Int64 = try displaced(v_og, 8)
                let v_value160: Int64 = try load(v_header_len, Int64.self)
                let v_mul84: Int64 = v_value160 &* 8
                let v_conv85: Double = Double(v_mul84)
                let v_bittrack86: Int64 = try displaced(v_vf, 152)
                let v_value164: Double = try load(v_bittrack86, Double.self)
                let v_add87: Double = v_value164 + v_conv85
                try store(v_bittrack86, Double(v_add87))
                let v_ready_state88: Int64 = try displaced(v_vf, 128)
                let v_value168: Int32 = try load(v_ready_state88, Int32.self)
                let v_cmp89: Bool = v_value168 == 4
                if v_cmp89 {
                    block = 23
                    continue
                }
                block = 28
                continue
            case 23: // if.then91
                let v_current_serialno: Int64 = try displaced(v_vf, 136)
                let v_value173: Int64 = try load(v_current_serialno, Int64.self)
                let v_call92: Int32 = try port_ogg_page_serialno(v_og)
                let v_conv93: Int64 = Int64(truncatingIfNeeded: v_call92)
                let v_cmp94: Bool = v_value173 != v_conv93
                if v_cmp94 {
                    block = 24
                    continue
                }
                block = 28
                continue
            case 24: // if.then96
                let v_call97: Int32 = try port_ogg_page_bos(v_og)
                let v_tobool98: Bool = v_call97 != 0
                if v_tobool98 {
                    block = 25
                    continue
                }
                block = 20
                continue
            case 25: // if.then99
                let v_tobool100: Bool = v_spanp != 0
                if v_tobool100 {
                    block = 26
                    continue
                }
                v_retval_0 = -2
                block = 40
                continue
            case 26: // if.end102
                try port__decode_clear(v_vf)
                let v_seekable103: Int64 = try displaced(v_vf, 8)
                let v_value191: Int32 = try load(v_seekable103, Int32.self)
                let v_tobool104: Bool = v_value191 != 0
                if v_tobool104 {
                    block = 28
                    continue
                }
                block = 27
                continue
            case 27: // if.then105
                let v_vi106: Int64 = try displaced(v_vf, 104)
                let v_value196: Int64 = try load(v_vi106, Int64.self)
                try port_vorbis_info_clear(v_value196)
                let v_vc: Int64 = try displaced(v_vf, 112)
                let v_value200: Int64 = try load(v_vc, Int64.self)
                try port_vorbis_comment_clear(v_value200)
                block = 28
                continue
            case 28: // if.end112
                let v_ready_state113: Int64 = try displaced(v_vf, 128)
                let v_value205: Int32 = try load(v_ready_state113, Int32.self)
                let v_cmp114: Bool = v_value205 != 4
                if v_cmp114 {
                    block = 29
                    continue
                }
                block = 39
                continue
            case 29: // if.then116
                let v_ready_state118: Int64 = try displaced(v_vf, 128)
                let v_value210: Int32 = try load(v_ready_state118, Int32.self)
                let v_cmp119: Bool = v_value210 < 3
                if v_cmp119 {
                    block = 30
                    continue
                }
                block = 39
                continue
            case 30: // if.then121
                let v_seekable122: Int64 = try displaced(v_vf, 8)
                let v_value215: Int32 = try load(v_seekable122, Int32.self)
                let v_tobool123: Bool = v_value215 != 0
                if v_tobool123 {
                    block = 31
                    continue
                }
                block = 37
                continue
            case 31: // if.then124
                let v_call125: Int32 = try port_ogg_page_serialno(v_og)
                v_conv126 = Int64(truncatingIfNeeded: v_call125)
                v_link117_0 = 0
                block = 32
                continue
            case 32: // for.cond127
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value228: Int32 = try load(v_links, Int32.self)
                let v_cmp128: Bool = v_link117_0 < v_value228
                if v_cmp128 {
                    block = 33
                    continue
                }
                block = 35
                continue
            case 33: // for.body130
                let v_serialnos: Int64 = try displaced(v_vf, 88)
                let v_value233: Int64 = try load(v_serialnos, Int64.self)
                let v_idxprom131: Int64 = Int64(truncatingIfNeeded: v_link117_0)
                let v_arrayidx132: Int64 = try displaced(v_value233, addOffset(0, scaled(Int64(v_idxprom131), 8)))
                let v_value236: Int64 = try load(v_arrayidx132, Int64.self)
                let v_cmp133: Bool = v_value236 == v_conv126
                if v_cmp133 {
                    block = 35
                    continue
                }
                block = 34
                continue
            case 34: // for.inc137
                v_inc138 = v_link117_0 &+ 1
                v_link117_0 = v_inc138
                block = 32
                continue
            case 35: // for.end139
                let v_links140: Int64 = try displaced(v_vf, 64)
                let v_value241: Int32 = try load(v_links140, Int32.self)
                let v_cmp141: Bool = v_link117_0 == v_value241
                if v_cmp141 {
                    v_op_in_addr_0 = v_op_in_addr_2
                    block = 1
                    continue
                }
                block = 36
                continue
            case 36: // if.end144
                let v_current_serialno145: Int64 = try displaced(v_vf, 136)
                try store(v_current_serialno145, Int64(v_conv126))
                let v_current_link146: Int64 = try displaced(v_vf, 144)
                try store(v_current_link146, Int32(v_link117_0))
                let v_os147: Int64 = try displaced(v_vf, 168)
                let v_current_serialno148: Int64 = try displaced(v_vf, 136)
                let v_value251: Int64 = try load(v_current_serialno148, Int64.self)
                let v_conv149: Int32 = Int32(truncatingIfNeeded: v_value251)
                _ = try port_ogg_stream_reset_serialno(v_os147, v_conv149)
                let v_ready_state151: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state151, Int32(3))
                block = 39
                continue
            case 37: // if.else152
                let v_vi154: Int64 = try displaced(v_vf, 104)
                let v_value259: Int64 = try load(v_vi154, Int64.self)
                let v_vc155: Int64 = try displaced(v_vf, 112)
                let v_value261: Int64 = try load(v_vc155, Int64.self)
                v_call156 = try port__fetch_headers(v_vf, v_value259, v_value261, 0, 0, v_og)
                let v_tobool157: Bool = v_call156 != 0
                if v_tobool157 {
                    v_retval_0 = v_call156
                    block = 40
                    continue
                }
                block = 38
                continue
            case 38: // if.end159
                let v_os160: Int64 = try displaced(v_vf, 168)
                let v_serialno161: Int64 = try displaced(v_os160, 376)
                let v_value269: Int64 = try load(v_serialno161, Int64.self)
                let v_current_serialno162: Int64 = try displaced(v_vf, 136)
                try store(v_current_serialno162, Int64(v_value269))
                let v_current_link163: Int64 = try displaced(v_vf, 144)
                let v_value273: Int32 = try load(v_current_link163, Int32.self)
                let v_inc164: Int32 = v_value273 &+ 1
                try store(v_current_link163, Int32(v_inc164))
                block = 39
                continue
            case 39: // if.end167
                let v_os168: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os168, v_og)
                v_op_in_addr_0 = v_op_in_addr_2
                block = 1
                continue
            case 40: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__fetch_headers(_ v_vf: Int64, _ v_vi: Int64, _ v_vc: Int64, _ v_serialno_list: Int64, _ v_serialno_n: Int64, _ v_og_ptr: Int64) throws -> Int32 {
        var v_allbos_0: Int32 = 0
        var v_allbos_1: Int32 = 0
        var v_allbos_2: Int32 = 0
        var v_call: Int64 = 0
        var v_call39: Int64 = 0
        var v_call82: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_og: Int64 = 0
        var v_og_ptr_addr_0: Int64 = 0
        var v_op: Int64 = 0
        var v_ret_0: Int32 = 0
        var v_retval_0: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
                v_op = try allocate(scaled(Int64(1), 48))
                stack.append(v_op)
                let v_tobool: Bool = v_og_ptr != 0
                if v_tobool {
                    v_og_ptr_addr_0 = v_og_ptr
                    block = 3
                    continue
                }
                block = 1
                continue
            case 1: // if.then
                v_call = try port__get_next_page(v_vf, v_og, 65536)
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
                try port_vorbis_info_init(v_vi)
                try port_vorbis_comment_init(v_vc)
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state, Int32(2))
                block = 4
                continue
            case 4: // while.cond
                let v_call6: Int32 = try port_ogg_page_bos(v_og_ptr_addr_0)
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
                let v_value40: Int64 = try load(v_serialno_list, Int64.self)
                let v_value41: Int32 = try load(v_serialno_n, Int32.self)
                let v_call10: Int32 = try port__lookup_page_serialno(v_og_ptr_addr_0, v_value40, v_value41)
                let v_tobool11: Bool = v_call10 != 0
                if v_tobool11 {
                    block = 7
                    continue
                }
                block = 10
                continue
            case 7: // if.then12
                let v_value48: Int64 = try load(v_serialno_list, Int64.self)
                let v_tobool13: Bool = v_value48 != 0
                if v_tobool13 {
                    block = 8
                    continue
                }
                block = 9
                continue
            case 8: // if.then14
                let v_value53: Int64 = try load(v_serialno_list, Int64.self)
                try port_free(v_value53)
                block = 9
                continue
            case 9: // if.end15
                try store(v_serialno_list, Int64(0))
                try store(v_serialno_n, Int32(0))
                v_ret_0 = -133
                block = 36
                continue
            case 10: // if.end16
                try port__add_serialno(v_og_ptr_addr_0, v_serialno_list, v_serialno_n)
                block = 11
                continue
            case 11: // if.end17
                let v_ready_state18: Int64 = try displaced(v_vf, 128)
                let v_value65: Int32 = try load(v_ready_state18, Int32.self)
                let v_cmp19: Bool = v_value65 < 3
                if v_cmp19 {
                    block = 12
                    continue
                }
                block = 15
                continue
            case 12: // if.then20
                let v_os: Int64 = try displaced(v_vf, 168)
                let v_call21: Int32 = try port_ogg_page_serialno(v_og_ptr_addr_0)
                _ = try port_ogg_stream_reset_serialno(v_os, v_call21)
                let v_os23: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os23, v_og_ptr_addr_0)
                let v_os25: Int64 = try displaced(v_vf, 168)
                let v_call26: Int32 = try port_ogg_stream_packetout(v_os25, v_op)
                let v_cmp27: Bool = v_call26 > 0
                if v_cmp27 {
                    block = 13
                    continue
                }
                block = 15
                continue
            case 13: // land.lhs.true
                let v_call28: Int32 = try port_vorbis_synthesis_idheader(v_op)
                let v_tobool29: Bool = v_call28 != 0
                if v_tobool29 {
                    block = 14
                    continue
                }
                block = 15
                continue
            case 14: // if.then30
                let v_ready_state31: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state31, Int32(3))
                let v_call32: Int32 = try port_vorbis_synthesis_headerin(v_vi, v_vc, v_op)
                let v_tobool33: Bool = v_call32 != 0
                if v_tobool33 {
                    v_ret_0 = -133
                    block = 36
                    continue
                }
                block = 15
                continue
            case 15: // if.end37
                v_call39 = try port__get_next_page(v_vf, v_og_ptr_addr_0, 65536)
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
                let v_ready_state46: Int64 = try displaced(v_vf, 128)
                let v_value103: Int32 = try load(v_ready_state46, Int32.self)
                let v_cmp47: Bool = v_value103 == 3
                if v_cmp47 {
                    block = 18
                    continue
                }
                block = 20
                continue
            case 18: // land.lhs.true48
                let v_os49: Int64 = try displaced(v_vf, 168)
                let v_serialno: Int64 = try displaced(v_os49, 376)
                let v_value110: Int64 = try load(v_serialno, Int64.self)
                let v_call50: Int32 = try port_ogg_page_serialno(v_og_ptr_addr_0)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_call50)
                let v_cmp51: Bool = v_value110 == v_conv
                if v_cmp51 {
                    block = 19
                    continue
                }
                block = 20
                continue
            case 19: // if.then53
                let v_os54: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os54, v_og_ptr_addr_0)
                block = 21
                continue
            case 20: // if.end56
                block = 4
                continue
            case 21: // while.end
                let v_ready_state57: Int64 = try displaced(v_vf, 128)
                let v_value121: Int32 = try load(v_ready_state57, Int32.self)
                let v_cmp58: Bool = v_value121 != 3
                if v_cmp58 {
                    v_ret_0 = -132
                    block = 36
                    continue
                }
                (v_allbos_0, v_i_0) = (0, 0)
                block = 22
                continue
            case 22: // while.cond64
                let v_cmp65: Bool = v_i_0 < 2
                if v_cmp65 {
                    v_i_1 = v_i_0
                    block = 23
                    continue
                }
                v_retval_0 = 0
                block = 37
                continue
            case 23: // while.cond68
                let v_cmp69: Bool = v_i_1 < 2
                if v_cmp69 {
                    block = 24
                    continue
                }
                block = 27
                continue
            case 24: // while.body71
                let v_os72: Int64 = try displaced(v_vf, 168)
                let v_call73: Int32 = try port_ogg_stream_packetout(v_os72, v_op)
                switch v_call73 {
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
            case 25: // if.end81
                v_call82 = try port_vorbis_synthesis_headerin(v_vi, v_vc, v_op)
                let v_tobool83: Bool = v_call82 != 0
                if v_tobool83 {
                    v_ret_0 = v_call82
                    block = 36
                    continue
                }
                block = 26
                continue
            case 26: // if.end85
                v_inc = v_i_1 &+ 1
                v_i_1 = v_inc
                block = 23
                continue
            case 27: // while.end86
                v_allbos_1 = v_allbos_0
                block = 28
                continue
            case 28: // while.cond87
                let v_cmp88: Bool = v_i_1 < 2
                if v_cmp88 {
                    block = 29
                    continue
                }
                block = 35
                continue
            case 29: // while.body90
                let v_call91: Int64 = try port__get_next_page(v_vf, v_og_ptr_addr_0, 65536)
                let v_cmp92: Bool = v_call91 < 0
                if v_cmp92 {
                    v_ret_0 = -133
                    block = 36
                    continue
                }
                block = 30
                continue
            case 30: // if.end95
                let v_os96: Int64 = try displaced(v_vf, 168)
                let v_serialno97: Int64 = try displaced(v_os96, 376)
                let v_value160: Int64 = try load(v_serialno97, Int64.self)
                let v_call98: Int32 = try port_ogg_page_serialno(v_og_ptr_addr_0)
                let v_conv99: Int64 = Int64(truncatingIfNeeded: v_call98)
                let v_cmp100: Bool = v_value160 == v_conv99
                if v_cmp100 {
                    block = 31
                    continue
                }
                block = 32
                continue
            case 31: // if.then102
                let v_os103: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os103, v_og_ptr_addr_0)
                block = 35
                continue
            case 32: // if.end105
                let v_call106: Int32 = try port_ogg_page_bos(v_og_ptr_addr_0)
                let v_tobool107: Bool = v_call106 != 0
                if v_tobool107 {
                    block = 33
                    continue
                }
                v_allbos_2 = v_allbos_1
                block = 34
                continue
            case 33: // if.then108
                let v_tobool109: Bool = v_allbos_1 != 0
                if v_tobool109 {
                    v_ret_0 = -133
                    block = 36
                    continue
                }
                v_allbos_2 = 1
                block = 34
                continue
            case 34: // if.end112
                v_allbos_1 = v_allbos_2
                block = 28
                continue
            case 35: // while.end113
                (v_allbos_0, v_i_0) = (v_allbos_1, v_i_1)
                block = 22
                continue
            case 36: // bail_header
                try port_vorbis_info_clear(v_vi)
                try port_vorbis_comment_clear(v_vc)
                let v_ready_state115: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state115, Int32(2))
                v_retval_0 = v_ret_0
                block = 37
                continue
            case 37: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__fseek64_wrap(_ v_f: Int64, _ v_off: Int64, _ v_whence: Int32) throws -> Int32 {
        var v_call: Int32 = 0
        var v_retval_0: Int32 = 0
        let v_cmp: Bool = v_f == 0
        if v_cmp {
            v_retval_0 = -1
        } else {
            v_call = try port_fseek(v_f, v_off, v_whence)
            v_retval_0 = v_call
        }
        return v_retval_0
    }

    func port__get_data(_ v_vf: Int64) throws -> Int64 {
        var v_call7: Int64 = 0
        var v_retval_0: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_call: Int64 = try port___errno_location()
                try store(v_call, Int32(0))
                let v_callbacks: Int64 = try displaced(v_vf, 912)
                let v_read_func: Int64 = try displaced(v_callbacks, 0)
                let v_value6: Int64 = try load(v_read_func, Int64.self)
                let v_tobool: Bool = v_value6 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_retval_0 = -1
                block = 7
                continue
            case 1: // if.end
                let v_datasource: Int64 = try displaced(v_vf, 0)
                let v_value13: Int64 = try load(v_datasource, Int64.self)
                let v_tobool1: Bool = v_value13 != 0
                if v_tobool1 {
                    block = 2
                    continue
                }
                v_retval_0 = 0
                block = 7
                continue
            case 2: // if.then2
                let v_oy: Int64 = try displaced(v_vf, 32)
                let v_call3: Int64 = try port_ogg_sync_buffer(v_oy, 2048)
                let v_callbacks4: Int64 = try displaced(v_vf, 912)
                let v_read_func5: Int64 = try displaced(v_callbacks4, 0)
                let v_value22: Int64 = try load(v_read_func5, Int64.self)
                let v_datasource6: Int64 = try displaced(v_vf, 0)
                let v_value24: Int64 = try load(v_datasource6, Int64.self)
                v_call7 = try dispatch_Int64_Int64_Int64_Int64_Int64(v_value22, v_call3, 1, 2048, v_value24)
                let v_cmp: Bool = v_call7 > 0
                if v_cmp {
                    block = 3
                    continue
                }
                block = 4
                continue
            case 3: // if.then8
                let v_oy9: Int64 = try displaced(v_vf, 32)
                _ = try port_ogg_sync_wrote(v_oy9, v_call7)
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
                let v_call13: Int64 = try port___errno_location()
                let v_value39: Int32 = try load(v_call13, Int32.self)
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
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__get_next_page(_ v_vf: Int64, _ v_og: Int64, _ v_boundary: Int64) throws -> Int64 {
        var v_add: Int64 = 0
        var v_boundary_addr_0: Int64 = 0
        var v_call: Int64 = 0
        var v_call13: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_value52: Int64 = 0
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
                let v_offset: Int64 = try displaced(v_vf, 16)
                let v_value9: Int64 = try load(v_offset, Int64.self)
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
                let v_offset2: Int64 = try displaced(v_vf, 16)
                let v_value20: Int64 = try load(v_offset2, Int64.self)
                let v_cmp3: Bool = v_value20 >= v_boundary_addr_0
                if v_cmp3 {
                    v_retval_0 = -1
                    block = 13
                    continue
                }
                block = 5
                continue
            case 5: // if.end5
                let v_oy: Int64 = try displaced(v_vf, 32)
                v_call = try port_ogg_sync_pageseek(v_oy, v_og)
                let v_cmp6: Bool = v_call < 0
                if v_cmp6 {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // if.then7
                let v_offset8: Int64 = try displaced(v_vf, 16)
                let v_value32: Int64 = try load(v_offset8, Int64.self)
                let v_sub: Int64 = v_value32 &- v_call
                try store(v_offset8, Int64(v_sub))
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
            case 8: // if.then10
                let v_tobool: Bool = v_boundary_addr_0 != 0
                if v_tobool {
                    block = 9
                    continue
                }
                v_retval_0 = -1
                block = 13
                continue
            case 9: // if.end12
                v_call13 = try port__get_data(v_vf)
                let v_cmp14: Bool = v_call13 == 0
                if v_cmp14 {
                    v_retval_0 = -2
                    block = 13
                    continue
                }
                block = 10
                continue
            case 10: // if.end16
                let v_cmp17: Bool = v_call13 < 0
                if v_cmp17 {
                    v_retval_0 = -128
                    block = 13
                    continue
                }
                block = 12
                continue
            case 11: // if.else20
                let v_offset22: Int64 = try displaced(v_vf, 16)
                v_value52 = try load(v_offset22, Int64.self)
                let v_offset23: Int64 = try displaced(v_vf, 16)
                let v_value54: Int64 = try load(v_offset23, Int64.self)
                let v_add24: Int64 = v_value54 &+ v_call
                try store(v_offset23, Int64(v_add24))
                v_retval_0 = v_value52
                block = 13
                continue
            case 12: // if.end26
                block = 3
                continue
            case 13: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__get_prev_page(_ v_vf: Int64, _ v_begin: Int64, _ v_og: Int64) throws -> Int64 {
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
                let v_call: Int32 = try port__seek_helper(v_vf, v_spec_select)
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
                let v_offset5: Int64 = try displaced(v_vf, 16)
                let v_value27: Int64 = try load(v_offset5, Int64.self)
                let v_cmp6: Bool = v_value27 < v_begin
                if v_cmp6 {
                    block = 4
                    continue
                }
                block = 6
                continue
            case 4: // while.body8
                try port_llvm_memset_p0_i64(v_og, 0, 32, false)
                let v_offset9: Int64 = try displaced(v_vf, 16)
                let v_value34: Int64 = try load(v_offset9, Int64.self)
                let v_sub10: Int64 = v_begin &- v_value34
                v_call11 = try port__get_next_page(v_vf, v_og, v_sub10)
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
                let v_header_len: Int64 = try displaced(v_og, 8)
                let v_value43: Int64 = try load(v_header_len, Int64.self)
                let v_cmp21: Bool = v_value43 == 0
                if v_cmp21 {
                    block = 8
                    continue
                }
                block = 10
                continue
            case 8: // if.then23
                let v_call24: Int32 = try port__seek_helper(v_vf, v_offset_0)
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
                let v_call29: Int64 = try port__get_next_page(v_vf, v_og, 65536)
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
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__get_prev_page_serial(_ v_vf: Int64, _ v_begin: Int64, _ v_serial_list: Int64, _ v_serial_n: Int32, _ v_serialno: Int64, _ v_granpos: Int64) throws -> Int64 {
        var v_begin_addr_0: Int64 = 0
        var v_call11: Int64 = 0
        var v_call21: Int64 = 0
        var v_conv: Int64 = 0
        var v_conv20: Int64 = 0
        var v_offset_0: Int64 = 0
        var v_offset_1: Int64 = 0
        var v_og: Int64 = 0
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
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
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
                let v_call: Int32 = try port__seek_helper(v_vf, v_spec_select)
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
                let v_offset5: Int64 = try displaced(v_vf, 16)
                let v_value40: Int64 = try load(v_offset5, Int64.self)
                let v_cmp6: Bool = v_value40 < v_begin
                if v_cmp6 {
                    block = 4
                    continue
                }
                block = 9
                continue
            case 4: // while.body8
                let v_offset9: Int64 = try displaced(v_vf, 16)
                let v_value46: Int64 = try load(v_offset9, Int64.self)
                let v_sub10: Int64 = v_begin &- v_value46
                v_call11 = try port__get_next_page(v_vf, v_og, v_sub10)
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
                let v_call19: Int32 = try port_ogg_page_serialno(v_og)
                v_conv20 = Int64(truncatingIfNeeded: v_call19)
                v_call21 = try port_ogg_page_granulepos(v_og)
                let v_value58: Int32 = try load(v_serialno, Int32.self)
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
                try store(v_granpos, Int64(v_call21))
                v_prefoffset_2 = v_call11
                block = 8
                continue
            case 8: // if.end26
                let v_call27: Int32 = try port__lookup_serialno(v_conv20, v_serial_list, v_serial_n)
                let v_tobool28: Bool = v_call27 != 0
                v_spec_select22 = v_tobool28 ? v_prefoffset_2 : -1
                (v_prefoffset_1, v_offset_1, v_ret_serialno_1, v_ret_gran_1) = (v_spec_select22, v_call11, v_conv20, v_call21)
                block = 3
                continue
            case 9: // while.end
                let v_tobool32: Bool = v_spec_select != 0
                if v_tobool32 {
                    block = 11
                    continue
                }
                block = 10
                continue
            case 10: // land.lhs.true
                let v_offset33: Int64 = try displaced(v_vf, 16)
                let v_value74: Int64 = try load(v_offset33, Int64.self)
                let v_cmp34: Bool = v_value74 < 0
                if v_cmp34 {
                    v_retval_0 = -137
                    block = 14
                    continue
                }
                block = 11
                continue
            case 11: // if.end37
                (v_begin_addr_0, v_prefoffset_0, v_offset_0, v_ret_serialno_0, v_ret_gran_0) = (v_spec_select, v_prefoffset_1, v_offset_1, v_ret_serialno_1, v_ret_gran_1)
                block = 1
                continue
            case 12: // while.end38
                let v_cmp39: Bool = v_prefoffset_0 >= 0
                if v_cmp39 {
                    v_retval_0 = v_prefoffset_0
                    block = 14
                    continue
                }
                block = 13
                continue
            case 13: // if.end42
                let v_conv43: Int32 = Int32(truncatingIfNeeded: v_ret_serialno_0)
                try store(v_serialno, Int32(v_conv43))
                try store(v_granpos, Int64(v_ret_gran_0))
                v_retval_0 = v_offset_0
                block = 14
                continue
            case 14: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__initial_pcmoffset(_ v_vf: Int64, _ v_vi: Int64) throws -> Int64 {
        var v_accumulated_0: Int64 = 0
        var v_accumulated_1: Int64 = 0
        var v_accumulated_2: Int64 = 0
        var v_accumulated_4: Int64 = 0
        var v_accumulated_5: Int64 = 0
        var v_call15: Int32 = 0
        var v_call21: Int64 = 0
        var v_conv: Int32 = 0
        var v_lastblock_0: Int64 = 0
        var v_lastblock_1: Int64 = 0
        var v_lastblock_3: Int64 = 0
        var v_og: Int64 = 0
        var v_op: Int64 = 0
        var v_sub: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
                v_op = try allocate(scaled(Int64(1), 48))
                stack.append(v_op)
                let v_os: Int64 = try displaced(v_vf, 168)
                let v_serialno1: Int64 = try displaced(v_os, 376)
                let v_value6: Int64 = try load(v_serialno1, Int64.self)
                v_conv = Int32(truncatingIfNeeded: v_value6)
                (v_lastblock_0, v_accumulated_0) = (-1, 0)
                block = 1
                continue
            case 1: // while.body
                let v_call: Int64 = try port__get_next_page(v_vf, v_og, -1)
                let v_cmp: Bool = v_call < 0
                if v_cmp {
                    v_accumulated_5 = v_accumulated_0
                    block = 12
                    continue
                }
                block = 2
                continue
            case 2: // if.end
                let v_call3: Int32 = try port_ogg_page_bos(v_og)
                let v_tobool: Bool = v_call3 != 0
                if v_tobool {
                    v_accumulated_5 = v_accumulated_0
                    block = 12
                    continue
                }
                block = 3
                continue
            case 3: // if.end5
                let v_call6: Int32 = try port_ogg_page_serialno(v_og)
                let v_cmp7: Bool = v_call6 != v_conv
                if v_cmp7 {
                    block = 1
                    continue
                }
                block = 4
                continue
            case 4: // if.end10
                let v_os11: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os11, v_og)
                (v_lastblock_1, v_accumulated_1) = (v_lastblock_0, v_accumulated_0)
                block = 5
                continue
            case 5: // while.cond13
                let v_os14: Int64 = try displaced(v_vf, 168)
                v_call15 = try port_ogg_stream_packetout(v_os14, v_op)
                let v_tobool16: Bool = v_call15 != 0
                if v_tobool16 {
                    block = 6
                    continue
                }
                block = 10
                continue
            case 6: // while.body17
                let v_cmp18: Bool = v_call15 > 0
                if v_cmp18 {
                    block = 7
                    continue
                }
                (v_lastblock_3, v_accumulated_4) = (v_lastblock_1, v_accumulated_1)
                block = 9
                continue
            case 7: // if.then20
                v_call21 = try port_vorbis_packet_blocksize(v_vi, v_op)
                let v_cmp22: Bool = v_call21 >= 0
                if v_cmp22 {
                    block = 8
                    continue
                }
                (v_lastblock_3, v_accumulated_4) = (v_lastblock_1, v_accumulated_1)
                block = 9
                continue
            case 8: // if.then24
                let v_cmp25: Bool = v_lastblock_1 != -1
                let v_add: Int64 = v_lastblock_1 &+ v_call21
                let v_shr: Int64 = v_add >> 2
                let v_add28: Int64 = v_accumulated_1 &+ v_shr
                v_accumulated_2 = v_cmp25 ? v_add28 : v_accumulated_1
                (v_lastblock_3, v_accumulated_4) = (v_call21, v_accumulated_2)
                block = 9
                continue
            case 9: // if.end31
                (v_lastblock_1, v_accumulated_1) = (v_lastblock_3, v_accumulated_4)
                block = 5
                continue
            case 10: // while.end
                let v_call32: Int64 = try port_ogg_page_granulepos(v_og)
                let v_cmp33: Bool = v_call32 != -1
                if v_cmp33 {
                    block = 11
                    continue
                }
                (v_lastblock_0, v_accumulated_0) = (v_lastblock_1, v_accumulated_1)
                block = 1
                continue
            case 11: // if.then35
                let v_call36: Int64 = try port_ogg_page_granulepos(v_og)
                v_sub = v_call36 &- v_accumulated_1
                v_accumulated_5 = v_sub
                block = 12
                continue
            case 12: // while.end38
                let v_cmp39: Bool = v_accumulated_5 < 0
                let v_spec_select: Int64 = v_cmp39 ? 0 : v_accumulated_5
                return v_spec_select
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__lookup_page_serialno(_ v_og: Int64, _ v_serialno_list: Int64, _ v_n: Int32) throws -> Int32 {
        let v_call: Int32 = try port_ogg_page_serialno(v_og)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_call)
        let v_call1: Int32 = try port__lookup_serialno(v_conv, v_serialno_list, v_n)
        return v_call1
    }

    func port__lookup_serialno(_ v_s: Int64, _ v_serialno_list: Int64, _ v_n: Int32) throws -> Int32 {
        var v_dec: Int32 = 0
        var v_incdec_ptr: Int64 = 0
        var v_n_addr_0: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_serialno_list_addr_0: Int64 = 0
        let v_tobool: Bool = v_serialno_list != 0
        if v_tobool {
            (v_serialno_list_addr_0, v_n_addr_0) = (v_serialno_list, v_n)
            loop1: while true {
                v_dec = v_n_addr_0 &+ -1
                let v_tobool1: Bool = v_n_addr_0 != 0
                if v_tobool1 {
                    let v_value16: Int64 = try load(v_serialno_list_addr_0, Int64.self)
                    let v_cmp: Bool = v_value16 == v_s
                    if v_cmp {
                        v_retval_0 = 1
                        break loop1
                    } else {
                        v_incdec_ptr = try displaced(v_serialno_list_addr_0, 8)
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

    func port__make_decode_ready(_ v_vf: Int64) throws -> Int32 {
        var v_retval_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value2: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp: Bool = v_value2 > 3
                if v_cmp {
                    v_retval_0 = 0
                    block = 6
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_ready_state1: Int64 = try displaced(v_vf, 128)
                let v_value9: Int32 = try load(v_ready_state1, Int32.self)
                let v_cmp2: Bool = v_value9 < 3
                if v_cmp2 {
                    v_retval_0 = -129
                    block = 6
                    continue
                }
                block = 2
                continue
            case 2: // if.end4
                let v_seekable: Int64 = try displaced(v_vf, 8)
                let v_value14: Int32 = try load(v_seekable, Int32.self)
                let v_tobool: Bool = v_value14 != 0
                if v_tobool {
                    block = 3
                    continue
                }
                block = 4
                continue
            case 3: // if.then5
                let v_vd: Int64 = try displaced(v_vf, 576)
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value21: Int64 = try load(v_vi, Int64.self)
                let v_current_link: Int64 = try displaced(v_vf, 144)
                let v_value23: Int32 = try load(v_current_link, Int32.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value23)
                let v_add_ptr: Int64 = try displaced(v_value21, addOffset(0, scaled(Int64(v_idx_ext), 56)))
                let v_call: Int32 = try port_vorbis_synthesis_init(v_vd, v_add_ptr)
                let v_tobool6: Bool = v_call != 0
                if v_tobool6 {
                    v_retval_0 = -137
                    block = 6
                    continue
                }
                block = 5
                continue
            case 4: // if.else
                let v_vd9: Int64 = try displaced(v_vf, 576)
                let v_vi10: Int64 = try displaced(v_vf, 104)
                let v_value33: Int64 = try load(v_vi10, Int64.self)
                let v_call11: Int32 = try port_vorbis_synthesis_init(v_vd9, v_value33)
                let v_tobool12: Bool = v_call11 != 0
                if v_tobool12 {
                    v_retval_0 = -137
                    block = 6
                    continue
                }
                block = 5
                continue
            case 5: // if.end15
                let v_vd16: Int64 = try displaced(v_vf, 576)
                let v_vb: Int64 = try displaced(v_vf, 720)
                _ = try port_vorbis_block_init(v_vd16, v_vb)
                let v_ready_state18: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state18, Int32(4))
                let v_bittrack: Int64 = try displaced(v_vf, 152)
                try store(v_bittrack, Double(Double(bitPattern: 0)))
                let v_samptrack: Int64 = try displaced(v_vf, 160)
                try store(v_samptrack, Double(Double(bitPattern: 0)))
                v_retval_0 = 0
                block = 6
                continue
            case 6: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__open_seekable2(_ v_vf: Int64) throws -> Int32 {
        var v_call: Int64 = 0
        var v_call25: Int64 = 0
        var v_call58: Int32 = 0
        var v_conv29: Int32 = 0
        var v_conv4: Int32 = 0
        var v_endgran: Int64 = 0
        var v_endserial: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_value6: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_endgran = try allocate(scaled(Int64(1), 8))
                stack.append(v_endgran)
                v_endserial = try allocate(scaled(Int64(1), 4))
                stack.append(v_endserial)
                let v_dataoffsets: Int64 = try displaced(v_vf, 80)
                let v_value4: Int64 = try load(v_dataoffsets, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value4, 0)
                v_value6 = try load(v_arrayidx, Int64.self)
                try store(v_endgran, Int64(-1))
                let v_os: Int64 = try displaced(v_vf, 168)
                let v_serialno: Int64 = try displaced(v_os, 376)
                let v_value10: Int64 = try load(v_serialno, Int64.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value10)
                try store(v_endserial, Int32(v_conv))
                let v_os2: Int64 = try displaced(v_vf, 168)
                let v_serialno3: Int64 = try displaced(v_os2, 376)
                let v_value15: Int64 = try load(v_serialno3, Int64.self)
                v_conv4 = Int32(truncatingIfNeeded: v_value15)
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value18: Int64 = try load(v_vi, Int64.self)
                v_call = try port__initial_pcmoffset(v_vf, v_value18)
                let v_callbacks: Int64 = try displaced(v_vf, 912)
                let v_seek_func: Int64 = try displaced(v_callbacks, 8)
                let v_value23: Int64 = try load(v_seek_func, Int64.self)
                let v_tobool: Bool = v_value23 != 0
                if v_tobool {
                    block = 1
                    continue
                }
                block = 3
                continue
            case 1: // land.lhs.true
                let v_callbacks5: Int64 = try displaced(v_vf, 912)
                let v_tell_func: Int64 = try displaced(v_callbacks5, 24)
                let v_value31: Int64 = try load(v_tell_func, Int64.self)
                let v_tobool6: Bool = v_value31 != 0
                if v_tobool6 {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // if.then
                let v_callbacks7: Int64 = try displaced(v_vf, 912)
                let v_seek_func8: Int64 = try displaced(v_callbacks7, 8)
                let v_value37: Int64 = try load(v_seek_func8, Int64.self)
                let v_datasource: Int64 = try displaced(v_vf, 0)
                let v_value39: Int64 = try load(v_datasource, Int64.self)
                _ = try dispatch_Int64_Int64_Int32_Int32(v_value37, v_value39, 0, 2)
                let v_callbacks10: Int64 = try displaced(v_vf, 912)
                let v_tell_func11: Int64 = try displaced(v_callbacks10, 24)
                let v_value43: Int64 = try load(v_tell_func11, Int64.self)
                let v_datasource12: Int64 = try displaced(v_vf, 0)
                let v_value45: Int64 = try load(v_datasource12, Int64.self)
                let v_call13: Int64 = try dispatch_Int64_Int64(v_value43, v_value45)
                let v_end14: Int64 = try displaced(v_vf, 24)
                try store(v_end14, Int64(v_call13))
                let v_offset: Int64 = try displaced(v_vf, 16)
                try store(v_offset, Int64(v_call13))
                block = 4
                continue
            case 3: // if.else
                let v_end15: Int64 = try displaced(v_vf, 24)
                try store(v_end15, Int64(-1))
                let v_offset16: Int64 = try displaced(v_vf, 16)
                try store(v_offset16, Int64(-1))
                block = 4
                continue
            case 4: // if.end
                let v_end17: Int64 = try displaced(v_vf, 24)
                let v_value59: Int64 = try load(v_end17, Int64.self)
                let v_cmp: Bool = v_value59 == -1
                if v_cmp {
                    v_retval_0 = -131
                    block = 11
                    continue
                }
                block = 5
                continue
            case 5: // if.end20
                let v_end21: Int64 = try displaced(v_vf, 24)
                let v_value65: Int64 = try load(v_end21, Int64.self)
                let v_serialnos: Int64 = try displaced(v_vf, 88)
                let v_value67: Int64 = try load(v_serialnos, Int64.self)
                let v_add_ptr: Int64 = try displaced(v_value67, 16)
                let v_serialnos22: Int64 = try displaced(v_vf, 88)
                let v_value70: Int64 = try load(v_serialnos22, Int64.self)
                let v_arrayidx23: Int64 = try displaced(v_value70, 8)
                let v_value72: Int64 = try load(v_arrayidx23, Int64.self)
                let v_conv24: Int32 = Int32(truncatingIfNeeded: v_value72)
                v_call25 = try port__get_prev_page_serial(v_vf, v_value65, v_add_ptr, v_conv24, v_endserial, v_endgran)
                let v_cmp26: Bool = v_call25 < 0
                if v_cmp26 {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // if.then28
                v_conv29 = Int32(truncatingIfNeeded: v_call25)
                v_retval_0 = v_conv29
                block = 11
                continue
            case 7: // if.end30
                let v_value82: Int64 = try load(v_endgran, Int64.self)
                let v_value83: Int32 = try load(v_endserial, Int32.self)
                let v_serialnos31: Int64 = try displaced(v_vf, 88)
                let v_value85: Int64 = try load(v_serialnos31, Int64.self)
                let v_add_ptr32: Int64 = try displaced(v_value85, 16)
                let v_serialnos33: Int64 = try displaced(v_vf, 88)
                let v_value88: Int64 = try load(v_serialnos33, Int64.self)
                let v_arrayidx34: Int64 = try displaced(v_value88, 8)
                let v_value90: Int64 = try load(v_arrayidx34, Int64.self)
                let v_conv35: Int32 = Int32(truncatingIfNeeded: v_value90)
                let v_call36: Int32 = try port__bisect_forward_serialno(v_vf, 0, v_value6, v_call25, v_value82, v_value83, v_add_ptr32, v_conv35, 0)
                let v_cmp37: Bool = v_call36 < 0
                if v_cmp37 {
                    v_retval_0 = -128
                    block = 11
                    continue
                }
                block = 8
                continue
            case 8: // if.end40
                let v_offsets: Int64 = try displaced(v_vf, 72)
                let v_value98: Int64 = try load(v_offsets, Int64.self)
                let v_arrayidx41: Int64 = try displaced(v_value98, 0)
                try store(v_arrayidx41, Int64(0))
                let v_conv42: Int64 = Int64(truncatingIfNeeded: v_conv4)
                let v_serialnos43: Int64 = try displaced(v_vf, 88)
                let v_value103: Int64 = try load(v_serialnos43, Int64.self)
                let v_arrayidx44: Int64 = try displaced(v_value103, 0)
                try store(v_arrayidx44, Int64(v_conv42))
                let v_dataoffsets45: Int64 = try displaced(v_vf, 80)
                let v_value107: Int64 = try load(v_dataoffsets45, Int64.self)
                let v_arrayidx46: Int64 = try displaced(v_value107, 0)
                try store(v_arrayidx46, Int64(v_value6))
                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                let v_value111: Int64 = try load(v_pcmlengths, Int64.self)
                let v_arrayidx47: Int64 = try displaced(v_value111, 0)
                try store(v_arrayidx47, Int64(v_call))
                let v_pcmlengths48: Int64 = try displaced(v_vf, 96)
                let v_value115: Int64 = try load(v_pcmlengths48, Int64.self)
                let v_arrayidx49: Int64 = try displaced(v_value115, 8)
                let v_value117: Int64 = try load(v_arrayidx49, Int64.self)
                let v_sub: Int64 = v_value117 &- v_call
                try store(v_arrayidx49, Int64(v_sub))
                let v_pcmlengths50: Int64 = try displaced(v_vf, 96)
                let v_value121: Int64 = try load(v_pcmlengths50, Int64.self)
                let v_arrayidx51: Int64 = try displaced(v_value121, 8)
                let v_value123: Int64 = try load(v_arrayidx51, Int64.self)
                let v_cmp52: Bool = v_value123 < 0
                if v_cmp52 {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then54
                let v_pcmlengths55: Int64 = try displaced(v_vf, 96)
                let v_value129: Int64 = try load(v_pcmlengths55, Int64.self)
                let v_arrayidx56: Int64 = try displaced(v_value129, 8)
                try store(v_arrayidx56, Int64(0))
                block = 10
                continue
            case 10: // if.end57
                v_call58 = try port_ov_raw_seek(v_vf, v_value6)
                v_retval_0 = v_call58
                block = 11
                continue
            case 11: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__ov_64_seek_lap(_ v_vf: Int64, _ v_pos: Int64, _ v_localseek: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call12: Int32 = 0
        var v_call16: Int32 = 0
        var v_call3: Int64 = 0
        var v_call4: Int32 = 0
        var v_call6: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_pcm: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_shr: Int32 = 0
        var v_value21: Int32 = 0
        var v_value31: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_pcm = try allocate(scaled(Int64(1), 8))
        stack.append(v_pcm)
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value5: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value5 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            v_call = try port__ov_initset(v_vf)
            let v_tobool: Bool = v_call != 0
            if v_tobool {
                v_retval_0 = v_call
            } else {
                v_call3 = try port_ov_info(v_vf, -1)
                v_call4 = try port_ov_halfrate_p(v_vf)
                let v_channels: Int64 = try displaced(v_call3, 4)
                v_value21 = try load(v_channels, Int32.self)
                let v_call5: Int32 = try port_vorbis_info_blocksize(v_call3, 0)
                let v_add: Int32 = 1 &+ v_call4
                v_shr = v_call5 >> v_add
                let v_vd: Int64 = try displaced(v_vf, 576)
                v_call6 = try port_vorbis_window(v_vd, 0)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value21)
                let v_mul: Int64 = 8 &* v_conv
                v_value31 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value31)
                v_i_0 = 0
                loop3: while true {
                    let v_cmp7: Bool = v_i_0 < v_value21
                    if v_cmp7 {
                        let v_conv9: Int64 = Int64(truncatingIfNeeded: v_shr)
                        let v_mul10: Int64 = 4 &* v_conv9
                        let v_value42 = try allocate(scaled(Int64(v_mul10), 1))
                        stack.append(v_value42)
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx: Int64 = try displaced(v_value31, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        try store(v_arrayidx, Int64(v_value42))
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop3
                    } else {
                        break loop3
                    }
                }
                let v_vd11: Int64 = try displaced(v_vf, 576)
                try port__ov_getlap(v_vf, v_call3, v_vd11, v_value31, v_shr)
                v_call12 = try dispatch_Int64_Int64_Int32(v_localseek, v_vf, v_pos)
                let v_tobool13: Bool = v_call12 != 0
                if v_tobool13 {
                    v_retval_0 = v_call12
                } else {
                    v_call16 = try port__ov_initprime(v_vf)
                    let v_tobool17: Bool = v_call16 != 0
                    if v_tobool17 {
                        v_retval_0 = v_call16
                    } else {
                        let v_call20: Int64 = try port_ov_info(v_vf, -1)
                        let v_channels21: Int64 = try displaced(v_call20, 4)
                        let v_value61: Int32 = try load(v_channels21, Int32.self)
                        let v_call22: Int32 = try port_vorbis_info_blocksize(v_call20, 0)
                        let v_add23: Int32 = 1 &+ v_call4
                        let v_shr24: Int32 = v_call22 >> v_add23
                        let v_vd25: Int64 = try displaced(v_vf, 576)
                        let v_call26: Int64 = try port_vorbis_window(v_vd25, 0)
                        let v_vd27: Int64 = try displaced(v_vf, 576)
                        _ = try port_vorbis_synthesis_lapout(v_vd27, v_pcm)
                        let v_value70: Int64 = try load(v_pcm, Int64.self)
                        try port__ov_splice(v_value70, v_value31, v_shr, v_shr24, v_value21, v_value61, v_call6, v_call26)
                        v_retval_0 = 0
                    }
                }
            }
        }
        return v_retval_0
    }

    func port__ov_d_seek_lap(_ v_vf: Int64, _ v_pos: Double, _ v_localseek: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call12: Int32 = 0
        var v_call16: Int32 = 0
        var v_call3: Int64 = 0
        var v_call4: Int32 = 0
        var v_call6: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_pcm: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_shr: Int32 = 0
        var v_value21: Int32 = 0
        var v_value31: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_pcm = try allocate(scaled(Int64(1), 8))
        stack.append(v_pcm)
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value5: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value5 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            v_call = try port__ov_initset(v_vf)
            let v_tobool: Bool = v_call != 0
            if v_tobool {
                v_retval_0 = v_call
            } else {
                v_call3 = try port_ov_info(v_vf, -1)
                v_call4 = try port_ov_halfrate_p(v_vf)
                let v_channels: Int64 = try displaced(v_call3, 4)
                v_value21 = try load(v_channels, Int32.self)
                let v_call5: Int32 = try port_vorbis_info_blocksize(v_call3, 0)
                let v_add: Int32 = 1 &+ v_call4
                v_shr = v_call5 >> v_add
                let v_vd: Int64 = try displaced(v_vf, 576)
                v_call6 = try port_vorbis_window(v_vd, 0)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_value21)
                let v_mul: Int64 = 8 &* v_conv
                v_value31 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value31)
                v_i_0 = 0
                loop3: while true {
                    let v_cmp7: Bool = v_i_0 < v_value21
                    if v_cmp7 {
                        let v_conv9: Int64 = Int64(truncatingIfNeeded: v_shr)
                        let v_mul10: Int64 = 4 &* v_conv9
                        let v_value42 = try allocate(scaled(Int64(v_mul10), 1))
                        stack.append(v_value42)
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx: Int64 = try displaced(v_value31, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        try store(v_arrayidx, Int64(v_value42))
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop3
                    } else {
                        break loop3
                    }
                }
                let v_vd11: Int64 = try displaced(v_vf, 576)
                try port__ov_getlap(v_vf, v_call3, v_vd11, v_value31, v_shr)
                v_call12 = try dispatch_Int64_Double_Int32(v_localseek, v_vf, v_pos)
                let v_tobool13: Bool = v_call12 != 0
                if v_tobool13 {
                    v_retval_0 = v_call12
                } else {
                    v_call16 = try port__ov_initprime(v_vf)
                    let v_tobool17: Bool = v_call16 != 0
                    if v_tobool17 {
                        v_retval_0 = v_call16
                    } else {
                        let v_call20: Int64 = try port_ov_info(v_vf, -1)
                        let v_channels21: Int64 = try displaced(v_call20, 4)
                        let v_value61: Int32 = try load(v_channels21, Int32.self)
                        let v_call22: Int32 = try port_vorbis_info_blocksize(v_call20, 0)
                        let v_add23: Int32 = 1 &+ v_call4
                        let v_shr24: Int32 = v_call22 >> v_add23
                        let v_vd25: Int64 = try displaced(v_vf, 576)
                        let v_call26: Int64 = try port_vorbis_window(v_vd25, 0)
                        let v_vd27: Int64 = try displaced(v_vf, 576)
                        _ = try port_vorbis_synthesis_lapout(v_vd27, v_pcm)
                        let v_value70: Int64 = try load(v_pcm, Int64.self)
                        try port__ov_splice(v_value70, v_value31, v_shr, v_shr24, v_value21, v_value61, v_call6, v_call26)
                        v_retval_0 = 0
                    }
                }
            }
        }
        return v_retval_0
    }

    func port__ov_getlap(_ v_vf: Int64, _ v_vi: Int64, _ v_vd: Int64, _ v_lappcm: Int64, _ v_lapsize: Int32) throws -> Void {
        var v_add: Int32 = 0
        var v_call: Int32 = 0
        var v_call19: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc37: Int32 = 0
        var v_inc60: Int32 = 0
        var v_lapcount_0: Int32 = 0
        var v_lapcount_1: Int32 = 0
        var v_pcm: Int64 = 0
        var v_spec_select: Int32 = 0
        var v_spec_select42: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_pcm = try allocate(scaled(Int64(1), 8))
                stack.append(v_pcm)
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
                v_call = try port_vorbis_synthesis_pcmout(v_vd, v_pcm)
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
                let v_channels: Int64 = try displaced(v_vi, 4)
                let v_value32: Int32 = try load(v_channels, Int32.self)
                let v_cmp4: Bool = v_i_0 < v_value32
                if v_cmp4 {
                    block = 5
                    continue
                }
                block = 6
                continue
            case 5: // for.body
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_lappcm, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value38: Int64 = try load(v_arrayidx, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_lapcount_0)
                let v_add_ptr: Int64 = try displaced(v_value38, addOffset(0, scaled(Int64(v_idx_ext), 4)))
                let v_value41: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx6: Int64 = try displaced(v_value41, addOffset(0, scaled(Int64(v_idxprom5), 8)))
                let v_value44: Int64 = try load(v_arrayidx6, Int64.self)
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_spec_select)
                let v_mul: Int64 = 4 &* v_conv
                try port_llvm_memcpy_p0_p0_i64(v_add_ptr, v_value44, v_mul, false)
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 4
                continue
            case 6: // for.end
                v_add = v_lapcount_0 &+ v_spec_select
                _ = try port_vorbis_synthesis_read(v_vd, v_spec_select)
                v_lapcount_1 = v_add
                block = 8
                continue
            case 7: // if.else
                let v_call8: Int32 = try port__fetch_and_process_packet(v_vf, 0, 1, 0)
                let v_cmp9: Bool = v_call8 == -2
                if v_cmp9 {
                    block = 9
                    continue
                }
                v_lapcount_1 = v_lapcount_0
                block = 8
                continue
            case 8: // if.end13
                v_lapcount_0 = v_lapcount_1
                block = 1
                continue
            case 9: // while.end
                let v_cmp14: Bool = v_lapcount_0 < v_lapsize
                if v_cmp14 {
                    block = 10
                    continue
                }
                block = 17
                continue
            case 10: // if.then16
                let v_vd18: Int64 = try displaced(v_vf, 576)
                v_call19 = try port_vorbis_synthesis_lapout(v_vd18, v_pcm)
                let v_cmp20: Bool = v_call19 == 0
                if v_cmp20 {
                    v_i_1 = 0
                    block = 11
                    continue
                }
                block = 13
                continue
            case 11: // for.cond23
                let v_channels24: Int64 = try displaced(v_vi, 4)
                let v_value74: Int32 = try load(v_channels24, Int32.self)
                let v_cmp25: Bool = v_i_1 < v_value74
                if v_cmp25 {
                    block = 12
                    continue
                }
                block = 17
                continue
            case 12: // for.body27
                let v_idxprom28: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx29: Int64 = try displaced(v_lappcm, addOffset(0, scaled(Int64(v_idxprom28), 8)))
                let v_value79: Int64 = try load(v_arrayidx29, Int64.self)
                let v_idx_ext30: Int64 = Int64(truncatingIfNeeded: v_lapcount_0)
                let v_add_ptr31: Int64 = try displaced(v_value79, addOffset(0, scaled(Int64(v_idx_ext30), 4)))
                let v_conv32: Int64 = Int64(truncatingIfNeeded: v_lapsize)
                let v_mul33: Int64 = 4 &* v_conv32
                let v_conv34: Int64 = Int64(truncatingIfNeeded: v_lapcount_0)
                let v_sub35: Int64 = v_mul33 &- v_conv34
                try port_llvm_memset_p0_i64(v_add_ptr31, 0, v_sub35, false)
                v_inc37 = v_i_1 &+ 1
                v_i_1 = v_inc37
                block = 11
                continue
            case 13: // if.else39
                let v_sub40: Int32 = v_lapsize &- v_lapcount_0
                let v_cmp41: Bool = v_call19 > v_sub40
                let v_sub44: Int32 = v_lapsize &- v_lapcount_0
                v_spec_select42 = v_cmp41 ? v_sub44 : v_call19
                v_i_2 = 0
                block = 14
                continue
            case 14: // for.cond46
                let v_channels47: Int64 = try displaced(v_vi, 4)
                let v_value99: Int32 = try load(v_channels47, Int32.self)
                let v_cmp48: Bool = v_i_2 < v_value99
                if v_cmp48 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // for.body50
                let v_idxprom51: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx52: Int64 = try displaced(v_lappcm, addOffset(0, scaled(Int64(v_idxprom51), 8)))
                let v_value105: Int64 = try load(v_arrayidx52, Int64.self)
                let v_idx_ext53: Int64 = Int64(truncatingIfNeeded: v_lapcount_0)
                let v_add_ptr54: Int64 = try displaced(v_value105, addOffset(0, scaled(Int64(v_idx_ext53), 4)))
                let v_value108: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom55: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx56: Int64 = try displaced(v_value108, addOffset(0, scaled(Int64(v_idxprom55), 8)))
                let v_value111: Int64 = try load(v_arrayidx56, Int64.self)
                let v_conv57: Int64 = Int64(truncatingIfNeeded: v_spec_select42)
                let v_mul58: Int64 = 4 &* v_conv57
                try port_llvm_memcpy_p0_p0_i64(v_add_ptr54, v_value111, v_mul58, false)
                v_inc60 = v_i_2 &+ 1
                v_i_2 = v_inc60
                block = 14
                continue
            case 16: // for.end61
                let _: Int32 = v_lapcount_0 &+ v_spec_select42
                block = 17
                continue
            case 17: // if.end64
                return
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__ov_initprime(_ v_vf: Int64) throws -> Int32 {
        var v_call4: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_vd1: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_vd1 = try displaced(v_vf, 576)
                block = 1
                continue
            case 1: // while.body
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value6: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp: Bool = v_value6 == 4
                if v_cmp {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // if.then
                let v_call: Int32 = try port_vorbis_synthesis_pcmout(v_vd1, 0)
                let v_tobool: Bool = v_call != 0
                if v_tobool {
                    v_retval_0 = 0
                    block = 4
                    continue
                }
                block = 3
                continue
            case 3: // if.end3
                v_call4 = try port__fetch_and_process_packet(v_vf, 0, 1, 0)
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
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    func port__ov_initset(_ v_vf: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_retval_0: Int32 = 0
        loop1: while true {
            let v_ready_state: Int64 = try displaced(v_vf, 128)
            let v_value5: Int32 = try load(v_ready_state, Int32.self)
            let v_cmp: Bool = v_value5 == 4
            if v_cmp {
                v_retval_0 = 0
                break loop1
            } else {
                v_call = try port__fetch_and_process_packet(v_vf, 0, 1, 0)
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

    func port__ov_open1(_ v_f: Int64, _ v_vf: Int64, _ v_initial: Int64, _ v_ibytes: Int64, _ v_callbacks: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call20: Int32 = 0
        var v_cond: Int32 = 0
        var v_serialno_list: Int64 = 0
        var v_serialno_list_size: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_serialno_list = try allocate(scaled(Int64(1), 8))
        stack.append(v_serialno_list)
        v_serialno_list_size = try allocate(scaled(Int64(1), 4))
        stack.append(v_serialno_list_size)
        let v_tobool: Bool = v_f != 0
        let v_seek_func: Int64 = try displaced(v_callbacks, 8)
        let v_value9: Int64 = try load(v_seek_func, Int64.self)
        let v_tobool1: Bool = v_value9 != 0
        let v_or_cond: Bool = v_tobool ? v_tobool1 : false
        if v_or_cond {
            let v_seek_func2: Int64 = try displaced(v_callbacks, 8)
            let v_value17: Int64 = try load(v_seek_func2, Int64.self)
            v_call = try dispatch_Int64_Int64_Int32_Int32(v_value17, v_f, 0, 1)
            v_cond = v_call
        } else {
            v_cond = -1
        }
        try store(v_serialno_list, Int64(0))
        try store(v_serialno_list_size, Int32(0))
        try port_llvm_memset_p0_i64(v_vf, 0, 944, false)
        let v_datasource: Int64 = try displaced(v_vf, 0)
        try store(v_datasource, Int64(v_f))
        let v_callbacks3: Int64 = try displaced(v_vf, 912)
        try port_llvm_memcpy_p0_p0_i64(v_callbacks3, v_callbacks, 32, false)
        let v_oy: Int64 = try displaced(v_vf, 32)
        _ = try port_ogg_sync_init(v_oy)
        let v_tobool5: Bool = v_initial != 0
        if v_tobool5 {
            let v_oy6: Int64 = try displaced(v_vf, 32)
            let v_call7: Int64 = try port_ogg_sync_buffer(v_oy6, v_ibytes)
            try port_llvm_memcpy_p0_p0_i64(v_call7, v_initial, v_ibytes, false)
            let v_oy8: Int64 = try displaced(v_vf, 32)
            _ = try port_ogg_sync_wrote(v_oy8, v_ibytes)
        } else {
        }
        let v_cmp: Bool = v_cond != -1
        if v_cmp {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            try store(v_seekable, Int32(1))
        } else {
        }
        let v_links: Int64 = try displaced(v_vf, 64)
        try store(v_links, Int32(1))
        let v_links12: Int64 = try displaced(v_vf, 64)
        let v_value55: Int32 = try load(v_links12, Int32.self)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value55)
        let v_call13: Int64 = try port_calloc(v_conv, 56)
        let v_vi: Int64 = try displaced(v_vf, 104)
        try store(v_vi, Int64(v_call13))
        let v_links14: Int64 = try displaced(v_vf, 64)
        let v_value62: Int32 = try load(v_links14, Int32.self)
        let v_conv15: Int64 = Int64(truncatingIfNeeded: v_value62)
        let v_call16: Int64 = try port_calloc(v_conv15, 32)
        let v_vc: Int64 = try displaced(v_vf, 112)
        try store(v_vc, Int64(v_call16))
        let v_os: Int64 = try displaced(v_vf, 168)
        _ = try port_ogg_stream_init(v_os, -1)
        let v_vi18: Int64 = try displaced(v_vf, 104)
        let v_value71: Int64 = try load(v_vi18, Int64.self)
        let v_vc19: Int64 = try displaced(v_vf, 112)
        let v_value73: Int64 = try load(v_vc19, Int64.self)
        v_call20 = try port__fetch_headers(v_vf, v_value71, v_value73, v_serialno_list, v_serialno_list_size, 0)
        let v_cmp21: Bool = v_call20 < 0
        if v_cmp21 {
            let v_datasource24: Int64 = try displaced(v_vf, 0)
            try store(v_datasource24, Int64(0))
            _ = try port_ov_clear(v_vf)
        } else {
            let v_value86: Int32 = try load(v_serialno_list_size, Int32.self)
            let v_add: Int32 = v_value86 &+ 2
            let v_conv26: Int64 = Int64(truncatingIfNeeded: v_add)
            let v_call27: Int64 = try port_calloc(v_conv26, 8)
            let v_serialnos: Int64 = try displaced(v_vf, 88)
            try store(v_serialnos, Int64(v_call27))
            let v_os28: Int64 = try displaced(v_vf, 168)
            let v_serialno: Int64 = try displaced(v_os28, 376)
            let v_value94: Int64 = try load(v_serialno, Int64.self)
            let v_current_serialno: Int64 = try displaced(v_vf, 136)
            try store(v_current_serialno, Int64(v_value94))
            let v_serialnos29: Int64 = try displaced(v_vf, 88)
            let v_value98: Int64 = try load(v_serialnos29, Int64.self)
            let v_arrayidx: Int64 = try displaced(v_value98, 0)
            try store(v_arrayidx, Int64(v_value94))
            let v_value101: Int32 = try load(v_serialno_list_size, Int32.self)
            let v_conv30: Int64 = Int64(truncatingIfNeeded: v_value101)
            let v_serialnos31: Int64 = try displaced(v_vf, 88)
            let v_value104: Int64 = try load(v_serialnos31, Int64.self)
            let v_arrayidx32: Int64 = try displaced(v_value104, 8)
            try store(v_arrayidx32, Int64(v_conv30))
            let v_serialnos33: Int64 = try displaced(v_vf, 88)
            let v_value108: Int64 = try load(v_serialnos33, Int64.self)
            let v_add_ptr: Int64 = try displaced(v_value108, 16)
            let v_value110: Int64 = try load(v_serialno_list, Int64.self)
            let v_value111: Int32 = try load(v_serialno_list_size, Int32.self)
            let v_conv34: Int64 = Int64(truncatingIfNeeded: v_value111)
            let v_mul: Int64 = v_conv34 &* 8
            try port_llvm_memcpy_p0_p0_i64(v_add_ptr, v_value110, v_mul, false)
            let v_call35: Int64 = try port_calloc(1, 8)
            let v_offsets: Int64 = try displaced(v_vf, 72)
            try store(v_offsets, Int64(v_call35))
            let v_call36: Int64 = try port_calloc(1, 8)
            let v_dataoffsets: Int64 = try displaced(v_vf, 80)
            try store(v_dataoffsets, Int64(v_call36))
            let v_offsets37: Int64 = try displaced(v_vf, 72)
            let v_value122: Int64 = try load(v_offsets37, Int64.self)
            let v_arrayidx38: Int64 = try displaced(v_value122, 0)
            try store(v_arrayidx38, Int64(0))
            let v_offset: Int64 = try displaced(v_vf, 16)
            let v_value126: Int64 = try load(v_offset, Int64.self)
            let v_dataoffsets39: Int64 = try displaced(v_vf, 80)
            let v_value128: Int64 = try load(v_dataoffsets39, Int64.self)
            let v_arrayidx40: Int64 = try displaced(v_value128, 0)
            try store(v_arrayidx40, Int64(v_value126))
            let v_ready_state: Int64 = try displaced(v_vf, 128)
            try store(v_ready_state, Int32(1))
        }
        let v_value134: Int64 = try load(v_serialno_list, Int64.self)
        let v_tobool42: Bool = v_value134 != 0
        if v_tobool42 {
            let v_value139: Int64 = try load(v_serialno_list, Int64.self)
            try port_free(v_value139)
        } else {
        }
        return v_call20
    }

    func port__ov_open2(_ v_vf: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_retval_0: Int32 = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value2: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value2 != 1
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_ready_state1: Int64 = try displaced(v_vf, 128)
            try store(v_ready_state1, Int32(2))
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value11: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value11 != 0
            if v_tobool {
                v_call = try port__open_seekable2(v_vf)
                let v_tobool3: Bool = v_call != 0
                if v_tobool3 {
                    let v_datasource: Int64 = try displaced(v_vf, 0)
                    try store(v_datasource, Int64(0))
                    _ = try port_ov_clear(v_vf)
                    v_retval_0 = v_call
                } else {
                    v_retval_0 = v_call
                }
            } else {
                let v_ready_state7: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state7, Int32(3))
                v_retval_0 = 0
            }
        }
        return v_retval_0
    }

    func port__ov_splice(_ v_pcm: Int64, _ v_lappcm: Int64, _ v_n1: Int32, _ v_n2: Int32, _ v_ch1: Int32, _ v_ch2: Int32, _ v_w1: Int64, _ v_w2: Int64) throws -> Void {
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc22: Int32 = 0
        var v_inc47: Int32 = 0
        var v_inc50: Int32 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_spec_select: Int32 = 0
        var v_spec_select31: Int64 = 0
        var v_value25: Int64 = 0
        var v_value28: Int64 = 0
        var v_value69: Int64 = 0
        let v_cmp: Bool = v_n1 > v_n2
        v_spec_select = v_cmp ? v_n2 : v_n1
        v_spec_select31 = v_cmp ? v_w2 : v_w1
        v_j_0 = 0
        loop1: while true {
            let v_cmp1: Bool = v_j_0 < v_ch1
            let v_cmp2: Bool = v_j_0 < v_ch2
            let v_spec_select32: Bool = v_cmp1 ? v_cmp2 : false
            if v_spec_select32 {
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx: Int64 = try displaced(v_lappcm, addOffset(0, scaled(Int64(v_idxprom), 8)))
                v_value25 = try load(v_arrayidx, Int64.self)
                let v_idxprom3: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx4: Int64 = try displaced(v_pcm, addOffset(0, scaled(Int64(v_idxprom3), 8)))
                v_value28 = try load(v_arrayidx4, Int64.self)
                v_i_0 = 0
                loop3: while true {
                    let v_cmp6: Bool = v_i_0 < v_spec_select
                    if v_cmp6 {
                        let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx9: Int64 = try displaced(v_spec_select31, addOffset(0, scaled(Int64(v_idxprom8), 4)))
                        let v_value38: Float = try load(v_arrayidx9, Float.self)
                        let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx11: Int64 = try displaced(v_spec_select31, addOffset(0, scaled(Int64(v_idxprom10), 4)))
                        let v_value41: Float = try load(v_arrayidx11, Float.self)
                        let v_mul: Float = v_value38 * v_value41
                        let v_conv: Double = Double(v_mul)
                        let v_sub: Double = Double(bitPattern: 4607182418800017408) - v_conv
                        let v_conv12: Float = Float(v_sub)
                        let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx14: Int64 = try displaced(v_value28, addOffset(0, scaled(Int64(v_idxprom13), 4)))
                        let v_value48: Float = try load(v_arrayidx14, Float.self)
                        let v_mul15: Float = v_value48 * v_mul
                        let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx17: Int64 = try displaced(v_value25, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                        let v_value52: Float = try load(v_arrayidx17, Float.self)
                        let v_mul18: Float = v_value52 * v_conv12
                        let v_add: Float = v_mul15 + v_mul18
                        let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_i_0)
                        let v_arrayidx20: Int64 = try displaced(v_value28, addOffset(0, scaled(Int64(v_idxprom19), 4)))
                        try store(v_arrayidx20, Float(v_add))
                        v_inc = v_i_0 &+ 1
                        v_i_0 = v_inc
                        continue loop3
                    } else {
                        break loop3
                    }
                }
                v_inc22 = v_j_0 &+ 1
                v_j_0 = v_inc22
                continue loop1
            } else {
                v_j_1 = v_j_0
                break loop1
            }
        }
        loop6: while true {
            let v_cmp25: Bool = v_j_1 < v_ch2
            if v_cmp25 {
                let v_idxprom29: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx30: Int64 = try displaced(v_pcm, addOffset(0, scaled(Int64(v_idxprom29), 8)))
                v_value69 = try load(v_arrayidx30, Int64.self)
                v_i_1 = 0
                loop8: while true {
                    let v_cmp32: Bool = v_i_1 < v_spec_select
                    if v_cmp32 {
                        let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx37: Int64 = try displaced(v_spec_select31, addOffset(0, scaled(Int64(v_idxprom36), 4)))
                        let v_value79: Float = try load(v_arrayidx37, Float.self)
                        let v_idxprom38: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx39: Int64 = try displaced(v_spec_select31, addOffset(0, scaled(Int64(v_idxprom38), 4)))
                        let v_value82: Float = try load(v_arrayidx39, Float.self)
                        let v_mul40: Float = v_value79 * v_value82
                        let v_idxprom41: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx42: Int64 = try displaced(v_value69, addOffset(0, scaled(Int64(v_idxprom41), 4)))
                        let v_value86: Float = try load(v_arrayidx42, Float.self)
                        let v_mul43: Float = v_value86 * v_mul40
                        let v_idxprom44: Int64 = Int64(truncatingIfNeeded: v_i_1)
                        let v_arrayidx45: Int64 = try displaced(v_value69, addOffset(0, scaled(Int64(v_idxprom44), 4)))
                        try store(v_arrayidx45, Float(v_mul43))
                        v_inc47 = v_i_1 &+ 1
                        v_i_1 = v_inc47
                        continue loop8
                    } else {
                        break loop8
                    }
                }
                v_inc50 = v_j_1 &+ 1
                v_j_1 = v_inc50
                continue loop6
            } else {
                break loop6
            }
        }
        return
    }

    func port__seek_helper(_ v_vf: Int64, _ v_offset: Int64) throws -> Int32 {
        var v_retval_0: Int32 = 0
        let v_datasource: Int64 = try displaced(v_vf, 0)
        let v_value3: Int64 = try load(v_datasource, Int64.self)
        let v_tobool: Bool = v_value3 != 0
        if v_tobool {
            let v_offset1: Int64 = try displaced(v_vf, 16)
            let v_value10: Int64 = try load(v_offset1, Int64.self)
            let v_cmp: Bool = v_value10 != v_offset
            if v_cmp {
                let v_callbacks: Int64 = try displaced(v_vf, 912)
                let v_seek_func: Int64 = try displaced(v_callbacks, 8)
                let v_value16: Int64 = try load(v_seek_func, Int64.self)
                let v_tobool3: Bool = v_value16 != 0
                if v_tobool3 {
                    let v_callbacks4: Int64 = try displaced(v_vf, 912)
                    let v_seek_func5: Int64 = try displaced(v_callbacks4, 8)
                    let v_value22: Int64 = try load(v_seek_func5, Int64.self)
                    let v_datasource6: Int64 = try displaced(v_vf, 0)
                    let v_value24: Int64 = try load(v_datasource6, Int64.self)
                    let v_call: Int32 = try dispatch_Int64_Int64_Int32_Int32(v_value22, v_value24, v_offset, 0)
                    let v_cmp7: Bool = v_call == -1
                    if v_cmp7 {
                        v_retval_0 = -128
                    } else {
                        let v_offset9: Int64 = try displaced(v_vf, 16)
                        try store(v_offset9, Int64(v_offset))
                        let v_oy: Int64 = try displaced(v_vf, 32)
                        _ = try port_ogg_sync_reset(v_oy)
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

    func port_host_is_big_endian() throws -> Int32 {
        let v_conv: Int32 = Int32(truncatingIfNeeded: UInt8(bitPattern: -50))
        let v_cmp: Bool = v_conv == 254
        let v__: Int32 = v_cmp ? 1 : 0
        return v__
    }

    @_spi(Port) public func port_ov_bitrate(_ v_vf: Int64, _ v_i: Int32) throws -> Int64 {
        var v_add14: Int64 = 0
        var v_bits_0: Int64 = 0
        var v_call: Int64 = 0
        var v_conv18: Int64 = 0
        var v_conv34: Int64 = 0
        var v_div67: Int64 = 0
        var v_i9_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_value103: Int64 = 0
        var v_value144: Int64 = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value3: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value3 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_links: Int64 = try displaced(v_vf, 64)
            let v_value10: Int32 = try load(v_links, Int32.self)
            let v_cmp1: Bool = v_i >= v_value10
            if v_cmp1 {
                v_retval_0 = -131
            } else {
                let v_seekable: Int64 = try displaced(v_vf, 8)
                let v_value15: Int32 = try load(v_seekable, Int32.self)
                let v_tobool: Bool = v_value15 == 0
                let v_cmp4: Bool = v_i != 0
                let v_or_cond: Bool = v_tobool && v_cmp4
                if v_or_cond {
                    v_call = try port_ov_bitrate(v_vf, 0)
                    v_retval_0 = v_call
                } else {
                    let v_cmp7: Bool = v_i < 0
                    if v_cmp7 {
                        (v_bits_0, v_i9_0) = (0, 0)
                        loop5: while true {
                            let v_links10: Int64 = try displaced(v_vf, 64)
                            let v_value35: Int32 = try load(v_links10, Int32.self)
                            let v_cmp11: Bool = v_i9_0 < v_value35
                            if v_cmp11 {
                                let v_offsets: Int64 = try displaced(v_vf, 72)
                                let v_value40: Int64 = try load(v_offsets, Int64.self)
                                let v_add: Int32 = v_i9_0 &+ 1
                                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add)
                                let v_arrayidx: Int64 = try displaced(v_value40, addOffset(0, scaled(Int64(v_idxprom), 8)))
                                let v_value44: Int64 = try load(v_arrayidx, Int64.self)
                                let v_dataoffsets: Int64 = try displaced(v_vf, 80)
                                let v_value46: Int64 = try load(v_dataoffsets, Int64.self)
                                let v_idxprom12: Int64 = Int64(truncatingIfNeeded: v_i9_0)
                                let v_arrayidx13: Int64 = try displaced(v_value46, addOffset(0, scaled(Int64(v_idxprom12), 8)))
                                let v_value49: Int64 = try load(v_arrayidx13, Int64.self)
                                let v_sub: Int64 = v_value44 &- v_value49
                                let v_mul: Int64 = v_sub &* 8
                                v_add14 = v_bits_0 &+ v_mul
                                v_inc = v_i9_0 &+ 1
                                (v_bits_0, v_i9_0) = (v_add14, v_inc)
                                continue loop5
                            } else {
                                break loop5
                            }
                        }
                        let v_conv: Double = Double(v_bits_0)
                        let v_call15: Double = try port_ov_time_total(v_vf, -1)
                        let v_div: Double = v_conv / v_call15
                        let v_conv16: Float = Float(v_div)
                        let v_conv17: Double = Double(v_conv16)
                        let v_value59: Double = try port_llvm_rint_f64(v_conv17)
                        v_conv18 = truncateInteger(v_value59, Int64.self)
                        v_retval_0 = v_conv18
                    } else {
                        let v_seekable19: Int64 = try displaced(v_vf, 8)
                        let v_value64: Int32 = try load(v_seekable19, Int32.self)
                        let v_tobool20: Bool = v_value64 != 0
                        if v_tobool20 {
                            let v_offsets22: Int64 = try displaced(v_vf, 72)
                            let v_value70: Int64 = try load(v_offsets22, Int64.self)
                            let v_add23: Int32 = v_i &+ 1
                            let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_add23)
                            let v_arrayidx25: Int64 = try displaced(v_value70, addOffset(0, scaled(Int64(v_idxprom24), 8)))
                            let v_value74: Int64 = try load(v_arrayidx25, Int64.self)
                            let v_dataoffsets26: Int64 = try displaced(v_vf, 80)
                            let v_value76: Int64 = try load(v_dataoffsets26, Int64.self)
                            let v_idxprom27: Int64 = Int64(truncatingIfNeeded: v_i)
                            let v_arrayidx28: Int64 = try displaced(v_value76, addOffset(0, scaled(Int64(v_idxprom27), 8)))
                            let v_value79: Int64 = try load(v_arrayidx28, Int64.self)
                            let v_sub29: Int64 = v_value74 &- v_value79
                            let v_mul30: Int64 = v_sub29 &* 8
                            let v_conv31: Double = Double(v_mul30)
                            let v_call32: Double = try port_ov_time_total(v_vf, v_i)
                            let v_div33: Double = v_conv31 / v_call32
                            let v_value85: Double = try port_llvm_rint_f64(v_div33)
                            v_conv34 = truncateInteger(v_value85, Int64.self)
                            v_retval_0 = v_conv34
                        } else {
                            let v_vi: Int64 = try displaced(v_vf, 104)
                            let v_value89: Int64 = try load(v_vi, Int64.self)
                            let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_i)
                            let v_arrayidx37: Int64 = try displaced(v_value89, addOffset(0, scaled(Int64(v_idxprom36), 56)))
                            let v_bitrate_nominal: Int64 = try displaced(v_arrayidx37, 24)
                            let v_value93: Int64 = try load(v_bitrate_nominal, Int64.self)
                            let v_cmp38: Bool = v_value93 > 0
                            if v_cmp38 {
                                let v_vi41: Int64 = try displaced(v_vf, 104)
                                let v_value99: Int64 = try load(v_vi41, Int64.self)
                                let v_idxprom42: Int64 = Int64(truncatingIfNeeded: v_i)
                                let v_arrayidx43: Int64 = try displaced(v_value99, addOffset(0, scaled(Int64(v_idxprom42), 56)))
                                let v_bitrate_nominal44: Int64 = try displaced(v_arrayidx43, 24)
                                v_value103 = try load(v_bitrate_nominal44, Int64.self)
                                v_retval_0 = v_value103
                            } else {
                                let v_vi46: Int64 = try displaced(v_vf, 104)
                                let v_value106: Int64 = try load(v_vi46, Int64.self)
                                let v_idxprom47: Int64 = Int64(truncatingIfNeeded: v_i)
                                let v_arrayidx48: Int64 = try displaced(v_value106, addOffset(0, scaled(Int64(v_idxprom47), 56)))
                                let v_bitrate_upper: Int64 = try displaced(v_arrayidx48, 16)
                                let v_value110: Int64 = try load(v_bitrate_upper, Int64.self)
                                let v_cmp49: Bool = v_value110 > 0
                                if v_cmp49 {
                                    let v_vi52: Int64 = try displaced(v_vf, 104)
                                    let v_value115: Int64 = try load(v_vi52, Int64.self)
                                    let v_idxprom53: Int64 = Int64(truncatingIfNeeded: v_i)
                                    let v_arrayidx54: Int64 = try displaced(v_value115, addOffset(0, scaled(Int64(v_idxprom53), 56)))
                                    let v_bitrate_lower: Int64 = try displaced(v_arrayidx54, 32)
                                    let v_value119: Int64 = try load(v_bitrate_lower, Int64.self)
                                    let v_cmp55: Bool = v_value119 > 0
                                    if v_cmp55 {
                                        let v_vi58: Int64 = try displaced(v_vf, 104)
                                        let v_value125: Int64 = try load(v_vi58, Int64.self)
                                        let v_idxprom59: Int64 = Int64(truncatingIfNeeded: v_i)
                                        let v_arrayidx60: Int64 = try displaced(v_value125, addOffset(0, scaled(Int64(v_idxprom59), 56)))
                                        let v_bitrate_upper61: Int64 = try displaced(v_arrayidx60, 16)
                                        let v_value129: Int64 = try load(v_bitrate_upper61, Int64.self)
                                        let v_vi62: Int64 = try displaced(v_vf, 104)
                                        let v_value131: Int64 = try load(v_vi62, Int64.self)
                                        let v_idxprom63: Int64 = Int64(truncatingIfNeeded: v_i)
                                        let v_arrayidx64: Int64 = try displaced(v_value131, addOffset(0, scaled(Int64(v_idxprom63), 56)))
                                        let v_bitrate_lower65: Int64 = try displaced(v_arrayidx64, 32)
                                        let v_value135: Int64 = try load(v_bitrate_lower65, Int64.self)
                                        let v_add66: Int64 = v_value129 &+ v_value135
                                        v_div67 = try signedDivision(v_add66, 2, remainder: false)
                                        v_retval_0 = v_div67
                                    } else {
                                        let v_vi69: Int64 = try displaced(v_vf, 104)
                                        let v_value140: Int64 = try load(v_vi69, Int64.self)
                                        let v_idxprom70: Int64 = Int64(truncatingIfNeeded: v_i)
                                        let v_arrayidx71: Int64 = try displaced(v_value140, addOffset(0, scaled(Int64(v_idxprom70), 56)))
                                        let v_bitrate_upper72: Int64 = try displaced(v_arrayidx71, 16)
                                        v_value144 = try load(v_bitrate_upper72, Int64.self)
                                        v_retval_0 = v_value144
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

    @_spi(Port) public func port_ov_bitrate_instant(_ v_vf: Int64) throws -> Int64 {
        var v_cond: Int32 = 0
        var v_conv5: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_value9: Int32 = 0
        let v_seekable: Int64 = try displaced(v_vf, 8)
        let v_value2: Int32 = try load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value2 != 0
        if v_tobool {
            let v_current_link: Int64 = try displaced(v_vf, 144)
            v_value9 = try load(v_current_link, Int32.self)
            v_cond = v_value9
        } else {
            v_cond = 0
        }
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value13: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value13 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_samptrack: Int64 = try displaced(v_vf, 160)
            let v_value19: Double = try load(v_samptrack, Double.self)
            let v_cmp1: Bool = v_value19 == Double(bitPattern: 0)
            if v_cmp1 {
                v_retval_0 = -1
            } else {
                let v_bittrack: Int64 = try displaced(v_vf, 152)
                let v_value24: Double = try load(v_bittrack, Double.self)
                let v_samptrack4: Int64 = try displaced(v_vf, 160)
                let v_value26: Double = try load(v_samptrack4, Double.self)
                let v_div: Double = v_value24 / v_value26
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value29: Int64 = try load(v_vi, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_cond)
                let v_arrayidx: Int64 = try displaced(v_value29, addOffset(0, scaled(Int64(v_idxprom), 56)))
                let v_rate: Int64 = try displaced(v_arrayidx, 8)
                let v_value33: Int64 = try load(v_rate, Int64.self)
                let v_conv: Double = Double(v_value33)
                let v_mul: Double = v_div * v_conv
                let v_add: Double = v_mul + Double(bitPattern: 4602678819172646912)
                v_conv5 = truncateInteger(v_add, Int64.self)
                let v_bittrack6: Int64 = try displaced(v_vf, 152)
                try store(v_bittrack6, Double(Double(bitPattern: 0)))
                let v_samptrack7: Int64 = try displaced(v_vf, 160)
                try store(v_samptrack7, Double(Double(bitPattern: 0)))
                v_retval_0 = v_conv5
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_clear(_ v_vf: Int64) throws -> Int32 {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        let v_tobool: Bool = v_vf != 0
        if v_tobool {
            let v_vb: Int64 = try displaced(v_vf, 720)
            _ = try port_vorbis_block_clear(v_vb)
            let v_vd: Int64 = try displaced(v_vf, 576)
            try port_vorbis_dsp_clear(v_vd)
            let v_os: Int64 = try displaced(v_vf, 168)
            _ = try port_ogg_stream_clear(v_os)
            let v_vi: Int64 = try displaced(v_vf, 104)
            let v_value16: Int64 = try load(v_vi, Int64.self)
            let v_tobool2: Bool = v_value16 != 0
            if v_tobool2 {
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value22: Int32 = try load(v_links, Int32.self)
                let v_tobool3: Bool = v_value22 != 0
                if v_tobool3 {
                    v_i_0 = 0
                    loop3: while true {
                        let v_links5: Int64 = try displaced(v_vf, 64)
                        let v_value30: Int32 = try load(v_links5, Int32.self)
                        let v_cmp: Bool = v_i_0 < v_value30
                        if v_cmp {
                            let v_vi6: Int64 = try displaced(v_vf, 104)
                            let v_value35: Int64 = try load(v_vi6, Int64.self)
                            let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_0)
                            let v_add_ptr: Int64 = try displaced(v_value35, addOffset(0, scaled(Int64(v_idx_ext), 56)))
                            try port_vorbis_info_clear(v_add_ptr)
                            let v_vc: Int64 = try displaced(v_vf, 112)
                            let v_value41: Int64 = try load(v_vc, Int64.self)
                            let v_idx_ext7: Int64 = Int64(truncatingIfNeeded: v_i_0)
                            let v_add_ptr8: Int64 = try displaced(v_value41, addOffset(0, scaled(Int64(v_idx_ext7), 32)))
                            try port_vorbis_comment_clear(v_add_ptr8)
                            v_inc = v_i_0 &+ 1
                            v_i_0 = v_inc
                            continue loop3
                        } else {
                            break loop3
                        }
                    }
                    let v_vi9: Int64 = try displaced(v_vf, 104)
                    let v_value48: Int64 = try load(v_vi9, Int64.self)
                    try port_free(v_value48)
                    let v_vc10: Int64 = try displaced(v_vf, 112)
                    let v_value52: Int64 = try load(v_vc10, Int64.self)
                    try port_free(v_value52)
                } else {
                }
            } else {
            }
            let v_dataoffsets: Int64 = try displaced(v_vf, 80)
            let v_value56: Int64 = try load(v_dataoffsets, Int64.self)
            let v_tobool11: Bool = v_value56 != 0
            if v_tobool11 {
                let v_dataoffsets13: Int64 = try displaced(v_vf, 80)
                let v_value62: Int64 = try load(v_dataoffsets13, Int64.self)
                try port_free(v_value62)
            } else {
            }
            let v_pcmlengths: Int64 = try displaced(v_vf, 96)
            let v_value66: Int64 = try load(v_pcmlengths, Int64.self)
            let v_tobool15: Bool = v_value66 != 0
            if v_tobool15 {
                let v_pcmlengths17: Int64 = try displaced(v_vf, 96)
                let v_value72: Int64 = try load(v_pcmlengths17, Int64.self)
                try port_free(v_value72)
            } else {
            }
            let v_serialnos: Int64 = try displaced(v_vf, 88)
            let v_value76: Int64 = try load(v_serialnos, Int64.self)
            let v_tobool19: Bool = v_value76 != 0
            if v_tobool19 {
                let v_serialnos21: Int64 = try displaced(v_vf, 88)
                let v_value82: Int64 = try load(v_serialnos21, Int64.self)
                try port_free(v_value82)
            } else {
            }
            let v_offsets: Int64 = try displaced(v_vf, 72)
            let v_value86: Int64 = try load(v_offsets, Int64.self)
            let v_tobool23: Bool = v_value86 != 0
            if v_tobool23 {
                let v_offsets25: Int64 = try displaced(v_vf, 72)
                let v_value92: Int64 = try load(v_offsets25, Int64.self)
                try port_free(v_value92)
            } else {
            }
            let v_oy: Int64 = try displaced(v_vf, 32)
            _ = try port_ogg_sync_clear(v_oy)
            let v_datasource: Int64 = try displaced(v_vf, 0)
            let v_value99: Int64 = try load(v_datasource, Int64.self)
            let v_tobool28: Bool = v_value99 != 0
            if v_tobool28 {
                let v_callbacks: Int64 = try displaced(v_vf, 912)
                let v_close_func: Int64 = try displaced(v_callbacks, 16)
                let v_value106: Int64 = try load(v_close_func, Int64.self)
                let v_tobool30: Bool = v_value106 != 0
                if v_tobool30 {
                    let v_callbacks32: Int64 = try displaced(v_vf, 912)
                    let v_close_func33: Int64 = try displaced(v_callbacks32, 16)
                    let v_value112: Int64 = try load(v_close_func33, Int64.self)
                    let v_datasource34: Int64 = try displaced(v_vf, 0)
                    let v_value114: Int64 = try load(v_datasource34, Int64.self)
                    _ = try dispatch_Int64_Int32(v_value112, v_value114)
                } else {
                }
            } else {
            }
            try port_llvm_memset_p0_i64(v_vf, 0, 944, false)
        } else {
        }
        return 0
    }

    @_spi(Port) public func port_ov_comment(_ v_vf: Int64, _ v_link: Int32) throws -> Int64 {
        var v_add_ptr: Int64 = 0
        var v_add_ptr11: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_value28: Int64 = 0
        var v_value41: Int64 = 0
        let v_seekable: Int64 = try displaced(v_vf, 8)
        let v_value3: Int32 = try load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value3 != 0
        if v_tobool {
            let v_cmp: Bool = v_link < 0
            if v_cmp {
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value14: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp2: Bool = v_value14 >= 3
                if v_cmp2 {
                    let v_vc: Int64 = try displaced(v_vf, 112)
                    let v_value20: Int64 = try load(v_vc, Int64.self)
                    let v_current_link: Int64 = try displaced(v_vf, 144)
                    let v_value22: Int32 = try load(v_current_link, Int32.self)
                    let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value22)
                    v_add_ptr = try displaced(v_value20, addOffset(0, scaled(Int64(v_idx_ext), 32)))
                    v_retval_0 = v_add_ptr
                } else {
                    let v_vc4: Int64 = try displaced(v_vf, 112)
                    v_value28 = try load(v_vc4, Int64.self)
                    v_retval_0 = v_value28
                }
            } else {
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value31: Int32 = try load(v_links, Int32.self)
                let v_cmp6: Bool = v_link >= v_value31
                if v_cmp6 {
                    v_retval_0 = 0
                } else {
                    let v_vc9: Int64 = try displaced(v_vf, 112)
                    let v_value36: Int64 = try load(v_vc9, Int64.self)
                    let v_idx_ext10: Int64 = Int64(truncatingIfNeeded: v_link)
                    v_add_ptr11 = try displaced(v_value36, addOffset(0, scaled(Int64(v_idx_ext10), 32)))
                    v_retval_0 = v_add_ptr11
                }
            }
        } else {
            let v_vc13: Int64 = try displaced(v_vf, 112)
            v_value41 = try load(v_vc13, Int64.self)
            v_retval_0 = v_value41
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_crosslap(_ v_vf1: Int64, _ v_vf2: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call10: Int32 = 0
        var v_call14: Int64 = 0
        var v_call15: Int64 = 0
        var v_call22: Int64 = 0
        var v_call24: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_pcm: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_shr: Int32 = 0
        var v_shr21: Int32 = 0
        var v_value38: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_pcm = try allocate(scaled(Int64(1), 8))
        stack.append(v_pcm)
        let v_cmp: Bool = v_vf1 == v_vf2
        if v_cmp {
            v_retval_0 = 0
        } else {
            let v_ready_state: Int64 = try displaced(v_vf1, 128)
            let v_value9: Int32 = try load(v_ready_state, Int32.self)
            let v_cmp1: Bool = v_value9 < 2
            if v_cmp1 {
                v_retval_0 = -131
            } else {
                let v_ready_state4: Int64 = try displaced(v_vf2, 128)
                let v_value14: Int32 = try load(v_ready_state4, Int32.self)
                let v_cmp5: Bool = v_value14 < 2
                if v_cmp5 {
                    v_retval_0 = -131
                } else {
                    v_call = try port__ov_initset(v_vf1)
                    let v_tobool: Bool = v_call != 0
                    if v_tobool {
                        v_retval_0 = v_call
                    } else {
                        v_call10 = try port__ov_initprime(v_vf2)
                        let v_tobool11: Bool = v_call10 != 0
                        if v_tobool11 {
                            v_retval_0 = v_call10
                        } else {
                            v_call14 = try port_ov_info(v_vf1, -1)
                            v_call15 = try port_ov_info(v_vf2, -1)
                            let v_call16: Int32 = try port_ov_halfrate_p(v_vf1)
                            let v_call17: Int32 = try port_ov_halfrate_p(v_vf2)
                            let v_channels: Int64 = try displaced(v_call14, 4)
                            let v_value35: Int32 = try load(v_channels, Int32.self)
                            let v_conv: Int64 = Int64(truncatingIfNeeded: v_value35)
                            let v_mul: Int64 = 8 &* v_conv
                            v_value38 = try allocate(scaled(Int64(v_mul), 1))
                            stack.append(v_value38)
                            let v_call18: Int32 = try port_vorbis_info_blocksize(v_call14, 0)
                            let v_add: Int32 = 1 &+ v_call16
                            v_shr = v_call18 >> v_add
                            let v_call19: Int32 = try port_vorbis_info_blocksize(v_call15, 0)
                            let v_add20: Int32 = 1 &+ v_call17
                            v_shr21 = v_call19 >> v_add20
                            let v_vd: Int64 = try displaced(v_vf1, 576)
                            v_call22 = try port_vorbis_window(v_vd, 0)
                            let v_vd23: Int64 = try displaced(v_vf2, 576)
                            v_call24 = try port_vorbis_window(v_vd23, 0)
                            v_i_0 = 0
                            loop6: while true {
                                let v_channels25: Int64 = try displaced(v_call14, 4)
                                let v_value57: Int32 = try load(v_channels25, Int32.self)
                                let v_cmp26: Bool = v_i_0 < v_value57
                                if v_cmp26 {
                                    let v_conv28: Int64 = Int64(truncatingIfNeeded: v_shr)
                                    let v_mul29: Int64 = 4 &* v_conv28
                                    let v_value63 = try allocate(scaled(Int64(v_mul29), 1))
                                    stack.append(v_value63)
                                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                                    let v_arrayidx: Int64 = try displaced(v_value38, addOffset(0, scaled(Int64(v_idxprom), 8)))
                                    try store(v_arrayidx, Int64(v_value63))
                                    v_inc = v_i_0 &+ 1
                                    v_i_0 = v_inc
                                    continue loop6
                                } else {
                                    break loop6
                                }
                            }
                            let v_vd30: Int64 = try displaced(v_vf1, 576)
                            try port__ov_getlap(v_vf1, v_call14, v_vd30, v_value38, v_shr)
                            let v_vd31: Int64 = try displaced(v_vf2, 576)
                            _ = try port_vorbis_synthesis_lapout(v_vd31, v_pcm)
                            let v_value74: Int64 = try load(v_pcm, Int64.self)
                            let v_channels33: Int64 = try displaced(v_call14, 4)
                            let v_value76: Int32 = try load(v_channels33, Int32.self)
                            let v_channels34: Int64 = try displaced(v_call15, 4)
                            let v_value78: Int32 = try load(v_channels34, Int32.self)
                            try port__ov_splice(v_value74, v_value38, v_shr, v_shr21, v_value76, v_value78, v_call22, v_call24)
                            v_retval_0 = 0
                        }
                    }
                }
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_fopen(_ v_path: Int64, _ v_vf: Int64) throws -> Int32 {
        var v_call: Int64 = 0
        var v_call1: Int32 = 0
        var v_retval_0: Int32 = 0
        v_call = try port_fopen(v_path, (tableBase + 591504))
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            v_call1 = try port_ov_open(v_call, v_vf, 0, 0)
            let v_tobool2: Bool = v_call1 != 0
            if v_tobool2 {
                _ = try port_fclose(v_call)
                v_retval_0 = v_call1
            } else {
                v_retval_0 = v_call1
            }
        } else {
            v_retval_0 = -1
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_halfrate(_ v_vf: Int64, _ v_flag: Int32) throws -> Int32 {
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int32 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value3: Int64 = try load(v_vi, Int64.self)
                let v_cmp: Bool = v_value3 == 0
                if v_cmp {
                    v_retval_0 = -131
                    block = 10
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value10: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp1: Bool = v_value10 > 3
                if v_cmp1 {
                    block = 2
                    continue
                }
                block = 4
                continue
            case 2: // if.then2
                let v_vd: Int64 = try displaced(v_vf, 576)
                try port_vorbis_dsp_clear(v_vd)
                let v_vb: Int64 = try displaced(v_vf, 720)
                _ = try port_vorbis_block_clear(v_vb)
                let v_ready_state3: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state3, Int32(3))
                let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                let v_value24: Int64 = try load(v_pcm_offset, Int64.self)
                let v_cmp4: Bool = v_value24 >= 0
                if v_cmp4 {
                    block = 3
                    continue
                }
                block = 4
                continue
            case 3: // if.then5
                let v_pcm_offset6: Int64 = try displaced(v_vf, 120)
                let v_value29: Int64 = try load(v_pcm_offset6, Int64.self)
                let v_pcm_offset7: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset7, Int64(-1))
                _ = try port_ov_pcm_seek(v_vf, v_value29)
                block = 4
                continue
            case 4: // if.end10
                v_i_0 = 0
                block = 5
                continue
            case 5: // for.cond
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value41: Int32 = try load(v_links, Int32.self)
                let v_cmp11: Bool = v_i_0 < v_value41
                if v_cmp11 {
                    block = 6
                    continue
                }
                v_retval_0 = 0
                block = 10
                continue
            case 6: // for.body
                let v_vi12: Int64 = try displaced(v_vf, 104)
                let v_value46: Int64 = try load(v_vi12, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_add_ptr: Int64 = try displaced(v_value46, addOffset(0, scaled(Int64(v_idx_ext), 56)))
                let v_call13: Int32 = try port_vorbis_synthesis_halfrate(v_add_ptr, v_flag)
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
                _ = try port_ov_halfrate(v_vf, 0)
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
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_ov_halfrate_p(_ v_vf: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_retval_0: Int32 = 0
        let v_vi: Int64 = try displaced(v_vf, 104)
        let v_value2: Int64 = try load(v_vi, Int64.self)
        let v_cmp: Bool = v_value2 == 0
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_vi1: Int64 = try displaced(v_vf, 104)
            let v_value9: Int64 = try load(v_vi1, Int64.self)
            v_call = try port_vorbis_synthesis_halfrate_p(v_value9)
            v_retval_0 = v_call
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_info(_ v_vf: Int64, _ v_link: Int32) throws -> Int64 {
        var v_add_ptr: Int64 = 0
        var v_add_ptr11: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_value28: Int64 = 0
        var v_value41: Int64 = 0
        let v_seekable: Int64 = try displaced(v_vf, 8)
        let v_value3: Int32 = try load(v_seekable, Int32.self)
        let v_tobool: Bool = v_value3 != 0
        if v_tobool {
            let v_cmp: Bool = v_link < 0
            if v_cmp {
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value14: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp2: Bool = v_value14 >= 3
                if v_cmp2 {
                    let v_vi: Int64 = try displaced(v_vf, 104)
                    let v_value20: Int64 = try load(v_vi, Int64.self)
                    let v_current_link: Int64 = try displaced(v_vf, 144)
                    let v_value22: Int32 = try load(v_current_link, Int32.self)
                    let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value22)
                    v_add_ptr = try displaced(v_value20, addOffset(0, scaled(Int64(v_idx_ext), 56)))
                    v_retval_0 = v_add_ptr
                } else {
                    let v_vi4: Int64 = try displaced(v_vf, 104)
                    v_value28 = try load(v_vi4, Int64.self)
                    v_retval_0 = v_value28
                }
            } else {
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value31: Int32 = try load(v_links, Int32.self)
                let v_cmp6: Bool = v_link >= v_value31
                if v_cmp6 {
                    v_retval_0 = 0
                } else {
                    let v_vi9: Int64 = try displaced(v_vf, 104)
                    let v_value36: Int64 = try load(v_vi9, Int64.self)
                    let v_idx_ext10: Int64 = Int64(truncatingIfNeeded: v_link)
                    v_add_ptr11 = try displaced(v_value36, addOffset(0, scaled(Int64(v_idx_ext10), 56)))
                    v_retval_0 = v_add_ptr11
                }
            }
        } else {
            let v_vi13: Int64 = try displaced(v_vf, 104)
            v_value41 = try load(v_vi13, Int64.self)
            v_retval_0 = v_value41
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_open(_ v_f: Int64, _ v_vf: Int64, _ v_initial: Int64, _ v_ibytes: Int64) throws -> Int32 {
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_callbacks = try allocate(scaled(Int64(1), 32))
        stack.append(v_callbacks)
        try port_llvm_memcpy_p0_p0_i64(v_callbacks, (tableBase + 591472), 32, false)
        let v_call: Int32 = try port_ov_open_callbacks(v_f, v_vf, v_initial, v_ibytes, v_callbacks)
        return v_call
    }

    @_spi(Port) public func port_ov_open_callbacks(_ v_f: Int64, _ v_vf: Int64, _ v_initial: Int64, _ v_ibytes: Int64, _ v_callbacks: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call1: Int32 = 0
        var v_retval_0: Int32 = 0
        v_call = try port__ov_open1(v_f, v_vf, v_initial, v_ibytes, v_callbacks)
        let v_tobool: Bool = v_call != 0
        if v_tobool {
            v_retval_0 = v_call
        } else {
            v_call1 = try port__ov_open2(v_vf)
            v_retval_0 = v_call1
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_pcm_seek(_ v_vf: Int64, _ v_pos: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_call1: Int32 = 0
        var v_call104: Int32 = 0
        var v_call113: Int32 = 0
        var v_call5: Int32 = 0
        var v_conv: Int32 = 0
        var v_conv78: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc90: Int32 = 0
        var v_lastblock_0: Int32 = 0
        var v_lastblock_1: Int32 = 0
        var v_lastblock_2: Int32 = 0
        var v_link_0: Int32 = 0
        var v_og: Int64 = 0
        var v_op: Int64 = 0
        var v_retval_0: Int32 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_op = try allocate(scaled(Int64(1), 48))
                stack.append(v_op)
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
                v_call = try port_ov_pcm_seek_page(v_vf, v_pos)
                let v_cmp: Bool = v_call < 0
                if v_cmp {
                    v_retval_0 = v_call
                    block = 33
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                v_call1 = try port__make_decode_ready(v_vf)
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
                let v_os: Int64 = try displaced(v_vf, 168)
                v_call5 = try port_ogg_stream_packetpeek(v_os, v_op)
                let v_cmp6: Bool = v_call5 > 0
                if v_cmp6 {
                    block = 3
                    continue
                }
                block = 14
                continue
            case 3: // if.then7
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value29: Int64 = try load(v_vi, Int64.self)
                let v_current_link: Int64 = try displaced(v_vf, 144)
                let v_value31: Int32 = try load(v_current_link, Int32.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value31)
                let v_add_ptr: Int64 = try displaced(v_value29, addOffset(0, scaled(Int64(v_idx_ext), 56)))
                let v_call8: Int64 = try port_vorbis_packet_blocksize(v_add_ptr, v_op)
                v_conv = Int32(truncatingIfNeeded: v_call8)
                let v_cmp9: Bool = v_conv < 0
                if v_cmp9 {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // if.then11
                let v_os12: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_packetout(v_os12, 0)
                block = 2
                continue
            case 5: // if.end14
                let v_tobool15: Bool = v_lastblock_0 != 0
                if v_tobool15 {
                    block = 6
                    continue
                }
                block = 7
                continue
            case 6: // if.then16
                let v_add: Int32 = v_lastblock_0 &+ v_conv
                let v_shr: Int32 = v_add >> 2
                let v_conv17: Int64 = Int64(truncatingIfNeeded: v_shr)
                let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                let v_value52: Int64 = try load(v_pcm_offset, Int64.self)
                let v_add18: Int64 = v_value52 &+ v_conv17
                try store(v_pcm_offset, Int64(v_add18))
                block = 7
                continue
            case 7: // if.end19
                let v_pcm_offset20: Int64 = try displaced(v_vf, 120)
                let v_value57: Int64 = try load(v_pcm_offset20, Int64.self)
                let v_vi21: Int64 = try displaced(v_vf, 104)
                let v_value59: Int64 = try load(v_vi21, Int64.self)
                let v_call22: Int32 = try port_vorbis_info_blocksize(v_value59, 1)
                let v_add23: Int32 = v_conv &+ v_call22
                let v_shr24: Int32 = v_add23 >> 2
                let v_conv25: Int64 = Int64(truncatingIfNeeded: v_shr24)
                let v_add26: Int64 = v_value57 &+ v_conv25
                let v_cmp27: Bool = v_add26 >= v_pos
                if v_cmp27 {
                    block = 27
                    continue
                }
                block = 8
                continue
            case 8: // if.end30
                let v_os31: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_packetout(v_os31, 0)
                let v_vb: Int64 = try displaced(v_vf, 720)
                _ = try port_vorbis_synthesis_trackonly(v_vb, v_op)
                let v_vd: Int64 = try displaced(v_vf, 576)
                let v_vb34: Int64 = try displaced(v_vf, 720)
                _ = try port_vorbis_synthesis_blockin(v_vd, v_vb34)
                let v_granulepos: Int64 = try displaced(v_op, 32)
                let v_value80: Int64 = try load(v_granulepos, Int64.self)
                let v_cmp36: Bool = v_value80 > -1
                if v_cmp36 {
                    block = 9
                    continue
                }
                v_lastblock_2 = v_conv
                block = 26
                continue
            case 9: // if.then38
                let v_granulepos39: Int64 = try displaced(v_op, 32)
                let v_value85: Int64 = try load(v_granulepos39, Int64.self)
                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                let v_value87: Int64 = try load(v_pcmlengths, Int64.self)
                let v_current_link40: Int64 = try displaced(v_vf, 144)
                let v_value89: Int32 = try load(v_current_link40, Int32.self)
                let v_mul: Int32 = v_value89 &* 2
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_mul)
                let v_arrayidx: Int64 = try displaced(v_value87, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value93: Int64 = try load(v_arrayidx, Int64.self)
                let v_sub: Int64 = v_value85 &- v_value93
                let v_pcm_offset41: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset41, Int64(v_sub))
                let v_pcm_offset42: Int64 = try displaced(v_vf, 120)
                let v_value98: Int64 = try load(v_pcm_offset42, Int64.self)
                let v_cmp43: Bool = v_value98 < 0
                if v_cmp43 {
                    block = 10
                    continue
                }
                block = 11
                continue
            case 10: // if.then45
                let v_pcm_offset46: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset46, Int64(0))
                block = 11
                continue
            case 11: // if.end47
                v_i_0 = 0
                block = 12
                continue
            case 12: // for.cond
                let v_current_link48: Int64 = try displaced(v_vf, 144)
                let v_value112: Int32 = try load(v_current_link48, Int32.self)
                let v_cmp49: Bool = v_i_0 < v_value112
                if v_cmp49 {
                    block = 13
                    continue
                }
                v_lastblock_2 = v_conv
                block = 26
                continue
            case 13: // for.body
                let v_pcmlengths51: Int64 = try displaced(v_vf, 96)
                let v_value116: Int64 = try load(v_pcmlengths51, Int64.self)
                let v_mul52: Int32 = v_i_0 &* 2
                let v_add53: Int32 = v_mul52 &+ 1
                let v_idxprom54: Int64 = Int64(truncatingIfNeeded: v_add53)
                let v_arrayidx55: Int64 = try displaced(v_value116, addOffset(0, scaled(Int64(v_idxprom54), 8)))
                let v_value121: Int64 = try load(v_arrayidx55, Int64.self)
                let v_pcm_offset56: Int64 = try displaced(v_vf, 120)
                let v_value123: Int64 = try load(v_pcm_offset56, Int64.self)
                let v_add57: Int64 = v_value123 &+ v_value121
                try store(v_pcm_offset56, Int64(v_add57))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 12
                continue
            case 14: // if.else
                let v_cmp59: Bool = v_call5 < 0
                let v_cmp61: Bool = v_call5 != -3
                let v_or_cond: Bool = v_cmp59 && v_cmp61
                if v_or_cond {
                    block = 27
                    continue
                }
                block = 15
                continue
            case 15: // if.end64
                let v_call65: Int64 = try port__get_next_page(v_vf, v_og, -1)
                let v_cmp66: Bool = v_call65 < 0
                if v_cmp66 {
                    block = 27
                    continue
                }
                block = 16
                continue
            case 16: // if.end69
                let v_call70: Int32 = try port_ogg_page_bos(v_og)
                let v_tobool71: Bool = v_call70 != 0
                if v_tobool71 {
                    block = 17
                    continue
                }
                block = 18
                continue
            case 17: // if.then72
                try port__decode_clear(v_vf)
                block = 18
                continue
            case 18: // if.end73
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value147: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp74: Bool = v_value147 < 3
                if v_cmp74 {
                    block = 19
                    continue
                }
                v_lastblock_1 = v_lastblock_0
                block = 25
                continue
            case 19: // if.then76
                let v_call77: Int32 = try port_ogg_page_serialno(v_og)
                v_conv78 = Int64(truncatingIfNeeded: v_call77)
                v_link_0 = 0
                block = 20
                continue
            case 20: // for.cond79
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value161: Int32 = try load(v_links, Int32.self)
                let v_cmp80: Bool = v_link_0 < v_value161
                if v_cmp80 {
                    block = 21
                    continue
                }
                block = 23
                continue
            case 21: // for.body82
                let v_serialnos: Int64 = try displaced(v_vf, 88)
                let v_value166: Int64 = try load(v_serialnos, Int64.self)
                let v_idxprom83: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx84: Int64 = try displaced(v_value166, addOffset(0, scaled(Int64(v_idxprom83), 8)))
                let v_value169: Int64 = try load(v_arrayidx84, Int64.self)
                let v_cmp85: Bool = v_value169 == v_conv78
                if v_cmp85 {
                    block = 23
                    continue
                }
                block = 22
                continue
            case 22: // for.inc89
                v_inc90 = v_link_0 &+ 1
                v_link_0 = v_inc90
                block = 20
                continue
            case 23: // for.end91
                let v_links92: Int64 = try displaced(v_vf, 64)
                let v_value174: Int32 = try load(v_links92, Int32.self)
                let v_cmp93: Bool = v_link_0 == v_value174
                if v_cmp93 {
                    block = 2
                    continue
                }
                block = 24
                continue
            case 24: // if.end96
                let v_current_link97: Int64 = try displaced(v_vf, 144)
                try store(v_current_link97, Int32(v_link_0))
                let v_ready_state98: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state98, Int32(3))
                let v_call99: Int32 = try port_ogg_page_serialno(v_og)
                let v_conv100: Int64 = Int64(truncatingIfNeeded: v_call99)
                let v_current_serialno: Int64 = try displaced(v_vf, 136)
                try store(v_current_serialno, Int64(v_conv100))
                let v_os101: Int64 = try displaced(v_vf, 168)
                let v_conv102: Int32 = Int32(truncatingIfNeeded: v_conv78)
                _ = try port_ogg_stream_reset_serialno(v_os101, v_conv102)
                v_call104 = try port__make_decode_ready(v_vf)
                let v_tobool105: Bool = v_call104 != 0
                if v_tobool105 {
                    v_retval_0 = v_call104
                    block = 33
                    continue
                }
                v_lastblock_1 = 0
                block = 25
                continue
            case 25: // if.end108
                let v_os109: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os109, v_og)
                v_lastblock_2 = v_lastblock_1
                block = 26
                continue
            case 26: // if.end111
                v_lastblock_0 = v_lastblock_2
                block = 2
                continue
            case 27: // while.end
                let v_bittrack: Int64 = try displaced(v_vf, 152)
                try store(v_bittrack, Double(Double(bitPattern: 0)))
                let v_samptrack: Int64 = try displaced(v_vf, 160)
                try store(v_samptrack, Double(Double(bitPattern: 0)))
                let v_vi112: Int64 = try displaced(v_vf, 104)
                let v_value204: Int64 = try load(v_vi112, Int64.self)
                v_call113 = try port_vorbis_synthesis_halfrate_p(v_value204)
                block = 28
                continue
            case 28: // while.cond
                let v_pcm_offset114: Int64 = try displaced(v_vf, 120)
                let v_value210: Int64 = try load(v_pcm_offset114, Int64.self)
                let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call113))
                let v_shr115: Int64 = v_pos >> v_sh_prom
                let v_sh_prom116: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call113))
                let v_shl: Int64 = v_shr115 << v_sh_prom116
                let v_cmp117: Bool = v_value210 < v_shl
                if v_cmp117 {
                    block = 29
                    continue
                }
                v_retval_0 = 0
                block = 33
                continue
            case 29: // while.body119
                let v_pcm_offset120: Int64 = try displaced(v_vf, 120)
                let v_value219: Int64 = try load(v_pcm_offset120, Int64.self)
                let v_sub121: Int64 = v_pos &- v_value219
                let v_sh_prom122: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call113))
                let v_shr123: Int64 = v_sub121 >> v_sh_prom122
                let v_vd124: Int64 = try displaced(v_vf, 576)
                let v_call125: Int32 = try port_vorbis_synthesis_pcmout(v_vd124, 0)
                let v_conv126: Int64 = Int64(truncatingIfNeeded: v_call125)
                let v_cmp127: Bool = v_conv126 > v_shr123
                let v_spec_select: Int64 = v_cmp127 ? v_shr123 : v_conv126
                let v_vd131: Int64 = try displaced(v_vf, 576)
                let v_conv132: Int32 = Int32(truncatingIfNeeded: v_spec_select)
                _ = try port_vorbis_synthesis_read(v_vd131, v_conv132)
                let v_sh_prom134: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call113))
                let v_shl135: Int64 = v_spec_select << v_sh_prom134
                let v_pcm_offset136: Int64 = try displaced(v_vf, 120)
                let v_value236: Int64 = try load(v_pcm_offset136, Int64.self)
                let v_add137: Int64 = v_value236 &+ v_shl135
                try store(v_pcm_offset136, Int64(v_add137))
                let v_cmp138: Bool = v_spec_select < v_shr123
                if v_cmp138 {
                    block = 30
                    continue
                }
                block = 32
                continue
            case 30: // if.then140
                let v_call141: Int32 = try port__fetch_and_process_packet(v_vf, 0, 1, 1)
                let v_cmp142: Bool = v_call141 <= 0
                if v_cmp142 {
                    block = 31
                    continue
                }
                block = 32
                continue
            case 31: // if.then144
                let v_call145: Int64 = try port_ov_pcm_total(v_vf, -1)
                let v_pcm_offset146: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset146, Int64(v_call145))
                block = 32
                continue
            case 32: // if.end148
                block = 28
                continue
            case 33: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_ov_pcm_seek_lap(_ v_vf: Int64, _ v_pos: Int64) throws -> Int32 {
        let v_call: Int32 = try port__ov_64_seek_lap(v_vf, v_pos, -126)
        return v_call
    }

    @_spi(Port) public func port_ov_pcm_seek_page(_ v_vf: Int64, _ v_pos: Int64) throws -> Int32 {
        var v_add26: Int64 = 0
        var v_add28: Int64 = 0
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
        var v_call111: Int64 = 0
        var v_call196: Int64 = 0
        var v_call236: Int64 = 0
        var v_call254: Int32 = 0
        var v_call35: Int64 = 0
        var v_call73: Int64 = 0
        var v_conv: Int64 = 0
        var v_conv142: Int64 = 0
        var v_conv191: Int64 = 0
        var v_conv225: Int64 = 0
        var v_conv299: Int32 = 0
        var v_conv64: Int64 = 0
        var v_conv97: Int64 = 0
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
        var v_og: Int64 = 0
        var v_og189: Int64 = 0
        var v_op: Int64 = 0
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
        var v_value205: Int64 = 0
        var v_value54: Int64 = 0
        var v_value59: Int64 = 0
        var v_value65: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
                v_og189 = try allocate(scaled(Int64(1), 32))
                stack.append(v_og189)
                v_op = try allocate(scaled(Int64(1), 48))
                stack.append(v_op)
                v_call = try port_ov_pcm_total(v_vf, -1)
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value8: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp: Bool = v_value8 < 2
                if v_cmp {
                    v_retval_0 = -131
                    block = 62
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_seekable: Int64 = try displaced(v_vf, 8)
                let v_value15: Int32 = try load(v_seekable, Int32.self)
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
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value25: Int32 = try load(v_links, Int32.self)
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
                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                let v_value39: Int64 = try load(v_pcmlengths, Int64.self)
                let v_mul: Int32 = v_link_0 &* 2
                let v_add: Int32 = v_mul &+ 1
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx: Int64 = try displaced(v_value39, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value44: Int64 = try load(v_arrayidx, Int64.self)
                v_sub8 = v_total_0 &- v_value44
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
                let v_offsets: Int64 = try displaced(v_vf, 72)
                let v_value50: Int64 = try load(v_offsets, Int64.self)
                let v_add12: Int32 = v_link_0 &+ 1
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_add12)
                let v_arrayidx14: Int64 = try displaced(v_value50, addOffset(0, scaled(Int64(v_idxprom13), 8)))
                v_value54 = try load(v_arrayidx14, Int64.self)
                let v_dataoffsets: Int64 = try displaced(v_vf, 80)
                let v_value56: Int64 = try load(v_dataoffsets, Int64.self)
                let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx16: Int64 = try displaced(v_value56, addOffset(0, scaled(Int64(v_idxprom15), 8)))
                v_value59 = try load(v_arrayidx16, Int64.self)
                let v_pcmlengths17: Int64 = try displaced(v_vf, 96)
                let v_value61: Int64 = try load(v_pcmlengths17, Int64.self)
                let v_mul18: Int32 = v_link_0 &* 2
                let v_idxprom19: Int64 = Int64(truncatingIfNeeded: v_mul18)
                let v_arrayidx20: Int64 = try displaced(v_value61, addOffset(0, scaled(Int64(v_idxprom19), 8)))
                v_value65 = try load(v_arrayidx20, Int64.self)
                let v_pcmlengths21: Int64 = try displaced(v_vf, 96)
                let v_value67: Int64 = try load(v_pcmlengths21, Int64.self)
                let v_mul22: Int32 = v_link_0 &* 2
                let v_add23: Int32 = v_mul22 &+ 1
                let v_idxprom24: Int64 = Int64(truncatingIfNeeded: v_add23)
                let v_arrayidx25: Int64 = try displaced(v_value67, addOffset(0, scaled(Int64(v_idxprom24), 8)))
                let v_value72: Int64 = try load(v_arrayidx25, Int64.self)
                v_add26 = v_value72 &+ v_value65
                let v_sub27: Int64 = v_pos &- v_total_1
                v_add28 = v_sub27 &+ v_value65
                let v_cmp29: Bool = v_value59 == v_value54
                if v_cmp29 {
                    block = 8
                    continue
                }
                (v_result_0, v_got_page_0) = (0, 0)
                block = 10
                continue
            case 8: // if.then30
                let v_call31: Int32 = try port__seek_helper(v_vf, v_value59)
                v_conv = Int64(truncatingIfNeeded: v_call31)
                let v_tobool32: Bool = v_conv != 0
                if v_tobool32 {
                    v_result_10 = v_conv
                    block = 61
                    continue
                }
                block = 9
                continue
            case 9: // if.end34
                v_call35 = try port__get_next_page(v_vf, v_og, 1)
                let v_cmp36: Bool = v_call35 < 0
                if v_cmp36 {
                    v_result_10 = v_call35
                    block = 61
                    continue
                }
                (v_result_0, v_got_page_0) = (v_call35, 1)
                block = 10
                continue
            case 10: // if.end40
                (v_result_1, v_end_0, v_begin_0, v_begintime_0, v_endtime_0, v_best_0, v_got_page_1) = (v_result_0, v_value54, v_value59, v_value65, v_add26, -1, v_got_page_0)
                block = 11
                continue
            case 11: // while.cond
                let v_cmp41: Bool = v_begin_0 < v_end_0
                if v_cmp41 {
                    block = 12
                    continue
                }
                block = 30
                continue
            case 12: // while.body
                let v_sub43: Int64 = v_end_0 &- v_begin_0
                let v_cmp44: Bool = v_sub43 < 65536
                if v_cmp44 {
                    v_bisect_1 = v_begin_0
                    block = 14
                    continue
                }
                block = 13
                continue
            case 13: // if.else
                let v_sub47: Int64 = v_add28 &- v_begintime_0
                let v_conv48: Double = Double(v_sub47)
                let v_sub49: Int64 = v_end_0 &- v_begin_0
                let v_conv50: Double = Double(v_sub49)
                let v_mul51: Double = v_conv48 * v_conv50
                let v_sub52: Int64 = v_endtime_0 &- v_begintime_0
                let v_conv53: Double = Double(v_sub52)
                let v_div: Double = v_mul51 / v_conv53
                let v_conv54: Int64 = truncateInteger(v_div, Int64.self)
                let v_add55: Int64 = v_begin_0 &+ v_conv54
                let v_sub56: Int64 = v_add55 &- 65536
                let v_add57: Int64 = v_begin_0 &+ 65536
                let v_cmp58: Bool = v_sub56 < v_add57
                v_spec_select = v_cmp58 ? v_begin_0 : v_sub56
                v_bisect_1 = v_spec_select
                block = 14
                continue
            case 14: // if.end62
                let v_call63: Int32 = try port__seek_helper(v_vf, v_bisect_1)
                v_conv64 = Int64(truncatingIfNeeded: v_call63)
                let v_tobool65: Bool = v_conv64 != 0
                if v_tobool65 {
                    v_result_10 = v_conv64
                    block = 61
                    continue
                }
                (v_result_2, v_end_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_bisect_2) = (v_conv64, v_end_0, v_begin_0, v_begintime_0, v_best_0, v_got_page_1, v_bisect_1)
                block = 15
                continue
            case 15: // while.cond68
                let v_cmp69: Bool = v_begin_1 < v_end_1
                if v_cmp69 {
                    block = 16
                    continue
                }
                (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4) = (v_result_2, v_end_1, v_begin_1, v_begintime_1, v_endtime_0, v_best_1, v_got_page_2)
                block = 29
                continue
            case 16: // while.body71
                let v_offset: Int64 = try displaced(v_vf, 16)
                let v_value162: Int64 = try load(v_offset, Int64.self)
                let v_sub72: Int64 = v_end_1 &- v_value162
                v_call73 = try port__get_next_page(v_vf, v_og, v_sub72)
                let v_cmp74: Bool = v_call73 == -128
                if v_cmp74 {
                    v_result_10 = v_call73
                    block = 61
                    continue
                }
                block = 17
                continue
            case 17: // if.end77
                let v_cmp78: Bool = v_call73 < 0
                if v_cmp78 {
                    block = 18
                    continue
                }
                block = 21
                continue
            case 18: // if.then80
                let v_add81: Int64 = v_begin_1 &+ 1
                let v_cmp82: Bool = v_bisect_2 <= v_add81
                if v_cmp82 {
                    (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_call73, v_begin_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_bisect_2)
                    block = 28
                    continue
                }
                block = 19
                continue
            case 19: // if.else85
                let v_cmp86: Bool = v_bisect_2 == 0
                if v_cmp86 {
                    v_result_10 = v_call73
                    block = 61
                    continue
                }
                block = 20
                continue
            case 20: // if.end89
                let v_sub90: Int64 = v_bisect_2 &- 65536
                let v_cmp91: Bool = v_sub90 <= v_begin_1
                let v_add94: Int64 = v_begin_1 &+ 1
                v_spec_select153 = v_cmp91 ? v_add94 : v_sub90
                let v_call96: Int32 = try port__seek_helper(v_vf, v_spec_select153)
                v_conv97 = Int64(truncatingIfNeeded: v_call96)
                let v_tobool98: Bool = v_conv97 != 0
                if v_tobool98 {
                    v_result_10 = v_conv97
                    block = 61
                    continue
                }
                (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_conv97, v_end_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_spec_select153)
                block = 28
                continue
            case 21: // if.else102
                let v_call103: Int32 = try port_ogg_page_serialno(v_og)
                let v_conv104: Int64 = Int64(truncatingIfNeeded: v_call103)
                let v_serialnos: Int64 = try displaced(v_vf, 88)
                let v_value189: Int64 = try load(v_serialnos, Int64.self)
                let v_idxprom105: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx106: Int64 = try displaced(v_value189, addOffset(0, scaled(Int64(v_idxprom105), 8)))
                let v_value192: Int64 = try load(v_arrayidx106, Int64.self)
                let v_cmp107: Bool = v_conv104 != v_value192
                if v_cmp107 {
                    (v_result_2, v_got_page_2) = (v_call73, 1)
                    block = 15
                    continue
                }
                block = 22
                continue
            case 22: // if.end110
                v_call111 = try port_ogg_page_granulepos(v_og)
                let v_cmp112: Bool = v_call111 == -1
                if v_cmp112 {
                    (v_result_2, v_got_page_2) = (v_call73, 1)
                    block = 15
                    continue
                }
                block = 23
                continue
            case 23: // if.end115
                let v_cmp116: Bool = v_call111 < v_add28
                if v_cmp116 {
                    block = 24
                    continue
                }
                block = 25
                continue
            case 24: // if.then118
                let v_offset119: Int64 = try displaced(v_vf, 16)
                v_value205 = try load(v_offset119, Int64.self)
                let v_sub120: Int64 = v_add28 &- v_call111
                let v_cmp121: Bool = v_sub120 > 44100
                if v_cmp121 {
                    (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4) = (v_call73, v_end_1, v_value205, v_call111, v_endtime_0, v_call73, 1)
                    block = 29
                    continue
                }
                (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_call73, v_end_1, v_value205, v_call111, v_call73, 1, v_value205)
                block = 28
                continue
            case 25: // if.else125
                let v_add126: Int64 = v_begin_1 &+ 1
                let v_cmp127: Bool = v_bisect_2 <= v_add126
                if v_cmp127 {
                    (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_call73, v_begin_1, v_begin_1, v_begintime_1, v_best_1, 1, v_bisect_2)
                    block = 28
                    continue
                }
                block = 26
                continue
            case 26: // if.else130
                let v_offset131: Int64 = try displaced(v_vf, 16)
                let v_value214: Int64 = try load(v_offset131, Int64.self)
                let v_cmp132: Bool = v_end_1 == v_value214
                if v_cmp132 {
                    block = 27
                    continue
                }
                (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4) = (v_call73, v_bisect_2, v_begin_1, v_begintime_1, v_call111, v_best_1, 1)
                block = 29
                continue
            case 27: // if.then134
                let v_sub135: Int64 = v_bisect_2 &- 65536
                let v_cmp136: Bool = v_sub135 <= v_begin_1
                let v_add139: Int64 = v_begin_1 &+ 1
                v_spec_select154 = v_cmp136 ? v_add139 : v_sub135
                let v_call141: Int32 = try port__seek_helper(v_vf, v_spec_select154)
                v_conv142 = Int64(truncatingIfNeeded: v_call141)
                let v_tobool143: Bool = v_conv142 != 0
                if v_tobool143 {
                    v_result_10 = v_conv142
                    block = 61
                    continue
                }
                (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8) = (v_conv142, v_call73, v_begin_1, v_begintime_1, v_best_1, 1, v_spec_select154)
                block = 28
                continue
            case 28: // if.end150
                (v_result_2, v_end_1, v_begin_1, v_begintime_1, v_best_1, v_got_page_2, v_bisect_2) = (v_result_6, v_end_5, v_begin_3, v_begintime_3, v_best_3, v_got_page_3, v_bisect_8)
                block = 15
                continue
            case 29: // while.end
                (v_result_1, v_end_0, v_begin_0, v_begintime_0, v_endtime_0, v_best_0, v_got_page_1) = (v_result_7, v_end_6, v_begin_4, v_begintime_4, v_endtime_1, v_best_4, v_got_page_4)
                block = 11
                continue
            case 30: // while.end151
                let v_cmp152: Bool = v_best_0 == -1
                if v_cmp152 {
                    block = 31
                    continue
                }
                block = 38
                continue
            case 31: // if.then154
                let v_tobool155: Bool = v_got_page_1 != 0
                if v_tobool155 {
                    block = 32
                    continue
                }
                v_result_10 = v_result_1
                block = 61
                continue
            case 32: // land.lhs.true
                let v_dataoffsets156: Int64 = try displaced(v_vf, 80)
                let v_value236: Int64 = try load(v_dataoffsets156, Int64.self)
                let v_idxprom157: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx158: Int64 = try displaced(v_value236, addOffset(0, scaled(Int64(v_idxprom157), 8)))
                let v_value239: Int64 = try load(v_arrayidx158, Int64.self)
                let v_cmp159: Bool = v_begin_0 == v_value239
                if v_cmp159 {
                    block = 33
                    continue
                }
                v_result_10 = v_result_1
                block = 61
                continue
            case 33: // land.lhs.true161
                let v_call162: Int32 = try port_ogg_page_serialno(v_og)
                let v_conv163: Int64 = Int64(truncatingIfNeeded: v_call162)
                let v_serialnos164: Int64 = try displaced(v_vf, 88)
                let v_value246: Int64 = try load(v_serialnos164, Int64.self)
                let v_idxprom165: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx166: Int64 = try displaced(v_value246, addOffset(0, scaled(Int64(v_idxprom165), 8)))
                let v_value249: Int64 = try load(v_arrayidx166, Int64.self)
                let v_cmp167: Bool = v_conv163 == v_value249
                if v_cmp167 {
                    block = 34
                    continue
                }
                v_result_10 = v_result_1
                block = 61
                continue
            case 34: // if.then169
                let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset, Int64(v_total_1))
                let v_current_link: Int64 = try displaced(v_vf, 144)
                let v_value256: Int32 = try load(v_current_link, Int32.self)
                let v_cmp170: Bool = v_link_0 != v_value256
                if v_cmp170 {
                    block = 35
                    continue
                }
                block = 36
                continue
            case 35: // if.then172
                try port__decode_clear(v_vf)
                let v_current_link173: Int64 = try displaced(v_vf, 144)
                try store(v_current_link173, Int32(v_link_0))
                let v_serialnos174: Int64 = try displaced(v_vf, 88)
                let v_value266: Int64 = try load(v_serialnos174, Int64.self)
                let v_idxprom175: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx176: Int64 = try displaced(v_value266, addOffset(0, scaled(Int64(v_idxprom175), 8)))
                let v_value269: Int64 = try load(v_arrayidx176, Int64.self)
                let v_current_serialno: Int64 = try displaced(v_vf, 136)
                try store(v_current_serialno, Int64(v_value269))
                let v_ready_state177: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state177, Int32(3))
                block = 37
                continue
            case 36: // if.else178
                let v_vd: Int64 = try displaced(v_vf, 576)
                _ = try port_vorbis_synthesis_restart(v_vd)
                block = 37
                continue
            case 37: // if.end180
                let v_os: Int64 = try displaced(v_vf, 168)
                let v_current_serialno181: Int64 = try displaced(v_vf, 136)
                let v_value282: Int64 = try load(v_current_serialno181, Int64.self)
                let v_conv182: Int32 = Int32(truncatingIfNeeded: v_value282)
                _ = try port_ogg_stream_reset_serialno(v_os, v_conv182)
                let v_os184: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os184, v_og)
                block = 58
                continue
            case 38: // if.else188
                let v_call190: Int32 = try port__seek_helper(v_vf, v_best_0)
                v_conv191 = Int64(truncatingIfNeeded: v_call190)
                let v_pcm_offset192: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset192, Int64(-1))
                let v_tobool193: Bool = v_conv191 != 0
                if v_tobool193 {
                    v_result_10 = v_conv191
                    block = 61
                    continue
                }
                block = 39
                continue
            case 39: // if.end195
                v_call196 = try port__get_next_page(v_vf, v_og189, -1)
                let v_cmp197: Bool = v_call196 < 0
                if v_cmp197 {
                    v_result_10 = v_call196
                    block = 61
                    continue
                }
                block = 40
                continue
            case 40: // if.end200
                let v_current_link201: Int64 = try displaced(v_vf, 144)
                let v_value303: Int32 = try load(v_current_link201, Int32.self)
                let v_cmp202: Bool = v_link_0 != v_value303
                if v_cmp202 {
                    block = 41
                    continue
                }
                block = 42
                continue
            case 41: // if.then204
                try port__decode_clear(v_vf)
                let v_current_link205: Int64 = try displaced(v_vf, 144)
                try store(v_current_link205, Int32(v_link_0))
                let v_serialnos206: Int64 = try displaced(v_vf, 88)
                let v_value312: Int64 = try load(v_serialnos206, Int64.self)
                let v_idxprom207: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx208: Int64 = try displaced(v_value312, addOffset(0, scaled(Int64(v_idxprom207), 8)))
                let v_value315: Int64 = try load(v_arrayidx208, Int64.self)
                let v_current_serialno209: Int64 = try displaced(v_vf, 136)
                try store(v_current_serialno209, Int64(v_value315))
                let v_ready_state210: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state210, Int32(3))
                block = 43
                continue
            case 42: // if.else211
                let v_vd212: Int64 = try displaced(v_vf, 576)
                _ = try port_vorbis_synthesis_restart(v_vd212)
                block = 43
                continue
            case 43: // if.end214
                let v_os215: Int64 = try displaced(v_vf, 168)
                let v_current_serialno216: Int64 = try displaced(v_vf, 136)
                let v_value327: Int64 = try load(v_current_serialno216, Int64.self)
                let v_conv217: Int32 = Int32(truncatingIfNeeded: v_value327)
                _ = try port_ogg_stream_reset_serialno(v_os215, v_conv217)
                let v_os219: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os219, v_og189)
                block = 44
                continue
            case 44: // while.body222
                let v_os223: Int64 = try displaced(v_vf, 168)
                let v_call224: Int32 = try port_ogg_stream_packetpeek(v_os223, v_op)
                v_conv225 = Int64(truncatingIfNeeded: v_call224)
                let v_cmp226: Bool = v_conv225 == 0
                if v_cmp226 {
                    v_result_8 = v_best_0
                    block = 45
                    continue
                }
                v_result_9 = v_conv225
                block = 52
                continue
            case 45: // while.cond229
                let v_dataoffsets230: Int64 = try displaced(v_vf, 80)
                let v_value346: Int64 = try load(v_dataoffsets230, Int64.self)
                let v_idxprom231: Int64 = Int64(truncatingIfNeeded: v_link_0)
                let v_arrayidx232: Int64 = try displaced(v_value346, addOffset(0, scaled(Int64(v_idxprom231), 8)))
                let v_value349: Int64 = try load(v_arrayidx232, Int64.self)
                let v_cmp233: Bool = v_result_8 > v_value349
                if v_cmp233 {
                    block = 46
                    continue
                }
                v_result_9 = v_result_8
                block = 52
                continue
            case 46: // while.body235
                v_call236 = try port__get_prev_page(v_vf, v_result_8, v_og189)
                let v_cmp237: Bool = v_call236 < 0
                if v_cmp237 {
                    v_result_10 = v_call236
                    block = 61
                    continue
                }
                block = 47
                continue
            case 47: // if.end240
                let v_call241: Int32 = try port_ogg_page_serialno(v_og189)
                let v_conv242: Int64 = Int64(truncatingIfNeeded: v_call241)
                let v_current_serialno243: Int64 = try displaced(v_vf, 136)
                let v_value360: Int64 = try load(v_current_serialno243, Int64.self)
                let v_cmp244: Bool = v_conv242 == v_value360
                if v_cmp244 {
                    block = 48
                    continue
                }
                block = 51
                continue
            case 48: // land.lhs.true246
                let v_call247: Int64 = try port_ogg_page_granulepos(v_og189)
                let v_cmp248: Bool = v_call247 > -1
                if v_cmp248 {
                    block = 50
                    continue
                }
                block = 49
                continue
            case 49: // lor.lhs.false250
                let v_call251: Int32 = try port_ogg_page_continued(v_og189)
                let v_tobool252: Bool = v_call251 != 0
                if v_tobool252 {
                    block = 51
                    continue
                }
                block = 50
                continue
            case 50: // if.then253
                v_call254 = try port_ov_raw_seek(v_vf, v_call236)
                v_retval_0 = v_call254
                block = 62
                continue
            case 51: // if.end255
                v_result_8 = v_call236
                block = 45
                continue
            case 52: // if.end257
                let v_cmp258: Bool = v_result_9 < 0
                if v_cmp258 {
                    v_result_10 = -136
                    block = 61
                    continue
                }
                block = 53
                continue
            case 53: // if.end261
                let v_granulepos262: Int64 = try displaced(v_op, 32)
                let v_value382: Int64 = try load(v_granulepos262, Int64.self)
                let v_cmp263: Bool = v_value382 != -1
                if v_cmp263 {
                    block = 54
                    continue
                }
                block = 57
                continue
            case 54: // if.then265
                let v_granulepos266: Int64 = try displaced(v_op, 32)
                let v_value388: Int64 = try load(v_granulepos266, Int64.self)
                let v_pcmlengths267: Int64 = try displaced(v_vf, 96)
                let v_value390: Int64 = try load(v_pcmlengths267, Int64.self)
                let v_current_link268: Int64 = try displaced(v_vf, 144)
                let v_value392: Int32 = try load(v_current_link268, Int32.self)
                let v_mul269: Int32 = v_value392 &* 2
                let v_idxprom270: Int64 = Int64(truncatingIfNeeded: v_mul269)
                let v_arrayidx271: Int64 = try displaced(v_value390, addOffset(0, scaled(Int64(v_idxprom270), 8)))
                let v_value396: Int64 = try load(v_arrayidx271, Int64.self)
                let v_sub272: Int64 = v_value388 &- v_value396
                let v_pcm_offset273: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset273, Int64(v_sub272))
                let v_pcm_offset274: Int64 = try displaced(v_vf, 120)
                let v_value401: Int64 = try load(v_pcm_offset274, Int64.self)
                let v_cmp275: Bool = v_value401 < 0
                if v_cmp275 {
                    block = 55
                    continue
                }
                block = 56
                continue
            case 55: // if.then277
                let v_pcm_offset278: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset278, Int64(0))
                block = 56
                continue
            case 56: // if.end279
                let v_pcm_offset280: Int64 = try displaced(v_vf, 120)
                let v_value410: Int64 = try load(v_pcm_offset280, Int64.self)
                let v_add281: Int64 = v_value410 &+ v_total_1
                try store(v_pcm_offset280, Int64(v_add281))
                block = 58
                continue
            case 57: // if.else282
                let v_os283: Int64 = try displaced(v_vf, 168)
                let v_call284: Int32 = try port_ogg_stream_packetout(v_os283, 0)
                let _: Int64 = Int64(truncatingIfNeeded: v_call284)
                block = 44
                continue
            case 58: // if.end288
                let v_pcm_offset289: Int64 = try displaced(v_vf, 120)
                let v_value420: Int64 = try load(v_pcm_offset289, Int64.self)
                let v_cmp290: Bool = v_value420 > v_pos
                if v_cmp290 {
                    v_result_10 = -129
                    block = 61
                    continue
                }
                block = 59
                continue
            case 59: // lor.lhs.false292
                let v_call293: Int64 = try port_ov_pcm_total(v_vf, -1)
                let v_cmp294: Bool = v_pos > v_call293
                if v_cmp294 {
                    v_result_10 = -129
                    block = 61
                    continue
                }
                block = 60
                continue
            case 60: // if.end297
                let v_bittrack: Int64 = try displaced(v_vf, 152)
                try store(v_bittrack, Double(Double(bitPattern: 0)))
                let v_samptrack: Int64 = try displaced(v_vf, 160)
                try store(v_samptrack, Double(Double(bitPattern: 0)))
                v_retval_0 = 0
                block = 62
                continue
            case 61: // seek_error
                let v_pcm_offset298: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset298, Int64(-1))
                try port__decode_clear(v_vf)
                v_conv299 = Int32(truncatingIfNeeded: v_result_10)
                v_retval_0 = v_conv299
                block = 62
                continue
            case 62: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_ov_pcm_seek_page_lap(_ v_vf: Int64, _ v_pos: Int64) throws -> Int32 {
        let v_call: Int32 = try port__ov_64_seek_lap(v_vf, v_pos, -127)
        return v_call
    }

    @_spi(Port) public func port_ov_pcm_tell(_ v_vf: Int64) throws -> Int64 {
        var v_retval_0: Int64 = 0
        var v_value9: Int64 = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value2: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value2 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_pcm_offset: Int64 = try displaced(v_vf, 120)
            v_value9 = try load(v_pcm_offset, Int64.self)
            v_retval_0 = v_value9
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_pcm_total(_ v_vf: Int64, _ v_i: Int32) throws -> Int64 {
        var v_acc_0: Int64 = 0
        var v_add: Int64 = 0
        var v_i6_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_value41: Int64 = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value3: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value3 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value10: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value10 != 0
            if v_tobool {
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value15: Int32 = try load(v_links, Int32.self)
                let v_cmp1: Bool = v_i >= v_value15
                if v_cmp1 {
                    v_retval_0 = -131
                } else {
                    let v_cmp4: Bool = v_i < 0
                    if v_cmp4 {
                        (v_acc_0, v_i6_0) = (0, 0)
                        loop4: while true {
                            let v_links7: Int64 = try displaced(v_vf, 64)
                            let v_value29: Int32 = try load(v_links7, Int32.self)
                            let v_cmp8: Bool = v_i6_0 < v_value29
                            if v_cmp8 {
                                let v_call: Int64 = try port_ov_pcm_total(v_vf, v_i6_0)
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
                        let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                        let v_value36: Int64 = try load(v_pcmlengths, Int64.self)
                        let v_mul: Int32 = v_i &* 2
                        let v_add9: Int32 = v_mul &+ 1
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add9)
                        let v_arrayidx: Int64 = try displaced(v_value36, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        v_value41 = try load(v_arrayidx, Int64.self)
                        v_retval_0 = v_value41
                    }
                }
            } else {
                v_retval_0 = -131
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_raw_seek(_ v_vf: Int64, _ v_pos: Int64) throws -> Int32 {
        var v_accblock_0: Int32 = 0
        var v_accblock_1: Int32 = 0
        var v_accblock_3: Int32 = 0
        var v_add84: Int64 = 0
        var v_call103: Int64 = 0
        var v_call171: Int32 = 0
        var v_conv136: Int64 = 0
        var v_conv166: Int32 = 0
        var v_conv46: Int32 = 0
        var v_firstflag_0: Int32 = 0
        var v_firstflag_1: Int32 = 0
        var v_granulepos69_1: Int64 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc148: Int32 = 0
        var v_lastblock_0: Int32 = 0
        var v_lastflag_0: Int32 = 0
        var v_link134_0: Int32 = 0
        var v_og: Int64 = 0
        var v_op: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_spec_select: Int64 = 0
        var v_thisblock_0: Int32 = 0
        var v_value156: Int32 = 0
        var v_work_os: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_work_os = try allocate(scaled(Int64(1), 408))
                stack.append(v_work_os)
                v_og = try allocate(scaled(Int64(1), 32))
                stack.append(v_og)
                v_op = try allocate(scaled(Int64(1), 48))
                stack.append(v_op)
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value6: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp: Bool = v_value6 < 2
                if v_cmp {
                    v_retval_0 = -131
                    block = 43
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_seekable: Int64 = try displaced(v_vf, 8)
                let v_value13: Int32 = try load(v_seekable, Int32.self)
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
                let v_end: Int64 = try displaced(v_vf, 24)
                let v_value21: Int64 = try load(v_end, Int64.self)
                let v_cmp4: Bool = v_pos > v_value21
                if v_cmp4 {
                    v_retval_0 = -131
                    block = 43
                    continue
                }
                block = 4
                continue
            case 4: // if.end6
                let v_ready_state7: Int64 = try displaced(v_vf, 128)
                let v_value26: Int32 = try load(v_ready_state7, Int32.self)
                let v_cmp8: Bool = v_value26 >= 3
                if v_cmp8 {
                    block = 5
                    continue
                }
                block = 8
                continue
            case 5: // if.then9
                let v_offsets: Int64 = try displaced(v_vf, 72)
                let v_value32: Int64 = try load(v_offsets, Int64.self)
                let v_current_link: Int64 = try displaced(v_vf, 144)
                let v_value34: Int32 = try load(v_current_link, Int32.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_value34)
                let v_arrayidx: Int64 = try displaced(v_value32, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value37: Int64 = try load(v_arrayidx, Int64.self)
                let v_cmp10: Bool = v_pos < v_value37
                if v_cmp10 {
                    block = 7
                    continue
                }
                block = 6
                continue
            case 6: // lor.lhs.false11
                let v_offsets12: Int64 = try displaced(v_vf, 72)
                let v_value43: Int64 = try load(v_offsets12, Int64.self)
                let v_current_link13: Int64 = try displaced(v_vf, 144)
                let v_value45: Int32 = try load(v_current_link13, Int32.self)
                let v_add: Int32 = v_value45 &+ 1
                let v_idxprom14: Int64 = Int64(truncatingIfNeeded: v_add)
                let v_arrayidx15: Int64 = try displaced(v_value43, addOffset(0, scaled(Int64(v_idxprom14), 8)))
                let v_value49: Int64 = try load(v_arrayidx15, Int64.self)
                let v_cmp16: Bool = v_pos >= v_value49
                if v_cmp16 {
                    block = 7
                    continue
                }
                block = 8
                continue
            case 7: // if.then17
                try port__decode_clear(v_vf)
                block = 8
                continue
            case 8: // if.end19
                let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset, Int64(-1))
                let v_os: Int64 = try displaced(v_vf, 168)
                let v_current_serialno: Int64 = try displaced(v_vf, 136)
                let v_value59: Int64 = try load(v_current_serialno, Int64.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value59)
                _ = try port_ogg_stream_reset_serialno(v_os, v_conv)
                let v_vd: Int64 = try displaced(v_vf, 576)
                _ = try port_vorbis_synthesis_restart(v_vd)
                let v_call21: Int32 = try port__seek_helper(v_vf, v_pos)
                let v_tobool22: Bool = v_call21 != 0
                if v_tobool22 {
                    block = 9
                    continue
                }
                block = 10
                continue
            case 9: // if.then23
                let v_pcm_offset24: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset24, Int64(-1))
                try port__decode_clear(v_vf)
                v_retval_0 = -137
                block = 43
                continue
            case 10: // if.end25
                let v_current_serialno26: Int64 = try displaced(v_vf, 136)
                let v_value77: Int64 = try load(v_current_serialno26, Int64.self)
                let v_conv27: Int32 = Int32(truncatingIfNeeded: v_value77)
                _ = try port_ogg_stream_init(v_work_os, v_conv27)
                _ = try port_ogg_stream_reset(v_work_os)
                (v_lastflag_0, v_firstflag_0, v_accblock_0, v_lastblock_0) = (0, 0, 0, 0)
                block = 11
                continue
            case 11: // while.body
                let v_ready_state30: Int64 = try displaced(v_vf, 128)
                let v_value97: Int32 = try load(v_ready_state30, Int32.self)
                let v_cmp31: Bool = v_value97 >= 3
                if v_cmp31 {
                    block = 12
                    continue
                }
                block = 26
                continue
            case 12: // if.then33
                let v_call34: Int32 = try port_ogg_stream_packetout(v_work_os, v_op)
                let v_cmp35: Bool = v_call34 > 0
                if v_cmp35 {
                    block = 13
                    continue
                }
                block = 26
                continue
            case 13: // if.then37
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value108: Int64 = try load(v_vi, Int64.self)
                let v_current_link38: Int64 = try displaced(v_vf, 144)
                let v_value110: Int32 = try load(v_current_link38, Int32.self)
                let v_idxprom39: Int64 = Int64(truncatingIfNeeded: v_value110)
                let v_arrayidx40: Int64 = try displaced(v_value108, addOffset(0, scaled(Int64(v_idxprom39), 56)))
                let v_codec_setup: Int64 = try displaced(v_arrayidx40, 48)
                let v_value114: Int64 = try load(v_codec_setup, Int64.self)
                let v_tobool41: Bool = v_value114 != 0
                if v_tobool41 {
                    block = 14
                    continue
                }
                block = 25
                continue
            case 14: // if.then42
                let v_vi43: Int64 = try displaced(v_vf, 104)
                let v_value120: Int64 = try load(v_vi43, Int64.self)
                let v_current_link44: Int64 = try displaced(v_vf, 144)
                let v_value122: Int32 = try load(v_current_link44, Int32.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_value122)
                let v_add_ptr: Int64 = try displaced(v_value120, addOffset(0, scaled(Int64(v_idx_ext), 56)))
                let v_call45: Int64 = try port_vorbis_packet_blocksize(v_add_ptr, v_op)
                v_conv46 = Int32(truncatingIfNeeded: v_call45)
                let v_cmp47: Bool = v_conv46 < 0
                if v_cmp47 {
                    block = 15
                    continue
                }
                block = 16
                continue
            case 15: // if.then49
                let v_os50: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_packetout(v_os50, 0)
                (v_thisblock_0, v_accblock_3) = (0, v_accblock_0)
                block = 19
                continue
            case 16: // if.else
                let v_tobool52: Bool = v_lastflag_0 == 0
                let v_tobool53: Bool = v_firstflag_0 != 0
                let v_or_cond: Bool = v_tobool52 ? true : v_tobool53
                if v_or_cond {
                    block = 18
                    continue
                }
                block = 17
                continue
            case 17: // if.then54
                let v_os55: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_packetout(v_os55, 0)
                (v_thisblock_0, v_accblock_3) = (v_conv46, v_accblock_0)
                block = 19
                continue
            case 18: // if.else57
                let v_tobool58: Bool = v_lastblock_0 != 0
                let v_add60: Int32 = v_lastblock_0 &+ v_conv46
                let v_shr: Int32 = v_add60 >> 2
                let v_add61: Int32 = v_accblock_0 &+ v_shr
                v_accblock_1 = v_tobool58 ? v_add61 : v_accblock_0
                (v_thisblock_0, v_accblock_3) = (v_conv46, v_accblock_1)
                block = 19
                continue
            case 19: // if.end64
                let v_granulepos: Int64 = try displaced(v_op, 32)
                let v_value151: Int64 = try load(v_granulepos, Int64.self)
                let v_cmp65: Bool = v_value151 != -1
                if v_cmp65 {
                    block = 20
                    continue
                }
                (v_accblock_0, v_lastblock_0) = (v_accblock_3, v_thisblock_0)
                block = 11
                continue
            case 20: // if.then67
                let v_current_link68: Int64 = try displaced(v_vf, 144)
                v_value156 = try load(v_current_link68, Int32.self)
                let v_granulepos70: Int64 = try displaced(v_op, 32)
                let v_value158: Int64 = try load(v_granulepos70, Int64.self)
                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                let v_value160: Int64 = try load(v_pcmlengths, Int64.self)
                let v_mul: Int32 = v_value156 &* 2
                let v_idxprom71: Int64 = Int64(truncatingIfNeeded: v_mul)
                let v_arrayidx72: Int64 = try displaced(v_value160, addOffset(0, scaled(Int64(v_idxprom71), 8)))
                let v_value164: Int64 = try load(v_arrayidx72, Int64.self)
                let v_sub: Int64 = v_value158 &- v_value164
                let v_cmp73: Bool = v_sub < 0
                v_spec_select = v_cmp73 ? 0 : v_sub
                (v_i_0, v_granulepos69_1) = (0, v_spec_select)
                block = 21
                continue
            case 21: // for.cond
                let v_cmp77: Bool = v_i_0 < v_value156
                if v_cmp77 {
                    block = 22
                    continue
                }
                block = 23
                continue
            case 22: // for.body
                let v_pcmlengths79: Int64 = try displaced(v_vf, 96)
                let v_value179: Int64 = try load(v_pcmlengths79, Int64.self)
                let v_mul80: Int32 = v_i_0 &* 2
                let v_add81: Int32 = v_mul80 &+ 1
                let v_idxprom82: Int64 = Int64(truncatingIfNeeded: v_add81)
                let v_arrayidx83: Int64 = try displaced(v_value179, addOffset(0, scaled(Int64(v_idxprom82), 8)))
                let v_value184: Int64 = try load(v_arrayidx83, Int64.self)
                v_add84 = v_granulepos69_1 &+ v_value184
                v_inc = v_i_0 &+ 1
                (v_i_0, v_granulepos69_1) = (v_inc, v_add84)
                block = 21
                continue
            case 23: // for.end
                let v_conv85: Int64 = Int64(truncatingIfNeeded: v_accblock_3)
                let v_sub86: Int64 = v_granulepos69_1 &- v_conv85
                let v_pcm_offset87: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset87, Int64(v_sub86))
                let v_pcm_offset88: Int64 = try displaced(v_vf, 120)
                let v_value191: Int64 = try load(v_pcm_offset88, Int64.self)
                let v_cmp89: Bool = v_value191 < 0
                if v_cmp89 {
                    block = 24
                    continue
                }
                block = 42
                continue
            case 24: // if.then91
                let v_pcm_offset92: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset92, Int64(0))
                block = 42
                continue
            case 25: // if.else95
                let v_os96: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_packetout(v_os96, 0)
                block = 26
                continue
            case 26: // if.end100
                let v_tobool101: Bool = v_lastblock_0 != 0
                if v_tobool101 {
                    block = 29
                    continue
                }
                block = 27
                continue
            case 27: // if.then102
                v_call103 = try port__get_next_page(v_vf, v_og, -1)
                let v_cmp104: Bool = v_call103 < 0
                if v_cmp104 {
                    block = 28
                    continue
                }
                block = 30
                continue
            case 28: // if.then106
                let v_call107: Int64 = try port_ov_pcm_total(v_vf, -1)
                let v_pcm_offset108: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset108, Int64(v_call107))
                block = 42
                continue
            case 29: // if.else110
                let v_pcm_offset111: Int64 = try displaced(v_vf, 120)
                try store(v_pcm_offset111, Int64(-1))
                block = 42
                continue
            case 30: // if.end112
                let v_ready_state113: Int64 = try displaced(v_vf, 128)
                let v_value221: Int32 = try load(v_ready_state113, Int32.self)
                let v_cmp114: Bool = v_value221 >= 3
                if v_cmp114 {
                    block = 31
                    continue
                }
                block = 34
                continue
            case 31: // if.then116
                let v_current_serialno117: Int64 = try displaced(v_vf, 136)
                let v_value227: Int64 = try load(v_current_serialno117, Int64.self)
                let v_call118: Int32 = try port_ogg_page_serialno(v_og)
                let v_conv119: Int64 = Int64(truncatingIfNeeded: v_call118)
                let v_cmp120: Bool = v_value227 != v_conv119
                if v_cmp120 {
                    block = 32
                    continue
                }
                block = 34
                continue
            case 32: // if.then122
                let v_call123: Int32 = try port_ogg_page_bos(v_og)
                let v_tobool124: Bool = v_call123 != 0
                if v_tobool124 {
                    block = 33
                    continue
                }
                block = 34
                continue
            case 33: // if.then125
                try port__decode_clear(v_vf)
                _ = try port_ogg_stream_clear(v_work_os)
                block = 34
                continue
            case 34: // if.end129
                let v_ready_state130: Int64 = try displaced(v_vf, 128)
                let v_value244: Int32 = try load(v_ready_state130, Int32.self)
                let v_cmp131: Bool = v_value244 < 3
                if v_cmp131 {
                    block = 35
                    continue
                }
                v_firstflag_1 = v_firstflag_0
                block = 41
                continue
            case 35: // if.then133
                let v_call135: Int32 = try port_ogg_page_serialno(v_og)
                v_conv136 = Int64(truncatingIfNeeded: v_call135)
                v_link134_0 = 0
                block = 36
                continue
            case 36: // for.cond137
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value256: Int32 = try load(v_links, Int32.self)
                let v_cmp138: Bool = v_link134_0 < v_value256
                if v_cmp138 {
                    block = 37
                    continue
                }
                block = 39
                continue
            case 37: // for.body140
                let v_serialnos: Int64 = try displaced(v_vf, 88)
                let v_value261: Int64 = try load(v_serialnos, Int64.self)
                let v_idxprom141: Int64 = Int64(truncatingIfNeeded: v_link134_0)
                let v_arrayidx142: Int64 = try displaced(v_value261, addOffset(0, scaled(Int64(v_idxprom141), 8)))
                let v_value264: Int64 = try load(v_arrayidx142, Int64.self)
                let v_cmp143: Bool = v_value264 == v_conv136
                if v_cmp143 {
                    block = 39
                    continue
                }
                block = 38
                continue
            case 38: // for.inc147
                v_inc148 = v_link134_0 &+ 1
                v_link134_0 = v_inc148
                block = 36
                continue
            case 39: // for.end149
                let v_links150: Int64 = try displaced(v_vf, 64)
                let v_value269: Int32 = try load(v_links150, Int32.self)
                let v_cmp151: Bool = v_link134_0 == v_value269
                if v_cmp151 {
                    block = 11
                    continue
                }
                block = 40
                continue
            case 40: // if.end154
                let v_current_link155: Int64 = try displaced(v_vf, 144)
                try store(v_current_link155, Int32(v_link134_0))
                let v_current_serialno156: Int64 = try displaced(v_vf, 136)
                try store(v_current_serialno156, Int64(v_conv136))
                let v_os157: Int64 = try displaced(v_vf, 168)
                let v_conv158: Int32 = Int32(truncatingIfNeeded: v_conv136)
                _ = try port_ogg_stream_reset_serialno(v_os157, v_conv158)
                let v_conv160: Int32 = Int32(truncatingIfNeeded: v_conv136)
                _ = try port_ogg_stream_reset_serialno(v_work_os, v_conv160)
                let v_ready_state162: Int64 = try displaced(v_vf, 128)
                try store(v_ready_state162, Int32(3))
                let v_dataoffsets: Int64 = try displaced(v_vf, 80)
                let v_value285: Int64 = try load(v_dataoffsets, Int64.self)
                let v_idxprom163: Int64 = Int64(truncatingIfNeeded: v_link134_0)
                let v_arrayidx164: Int64 = try displaced(v_value285, addOffset(0, scaled(Int64(v_idxprom163), 8)))
                let v_value288: Int64 = try load(v_arrayidx164, Int64.self)
                let v_cmp165: Bool = v_call103 <= v_value288
                v_conv166 = v_cmp165 ? 1 : 0
                v_firstflag_1 = v_conv166
                block = 41
                continue
            case 41: // if.end167
                let v_os168: Int64 = try displaced(v_vf, 168)
                _ = try port_ogg_stream_pagein(v_os168, v_og)
                _ = try port_ogg_stream_pagein(v_work_os, v_og)
                v_call171 = try port_ogg_page_eos(v_og)
                (v_lastflag_0, v_firstflag_0) = (v_call171, v_firstflag_1)
                block = 11
                continue
            case 42: // while.end
                _ = try port_ogg_stream_clear(v_work_os)
                let v_bittrack: Int64 = try displaced(v_vf, 152)
                try store(v_bittrack, Double(Double(bitPattern: 0)))
                let v_samptrack: Int64 = try displaced(v_vf, 160)
                try store(v_samptrack, Double(Double(bitPattern: 0)))
                v_retval_0 = 0
                block = 43
                continue
            case 43: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_ov_raw_seek_lap(_ v_vf: Int64, _ v_pos: Int64) throws -> Int32 {
        let v_call: Int32 = try port__ov_64_seek_lap(v_vf, v_pos, -128)
        return v_call
    }

    @_spi(Port) public func port_ov_raw_tell(_ v_vf: Int64) throws -> Int64 {
        var v_retval_0: Int64 = 0
        var v_value9: Int64 = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value2: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value2 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_offset: Int64 = try displaced(v_vf, 16)
            v_value9 = try load(v_offset, Int64.self)
            v_retval_0 = v_value9
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_raw_total(_ v_vf: Int64, _ v_i: Int32) throws -> Int64 {
        var v_acc_0: Int64 = 0
        var v_add: Int64 = 0
        var v_i6_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_sub: Int64 = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value3: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value3 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value10: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value10 != 0
            if v_tobool {
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value15: Int32 = try load(v_links, Int32.self)
                let v_cmp1: Bool = v_i >= v_value15
                if v_cmp1 {
                    v_retval_0 = -131
                } else {
                    let v_cmp4: Bool = v_i < 0
                    if v_cmp4 {
                        (v_acc_0, v_i6_0) = (0, 0)
                        loop4: while true {
                            let v_links7: Int64 = try displaced(v_vf, 64)
                            let v_value29: Int32 = try load(v_links7, Int32.self)
                            let v_cmp8: Bool = v_i6_0 < v_value29
                            if v_cmp8 {
                                let v_call: Int64 = try port_ov_raw_total(v_vf, v_i6_0)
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
                        let v_offsets: Int64 = try displaced(v_vf, 72)
                        let v_value36: Int64 = try load(v_offsets, Int64.self)
                        let v_add9: Int32 = v_i &+ 1
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add9)
                        let v_arrayidx: Int64 = try displaced(v_value36, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        let v_value40: Int64 = try load(v_arrayidx, Int64.self)
                        let v_offsets10: Int64 = try displaced(v_vf, 72)
                        let v_value42: Int64 = try load(v_offsets10, Int64.self)
                        let v_idxprom11: Int64 = Int64(truncatingIfNeeded: v_i)
                        let v_arrayidx12: Int64 = try displaced(v_value42, addOffset(0, scaled(Int64(v_idxprom11), 8)))
                        let v_value45: Int64 = try load(v_arrayidx12, Int64.self)
                        v_sub = v_value40 &- v_value45
                        v_retval_0 = v_sub
                    }
                }
            } else {
                v_retval_0 = -131
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_read(_ v_vf: Int64, _ v_buffer: Int64, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int64) throws -> Int64 {
        let v_call: Int64 = try port_ov_read_filter(v_vf, v_buffer, v_length, v_bigendianp, v_word, v_sgned, v_bitstream, 0, 0)
        return v_call
    }

    @_spi(Port) public func port_ov_read_filter(_ v_vf: Int64, _ v_buffer: Int64, _ v_length: Int32, _ v_bigendianp: Int32, _ v_word: Int32, _ v_sgned: Int32, _ v_bitstream: Int64, _ v_filter: Int64, _ v_filter_param: Int64) throws -> Int64 {
        if v_word == 2, v_bigendianp == 0, v_filter == 0,
           let packed = try readStereoPCM16(v_vf, output: v_buffer, byteLimit: v_length,
                                           signed: v_sgned != 0, bitstream: v_bitstream) {
            return packed
        }
        var v_add_ptr: Int64 = 0
        var v_add_ptr113: Int64 = 0
        var v_add_ptr131: Int64 = 0
        var v_add_ptr153: Int64 = 0
        var v_buffer_addr_0: Int64 = 0
        var v_buffer_addr_1: Int64 = 0
        var v_buffer_addr_2: Int64 = 0
        var v_buffer_addr_3: Int64 = 0
        var v_buffer_addr_4: Int64 = 0
        var v_buffer_addr_5: Int64 = 0
        var v_call: Int32 = 0
        var v_call11: Int32 = 0
        var v_cond: Int32 = 0
        var v_cond80: Int32 = 0
        var v_conv: Int64 = 0
        var v_conv19: Int64 = 0
        var v_conv26: Int64 = 0
        var v_dest_0: Int64 = 0
        var v_dest129_0: Int64 = 0
        var v_div39: Int64 = 0
        var v_fpu: Int64 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i_2: Int32 = 0
        var v_i_3: Int32 = 0
        var v_i_4: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc115: Int32 = 0
        var v_inc118: Int32 = 0
        var v_inc155: Int32 = 0
        var v_inc158: Int32 = 0
        var v_inc196: Int32 = 0
        var v_inc199: Int32 = 0
        var v_inc237: Int32 = 0
        var v_inc240: Int32 = 0
        var v_inc75: Int32 = 0
        var v_incdec_ptr: Int64 = 0
        var v_incdec_ptr194: Int64 = 0
        var v_incdec_ptr235: Int64 = 0
        var v_j_0: Int32 = 0
        var v_j_1: Int32 = 0
        var v_j_2: Int32 = 0
        var v_j_3: Int32 = 0
        var v_j_4: Int32 = 0
        var v_mul: Int64 = 0
        var v_mul253: Int64 = 0
        var v_pcm: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_samples_0: Int64 = 0
        var v_value158: Int64 = 0
        var v_value202: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_pcm = try allocate(scaled(Int64(1), 8))
                stack.append(v_pcm)
                v_fpu = try allocate(scaled(Int64(1), 2))
                stack.append(v_fpu)
                v_call = try port_host_is_big_endian()
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value14: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp: Bool = v_value14 < 2
                let v_cmp1: Bool = v_word <= 0
                let v_or_cond105: Bool = v_cmp || v_cmp1
                if v_or_cond105 {
                    v_retval_0 = -131
                    block = 52
                    continue
                }
                block = 1
                continue
            case 1: // while.body
                let v_ready_state4: Int64 = try displaced(v_vf, 128)
                let v_value23: Int32 = try load(v_ready_state4, Int32.self)
                let v_cmp5: Bool = v_value23 == 4
                if v_cmp5 {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // if.then6
                let v_vd: Int64 = try displaced(v_vf, 576)
                let v_call7: Int32 = try port_vorbis_synthesis_pcmout(v_vd, v_pcm)
                v_conv = Int64(truncatingIfNeeded: v_call7)
                let v_tobool: Bool = v_conv != 0
                if v_tobool {
                    block = 6
                    continue
                }
                block = 3
                continue
            case 3: // if.end10
                v_call11 = try port__fetch_and_process_packet(v_vf, 0, 1, 1)
                let v_cmp12: Bool = v_call11 == -2
                if v_cmp12 {
                    v_retval_0 = 0
                    block = 52
                    continue
                }
                block = 4
                continue
            case 4: // if.end15
                let v_cmp16: Bool = v_call11 <= 0
                if v_cmp16 {
                    block = 5
                    continue
                }
                block = 1
                continue
            case 5: // if.then18
                v_conv19 = Int64(truncatingIfNeeded: v_call11)
                v_retval_0 = v_conv19
                block = 52
                continue
            case 6: // while.end
                let v_cmp21: Bool = v_conv > 0
                if v_cmp21 {
                    block = 7
                    continue
                }
                v_retval_0 = v_conv
                block = 52
                continue
            case 7: // if.then23
                let v_call24: Int64 = try port_ov_info(v_vf, -1)
                let v_channels25: Int64 = try displaced(v_call24, 4)
                let v_value51: Int32 = try load(v_channels25, Int32.self)
                v_conv26 = Int64(truncatingIfNeeded: v_value51)
                let v_conv27: Int64 = Int64(truncatingIfNeeded: v_word)
                v_mul = v_conv27 &* v_conv26
                let v_cmp28: Bool = v_conv26 < 1
                let v_cmp30: Bool = v_conv26 > 255
                let v_or_cond: Bool = v_cmp28 || v_cmp30
                if v_or_cond {
                    v_retval_0 = -131
                    block = 52
                    continue
                }
                block = 8
                continue
            case 8: // if.end33
                let v_conv34: Int64 = Int64(truncatingIfNeeded: v_length)
                let v_div: Int64 = try signedDivision(v_conv34, v_mul, remainder: false)
                let v_cmp35: Bool = v_conv > v_div
                if v_cmp35 {
                    block = 9
                    continue
                }
                v_samples_0 = v_conv
                block = 10
                continue
            case 9: // if.then37
                let v_conv38: Int64 = Int64(truncatingIfNeeded: v_length)
                v_div39 = try signedDivision(v_conv38, v_mul, remainder: false)
                v_samples_0 = v_div39
                block = 10
                continue
            case 10: // if.end40
                let v_cmp41: Bool = v_samples_0 <= 0
                if v_cmp41 {
                    v_retval_0 = -131
                    block = 52
                    continue
                }
                block = 11
                continue
            case 11: // if.end44
                let v_tobool45: Bool = v_filter != 0
                if v_tobool45 {
                    block = 12
                    continue
                }
                block = 13
                continue
            case 12: // if.then46
                let v_value77: Int64 = try load(v_pcm, Int64.self)
                try dispatch_Int64_Int64_Int64_Int64_Void(v_filter, v_value77, v_conv26, v_samples_0, v_filter_param)
                block = 13
                continue
            case 13: // if.end47
                if v_word == 1 || v_word == 2 {
                    try packIntegerPCM(v_pcm, v_buffer, v_samples_0, v_conv26, v_word, v_sgned, v_bigendianp)
                    block = 49
                    continue
                }
                let v_cmp48: Bool = v_word == 1
                if v_cmp48 {
                    block = 14
                    continue
                }
                block = 20
                continue
            case 14: // if.then50
                let v_tobool51: Bool = v_sgned != 0
                let _: Int64 = v_tobool51 ? 1 : 0
                v_cond = v_tobool51 ? 0 : 128
                try port_vorbis_fpu_setround(v_fpu)
                (v_j_0, v_buffer_addr_0) = (0, v_buffer)
                block = 15
                continue
            case 15: // for.cond
                let v_conv52: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_cmp53: Bool = v_conv52 < v_samples_0
                if v_cmp53 {
                    (v_i_0, v_buffer_addr_1) = (0, v_buffer_addr_0)
                    block = 16
                    continue
                }
                block = 19
                continue
            case 16: // for.cond55
                let v_conv56: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_cmp57: Bool = v_conv56 < v_conv26
                if v_cmp57 {
                    block = 17
                    continue
                }
                block = 18
                continue
            case 17: // for.body59
                let v_value108: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_value108, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value111: Int64 = try load(v_arrayidx, Int64.self)
                let v_idxprom60: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx61: Int64 = try displaced(v_value111, addOffset(0, scaled(Int64(v_idxprom60), 4)))
                let v_value114: Float = try load(v_arrayidx61, Float.self)
                let v_mul62: Float = v_value114 * Float(bitPattern: 1124073472)
                let v_conv63: Double = Double(v_mul62)
                let v_call64: Int32 = try port_vorbis_ftoi(v_conv63)
                let v_cmp65: Bool = v_call64 > 127
                let v_cmp68: Bool = v_call64 < -128
                let v_spec_select: Int32 = v_cmp68 ? -128 : v_call64
                let v_val_1: Int32 = v_cmp65 ? 127 : v_spec_select
                let v_add: Int32 = v_val_1 &+ v_cond
                let v_conv73: Int8 = Int8(truncatingIfNeeded: v_add)
                v_incdec_ptr = try displaced(v_buffer_addr_1, 1)
                try store(v_buffer_addr_1, Int8(v_conv73))
                v_inc = v_i_0 &+ 1
                (v_i_0, v_buffer_addr_1) = (v_inc, v_incdec_ptr)
                block = 16
                continue
            case 18: // for.inc74
                v_inc75 = v_j_0 &+ 1
                (v_j_0, v_buffer_addr_0) = (v_inc75, v_buffer_addr_1)
                block = 15
                continue
            case 19: // for.end76
                let v_value128: Int16 = try load(v_fpu, Int16.self)
                try port_vorbis_fpu_restore(v_value128)
                block = 49
                continue
            case 20: // if.else77
                let v_tobool79: Bool = v_sgned != 0
                let _: Int64 = v_tobool79 ? 1 : 0
                v_cond80 = v_tobool79 ? 0 : 32768
                let v_cmp81: Bool = v_call == v_bigendianp
                if v_cmp81 {
                    block = 21
                    continue
                }
                block = 36
                continue
            case 21: // if.then83
                let v_tobool84: Bool = v_sgned != 0
                if v_tobool84 {
                    block = 22
                    continue
                }
                block = 29
                continue
            case 22: // if.then85
                try port_vorbis_fpu_setround(v_fpu)
                v_i_1 = 0
                block = 23
                continue
            case 23: // for.cond86
                let v_conv87: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_cmp88: Bool = v_conv87 < v_conv26
                if v_cmp88 {
                    block = 24
                    continue
                }
                block = 28
                continue
            case 24: // for.body90
                let v_value155: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom91: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx92: Int64 = try displaced(v_value155, addOffset(0, scaled(Int64(v_idxprom91), 8)))
                v_value158 = try load(v_arrayidx92, Int64.self)
                let v_idx_ext: Int64 = Int64(truncatingIfNeeded: v_i_1)
                v_add_ptr = try displaced(v_buffer, addOffset(0, scaled(Int64(v_idx_ext), 2)))
                (v_j_1, v_dest_0) = (0, v_add_ptr)
                block = 25
                continue
            case 25: // for.cond93
                let v_conv94: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_cmp95: Bool = v_conv94 < v_samples_0
                if v_cmp95 {
                    block = 26
                    continue
                }
                block = 27
                continue
            case 26: // for.body97
                let v_idxprom98: Int64 = Int64(truncatingIfNeeded: v_j_1)
                let v_arrayidx99: Int64 = try displaced(v_value158, addOffset(0, scaled(Int64(v_idxprom98), 4)))
                let v_value173: Float = try load(v_arrayidx99, Float.self)
                let v_mul100: Float = v_value173 * Float(bitPattern: 1191182336)
                let v_conv101: Double = Double(v_mul100)
                let v_call102: Int32 = try port_vorbis_ftoi(v_conv101)
                let v_cmp103: Bool = v_call102 > 32767
                let v_cmp107: Bool = v_call102 < -32768
                let v_spec_select101: Int32 = v_cmp107 ? -32768 : v_call102
                let v_val_3: Int32 = v_cmp103 ? 32767 : v_spec_select101
                let v_conv112: Int16 = Int16(truncatingIfNeeded: v_val_3)
                try store(v_dest_0, Int16(v_conv112))
                v_add_ptr113 = try displaced(v_dest_0, addOffset(0, scaled(Int64(v_conv26), 2)))
                v_inc115 = v_j_1 &+ 1
                (v_j_1, v_dest_0) = (v_inc115, v_add_ptr113)
                block = 25
                continue
            case 27: // for.inc117
                v_inc118 = v_i_1 &+ 1
                v_i_1 = v_inc118
                block = 23
                continue
            case 28: // for.end119
                let v_value185: Int16 = try load(v_fpu, Int16.self)
                try port_vorbis_fpu_restore(v_value185)
                block = 49
                continue
            case 29: // if.else120
                try port_vorbis_fpu_setround(v_fpu)
                v_i_2 = 0
                block = 30
                continue
            case 30: // for.cond121
                let v_conv122: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_cmp123: Bool = v_conv122 < v_conv26
                if v_cmp123 {
                    block = 31
                    continue
                }
                block = 35
                continue
            case 31: // for.body125
                let v_value199: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom127: Int64 = Int64(truncatingIfNeeded: v_i_2)
                let v_arrayidx128: Int64 = try displaced(v_value199, addOffset(0, scaled(Int64(v_idxprom127), 8)))
                v_value202 = try load(v_arrayidx128, Int64.self)
                let v_idx_ext130: Int64 = Int64(truncatingIfNeeded: v_i_2)
                v_add_ptr131 = try displaced(v_buffer, addOffset(0, scaled(Int64(v_idx_ext130), 2)))
                (v_j_2, v_dest129_0) = (0, v_add_ptr131)
                block = 32
                continue
            case 32: // for.cond132
                let v_conv133: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_cmp134: Bool = v_conv133 < v_samples_0
                if v_cmp134 {
                    block = 33
                    continue
                }
                block = 34
                continue
            case 33: // for.body136
                let v_idxprom137: Int64 = Int64(truncatingIfNeeded: v_j_2)
                let v_arrayidx138: Int64 = try displaced(v_value202, addOffset(0, scaled(Int64(v_idxprom137), 4)))
                let v_value217: Float = try load(v_arrayidx138, Float.self)
                let v_mul139: Float = v_value217 * Float(bitPattern: 1191182336)
                let v_conv140: Double = Double(v_mul139)
                let v_call141: Int32 = try port_vorbis_ftoi(v_conv140)
                let v_cmp142: Bool = v_call141 > 32767
                let v_cmp146: Bool = v_call141 < -32768
                let v_spec_select102: Int32 = v_cmp146 ? -32768 : v_call141
                let v_val_5: Int32 = v_cmp142 ? 32767 : v_spec_select102
                let v_add151: Int32 = v_val_5 &+ v_cond80
                let v_conv152: Int16 = Int16(truncatingIfNeeded: v_add151)
                try store(v_dest129_0, Int16(v_conv152))
                v_add_ptr153 = try displaced(v_dest129_0, addOffset(0, scaled(Int64(v_conv26), 2)))
                v_inc155 = v_j_2 &+ 1
                (v_j_2, v_dest129_0) = (v_inc155, v_add_ptr153)
                block = 32
                continue
            case 34: // for.inc157
                v_inc158 = v_i_2 &+ 1
                v_i_2 = v_inc158
                block = 30
                continue
            case 35: // for.end159
                let v_value230: Int16 = try load(v_fpu, Int16.self)
                try port_vorbis_fpu_restore(v_value230)
                block = 49
                continue
            case 36: // if.else161
                let v_tobool162: Bool = v_bigendianp != 0
                if v_tobool162 {
                    block = 37
                    continue
                }
                block = 43
                continue
            case 37: // if.then163
                try port_vorbis_fpu_setround(v_fpu)
                (v_j_3, v_buffer_addr_2) = (0, v_buffer)
                block = 38
                continue
            case 38: // for.cond164
                let v_conv165: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_cmp166: Bool = v_conv165 < v_samples_0
                if v_cmp166 {
                    (v_i_3, v_buffer_addr_3) = (0, v_buffer_addr_2)
                    block = 39
                    continue
                }
                block = 42
                continue
            case 39: // for.cond169
                let v_conv170: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_cmp171: Bool = v_conv170 < v_conv26
                if v_cmp171 {
                    block = 40
                    continue
                }
                block = 41
                continue
            case 40: // for.body173
                let v_value257: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom174: Int64 = Int64(truncatingIfNeeded: v_i_3)
                let v_arrayidx175: Int64 = try displaced(v_value257, addOffset(0, scaled(Int64(v_idxprom174), 8)))
                let v_value260: Int64 = try load(v_arrayidx175, Int64.self)
                let v_idxprom176: Int64 = Int64(truncatingIfNeeded: v_j_3)
                let v_arrayidx177: Int64 = try displaced(v_value260, addOffset(0, scaled(Int64(v_idxprom176), 4)))
                let v_value263: Float = try load(v_arrayidx177, Float.self)
                let v_mul178: Float = v_value263 * Float(bitPattern: 1191182336)
                let v_conv179: Double = Double(v_mul178)
                let v_call180: Int32 = try port_vorbis_ftoi(v_conv179)
                let v_cmp181: Bool = v_call180 > 32767
                let v_cmp185: Bool = v_call180 < -32768
                let v_spec_select103: Int32 = v_cmp185 ? -32768 : v_call180
                let v_val_7: Int32 = v_cmp181 ? 32767 : v_spec_select103
                let v_add190: Int32 = v_val_7 &+ v_cond80
                let v_shr: Int32 = v_add190 >> 8
                let v_conv191: Int8 = Int8(truncatingIfNeeded: v_shr)
                let v_incdec_ptr192: Int64 = try displaced(v_buffer_addr_3, 1)
                try store(v_buffer_addr_3, Int8(v_conv191))
                let v_and: Int32 = v_add190 & 255
                let v_conv193: Int8 = Int8(truncatingIfNeeded: v_and)
                v_incdec_ptr194 = try displaced(v_incdec_ptr192, 1)
                try store(v_incdec_ptr192, Int8(v_conv193))
                v_inc196 = v_i_3 &+ 1
                (v_i_3, v_buffer_addr_3) = (v_inc196, v_incdec_ptr194)
                block = 39
                continue
            case 41: // for.inc198
                v_inc199 = v_j_3 &+ 1
                (v_j_3, v_buffer_addr_2) = (v_inc199, v_buffer_addr_3)
                block = 38
                continue
            case 42: // for.end200
                let v_value281: Int16 = try load(v_fpu, Int16.self)
                try port_vorbis_fpu_restore(v_value281)
                block = 49
                continue
            case 43: // if.else201
                try port_vorbis_fpu_setround(v_fpu)
                (v_j_4, v_buffer_addr_4) = (0, v_buffer)
                block = 44
                continue
            case 44: // for.cond203
                let v_conv204: Int64 = Int64(truncatingIfNeeded: v_j_4)
                let v_cmp205: Bool = v_conv204 < v_samples_0
                if v_cmp205 {
                    (v_i_4, v_buffer_addr_5) = (0, v_buffer_addr_4)
                    block = 45
                    continue
                }
                block = 48
                continue
            case 45: // for.cond208
                let v_conv209: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_cmp210: Bool = v_conv209 < v_conv26
                if v_cmp210 {
                    block = 46
                    continue
                }
                block = 47
                continue
            case 46: // for.body212
                let v_value304: Int64 = try load(v_pcm, Int64.self)
                let v_idxprom213: Int64 = Int64(truncatingIfNeeded: v_i_4)
                let v_arrayidx214: Int64 = try displaced(v_value304, addOffset(0, scaled(Int64(v_idxprom213), 8)))
                let v_value307: Int64 = try load(v_arrayidx214, Int64.self)
                let v_idxprom215: Int64 = Int64(truncatingIfNeeded: v_j_4)
                let v_arrayidx216: Int64 = try displaced(v_value307, addOffset(0, scaled(Int64(v_idxprom215), 4)))
                let v_value310: Float = try load(v_arrayidx216, Float.self)
                let v_mul217: Float = v_value310 * Float(bitPattern: 1191182336)
                let v_conv218: Double = Double(v_mul217)
                let v_call219: Int32 = try port_vorbis_ftoi(v_conv218)
                let v_cmp220: Bool = v_call219 > 32767
                let v_cmp224: Bool = v_call219 < -32768
                let v_spec_select104: Int32 = v_cmp224 ? -32768 : v_call219
                let v_val202_1: Int32 = v_cmp220 ? 32767 : v_spec_select104
                let v_add229: Int32 = v_val202_1 &+ v_cond80
                let v_and230: Int32 = v_add229 & 255
                let v_conv231: Int8 = Int8(truncatingIfNeeded: v_and230)
                let v_incdec_ptr232: Int64 = try displaced(v_buffer_addr_5, 1)
                try store(v_buffer_addr_5, Int8(v_conv231))
                let v_shr233: Int32 = v_add229 >> 8
                let v_conv234: Int8 = Int8(truncatingIfNeeded: v_shr233)
                v_incdec_ptr235 = try displaced(v_incdec_ptr232, 1)
                try store(v_incdec_ptr232, Int8(v_conv234))
                v_inc237 = v_i_4 &+ 1
                (v_i_4, v_buffer_addr_5) = (v_inc237, v_incdec_ptr235)
                block = 45
                continue
            case 47: // for.inc239
                v_inc240 = v_j_4 &+ 1
                (v_j_4, v_buffer_addr_4) = (v_inc240, v_buffer_addr_5)
                block = 44
                continue
            case 48: // for.end241
                let v_value328: Int16 = try load(v_fpu, Int16.self)
                try port_vorbis_fpu_restore(v_value328)
                block = 49
                continue
            case 49: // if.end244
                let v_vd245: Int64 = try displaced(v_vf, 576)
                let v_conv246: Int32 = Int32(truncatingIfNeeded: v_samples_0)
                _ = try port_vorbis_synthesis_read(v_vd245, v_conv246)
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value336: Int64 = try load(v_vi, Int64.self)
                let v_call248: Int32 = try port_vorbis_synthesis_halfrate_p(v_value336)
                let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call248))
                let v_shl: Int64 = v_samples_0 << v_sh_prom
                let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                let v_value342: Int64 = try load(v_pcm_offset, Int64.self)
                let v_add249: Int64 = v_value342 &+ v_shl
                try store(v_pcm_offset, Int64(v_add249))
                let v_tobool250: Bool = v_bitstream != 0
                if v_tobool250 {
                    block = 50
                    continue
                }
                block = 51
                continue
            case 50: // if.then251
                let v_current_link: Int64 = try displaced(v_vf, 144)
                let v_value350: Int32 = try load(v_current_link, Int32.self)
                try store(v_bitstream, Int32(v_value350))
                block = 51
                continue
            case 51: // if.end252
                v_mul253 = v_samples_0 &* v_mul
                v_retval_0 = v_mul253
                block = 52
                continue
            case 52: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_ov_read_float(_ v_vf: Int64, _ v_pcm_channels: Int64, _ v_length: Int32, _ v_bitstream: Int64) throws -> Int64 {
        var v_call23: Int32 = 0
        var v_call5: Int32 = 0
        var v_conv: Int64 = 0
        var v_conv31: Int64 = 0
        var v_pcm: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_spec_select: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_pcm = try allocate(scaled(Int64(1), 8))
                stack.append(v_pcm)
                let v_ready_state: Int64 = try displaced(v_vf, 128)
                let v_value6: Int32 = try load(v_ready_state, Int32.self)
                let v_cmp: Bool = v_value6 < 2
                if v_cmp {
                    v_retval_0 = -131
                    block = 10
                    continue
                }
                block = 1
                continue
            case 1: // while.body
                let v_ready_state1: Int64 = try displaced(v_vf, 128)
                let v_value13: Int32 = try load(v_ready_state1, Int32.self)
                let v_cmp2: Bool = v_value13 == 4
                if v_cmp2 {
                    block = 2
                    continue
                }
                block = 7
                continue
            case 2: // if.then3
                let v_vd: Int64 = try displaced(v_vf, 576)
                let v_call: Int32 = try port_vorbis_synthesis_pcmout(v_vd, v_pcm)
                v_conv = Int64(truncatingIfNeeded: v_call)
                let v_tobool: Bool = v_conv != 0
                if v_tobool {
                    block = 3
                    continue
                }
                block = 7
                continue
            case 3: // if.then4
                let v_vi: Int64 = try displaced(v_vf, 104)
                let v_value26: Int64 = try load(v_vi, Int64.self)
                v_call5 = try port_vorbis_synthesis_halfrate_p(v_value26)
                let v_tobool6: Bool = v_pcm_channels != 0
                if v_tobool6 {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // if.then7
                let v_value33: Int64 = try load(v_pcm, Int64.self)
                try store(v_pcm_channels, Int64(v_value33))
                block = 5
                continue
            case 5: // if.end8
                let v_conv9: Int64 = Int64(truncatingIfNeeded: v_length)
                let v_cmp10: Bool = v_conv > v_conv9
                let v_conv13: Int64 = Int64(truncatingIfNeeded: v_length)
                v_spec_select = v_cmp10 ? v_conv13 : v_conv
                let v_vd15: Int64 = try displaced(v_vf, 576)
                let v_conv16: Int32 = Int32(truncatingIfNeeded: v_spec_select)
                _ = try port_vorbis_synthesis_read(v_vd15, v_conv16)
                let v_sh_prom: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_call5))
                let v_shl: Int64 = v_spec_select << v_sh_prom
                let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                let v_value47: Int64 = try load(v_pcm_offset, Int64.self)
                let v_add: Int64 = v_value47 &+ v_shl
                try store(v_pcm_offset, Int64(v_add))
                let v_tobool18: Bool = v_bitstream != 0
                if v_tobool18 {
                    block = 6
                    continue
                }
                v_retval_0 = v_spec_select
                block = 10
                continue
            case 6: // if.then19
                let v_current_link: Int64 = try displaced(v_vf, 144)
                let v_value54: Int32 = try load(v_current_link, Int32.self)
                try store(v_bitstream, Int32(v_value54))
                v_retval_0 = v_spec_select
                block = 10
                continue
            case 7: // if.end22
                v_call23 = try port__fetch_and_process_packet(v_vf, 0, 1, 1)
                let v_cmp24: Bool = v_call23 == -2
                if v_cmp24 {
                    v_retval_0 = 0
                    block = 10
                    continue
                }
                block = 8
                continue
            case 8: // if.end27
                let v_cmp28: Bool = v_call23 <= 0
                if v_cmp28 {
                    block = 9
                    continue
                }
                block = 1
                continue
            case 9: // if.then30
                v_conv31 = Int64(truncatingIfNeeded: v_call23)
                v_retval_0 = v_conv31
                block = 10
                continue
            case 10: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_ov_seekable(_ v_vf: Int64) throws -> Int64 {
        let v_seekable: Int64 = try displaced(v_vf, 8)
        let v_value2: Int32 = try load(v_seekable, Int32.self)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value2)
        return v_conv
    }

    @_spi(Port) public func port_ov_serialnumber(_ v_vf: Int64, _ v_i: Int32) throws -> Int64 {
        var v_call: Int64 = 0
        var v_call4: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_value31: Int64 = 0
        var v_value37: Int64 = 0
        let v_links: Int64 = try displaced(v_vf, 64)
        let v_value3: Int32 = try load(v_links, Int32.self)
        let v_cmp: Bool = v_i >= v_value3
        if v_cmp {
            let v_links1: Int64 = try displaced(v_vf, 64)
            let v_value10: Int32 = try load(v_links1, Int32.self)
            let v_sub: Int32 = v_value10 &- 1
            v_call = try port_ov_serialnumber(v_vf, v_sub)
            v_retval_0 = v_call
        } else {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value17: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value17 == 0
            let v_cmp2: Bool = v_i >= 0
            let v_or_cond: Bool = v_tobool && v_cmp2
            if v_or_cond {
                v_call4 = try port_ov_serialnumber(v_vf, -1)
                v_retval_0 = v_call4
            } else {
                let v_cmp6: Bool = v_i < 0
                if v_cmp6 {
                    let v_current_serialno: Int64 = try displaced(v_vf, 136)
                    v_value31 = try load(v_current_serialno, Int64.self)
                    v_retval_0 = v_value31
                } else {
                    let v_serialnos: Int64 = try displaced(v_vf, 88)
                    let v_value34: Int64 = try load(v_serialnos, Int64.self)
                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i)
                    let v_arrayidx: Int64 = try displaced(v_value34, addOffset(0, scaled(Int64(v_idxprom), 8)))
                    v_value37 = try load(v_arrayidx, Int64.self)
                    v_retval_0 = v_value37
                }
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_streams(_ v_vf: Int64) throws -> Int64 {
        let v_links: Int64 = try displaced(v_vf, 64)
        let v_value2: Int32 = try load(v_links, Int32.self)
        let v_conv: Int64 = Int64(truncatingIfNeeded: v_value2)
        return v_conv
    }

    @_spi(Port) public func port_ov_test(_ v_f: Int64, _ v_vf: Int64, _ v_initial: Int64, _ v_ibytes: Int64) throws -> Int32 {
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        let v_callbacks = try allocate(scaled(Int64(1), 32))
        stack.append(v_callbacks)
        try port_llvm_memcpy_p0_p0_i64(v_callbacks, (tableBase + 591512), 32, false)
        let v_call: Int32 = try port_ov_test_callbacks(v_f, v_vf, v_initial, v_ibytes, v_callbacks)
        return v_call
    }

    @_spi(Port) public func port_ov_test_callbacks(_ v_f: Int64, _ v_vf: Int64, _ v_initial: Int64, _ v_ibytes: Int64, _ v_callbacks: Int64) throws -> Int32 {
        let v_call: Int32 = try port__ov_open1(v_f, v_vf, v_initial, v_ibytes, v_callbacks)
        return v_call
    }

    @_spi(Port) public func port_ov_test_open(_ v_vf: Int64) throws -> Int32 {
        var v_call: Int32 = 0
        var v_retval_0: Int32 = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value2: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value2 != 1
        if v_cmp {
            v_retval_0 = -131
        } else {
            v_call = try port__ov_open2(v_vf)
            v_retval_0 = v_call
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_time_seek(_ v_vf: Int64, _ v_seconds: Double) throws -> Int32 {
        var v_add10: Double = 0
        var v_add12: Int64 = 0
        var v_call: Double = 0
        var v_call23: Int32 = 0
        var v_inc: Int32 = 0
        var v_link_0: Int32 = 0
        var v_pcm_total_0: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_time_total_0: Double = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value3: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value3 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value10: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value10 != 0
            if v_tobool {
                let v_cmp3: Bool = v_seconds < Double(bitPattern: 0)
                if v_cmp3 {
                    v_retval_0 = -131
                } else {
                    (v_pcm_total_0, v_time_total_0, v_link_0) = (0, Double(bitPattern: 0), 0)
                    loop3: while true {
                        let v_links: Int64 = try displaced(v_vf, 64)
                        let v_value25: Int32 = try load(v_links, Int32.self)
                        let v_cmp6: Bool = v_link_0 < v_value25
                        if v_cmp6 {
                            v_call = try port_ov_time_total(v_vf, v_link_0)
                            let v_add: Double = v_time_total_0 + v_call
                            let v_cmp7: Bool = v_seconds < v_add
                            if v_cmp7 {
                                break loop3
                            } else {
                                v_add10 = v_time_total_0 + v_call
                                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                                let v_value36: Int64 = try load(v_pcmlengths, Int64.self)
                                let v_mul: Int32 = v_link_0 &* 2
                                let v_add11: Int32 = v_mul &+ 1
                                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add11)
                                let v_arrayidx: Int64 = try displaced(v_value36, addOffset(0, scaled(Int64(v_idxprom), 8)))
                                let v_value41: Int64 = try load(v_arrayidx, Int64.self)
                                v_add12 = v_pcm_total_0 &+ v_value41
                                v_inc = v_link_0 &+ 1
                                (v_pcm_total_0, v_time_total_0, v_link_0) = (v_add12, v_add10, v_inc)
                                continue loop3
                            }
                        } else {
                            break loop3
                        }
                    }
                    let v_links13: Int64 = try displaced(v_vf, 64)
                    let v_value44: Int32 = try load(v_links13, Int32.self)
                    let v_cmp14: Bool = v_link_0 == v_value44
                    if v_cmp14 {
                        v_retval_0 = -131
                    } else {
                        let v_conv: Double = Double(v_pcm_total_0)
                        let v_sub: Double = v_seconds - v_time_total_0
                        let v_vi: Int64 = try displaced(v_vf, 104)
                        let v_value51: Int64 = try load(v_vi, Int64.self)
                        let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_link_0)
                        let v_arrayidx18: Int64 = try displaced(v_value51, addOffset(0, scaled(Int64(v_idxprom17), 56)))
                        let v_rate: Int64 = try displaced(v_arrayidx18, 8)
                        let v_value55: Int64 = try load(v_rate, Int64.self)
                        let v_conv19: Double = Double(v_value55)
                        let v_mul20: Double = v_sub * v_conv19
                        let v_add21: Double = v_conv + v_mul20
                        let v_conv22: Int64 = truncateInteger(v_add21, Int64.self)
                        v_call23 = try port_ov_pcm_seek(v_vf, v_conv22)
                        v_retval_0 = v_call23
                    }
                }
            } else {
                v_retval_0 = -138
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_time_seek_lap(_ v_vf: Int64, _ v_pos: Double) throws -> Int32 {
        let v_call: Int32 = try port__ov_d_seek_lap(v_vf, v_pos, -129)
        return v_call
    }

    @_spi(Port) public func port_ov_time_seek_page(_ v_vf: Int64, _ v_seconds: Double) throws -> Int32 {
        var v_add10: Double = 0
        var v_add12: Int64 = 0
        var v_call: Double = 0
        var v_call23: Int32 = 0
        var v_inc: Int32 = 0
        var v_link_0: Int32 = 0
        var v_pcm_total_0: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_time_total_0: Double = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value3: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value3 < 2
        if v_cmp {
            v_retval_0 = -131
        } else {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value10: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value10 != 0
            if v_tobool {
                let v_cmp3: Bool = v_seconds < Double(bitPattern: 0)
                if v_cmp3 {
                    v_retval_0 = -131
                } else {
                    (v_pcm_total_0, v_time_total_0, v_link_0) = (0, Double(bitPattern: 0), 0)
                    loop3: while true {
                        let v_links: Int64 = try displaced(v_vf, 64)
                        let v_value25: Int32 = try load(v_links, Int32.self)
                        let v_cmp6: Bool = v_link_0 < v_value25
                        if v_cmp6 {
                            v_call = try port_ov_time_total(v_vf, v_link_0)
                            let v_add: Double = v_time_total_0 + v_call
                            let v_cmp7: Bool = v_seconds < v_add
                            if v_cmp7 {
                                break loop3
                            } else {
                                v_add10 = v_time_total_0 + v_call
                                let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                                let v_value36: Int64 = try load(v_pcmlengths, Int64.self)
                                let v_mul: Int32 = v_link_0 &* 2
                                let v_add11: Int32 = v_mul &+ 1
                                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add11)
                                let v_arrayidx: Int64 = try displaced(v_value36, addOffset(0, scaled(Int64(v_idxprom), 8)))
                                let v_value41: Int64 = try load(v_arrayidx, Int64.self)
                                v_add12 = v_pcm_total_0 &+ v_value41
                                v_inc = v_link_0 &+ 1
                                (v_pcm_total_0, v_time_total_0, v_link_0) = (v_add12, v_add10, v_inc)
                                continue loop3
                            }
                        } else {
                            break loop3
                        }
                    }
                    let v_links13: Int64 = try displaced(v_vf, 64)
                    let v_value44: Int32 = try load(v_links13, Int32.self)
                    let v_cmp14: Bool = v_link_0 == v_value44
                    if v_cmp14 {
                        v_retval_0 = -131
                    } else {
                        let v_conv: Double = Double(v_pcm_total_0)
                        let v_sub: Double = v_seconds - v_time_total_0
                        let v_vi: Int64 = try displaced(v_vf, 104)
                        let v_value51: Int64 = try load(v_vi, Int64.self)
                        let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_link_0)
                        let v_arrayidx18: Int64 = try displaced(v_value51, addOffset(0, scaled(Int64(v_idxprom17), 56)))
                        let v_rate: Int64 = try displaced(v_arrayidx18, 8)
                        let v_value55: Int64 = try load(v_rate, Int64.self)
                        let v_conv19: Double = Double(v_value55)
                        let v_mul20: Double = v_sub * v_conv19
                        let v_add21: Double = v_conv + v_mul20
                        let v_conv22: Int64 = truncateInteger(v_add21, Int64.self)
                        v_call23 = try port_ov_pcm_seek_page(v_vf, v_conv22)
                        v_retval_0 = v_call23
                    }
                }
            } else {
                v_retval_0 = -138
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_time_seek_page_lap(_ v_vf: Int64, _ v_pos: Double) throws -> Int32 {
        let v_call: Int32 = try port__ov_d_seek_lap(v_vf, v_pos, -130)
        return v_call
    }

    @_spi(Port) public func port_ov_time_tell(_ v_vf: Int64) throws -> Double {
        var v_add16: Double = 0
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
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value2: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value2 < 2
        if v_cmp {
            v_retval_0 = Double(bitPattern: 13862185206162653184)
        } else {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value9: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value9 != 0
            if v_tobool {
                v_call = try port_ov_pcm_total(v_vf, -1)
                v_call2 = try port_ov_time_total(v_vf, -1)
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value19: Int32 = try load(v_links, Int32.self)
                v_sub = v_value19 &- 1
                (v_link_0, v_pcm_total_0, v_time_total_0) = (v_sub, v_call, v_call2)
                loop3: while true {
                    let v_cmp3: Bool = v_link_0 >= 0
                    if v_cmp3 {
                        let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                        let v_value34: Int64 = try load(v_pcmlengths, Int64.self)
                        let v_mul: Int32 = v_link_0 &* 2
                        let v_add: Int32 = v_mul &+ 1
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add)
                        let v_arrayidx: Int64 = try displaced(v_value34, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        let v_value39: Int64 = try load(v_arrayidx, Int64.self)
                        v_sub4 = v_pcm_total_0 &- v_value39
                        let v_call5: Double = try port_ov_time_total(v_vf, v_link_0)
                        v_sub6 = v_time_total_0 - v_call5
                        let v_pcm_offset: Int64 = try displaced(v_vf, 120)
                        let v_value42: Int64 = try load(v_pcm_offset, Int64.self)
                        let v_cmp7: Bool = v_value42 >= v_sub4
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
            let v_pcm_offset11: Int64 = try displaced(v_vf, 120)
            let v_value50: Int64 = try load(v_pcm_offset11, Int64.self)
            let v_sub12: Int64 = v_value50 &- v_pcm_total_2
            let v_conv: Double = Double(v_sub12)
            let v_vi: Int64 = try displaced(v_vf, 104)
            let v_value54: Int64 = try load(v_vi, Int64.self)
            let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_link_1)
            let v_arrayidx14: Int64 = try displaced(v_value54, addOffset(0, scaled(Int64(v_idxprom13), 56)))
            let v_rate: Int64 = try displaced(v_arrayidx14, 8)
            let v_value58: Int64 = try load(v_rate, Int64.self)
            let v_conv15: Double = Double(v_value58)
            let v_div: Double = v_conv / v_conv15
            v_add16 = v_time_total_2 + v_div
            v_retval_0 = v_add16
        }
        return v_retval_0
    }

    @_spi(Port) public func port_ov_time_total(_ v_vf: Int64, _ v_i: Int32) throws -> Double {
        var v_acc_0: Double = 0
        var v_add: Double = 0
        var v_div: Double = 0
        var v_i6_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Double = 0
        let v_ready_state: Int64 = try displaced(v_vf, 128)
        let v_value3: Int32 = try load(v_ready_state, Int32.self)
        let v_cmp: Bool = v_value3 < 2
        if v_cmp {
            v_retval_0 = Double(bitPattern: 13862185206162653184)
        } else {
            let v_seekable: Int64 = try displaced(v_vf, 8)
            let v_value10: Int32 = try load(v_seekable, Int32.self)
            let v_tobool: Bool = v_value10 != 0
            if v_tobool {
                let v_links: Int64 = try displaced(v_vf, 64)
                let v_value15: Int32 = try load(v_links, Int32.self)
                let v_cmp1: Bool = v_i >= v_value15
                if v_cmp1 {
                    v_retval_0 = Double(bitPattern: 13862185206162653184)
                } else {
                    let v_cmp4: Bool = v_i < 0
                    if v_cmp4 {
                        (v_acc_0, v_i6_0) = (Double(bitPattern: 0), 0)
                        loop4: while true {
                            let v_links7: Int64 = try displaced(v_vf, 64)
                            let v_value29: Int32 = try load(v_links7, Int32.self)
                            let v_cmp8: Bool = v_i6_0 < v_value29
                            if v_cmp8 {
                                let v_call: Double = try port_ov_time_total(v_vf, v_i6_0)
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
                        let v_pcmlengths: Int64 = try displaced(v_vf, 96)
                        let v_value36: Int64 = try load(v_pcmlengths, Int64.self)
                        let v_mul: Int32 = v_i &* 2
                        let v_add9: Int32 = v_mul &+ 1
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_add9)
                        let v_arrayidx: Int64 = try displaced(v_value36, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        let v_value41: Int64 = try load(v_arrayidx, Int64.self)
                        let v_conv: Double = Double(v_value41)
                        let v_vi: Int64 = try displaced(v_vf, 104)
                        let v_value44: Int64 = try load(v_vi, Int64.self)
                        let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_i)
                        let v_arrayidx11: Int64 = try displaced(v_value44, addOffset(0, scaled(Int64(v_idxprom10), 56)))
                        let v_rate: Int64 = try displaced(v_arrayidx11, 8)
                        let v_value48: Int64 = try load(v_rate, Int64.self)
                        let v_conv12: Double = Double(v_value48)
                        v_div = v_conv / v_conv12
                        v_retval_0 = v_div
                    }
                }
            } else {
                v_retval_0 = Double(bitPattern: 13862185206162653184)
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_fpu_restore(_ v_fpu: Int16) throws -> Void {
        return
    }

    @_spi(Port) public func port_vorbis_fpu_setround(_ v_fpu: Int64) throws -> Void {
        return
    }

    @_spi(Port) public func port_vorbis_ftoi(_ v_f: Double) throws -> Int32 {
        referenceRound(v_f)
    }
}
