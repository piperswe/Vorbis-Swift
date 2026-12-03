// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
let functionRelocations: [(Int, Int64)] = [
    (25512, -110),
    (25520, -109),
    (25528, -105),
    (25536, -106),
    (25544, -107),
    (25552, -108),
    (25560, -116),
    (25568, -117),
    (25576, -115),
    (25584, -111),
    (25592, -112),
    (25600, -113),
    (25608, -114),
    (25656, -124),
    (25664, -125),
    (25672, -122),
    (25680, -121),
    (25688, -123),
    (25704, -136),
    (25712, -134),
    (25720, -131),
    (25728, -132),
    (25752, -133),
    (25760, -135),
    (25768, -136),
    (25776, -134),
    (25784, -131),
    (25792, -132),
    (25800, -137),
    (25808, -138),
    (25816, -139),
    (25824, -135),
    (25832, -136),
    (25840, -134),
    (25848, -131),
    (25856, -132),
    (25864, -140),
    (25872, -141),
    (25880, -142),
    (591472, -118),
    (591480, -101),
    (591488, -104),
    (591496, -119),
    (591512, -118),
    (591520, -101),
    (591528, -104),
    (591536, -119),
]

extension Kernel {
    func dispatch_Int64_Int32(_ function: Int64, _ a0: Int64) throws -> Int32 {
        switch function {
        case -104: return try port_fclose(a0)
        case -121: return try port_mapping0_forward(a0)
        case -3: return try port_fclose(a0)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64(_ function: Int64, _ a0: Int64) throws -> Int64 {
        switch function {
        case -119: return try port_ftell(a0)
        case -4: return try port_ftell(a0)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Void(_ function: Int64, _ a0: Int64) throws -> Void {
        switch function {
        case -105: return try port_floor0_free_info(a0)
        case -106: return try port_floor0_free_look(a0)
        case -111: return try port_floor1_free_info(a0)
        case -112: return try port_floor1_free_look(a0)
        case -122: return try port_mapping0_free_info(a0)
        case -131: return try port_res0_free_info(a0)
        case -132: return try port_res0_free_look(a0)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Double_Int32(_ function: Int64, _ a0: Int64, _ a1: Double) throws -> Int32 {
        switch function {
        case -129: return try port_ov_time_seek(a0, a1)
        case -130: return try port_ov_time_seek_page(a0, a1)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int32(_ function: Int64, _ a0: Int64, _ a1: Int64) throws -> Int32 {
        switch function {
        case -102: return try port_apsort(a0, a1)
        case -103: return try port_comp(a0, a1)
        case -120: return try port_icomp(a0, a1)
        case -123: return try port_mapping0_inverse(a0, a1)
        case -126: return try port_ov_pcm_seek(a0, a1)
        case -127: return try port_ov_pcm_seek_page(a0, a1)
        case -128: return try port_ov_raw_seek(a0, a1)
        case -143: return try port_sort32a(a0, a1)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64(_ function: Int64, _ a0: Int64, _ a1: Int64) throws -> Int64 {
        switch function {
        case -107: return try port_floor0_inverse1(a0, a1)
        case -109: return try port_floor0_look(a0, a1)
        case -110: return try port_floor0_unpack(a0, a1)
        case -113: return try port_floor1_inverse1(a0, a1)
        case -115: return try port_floor1_look(a0, a1)
        case -117: return try port_floor1_unpack(a0, a1)
        case -125: return try port_mapping0_unpack(a0, a1)
        case -134: return try port_res0_look(a0, a1)
        case -136: return try port_res0_unpack(a0, a1)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Void(_ function: Int64, _ a0: Int64, _ a1: Int64) throws -> Void {
        switch function {
        case -116: return try port_floor1_pack(a0, a1)
        case -135: return try port_res0_pack(a0, a1)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int32_Int32(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int32) throws -> Int32 {
        switch function {
        case -101: return try port__fseek64_wrap(a0, a1, a2)
        case -2: return try port_fseek(a0, a1, a2)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int32_Int64_Int32(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int32, _ a3: Int64) throws -> Int32 {
        switch function {
        case -100: return try encodeResiduePartition(a0, a1, a2, a3)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Void(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64) throws -> Void {
        switch function {
        case -124: return try port_mapping0_pack(a0, a1, a2)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Int32_Int64(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64, _ a3: Int32) throws -> Int64 {
        switch function {
        case -144: return try port_vorbis_book_decodev_add(a0, a1, a2, a3)
        case -145: return try port_vorbis_book_decodevs_add(a0, a1, a2, a3)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Int64_Int32(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64, _ a3: Int64) throws -> Int32 {
        switch function {
        case -108: return try port_floor0_inverse2(a0, a1, a2, a3)
        case -114: return try port_floor1_inverse2(a0, a1, a2, a3)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Int64_Int64(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64, _ a3: Int64) throws -> Int64 {
        switch function {
        case -118: return try port_fread(a0, a1, a2, a3)
        case -1: return try port_fread(a0, a1, a2, a3)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Int64_Void(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64, _ a3: Int64) throws -> Void {
        switch function {
        case -5: return try filterSamples(a0, a1, a2, a3)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Int64_Int32_Int32(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64, _ a3: Int64, _ a4: Int32) throws -> Int32 {
        switch function {
        case -133: return try port_res0_inverse(a0, a1, a2, a3, a4)
        case -139: return try port_res1_inverse(a0, a1, a2, a3, a4)
        case -142: return try inverseInterleavedResidue(a0, a1, a2, a3, a4)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Int64_Int32_Int64(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64, _ a3: Int64, _ a4: Int32) throws -> Int64 {
        switch function {
        case -137: return try port_res1_class(a0, a1, a2, a3, a4)
        case -140: return try port_res2_class(a0, a1, a2, a3, a4)
        default: throw KernelFault.invalidDispatch
        }
    }

    func dispatch_Int64_Int64_Int64_Int64_Int64_Int32_Int64_Int32_Int32(_ function: Int64, _ a0: Int64, _ a1: Int64, _ a2: Int64, _ a3: Int64, _ a4: Int64, _ a5: Int32, _ a6: Int64, _ a7: Int32) throws -> Int32 {
        switch function {
        case -138: return try port_res1_forward(a0, a1, a2, a3, a4, a5, a6, a7)
        case -141: return try port_res2_forward(a0, a1, a2, a3, a4, a5, a6, a7)
        default: throw KernelFault.invalidDispatch
        }
    }

}
