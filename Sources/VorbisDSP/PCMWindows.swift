// Adapted from Xiph.Org libvorbis 1.3.7 lib/block.c and lib/floor1.c. See LICENSE.

extension Kernel {
    func advanceSteadySynthesis(_ state: Int64, block: Int64) throws -> Bool {
        guard block != 0,
              try load(block + 88, Int64.self) == -1,
              try load(block + 80, Int32.self) == 0,
              try load(block, Int64.self) != 0 else { return false }
        let sequence = try load(block + 96, Int64.self)
        let previousSequence = try load(state + 96, Int64.self)
        let returned = try load(state + 40, Int32.self)
        let mode = try load(block + 56, Int64.self)
        guard previousSequence != -1, previousSequence &+ 1 == sequence,
              returned >= 0, try load(state + 36, Int32.self) == returned,
              (0...1).contains(mode), try load(state + 64, Int64.self) == mode else { return false }

        let info = try load(state + 8, Int64.self)
        let setup = try load(info + 48, Int64.self)
        let backend = try load(state + 136, Int64.self)
        guard try load(setup + 5776, Int32.self) == 0 else { return false }
        let smallBlock = try load(setup, Int64.self)
        let largeBlock = try load(setup + 8, Int64.self)
        guard smallBlock >= 64, largeBlock >= smallBlock, largeBlock <= 8192,
              smallBlock.isMultiple(of: 4), largeBlock.isMultiple(of: 4) else { return false }
        let short = Int32(smallBlock / 2)
        let long = Int32(largeBlock / 2)
        let frames = mode == 0 ? short : long
        let previous = try load(state + 80, Int64.self) == 0 ? long : 0
        let next = long - previous

        try store(state + 56, mode)
        try store(state + 72, Int64(-1))
        try store(state + 96, sequence)
        try accumulateSynthesisBits(state: state, block: block)
        try overlapSynthesis(state, block, backend, 0, previous, next, frames, short, long)
        try store(state + 80, Int64(previous))
        try store(state + 40, previous)
        try store(state + 36, previous + frames)

        let sampleCount = try load(backend + 224, Int64.self)
        try store(backend + 224, sampleCount == -1 ? 0 : sampleCount &+ Int64(frames))
        let granule = try load(state + 88, Int64.self)
        if granule != -1 { try store(state + 88, granule &+ Int64(frames)) }
        return true
    }

    func windowWeights(_ index: Int32, count: Int) throws -> [Float] {
        let address = try port__vorbis_window_get(index)
        if let cached = pcmWindows[address], cached.count == count { return cached }
        let weights = try floats(at: address, count: count)
        pcmWindows[address] = weights
        return weights
    }

    func overlapSynthesis(_ state: Int64, _ block: Int64, _ backend: Int64, _ halfRate: Int32,
                          _ previousCenter: Int32, _ center: Int32, _ currentSize: Int32,
                          _ smallSize: Int32, _ largeSize: Int32) throws {
        guard (0...1).contains(halfRate), smallSize >= 32, largeSize >= smallSize, largeSize <= 4096,
              currentSize == smallSize || currentSize == largeSize else {
            throw KernelFault.invalidReferenceState
        }
        let info = try load(state + 8, Int64.self)
        let channels = Int(try load(info + 4, Int32.self))
        guard (1...255).contains(channels) else { throw KernelFault.invalidReferenceState }
        let previousLong = try load(state + 56, Int64.self) != 0
        let currentLong = try load(state + 64, Int64.self) != 0
        let longWindow = previousLong && currentLong
        let size = Int(longWindow ? largeSize : smallSize)
        let windowIndex = try load(backend + (longWindow ? 12 : 8), Int32.self)
        let weights = try windowWeights(windowIndex &- halfRate, count: size)

        let sizeDifference = (Int64(largeSize) - Int64(smallSize)) / 2
        let previousShift = previousLong && !currentLong ? sizeDifference : 0
        let currentShift = !previousLong && currentLong ? sizeDifference : 0
        let previousStart = 4 * (Int64(previousCenter) + previousShift)
        let currentStart = 4 * currentShift
        let outputPlanes = try load(state + 16, Int64.self)
        if let deferred = deferredFileSynthesis, fileSynthesisContext?.block == block {
            if previousLong == currentLong, deferred.plan.size == 2 * size {
                let nextStart = Int64(center) * 4
                func stereoAddresses() throws -> (previous: (Int64, Int64), next: (Int64, Int64)) {
                    let left = try load(outputPlanes, Int64.self)
                    let right = try load(outputPlanes + 8, Int64.self)
                    return try ((displaced(left, previousStart), displaced(right, previousStart)),
                                (displaced(left, nextStart), displaced(right, nextStart)))
                }
                if let surround = deferred.surroundWork {
                    let planes = try int64s(at: outputPlanes, count: deferred.destinations.count)
                    let previous = try planes.map { try displaced($0, previousStart) }
                    let next = try planes.map { try displaced($0, nextStart) }
                    try overlapSurroundInverseWork(surround, plan: deferred.plan, weights: weights,
                                                   previous: previous, next: next)
                    return
                }
                if let stereo = deferred.stereoWork {
                    let addresses = try stereoAddresses()
                    try overlapStereoInverseWork(stereo, plan: deferred.plan, weights: weights,
                                                 previous: addresses.previous, next: addresses.next,
                                                 rotated: deferred.stereoWorkIsRotated)
                    return
                }
                if let silence = deferred.silentPCM {
                    if deferred.hasAlignedStereo {
                        let addresses = try stereoAddresses()
                        try overlapSilentStereoPCM(silence, weights: weights, previous: addresses.previous,
                                                   next: addresses.next)
                    } else {
                        for channel in deferred.destinations.indices {
                            let output = try load(outputPlanes + Int64(channel) * 8, Int64.self)
                            try overlapSilentInversePCM(silence, weights: weights,
                                                        previous: displaced(output, previousStart),
                                                        next: displaced(output, nextStart))
                        }
                    }
                    return
                }
                for (channel, work) in deferred.work.enumerated() {
                    let output = try load(outputPlanes + Int64(channel) * 8, Int64.self)
                    try overlapInverseWork(work, plan: deferred.plan, weights: weights,
                                           previous: displaced(output, previousStart),
                                           next: displaced(output, nextStart))
                }
                return
            }
            try materializeFileSynthesis(deferred)
        }
        let inputPlanes = try load(block, Int64.self)

        for channel in 0..<channels {
            let planeOffset = Int64(channel) * 8
            let output = try load(outputPlanes + planeOffset, Int64.self)
            let input = try load(inputPlanes + planeOffset, Int64.self)
            let previous = try displaced(output, previousStart)
            let current = try displaced(input, currentStart)
            try applySynthesisOverlap(previous: previous, current: current, weights: weights)
            if currentShift > 0 {
                let offset = Int64(size) * 4
                try copy(to: displaced(previous, offset), from: displaced(current, offset), count: Int(currentShift) * 4)
            }
            try copy(to: displaced(output, Int64(center) * 4),
                     from: displaced(input, Int64(currentSize) * 4), count: Int(currentSize) * 4)
        }
    }

    func renderFloorLine(_ length: Int32, _ startX: Int32, _ endX: Int32, _ startY: Int32, _ endY: Int32,
                         _ data: Int64, _ gainTable: Int64) throws {
        guard startX >= 0, endX > startX, (0...255).contains(startY), (0...255).contains(endY) else {
            throw KernelFault.invalidReferenceState
        }
        let count = Int(min(length, endX)) - Int(startX)
        guard count > 0 else { return }
        let gains: [Float]
        if let lookup = floorGains {
            gains = lookup
        } else {
            gains = try floats(at: gainTable, count: 256)
            floorGains = gains
        }

        let width = Int(endX) - Int(startX)
        let change = Int(endY) - Int(startY)
        let step = change / width
        let extra = change < 0 ? step - 1 : step + 1
        let remainder = abs(change) - abs(step * width)
        let address = try displaced(data, Int64(startX) * 4)
        var values = try floats(at: address, count: count)
        var y = Int(startY)
        var error = 0
        for i in values.indices {
            values[i] *= gains[y]
            error += remainder
            if error >= width {
                error -= width
                y += extra
            } else {
                y += step
            }
        }
        try writeFloats(values, at: address)
    }
}
