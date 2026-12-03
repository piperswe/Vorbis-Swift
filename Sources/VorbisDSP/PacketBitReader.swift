/// Reads the least-significant-bit-first fields used by Vorbis packets.
struct PacketBitReader {
    private let words: [UInt64]
    private let size: Int64
    private var position: Int64 = 0

    init(words: [UInt64], byteCount: Int) {
        size = Int64(byteCount) * 8
        self.words = words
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
