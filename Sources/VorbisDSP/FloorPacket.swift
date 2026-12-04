// Adapted from Xiph.Org libvorbis 1.3.7 lib/floor1.c. See LICENSE.

import Ogg

final class FloorPacketLayout {
    struct Partition {
        let start: Int
        let dimensions: Int
        let cascadeBits: Int
        let masterBook: Int
        let books: [Int]
    }

    let positions: [Int32]
    let sorted: [Int]
    let lower: [Int]
    let upper: [Int]
    let multiplier: Int32
    let range: Int32
    let bits: Int
    let partitions: [Partition]

    init?(kernel: Kernel, lookup: Int64, bookCount: Int) throws {
        let info = try kernel.load(lookup + 1296, Int64.self)
        let count = Int(try kernel.load(lookup + 1284, Int32.self))
        let partitionCount = Int(try kernel.load(info, Int32.self))
        let multiplier = try kernel.load(info + 832, Int32.self)
        let range = try kernel.load(lookup + 1292, Int32.self)
        guard (2...65).contains(count), (0...31).contains(partitionCount),
              (1...4).contains(multiplier), (64...256).contains(range) else { return nil }
        self.multiplier = multiplier
        self.range = range
        bits = Int32.bitWidth - (range - 1).leadingZeroBitCount
        let positions = try kernel.int32s(at: info + 836, count: count)
        let sorted = try kernel.int32s(at: lookup + 260, count: count).map(Int.init)
        let lower = try kernel.int32s(at: lookup + 1032, count: count - 2).map(Int.init)
        let upper = try kernel.int32s(at: lookup + 780, count: count - 2).map(Int.init)
        guard positions[0] == 0, (1...32768).contains(positions[1]),
              sorted.first == 0, sorted.last == 1,
              sorted.allSatisfy(positions.indices.contains),
              zip(sorted, sorted.dropFirst()).allSatisfy({ positions[$0] < positions[$1] }) else { return nil }
        for i in 2..<count {
            let left = lower[i - 2]
            let right = upper[i - 2]
            guard (0..<i).contains(left), (0..<i).contains(right),
                  positions[left] < positions[i], positions[i] < positions[right] else { return nil }
        }
        self.positions = positions
        self.sorted = sorted
        self.lower = lower
        self.upper = upper

        var partitions: [Partition] = []
        var start = 2
        for classification in try kernel.int32s(at: info + 4, count: partitionCount) {
            guard (0..<16).contains(classification) else { return nil }
            let offset = Int64(classification) * 4
            let dimensions = Int(try kernel.load(info + 128 + offset, Int32.self))
            let cascadeBits = Int(try kernel.load(info + 192 + offset, Int32.self))
            guard (1...8).contains(dimensions), dimensions <= count - start,
                  (0...3).contains(cascadeBits) else { return nil }
            let master = cascadeBits > 0 ? Int(try kernel.load(info + 256 + offset, Int32.self)) : -1
            guard cascadeBits == 0 || (0..<bookCount).contains(master) else { return nil }
            let books = try kernel.int32s(at: info + 320 + offset * 8, count: 1 << cascadeBits).map(Int.init)
            guard books.allSatisfy({ (-1..<bookCount).contains($0) }) else { return nil }
            partitions.append(Partition(start: start, dimensions: dimensions, cascadeBits: cascadeBits,
                                        masterBook: master, books: books))
            start += dimensions
        }
        guard start == count else { return nil }
        self.partitions = partitions
    }

    var usedBooks: Set<Int> {
        var result: Set<Int> = []
        for partition in partitions {
            if partition.masterBook >= 0 { result.insert(partition.masterBook) }
            for book in partition.books where book >= 0 { result.insert(book) }
        }
        return result
    }

    func predicted(at i: Int, values: [Int32]) -> Int32 {
        let left = lower[i - 2]
        let right = upper[i - 2]
        let first = values[left] & 0x7fff
        let last = values[right] & 0x7fff
        return first + (last - first) * (positions[i] - positions[left]) / (positions[right] - positions[left])
    }

    func render(_ posts: [Int32], count: Int, _ apply: (Int, Int32) -> Void) {
        var start = 0
        var level = posts[0] * multiplier
        for index in sorted.dropFirst() where posts[index] == posts[index] & 0x7fff {
            let end = Int(positions[index])
            let target = posts[index] * multiplier
            Self.renderLine(from: start, to: end, stop: max(start, min(end, count)),
                            level: level, target: target, apply)
            start = end
            level = target
        }
        for bin in start..<max(start, count) { apply(bin, level) }
    }

    func applyGains(_ posts: [Int32], gains: [Float], count: Int, at offset: Int = 0, to spectrum: inout [Float]) {
        var start = offset
        let limit = offset + count
        var level = min(255, max(0, posts[0] * multiplier))
        for index in sorted.dropFirst() where posts[index] == posts[index] & 0x7fff {
            if start >= limit { return }
            let end = offset + Int(positions[index])
            let stop = min(end, limit)
            let target = min(255, max(0, posts[index] * multiplier))
            Self.applyGainLine(from: start, to: end, stop: stop, level: level, target: target,
                               gains: gains, to: &spectrum)
            start = end
            level = target
        }
        let gain = gains[Int(level)]
        for bin in start..<max(start, limit) { spectrum[bin] *= gain }
    }

    static func applyGainLine(from start: Int, to end: Int, stop: Int, level: Int32, target: Int32,
                              gains: [Float], to spectrum: inout [Float]) {
        let width = Int32(end - start)
        let change = target - level

        if change == 0 {
            let gain = gains[Int(level)]
            for bin in start..<stop { spectrum[bin] *= gain }
        } else if abs(change) * 4 < width {
            // Each gain runs to the first bin after the next Bresenham crossing.
            let changes = abs(change)
            let direction: Int32 = change > 0 ? 1 : -1
            var first = start
            var crossing = width + changes - 1
            var y = level
            while first < stop {
                let next = min(stop, start + Int(crossing / changes))
                let gain = gains[Int(y)]
                for bin in first..<next { spectrum[bin] *= gain }
                first = next
                crossing += width
                y += direction
            }
        } else {
            renderLine(from: start, to: end, stop: stop, level: level, target: target) {
                spectrum[$0] *= gains[Int($1)]
            }
        }
    }

    @inline(__always)
    private static func renderLine(from start: Int, to end: Int, stop: Int, level: Int32, target: Int32,
                                   _ apply: (Int, Int32) -> Void) {
        let width = Int32(end - start)
        let change = target - level
        let step = change / width
        let extra = change < 0 ? step - 1 : step + 1
        let remainder = abs(change) - abs(step * width)
        var error: Int32 = 0
        var y = level
        for bin in start..<stop {
            apply(bin, y)
            error += remainder
            if error >= width {
                error -= width
                y += extra
            } else {
                y += step
            }
        }
    }
}

struct FloorEncodingPlan {
    struct Book {
        let lengths: [UInt8]
        let codewords: [Int32]

        func write(_ value: Int32, to writer: OggBitWriter) throws -> Int64 {
            guard lengths.indices.contains(Int(value)) else { return 0 }
            let length = Int(lengths[Int(value)])
            guard writer.write(UInt32(bitPattern: codewords[Int(value)]), bits: length) else {
                throw KernelFault.invalidReferenceState
            }
            return Int64(length)
        }
    }

    let layout: FloorPacketLayout
    let books: [Int: Book]

    init?(kernel: Kernel, lookup: Int64, setup: Int64) throws {
        let count = Int(try kernel.load(setup + 32, Int32.self))
        guard (0...256).contains(count),
              let layout = try FloorPacketLayout(kernel: kernel, lookup: lookup, bookCount: count) else { return nil }
        let fullBooks = try kernel.load(setup + 4904, Int64.self)
        var books: [Int: Book] = [:]
        var totalEntries = 0
        for number in layout.usedBooks {
            let book = try kernel.displaced(fullBooks, Int64(number) * 96)
            let definition = try kernel.load(book + 24, Int64.self)
            let entries = try kernel.load(definition + 8, Int64.self)
            guard (1...8192).contains(entries), entries == (try kernel.load(book + 8, Int64.self)) else { return nil }
            totalEntries += Int(entries)
            guard totalEntries <= 32768 else { return nil }
            let lengths = try kernel.bytes(at: kernel.load(definition + 16, Int64.self), count: Int(entries))
            guard lengths.allSatisfy({ $0 <= 32 }) else { return nil }
            let words = try kernel.int32s(at: kernel.load(book + 40, Int64.self), count: Int(entries))
            books[number] = Book(lengths: lengths, codewords: words)
        }
        self.layout = layout
        self.books = books
    }

    func write(_ posts: inout [Int32], to writer: OggBitWriter) throws -> (phrase: Int64, post: Int64) {
        let divisor: Int32 = [4, 8, 12, 16][Int(layout.multiplier) - 1]
        for i in posts.indices {
            posts[i] = ((posts[i] & 0x7fff) / divisor) | (posts[i] & 0x8000)
        }
        var values = posts
        for i in 2..<posts.count {
            let predicted = layout.predicted(at: i, values: posts)
            if posts[i] & 0x8000 != 0 || predicted == posts[i] {
                posts[i] = predicted | 0x8000
                values[i] = 0
                continue
            }
            let headroom = min(layout.range - predicted, predicted)
            let delta = posts[i] - predicted
            if delta < 0 {
                values[i] = delta < -headroom ? headroom - delta - 1 : -1 - 2 * delta
            } else {
                values[i] = delta >= headroom ? delta + headroom : 2 * delta
            }
            posts[layout.lower[i - 2]] &= 0x7fff
            posts[layout.upper[i - 2]] &= 0x7fff
        }

        guard writer.write(1, bits: 1),
              writer.write(UInt32(bitPattern: values[0]), bits: layout.bits),
              writer.write(UInt32(bitPattern: values[1]), bits: layout.bits) else {
            throw KernelFault.invalidReferenceState
        }
        var phraseBits: Int64 = 0
        var valueBits = 2 * Int64(layout.bits)
        for partition in layout.partitions {
            var cascade: UInt32 = 0
            if partition.cascadeBits != 0 {
                for lane in 0..<partition.dimensions {
                    let value = values[partition.start + lane]
                    let index = partition.books.firstIndex { value < (books[$0]?.lengths.count ?? 1) } ?? 0
                    cascade |= UInt32(index) << (lane * partition.cascadeBits)
                }
                phraseBits &+= try books[partition.masterBook]?.write(Int32(cascade), to: writer) ?? 0
            }
            for lane in 0..<partition.dimensions {
                let book = partition.books[Int(cascade) & (partition.books.count - 1)]
                cascade >>= partition.cascadeBits
                valueBits &+= try books[book]?.write(values[partition.start + lane], to: writer) ?? 0
            }
        }
        return (phraseBits, valueBits)
    }
}

final class FloorDecodingPlan {
    private struct Partition {
        let start: Int
        let dimensions: Int
        let cascadeBits: Int
        let master: ResidueCodebook?
        let books: [ResidueCodebook?]
    }

    let layout: FloorPacketLayout
    private let partitions: [Partition]

    init?(kernel: Kernel, lookup: Int64, setup: Int64) throws {
        let count = Int(try kernel.load(setup + 32, Int32.self))
        guard (0...256).contains(count),
              let layout = try FloorPacketLayout(kernel: kernel, lookup: lookup, bookCount: count) else { return nil }
        let fullBooks = try kernel.load(setup + 4904, Int64.self)
        var books: [Int: ResidueCodebook] = [:]
        var totalEntries = 0
        for number in layout.usedBooks {
            let book = try kernel.displaced(fullBooks, Int64(number) * 96)
            let decoded = try ResidueCodebook(kernel: kernel, address: book, phrasebook: true)
            totalEntries += decoded.entries
            guard totalEntries <= 32768 else { return nil }
            books[number] = decoded
        }
        self.layout = layout
        partitions = layout.partitions.map { partition in
            Partition(start: partition.start, dimensions: partition.dimensions, cascadeBits: partition.cascadeBits,
                      master: books[partition.masterBook], books: partition.books.map { books[$0] })
        }
    }

    func read(_ reader: inout PacketBitReader) throws -> [Int32]? {
        guard reader.read(bits: 1) == 1 else { return nil }
        var values = [Int32](repeating: 0, count: layout.positions.count)
        values[0] = reader.read(bits: layout.bits).map(Int32.init) ?? -1
        values[1] = reader.read(bits: layout.bits).map(Int32.init) ?? -1
        for partition in partitions {
            var cascade: Int32 = 0
            if let master = partition.master {
                guard let index = try master.decode(&reader) else { return nil }
                cascade = master.originalIndices[index]
            }
            for lane in 0..<partition.dimensions {
                let book = partition.books[Int(cascade) & (partition.books.count - 1)]
                cascade >>= partition.cascadeBits
                if let book {
                    guard let index = try book.decode(&reader) else { return nil }
                    values[partition.start + lane] = book.originalIndices[index]
                }
            }
        }

        for i in 2..<values.count {
            let predicted = layout.predicted(at: i, values: values)
            var value = values[i]
            if value == 0 {
                values[i] = predicted | 0x8000
                continue
            }
            let high = layout.range - predicted
            let room = min(predicted, high) * 2
            if value >= room {
                value = high > predicted ? value - predicted : -1 - (value - high)
            } else {
                value = value.isMultiple(of: 2) ? value >> 1 : -((value + 1) >> 1)
            }
            values[i] = (value + predicted) & 0x7fff
            values[layout.lower[i - 2]] &= 0x7fff
            values[layout.upper[i - 2]] &= 0x7fff
        }
        return values
    }
}

extension Kernel {
    private func floorSetup(_ block: Int64) throws -> Int64 {
        let dsp = try load(block + 104, Int64.self)
        let info = try load(dsp + 8, Int64.self)
        return try load(info + 48, Int64.self)
    }

    private func floorFrameCount(_ block: Int64, _ setup: Int64) throws -> Int {
        let mode = try load(block + 56, Int64.self)
        guard (0...1).contains(mode) else { throw KernelFault.invalidReferenceState }
        let size = try load(setup + 8 * mode, Int64.self)
        guard (64...8192).contains(size), size.nonzeroBitCount == 1 else { throw KernelFault.invalidReferenceState }
        return Int(size / 2)
    }

    func encodeFloorPacket(_ pack: Int64, _ block: Int64, _ lookup: Int64, _ post: Int64, _ output: Int64) throws -> Int32 {
        let pcmEnd = Int(try load(block + 72, Int32.self))
        guard (64...8192).contains(pcmEnd), let writer = bitWriters[pack]?.writer else {
            return try port_floor1_encode(pack, block, lookup, post, output)
        }
        if post == 0 {
            guard writer.write(0, bits: 1) else { throw KernelFault.invalidReferenceState }
            try fill(at: output, count: pcmEnd / 2 * 4, with: 0)
            return 0
        }

        let setup = try floorSetup(block)
        let count = try floorFrameCount(block, setup)
        guard count == pcmEnd / 2 else { return try port_floor1_encode(pack, block, lookup, post, output) }
        let plan: FloorEncodingPlan
        if let cached = floorEncoders[lookup] {
            plan = cached
        } else {
            guard let parsed = try? FloorEncodingPlan(kernel: self, lookup: lookup, setup: setup) else {
                return try port_floor1_encode(pack, block, lookup, post, output)
            }
            floorEncoders[lookup] = parsed
            plan = parsed
        }

        var posts = try int32s(at: post, count: plan.layout.positions.count)
        let bits = try plan.write(&posts, to: writer)
        try writeInt32s(posts[...], at: post)
        try store(lookup + 1304, (try load(lookup + 1304, Int64.self)) &+ bits.phrase)
        try store(lookup + 1312, (try load(lookup + 1312, Int64.self)) &+ bits.post)
        try store(lookup + 1320, (try load(lookup + 1320, Int64.self)) &+ 1)
        var curve = [Int32](repeating: 0, count: count)
        plan.layout.render(posts, count: count) { curve[$0] = $1 }
        try writeInt32s(curve[...], at: output)
        return 1
    }

    func planDecodedFloor(_ lookup: Int64, setup: Int64) -> FloorDecodingPlan? {
        if let cached = floorDecoders[lookup] { return cached }
        guard let plan = try? FloorDecodingPlan(kernel: self, lookup: lookup, setup: setup) else { return nil }
        floorDecoders[lookup] = plan
        return plan
    }

    func decodeFloorPacket(_ block: Int64, _ lookup: Int64) throws -> Int64 {
        let readerAddress = block + 8
        guard var reader = bitReaders[readerAddress]?.reader else { return try port_floor1_inverse1(block, lookup) }
        guard let plan = planDecodedFloor(lookup, setup: try floorSetup(block)) else {
            return try port_floor1_inverse1(block, lookup)
        }
        defer { bitReaders[readerAddress]?.reader = reader }
        guard let values = try plan.read(&reader) else { return 0 }
        let memo = try port__vorbis_block_alloc(block, Int64(values.count) * 4)
        try writeInt32s(values[...], at: memo)
        return memo
    }

    func applyDecodedFloor(_ block: Int64, _ lookup: Int64, _ memo: Int64, _ output: Int64) throws -> Int32 {
        guard let plan = floorDecoders[lookup] else { return try port_floor1_inverse2(block, lookup, memo, output) }
        let count = try floorFrameCount(block, floorSetup(block))
        if memo == 0 {
            try fill(at: output, count: count * 4, with: 0)
            return 0
        }
        let gains: [Float]
        if let cached = floorGains {
            gains = cached
        } else {
            gains = try floats(at: tableBase, count: 256)
            floorGains = gains
        }
        let posts = try int32s(at: memo, count: plan.layout.positions.count)
        var amplitudes = try floats(at: output, count: count)
        plan.layout.applyGains(posts, gains: gains, count: count, to: &amplitudes)
        try writeFloats(amplitudes, at: output)
        return 1
    }
}
