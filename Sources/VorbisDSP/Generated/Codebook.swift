// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/codebook.c
extension Kernel {
    func port_bitreverse(_ v_x: Int32) throws -> Int32 {
        let v_shr: Int32 = Int32(bitPattern: UInt32(bitPattern: v_x) >> 16)
        let v_and: Int32 = v_shr & 65535
        let v_shl: Int32 = v_x << 16
        let v_and1: Int32 = v_shl & -65536
        let v_or: Int32 = v_and | v_and1
        let v_shr2: Int32 = Int32(bitPattern: UInt32(bitPattern: v_or) >> 8)
        let v_and3: Int32 = v_shr2 & 16711935
        let v_shl4: Int32 = v_or << 8
        let v_and5: Int32 = v_shl4 & -16711936
        let v_or6: Int32 = v_and3 | v_and5
        let v_shr7: Int32 = Int32(bitPattern: UInt32(bitPattern: v_or6) >> 4)
        let v_and8: Int32 = v_shr7 & 252645135
        let v_shl9: Int32 = v_or6 << 4
        let v_and10: Int32 = v_shl9 & -252645136
        let v_or11: Int32 = v_and8 | v_and10
        let v_shr12: Int32 = Int32(bitPattern: UInt32(bitPattern: v_or11) >> 2)
        let v_and13: Int32 = v_shr12 & 858993459
        let v_shl14: Int32 = v_or11 << 2
        let v_and15: Int32 = v_shl14 & -858993460
        let v_or16: Int32 = v_and13 | v_and15
        let v_shr17: Int32 = Int32(bitPattern: UInt32(bitPattern: v_or16) >> 1)
        let v_and18: Int32 = v_shr17 & 1431655765
        let v_shl19: Int32 = v_or16 << 1
        let v_and20: Int32 = v_shl19 & -1431655766
        let v_or21: Int32 = v_and18 | v_and20
        return v_or21
    }

    func port_bitreverse_73(_ v_x: Int32) throws -> Int32 {
        let v_shr: Int32 = Int32(bitPattern: UInt32(bitPattern: v_x) >> 16)
        let v_conv: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shr))
        let v_and: Int64 = v_conv & 65535
        let v_shl: Int32 = v_x << 16
        let v_conv1: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shl))
        let v_and2: Int64 = v_conv1 & 4294901760
        let v_or: Int64 = v_and | v_and2
        let v_conv3: Int32 = Int32(truncatingIfNeeded: v_or)
        let v_shr4: Int32 = Int32(bitPattern: UInt32(bitPattern: v_conv3) >> 8)
        let v_conv5: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shr4))
        let v_and6: Int64 = v_conv5 & 16711935
        let v_shl7: Int32 = v_conv3 << 8
        let v_conv8: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shl7))
        let v_and9: Int64 = v_conv8 & 4278255360
        let v_or10: Int64 = v_and6 | v_and9
        let v_conv11: Int32 = Int32(truncatingIfNeeded: v_or10)
        let v_shr12: Int32 = Int32(bitPattern: UInt32(bitPattern: v_conv11) >> 4)
        let v_conv13: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shr12))
        let v_and14: Int64 = v_conv13 & 252645135
        let v_shl15: Int32 = v_conv11 << 4
        let v_conv16: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shl15))
        let v_and17: Int64 = v_conv16 & 4042322160
        let v_or18: Int64 = v_and14 | v_and17
        let v_conv19: Int32 = Int32(truncatingIfNeeded: v_or18)
        let v_shr20: Int32 = Int32(bitPattern: UInt32(bitPattern: v_conv19) >> 2)
        let v_conv21: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shr20))
        let v_and22: Int64 = v_conv21 & 858993459
        let v_shl23: Int32 = v_conv19 << 2
        let v_conv24: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shl23))
        let v_and25: Int64 = v_conv24 & 3435973836
        let v_or26: Int64 = v_and22 | v_and25
        let v_conv27: Int32 = Int32(truncatingIfNeeded: v_or26)
        let v_shr28: Int32 = Int32(bitPattern: UInt32(bitPattern: v_conv27) >> 1)
        let v_conv29: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shr28))
        let v_and30: Int64 = v_conv29 & 1431655765
        let v_shl31: Int32 = v_conv27 << 1
        let v_conv32: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_shl31))
        let v_and33: Int64 = v_conv32 & 2863311530
        let v_or34: Int64 = v_and30 | v_and33
        let v_conv35: Int32 = Int32(truncatingIfNeeded: v_or34)
        return v_conv35
    }

    func port_decode_packed_entry_number(_ v_book: Int64, _ v_b: Int64) throws -> Int64 {
        var v_add37: Int64 = 0
        var v_and3: Int64 = 0
        var v_call: Int64 = 0
        var v_call12: Int64 = 0
        var v_call17: Int64 = 0
        var v_call23: Int32 = 0
        var v_conv: Int64 = 0
        var v_dec: Int32 = 0
        var v_hi_0: Int64 = 0
        var v_hi_1: Int64 = 0
        var v_lo_0: Int64 = 0
        var v_lo_1: Int64 = 0
        var v_lok_0: Int64 = 0
        var v_read_0: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_sub: Int64 = 0
        var v_sub40: Int64 = 0
        var v_sub8: Int64 = 0
        var v_value3: Int32 = 0
        var v_value43: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_dec_maxlength: Int64 = try displaced(v_book, 76)
                v_value3 = try load(v_dec_maxlength, Int32.self)
                let v_dec_firsttablen: Int64 = try displaced(v_book, 72)
                let v_value5: Int32 = try load(v_dec_firsttablen, Int32.self)
                v_call = try port_oggpack_look(v_b, v_value5)
                let v_cmp: Bool = v_call >= 0
                if v_cmp {
                    block = 1
                    continue
                }
                block = 4
                continue
            case 1: // if.then
                let v_dec_firsttable: Int64 = try displaced(v_book, 64)
                let v_value14: Int64 = try load(v_dec_firsttable, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value14, addOffset(0, scaled(Int64(v_call), 4)))
                let v_value16: Int32 = try load(v_arrayidx, Int32.self)
                v_conv = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value16))
                let v_and: Int64 = v_conv & 2147483648
                let v_tobool: Bool = v_and != 0
                if v_tobool {
                    block = 2
                    continue
                }
                block = 3
                continue
            case 2: // if.then2
                let v_shr: Int64 = v_conv >> 15
                v_and3 = v_shr & 32767
                let v_used_entries: Int64 = try displaced(v_book, 16)
                let v_value26: Int64 = try load(v_used_entries, Int64.self)
                let v_and4: Int64 = v_conv & 32767
                v_sub = v_value26 &- v_and4
                (v_hi_0, v_lo_0) = (v_sub, v_and3)
                block = 5
                continue
            case 3: // if.else
                let v_dec_codelengths: Int64 = try displaced(v_book, 56)
                let v_value32: Int64 = try load(v_dec_codelengths, Int64.self)
                let v_sub5: Int64 = v_conv &- 1
                let v_arrayidx6: Int64 = try displaced(v_value32, addOffset(0, scaled(Int64(v_sub5), 1)))
                let v_value35: Int8 = try load(v_arrayidx6, Int8.self)
                let v_conv7: Int32 = Int32(truncatingIfNeeded: v_value35)
                try port_oggpack_adv(v_b, v_conv7)
                v_sub8 = v_conv &- 1
                v_retval_0 = v_sub8
                block = 15
                continue
            case 4: // if.else9
                let v_used_entries10: Int64 = try displaced(v_book, 16)
                v_value43 = try load(v_used_entries10, Int64.self)
                (v_hi_0, v_lo_0) = (v_value43, 0)
                block = 5
                continue
            case 5: // if.end11
                v_call12 = try port_oggpack_look(v_b, v_value3)
                (v_lok_0, v_read_0) = (v_call12, v_value3)
                block = 6
                continue
            case 6: // while.cond
                let v_cmp13: Bool = v_lok_0 < 0
                let v_cmp15: Bool = v_read_0 > 1
                let v_spec_select: Bool = v_cmp13 ? v_cmp15 : false
                if v_spec_select {
                    block = 7
                    continue
                }
                block = 8
                continue
            case 7: // while.body
                v_dec = v_read_0 &+ -1
                v_call17 = try port_oggpack_look(v_b, v_dec)
                (v_lok_0, v_read_0) = (v_call17, v_dec)
                block = 6
                continue
            case 8: // while.end
                let v_cmp18: Bool = v_lok_0 < 0
                if v_cmp18 {
                    v_retval_0 = -1
                    block = 15
                    continue
                }
                block = 9
                continue
            case 9: // if.end21
                let v_conv22: Int32 = Int32(truncatingIfNeeded: v_lok_0)
                v_call23 = try port_bitreverse(v_conv22)
                (v_hi_1, v_lo_1) = (v_hi_0, v_lo_0)
                block = 10
                continue
            case 10: // while.cond24
                let v_sub25: Int64 = v_hi_1 &- v_lo_1
                let v_cmp26: Bool = v_sub25 > 1
                if v_cmp26 {
                    block = 11
                    continue
                }
                block = 12
                continue
            case 11: // while.body28
                let v_sub29: Int64 = v_hi_1 &- v_lo_1
                let v_shr30: Int64 = v_sub29 >> 1
                let v_codelist: Int64 = try displaced(v_book, 40)
                let v_value81: Int64 = try load(v_codelist, Int64.self)
                let v_add: Int64 = v_lo_1 &+ v_shr30
                let v_arrayidx31: Int64 = try displaced(v_value81, addOffset(0, scaled(Int64(v_add), 4)))
                let v_value84: Int32 = try load(v_arrayidx31, Int32.self)
                let v_cmp32: Bool = UInt32(bitPattern: v_value84) > UInt32(bitPattern: v_call23)
                let v_conv33: Int32 = v_cmp32 ? 1 : 0
                let v_conv34: Int64 = Int64(truncatingIfNeeded: v_conv33)
                let v_sub35: Int64 = v_conv34 &- 1
                let v_and36: Int64 = v_shr30 & v_sub35
                v_add37 = v_lo_1 &+ v_and36
                let v_sub38: Int64 = 0 &- v_conv34
                let v_and39: Int64 = v_shr30 & v_sub38
                v_sub40 = v_hi_1 &- v_and39
                (v_hi_1, v_lo_1) = (v_sub40, v_add37)
                block = 10
                continue
            case 12: // while.end41
                let v_dec_codelengths42: Int64 = try displaced(v_book, 56)
                let v_value94: Int64 = try load(v_dec_codelengths42, Int64.self)
                let v_arrayidx43: Int64 = try displaced(v_value94, addOffset(0, scaled(Int64(v_lo_1), 1)))
                let v_value96: Int8 = try load(v_arrayidx43, Int8.self)
                let v_conv44: Int32 = Int32(truncatingIfNeeded: v_value96)
                let v_cmp45: Bool = v_conv44 <= v_read_0
                if v_cmp45 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // if.then47
                let v_dec_codelengths48: Int64 = try displaced(v_book, 56)
                let v_value103: Int64 = try load(v_dec_codelengths48, Int64.self)
                let v_arrayidx49: Int64 = try displaced(v_value103, addOffset(0, scaled(Int64(v_lo_1), 1)))
                let v_value105: Int8 = try load(v_arrayidx49, Int8.self)
                let v_conv50: Int32 = Int32(truncatingIfNeeded: v_value105)
                try port_oggpack_adv(v_b, v_conv50)
                v_retval_0 = v_lo_1
                block = 15
                continue
            case 14: // if.end51
                try port_oggpack_adv(v_b, v_read_0)
                v_retval_0 = -1
                block = 15
                continue
            case 15: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_book_decode(_ v_book: Int64, _ v_b: Int64) throws -> Int64 {
        var v_call: Int64 = 0
        var v_conv: Int64 = 0
        var v_retval_0: Int64 = 0
        let v_used_entries: Int64 = try displaced(v_book, 16)
        let v_value3: Int64 = try load(v_used_entries, Int64.self)
        let v_cmp: Bool = v_value3 > 0
        if v_cmp {
            v_call = try port_decode_packed_entry_number(v_book, v_b)
            let v_cmp1: Bool = v_call >= 0
            if v_cmp1 {
                let v_dec_index: Int64 = try displaced(v_book, 48)
                let v_value15: Int64 = try load(v_dec_index, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value15, addOffset(0, scaled(Int64(v_call), 4)))
                let v_value17: Int32 = try load(v_arrayidx, Int32.self)
                v_conv = Int64(truncatingIfNeeded: v_value17)
                v_retval_0 = v_conv
            } else {
                v_retval_0 = -1
            }
        } else {
            v_retval_0 = -1
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_book_decodev_add(_ v_book: Int64, _ v_a: Int64, _ v_b: Int64, _ v_n: Int32) throws -> Int64 {
        var v_add_ptr: Int64 = 0
        var v_conv: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc15: Int32 = 0
        var v_j_0: Int32 = 0
        var v_retval_0: Int64 = 0
        let v_used_entries: Int64 = try displaced(v_book, 16)
        let v_value5: Int64 = try load(v_used_entries, Int64.self)
        let v_cmp: Bool = v_value5 > 0
        if v_cmp {
            v_i_0 = 0
            loop1: while true {
                let v_cmp2: Bool = v_i_0 < v_n
                if v_cmp2 {
                    let v_call: Int64 = try port_decode_packed_entry_number(v_book, v_b)
                    v_conv = Int32(truncatingIfNeeded: v_call)
                    let v_cmp3: Bool = v_conv == -1
                    if v_cmp3 {
                        v_retval_0 = -1
                        break loop1
                    } else {
                        let v_valuelist: Int64 = try displaced(v_book, 32)
                        let v_value24: Int64 = try load(v_valuelist, Int64.self)
                        let v_conv6: Int64 = Int64(truncatingIfNeeded: v_conv)
                        let v_dim: Int64 = try displaced(v_book, 0)
                        let v_value27: Int64 = try load(v_dim, Int64.self)
                        let v_mul: Int64 = v_conv6 &* v_value27
                        v_add_ptr = try displaced(v_value24, addOffset(0, scaled(Int64(v_mul), 4)))
                        (v_j_0, v_i_1) = (0, v_i_0)
                        loop4: while true {
                            let v_cmp8: Bool = v_i_1 < v_n
                            if v_cmp8 {
                                let v_conv10: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                let v_dim11: Int64 = try displaced(v_book, 0)
                                let v_value41: Int64 = try load(v_dim11, Int64.self)
                                let v_cmp12: Bool = v_conv10 < v_value41
                                if v_cmp12 {
                                    v_inc = v_j_0 &+ 1
                                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                    let v_arrayidx: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom), 4)))
                                    let v_value46: Float = try load(v_arrayidx, Float.self)
                                    v_inc15 = v_i_1 &+ 1
                                    let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                    let v_arrayidx17: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                                    let v_value49: Float = try load(v_arrayidx17, Float.self)
                                    let v_add: Float = v_value49 + v_value46
                                    try store(v_arrayidx17, Float(v_add))
                                    (v_j_0, v_i_1) = (v_inc, v_inc15)
                                    continue loop4
                                } else {
                                    break loop4
                                }
                            } else {
                                break loop4
                            }
                        }
                        v_i_0 = v_i_1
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

    @_spi(Port) public func port_vorbis_book_decodev_set(_ v_book: Int64, _ v_a: Int64, _ v_b: Int64, _ v_n: Int32) throws -> Int64 {
        var v_add_ptr: Int64 = 0
        var v_conv: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_i19_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc15: Int32 = 0
        var v_inc24: Int32 = 0
        var v_j_0: Int32 = 0
        var v_retval_0: Int64 = 0
        let v_used_entries: Int64 = try displaced(v_book, 16)
        let v_value5: Int64 = try load(v_used_entries, Int64.self)
        let v_cmp: Bool = v_value5 > 0
        if v_cmp {
            v_i_0 = 0
            loop1: while true {
                let v_cmp2: Bool = v_i_0 < v_n
                if v_cmp2 {
                    let v_call: Int64 = try port_decode_packed_entry_number(v_book, v_b)
                    v_conv = Int32(truncatingIfNeeded: v_call)
                    let v_cmp3: Bool = v_conv == -1
                    if v_cmp3 {
                        v_retval_0 = -1
                        break loop1
                    } else {
                        let v_valuelist: Int64 = try displaced(v_book, 32)
                        let v_value25: Int64 = try load(v_valuelist, Int64.self)
                        let v_conv6: Int64 = Int64(truncatingIfNeeded: v_conv)
                        let v_dim: Int64 = try displaced(v_book, 0)
                        let v_value28: Int64 = try load(v_dim, Int64.self)
                        let v_mul: Int64 = v_conv6 &* v_value28
                        v_add_ptr = try displaced(v_value25, addOffset(0, scaled(Int64(v_mul), 4)))
                        (v_j_0, v_i_1) = (0, v_i_0)
                        loop4: while true {
                            let v_cmp8: Bool = v_i_1 < v_n
                            if v_cmp8 {
                                let v_conv10: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                let v_dim11: Int64 = try displaced(v_book, 0)
                                let v_value42: Int64 = try load(v_dim11, Int64.self)
                                let v_cmp12: Bool = v_conv10 < v_value42
                                if v_cmp12 {
                                    v_inc = v_j_0 &+ 1
                                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_j_0)
                                    let v_arrayidx: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_idxprom), 4)))
                                    let v_value47: Float = try load(v_arrayidx, Float.self)
                                    v_inc15 = v_i_1 &+ 1
                                    let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_i_1)
                                    let v_arrayidx17: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom16), 4)))
                                    try store(v_arrayidx17, Float(v_value47))
                                    (v_j_0, v_i_1) = (v_inc, v_inc15)
                                    continue loop4
                                } else {
                                    break loop4
                                }
                            } else {
                                break loop4
                            }
                        }
                        v_i_0 = v_i_1
                        continue loop1
                    }
                } else {
                    v_retval_0 = 0
                    break loop1
                }
            }
        } else {
            v_i19_0 = 0
            loop8: while true {
                let v_cmp21: Bool = v_i19_0 < v_n
                if v_cmp21 {
                    v_inc24 = v_i19_0 &+ 1
                    let v_idxprom25: Int64 = Int64(truncatingIfNeeded: v_i19_0)
                    let v_arrayidx26: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom25), 4)))
                    try store(v_arrayidx26, Float(Float(bitPattern: 0)))
                    v_i19_0 = v_inc24
                    continue loop8
                } else {
                    v_retval_0 = 0
                    break loop8
                }
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_book_decodevs_add(_ v_book: Int64, _ v_a: Int64, _ v_b: Int64, _ v_n: Int32) throws -> Int64 {
        var v_add44: Int32 = 0
        var v_conv1: Int32 = 0
        var v_i_0: Int32 = 0
        var v_i_1: Int32 = 0
        var v_inc: Int32 = 0
        var v_inc40: Int32 = 0
        var v_inc43: Int32 = 0
        var v_j_0: Int32 = 0
        var v_o_0: Int32 = 0
        var v_retval_0: Int64 = 0
        var v_value18: Int64 = 0
        var v_value21: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_used_entries: Int64 = try displaced(v_book, 16)
                let v_value5: Int64 = try load(v_used_entries, Int64.self)
                let v_cmp: Bool = v_value5 > 0
                if v_cmp {
                    block = 1
                    continue
                }
                v_retval_0 = 0
                block = 9
                continue
            case 1: // if.then
                let v_conv: Int64 = Int64(truncatingIfNeeded: v_n)
                let v_dim: Int64 = try displaced(v_book, 0)
                let v_value13: Int64 = try load(v_dim, Int64.self)
                let v_div: Int64 = try signedDivision(v_conv, v_value13, remainder: false)
                v_conv1 = Int32(truncatingIfNeeded: v_div)
                let v_conv3: Int64 = Int64(truncatingIfNeeded: v_conv1)
                let v_mul: Int64 = 8 &* v_conv3
                v_value18 = try allocate(scaled(Int64(v_mul), 1))
                stack.append(v_value18)
                let v_conv4: Int64 = Int64(truncatingIfNeeded: v_conv1)
                let v_mul5: Int64 = 8 &* v_conv4
                v_value21 = try allocate(scaled(Int64(v_mul5), 1))
                stack.append(v_value21)
                v_i_0 = 0
                block = 2
                continue
            case 2: // for.cond
                let v_cmp6: Bool = v_i_0 < v_conv1
                if v_cmp6 {
                    block = 3
                    continue
                }
                (v_i_1, v_o_0) = (0, 0)
                block = 5
                continue
            case 3: // for.body
                let v_call: Int64 = try port_decode_packed_entry_number(v_book, v_b)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx: Int64 = try displaced(v_value18, addOffset(0, scaled(Int64(v_idxprom), 8)))
                try store(v_arrayidx, Int64(v_call))
                let v_idxprom8: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx9: Int64 = try displaced(v_value18, addOffset(0, scaled(Int64(v_idxprom8), 8)))
                let v_value38: Int64 = try load(v_arrayidx9, Int64.self)
                let v_cmp10: Bool = v_value38 == -1
                if v_cmp10 {
                    v_retval_0 = -1
                    block = 9
                    continue
                }
                block = 4
                continue
            case 4: // if.end
                let v_valuelist: Int64 = try displaced(v_book, 32)
                let v_value42: Int64 = try load(v_valuelist, Int64.self)
                let v_idxprom13: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx14: Int64 = try displaced(v_value18, addOffset(0, scaled(Int64(v_idxprom13), 8)))
                let v_value45: Int64 = try load(v_arrayidx14, Int64.self)
                let v_dim15: Int64 = try displaced(v_book, 0)
                let v_value47: Int64 = try load(v_dim15, Int64.self)
                let v_mul16: Int64 = v_value45 &* v_value47
                let v_add_ptr: Int64 = try displaced(v_value42, addOffset(0, scaled(Int64(v_mul16), 4)))
                let v_idxprom17: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx18: Int64 = try displaced(v_value21, addOffset(0, scaled(Int64(v_idxprom17), 8)))
                try store(v_arrayidx18, Int64(v_add_ptr))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 2
                continue
            case 5: // for.cond19
                let v_conv20: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_dim21: Int64 = try displaced(v_book, 0)
                let v_value61: Int64 = try load(v_dim21, Int64.self)
                let v_cmp22: Bool = v_conv20 < v_value61
                if v_cmp22 {
                    v_j_0 = 0
                    block = 6
                    continue
                }
                v_retval_0 = 0
                block = 9
                continue
            case 6: // for.cond25
                let v_add: Int32 = v_o_0 &+ v_j_0
                let v_cmp26: Bool = v_add < v_n
                let v_cmp28: Bool = v_j_0 < v_conv1
                let v_spec_select: Bool = v_cmp26 ? v_cmp28 : false
                if v_spec_select {
                    block = 7
                    continue
                }
                block = 8
                continue
            case 7: // for.body30
                let v_idxprom31: Int64 = Int64(truncatingIfNeeded: v_j_0)
                let v_arrayidx32: Int64 = try displaced(v_value21, addOffset(0, scaled(Int64(v_idxprom31), 8)))
                let v_value75: Int64 = try load(v_arrayidx32, Int64.self)
                let v_idxprom33: Int64 = Int64(truncatingIfNeeded: v_i_1)
                let v_arrayidx34: Int64 = try displaced(v_value75, addOffset(0, scaled(Int64(v_idxprom33), 4)))
                let v_value78: Float = try load(v_arrayidx34, Float.self)
                let v_add35: Int32 = v_o_0 &+ v_j_0
                let v_idxprom36: Int64 = Int64(truncatingIfNeeded: v_add35)
                let v_arrayidx37: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom36), 4)))
                let v_value82: Float = try load(v_arrayidx37, Float.self)
                let v_add38: Float = v_value82 + v_value78
                try store(v_arrayidx37, Float(v_add38))
                v_inc40 = v_j_0 &+ 1
                v_j_0 = v_inc40
                block = 6
                continue
            case 8: // for.inc42
                v_inc43 = v_i_1 &+ 1
                v_add44 = v_o_0 &+ v_conv1
                (v_i_1, v_o_0) = (v_inc43, v_add44)
                block = 5
                continue
            case 9: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_book_decodevv_add(_ v_book: Int64, _ v_a: Int64, _ v_offset: Int64, _ v_ch: Int32, _ v_b: Int64, _ v_n: Int32) throws -> Int64 {
        var v_add_ptr: Int64 = 0
        var v_call: Int64 = 0
        var v_chptr_0: Int32 = 0
        var v_chptr_1: Int32 = 0
        var v_conv3: Int32 = 0
        var v_div5: Int64 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_inc28: Int64 = 0
        var v_j_0: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_spec_select: Int32 = 0
        var v_spec_select16: Int64 = 0
        let v_used_entries: Int64 = try displaced(v_book, 16)
        let v_value7: Int64 = try load(v_used_entries, Int64.self)
        let v_cmp: Bool = v_value7 > 0
        if v_cmp {
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_n)
            let v_add: Int64 = v_offset &+ v_conv
            let v_conv2: Int64 = Int64(truncatingIfNeeded: v_ch)
            let v_div: Int64 = try signedDivision(v_add, v_conv2, remainder: false)
            v_conv3 = Int32(truncatingIfNeeded: v_div)
            let v_conv4: Int64 = Int64(truncatingIfNeeded: v_ch)
            v_div5 = try signedDivision(v_offset, v_conv4, remainder: false)
            (v_chptr_0, v_i_0) = (0, v_div5)
            loop2: while true {
                let v_conv6: Int64 = Int64(truncatingIfNeeded: v_conv3)
                let v_cmp7: Bool = v_i_0 < v_conv6
                if v_cmp7 {
                    v_call = try port_decode_packed_entry_number(v_book, v_b)
                    let v_cmp9: Bool = v_call == -1
                    if v_cmp9 {
                        v_retval_0 = -1
                        break loop2
                    } else {
                        let v_valuelist: Int64 = try displaced(v_book, 32)
                        let v_value37: Int64 = try load(v_valuelist, Int64.self)
                        let v_dim: Int64 = try displaced(v_book, 0)
                        let v_value39: Int64 = try load(v_dim, Int64.self)
                        let v_mul: Int64 = v_call &* v_value39
                        v_add_ptr = try displaced(v_value37, addOffset(0, scaled(Int64(v_mul), 4)))
                        (v_j_0, v_chptr_1, v_i_1) = (0, v_chptr_0, v_i_0)
                        loop5: while true {
                            let v_conv13: Int64 = Int64(truncatingIfNeeded: v_conv3)
                            let v_cmp14: Bool = v_i_1 < v_conv13
                            if v_cmp14 {
                                let v_dim16: Int64 = try displaced(v_book, 0)
                                let v_value54: Int64 = try load(v_dim16, Int64.self)
                                let v_cmp17: Bool = v_j_0 < v_value54
                                if v_cmp17 {
                                    let v_arrayidx: Int64 = try displaced(v_add_ptr, addOffset(0, scaled(Int64(v_j_0), 4)))
                                    let v_value58: Float = try load(v_arrayidx, Float.self)
                                    let v_inc: Int32 = v_chptr_1 &+ 1
                                    let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_chptr_1)
                                    let v_arrayidx20: Int64 = try displaced(v_a, addOffset(0, scaled(Int64(v_idxprom), 8)))
                                    let v_value62: Int64 = try load(v_arrayidx20, Int64.self)
                                    let v_arrayidx21: Int64 = try displaced(v_value62, addOffset(0, scaled(Int64(v_i_1), 4)))
                                    let v_value64: Float = try load(v_arrayidx21, Float.self)
                                    let v_add22: Float = v_value64 + v_value58
                                    try store(v_arrayidx21, Float(v_add22))
                                    let v_cmp23: Bool = v_inc == v_ch
                                    let v_inc26: Int64 = v_i_1 &+ 1
                                    v_spec_select = v_cmp23 ? 0 : v_inc
                                    v_spec_select16 = v_cmp23 ? v_inc26 : v_i_1
                                    v_inc28 = v_j_0 &+ 1
                                    (v_j_0, v_chptr_1, v_i_1) = (v_inc28, v_spec_select, v_spec_select16)
                                    continue loop5
                                } else {
                                    break loop5
                                }
                            } else {
                                break loop5
                            }
                        }
                        (v_chptr_0, v_i_0) = (v_chptr_1, v_i_1)
                        continue loop2
                    }
                } else {
                    v_retval_0 = 0
                    break loop2
                }
            }
        } else {
            v_retval_0 = 0
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_book_encode(_ v_book: Int64, _ v_a: Int32, _ v_b: Int64) throws -> Int32 {
        var v_conv12: Int32 = 0
        var v_retval_0: Int32 = 0
        let v_cmp: Bool = v_a < 0
        if v_cmp {
            v_retval_0 = 0
        } else {
            let v_conv: Int64 = Int64(truncatingIfNeeded: v_a)
            let v_c: Int64 = try displaced(v_book, 24)
            let v_value10: Int64 = try load(v_c, Int64.self)
            let v_entries: Int64 = try displaced(v_value10, 8)
            let v_value12: Int64 = try load(v_entries, Int64.self)
            let v_cmp1: Bool = v_conv >= v_value12
            if v_cmp1 {
                v_retval_0 = 0
            } else {
                let v_codelist: Int64 = try displaced(v_book, 40)
                let v_value17: Int64 = try load(v_codelist, Int64.self)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_a)
                let v_arrayidx: Int64 = try displaced(v_value17, addOffset(0, scaled(Int64(v_idxprom), 4)))
                let v_value20: Int32 = try load(v_arrayidx, Int32.self)
                let v_conv3: Int64 = Int64(truncatingIfNeeded: UInt32(bitPattern: v_value20))
                let v_c4: Int64 = try displaced(v_book, 24)
                let v_value23: Int64 = try load(v_c4, Int64.self)
                let v_lengthlist: Int64 = try displaced(v_value23, 16)
                let v_value25: Int64 = try load(v_lengthlist, Int64.self)
                let v_idxprom5: Int64 = Int64(truncatingIfNeeded: v_a)
                let v_arrayidx6: Int64 = try displaced(v_value25, addOffset(0, scaled(Int64(v_idxprom5), 1)))
                let v_value28: Int8 = try load(v_arrayidx6, Int8.self)
                let v_conv7: Int32 = Int32(truncatingIfNeeded: v_value28)
                try port_oggpack_write(v_b, v_conv3, v_conv7)
                let v_c8: Int64 = try displaced(v_book, 24)
                let v_value33: Int64 = try load(v_c8, Int64.self)
                let v_lengthlist9: Int64 = try displaced(v_value33, 16)
                let v_value35: Int64 = try load(v_lengthlist9, Int64.self)
                let v_idxprom10: Int64 = Int64(truncatingIfNeeded: v_a)
                let v_arrayidx11: Int64 = try displaced(v_value35, addOffset(0, scaled(Int64(v_idxprom10), 1)))
                let v_value38: Int8 = try load(v_arrayidx11, Int8.self)
                v_conv12 = Int32(truncatingIfNeeded: v_value38)
                v_retval_0 = v_conv12
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_staticbook_pack(_ v_c: Int64, _ v_opb: Int64) throws -> Int32 {
        var v_conv129: Int32 = 0
        var v_conv133: Int32 = 0
        var v_conv39: Int64 = 0
        var v_count_0: Int64 = 0
        var v_count_1: Int64 = 0
        var v_count_2: Int64 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_i_3: Int64 = 0
        var v_i_4: Int64 = 0
        var v_i_5: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc113: Int64 = 0
        var v_inc143: Int64 = 0
        var v_inc50: Int64 = 0
        var v_inc54: Int64 = 0
        var v_inc74: Int64 = 0
        var v_inc91: Int64 = 0
        var v_j_0: Int64 = 0
        var v_quantvals_0: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value78: Int8 = 0
        var v_value83: Int8 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                try port_oggpack_write(v_opb, 5653314, 24)
                let v_dim: Int64 = try displaced(v_c, 0)
                let v_value5: Int64 = try load(v_dim, Int64.self)
                try port_oggpack_write(v_opb, v_value5, 16)
                let v_entries: Int64 = try displaced(v_c, 8)
                let v_value8: Int64 = try load(v_entries, Int64.self)
                try port_oggpack_write(v_opb, v_value8, 24)
                v_i_0 = 1
                block = 1
                continue
            case 1: // for.cond
                let v_entries1: Int64 = try displaced(v_c, 8)
                let v_value17: Int64 = try load(v_entries1, Int64.self)
                let v_cmp: Bool = v_i_0 < v_value17
                if v_cmp {
                    block = 2
                    continue
                }
                block = 5
                continue
            case 2: // for.body
                let v_lengthlist: Int64 = try displaced(v_c, 16)
                let v_value23: Int64 = try load(v_lengthlist, Int64.self)
                let v_sub: Int64 = v_i_0 &- 1
                let v_arrayidx: Int64 = try displaced(v_value23, addOffset(0, scaled(Int64(v_sub), 1)))
                let v_value26: Int8 = try load(v_arrayidx, Int8.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value26)
                let v_cmp2: Bool = v_conv == 0
                if v_cmp2 {
                    block = 5
                    continue
                }
                block = 3
                continue
            case 3: // lor.lhs.false
                let v_lengthlist4: Int64 = try displaced(v_c, 16)
                let v_value32: Int64 = try load(v_lengthlist4, Int64.self)
                let v_arrayidx5: Int64 = try displaced(v_value32, addOffset(0, scaled(Int64(v_i_0), 1)))
                let v_value34: Int8 = try load(v_arrayidx5, Int8.self)
                let v_conv6: Int32 = Int32(truncatingIfNeeded: v_value34)
                let v_lengthlist7: Int64 = try displaced(v_c, 16)
                let v_value37: Int64 = try load(v_lengthlist7, Int64.self)
                let v_sub8: Int64 = v_i_0 &- 1
                let v_arrayidx9: Int64 = try displaced(v_value37, addOffset(0, scaled(Int64(v_sub8), 1)))
                let v_value40: Int8 = try load(v_arrayidx9, Int8.self)
                let v_conv10: Int32 = Int32(truncatingIfNeeded: v_value40)
                let v_cmp11: Bool = v_conv6 < v_conv10
                if v_cmp11 {
                    block = 5
                    continue
                }
                block = 4
                continue
            case 4: // for.inc
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 1
                continue
            case 5: // for.end
                let v_entries13: Int64 = try displaced(v_c, 8)
                let v_value46: Int64 = try load(v_entries13, Int64.self)
                let v_cmp14: Bool = v_i_0 == v_value46
                let v_spec_select: Int32 = v_cmp14 ? 1 : 0
                let v_tobool: Bool = v_spec_select != 0
                if v_tobool {
                    block = 6
                    continue
                }
                block = 14
                continue
            case 6: // if.then18
                try port_oggpack_write(v_opb, 1, 1)
                let v_lengthlist19: Int64 = try displaced(v_c, 16)
                let v_value55: Int64 = try load(v_lengthlist19, Int64.self)
                let v_arrayidx20: Int64 = try displaced(v_value55, 0)
                let v_value57: Int8 = try load(v_arrayidx20, Int8.self)
                let v_conv21: Int32 = Int32(truncatingIfNeeded: v_value57)
                let v_sub22: Int32 = v_conv21 &- 1
                let v_conv23: Int64 = Int64(truncatingIfNeeded: v_sub22)
                try port_oggpack_write(v_opb, v_conv23, 5)
                (v_count_0, v_i_1) = (0, 1)
                block = 7
                continue
            case 7: // for.cond24
                let v_entries25: Int64 = try displaced(v_c, 8)
                let v_value70: Int64 = try load(v_entries25, Int64.self)
                let v_cmp26: Bool = v_i_1 < v_value70
                if v_cmp26 {
                    block = 8
                    continue
                }
                block = 13
                continue
            case 8: // for.body28
                let v_lengthlist29: Int64 = try displaced(v_c, 16)
                let v_value76: Int64 = try load(v_lengthlist29, Int64.self)
                let v_arrayidx30: Int64 = try displaced(v_value76, addOffset(0, scaled(Int64(v_i_1), 1)))
                v_value78 = try load(v_arrayidx30, Int8.self)
                let v_lengthlist31: Int64 = try displaced(v_c, 16)
                let v_value80: Int64 = try load(v_lengthlist31, Int64.self)
                let v_sub32: Int64 = v_i_1 &- 1
                let v_arrayidx33: Int64 = try displaced(v_value80, addOffset(0, scaled(Int64(v_sub32), 1)))
                v_value83 = try load(v_arrayidx33, Int8.self)
                let v_conv34: Int32 = Int32(truncatingIfNeeded: v_value78)
                let v_conv35: Int32 = Int32(truncatingIfNeeded: v_value83)
                let v_cmp36: Bool = v_conv34 > v_conv35
                if v_cmp36 {
                    block = 9
                    continue
                }
                v_count_2 = v_count_0
                block = 12
                continue
            case 9: // if.then38
                v_conv39 = Int64(truncatingIfNeeded: v_value83)
                (v_j_0, v_count_1) = (v_conv39, v_count_0)
                block = 10
                continue
            case 10: // for.cond40
                let v_conv41: Int64 = Int64(truncatingIfNeeded: v_value78)
                let v_cmp42: Bool = v_j_0 < v_conv41
                if v_cmp42 {
                    block = 11
                    continue
                }
                v_count_2 = v_count_1
                block = 12
                continue
            case 11: // for.body44
                let v_sub45: Int64 = v_i_1 &- v_count_1
                let v_entries46: Int64 = try displaced(v_c, 8)
                let v_value101: Int64 = try load(v_entries46, Int64.self)
                let v_sub47: Int64 = v_value101 &- v_count_1
                let v_conv48: Int32 = Int32(truncatingIfNeeded: v_sub47)
                let v_call: Int32 = try port_ov_ilog(v_conv48)
                try port_oggpack_write(v_opb, v_sub45, v_call)
                v_inc50 = v_j_0 &+ 1
                (v_j_0, v_count_1) = (v_inc50, v_i_1)
                block = 10
                continue
            case 12: // for.inc53
                v_inc54 = v_i_1 &+ 1
                (v_count_0, v_i_1) = (v_count_2, v_inc54)
                block = 7
                continue
            case 13: // for.end55
                let v_sub56: Int64 = v_i_1 &- v_count_0
                let v_entries57: Int64 = try displaced(v_c, 8)
                let v_value111: Int64 = try load(v_entries57, Int64.self)
                let v_sub58: Int64 = v_value111 &- v_count_0
                let v_conv59: Int32 = Int32(truncatingIfNeeded: v_sub58)
                let v_call60: Int32 = try port_ov_ilog(v_conv59)
                try port_oggpack_write(v_opb, v_sub56, v_call60)
                block = 28
                continue
            case 14: // if.else
                try port_oggpack_write(v_opb, 0, 1)
                v_i_2 = 0
                block = 15
                continue
            case 15: // for.cond61
                let v_entries62: Int64 = try displaced(v_c, 8)
                let v_value125: Int64 = try load(v_entries62, Int64.self)
                let v_cmp63: Bool = v_i_2 < v_value125
                if v_cmp63 {
                    block = 16
                    continue
                }
                block = 18
                continue
            case 16: // for.body65
                let v_lengthlist66: Int64 = try displaced(v_c, 16)
                let v_value131: Int64 = try load(v_lengthlist66, Int64.self)
                let v_arrayidx67: Int64 = try displaced(v_value131, addOffset(0, scaled(Int64(v_i_2), 1)))
                let v_value133: Int8 = try load(v_arrayidx67, Int8.self)
                let v_conv68: Int32 = Int32(truncatingIfNeeded: v_value133)
                let v_cmp69: Bool = v_conv68 == 0
                if v_cmp69 {
                    block = 18
                    continue
                }
                block = 17
                continue
            case 17: // for.inc73
                v_inc74 = v_i_2 &+ 1
                v_i_2 = v_inc74
                block = 15
                continue
            case 18: // for.end75
                let v_entries76: Int64 = try displaced(v_c, 8)
                let v_value139: Int64 = try load(v_entries76, Int64.self)
                let v_cmp77: Bool = v_i_2 == v_value139
                if v_cmp77 {
                    block = 19
                    continue
                }
                block = 22
                continue
            case 19: // if.then79
                try port_oggpack_write(v_opb, 0, 1)
                v_i_3 = 0
                block = 20
                continue
            case 20: // for.cond80
                let v_entries81: Int64 = try displaced(v_c, 8)
                let v_value151: Int64 = try load(v_entries81, Int64.self)
                let v_cmp82: Bool = v_i_3 < v_value151
                if v_cmp82 {
                    block = 21
                    continue
                }
                block = 28
                continue
            case 21: // for.body84
                let v_lengthlist85: Int64 = try displaced(v_c, 16)
                let v_value155: Int64 = try load(v_lengthlist85, Int64.self)
                let v_arrayidx86: Int64 = try displaced(v_value155, addOffset(0, scaled(Int64(v_i_3), 1)))
                let v_value157: Int8 = try load(v_arrayidx86, Int8.self)
                let v_conv87: Int32 = Int32(truncatingIfNeeded: v_value157)
                let v_sub88: Int32 = v_conv87 &- 1
                let v_conv89: Int64 = Int64(truncatingIfNeeded: v_sub88)
                try port_oggpack_write(v_opb, v_conv89, 5)
                v_inc91 = v_i_3 &+ 1
                v_i_3 = v_inc91
                block = 20
                continue
            case 22: // if.else93
                try port_oggpack_write(v_opb, 1, 1)
                v_i_4 = 0
                block = 23
                continue
            case 23: // for.cond94
                let v_entries95: Int64 = try displaced(v_c, 8)
                let v_value170: Int64 = try load(v_entries95, Int64.self)
                let v_cmp96: Bool = v_i_4 < v_value170
                if v_cmp96 {
                    block = 24
                    continue
                }
                block = 28
                continue
            case 24: // for.body98
                let v_lengthlist99: Int64 = try displaced(v_c, 16)
                let v_value175: Int64 = try load(v_lengthlist99, Int64.self)
                let v_arrayidx100: Int64 = try displaced(v_value175, addOffset(0, scaled(Int64(v_i_4), 1)))
                let v_value177: Int8 = try load(v_arrayidx100, Int8.self)
                let v_conv101: Int32 = Int32(truncatingIfNeeded: v_value177)
                let v_cmp102: Bool = v_conv101 == 0
                if v_cmp102 {
                    block = 25
                    continue
                }
                block = 26
                continue
            case 25: // if.then104
                try port_oggpack_write(v_opb, 0, 1)
                block = 27
                continue
            case 26: // if.else105
                try port_oggpack_write(v_opb, 1, 1)
                let v_lengthlist106: Int64 = try displaced(v_c, 16)
                let v_value187: Int64 = try load(v_lengthlist106, Int64.self)
                let v_arrayidx107: Int64 = try displaced(v_value187, addOffset(0, scaled(Int64(v_i_4), 1)))
                let v_value189: Int8 = try load(v_arrayidx107, Int8.self)
                let v_conv108: Int32 = Int32(truncatingIfNeeded: v_value189)
                let v_sub109: Int32 = v_conv108 &- 1
                let v_conv110: Int64 = Int64(truncatingIfNeeded: v_sub109)
                try port_oggpack_write(v_opb, v_conv110, 5)
                block = 27
                continue
            case 27: // for.inc112
                v_inc113 = v_i_4 &+ 1
                v_i_4 = v_inc113
                block = 23
                continue
            case 28: // if.end116
                let v_maptype: Int64 = try displaced(v_c, 24)
                let v_value197: Int32 = try load(v_maptype, Int32.self)
                let v_conv117: Int64 = Int64(truncatingIfNeeded: v_value197)
                try port_oggpack_write(v_opb, v_conv117, 4)
                let v_maptype118: Int64 = try displaced(v_c, 24)
                let v_value201: Int32 = try load(v_maptype118, Int32.self)
                switch v_value201 {
                case 0:
                    block = 36
                    continue
                case 1:
                    block = 29
                    continue
                case 2:
                    block = 29
                    continue
                default:
                    v_retval_0 = -1
                    block = 37
                    continue
                }
            case 29: // sw.bb119
                let v_quantlist: Int64 = try displaced(v_c, 56)
                let v_value207: Int64 = try load(v_quantlist, Int64.self)
                let v_tobool120: Bool = v_value207 != 0
                if v_tobool120 {
                    block = 30
                    continue
                }
                v_retval_0 = -1
                block = 37
                continue
            case 30: // if.end122
                let v_q_min: Int64 = try displaced(v_c, 32)
                let v_value212: Int64 = try load(v_q_min, Int64.self)
                try port_oggpack_write(v_opb, v_value212, 32)
                let v_q_delta: Int64 = try displaced(v_c, 40)
                let v_value215: Int64 = try load(v_q_delta, Int64.self)
                try port_oggpack_write(v_opb, v_value215, 32)
                let v_q_quant: Int64 = try displaced(v_c, 48)
                let v_value218: Int32 = try load(v_q_quant, Int32.self)
                let v_sub123: Int32 = v_value218 &- 1
                let v_conv124: Int64 = Int64(truncatingIfNeeded: v_sub123)
                try port_oggpack_write(v_opb, v_conv124, 4)
                let v_q_sequencep: Int64 = try displaced(v_c, 52)
                let v_value223: Int32 = try load(v_q_sequencep, Int32.self)
                let v_conv125: Int64 = Int64(truncatingIfNeeded: v_value223)
                try port_oggpack_write(v_opb, v_conv125, 1)
                let v_maptype126: Int64 = try displaced(v_c, 24)
                let v_value227: Int32 = try load(v_maptype126, Int32.self)
                switch v_value227 {
                case 1:
                    block = 31
                    continue
                case 2:
                    block = 32
                    continue
                default:
                    v_quantvals_0 = -1
                    block = 33
                    continue
                }
            case 31: // sw.bb127
                let v_call128: Int64 = try port__book_maptype1_quantvals(v_c)
                v_conv129 = Int32(truncatingIfNeeded: v_call128)
                v_quantvals_0 = v_conv129
                block = 33
                continue
            case 32: // sw.bb130
                let v_entries131: Int64 = try displaced(v_c, 8)
                let v_value237: Int64 = try load(v_entries131, Int64.self)
                let v_dim132: Int64 = try displaced(v_c, 0)
                let v_value239: Int64 = try load(v_dim132, Int64.self)
                let v_mul: Int64 = v_value237 &* v_value239
                v_conv133 = Int32(truncatingIfNeeded: v_mul)
                v_quantvals_0 = v_conv133
                block = 33
                continue
            case 33: // sw.epilog
                v_i_5 = 0
                block = 34
                continue
            case 34: // for.cond134
                let v_conv135: Int64 = Int64(truncatingIfNeeded: v_quantvals_0)
                let v_cmp136: Bool = v_i_5 < v_conv135
                if v_cmp136 {
                    block = 35
                    continue
                }
                block = 36
                continue
            case 35: // for.body138
                let v_quantlist139: Int64 = try displaced(v_c, 56)
                let v_value253: Int64 = try load(v_quantlist139, Int64.self)
                let v_arrayidx140: Int64 = try displaced(v_value253, addOffset(0, scaled(Int64(v_i_5), 8)))
                let v_value255: Int64 = try load(v_arrayidx140, Int64.self)
                let v_value256: Int64 = try port_llvm_abs_i64(v_value255, true)
                let v_q_quant141: Int64 = try displaced(v_c, 48)
                let v_value259: Int32 = try load(v_q_quant141, Int32.self)
                try port_oggpack_write(v_opb, v_value256, v_value259)
                v_inc143 = v_i_5 &+ 1
                v_i_5 = v_inc143
                block = 34
                continue
            case 36: // sw.epilog146
                v_retval_0 = 0
                block = 37
                continue
            case 37: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_staticbook_unpack(_ v_opb: Int64) throws -> Int64 {
        var v_add72: Int64 = 0
        var v_call: Int64 = 0
        var v_call150: Int64 = 0
        var v_call19: Int64 = 0
        var v_call39: Int64 = 0
        var v_call57: Int64 = 0
        var v_call91: Int64 = 0
        var v_cond151: Int64 = 0
        var v_conv152: Int32 = 0
        var v_conv157: Int32 = 0
        var v_i_0: Int64 = 0
        var v_i_1: Int64 = 0
        var v_i_2: Int64 = 0
        var v_i_3: Int64 = 0
        var v_i_4: Int64 = 0
        var v_inc: Int64 = 0
        var v_inc124: Int64 = 0
        var v_inc125: Int64 = 0
        var v_inc127: Int64 = 0
        var v_inc184: Int64 = 0
        var v_inc67: Int64 = 0
        var v_j_0: Int64 = 0
        var v_length_0: Int64 = 0
        var v_quantvals_0: Int32 = 0
        var v_retval_0: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                v_call = try port_calloc(1, 72)
                let v_allocedp: Int64 = try displaced(v_call, 64)
                try store(v_allocedp, Int32(1))
                let v_call1: Int64 = try port_oggpack_read(v_opb, 24)
                let v_cmp: Bool = v_call1 != 5653314
                if v_cmp {
                    block = 39
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_call2: Int64 = try port_oggpack_read(v_opb, 16)
                let v_dim: Int64 = try displaced(v_call, 0)
                try store(v_dim, Int64(v_call2))
                let v_call3: Int64 = try port_oggpack_read(v_opb, 24)
                let v_entries: Int64 = try displaced(v_call, 8)
                try store(v_entries, Int64(v_call3))
                let v_entries4: Int64 = try displaced(v_call, 8)
                let v_value19: Int64 = try load(v_entries4, Int64.self)
                let v_cmp5: Bool = v_value19 == -1
                if v_cmp5 {
                    block = 39
                    continue
                }
                block = 2
                continue
            case 2: // if.end7
                let v_dim8: Int64 = try displaced(v_call, 0)
                let v_value24: Int64 = try load(v_dim8, Int64.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value24)
                let v_call9: Int32 = try port_ov_ilog(v_conv)
                let v_entries10: Int64 = try displaced(v_call, 8)
                let v_value29: Int64 = try load(v_entries10, Int64.self)
                let v_conv11: Int32 = Int32(truncatingIfNeeded: v_value29)
                let v_call12: Int32 = try port_ov_ilog(v_conv11)
                let v_add: Int32 = v_call9 &+ v_call12
                let v_cmp13: Bool = v_add > 24
                if v_cmp13 {
                    block = 39
                    continue
                }
                block = 3
                continue
            case 3: // if.end16
                let v_call17: Int64 = try port_oggpack_read(v_opb, 1)
                let v_conv18: Int32 = Int32(truncatingIfNeeded: v_call17)
                switch v_conv18 {
                case 0:
                    block = 4
                    continue
                case 1:
                    block = 15
                    continue
                default:
                    block = 39
                    continue
                }
            case 4: // sw.bb
                v_call19 = try port_oggpack_read(v_opb, 1)
                let v_entries20: Int64 = try displaced(v_call, 8)
                let v_value43: Int64 = try load(v_entries20, Int64.self)
                let v_tobool: Bool = v_call19 != 0
                let _: Int64 = v_tobool ? 1 : 0
                let v_cond: Int32 = v_tobool ? 1 : 5
                let v_conv21: Int64 = Int64(truncatingIfNeeded: v_cond)
                let v_mul: Int64 = v_value43 &* v_conv21
                let v_add22: Int64 = v_mul &+ 7
                let v_shr: Int64 = v_add22 >> 3
                let v_storage: Int64 = try displaced(v_opb, 32)
                let v_value52: Int64 = try load(v_storage, Int64.self)
                let v_call23: Int64 = try port_oggpack_bytes(v_opb)
                let v_sub: Int64 = v_value52 &- v_call23
                let v_cmp24: Bool = v_shr > v_sub
                if v_cmp24 {
                    block = 39
                    continue
                }
                block = 5
                continue
            case 5: // if.end27
                let v_entries28: Int64 = try displaced(v_call, 8)
                let v_value60: Int64 = try load(v_entries28, Int64.self)
                let v_mul29: Int64 = 1 &* v_value60
                let v_call30: Int64 = try port_malloc(v_mul29)
                let v_lengthlist: Int64 = try displaced(v_call, 16)
                try store(v_lengthlist, Int64(v_call30))
                let v_tobool31: Bool = v_call19 != 0
                if v_tobool31 {
                    v_i_0 = 0
                    block = 6
                    continue
                }
                v_i_1 = 0
                block = 12
                continue
            case 6: // for.cond
                let v_entries33: Int64 = try displaced(v_call, 8)
                let v_value74: Int64 = try load(v_entries33, Int64.self)
                let v_cmp34: Bool = v_i_0 < v_value74
                if v_cmp34 {
                    block = 7
                    continue
                }
                block = 26
                continue
            case 7: // for.body
                let v_call36: Int64 = try port_oggpack_read(v_opb, 1)
                let v_tobool37: Bool = v_call36 != 0
                if v_tobool37 {
                    block = 8
                    continue
                }
                block = 10
                continue
            case 8: // if.then38
                v_call39 = try port_oggpack_read(v_opb, 5)
                let v_cmp40: Bool = v_call39 == -1
                if v_cmp40 {
                    block = 39
                    continue
                }
                block = 9
                continue
            case 9: // if.end43
                let v_add44: Int64 = v_call39 &+ 1
                let v_conv45: Int8 = Int8(truncatingIfNeeded: v_add44)
                let v_lengthlist46: Int64 = try displaced(v_call, 16)
                let v_value91: Int64 = try load(v_lengthlist46, Int64.self)
                let v_arrayidx: Int64 = try displaced(v_value91, addOffset(0, scaled(Int64(v_i_0), 1)))
                try store(v_arrayidx, Int8(v_conv45))
                block = 11
                continue
            case 10: // if.else
                let v_lengthlist47: Int64 = try displaced(v_call, 16)
                let v_value96: Int64 = try load(v_lengthlist47, Int64.self)
                let v_arrayidx48: Int64 = try displaced(v_value96, addOffset(0, scaled(Int64(v_i_0), 1)))
                try store(v_arrayidx48, Int8(0))
                block = 11
                continue
            case 11: // for.inc
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 6
                continue
            case 12: // for.cond51
                let v_entries52: Int64 = try displaced(v_call, 8)
                let v_value105: Int64 = try load(v_entries52, Int64.self)
                let v_cmp53: Bool = v_i_1 < v_value105
                if v_cmp53 {
                    block = 13
                    continue
                }
                block = 26
                continue
            case 13: // for.body55
                v_call57 = try port_oggpack_read(v_opb, 5)
                let v_cmp58: Bool = v_call57 == -1
                if v_cmp58 {
                    block = 39
                    continue
                }
                block = 14
                continue
            case 14: // if.end61
                let v_add62: Int64 = v_call57 &+ 1
                let v_conv63: Int8 = Int8(truncatingIfNeeded: v_add62)
                let v_lengthlist64: Int64 = try displaced(v_call, 16)
                let v_value115: Int64 = try load(v_lengthlist64, Int64.self)
                let v_arrayidx65: Int64 = try displaced(v_value115, addOffset(0, scaled(Int64(v_i_1), 1)))
                try store(v_arrayidx65, Int8(v_conv63))
                v_inc67 = v_i_1 &+ 1
                v_i_1 = v_inc67
                block = 12
                continue
            case 15: // sw.bb70
                let v_call71: Int64 = try port_oggpack_read(v_opb, 5)
                v_add72 = v_call71 &+ 1
                let v_cmp73: Bool = v_add72 == 0
                if v_cmp73 {
                    block = 39
                    continue
                }
                block = 16
                continue
            case 16: // if.end76
                let v_entries77: Int64 = try displaced(v_call, 8)
                let v_value125: Int64 = try load(v_entries77, Int64.self)
                let v_mul78: Int64 = 1 &* v_value125
                let v_call79: Int64 = try port_malloc(v_mul78)
                let v_lengthlist80: Int64 = try displaced(v_call, 16)
                try store(v_lengthlist80, Int64(v_call79))
                (v_i_2, v_length_0) = (0, v_add72)
                block = 17
                continue
            case 17: // for.cond81
                let v_entries82: Int64 = try displaced(v_call, 8)
                let v_value138: Int64 = try load(v_entries82, Int64.self)
                let v_cmp83: Bool = v_i_2 < v_value138
                if v_cmp83 {
                    block = 18
                    continue
                }
                block = 26
                continue
            case 18: // for.body85
                let v_entries87: Int64 = try displaced(v_call, 8)
                let v_value143: Int64 = try load(v_entries87, Int64.self)
                let v_sub88: Int64 = v_value143 &- v_i_2
                let v_conv89: Int32 = Int32(truncatingIfNeeded: v_sub88)
                let v_call90: Int32 = try port_ov_ilog(v_conv89)
                v_call91 = try port_oggpack_read(v_opb, v_call90)
                let v_cmp92: Bool = v_call91 == -1
                let v_cmp96: Bool = v_length_0 > 32
                let v_or_cond: Bool = v_cmp92 ? true : v_cmp96
                if v_or_cond {
                    block = 39
                    continue
                }
                block = 19
                continue
            case 19: // lor.lhs.false
                let v_entries98: Int64 = try displaced(v_call, 8)
                let v_value154: Int64 = try load(v_entries98, Int64.self)
                let v_sub99: Int64 = v_value154 &- v_i_2
                let v_cmp100: Bool = v_call91 > v_sub99
                if v_cmp100 {
                    block = 39
                    continue
                }
                block = 20
                continue
            case 20: // lor.lhs.false102
                let v_cmp103: Bool = v_call91 > 0
                if v_cmp103 {
                    block = 21
                    continue
                }
                block = 22
                continue
            case 21: // land.lhs.true
                let v_sub105: Int64 = v_call91 &- 1
                let v_sub106: Int64 = v_length_0 &- 1
                let v_shr107: Int64 = v_sub105 >> v_sub106
                let v_cmp108: Bool = v_shr107 > 1
                let v_cmp112: Bool = v_length_0 > 32
                let v_or_cond88: Bool = v_cmp108 ? true : v_cmp112
                if v_or_cond88 {
                    block = 39
                    continue
                }
                (v_j_0, v_i_3) = (0, v_i_2)
                block = 23
                continue
            case 22: // if.end111
                let v_cmp112_old: Bool = v_length_0 > 32
                if v_cmp112_old {
                    block = 39
                    continue
                }
                (v_j_0, v_i_3) = (0, v_i_2)
                block = 23
                continue
            case 23: // for.cond116
                let v_cmp117: Bool = v_j_0 < v_call91
                if v_cmp117 {
                    block = 24
                    continue
                }
                block = 25
                continue
            case 24: // for.body119
                let v_conv120: Int8 = Int8(truncatingIfNeeded: v_length_0)
                let v_lengthlist121: Int64 = try displaced(v_call, 16)
                let v_value181: Int64 = try load(v_lengthlist121, Int64.self)
                let v_arrayidx122: Int64 = try displaced(v_value181, addOffset(0, scaled(Int64(v_i_3), 1)))
                try store(v_arrayidx122, Int8(v_conv120))
                v_inc124 = v_j_0 &+ 1
                v_inc125 = v_i_3 &+ 1
                (v_j_0, v_i_3) = (v_inc124, v_inc125)
                block = 23
                continue
            case 25: // for.end126
                v_inc127 = v_length_0 &+ 1
                (v_i_2, v_length_0) = (v_i_3, v_inc127)
                block = 17
                continue
            case 26: // sw.epilog
                let v_call129: Int64 = try port_oggpack_read(v_opb, 4)
                let v_conv130: Int32 = Int32(truncatingIfNeeded: v_call129)
                let v_maptype: Int64 = try displaced(v_call, 24)
                try store(v_maptype, Int32(v_conv130))
                switch v_conv130 {
                case 0:
                    v_retval_0 = v_call
                    block = 40
                    continue
                case 1:
                    block = 27
                    continue
                case 2:
                    block = 27
                    continue
                default:
                    block = 39
                    continue
                }
            case 27: // sw.bb132
                let v_call133: Int64 = try port_oggpack_read(v_opb, 32)
                let v_q_min: Int64 = try displaced(v_call, 32)
                try store(v_q_min, Int64(v_call133))
                let v_call134: Int64 = try port_oggpack_read(v_opb, 32)
                let v_q_delta: Int64 = try displaced(v_call, 40)
                try store(v_q_delta, Int64(v_call134))
                let v_call135: Int64 = try port_oggpack_read(v_opb, 4)
                let v_add136: Int64 = v_call135 &+ 1
                let v_conv137: Int32 = Int32(truncatingIfNeeded: v_add136)
                let v_q_quant: Int64 = try displaced(v_call, 48)
                try store(v_q_quant, Int32(v_conv137))
                let v_call138: Int64 = try port_oggpack_read(v_opb, 1)
                let v_conv139: Int32 = Int32(truncatingIfNeeded: v_call138)
                let v_q_sequencep: Int64 = try displaced(v_call, 52)
                try store(v_q_sequencep, Int32(v_conv139))
                let v_q_sequencep140: Int64 = try displaced(v_call, 52)
                let v_value209: Int32 = try load(v_q_sequencep140, Int32.self)
                let v_cmp141: Bool = v_value209 == -1
                if v_cmp141 {
                    block = 39
                    continue
                }
                block = 28
                continue
            case 28: // if.end144
                let v_maptype145: Int64 = try displaced(v_call, 24)
                let v_value214: Int32 = try load(v_maptype145, Int32.self)
                switch v_value214 {
                case 1:
                    block = 29
                    continue
                case 2:
                    block = 32
                    continue
                default:
                    v_quantvals_0 = 0
                    block = 33
                    continue
                }
            case 29: // sw.bb146
                let v_dim147: Int64 = try displaced(v_call, 0)
                let v_value220: Int64 = try load(v_dim147, Int64.self)
                let v_cmp148: Bool = v_value220 == 0
                if v_cmp148 {
                    v_cond151 = 0
                    block = 31
                    continue
                }
                block = 30
                continue
            case 30: // cond.false
                v_call150 = try port__book_maptype1_quantvals(v_call)
                v_cond151 = v_call150
                block = 31
                continue
            case 31: // cond.end
                v_conv152 = Int32(truncatingIfNeeded: v_cond151)
                v_quantvals_0 = v_conv152
                block = 33
                continue
            case 32: // sw.bb153
                let v_entries154: Int64 = try displaced(v_call, 8)
                let v_value232: Int64 = try load(v_entries154, Int64.self)
                let v_dim155: Int64 = try displaced(v_call, 0)
                let v_value234: Int64 = try load(v_dim155, Int64.self)
                let v_mul156: Int64 = v_value232 &* v_value234
                v_conv157 = Int32(truncatingIfNeeded: v_mul156)
                v_quantvals_0 = v_conv157
                block = 33
                continue
            case 33: // sw.epilog158
                let v_q_quant159: Int64 = try displaced(v_call, 48)
                let v_value240: Int32 = try load(v_q_quant159, Int32.self)
                let v_mul160: Int32 = v_quantvals_0 &* v_value240
                let v_add161: Int32 = v_mul160 &+ 7
                let v_shr162: Int32 = v_add161 >> 3
                let v_conv163: Int64 = Int64(truncatingIfNeeded: v_shr162)
                let v_storage164: Int64 = try displaced(v_opb, 32)
                let v_value246: Int64 = try load(v_storage164, Int64.self)
                let v_call165: Int64 = try port_oggpack_bytes(v_opb)
                let v_sub166: Int64 = v_value246 &- v_call165
                let v_cmp167: Bool = v_conv163 > v_sub166
                if v_cmp167 {
                    block = 39
                    continue
                }
                block = 34
                continue
            case 34: // if.end170
                let v_conv171: Int64 = Int64(truncatingIfNeeded: v_quantvals_0)
                let v_mul172: Int64 = 8 &* v_conv171
                let v_call173: Int64 = try port_malloc(v_mul172)
                let v_quantlist: Int64 = try displaced(v_call, 56)
                try store(v_quantlist, Int64(v_call173))
                v_i_4 = 0
                block = 35
                continue
            case 35: // for.cond174
                let v_conv175: Int64 = Int64(truncatingIfNeeded: v_quantvals_0)
                let v_cmp176: Bool = v_i_4 < v_conv175
                if v_cmp176 {
                    block = 36
                    continue
                }
                block = 37
                continue
            case 36: // for.body178
                let v_q_quant179: Int64 = try displaced(v_call, 48)
                let v_value267: Int32 = try load(v_q_quant179, Int32.self)
                let v_call180: Int64 = try port_oggpack_read(v_opb, v_value267)
                let v_quantlist181: Int64 = try displaced(v_call, 56)
                let v_value270: Int64 = try load(v_quantlist181, Int64.self)
                let v_arrayidx182: Int64 = try displaced(v_value270, addOffset(0, scaled(Int64(v_i_4), 8)))
                try store(v_arrayidx182, Int64(v_call180))
                v_inc184 = v_i_4 &+ 1
                v_i_4 = v_inc184
                block = 35
                continue
            case 37: // for.end185
                let v_tobool186: Bool = v_quantvals_0 != 0
                if v_tobool186 {
                    block = 38
                    continue
                }
                v_retval_0 = v_call
                block = 40
                continue
            case 38: // land.lhs.true187
                let v_quantlist188: Int64 = try displaced(v_call, 56)
                let v_value278: Int64 = try load(v_quantlist188, Int64.self)
                let v_sub189: Int32 = v_quantvals_0 &- 1
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_sub189)
                let v_arrayidx190: Int64 = try displaced(v_value278, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value282: Int64 = try load(v_arrayidx190, Int64.self)
                let v_cmp191: Bool = v_value282 == -1
                if v_cmp191 {
                    block = 39
                    continue
                }
                v_retval_0 = v_call
                block = 40
                continue
            case 39: // _eofout
                try port_vorbis_staticbook_destroy(v_call)
                v_retval_0 = 0
                block = 40
                continue
            case 40: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }
}
