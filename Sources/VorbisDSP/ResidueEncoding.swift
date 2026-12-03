// Adapted from Xiph.Org libvorbis 1.3.7 lib/res0.c. See LICENSE.

struct ResidueEncodingBook {
    let dimensions: Int
    private let minimum: Int32
    private let delta: Int32
    private let levels: Int32
    private let center: Int32
    private let lengths: [UInt8]
    private let codes: [Int32]
    private let sparseVectors: [(entry: Int, values: SIMD8<Int32>)]

    init?(kernel: Kernel, book: Int64) throws {
        let dimensions = try kernel.load(book, Int64.self)
        let entries = try kernel.load(book + 8, Int64.self)
        let definition = try kernel.load(book + 24, Int64.self)
        minimum = try kernel.load(book + 84, Int32.self)
        delta = try kernel.load(book + 88, Int32.self)
        levels = try kernel.load(book + 80, Int32.self)
        center = levels >> 1
        guard (1...8).contains(dimensions), (1...8192).contains(entries), (3...63).contains(levels),
              !levels.isMultiple(of: 2), (1...32768).contains(delta), minimum == -(delta * center),
              try kernel.load(definition + 8, Int64.self) == entries,
              try kernel.load(definition + 24, Int32.self) == 1 else { return nil }
        self.dimensions = Int(dimensions)
        // The encoder uses a complete centered lattice, possibly with sparse codes.
        var latticeSize: Int64 = 1
        for _ in 0..<dimensions {
            latticeSize *= Int64(levels)
            if latticeSize > entries { return nil }
        }
        guard latticeSize == entries else { return nil }
        lengths = try kernel.bytes(at: kernel.load(definition + 16, Int64.self), count: Int(entries))
        guard lengths.allSatisfy({ $0 <= 32 }) else { return nil }
        codes = try kernel.int32s(at: kernel.load(book + 40, Int64.self), count: Int(entries))
        if lengths.contains(0) {
            var vectors: [(Int, SIMD8<Int32>)] = []
            for entry in lengths.indices where lengths[entry] > 0 {
                var digits = Int32(entry)
                var vector = SIMD8<Int32>(repeating: 0)
                for dimension in 0..<Int(dimensions) {
                    let digit = digits % levels
                    digits /= levels
                    vector[dimension] = digit.isMultiple(of: 2) ? (digit / 2) * delta : -(digit / 2 + 1) * delta
                }
                vectors.append((entry, vector))
            }
            guard !vectors.isEmpty else { return nil }
            sparseVectors = vectors
        } else {
            sparseVectors = []
        }
    }

    func quantize(_ samples: inout [Int32], at start: Int) -> (code: UInt32, length: Int) {
        var entry: Int32 = 0
        var values = SIMD8<Int32>(repeating: 0)
        for dimension in (0..<dimensions).reversed() {
            let value = ((samples[start + dimension] &- minimum) &+ (delta >> 1)) / delta
            let distance = value &- center
            let index = distance < 0 ? (0 &- distance) &* 2 &- 1 : distance &* 2
            entry = entry * levels + max(0, min(levels - 1, index))
            values[dimension] = value &* delta &+ minimum
        }

        var selected = Int(entry)
        if lengths[selected] == 0 {
            var target = SIMD8<Int32>(repeating: 0)
            for dimension in 0..<dimensions {
                target[dimension] = samples[start + dimension]
            }
            var best: Int32 = -1
            for (candidate, vector) in sparseVectors {
                let distance = vector &- target
                let error = (distance &* distance).wrappedSum()
                if best == -1 || error < best {
                    best = error
                    selected = candidate
                    values = vector
                }
            }
        }
        for dimension in 0..<dimensions {
            samples[start + dimension] &-= values[dimension]
        }
        return (UInt32(bitPattern: codes[selected]), Int(lengths[selected]))
    }
}

extension Kernel {
    func planResidueEncodingBook(_ book: Int64) throws -> ResidueEncodingBook? {
        if let cached = residueEncodingBooks[book] { return cached }
        guard residueEncodingBooks.count < 128, let plan = try ResidueEncodingBook(kernel: self, book: book) else {
            return nil
        }
        residueEncodingBooks[book] = plan
        return plan
    }

    func encodeResiduePartition(_ pack: Int64, _ vector: Int64, _ count: Int32, _ book: Int64) throws -> Int32 {
        guard let plan = try planResidueEncodingBook(book) else {
            return try port__encodepart(pack, vector, count, book)
        }
        let samplesToEncode = Int(count) / plan.dimensions * plan.dimensions
        guard samplesToEncode > 0 else { return 0 }
        guard let writer = bitWriters[pack]?.writer else { throw KernelFault.invalidReferenceState }
        var samples = try int32s(at: vector, count: samplesToEncode)
        var bits: Int32 = 0
        for start in stride(from: 0, to: samples.count, by: plan.dimensions) {
            let word = plan.quantize(&samples, at: start)
            guard writer.write(word.code, bits: word.length) else { throw KernelFault.invalidReferenceState }
            bits &+= Int32(word.length)
        }
        try writeInt32s(samples[...], at: vector)
        return bits
    }

    func classifyInterleavedResidue(_ block: Int64, _ lookup: Int64, _ samples: Int64, _ channels: Int32) throws -> Int64 {
        let info = try load(lookup, Int64.self)
        let start = try load(info, Int64.self)
        let end = try load(info + 8, Int64.self)
        let width = try load(info + 16, Int32.self)
        let classes = try load(info + 20, Int32.self)
        guard (1...8).contains(channels), (0...32768).contains(start), (start...32768).contains(end),
              (1...32768).contains(width), (1...64).contains(classes), width.isMultiple(of: channels) else {
            return try port__2class(block, lookup, samples, channels)
        }
        let partitions = Int((end - start) / Int64(width))
        let frames = Int(width / channels)
        let activePlanes = try int64s(at: samples, count: Int(channels))
        let offset = start / Int64(channels) * 4
        let planes = try activePlanes.map { try int32s(at: displaced($0, offset), count: partitions * frames) }
        let magnitudeLimit = try int32s(at: info + 2336, count: Int(classes) - 1)
        let angleLimit = try int32s(at: info + 2592, count: Int(classes) - 1)
        let result = try port__vorbis_block_alloc(block, 8)
        let assignments = try port__vorbis_block_alloc(block, Int64(partitions) * 8)
        try store(result, assignments)
        for partition in 0..<partitions {
            let range = (partition * frames)..<((partition + 1) * frames)
            var magnitude: Int32 = 0
            for sample in planes[0][range] {
                magnitude = max(magnitude, sample < 0 ? 0 &- sample : sample)
            }
            var angle: Int32 = 0
            for plane in planes.dropFirst() {
                for sample in plane[range] {
                    angle = max(angle, sample < 0 ? 0 &- sample : sample)
                }
            }
            let selected = magnitudeLimit.indices.first { magnitude <= magnitudeLimit[$0] && angle <= angleLimit[$0] }
            try store(displaced(assignments, Int64(partition) * 8), Int64(selected ?? magnitudeLimit.count))
        }
        try store(lookup + 72, (try load(lookup + 72, Int64.self)) &+ 1)
        return result
    }
}
