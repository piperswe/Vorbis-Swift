// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
// Reference unit: lib/synthesis.c
extension Kernel {
    @_spi(Port) public func port_vorbis_packet_blocksize(_ v_vi: Int64, _ v_op: Int64) throws -> Int64 {
        var v_conv9: Int32 = 0
        var v_opb: Int64 = 0
        var v_retval_0: Int64 = 0
        var v_value4: Int64 = 0
        var v_value53: Int64 = 0
        var stack: [Int64] = []
        defer { for allocation in stack { release(allocation) } }
        v_opb = try allocate(scaled(Int64(1), 40))
        stack.append(v_opb)
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value4 = try load(v_codec_setup, Int64.self)
        let v_cmp: Bool = v_value4 == 0
        if v_cmp {
            v_retval_0 = -129
        } else {
            let v_modes: Int64 = try displaced(v_value4, 16)
            let v_value11: Int32 = try load(v_modes, Int32.self)
            let v_cmp1: Bool = v_value11 <= 0
            if v_cmp1 {
                v_retval_0 = -129
            } else {
                let v_packet: Int64 = try displaced(v_op, 0)
                let v_value16: Int64 = try load(v_packet, Int64.self)
                let v_bytes: Int64 = try displaced(v_op, 8)
                let v_value18: Int64 = try load(v_bytes, Int64.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value18)
                try port_oggpack_readinit(v_opb, v_value16, v_conv)
                let v_call: Int64 = try port_oggpack_read(v_opb, 1)
                let v_cmp2: Bool = v_call != 0
                if v_cmp2 {
                    v_retval_0 = -135
                } else {
                    let v_modes6: Int64 = try displaced(v_value4, 16)
                    let v_value28: Int32 = try load(v_modes6, Int32.self)
                    let v_sub: Int32 = v_value28 &- 1
                    let v_call7: Int32 = try port_ov_ilog(v_sub)
                    let v_call8: Int64 = try port_oggpack_read(v_opb, v_call7)
                    v_conv9 = Int32(truncatingIfNeeded: v_call8)
                    let v_cmp10: Bool = v_conv9 == -1
                    if v_cmp10 {
                        v_retval_0 = -136
                    } else {
                        let v_mode_param: Int64 = try displaced(v_value4, 40)
                        let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv9)
                        let v_arrayidx: Int64 = try displaced(v_mode_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                        let v_value40: Int64 = try load(v_arrayidx, Int64.self)
                        let v_tobool: Bool = v_value40 != 0
                        if v_tobool {
                            let v_blocksizes: Int64 = try displaced(v_value4, 0)
                            let v_mode_param15: Int64 = try displaced(v_value4, 40)
                            let v_idxprom16: Int64 = Int64(truncatingIfNeeded: v_conv9)
                            let v_arrayidx17: Int64 = try displaced(v_mode_param15, addOffset(0, scaled(Int64(v_idxprom16), 8)))
                            let v_value48: Int64 = try load(v_arrayidx17, Int64.self)
                            let v_blockflag: Int64 = try displaced(v_value48, 0)
                            let v_value50: Int32 = try load(v_blockflag, Int32.self)
                            let v_idxprom18: Int64 = Int64(truncatingIfNeeded: v_value50)
                            let v_arrayidx19: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_idxprom18), 8)))
                            v_value53 = try load(v_arrayidx19, Int64.self)
                            v_retval_0 = v_value53
                        } else {
                            v_retval_0 = -136
                        }
                    }
                }
            }
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_synthesis(_ v_vb: Int64, _ v_op: Int64) throws -> Int32 {
        var v_call92: Int32 = 0
        var v_cond: Int64 = 0
        var v_cond12: Int64 = 0
        var v_cond17: Int64 = 0
        var v_cond23: Int64 = 0
        var v_cond6: Int64 = 0
        var v_conv36: Int32 = 0
        var v_i_0: Int32 = 0
        var v_inc: Int32 = 0
        var v_retval_0: Int32 = 0
        var v_value16: Int64 = 0
        var v_value24: Int64 = 0
        var v_value32: Int64 = 0
        var v_value8: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_tobool: Bool = v_vb != 0
                if v_tobool {
                    block = 1
                    continue
                }
                v_cond = 0
                block = 2
                continue
            case 1: // cond.true
                let v_vd1: Int64 = try displaced(v_vb, 104)
                v_value8 = try load(v_vd1, Int64.self)
                v_cond = v_value8
                block = 2
                continue
            case 2: // cond.end
                let v_tobool2: Bool = v_cond != 0
                if v_tobool2 {
                    block = 3
                    continue
                }
                v_cond6 = 0
                block = 4
                continue
            case 3: // cond.true3
                let v_backend_state: Int64 = try displaced(v_cond, 136)
                v_value16 = try load(v_backend_state, Int64.self)
                v_cond6 = v_value16
                block = 4
                continue
            case 4: // cond.end5
                let v_tobool7: Bool = v_cond != 0
                if v_tobool7 {
                    block = 5
                    continue
                }
                v_cond12 = 0
                block = 6
                continue
            case 5: // cond.true8
                let v_vi9: Int64 = try displaced(v_cond, 8)
                v_value24 = try load(v_vi9, Int64.self)
                v_cond12 = v_value24
                block = 6
                continue
            case 6: // cond.end11
                let v_tobool13: Bool = v_cond12 != 0
                if v_tobool13 {
                    block = 7
                    continue
                }
                v_cond17 = 0
                block = 8
                continue
            case 7: // cond.true14
                let v_codec_setup: Int64 = try displaced(v_cond12, 48)
                v_value32 = try load(v_codec_setup, Int64.self)
                v_cond17 = v_value32
                block = 8
                continue
            case 8: // cond.end16
                let v_tobool18: Bool = v_vb != 0
                let v_opb20: Int64 = try displaced(v_vb, 8)
                v_cond23 = v_tobool18 ? v_opb20 : 0
                let v_tobool24: Bool = v_cond != 0
                let v_tobool25: Bool = v_cond6 != 0
                let v_or_cond: Bool = v_tobool24 ? v_tobool25 : false
                let v_tobool27: Bool = v_cond12 != 0
                let v_or_cond56: Bool = v_or_cond && v_tobool27
                let v_tobool29: Bool = v_cond17 != 0
                let v_or_cond57: Bool = v_or_cond56 ? v_tobool29 : false
                let v_tobool31: Bool = v_cond23 != 0
                let v_or_cond58: Bool = v_or_cond57 ? v_tobool31 : false
                if v_or_cond58 {
                    block = 9
                    continue
                }
                v_retval_0 = -136
                block = 19
                continue
            case 9: // if.end
                try port__vorbis_block_ripcord(v_vb)
                let v_packet: Int64 = try displaced(v_op, 0)
                let v_value53: Int64 = try load(v_packet, Int64.self)
                let v_bytes: Int64 = try displaced(v_op, 8)
                let v_value55: Int64 = try load(v_bytes, Int64.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value55)
                try port_oggpack_readinit(v_cond23, v_value53, v_conv)
                let v_call: Int64 = try port_oggpack_read(v_cond23, 1)
                let v_cmp: Bool = v_call != 0
                if v_cmp {
                    v_retval_0 = -135
                    block = 19
                    continue
                }
                block = 10
                continue
            case 10: // if.end34
                let v_modebits: Int64 = try displaced(v_cond6, 80)
                let v_value65: Int32 = try load(v_modebits, Int32.self)
                let v_call35: Int64 = try port_oggpack_read(v_cond23, v_value65)
                v_conv36 = Int32(truncatingIfNeeded: v_call35)
                let v_cmp37: Bool = v_conv36 == -1
                if v_cmp37 {
                    v_retval_0 = -136
                    block = 19
                    continue
                }
                block = 11
                continue
            case 11: // if.end40
                let v_mode41: Int64 = try displaced(v_vb, 76)
                try store(v_mode41, Int32(v_conv36))
                let v_mode_param: Int64 = try displaced(v_cond17, 40)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv36)
                let v_arrayidx: Int64 = try displaced(v_mode_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value76: Int64 = try load(v_arrayidx, Int64.self)
                let v_tobool42: Bool = v_value76 != 0
                if v_tobool42 {
                    block = 12
                    continue
                }
                v_retval_0 = -136
                block = 19
                continue
            case 12: // if.end44
                let v_mode_param45: Int64 = try displaced(v_cond17, 40)
                let v_idxprom46: Int64 = Int64(truncatingIfNeeded: v_conv36)
                let v_arrayidx47: Int64 = try displaced(v_mode_param45, addOffset(0, scaled(Int64(v_idxprom46), 8)))
                let v_value83: Int64 = try load(v_arrayidx47, Int64.self)
                let v_blockflag: Int64 = try displaced(v_value83, 0)
                let v_value85: Int32 = try load(v_blockflag, Int32.self)
                let v_conv48: Int64 = Int64(truncatingIfNeeded: v_value85)
                let v_W: Int64 = try displaced(v_vb, 56)
                try store(v_W, Int64(v_conv48))
                let v_W49: Int64 = try displaced(v_vb, 56)
                let v_value90: Int64 = try load(v_W49, Int64.self)
                let v_tobool50: Bool = v_value90 != 0
                if v_tobool50 {
                    block = 13
                    continue
                }
                block = 14
                continue
            case 13: // if.then51
                let v_call52: Int64 = try port_oggpack_read(v_cond23, 1)
                let v_lW: Int64 = try displaced(v_vb, 48)
                try store(v_lW, Int64(v_call52))
                let v_call53: Int64 = try port_oggpack_read(v_cond23, 1)
                let v_nW: Int64 = try displaced(v_vb, 64)
                try store(v_nW, Int64(v_call53))
                let v_nW54: Int64 = try displaced(v_vb, 64)
                let v_value102: Int64 = try load(v_nW54, Int64.self)
                let v_cmp55: Bool = v_value102 == -1
                if v_cmp55 {
                    v_retval_0 = -136
                    block = 19
                    continue
                }
                block = 15
                continue
            case 14: // if.else
                let v_lW59: Int64 = try displaced(v_vb, 48)
                try store(v_lW59, Int64(0))
                let v_nW60: Int64 = try displaced(v_vb, 64)
                try store(v_nW60, Int64(0))
                block = 15
                continue
            case 15: // if.end61
                let v_granulepos: Int64 = try displaced(v_op, 32)
                let v_value112: Int64 = try load(v_granulepos, Int64.self)
                let v_granulepos62: Int64 = try displaced(v_vb, 88)
                try store(v_granulepos62, Int64(v_value112))
                let v_packetno: Int64 = try displaced(v_op, 40)
                let v_value116: Int64 = try load(v_packetno, Int64.self)
                let v_sequence: Int64 = try displaced(v_vb, 96)
                try store(v_sequence, Int64(v_value116))
                let v_e_o_s: Int64 = try displaced(v_op, 24)
                let v_value120: Int64 = try load(v_e_o_s, Int64.self)
                let v_conv63: Int32 = Int32(truncatingIfNeeded: v_value120)
                let v_eofflag: Int64 = try displaced(v_vb, 80)
                try store(v_eofflag, Int32(v_conv63))
                let v_blocksizes: Int64 = try displaced(v_cond17, 0)
                let v_W64: Int64 = try displaced(v_vb, 56)
                let v_value126: Int64 = try load(v_W64, Int64.self)
                let v_arrayidx65: Int64 = try displaced(v_blocksizes, addOffset(0, scaled(Int64(v_value126), 8)))
                let v_value128: Int64 = try load(v_arrayidx65, Int64.self)
                let v_conv66: Int32 = Int32(truncatingIfNeeded: v_value128)
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                try store(v_pcmend, Int32(v_conv66))
                let v_channels: Int64 = try displaced(v_cond12, 4)
                let v_value133: Int32 = try load(v_channels, Int32.self)
                let v_conv67: Int64 = Int64(truncatingIfNeeded: v_value133)
                let v_mul: Int64 = 8 &* v_conv67
                let v_call68: Int64 = try port__vorbis_block_alloc(v_vb, v_mul)
                let v_pcm: Int64 = try displaced(v_vb, 0)
                try store(v_pcm, Int64(v_call68))
                v_i_0 = 0
                block = 16
                continue
            case 16: // for.cond
                let v_channels69: Int64 = try displaced(v_cond12, 4)
                let v_value146: Int32 = try load(v_channels69, Int32.self)
                let v_cmp70: Bool = v_i_0 < v_value146
                if v_cmp70 {
                    block = 17
                    continue
                }
                block = 18
                continue
            case 17: // for.body
                let v_pcmend72: Int64 = try displaced(v_vb, 72)
                let v_value151: Int32 = try load(v_pcmend72, Int32.self)
                let v_conv73: Int64 = Int64(truncatingIfNeeded: v_value151)
                let v_mul74: Int64 = v_conv73 &* 4
                let v_call75: Int64 = try port__vorbis_block_alloc(v_vb, v_mul74)
                let v_pcm76: Int64 = try displaced(v_vb, 0)
                let v_value156: Int64 = try load(v_pcm76, Int64.self)
                let v_idxprom77: Int64 = Int64(truncatingIfNeeded: v_i_0)
                let v_arrayidx78: Int64 = try displaced(v_value156, addOffset(0, scaled(Int64(v_idxprom77), 8)))
                try store(v_arrayidx78, Int64(v_call75))
                v_inc = v_i_0 &+ 1
                v_i_0 = v_inc
                block = 16
                continue
            case 18: // for.end
                let v_map_type: Int64 = try displaced(v_cond17, 552)
                let v_mode_param79: Int64 = try displaced(v_cond17, 40)
                let v_idxprom80: Int64 = Int64(truncatingIfNeeded: v_conv36)
                let v_arrayidx81: Int64 = try displaced(v_mode_param79, addOffset(0, scaled(Int64(v_idxprom80), 8)))
                let v_value165: Int64 = try load(v_arrayidx81, Int64.self)
                let v_mapping: Int64 = try displaced(v_value165, 12)
                let v_value167: Int32 = try load(v_mapping, Int32.self)
                let v_idxprom82: Int64 = Int64(truncatingIfNeeded: v_value167)
                let v_arrayidx83: Int64 = try displaced(v_map_type, addOffset(0, scaled(Int64(v_idxprom82), 4)))
                let v_value170: Int32 = try load(v_arrayidx83, Int32.self)
                let v_idxprom84: Int64 = Int64(truncatingIfNeeded: v_value170)
                let v_arrayidx85: Int64 = try displaced((tableBase + 25944), addOffset(0, scaled(Int64(v_idxprom84), 8)))
                let v_value173: Int64 = try load(v_arrayidx85, Int64.self)
                let v_inverse: Int64 = try displaced(v_value173, 32)
                let v_value175: Int64 = try load(v_inverse, Int64.self)
                let v_map_param: Int64 = try displaced(v_cond17, 808)
                let v_mode_param86: Int64 = try displaced(v_cond17, 40)
                let v_idxprom87: Int64 = Int64(truncatingIfNeeded: v_conv36)
                let v_arrayidx88: Int64 = try displaced(v_mode_param86, addOffset(0, scaled(Int64(v_idxprom87), 8)))
                let v_value180: Int64 = try load(v_arrayidx88, Int64.self)
                let v_mapping89: Int64 = try displaced(v_value180, 12)
                let v_value182: Int32 = try load(v_mapping89, Int32.self)
                let v_idxprom90: Int64 = Int64(truncatingIfNeeded: v_value182)
                let v_arrayidx91: Int64 = try displaced(v_map_param, addOffset(0, scaled(Int64(v_idxprom90), 8)))
                let v_value185: Int64 = try load(v_arrayidx91, Int64.self)
                v_call92 = try dispatch_Int64_Int64_Int32(v_value175, v_vb, v_value185)
                v_retval_0 = v_call92
                block = 19
                continue
            case 19: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }

    @_spi(Port) public func port_vorbis_synthesis_halfrate(_ v_vi: Int64, _ v_flag: Int32) throws -> Int32 {
        var v_retval_0: Int32 = 0
        var v_value3: Int64 = 0
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        v_value3 = try load(v_codec_setup, Int64.self)
        let v_blocksizes: Int64 = try displaced(v_value3, 0)
        let v_arrayidx: Int64 = try displaced(v_blocksizes, 0)
        let v_value6: Int64 = try load(v_arrayidx, Int64.self)
        let v_cmp: Bool = v_value6 <= 64
        let v_tobool: Bool = v_flag != 0
        let v_or_cond: Bool = v_cmp && v_tobool
        if v_or_cond {
            v_retval_0 = -1
        } else {
            let v_tobool1: Bool = v_flag != 0
            let _: Int64 = v_tobool1 ? 1 : 0
            let v_cond: Int32 = v_tobool1 ? 1 : 0
            let v_halfrate_flag: Int64 = try displaced(v_value3, 5776)
            try store(v_halfrate_flag, Int32(v_cond))
            v_retval_0 = 0
        }
        return v_retval_0
    }

    @_spi(Port) public func port_vorbis_synthesis_halfrate_p(_ v_vi: Int64) throws -> Int32 {
        let v_codec_setup: Int64 = try displaced(v_vi, 48)
        let v_value2: Int64 = try load(v_codec_setup, Int64.self)
        let v_halfrate_flag: Int64 = try displaced(v_value2, 5776)
        let v_value4: Int32 = try load(v_halfrate_flag, Int32.self)
        return v_value4
    }

    @_spi(Port) public func port_vorbis_synthesis_trackonly(_ v_vb: Int64, _ v_op: Int64) throws -> Int32 {
        var v_conv6: Int32 = 0
        var v_opb3: Int64 = 0
        var v_retval_0: Int32 = 0
        var v_value5: Int64 = 0
        var v_value9: Int64 = 0
        var block = 0
        while true {
            switch block {
            case 0: // entry
                let v_vd1: Int64 = try displaced(v_vb, 104)
                let v_value3: Int64 = try load(v_vd1, Int64.self)
                let v_backend_state: Int64 = try displaced(v_value3, 136)
                v_value5 = try load(v_backend_state, Int64.self)
                let v_vi2: Int64 = try displaced(v_value3, 8)
                let v_value7: Int64 = try load(v_vi2, Int64.self)
                let v_codec_setup: Int64 = try displaced(v_value7, 48)
                v_value9 = try load(v_codec_setup, Int64.self)
                v_opb3 = try displaced(v_vb, 8)
                try port__vorbis_block_ripcord(v_vb)
                let v_packet: Int64 = try displaced(v_op, 0)
                let v_value14: Int64 = try load(v_packet, Int64.self)
                let v_bytes: Int64 = try displaced(v_op, 8)
                let v_value16: Int64 = try load(v_bytes, Int64.self)
                let v_conv: Int32 = Int32(truncatingIfNeeded: v_value16)
                try port_oggpack_readinit(v_opb3, v_value14, v_conv)
                let v_call: Int64 = try port_oggpack_read(v_opb3, 1)
                let v_cmp: Bool = v_call != 0
                if v_cmp {
                    v_retval_0 = -135
                    block = 7
                    continue
                }
                block = 1
                continue
            case 1: // if.end
                let v_modebits: Int64 = try displaced(v_value5, 80)
                let v_value28: Int32 = try load(v_modebits, Int32.self)
                let v_call5: Int64 = try port_oggpack_read(v_opb3, v_value28)
                v_conv6 = Int32(truncatingIfNeeded: v_call5)
                let v_cmp7: Bool = v_conv6 == -1
                if v_cmp7 {
                    v_retval_0 = -136
                    block = 7
                    continue
                }
                block = 2
                continue
            case 2: // if.end10
                let v_mode11: Int64 = try displaced(v_vb, 76)
                try store(v_mode11, Int32(v_conv6))
                let v_mode_param: Int64 = try displaced(v_value9, 40)
                let v_idxprom: Int64 = Int64(truncatingIfNeeded: v_conv6)
                let v_arrayidx: Int64 = try displaced(v_mode_param, addOffset(0, scaled(Int64(v_idxprom), 8)))
                let v_value39: Int64 = try load(v_arrayidx, Int64.self)
                let v_tobool: Bool = v_value39 != 0
                if v_tobool {
                    block = 3
                    continue
                }
                v_retval_0 = -136
                block = 7
                continue
            case 3: // if.end13
                let v_mode_param14: Int64 = try displaced(v_value9, 40)
                let v_idxprom15: Int64 = Int64(truncatingIfNeeded: v_conv6)
                let v_arrayidx16: Int64 = try displaced(v_mode_param14, addOffset(0, scaled(Int64(v_idxprom15), 8)))
                let v_value46: Int64 = try load(v_arrayidx16, Int64.self)
                let v_blockflag: Int64 = try displaced(v_value46, 0)
                let v_value48: Int32 = try load(v_blockflag, Int32.self)
                let v_conv17: Int64 = Int64(truncatingIfNeeded: v_value48)
                let v_W: Int64 = try displaced(v_vb, 56)
                try store(v_W, Int64(v_conv17))
                let v_W18: Int64 = try displaced(v_vb, 56)
                let v_value53: Int64 = try load(v_W18, Int64.self)
                let v_tobool19: Bool = v_value53 != 0
                if v_tobool19 {
                    block = 4
                    continue
                }
                block = 5
                continue
            case 4: // if.then20
                let v_call21: Int64 = try port_oggpack_read(v_opb3, 1)
                let v_lW: Int64 = try displaced(v_vb, 48)
                try store(v_lW, Int64(v_call21))
                let v_call22: Int64 = try port_oggpack_read(v_opb3, 1)
                let v_nW: Int64 = try displaced(v_vb, 64)
                try store(v_nW, Int64(v_call22))
                let v_nW23: Int64 = try displaced(v_vb, 64)
                let v_value65: Int64 = try load(v_nW23, Int64.self)
                let v_cmp24: Bool = v_value65 == -1
                if v_cmp24 {
                    v_retval_0 = -136
                    block = 7
                    continue
                }
                block = 6
                continue
            case 5: // if.else
                let v_lW28: Int64 = try displaced(v_vb, 48)
                try store(v_lW28, Int64(0))
                let v_nW29: Int64 = try displaced(v_vb, 64)
                try store(v_nW29, Int64(0))
                block = 6
                continue
            case 6: // if.end30
                let v_granulepos: Int64 = try displaced(v_op, 32)
                let v_value75: Int64 = try load(v_granulepos, Int64.self)
                let v_granulepos31: Int64 = try displaced(v_vb, 88)
                try store(v_granulepos31, Int64(v_value75))
                let v_packetno: Int64 = try displaced(v_op, 40)
                let v_value79: Int64 = try load(v_packetno, Int64.self)
                let v_sequence: Int64 = try displaced(v_vb, 96)
                try store(v_sequence, Int64(v_value79))
                let v_e_o_s: Int64 = try displaced(v_op, 24)
                let v_value83: Int64 = try load(v_e_o_s, Int64.self)
                let v_conv32: Int32 = Int32(truncatingIfNeeded: v_value83)
                let v_eofflag: Int64 = try displaced(v_vb, 80)
                try store(v_eofflag, Int32(v_conv32))
                let v_pcmend: Int64 = try displaced(v_vb, 72)
                try store(v_pcmend, Int32(0))
                let v_pcm: Int64 = try displaced(v_vb, 0)
                try store(v_pcm, Int64(0))
                v_retval_0 = 0
                block = 7
                continue
            case 7: // return
                return v_retval_0
            default: throw KernelFault.invalidReferenceState
            }
        }
    }
}
