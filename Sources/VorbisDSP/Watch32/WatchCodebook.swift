// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
func watch_bitreverse(_ v_x: Int32) -> Int32 {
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

func watch_bitreverse_73(_ v_x: Int32) -> Int32 {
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

func watch_decode_packed_entry_number(_ v_book: Int32, _ v_b: Int32) -> Int32 {
    var v_add34: Int32 = 0
    var v_and3: Int32 = 0
    var v_call: Int32 = 0
    var v_call11: Int32 = 0
    var v_call16: Int32 = 0
    var v_call21: Int32 = 0
    var v_dec: Int32 = 0
    var v_hi_0: Int32 = 0
    var v_hi_1: Int32 = 0
    var v_lo_0: Int32 = 0
    var v_lo_1: Int32 = 0
    var v_lok_0: Int32 = 0
    var v_read_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_sub: Int32 = 0
    var v_sub37: Int32 = 0
    var v_sub7: Int32 = 0
    var v_value16: Int32 = 0
    var v_value3: Int32 = 0
    var v_value42: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_dec_maxlength: Int32 = (v_book) &+ (40)
            v_value3 = load(v_dec_maxlength, Int32.self)
            let v_dec_firsttablen: Int32 = (v_book) &+ (36)
            let v_value5: Int32 = load(v_dec_firsttablen, Int32.self)
            v_call = watch_oggpack_look(v_b, v_value5)
            let v_cmp: Bool = v_call >= 0
            if v_cmp {
                block = 1
                continue
            }
            block = 4
            continue
        case 1: // if.then
            let v_dec_firsttable: Int32 = (v_book) &+ (32)
            let v_value14: Int32 = load(v_dec_firsttable, Int32.self)
            let v_arrayidx: Int32 = (v_value14) &+ (Int32(truncatingIfNeeded: v_call) &* 4)
            v_value16 = load(v_arrayidx, Int32.self)
            let v_and: Int32 = v_value16 & -2147483648
            let v_tobool: Bool = v_and != 0
            if v_tobool {
                block = 2
                continue
            }
            block = 3
            continue
        case 2: // if.then2
            let v_shr: Int32 = v_value16 >> 15
            v_and3 = v_shr & 32767
            let v_used_entries: Int32 = (v_book) &+ (8)
            let v_value25: Int32 = load(v_used_entries, Int32.self)
            let v_and4: Int32 = v_value16 & 32767
            v_sub = v_value25 &- v_and4
            (v_hi_0, v_lo_0) = (v_sub, v_and3)
            block = 5
            continue
        case 3: // if.else
            let v_dec_codelengths: Int32 = (v_book) &+ (28)
            let v_value31: Int32 = load(v_dec_codelengths, Int32.self)
            let v_sub5: Int32 = v_value16 &- 1
            let v_arrayidx6: Int32 = (v_value31) &+ (Int32(truncatingIfNeeded: v_sub5) &* 1)
            let v_value34: Int8 = load(v_arrayidx6, Int8.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value34)
            watch_oggpack_adv(v_b, v_conv)
            v_sub7 = v_value16 &- 1
            v_retval_0 = v_sub7
            block = 15
            continue
        case 4: // if.else8
            let v_used_entries9: Int32 = (v_book) &+ (8)
            v_value42 = load(v_used_entries9, Int32.self)
            (v_hi_0, v_lo_0) = (v_value42, 0)
            block = 5
            continue
        case 5: // if.end10
            v_call11 = watch_oggpack_look(v_b, v_value3)
            (v_lok_0, v_read_0) = (v_call11, v_value3)
            block = 6
            continue
        case 6: // while.cond
            let v_cmp12: Bool = v_lok_0 < 0
            let v_cmp14: Bool = v_read_0 > 1
            let v_spec_select: Bool = v_cmp12 ? v_cmp14 : false
            if v_spec_select {
                block = 7
                continue
            }
            block = 8
            continue
        case 7: // while.body
            v_dec = v_read_0 &+ -1
            v_call16 = watch_oggpack_look(v_b, v_dec)
            (v_lok_0, v_read_0) = (v_call16, v_dec)
            block = 6
            continue
        case 8: // while.end
            let v_cmp17: Bool = v_lok_0 < 0
            if v_cmp17 {
                v_retval_0 = -1
                block = 15
                continue
            }
            block = 9
            continue
        case 9: // if.end20
            v_call21 = watch_bitreverse(v_lok_0)
            (v_hi_1, v_lo_1) = (v_hi_0, v_lo_0)
            block = 10
            continue
        case 10: // while.cond22
            let v_sub23: Int32 = v_hi_1 &- v_lo_1
            let v_cmp24: Bool = v_sub23 > 1
            if v_cmp24 {
                block = 11
                continue
            }
            block = 12
            continue
        case 11: // while.body26
            let v_sub27: Int32 = v_hi_1 &- v_lo_1
            let v_shr28: Int32 = v_sub27 >> 1
            let v_codelist: Int32 = (v_book) &+ (20)
            let v_value79: Int32 = load(v_codelist, Int32.self)
            let v_add: Int32 = v_lo_1 &+ v_shr28
            let v_arrayidx29: Int32 = (v_value79) &+ (Int32(truncatingIfNeeded: v_add) &* 4)
            let v_value82: Int32 = load(v_arrayidx29, Int32.self)
            let v_cmp30: Bool = UInt32(bitPattern: v_value82) > UInt32(bitPattern: v_call21)
            let v_conv31: Int32 = v_cmp30 ? 1 : 0
            let v_sub32: Int32 = v_conv31 &- 1
            let v_and33: Int32 = v_shr28 & v_sub32
            v_add34 = v_lo_1 &+ v_and33
            let v_sub35: Int32 = 0 &- v_conv31
            let v_and36: Int32 = v_shr28 & v_sub35
            v_sub37 = v_hi_1 &- v_and36
            (v_hi_1, v_lo_1) = (v_sub37, v_add34)
            block = 10
            continue
        case 12: // while.end38
            let v_dec_codelengths39: Int32 = (v_book) &+ (28)
            let v_value91: Int32 = load(v_dec_codelengths39, Int32.self)
            let v_arrayidx40: Int32 = (v_value91) &+ (Int32(truncatingIfNeeded: v_lo_1) &* 1)
            let v_value93: Int8 = load(v_arrayidx40, Int8.self)
            let v_conv41: Int32 = Int32(truncatingIfNeeded: v_value93)
            let v_cmp42: Bool = v_conv41 <= v_read_0
            if v_cmp42 {
                block = 13
                continue
            }
            block = 14
            continue
        case 13: // if.then44
            let v_dec_codelengths45: Int32 = (v_book) &+ (28)
            let v_value100: Int32 = load(v_dec_codelengths45, Int32.self)
            let v_arrayidx46: Int32 = (v_value100) &+ (Int32(truncatingIfNeeded: v_lo_1) &* 1)
            let v_value102: Int8 = load(v_arrayidx46, Int8.self)
            let v_conv47: Int32 = Int32(truncatingIfNeeded: v_value102)
            watch_oggpack_adv(v_b, v_conv47)
            v_retval_0 = v_lo_1
            block = 15
            continue
        case 14: // if.end48
            watch_oggpack_adv(v_b, v_read_0)
            v_retval_0 = -1
            block = 15
            continue
        case 15: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_book_decode(_ v_book: Int32, _ v_b: Int32) -> Int32 {
    var v_call: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value17: Int32 = 0
    let v_used_entries: Int32 = (v_book) &+ (8)
    let v_value3: Int32 = load(v_used_entries, Int32.self)
    let v_cmp: Bool = v_value3 > 0
    if v_cmp {
        v_call = watch_decode_packed_entry_number(v_book, v_b)
        let v_cmp1: Bool = v_call >= 0
        if v_cmp1 {
            let v_dec_index: Int32 = (v_book) &+ (24)
            let v_value15: Int32 = load(v_dec_index, Int32.self)
            let v_arrayidx: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_call) &* 4)
            v_value17 = load(v_arrayidx, Int32.self)
            v_retval_0 = v_value17
        } else {
            v_retval_0 = -1
        }
    } else {
        v_retval_0 = -1
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_book_decodev_add(_ v_book: Int32, _ v_a: Int32, _ v_b: Int32, _ v_n: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc10: Int32 = 0
    var v_j_0: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_used_entries: Int32 = (v_book) &+ (8)
    let v_value5: Int32 = load(v_used_entries, Int32.self)
    let v_cmp: Bool = v_value5 > 0
    if v_cmp {
        v_i_0 = 0
        loop1: while true {
            let v_cmp2: Bool = v_i_0 < v_n
            if v_cmp2 {
                v_call = watch_decode_packed_entry_number(v_book, v_b)
                let v_cmp3: Bool = v_call == -1
                if v_cmp3 {
                    v_retval_0 = -1
                    break loop1
                } else {
                    let v_valuelist: Int32 = (v_book) &+ (16)
                    let v_value23: Int32 = load(v_valuelist, Int32.self)
                    let v_dim: Int32 = (v_book)
                    let v_value25: Int32 = load(v_dim, Int32.self)
                    let v_mul: Int32 = v_call &* v_value25
                    v_add_ptr = (v_value23) &+ (Int32(truncatingIfNeeded: v_mul) &* 4)
                    (v_j_0, v_i_1) = (0, v_i_0)
                    loop4: while true {
                        let v_cmp6: Bool = v_i_1 < v_n
                        if v_cmp6 {
                            let v_dim7: Int32 = (v_book)
                            let v_value38: Int32 = load(v_dim7, Int32.self)
                            let v_cmp8: Bool = v_j_0 < v_value38
                            if v_cmp8 {
                                v_inc = v_j_0 &+ 1
                                let v_arrayidx: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                                let v_value42: Float = load(v_arrayidx, Float.self)
                                v_inc10 = v_i_1 &+ 1
                                let v_arrayidx11: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                let v_value44: Float = load(v_arrayidx11, Float.self)
                                let v_add: Float = v_value44 + v_value42
                                store(v_arrayidx11, Float(v_add))
                                (v_j_0, v_i_1) = (v_inc, v_inc10)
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

@_spi(Port) public func watch_vorbis_book_decodev_set(_ v_book: Int32, _ v_a: Int32, _ v_b: Int32, _ v_n: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_call: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i13_0: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc10: Int32 = 0
    var v_inc17: Int32 = 0
    var v_j_0: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_used_entries: Int32 = (v_book) &+ (8)
    let v_value5: Int32 = load(v_used_entries, Int32.self)
    let v_cmp: Bool = v_value5 > 0
    if v_cmp {
        v_i_0 = 0
        loop1: while true {
            let v_cmp2: Bool = v_i_0 < v_n
            if v_cmp2 {
                v_call = watch_decode_packed_entry_number(v_book, v_b)
                let v_cmp3: Bool = v_call == -1
                if v_cmp3 {
                    v_retval_0 = -1
                    break loop1
                } else {
                    let v_valuelist: Int32 = (v_book) &+ (16)
                    let v_value24: Int32 = load(v_valuelist, Int32.self)
                    let v_dim: Int32 = (v_book)
                    let v_value26: Int32 = load(v_dim, Int32.self)
                    let v_mul: Int32 = v_call &* v_value26
                    v_add_ptr = (v_value24) &+ (Int32(truncatingIfNeeded: v_mul) &* 4)
                    (v_j_0, v_i_1) = (0, v_i_0)
                    loop4: while true {
                        let v_cmp6: Bool = v_i_1 < v_n
                        if v_cmp6 {
                            let v_dim7: Int32 = (v_book)
                            let v_value39: Int32 = load(v_dim7, Int32.self)
                            let v_cmp8: Bool = v_j_0 < v_value39
                            if v_cmp8 {
                                v_inc = v_j_0 &+ 1
                                let v_arrayidx: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                                let v_value43: Float = load(v_arrayidx, Float.self)
                                v_inc10 = v_i_1 &+ 1
                                let v_arrayidx11: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                store(v_arrayidx11, Float(v_value43))
                                (v_j_0, v_i_1) = (v_inc, v_inc10)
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
        v_i13_0 = 0
        loop8: while true {
            let v_cmp15: Bool = v_i13_0 < v_n
            if v_cmp15 {
                v_inc17 = v_i13_0 &+ 1
                let v_arrayidx18: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_i13_0) &* 4)
                store(v_arrayidx18, Float(Float(bitPattern: 0)))
                v_i13_0 = v_inc17
                continue loop8
            } else {
                v_retval_0 = 0
                break loop8
            }
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_book_decodevs_add(_ v_book: Int32, _ v_a: Int32, _ v_b: Int32, _ v_n: Int32) -> Int32 {
    var v_add29: Int32 = 0
    var v_div: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc25: Int32 = 0
    var v_inc28: Int32 = 0
    var v_j_0: Int32 = 0
    var v_o_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value15: Int32 = 0
    var v_value17: Int32 = 0
    var stack = ScratchStorage()
    defer { stack.release() }
    var block = 0
    while true {
        switch block {
        case 0: // entry
            let v_used_entries: Int32 = (v_book) &+ (8)
            let v_value5: Int32 = load(v_used_entries, Int32.self)
            let v_cmp: Bool = v_value5 > 0
            if v_cmp {
                block = 1
                continue
            }
            v_retval_0 = 0
            block = 9
            continue
        case 1: // if.then
            let v_dim: Int32 = (v_book)
            let v_value12: Int32 = load(v_dim, Int32.self)
            v_div = v_n / v_value12
            let v_mul: Int32 = 4 &* v_div
            v_value15 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul)))
            let v_mul2: Int32 = 4 &* v_div
            v_value17 = Int32(truncatingIfNeeded: stack.allocate(1 * Int(v_mul2)))
            v_i_0 = 0
            block = 2
            continue
        case 2: // for.cond
            let v_cmp3: Bool = v_i_0 < v_div
            if v_cmp3 {
                block = 3
                continue
            }
            (v_i_1, v_o_0) = (0, 0)
            block = 5
            continue
        case 3: // for.body
            let v_call: Int32 = watch_decode_packed_entry_number(v_book, v_b)
            let v_arrayidx: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx, Int32(v_call))
            let v_arrayidx4: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value32: Int32 = load(v_arrayidx4, Int32.self)
            let v_cmp5: Bool = v_value32 == -1
            if v_cmp5 {
                v_retval_0 = -1
                block = 9
                continue
            }
            block = 4
            continue
        case 4: // if.end
            let v_valuelist: Int32 = (v_book) &+ (16)
            let v_value36: Int32 = load(v_valuelist, Int32.self)
            let v_arrayidx7: Int32 = (v_value15) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            let v_value38: Int32 = load(v_arrayidx7, Int32.self)
            let v_dim8: Int32 = (v_book)
            let v_value40: Int32 = load(v_dim8, Int32.self)
            let v_mul9: Int32 = v_value38 &* v_value40
            let v_add_ptr: Int32 = (v_value36) &+ (Int32(truncatingIfNeeded: v_mul9) &* 4)
            let v_arrayidx10: Int32 = (v_value17) &+ (Int32(truncatingIfNeeded: v_i_0) &* 4)
            store(v_arrayidx10, Int32(v_add_ptr))
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 2
            continue
        case 5: // for.cond11
            let v_dim12: Int32 = (v_book)
            let v_value52: Int32 = load(v_dim12, Int32.self)
            let v_cmp13: Bool = v_i_1 < v_value52
            if v_cmp13 {
                v_j_0 = 0
                block = 6
                continue
            }
            v_retval_0 = 0
            block = 9
            continue
        case 6: // for.cond15
            let v_add: Int32 = v_o_0 &+ v_j_0
            let v_cmp16: Bool = v_add < v_n
            let v_cmp17: Bool = v_j_0 < v_div
            let v_spec_select: Bool = v_cmp16 ? v_cmp17 : false
            if v_spec_select {
                block = 7
                continue
            }
            block = 8
            continue
        case 7: // for.body18
            let v_arrayidx19: Int32 = (v_value17) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
            let v_value65: Int32 = load(v_arrayidx19, Int32.self)
            let v_arrayidx20: Int32 = (v_value65) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
            let v_value67: Float = load(v_arrayidx20, Float.self)
            let v_add21: Int32 = v_o_0 &+ v_j_0
            let v_arrayidx22: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_add21) &* 4)
            let v_value70: Float = load(v_arrayidx22, Float.self)
            let v_add23: Float = v_value70 + v_value67
            store(v_arrayidx22, Float(v_add23))
            v_inc25 = v_j_0 &+ 1
            v_j_0 = v_inc25
            block = 6
            continue
        case 8: // for.inc27
            v_inc28 = v_i_1 &+ 1
            v_add29 = v_o_0 &+ v_div
            (v_i_1, v_o_0) = (v_inc28, v_add29)
            block = 5
            continue
        case 9: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_book_decodevv_add(_ v_book: Int32, _ v_a: Int32, _ v_offset: Int32, _ v_ch: Int32, _ v_b: Int32, _ v_n: Int32) -> Int32 {
    var v_add_ptr: Int32 = 0
    var v_call: Int32 = 0
    var v_chptr_0: Int32 = 0
    var v_chptr_1: Int32 = 0
    var v_div: Int32 = 0
    var v_div2: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_inc18: Int32 = 0
    var v_j_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_spec_select: Int32 = 0
    var v_spec_select16: Int32 = 0
    let v_used_entries: Int32 = (v_book) &+ (8)
    let v_value7: Int32 = load(v_used_entries, Int32.self)
    let v_cmp: Bool = v_value7 > 0
    if v_cmp {
        let v_add: Int32 = v_offset &+ v_n
        v_div = v_add / v_ch
        v_div2 = v_offset / v_ch
        (v_chptr_0, v_i_0) = (0, v_div2)
        loop2: while true {
            let v_cmp3: Bool = v_i_0 < v_div
            if v_cmp3 {
                v_call = watch_decode_packed_entry_number(v_book, v_b)
                let v_cmp4: Bool = v_call == -1
                if v_cmp4 {
                    v_retval_0 = -1
                    break loop2
                } else {
                    let v_valuelist: Int32 = (v_book) &+ (16)
                    let v_value32: Int32 = load(v_valuelist, Int32.self)
                    let v_dim: Int32 = (v_book)
                    let v_value34: Int32 = load(v_dim, Int32.self)
                    let v_mul: Int32 = v_call &* v_value34
                    v_add_ptr = (v_value32) &+ (Int32(truncatingIfNeeded: v_mul) &* 4)
                    (v_j_0, v_chptr_1, v_i_1) = (0, v_chptr_0, v_i_0)
                    loop5: while true {
                        let v_cmp7: Bool = v_i_1 < v_div
                        if v_cmp7 {
                            let v_dim8: Int32 = (v_book)
                            let v_value48: Int32 = load(v_dim8, Int32.self)
                            let v_cmp9: Bool = v_j_0 < v_value48
                            if v_cmp9 {
                                let v_arrayidx: Int32 = (v_add_ptr) &+ (Int32(truncatingIfNeeded: v_j_0) &* 4)
                                let v_value52: Float = load(v_arrayidx, Float.self)
                                let v_inc: Int32 = v_chptr_1 &+ 1
                                let v_arrayidx11: Int32 = (v_a) &+ (Int32(truncatingIfNeeded: v_chptr_1) &* 4)
                                let v_value55: Int32 = load(v_arrayidx11, Int32.self)
                                let v_arrayidx12: Int32 = (v_value55) &+ (Int32(truncatingIfNeeded: v_i_1) &* 4)
                                let v_value57: Float = load(v_arrayidx12, Float.self)
                                let v_add13: Float = v_value57 + v_value52
                                store(v_arrayidx12, Float(v_add13))
                                let v_cmp14: Bool = v_inc == v_ch
                                let v_inc16: Int32 = v_i_1 &+ 1
                                v_spec_select = v_cmp14 ? 0 : v_inc
                                v_spec_select16 = v_cmp14 ? v_inc16 : v_i_1
                                v_inc18 = v_j_0 &+ 1
                                (v_j_0, v_chptr_1, v_i_1) = (v_inc18, v_spec_select, v_spec_select16)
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

@_spi(Port) public func watch_vorbis_book_encode(_ v_book: Int32, _ v_a: Int32, _ v_b: Int32) -> Int32 {
    var v_conv7: Int32 = 0
    var v_retval_0: Int32 = 0
    let v_cmp: Bool = v_a < 0
    if v_cmp {
        v_retval_0 = 0
    } else {
        let v_c: Int32 = (v_book) &+ (12)
        let v_value9: Int32 = load(v_c, Int32.self)
        let v_entries: Int32 = (v_value9) &+ (4)
        let v_value11: Int32 = load(v_entries, Int32.self)
        let v_cmp1: Bool = v_a >= v_value11
        if v_cmp1 {
            v_retval_0 = 0
        } else {
            let v_codelist: Int32 = (v_book) &+ (20)
            let v_value16: Int32 = load(v_codelist, Int32.self)
            let v_arrayidx: Int32 = (v_value16) &+ (Int32(truncatingIfNeeded: v_a) &* 4)
            let v_value18: Int32 = load(v_arrayidx, Int32.self)
            let v_c2: Int32 = (v_book) &+ (12)
            let v_value20: Int32 = load(v_c2, Int32.self)
            let v_lengthlist: Int32 = (v_value20) &+ (8)
            let v_value22: Int32 = load(v_lengthlist, Int32.self)
            let v_arrayidx3: Int32 = (v_value22) &+ (Int32(truncatingIfNeeded: v_a) &* 1)
            let v_value24: Int8 = load(v_arrayidx3, Int8.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value24)
            watch_oggpack_write(v_b, v_value18, v_conv)
            let v_c4: Int32 = (v_book) &+ (12)
            let v_value29: Int32 = load(v_c4, Int32.self)
            let v_lengthlist5: Int32 = (v_value29) &+ (8)
            let v_value31: Int32 = load(v_lengthlist5, Int32.self)
            let v_arrayidx6: Int32 = (v_value31) &+ (Int32(truncatingIfNeeded: v_a) &* 1)
            let v_value33: Int8 = load(v_arrayidx6, Int8.self)
            v_conv7 = Int32(truncatingIfNeeded: v_value33)
            v_retval_0 = v_conv7
        }
    }
    return v_retval_0
}

@_spi(Port) public func watch_vorbis_staticbook_pack(_ v_c: Int32, _ v_opb: Int32) -> Int32 {
    var v_call120: Int32 = 0
    var v_conv38: Int32 = 0
    var v_count_0: Int32 = 0
    var v_count_1: Int32 = 0
    var v_count_2: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_i_5: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc108: Int32 = 0
    var v_inc132: Int32 = 0
    var v_inc48: Int32 = 0
    var v_inc52: Int32 = 0
    var v_inc71: Int32 = 0
    var v_inc87: Int32 = 0
    var v_j_0: Int32 = 0
    var v_mul: Int32 = 0
    var v_quantvals_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var v_value77: Int8 = 0
    var v_value82: Int8 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            watch_oggpack_write(v_opb, 5653314, 24)
            let v_dim: Int32 = (v_c)
            let v_value5: Int32 = load(v_dim, Int32.self)
            watch_oggpack_write(v_opb, v_value5, 16)
            let v_entries: Int32 = (v_c) &+ (4)
            let v_value8: Int32 = load(v_entries, Int32.self)
            watch_oggpack_write(v_opb, v_value8, 24)
            v_i_0 = 1
            block = 1
            continue
        case 1: // for.cond
            let v_entries1: Int32 = (v_c) &+ (4)
            let v_value17: Int32 = load(v_entries1, Int32.self)
            let v_cmp: Bool = v_i_0 < v_value17
            if v_cmp {
                block = 2
                continue
            }
            block = 5
            continue
        case 2: // for.body
            let v_lengthlist: Int32 = (v_c) &+ (8)
            let v_value23: Int32 = load(v_lengthlist, Int32.self)
            let v_sub: Int32 = v_i_0 &- 1
            let v_arrayidx: Int32 = (v_value23) &+ (Int32(truncatingIfNeeded: v_sub) &* 1)
            let v_value26: Int8 = load(v_arrayidx, Int8.self)
            let v_conv: Int32 = Int32(truncatingIfNeeded: v_value26)
            let v_cmp2: Bool = v_conv == 0
            if v_cmp2 {
                block = 5
                continue
            }
            block = 3
            continue
        case 3: // lor.lhs.false
            let v_lengthlist4: Int32 = (v_c) &+ (8)
            let v_value32: Int32 = load(v_lengthlist4, Int32.self)
            let v_arrayidx5: Int32 = (v_value32) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1)
            let v_value34: Int8 = load(v_arrayidx5, Int8.self)
            let v_conv6: Int32 = Int32(truncatingIfNeeded: v_value34)
            let v_lengthlist7: Int32 = (v_c) &+ (8)
            let v_value37: Int32 = load(v_lengthlist7, Int32.self)
            let v_sub8: Int32 = v_i_0 &- 1
            let v_arrayidx9: Int32 = (v_value37) &+ (Int32(truncatingIfNeeded: v_sub8) &* 1)
            let v_value40: Int8 = load(v_arrayidx9, Int8.self)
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
            let v_entries13: Int32 = (v_c) &+ (4)
            let v_value46: Int32 = load(v_entries13, Int32.self)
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
            watch_oggpack_write(v_opb, 1, 1)
            let v_lengthlist19: Int32 = (v_c) &+ (8)
            let v_value55: Int32 = load(v_lengthlist19, Int32.self)
            let v_arrayidx20: Int32 = (v_value55)
            let v_value57: Int8 = load(v_arrayidx20, Int8.self)
            let v_conv21: Int32 = Int32(truncatingIfNeeded: v_value57)
            let v_sub22: Int32 = v_conv21 &- 1
            watch_oggpack_write(v_opb, v_sub22, 5)
            (v_count_0, v_i_1) = (0, 1)
            block = 7
            continue
        case 7: // for.cond23
            let v_entries24: Int32 = (v_c) &+ (4)
            let v_value69: Int32 = load(v_entries24, Int32.self)
            let v_cmp25: Bool = v_i_1 < v_value69
            if v_cmp25 {
                block = 8
                continue
            }
            block = 13
            continue
        case 8: // for.body27
            let v_lengthlist28: Int32 = (v_c) &+ (8)
            let v_value75: Int32 = load(v_lengthlist28, Int32.self)
            let v_arrayidx29: Int32 = (v_value75) &+ (Int32(truncatingIfNeeded: v_i_1) &* 1)
            v_value77 = load(v_arrayidx29, Int8.self)
            let v_lengthlist30: Int32 = (v_c) &+ (8)
            let v_value79: Int32 = load(v_lengthlist30, Int32.self)
            let v_sub31: Int32 = v_i_1 &- 1
            let v_arrayidx32: Int32 = (v_value79) &+ (Int32(truncatingIfNeeded: v_sub31) &* 1)
            v_value82 = load(v_arrayidx32, Int8.self)
            let v_conv33: Int32 = Int32(truncatingIfNeeded: v_value77)
            let v_conv34: Int32 = Int32(truncatingIfNeeded: v_value82)
            let v_cmp35: Bool = v_conv33 > v_conv34
            if v_cmp35 {
                block = 9
                continue
            }
            v_count_2 = v_count_0
            block = 12
            continue
        case 9: // if.then37
            v_conv38 = Int32(truncatingIfNeeded: v_value82)
            (v_j_0, v_count_1) = (v_conv38, v_count_0)
            block = 10
            continue
        case 10: // for.cond39
            let v_conv40: Int32 = Int32(truncatingIfNeeded: v_value77)
            let v_cmp41: Bool = v_j_0 < v_conv40
            if v_cmp41 {
                block = 11
                continue
            }
            v_count_2 = v_count_1
            block = 12
            continue
        case 11: // for.body43
            let v_sub44: Int32 = v_i_1 &- v_count_1
            let v_entries45: Int32 = (v_c) &+ (4)
            let v_value100: Int32 = load(v_entries45, Int32.self)
            let v_sub46: Int32 = v_value100 &- v_count_1
            let v_call: Int32 = watch_ov_ilog(v_sub46)
            watch_oggpack_write(v_opb, v_sub44, v_call)
            v_inc48 = v_j_0 &+ 1
            (v_j_0, v_count_1) = (v_inc48, v_i_1)
            block = 10
            continue
        case 12: // for.inc51
            v_inc52 = v_i_1 &+ 1
            (v_count_0, v_i_1) = (v_count_2, v_inc52)
            block = 7
            continue
        case 13: // for.end53
            let v_sub54: Int32 = v_i_1 &- v_count_0
            let v_entries55: Int32 = (v_c) &+ (4)
            let v_value109: Int32 = load(v_entries55, Int32.self)
            let v_sub56: Int32 = v_value109 &- v_count_0
            let v_call57: Int32 = watch_ov_ilog(v_sub56)
            watch_oggpack_write(v_opb, v_sub54, v_call57)
            block = 28
            continue
        case 14: // if.else
            watch_oggpack_write(v_opb, 0, 1)
            v_i_2 = 0
            block = 15
            continue
        case 15: // for.cond58
            let v_entries59: Int32 = (v_c) &+ (4)
            let v_value122: Int32 = load(v_entries59, Int32.self)
            let v_cmp60: Bool = v_i_2 < v_value122
            if v_cmp60 {
                block = 16
                continue
            }
            block = 18
            continue
        case 16: // for.body62
            let v_lengthlist63: Int32 = (v_c) &+ (8)
            let v_value128: Int32 = load(v_lengthlist63, Int32.self)
            let v_arrayidx64: Int32 = (v_value128) &+ (Int32(truncatingIfNeeded: v_i_2) &* 1)
            let v_value130: Int8 = load(v_arrayidx64, Int8.self)
            let v_conv65: Int32 = Int32(truncatingIfNeeded: v_value130)
            let v_cmp66: Bool = v_conv65 == 0
            if v_cmp66 {
                block = 18
                continue
            }
            block = 17
            continue
        case 17: // for.inc70
            v_inc71 = v_i_2 &+ 1
            v_i_2 = v_inc71
            block = 15
            continue
        case 18: // for.end72
            let v_entries73: Int32 = (v_c) &+ (4)
            let v_value136: Int32 = load(v_entries73, Int32.self)
            let v_cmp74: Bool = v_i_2 == v_value136
            if v_cmp74 {
                block = 19
                continue
            }
            block = 22
            continue
        case 19: // if.then76
            watch_oggpack_write(v_opb, 0, 1)
            v_i_3 = 0
            block = 20
            continue
        case 20: // for.cond77
            let v_entries78: Int32 = (v_c) &+ (4)
            let v_value148: Int32 = load(v_entries78, Int32.self)
            let v_cmp79: Bool = v_i_3 < v_value148
            if v_cmp79 {
                block = 21
                continue
            }
            block = 28
            continue
        case 21: // for.body81
            let v_lengthlist82: Int32 = (v_c) &+ (8)
            let v_value152: Int32 = load(v_lengthlist82, Int32.self)
            let v_arrayidx83: Int32 = (v_value152) &+ (Int32(truncatingIfNeeded: v_i_3) &* 1)
            let v_value154: Int8 = load(v_arrayidx83, Int8.self)
            let v_conv84: Int32 = Int32(truncatingIfNeeded: v_value154)
            let v_sub85: Int32 = v_conv84 &- 1
            watch_oggpack_write(v_opb, v_sub85, 5)
            v_inc87 = v_i_3 &+ 1
            v_i_3 = v_inc87
            block = 20
            continue
        case 22: // if.else89
            watch_oggpack_write(v_opb, 1, 1)
            v_i_4 = 0
            block = 23
            continue
        case 23: // for.cond90
            let v_entries91: Int32 = (v_c) &+ (4)
            let v_value166: Int32 = load(v_entries91, Int32.self)
            let v_cmp92: Bool = v_i_4 < v_value166
            if v_cmp92 {
                block = 24
                continue
            }
            block = 28
            continue
        case 24: // for.body94
            let v_lengthlist95: Int32 = (v_c) &+ (8)
            let v_value171: Int32 = load(v_lengthlist95, Int32.self)
            let v_arrayidx96: Int32 = (v_value171) &+ (Int32(truncatingIfNeeded: v_i_4) &* 1)
            let v_value173: Int8 = load(v_arrayidx96, Int8.self)
            let v_conv97: Int32 = Int32(truncatingIfNeeded: v_value173)
            let v_cmp98: Bool = v_conv97 == 0
            if v_cmp98 {
                block = 25
                continue
            }
            block = 26
            continue
        case 25: // if.then100
            watch_oggpack_write(v_opb, 0, 1)
            block = 27
            continue
        case 26: // if.else101
            watch_oggpack_write(v_opb, 1, 1)
            let v_lengthlist102: Int32 = (v_c) &+ (8)
            let v_value183: Int32 = load(v_lengthlist102, Int32.self)
            let v_arrayidx103: Int32 = (v_value183) &+ (Int32(truncatingIfNeeded: v_i_4) &* 1)
            let v_value185: Int8 = load(v_arrayidx103, Int8.self)
            let v_conv104: Int32 = Int32(truncatingIfNeeded: v_value185)
            let v_sub105: Int32 = v_conv104 &- 1
            watch_oggpack_write(v_opb, v_sub105, 5)
            block = 27
            continue
        case 27: // for.inc107
            v_inc108 = v_i_4 &+ 1
            v_i_4 = v_inc108
            block = 23
            continue
        case 28: // if.end111
            let v_maptype: Int32 = (v_c) &+ (12)
            let v_value192: Int32 = load(v_maptype, Int32.self)
            watch_oggpack_write(v_opb, v_value192, 4)
            let v_maptype112: Int32 = (v_c) &+ (12)
            let v_value195: Int32 = load(v_maptype112, Int32.self)
            switch v_value195 {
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
        case 29: // sw.bb113
            let v_quantlist: Int32 = (v_c) &+ (32)
            let v_value201: Int32 = load(v_quantlist, Int32.self)
            let v_tobool114: Bool = v_value201 != 0
            if v_tobool114 {
                block = 30
                continue
            }
            v_retval_0 = -1
            block = 37
            continue
        case 30: // if.end116
            let v_q_min: Int32 = (v_c) &+ (16)
            let v_value206: Int32 = load(v_q_min, Int32.self)
            watch_oggpack_write(v_opb, v_value206, 32)
            let v_q_delta: Int32 = (v_c) &+ (20)
            let v_value209: Int32 = load(v_q_delta, Int32.self)
            watch_oggpack_write(v_opb, v_value209, 32)
            let v_q_quant: Int32 = (v_c) &+ (24)
            let v_value212: Int32 = load(v_q_quant, Int32.self)
            let v_sub117: Int32 = v_value212 &- 1
            watch_oggpack_write(v_opb, v_sub117, 4)
            let v_q_sequencep: Int32 = (v_c) &+ (28)
            let v_value216: Int32 = load(v_q_sequencep, Int32.self)
            watch_oggpack_write(v_opb, v_value216, 1)
            let v_maptype118: Int32 = (v_c) &+ (12)
            let v_value219: Int32 = load(v_maptype118, Int32.self)
            switch v_value219 {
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
        case 31: // sw.bb119
            v_call120 = watch__book_maptype1_quantvals(v_c)
            v_quantvals_0 = v_call120
            block = 33
            continue
        case 32: // sw.bb121
            let v_entries122: Int32 = (v_c) &+ (4)
            let v_value228: Int32 = load(v_entries122, Int32.self)
            let v_dim123: Int32 = (v_c)
            let v_value230: Int32 = load(v_dim123, Int32.self)
            v_mul = v_value228 &* v_value230
            v_quantvals_0 = v_mul
            block = 33
            continue
        case 33: // sw.epilog
            v_i_5 = 0
            block = 34
            continue
        case 34: // for.cond124
            let v_cmp125: Bool = v_i_5 < v_quantvals_0
            if v_cmp125 {
                block = 35
                continue
            }
            block = 36
            continue
        case 35: // for.body127
            let v_quantlist128: Int32 = (v_c) &+ (32)
            let v_value242: Int32 = load(v_quantlist128, Int32.self)
            let v_arrayidx129: Int32 = (v_value242) &+ (Int32(truncatingIfNeeded: v_i_5) &* 4)
            let v_value244: Int32 = load(v_arrayidx129, Int32.self)
            let v_value245: Int32 = watch_llvm_abs_i32(v_value244, true)
            let v_q_quant130: Int32 = (v_c) &+ (24)
            let v_value248: Int32 = load(v_q_quant130, Int32.self)
            watch_oggpack_write(v_opb, v_value245, v_value248)
            v_inc132 = v_i_5 &+ 1
            v_i_5 = v_inc132
            block = 34
            continue
        case 36: // sw.epilog135
            v_retval_0 = 0
            block = 37
            continue
        case 37: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

@_spi(Port) public func watch_vorbis_staticbook_unpack(_ v_opb: Int32) -> Int32 {
    var v_add64: Int32 = 0
    var v_call: Int32 = 0
    var v_call138: Int32 = 0
    var v_call16: Int32 = 0
    var v_call33: Int32 = 0
    var v_call49: Int32 = 0
    var v_call82: Int32 = 0
    var v_i_0: Int32 = 0
    var v_i_1: Int32 = 0
    var v_i_2: Int32 = 0
    var v_i_3: Int32 = 0
    var v_i_4: Int32 = 0
    var v_inc: Int32 = 0
    var v_inc115: Int32 = 0
    var v_inc116: Int32 = 0
    var v_inc118: Int32 = 0
    var v_inc167: Int32 = 0
    var v_inc59: Int32 = 0
    var v_j_0: Int32 = 0
    var v_length_0: Int32 = 0
    var v_mul143: Int32 = 0
    var v_quantvals_0: Int32 = 0
    var v_retval_0: Int32 = 0
    var block = 0
    while true {
        switch block {
        case 0: // entry
            v_call = watch_calloc(1, 40)
            let v_allocedp: Int32 = (v_call) &+ (36)
            store(v_allocedp, Int32(1))
            let v_call1: Int32 = watch_oggpack_read(v_opb, 24)
            let v_cmp: Bool = v_call1 != 5653314
            if v_cmp {
                block = 38
                continue
            }
            block = 1
            continue
        case 1: // if.end
            let v_call2: Int32 = watch_oggpack_read(v_opb, 16)
            let v_dim: Int32 = (v_call)
            store(v_dim, Int32(v_call2))
            let v_call3: Int32 = watch_oggpack_read(v_opb, 24)
            let v_entries: Int32 = (v_call) &+ (4)
            store(v_entries, Int32(v_call3))
            let v_entries4: Int32 = (v_call) &+ (4)
            let v_value19: Int32 = load(v_entries4, Int32.self)
            let v_cmp5: Bool = v_value19 == -1
            if v_cmp5 {
                block = 38
                continue
            }
            block = 2
            continue
        case 2: // if.end7
            let v_dim8: Int32 = (v_call)
            let v_value24: Int32 = load(v_dim8, Int32.self)
            let v_call9: Int32 = watch_ov_ilog(v_value24)
            let v_entries10: Int32 = (v_call) &+ (4)
            let v_value28: Int32 = load(v_entries10, Int32.self)
            let v_call11: Int32 = watch_ov_ilog(v_value28)
            let v_add: Int32 = v_call9 &+ v_call11
            let v_cmp12: Bool = v_add > 24
            if v_cmp12 {
                block = 38
                continue
            }
            block = 3
            continue
        case 3: // if.end14
            let v_call15: Int32 = watch_oggpack_read(v_opb, 1)
            switch v_call15 {
            case 0:
                block = 4
                continue
            case 1:
                block = 15
                continue
            default:
                block = 38
                continue
            }
        case 4: // sw.bb
            v_call16 = watch_oggpack_read(v_opb, 1)
            let v_entries17: Int32 = (v_call) &+ (4)
            let v_value40: Int32 = load(v_entries17, Int32.self)
            let v_tobool: Bool = v_call16 != 0
            let _: Int64 = v_tobool ? 1 : 0
            let v_cond: Int32 = v_tobool ? 1 : 5
            let v_mul: Int32 = v_value40 &* v_cond
            let v_add18: Int32 = v_mul &+ 7
            let v_shr: Int32 = v_add18 >> 3
            let v_storage: Int32 = (v_opb) &+ (16)
            let v_value48: Int32 = load(v_storage, Int32.self)
            let v_call19: Int32 = watch_oggpack_bytes(v_opb)
            let v_sub: Int32 = v_value48 &- v_call19
            let v_cmp20: Bool = v_shr > v_sub
            if v_cmp20 {
                block = 38
                continue
            }
            block = 5
            continue
        case 5: // if.end22
            let v_entries23: Int32 = (v_call) &+ (4)
            let v_value56: Int32 = load(v_entries23, Int32.self)
            let v_mul24: Int32 = 1 &* v_value56
            let v_call25: Int32 = watch_malloc(v_mul24)
            let v_lengthlist: Int32 = (v_call) &+ (8)
            store(v_lengthlist, Int32(v_call25))
            let v_tobool26: Bool = v_call16 != 0
            if v_tobool26 {
                v_i_0 = 0
                block = 6
                continue
            }
            v_i_1 = 0
            block = 12
            continue
        case 6: // for.cond
            let v_entries28: Int32 = (v_call) &+ (4)
            let v_value70: Int32 = load(v_entries28, Int32.self)
            let v_cmp29: Bool = v_i_0 < v_value70
            if v_cmp29 {
                block = 7
                continue
            }
            block = 26
            continue
        case 7: // for.body
            let v_call30: Int32 = watch_oggpack_read(v_opb, 1)
            let v_tobool31: Bool = v_call30 != 0
            if v_tobool31 {
                block = 8
                continue
            }
            block = 10
            continue
        case 8: // if.then32
            v_call33 = watch_oggpack_read(v_opb, 5)
            let v_cmp34: Bool = v_call33 == -1
            if v_cmp34 {
                block = 38
                continue
            }
            block = 9
            continue
        case 9: // if.end36
            let v_add37: Int32 = v_call33 &+ 1
            let v_conv: Int8 = Int8(truncatingIfNeeded: v_add37)
            let v_lengthlist38: Int32 = (v_call) &+ (8)
            let v_value87: Int32 = load(v_lengthlist38, Int32.self)
            let v_arrayidx: Int32 = (v_value87) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1)
            store(v_arrayidx, Int8(v_conv))
            block = 11
            continue
        case 10: // if.else
            let v_lengthlist39: Int32 = (v_call) &+ (8)
            let v_value92: Int32 = load(v_lengthlist39, Int32.self)
            let v_arrayidx40: Int32 = (v_value92) &+ (Int32(truncatingIfNeeded: v_i_0) &* 1)
            store(v_arrayidx40, Int8(0))
            block = 11
            continue
        case 11: // for.inc
            v_inc = v_i_0 &+ 1
            v_i_0 = v_inc
            block = 6
            continue
        case 12: // for.cond43
            let v_entries44: Int32 = (v_call) &+ (4)
            let v_value101: Int32 = load(v_entries44, Int32.self)
            let v_cmp45: Bool = v_i_1 < v_value101
            if v_cmp45 {
                block = 13
                continue
            }
            block = 26
            continue
        case 13: // for.body47
            v_call49 = watch_oggpack_read(v_opb, 5)
            let v_cmp50: Bool = v_call49 == -1
            if v_cmp50 {
                block = 38
                continue
            }
            block = 14
            continue
        case 14: // if.end53
            let v_add54: Int32 = v_call49 &+ 1
            let v_conv55: Int8 = Int8(truncatingIfNeeded: v_add54)
            let v_lengthlist56: Int32 = (v_call) &+ (8)
            let v_value111: Int32 = load(v_lengthlist56, Int32.self)
            let v_arrayidx57: Int32 = (v_value111) &+ (Int32(truncatingIfNeeded: v_i_1) &* 1)
            store(v_arrayidx57, Int8(v_conv55))
            v_inc59 = v_i_1 &+ 1
            v_i_1 = v_inc59
            block = 12
            continue
        case 15: // sw.bb62
            let v_call63: Int32 = watch_oggpack_read(v_opb, 5)
            v_add64 = v_call63 &+ 1
            let v_cmp65: Bool = v_add64 == 0
            if v_cmp65 {
                block = 38
                continue
            }
            block = 16
            continue
        case 16: // if.end68
            let v_entries69: Int32 = (v_call) &+ (4)
            let v_value121: Int32 = load(v_entries69, Int32.self)
            let v_mul70: Int32 = 1 &* v_value121
            let v_call71: Int32 = watch_malloc(v_mul70)
            let v_lengthlist72: Int32 = (v_call) &+ (8)
            store(v_lengthlist72, Int32(v_call71))
            (v_i_2, v_length_0) = (0, v_add64)
            block = 17
            continue
        case 17: // for.cond73
            let v_entries74: Int32 = (v_call) &+ (4)
            let v_value134: Int32 = load(v_entries74, Int32.self)
            let v_cmp75: Bool = v_i_2 < v_value134
            if v_cmp75 {
                block = 18
                continue
            }
            block = 26
            continue
        case 18: // for.body77
            let v_entries79: Int32 = (v_call) &+ (4)
            let v_value139: Int32 = load(v_entries79, Int32.self)
            let v_sub80: Int32 = v_value139 &- v_i_2
            let v_call81: Int32 = watch_ov_ilog(v_sub80)
            v_call82 = watch_oggpack_read(v_opb, v_call81)
            let v_cmp83: Bool = v_call82 == -1
            let v_cmp87: Bool = v_length_0 > 32
            let v_or_cond: Bool = v_cmp83 ? true : v_cmp87
            if v_or_cond {
                block = 38
                continue
            }
            block = 19
            continue
        case 19: // lor.lhs.false
            let v_entries89: Int32 = (v_call) &+ (4)
            let v_value149: Int32 = load(v_entries89, Int32.self)
            let v_sub90: Int32 = v_value149 &- v_i_2
            let v_cmp91: Bool = v_call82 > v_sub90
            if v_cmp91 {
                block = 38
                continue
            }
            block = 20
            continue
        case 20: // lor.lhs.false93
            let v_cmp94: Bool = v_call82 > 0
            if v_cmp94 {
                block = 21
                continue
            }
            block = 22
            continue
        case 21: // land.lhs.true
            let v_sub96: Int32 = v_call82 &- 1
            let v_sub97: Int32 = v_length_0 &- 1
            let v_shr98: Int32 = v_sub96 >> v_sub97
            let v_cmp99: Bool = v_shr98 > 1
            let v_cmp103: Bool = v_length_0 > 32
            let v_or_cond88: Bool = v_cmp99 ? true : v_cmp103
            if v_or_cond88 {
                block = 38
                continue
            }
            (v_j_0, v_i_3) = (0, v_i_2)
            block = 23
            continue
        case 22: // if.end102
            let v_cmp103_old: Bool = v_length_0 > 32
            if v_cmp103_old {
                block = 38
                continue
            }
            (v_j_0, v_i_3) = (0, v_i_2)
            block = 23
            continue
        case 23: // for.cond107
            let v_cmp108: Bool = v_j_0 < v_call82
            if v_cmp108 {
                block = 24
                continue
            }
            block = 25
            continue
        case 24: // for.body110
            let v_conv111: Int8 = Int8(truncatingIfNeeded: v_length_0)
            let v_lengthlist112: Int32 = (v_call) &+ (8)
            let v_value176: Int32 = load(v_lengthlist112, Int32.self)
            let v_arrayidx113: Int32 = (v_value176) &+ (Int32(truncatingIfNeeded: v_i_3) &* 1)
            store(v_arrayidx113, Int8(v_conv111))
            v_inc115 = v_j_0 &+ 1
            v_inc116 = v_i_3 &+ 1
            (v_j_0, v_i_3) = (v_inc115, v_inc116)
            block = 23
            continue
        case 25: // for.end117
            v_inc118 = v_length_0 &+ 1
            (v_i_2, v_length_0) = (v_i_3, v_inc118)
            block = 17
            continue
        case 26: // sw.epilog
            let v_call120: Int32 = watch_oggpack_read(v_opb, 4)
            let v_maptype: Int32 = (v_call) &+ (12)
            store(v_maptype, Int32(v_call120))
            switch v_call120 {
            case 0:
                v_retval_0 = v_call
                block = 39
                continue
            case 1:
                block = 27
                continue
            case 2:
                block = 27
                continue
            default:
                block = 38
                continue
            }
        case 27: // sw.bb122
            let v_call123: Int32 = watch_oggpack_read(v_opb, 32)
            let v_q_min: Int32 = (v_call) &+ (16)
            store(v_q_min, Int32(v_call123))
            let v_call124: Int32 = watch_oggpack_read(v_opb, 32)
            let v_q_delta: Int32 = (v_call) &+ (20)
            store(v_q_delta, Int32(v_call124))
            let v_call125: Int32 = watch_oggpack_read(v_opb, 4)
            let v_add126: Int32 = v_call125 &+ 1
            let v_q_quant: Int32 = (v_call) &+ (24)
            store(v_q_quant, Int32(v_add126))
            let v_call127: Int32 = watch_oggpack_read(v_opb, 1)
            let v_q_sequencep: Int32 = (v_call) &+ (28)
            store(v_q_sequencep, Int32(v_call127))
            let v_q_sequencep128: Int32 = (v_call) &+ (28)
            let v_value201: Int32 = load(v_q_sequencep128, Int32.self)
            let v_cmp129: Bool = v_value201 == -1
            if v_cmp129 {
                block = 38
                continue
            }
            block = 28
            continue
        case 28: // if.end132
            let v_maptype133: Int32 = (v_call) &+ (12)
            let v_value206: Int32 = load(v_maptype133, Int32.self)
            switch v_value206 {
            case 1:
                block = 29
                continue
            case 2:
                block = 31
                continue
            default:
                v_quantvals_0 = 0
                block = 32
                continue
            }
        case 29: // sw.bb134
            let v_dim135: Int32 = (v_call)
            let v_value212: Int32 = load(v_dim135, Int32.self)
            let v_cmp136: Bool = v_value212 == 0
            if v_cmp136 {
                v_quantvals_0 = 0
                block = 32
                continue
            }
            block = 30
            continue
        case 30: // cond.false
            v_call138 = watch__book_maptype1_quantvals(v_call)
            v_quantvals_0 = v_call138
            block = 32
            continue
        case 31: // sw.bb140
            let v_entries141: Int32 = (v_call) &+ (4)
            let v_value220: Int32 = load(v_entries141, Int32.self)
            let v_dim142: Int32 = (v_call)
            let v_value222: Int32 = load(v_dim142, Int32.self)
            v_mul143 = v_value220 &* v_value222
            v_quantvals_0 = v_mul143
            block = 32
            continue
        case 32: // sw.epilog144
            let v_q_quant145: Int32 = (v_call) &+ (24)
            let v_value227: Int32 = load(v_q_quant145, Int32.self)
            let v_mul146: Int32 = v_quantvals_0 &* v_value227
            let v_add147: Int32 = v_mul146 &+ 7
            let v_shr148: Int32 = v_add147 >> 3
            let v_storage149: Int32 = (v_opb) &+ (16)
            let v_value232: Int32 = load(v_storage149, Int32.self)
            let v_call150: Int32 = watch_oggpack_bytes(v_opb)
            let v_sub151: Int32 = v_value232 &- v_call150
            let v_cmp152: Bool = v_shr148 > v_sub151
            if v_cmp152 {
                block = 38
                continue
            }
            block = 33
            continue
        case 33: // if.end155
            let v_mul156: Int32 = 4 &* v_quantvals_0
            let v_call157: Int32 = watch_malloc(v_mul156)
            let v_quantlist: Int32 = (v_call) &+ (32)
            store(v_quantlist, Int32(v_call157))
            v_i_4 = 0
            block = 34
            continue
        case 34: // for.cond158
            let v_cmp159: Bool = v_i_4 < v_quantvals_0
            if v_cmp159 {
                block = 35
                continue
            }
            block = 36
            continue
        case 35: // for.body161
            let v_q_quant162: Int32 = (v_call) &+ (24)
            let v_value251: Int32 = load(v_q_quant162, Int32.self)
            let v_call163: Int32 = watch_oggpack_read(v_opb, v_value251)
            let v_quantlist164: Int32 = (v_call) &+ (32)
            let v_value254: Int32 = load(v_quantlist164, Int32.self)
            let v_arrayidx165: Int32 = (v_value254) &+ (Int32(truncatingIfNeeded: v_i_4) &* 4)
            store(v_arrayidx165, Int32(v_call163))
            v_inc167 = v_i_4 &+ 1
            v_i_4 = v_inc167
            block = 34
            continue
        case 36: // for.end168
            let v_tobool169: Bool = v_quantvals_0 != 0
            if v_tobool169 {
                block = 37
                continue
            }
            v_retval_0 = v_call
            block = 39
            continue
        case 37: // land.lhs.true170
            let v_quantlist171: Int32 = (v_call) &+ (32)
            let v_value262: Int32 = load(v_quantlist171, Int32.self)
            let v_sub172: Int32 = v_quantvals_0 &- 1
            let v_arrayidx173: Int32 = (v_value262) &+ (Int32(truncatingIfNeeded: v_sub172) &* 4)
            let v_value265: Int32 = load(v_arrayidx173, Int32.self)
            let v_cmp174: Bool = v_value265 == -1
            if v_cmp174 {
                block = 38
                continue
            }
            v_retval_0 = v_call
            block = 39
            continue
        case 38: // _eofout
            watch_vorbis_staticbook_destroy(v_call)
            v_retval_0 = 0
            block = 39
            continue
        case 39: // return
            return v_retval_0
        default: preconditionFailure("Invalid reference block")
        }
    }
}

#endif
