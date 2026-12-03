// Adapted from Xiph.Org libvorbis 1.3.7 lib/sharedbook.c. See LICENSE.

private struct DecodingCodeword {
    let bits: UInt32
    let length: Int
    let entry: Int
}

extension Kernel {
    func initializeDecodingCodebook(_ destination: Int64, _ definition: Int64) throws -> Int32? {
        let entryCount = try load(definition + 8, Int64.self)
        let dimensions = try load(definition, Int64.self)
        let mapping = try load(definition + 24, Int32.self)
        guard (1...65_536).contains(entryCount), (1...256).contains(dimensions),
              (0...2).contains(mapping), mapping == 0 || entryCount * dimensions <= 1_048_576 else {
            return nil
        }
        let lengthAddress = try load(definition + 16, Int64.self)
        let lengths = try bytes(at: lengthAddress, count: Int(entryCount))
        guard lengths.allSatisfy({ $0 <= 32 }) else { return nil }
        let usedEntries = lengths.indices.filter { lengths[$0] != 0 }
        let count = usedEntries.count

        try fill(at: destination, count: 96, with: 0)
        if count == 0 {
            try store(destination, dimensions)
            try store(destination + 8, entryCount)
            return 0
        }
        let packed = try makeCodewords(lengthAddress, entryCount, Int64(count))
        if packed == 0 { return -1 }
        defer { release(packed) }
        let codes = try int32s(at: packed, count: count)
        var words: [DecodingCodeword] = []
        words.reserveCapacity(count)
        for (entry, code) in zip(usedEntries, codes) {
            let bits = UInt32(bitPattern: try port_bitreverse(code))
            words.append(DecodingCodeword(bits: bits, length: Int(lengths[entry]), entry: entry))
        }
        words.sort { $0.bits < $1.bits }

        let maximumLength = Int(lengths.max() ?? 0)
        let prefixLength = count == 1 && maximumLength == 1
            ? 1 : min(8, max(5, Int.bitWidth - count.leadingZeroBitCount - 4))
        let prefixes = try buildCodebookPrefixes(words, length: prefixLength)
        let values = try decodeBookValues(definition, mapping: mapping, words: words,
                                          dimensions: Int(dimensions), entryCount: Int(entryCount))

        var allocated: [Int64] = []
        var published = false
        defer {
            if !published {
                for address in allocated { release(address) }
            }
        }
        func storage(_ bytes: Int) throws -> Int64 {
            let address = try allocate(Int64(bytes))
            allocated.append(address)
            return address
        }
        let codeAddress = try storage(count * 4)
        let indexAddress = try storage(count * 4)
        let codeLengthAddress = try storage(count)
        let prefixAddress = try storage(prefixes.count * 4)
        let valueAddress = values.isEmpty ? 0 : try storage(values.count * 4)
        try writeInt32s(words.map { Int32(bitPattern: $0.bits) }[...], at: codeAddress)
        try writeInt32s(words.map { Int32($0.entry) }[...], at: indexAddress)
        try write(words.map { UInt8($0.length) }, at: codeLengthAddress)
        try writeInt32s(prefixes[...], at: prefixAddress)
        try writeFloats(values, at: valueAddress)

        try store(destination, dimensions)
        try store(destination + 8, entryCount)
        try store(destination + 16, Int64(count))
        try store(destination + 32, valueAddress)
        try store(destination + 40, codeAddress)
        try store(destination + 48, indexAddress)
        try store(destination + 56, codeLengthAddress)
        try store(destination + 64, prefixAddress)
        try store(destination + 72, Int32(prefixLength))
        try store(destination + 76, Int32(maximumLength))
        published = true
        return 0
    }

    private func buildCodebookPrefixes(_ words: [DecodingCodeword], length: Int) throws -> [Int32] {
        if length == 1 { return [1, 1] }
        let count = 1 << length
        var prefixes = [Int32](repeating: 0, count: count)
        for (index, word) in words.enumerated() where word.length <= length {
            let bits = Int(UInt32(bitPattern: try port_bitreverse(Int32(bitPattern: word.bits))))
            for suffix in 0..<(1 << (length - word.length)) {
                prefixes[bits | (suffix << word.length)] = Int32(index + 1)
            }
        }
        // Empty slots encode bounded binary-search hints for longer codewords.
        let mask = UInt32.max << (32 - length)
        var low = 0
        var high = 0
        for prefix in 0..<count {
            let word = UInt32(prefix) << (32 - length)
            let index = Int(UInt32(bitPattern: try port_bitreverse(Int32(bitPattern: word))))
            if prefixes[index] != 0 { continue }
            while low + 1 < words.count, words[low + 1].bits <= word { low += 1 }
            while high < words.count, word >= (words[high].bits & mask) { high += 1 }
            let bounds = (min(0x7fff, low) << 15) | min(0x7fff, words.count - high)
            prefixes[index] = Int32(bitPattern: 0x8000_0000 | UInt32(bounds))
        }
        return prefixes
    }

    private func decodeBookValues(_ definition: Int64, mapping: Int32, words: [DecodingCodeword],
                                  dimensions: Int, entryCount: Int) throws -> [Float] {
        if mapping == 0 { return [] }
        let minimum = Double(try port__float32_unpack(load(definition + 32, Int64.self)))
        let delta = Double(try port__float32_unpack(load(definition + 40, Int64.self)))
        let sequence = try load(definition + 52, Int32.self) != 0
        let quantizedCount = mapping == 1 ? Int(try port__book_maptype1_quantvals(definition)) : entryCount * dimensions
        guard (1...1_048_576).contains(quantizedCount) else { throw KernelFault.invalidReferenceState }
        let quantized = try int64s(at: load(definition + 56, Int64.self), count: quantizedCount)
        let scalars = quantized.map { Double(abs(Float($0))) * delta + minimum }
        var values: [Float] = []
        values.reserveCapacity(words.count * dimensions)
        for word in words {
            var last: Float = 0
            var digits = word.entry
            for component in 0..<dimensions {
                let index: Int
                if mapping == 1 {
                    index = digits % quantizedCount
                    digits /= quantizedCount
                } else {
                    index = word.entry * dimensions + component
                }
                let value = Float(scalars[index] + Double(last))
                values.append(value)
                if sequence { last = value }
            }
        }
        return values
    }
}
