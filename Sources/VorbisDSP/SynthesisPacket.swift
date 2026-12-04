// Adapted from Xiph.Org libvorbis 1.3.7 lib/synthesis.c. See LICENSE.

struct SynthesisModePlan {
    let setup: Int64
    let backend: Int64
    let window: Int64
    let blockSize: Int32
    let mappingType: Int64
    let mappingParameters: Int64
}

extension Kernel {
    func synthesizePacket(_ block: Int64, _ packet: Int64, mappings: Int64,
                          preparedReader: PacketBitReader? = nil) throws -> Int32 {
        let dsp = block == 0 ? 0 : try load(displaced(block, 104), Int64.self)
        let backend = dsp == 0 ? 0 : try load(displaced(dsp, 136), Int64.self)
        let info = dsp == 0 ? 0 : try load(displaced(dsp, 8), Int64.self)
        let setup = info == 0 ? 0 : try load(displaced(info, 48), Int64.self)
        let readerAddress = try displaced(block, 8)
        guard dsp != 0, backend != 0, info != 0, setup != 0 else { return -136 }

        try port__vorbis_block_ripcord(block)
        let bytes = try load(packet, Int64.self)
        let count = Int32(truncatingIfNeeded: try load(displaced(packet, 8), Int64.self))
        var modeSlot: Int? = nil
        let modeInfo: Int64
        let window: Int64
        let cached: SynthesisModePlan?
        do {
            var reader = try preparedReader ?? packetReader(at: bytes, count: Int(count))
            // Publish the cursor before calling the mapping inverse that reads the body.
            defer { bitReaders[readerAddress] = OggReadState(reader: reader) }
            try store(displaced(readerAddress, 32), Int64(count))
            guard reader.read(bits: 1) == 0 else { return -135 }

            let modeBits = Int(try load(displaced(backend, 80), Int32.self))
            guard let bits = reader.read(bits: modeBits), bits != UInt32.max else { return -136 }
            let mode = Int32(bitPattern: bits)
            try store(displaced(block, 76), mode)
            if (0...1).contains(mode) { modeSlot = Int(mode) }
            if let slot = modeSlot, let plan = synthesisModes[slot], plan.setup == setup, plan.backend == backend {
                cached = plan
                modeInfo = 0
                window = plan.window
            } else {
                cached = nil
                modeInfo = try load(displaced(setup, 40 + Int64(mode) * 8), Int64.self)
                guard modeInfo != 0 else { return -136 }
                window = Int64(try load(modeInfo, Int32.self))
            }
            try store(displaced(block, 56), window)
            if window != 0 {
                let previous = reader.read(bits: 1).map(Int64.init) ?? -1
                try store(displaced(block, 48), previous)
                let next = reader.read(bits: 1).map(Int64.init) ?? -1
                try store(displaced(block, 64), next)
                guard next != -1 else { return -136 }
            } else {
                try store(displaced(block, 48), Int64(0))
                try store(displaced(block, 64), Int64(0))
            }
        }

        try store(displaced(block, 88), load(displaced(packet, 32), Int64.self))
        try store(displaced(block, 96), load(displaced(packet, 40), Int64.self))
        try store(displaced(block, 80), Int32(truncatingIfNeeded: load(displaced(packet, 24), Int64.self)))

        let size = try cached?.blockSize ?? Int32(truncatingIfNeeded: load(displaced(setup, scaled(window, 8)), Int64.self))
        try store(displaced(block, 72), size)
        let channels = Int64(try load(displaced(info, 4), Int32.self))
        try allocateSynthesisPlanes(block, channels: channels, size: Int64(size))

        let plan: SynthesisModePlan
        if let cached {
            plan = cached
        } else {
            let mapping = Int64(try load(displaced(modeInfo, 12), Int32.self))
            let type = Int64(try load(displaced(setup, 552 + mapping * 4), Int32.self))
            let parameters = try load(displaced(setup, 808 + mapping * 8), Int64.self)
            plan = SynthesisModePlan(setup: setup, backend: backend, window: window, blockSize: size,
                                     mappingType: type, mappingParameters: parameters)
            // A synthesis setup remains fixed for the lifetime of its backend.
            if let slot = modeSlot, (0...1).contains(window), (64...8192).contains(size), type == 0 {
                synthesisModes[slot] = plan
            }
        }
        if plan.mappingType == 0,
           try synthesizeCheckedMapping(block, plan.mappingParameters, Int64(size), info, setup, backend) {
            return 0
        }
        let handlers = try load(displaced(mappings, plan.mappingType * 8), Int64.self)
        let inverse = try load(displaced(handlers, 32), Int64.self)
        return try dispatch_Int64_Int64_Int32(inverse, block, plan.mappingParameters)
    }

    private func allocateSynthesisPlanes(_ block: Int64, channels: Int64, size: Int64) throws {
        let planeBytes = size * 4
        let pointerBytes = channels * 8
        let top = try load(displaced(block, 120), Int64.self)
        let capacity = try load(displaced(block, 128), Int64.self)
        // Combine the allocations when the block already has enough reusable space.
        if (1...255).contains(channels), (64...8192).contains(size), size.isMultiple(of: 2),
           top >= 0, capacity >= top, pointerBytes + channels * planeBytes <= capacity - top {
            let planes = try port__vorbis_block_alloc(block, pointerBytes + channels * planeBytes)
            try store(block, planes)
            try bindSynthesisPlaneOffsets(at: planes, channels: Int(channels), planeBytes: planeBytes)
        } else {
            let planes = try port__vorbis_block_alloc(block, pointerBytes)
            try store(block, planes)
            for channel in 0..<max(0, channels) {
                let samples = try port__vorbis_block_alloc(block, planeBytes)
                try store(displaced(planes, channel * 8), samples)
            }
        }
    }
}
