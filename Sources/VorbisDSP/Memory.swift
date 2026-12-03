import Foundation

@_spi(Port) public enum KernelFault: Error {
    case invalidAddress, invalidSize, invalidDispatch, invalidReferenceState, readFailure
}

public protocol CodecScalar {
    static var byteWidth: Int { get }
    init(codecBits: UInt64)
    var codecBits: UInt64 { get }
}

extension CodecScalar where Self: FixedWidthInteger {
    public static var byteWidth: Int { bitWidth / 8 }
    public init(codecBits: UInt64) { self.init(truncatingIfNeeded: codecBits) }
    public var codecBits: UInt64 { UInt64(truncatingIfNeeded: self) }
}
extension Int8: CodecScalar {}
extension UInt8: CodecScalar {}
extension Int16: CodecScalar {}
extension Int32: CodecScalar {}
extension Int64: CodecScalar {}
extension Bool: CodecScalar {
    public static var byteWidth: Int { 1 }
    public init(codecBits: UInt64) { self = codecBits & 1 != 0 }
    public var codecBits: UInt64 { self ? 1 : 0 }
}
extension Float: CodecScalar {
    public static var byteWidth: Int { 4 }
    public init(codecBits: UInt64) { self.init(bitPattern: UInt32(truncatingIfNeeded: codecBits)) }
    public var codecBits: UInt64 { UInt64(bitPattern) }
}
extension Double: CodecScalar {
    public static var byteWidth: Int { 8 }
    public init(codecBits: UInt64) { self.init(bitPattern: codecBits) }
    public var codecBits: UInt64 { bitPattern }
}

struct MemoryRegion {
    let count: Int
    private var words: [UInt64]

    init(count: Int) {
        self.count = count
        words = .init(repeating: 0, count: count / 8 + (count % 8 == 0 ? 0 : 1))
    }

    @inline(__always) private func mask(_ width: Int) -> UInt64 {
        UInt64.max >> ((8 - width) * 8)
    }

    // Callers validate the complete range before accessing the region.
    @inline(__always) func read(at index: Int, width: Int) -> UInt64 {
        let slot = index / 8
        let lane = index % 8
        let low = words[slot] >> (lane * 8)
        let bits = lane + width <= 8 ? low : low | words[slot + 1] << ((8 - lane) * 8)
        return bits & mask(width)
    }

    @inline(__always) mutating func write(_ bits: UInt64, at index: Int, width: Int) {
        let slot = index / 8
        let lane = index % 8
        let lowMask = mask(width) << (lane * 8)
        words[slot] = (words[slot] & ~lowMask) | ((bits << (lane * 8)) & lowMask)
        if lane + width > 8 {
            let highMask = mask(lane + width - 8)
            words[slot + 1] = (words[slot + 1] & ~highMask) | ((bits >> ((8 - lane) * 8)) & highMask)
        }
    }
}

/// The upper bits identify an owned allocation and the lower bits encode its byte offset.
@_spi(Port) public final class Kernel {
    // Center the byte offset so reference code can form a temporary address
    // before an allocation. Access still requires a nonnegative, live range.
    private static let offsetOrigin: UInt32 = 1 << 31
    static let tableBase: Int64 = (1 << 32) | Int64(offsetOrigin)
    let tableBase = Kernel.tableBase
    private static let tables: MemoryRegion? = try? makeTables()
    private var nextRegion: Int32 = 2
    private var regions: [Int32: MemoryRegion] = [:]
    private var allocatedBytes: Int64 = 0

    var bitReaders: [Int64: OggReadState] = [:]
    var bitWriters: [Int64: OggWriteState] = [:]
    var syncs: [Int64: OggSyncState] = [:]
    var streams: [Int64: OggStreamState] = [:]
    var sources: [Int64: CodecCallbacks] = [:]
    var filters: [Int64: ([[Float]]) throws -> [[Float]]] = [:]
    var fileError: Int64 = 0
    var failedReads: Set<Int64> = []

    public init() {}

    public func allocate(_ count: Int64) throws -> Int64 {
        // Keep malformed setup packets from requesting unbounded zero-filled allocations.
        let byteLimit: Int64 = 1 << 28
        guard let length = Int(exactly: count), count >= 0, count <= byteLimit - allocatedBytes,
              nextRegion < Int32.max else { throw KernelFault.invalidSize }
        let id = nextRegion
        nextRegion += 1
        allocatedBytes += count
        regions[id] = MemoryRegion(count: length)
        return (Int64(id) << 32) | Int64(Self.offsetOrigin)
    }

    public func release(_ address: Int64) {
        guard address > tableBase, UInt32(truncatingIfNeeded: address) == Self.offsetOrigin else { return }
        if let region = regions.removeValue(forKey: Int32(truncatingIfNeeded: address >> 32)) {
            allocatedBytes -= Int64(region.count)
            bitReaders = bitReaders.filter { $0.key >> 32 != address >> 32 }
            // Writer, sync, and stream state have explicit clear calls in the codec.
        }
    }

    @inline(__always) func displaced(_ address: Int64, _ displacement: Int64) throws -> Int64 {
        let index = Int64(UInt32(truncatingIfNeeded: address))
        let (result, overflow) = index.addingReportingOverflow(displacement)
        guard address > 0, !overflow, let offset = UInt32(exactly: result) else { throw KernelFault.invalidAddress }
        return (address & ~Int64(UInt32.max)) | Int64(offset)
    }

    @inline(__always) func addOffset(_ lhs: Int64, _ rhs: Int64) throws -> Int64 {
        let (result, overflow) = lhs.addingReportingOverflow(rhs)
        guard !overflow else { throw KernelFault.invalidAddress }
        return result
    }

    @inline(__always) func scaled(_ index: Int64, _ scale: Int64) throws -> Int64 {
        let (result, overflow) = index.multipliedReportingOverflow(by: scale)
        guard !overflow else { throw KernelFault.invalidAddress }
        return result
    }

    @inline(__always) private func range(_ address: Int64, count: Int, writable: Bool = false) throws -> (Int32, Int) {
        let id = Int32(truncatingIfNeeded: address >> 32)
        let length = id == 1 && !writable ? Self.tables?.count : regions[id]?.count
        guard let length, let start = Int(exactly: Int64(UInt32(truncatingIfNeeded: address)) - Int64(Self.offsetOrigin)),
              count >= 0, start >= 0, start <= length, count <= length - start else { throw KernelFault.invalidAddress }
        return (id, start)
    }

    @inline(__always) public func load<T: CodecScalar>(_ address: Int64, _ type: T.Type) throws -> T {
        let width = T.byteWidth
        guard (1...8).contains(width) else { throw KernelFault.invalidSize }
        let (id, start) = try range(address, count: width)
        let region = id == 1 ? Self.tables : regions[id]
        guard let region else { throw KernelFault.invalidAddress }
        return T(codecBits: region.read(at: start, width: width))
    }

    @inline(__always) public func store<T: CodecScalar>(_ address: Int64, _ value: T) throws {
        let width = T.byteWidth
        guard (1...8).contains(width) else { throw KernelFault.invalidSize }
        let (id, start) = try range(address, count: width, writable: true)
        let bits = value.codecBits
        regions[id]?.write(bits, at: start, width: width)
    }

    public func bytes(at address: Int64, count: Int) throws -> [UInt8] {
        if count == 0 { return [] }
        let (id, start) = try range(address, count: count)
        guard let region = id == 1 ? Self.tables : regions[id] else { throw KernelFault.invalidAddress }
        return (start..<start + count).map { UInt8(truncatingIfNeeded: region.read(at: $0, width: 1)) }
    }

    public func write<C: Collection>(_ bytes: C, at address: Int64) throws where C.Element == UInt8 {
        guard !bytes.isEmpty else { return }
        let (id, start) = try range(address, count: bytes.count, writable: true)
        for (offset, byte) in bytes.enumerated() {
            regions[id]?.write(UInt64(byte), at: start + offset, width: 1)
        }
    }

    public func floats(at address: Int64, count: Int) throws -> [Float] {
        guard count >= 0, count <= Int.max / 4 else { throw KernelFault.invalidSize }
        if count == 0 { return [] }
        let (id, start) = try range(address, count: count * 4)
        guard let region = id == 1 ? Self.tables : regions[id] else { throw KernelFault.invalidAddress }
        return (0..<count).map { Float(codecBits: region.read(at: start + $0 * 4, width: 4)) }
    }

    public func writeFloats(_ samples: [Float], at address: Int64) throws {
        guard samples.count <= Int.max / 4 else { throw KernelFault.invalidSize }
        if samples.isEmpty { return }
        let (id, start) = try range(address, count: samples.count * 4, writable: true)
        for (index, sample) in samples.enumerated() {
            regions[id]?.write(sample.codecBits, at: start + index * 4, width: 4)
        }
    }

    func fill(at address: Int64, count: Int, with byte: UInt8) throws {
        if count == 0 { return }
        let (id, start) = try range(address, count: count, writable: true)
        let bits = UInt64(byte) * 0x0101010101010101
        for offset in stride(from: 0, to: count, by: 8) {
            regions[id]?.write(bits, at: start + offset, width: min(8, count - offset))
        }
    }

    func copy(to destination: Int64, from source: Int64, count: Int) throws {
        if count == 0 { return }
        let (sourceID, sourceStart) = try range(source, count: count)
        let (destID, destStart) = try range(destination, count: count, writable: true)
        if sourceID == destID {
            // Keeping an array snapshot preserves bytes for overlapping ranges.
            guard let snapshot = regions[sourceID] else { throw KernelFault.invalidAddress }
            copy(snapshot, from: sourceStart, to: destID, offset: destStart, count: count)
        } else {
            guard let snapshot = sourceID == 1 ? Self.tables : regions[sourceID] else {
                throw KernelFault.invalidAddress
            }
            copy(snapshot, from: sourceStart, to: destID, offset: destStart, count: count)
        }
    }

    private func copy(_ source: MemoryRegion, from start: Int, to id: Int32, offset: Int, count: Int) {
        for index in stride(from: 0, to: count, by: 8) {
            let width = min(8, count - index)
            regions[id]?.write(source.read(at: start + index, width: width), at: offset + index, width: width)
        }
    }

    public func bufferSize(_ address: Int64) throws -> Int {
        let (id, start) = try range(address, count: 0)
        guard let size = id == 1 ? Self.tables?.count : regions[id]?.count else {
            throw KernelFault.invalidAddress
        }
        return size - start
    }

    public func stringBytes(at address: Int64) throws -> [UInt8] {
        let (id, start) = try range(address, count: 1)
        guard let region = id == 1 ? Self.tables : regions[id] else { throw KernelFault.invalidAddress }
        var bytes: [UInt8] = []
        for offset in start..<region.count {
            let byte = UInt8(truncatingIfNeeded: region.read(at: offset, width: 1))
            if byte == 0 { return bytes }
            bytes.append(byte)
        }
        throw KernelFault.invalidAddress
    }

    private static func makeTables() throws -> MemoryRegion {
        func resource(_ name: String) throws -> Data {
            guard let url = Bundle.module.url(forResource: name, withExtension: "bin", subdirectory: "Tables") else {
                throw KernelFault.invalidReferenceState
            }
            return try Data(contentsOf: url)
        }
        let setup = try resource("Setup")
        var result = MemoryRegion(count: setup.count)
        for (index, byte) in setup.enumerated() { result.write(UInt64(byte), at: index, width: 1) }
        let relocations = Array(try resource("Relocations"))
        guard relocations.count % 8 == 0 else { throw KernelFault.invalidReferenceState }
        func word(at offset: Int) -> UInt32 {
            (0..<4).reduce(0) { $0 | UInt32(relocations[offset + $1]) << ($1 * 8) }
        }
        for offset in stride(from: 0, to: relocations.count, by: 8) {
            guard let slot = Int(exactly: word(at: offset)), slot <= setup.count - 8,
                  let target = Int(exactly: word(at: offset + 4)), target < setup.count else {
                throw KernelFault.invalidReferenceState
            }
            result.write(UInt64(tableBase) + UInt64(target), at: slot, width: 8)
        }
        for (slot, function) in functionRelocations {
            guard slot >= 0, slot <= setup.count - 8 else { throw KernelFault.invalidReferenceState }
            result.write(UInt64(bitPattern: function), at: slot, width: 8)
        }
        return result
    }
}
