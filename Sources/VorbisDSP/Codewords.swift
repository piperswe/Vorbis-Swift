// Adapted from Xiph.Org libvorbis 1.3.7 lib/sharedbook.c. See LICENSE.

extension Kernel {
    func makeCodewords(_ lengthsAddress: Int64, _ count: Int64, _ sparseCount: Int64) throws -> Int64 {
        guard (1...65_536).contains(count), (0...count).contains(sparseCount) else {
            return try port__make_words(lengthsAddress, count, sparseCount)
        }
        let lengths = try bytes(at: lengthsAddress, count: Int(count))
        guard lengths.allSatisfy({ $0 <= 32 }),
              sparseCount == 0 || lengths.reduce(Int64(0), { $0 + ($1 == 0 ? 0 : 1) }) == sparseCount else {
            return try port__make_words(lengthsAddress, count, sparseCount)
        }

        var markers = [UInt32](repeating: 0, count: 33)
        var words: [Int32] = []
        words.reserveCapacity(Int(sparseCount == 0 ? count : sparseCount))
        for byte in lengths {
            let length = Int(byte)
            if length == 0 {
                if sparseCount == 0 { words.append(0) }
                continue
            }
            var entry = markers[length]
            guard length == 32 || entry >> length == 0 else { return 0 }
            let reversed = UInt32(bitPattern: try port_bitreverse(Int32(bitPattern: entry)))
            words.append(Int32(bitPattern: reversed >> (32 - length)))

            // Advance the markers on the path to this leaf.
            for level in stride(from: length, through: 1, by: -1) {
                if markers[level] & 1 != 0 {
                    markers[level] = level == 1 ? markers[1] &+ 1 : markers[level - 1] << 1
                    break
                }
                markers[level] &+= 1
            }
            // Move the longer markers that pointed below the claimed leaf.
            for level in length + 1..<markers.count {
                guard markers[level] >> 1 == entry else { break }
                entry = markers[level]
                markers[level] = markers[level - 1] << 1
            }
        }

        if words.count != 1 || markers[2] != 2 {
            for level in 1..<markers.count where markers[level] & (UInt32.max >> (32 - level)) != 0 {
                return 0
            }
        }
        let result = try allocate(Int64(words.count) * 4)
        do {
            try writeInt32s(words[...], at: result)
        } catch {
            release(result)
            throw error
        }
        return result
    }
}
