/// Reads the least-significant-bit-first fields used by Vorbis packets.
struct PacketBitReader {
    private let words: [UInt64]
    private let size: Int64
    private var position: Int64 = 0

    init(words: [UInt64], byteCount: Int) {
        size = Int64(byteCount) * 8
        self.words = words
    }

    init(bytes: [UInt8]) {
        self.init(words: packedLittleEndianWords(bytes), byteCount: bytes.count)
    }

    var byteCount: Int {
        Int(clamping: position / 8 + (position % 8 == 0 ? 0 : 1))
    }

    @inline(__always)
    func look(bits: Int) -> UInt32? {
        guard (0...32).contains(bits), Int64(bits) <= size - position else { return nil }
        if bits == 0 { return 0 }
        let index = Int(position >> 6)
        let shift = Int(position & 63)
        var result = words[index] >> shift
        if shift + bits > 64 { result |= words[index + 1] << (64 - shift) }
        let mask = (UInt64(1) << bits) - 1
        return UInt32(truncatingIfNeeded: result & mask)
    }

    @inline(__always)
    @discardableResult mutating func advance(bits: Int) -> Bool {
        guard bits >= 0, Int64(bits) <= size - position else {
            position = size + 1
            return false
        }
        position += Int64(bits)
        return true
    }

    @inline(__always)
    mutating func read(bits: Int) -> UInt32? {
        let result = look(bits: bits)
        advance(bits: result == nil ? -1 : bits)
        return result
    }
}

func packedLittleEndianWords(_ bytes: [UInt8]) -> [UInt64] {
    let whole = bytes.count & ~7
    var packed: [UInt64] = []
    packed.reserveCapacity(bytes.count / 8 + (whole == bytes.count ? 0 : 1))
    for offset in stride(from: 0, to: whole, by: 8) {
        let low = UInt64(bytes[offset])
            | (UInt64(bytes[offset + 1]) << 8)
            | (UInt64(bytes[offset + 2]) << 16)
            | (UInt64(bytes[offset + 3]) << 24)
        let high = UInt64(bytes[offset + 4])
            | (UInt64(bytes[offset + 5]) << 8)
            | (UInt64(bytes[offset + 6]) << 16)
            | (UInt64(bytes[offset + 7]) << 24)
        packed.append(low | (high << 32))
    }
    if whole < bytes.count {
        var tail: UInt64 = 0
        for offset in whole..<bytes.count {
            tail |= UInt64(bytes[offset]) << ((offset - whole) * 8)
        }
        packed.append(tail)
    }
    return packed
}
