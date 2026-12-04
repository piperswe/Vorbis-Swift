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
        try synthesizePacket(v_vb, v_op, mappings: (tableBase + 25944))
    }

    func synthesizePacketWithReader(_ v_vb: Int64, _ v_op: Int64, _ reader: PacketBitReader?) throws -> Int32 {
        try synthesizePacket(v_vb, v_op, mappings: (tableBase + 25944), preparedReader: reader)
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
