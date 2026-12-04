// Adapted from Xiph.Org libvorbis 1.3.7 lib/codebook.c and lib/res0.c. See LICENSE.

final class ResidueCodebook {
    let dimensions: Int
    let entries: Int
    let prefixLength: Int
    let maximumLength: Int
    let prefix: [UInt32]
    let codewords: [UInt32]
    let lengths: [UInt8]
    let originalIndices: [Int32]
    let values: [Float]

    init(kernel: Kernel, address: Int64, phrasebook: Bool) throws {
        let entryCount = try kernel.load(address + 16, Int64.self)
        let dimensionCount = try kernel.load(address, Int64.self)
        // Limit the materialized cache. Larger or empty books use the generic decoder.
        guard (1...8192).contains(entryCount), (1...64).contains(dimensionCount),
              phrasebook || entryCount * dimensionCount <= 65536 else {
            throw KernelFault.invalidSize
        }
        entries = Int(entryCount)
        dimensions = Int(dimensionCount)
        prefixLength = Int(try kernel.load(address + 72, Int32.self))
        maximumLength = Int(try kernel.load(address + 76, Int32.self))
        guard (1...8).contains(prefixLength), (1...32).contains(maximumLength) else {
            throw KernelFault.invalidReferenceState
        }
        prefix = try kernel.int32s(at: kernel.load(address + 64, Int64.self), count: 1 << prefixLength)
            .map(UInt32.init(bitPattern:))
        codewords = try kernel.int32s(at: kernel.load(address + 40, Int64.self), count: entries)
            .map(UInt32.init(bitPattern:))
        lengths = try kernel.bytes(at: kernel.load(address + 56, Int64.self), count: entries)
        guard lengths.allSatisfy({ (1...32).contains($0) }) else {
            throw KernelFault.invalidReferenceState
        }
        if phrasebook {
            originalIndices = try kernel.int32s(at: kernel.load(address + 48, Int64.self), count: entries)
            values = []
        } else {
            originalIndices = []
            values = try kernel.floats(at: kernel.load(address + 32, Int64.self), count: entries * dimensions)
        }
    }

    private func reversed(_ word: UInt32) -> UInt32 {
        var bits = word.byteSwapped
        bits = ((bits >> 4) & 0x0f0f0f0f) | ((bits & 0x0f0f0f0f) << 4)
        bits = ((bits >> 2) & 0x33333333) | ((bits & 0x33333333) << 2)
        return ((bits >> 1) & 0x55555555) | ((bits & 0x55555555) << 1)
    }

    func decode(_ reader: inout PacketBitReader) throws -> Int? {
        var low = 0
        var high = entries
        if let bits = reader.look(bits: prefixLength) {
            let entry = prefix[Int(bits)]
            if entry & 0x80000000 == 0 {
                let index = Int(entry) - 1
                guard lengths.indices.contains(index) else { throw KernelFault.invalidReferenceState }
                reader.advance(bits: Int(lengths[index]))
                return index
            }
            low = Int((entry >> 15) & 0x7fff)
            high -= Int(entry & 0x7fff)
        }

        var used = maximumLength
        var word = reader.look(bits: used)
        while word == nil && used > 1 {
            used -= 1
            word = reader.look(bits: used)
        }
        guard let word else { return nil }
        guard lengths.indices.contains(low), high >= low, high <= entries else {
            throw KernelFault.invalidReferenceState
        }
        let target = reversed(word)
        while high - low > 1 {
            let middle = low + (high - low) / 2
            if codewords[middle] > target {
                high = middle
            } else {
                low = middle
            }
        }
        let length = Int(lengths[low])
        if length > used {
            reader.advance(bits: used)
            return nil
        }
        reader.advance(bits: length)
        return low
    }

    func addPlanar(to samples: inout [Float], start: Int, end: Int,
                   reader: inout PacketBitReader) throws -> Bool {
        var frame = start
        if dimensions == 2 {
            while frame + 2 <= end {
                guard let entry = try decode(&reader) else { return false }
                let first = entry * 2
                samples[frame] += values[first]
                samples[frame + 1] += values[first + 1]
                frame += 2
            }
        } else if dimensions == 4 {
            while frame + 4 <= end {
                guard let entry = try decode(&reader) else { return false }
                let first = entry * 4
                samples[frame] += values[first]
                samples[frame + 1] += values[first + 1]
                samples[frame + 2] += values[first + 2]
                samples[frame + 3] += values[first + 3]
                frame += 4
            }
        }
        while frame < end {
            guard let entry = try decode(&reader) else { return false }
            let first = entry * dimensions
            let length = min(dimensions, end - frame)
            for offset in 0..<length {
                samples[frame + offset] += values[first + offset]
            }
            frame += length
        }
        return true
    }

    func addInterleaved(to samples: inout [Float], channels: Int, frames: Int,
                        start: Int, end: Int, reader: inout PacketBitReader) throws -> Bool {
        if channels == 5, dimensions == 5 {
            for frame in start..<end {
                guard let entry = try decode(&reader) else { return false }
                let first = entry * 5
                samples[frame] += values[first]
                samples[frames + frame] += values[first + 1]
                samples[2 * frames + frame] += values[first + 2]
                samples[3 * frames + frame] += values[first + 3]
                samples[4 * frames + frame] += values[first + 4]
            }
            return true
        }
        if channels == 5, dimensions == 1 {
            for frame in start..<end {
                for channel in 0..<5 {
                    guard let entry = try decode(&reader) else { return false }
                    samples[channel * frames + frame] += values[entry]
                }
            }
            return true
        }

        var frame = start
        var channel = 0
        while frame < end {
            guard let entry = try decode(&reader) else { return false }
            var value = entry * dimensions
            let limit = value + dimensions
            while frame < end && value < limit {
                samples[channel * frames + frame] += values[value]
                value += 1
                channel += 1
                if channel == channels {
                    channel = 0
                    frame += 1
                }
            }
        }
        return true
    }
}

final class ResidueDecodingPlan {
    let start: Int
    let end: Int
    let grouping: Int
    let dictionarySize: Int
    private let decodedClasses: [UInt8]
    private let phrasebook: ResidueCodebook
    private let books: [[ResidueCodebook?]]
    private let stageCount: Int

    init(kernel: Kernel, address: Int64) throws {
        let info = try kernel.load(address, Int64.self)
        start = Int(clamping: try kernel.load(info, Int64.self))
        end = Int(clamping: try kernel.load(info + 8, Int64.self))
        grouping = Int(try kernel.load(info + 16, Int32.self))
        let classes = Int(try kernel.load(info + 20, Int32.self))
        dictionarySize = Int(try kernel.load(info + 24, Int32.self))
        stageCount = Int(try kernel.load(address + 12, Int32.self))
        guard (0...(1 << 24)).contains(start), (start...(1 << 24)).contains(end),
              (1...(1 << 24)).contains(grouping), (1...64).contains(classes),
              (0...8).contains(stageCount), dictionarySize > 0 else {
            throw KernelFault.invalidReferenceState
        }
        let phrasebookAddress = try kernel.load(address + 24, Int64.self)
        let phrasebook = try ResidueCodebook(kernel: kernel, address: phrasebookAddress, phrasebook: true)
        self.phrasebook = phrasebook
        let dimensions = phrasebook.dimensions
        guard dictionarySize <= (1 << 16) / dimensions else { throw KernelFault.invalidSize }
        let decodeMap = try kernel.load(address + 48, Int64.self)
        var decodedClasses = [UInt8](repeating: 0, count: dictionarySize * dimensions)
        for index in phrasebook.originalIndices {
            let word = Int(index)
            guard (0..<dictionarySize).contains(word) else { continue }
            let row = try kernel.load(decodeMap + Int64(word) * 8, Int64.self)
            for (index, value) in try kernel.int32s(at: row, count: dimensions).enumerated() {
                guard (0..<classes).contains(Int(value)) else { throw KernelFault.invalidReferenceState }
                decodedClasses[word * dimensions + index] = UInt8(value)
            }
        }
        self.decodedClasses = decodedClasses
        let stageMasks = try kernel.int32s(at: info + 32, count: classes)
        let classTable = try kernel.load(address + 32, Int64.self)
        let bookPointers = try kernel.int64s(at: classTable, count: classes)
        var decodedBooks: [Int64: ResidueCodebook] = [:]
        var cachedValues = 0
        var rows: [[ResidueCodebook?]] = []
        for classification in 0..<classes {
            var row: [ResidueCodebook?] = []
            for stage in 0..<stageCount {
                if stageMasks[classification] & (1 << stage) == 0 {
                    row.append(nil)
                    continue
                }
                let book = try kernel.load(bookPointers[classification] + Int64(stage) * 8, Int64.self)
                if book == 0 {
                    row.append(nil)
                } else if let decoded = decodedBooks[book] {
                    row.append(decoded)
                } else {
                    let decoded = try ResidueCodebook(kernel: kernel, address: book, phrasebook: false)
                    cachedValues += decoded.values.count
                    guard cachedValues <= (1 << 18) else { throw KernelFault.invalidSize }
                    decodedBooks[book] = decoded
                    row.append(decoded)
                }
            }
            rows.append(row)
        }
        books = rows
    }

    private func partitionCount(frames: Int, channels: Int) -> Int {
        (min(end, frames * channels) - start) / grouping
    }

    func codedFrames(frames: Int, channels: Int) -> Range<Int> {
        let count = partitionCount(frames: frames, channels: channels)
        guard count > 0 else { return 0..<0 }
        return (start / channels)..<((start + count * grouping) / channels)
    }

    func decodeInterleaved(samples: inout [Float], frames: Int, channels: Int,
                reader: inout PacketBitReader) throws {
        let count = partitionCount(frames: frames, channels: channels)
        guard count > 0 else { return }
        let dimensions = phrasebook.dimensions
        var classifications: [Int] = []
        classifications.reserveCapacity(count)

        for stage in 0..<stageCount {
            var partition = 0
            while partition < count {
                if stage == 0 {
                    guard let entry = try phrasebook.decode(&reader) else { return }
                    let word = Int(phrasebook.originalIndices[entry])
                    guard (0..<dictionarySize).contains(word) else { return }
                    let start = word * dimensions
                    let used = min(dimensions, count - partition)
                    for value in decodedClasses[start..<start + used] {
                        classifications.append(Int(value))
                    }
                }
                let endPartition = min(count, partition + dimensions)
                while partition < endPartition {
                    let classification = classifications[partition]
                    if let book = books[classification][stage] {
                        let offset = start + partition * grouping
                        if try !book.addInterleaved(to: &samples, channels: channels, frames: frames,
                                                   start: offset / channels, end: (offset + grouping) / channels,
                                                   reader: &reader) {
                            return
                        }
                    }
                    partition += 1
                }
            }
        }
    }

    func decodePlanar(samples: inout [Float], frames: Int, channels: Int,
                      reader: inout PacketBitReader) throws {
        let count = partitionCount(frames: frames, channels: 1)
        guard count > 0 else { return }
        let dimensions = phrasebook.dimensions
        var classifications = [UInt8](repeating: 0, count: count * channels)
        for stage in 0..<stageCount {
            var partition = 0
            while partition < count {
                let used = min(dimensions, count - partition)
                if stage == 0 {
                    // Each phrase contains one codeword per active channel.
                    for channel in 0..<channels {
                        guard let entry = try phrasebook.decode(&reader) else { return }
                        let word = Int(phrasebook.originalIndices[entry])
                        guard (0..<dictionarySize).contains(word) else { return }
                        let first = word * dimensions
                        for offset in 0..<used {
                            classifications[(partition + offset) * channels + channel] = decodedClasses[first + offset]
                        }
                    }
                }
                for next in partition..<partition + used {
                    let offset = start + next * grouping
                    for channel in 0..<channels {
                        let classification = Int(classifications[next * channels + channel])
                        if let book = books[classification][stage] {
                            let first = channel * frames + offset
                            if try !book.addPlanar(to: &samples, start: first, end: first + grouping, reader: &reader) {
                                return
                            }
                        }
                    }
                }
                partition += used
            }
        }
    }
}

extension Kernel {
    func planResidueDecoding(_ lookup: Int64) -> ResidueDecodingPlan? {
        if let cached = residueDecodingPlans[lookup] { return cached }
        guard let plan = try? ResidueDecodingPlan(kernel: self, address: lookup) else { return nil }
        residueDecodingPlans[lookup] = plan
        return plan
    }

    func inversePlanarResidue(_ block: Int64, _ lookup: Int64, _ planes: Int64,
                              _ nonzero: Int64, _ channels: Int32) throws -> Int32 {
        if channels == 0 { return 0 }
        let pcmEnd = Int(try load(block + 72, Int32.self))
        let readerAddress = block + 8
        guard (1...8).contains(channels), (64...8192).contains(pcmEnd), pcmEnd.isMultiple(of: 2),
              var reader = bitReaders[readerAddress]?.reader else {
            return try port_res1_inverse(block, lookup, planes, nonzero, channels)
        }
        let planeCount = Int(channels)
        let active = try int32s(at: nonzero, count: planeCount)
        let addresses = try int64s(at: planes, count: planeCount)
        let used = addresses.indices.filter { active[$0] != 0 }.map { addresses[$0] }
        guard !used.isEmpty else { return 0 }
        guard let plan = planResidueDecoding(lookup) else {
            return try port_res1_inverse(block, lookup, planes, nonzero, channels)
        }
        // Preserve the generated caller's compacted bundle.
        for (index, address) in used.enumerated() {
            try store(planes + Int64(index) * 8, address)
        }

        let frames = pcmEnd / 2
        guard plan.end > plan.start, plan.start < frames else { return 0 }
        var samples: [Float] = []
        samples.reserveCapacity(frames * used.count)
        for address in used {
            samples.append(contentsOf: try floats(at: address, count: frames))
        }
        defer { bitReaders[readerAddress]?.reader = reader }
        try plan.decodePlanar(samples: &samples, frames: frames, channels: used.count, reader: &reader)
        for (channel, address) in used.enumerated() {
            let start = channel * frames
            try writeFloats(Array(samples[start..<start + frames]), at: address)
        }
        return 0
    }

    func inverseInterleavedResidue(_ block: Int64, _ lookup: Int64, _ planes: Int64,
                                   _ nonzero: Int64, _ channels: Int32) throws -> Int32 {
        let pcmEnd = Int(try load(block + 72, Int32.self))
        let readerAddress = block + 8
        guard (1...8).contains(channels), (64...8192).contains(pcmEnd),
              let initialReader = bitReaders[readerAddress] else {
            return try port_res2_inverse(block, lookup, planes, nonzero, channels)
        }
        let planeCount = Int(channels)
        let active = try int32s(at: nonzero, count: planeCount)
        guard active.contains(where: { $0 != 0 }) else { return 0 }
        guard let plan = planResidueDecoding(lookup) else {
            return try port_res2_inverse(block, lookup, planes, nonzero, channels)
        }

        let frames = pcmEnd / 2
        // Vorbis block sizes are even. Preserve the generic path for unusual records.
        guard pcmEnd.isMultiple(of: 2) else {
            return try port_res2_inverse(block, lookup, planes, nonzero, channels)
        }
        guard plan.end > plan.start, plan.start < frames * planeCount else { return 0 }
        let addresses = try int64s(at: planes, count: planeCount)
        var samples: [Float] = []
        samples.reserveCapacity(frames * planeCount)
        for address in addresses {
            samples.append(contentsOf: try floats(at: address, count: frames))
        }
        var reader = initialReader.reader
        defer { bitReaders[readerAddress] = OggReadState(reader: reader) }
        try plan.decodeInterleaved(samples: &samples, frames: frames, channels: planeCount, reader: &reader)
        for channel in addresses.indices {
            let start = channel * frames
            try writeFloats(Array(samples[start..<start + frames]), at: addresses[channel])
        }
        return 0
    }
}
