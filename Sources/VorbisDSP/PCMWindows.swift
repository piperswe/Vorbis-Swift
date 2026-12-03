// Adapted from Xiph.Org libvorbis 1.3.7 lib/block.c and lib/floor1.c. See LICENSE.

extension Kernel {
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
