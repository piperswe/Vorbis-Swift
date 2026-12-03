import Foundation
import VorbisC
@_spi(Port) import VorbisNativeDSP

func nativePointer<T>(_ address: Int, _ type: T.Type) -> UnsafeMutablePointer<T>? {
    UnsafeMutableRawPointer(bitPattern: address)?.assumingMemoryBound(to: type)
}

final class NativeStorage {
    private var allocations: [UnsafeMutableRawPointer] = []

    deinit { for address in allocations { address.deallocate() } }

    func copy<T>(_ values: [T]) -> UnsafeMutablePointer<T> {
        let result = UnsafeMutablePointer<T>.allocate(capacity: max(1, values.count))
        for (index, value) in values.enumerated() { result.advanced(by: index).initialize(to: value) }
        allocations.append(UnsafeMutableRawPointer(result))
        return result
    }

    func planes(_ values: [[Float]]) -> UnsafeMutablePointer<UnsafeMutablePointer<Float>?> {
        copy(values.map { Optional(copy($0)) })
    }
}

enum NativeRecordKind {
    case info, comment, dsp, block, file
    var size: Int64 {
        switch self {
        case .info: return 56
        case .comment: return 32
        case .dsp: return 144
        case .block: return 192
        case .file: return 944
        }
    }
}

struct NativeFileHeaderState: Equatable {
    let links: Int32
    let ready: Int32
    let currentLink: Int32
}

final class NativeRecord {
    let host: Int
    let address: Int64
    let kind: NativeRecordKind
    var borrowed: [String: NativeStorage] = [:]
    var commentRanges: [(Int64, Int, UnsafeMutablePointer<CChar>)] = []
    var analysis: (UnsafeMutablePointer<UnsafeMutablePointer<Float>?>, Int64, Int, Int)?
    var fileSource: Int64 = 0
    var aliases: [Int] = []
    var fileInfoBase: Int64 = 0
    var fileCommentBase: Int64 = 0
    var fileHeaderState: NativeFileHeaderState?
    var commentList: Int64?
    var commentVendor: Int64?
    var commentCount: Int?
    var fileArrayBases: [String: Int64] = [:]

    init(host: Int, address: Int64, kind: NativeRecordKind) {
        self.host = host
        self.address = address
        self.kind = kind
    }

    func storage(_ key: String) -> NativeStorage {
        let storage = NativeStorage()
        borrowed[key] = storage
        return storage
    }

    func opaque(_ key: String, present: Bool) -> UnsafeMutableRawPointer? {
        guard present else {
            opaquePointers.removeValue(forKey: key)
            borrowed.removeValue(forKey: key)
            return nil
        }
        if let existing = opaquePointers[key] { return existing }
        let pointer = UnsafeMutableRawPointer(storage(key).copy([UInt8(0)]))
        opaquePointers[key] = pointer
        return pointer
    }
    private var opaquePointers: [String: UnsafeMutableRawPointer] = [:]
}

// The C entry points share a registry for caller-owned records and their projections.
final class NativeBridge: @unchecked Sendable {
    static let shared = NativeBridge()
    let kernel = Kernel()
    private let lock = NSRecursiveLock()
    private var records: [Int: NativeRecord] = [:]
    private var owners: [Int64: Int] = [:]
    private var version: (NativeStorage, Int)?

    func run<T>(_ fallback: T, _ body: (NativeBridge) throws -> T) -> T {
        lock.lock()
        defer { lock.unlock() }
        do { return try body(self) } catch { return fallback }
    }

    func record(_ host: Int, as kind: NativeRecordKind, create: Bool = false) throws -> NativeRecord {
        guard host != 0 else { throw KernelFault.invalidAddress }
        if let record = records[host], record.kind == kind { return record }
        guard create else { throw KernelFault.invalidAddress }
        let entry = try NativeRecord(host: host, address: kernel.allocate(kind.size), kind: kind)
        records[host] = entry
        owners[entry.address] = host
        return entry
    }

    func remove(_ entry: NativeRecord) {
        clearAliases(entry)
        records.removeValue(forKey: entry.host)
        owners.removeValue(forKey: entry.address)
        kernel.unregister(entry.fileSource)
        kernel.release(entry.address)
    }

    func alias(_ host: Int, logical: Int64, kind: NativeRecordKind, owner: NativeRecord) -> NativeRecord {
        if let existing = records[host] { return existing }
        let record = NativeRecord(host: host, address: logical, kind: kind)
        records[host] = record
        owners[logical] = host
        owner.aliases.append(host)
        return record
    }

    func clearAliases(_ entry: NativeRecord) {
        for address in entry.aliases {
            if let alias = records.removeValue(forKey: address) { owners.removeValue(forKey: alias.address) }
        }
        entry.aliases.removeAll()
    }

    func hostAddress(_ logical: Int64) -> Int { owners[logical] ?? 0 }

    func mutate<T>(_ host: Int, as kind: NativeRecordKind, create: Bool = false,
                   _ body: (Int64) throws -> T) throws -> T {
        let entry = try record(host, as: kind, create: create)
        let result = try body(entry.address)
        try project(entry)
        return result
    }

    func lookup(_ host: Int, as kind: NativeRecordKind) throws -> Int64 {
        try record(host, as: kind).address
    }

    func withBytes<T>(_ bytes: [UInt8], terminated: Bool = false, _ body: (Int64) throws -> T) throws -> T {
        let address = try kernel.allocate(Int64(bytes.count) + (terminated ? 1 : 0))
        defer { kernel.release(address) }
        try kernel.write(bytes, at: address)
        return try body(address)
    }

    func withString<T>(_ host: Int, _ body: (Int64) throws -> T) throws -> T {
        guard let source = nativePointer(host, CChar.self) else { throw KernelFault.invalidAddress }
        let count = strlen(source)
        let bytes = Array(UnsafeBufferPointer(start: source, count: count)).map(UInt8.init(bitPattern:))
        return try withBytes(bytes, terminated: true, body)
    }

    func withPacket<T>(_ host: Int, _ body: (Int64) throws -> T) throws -> T {
        guard let source = nativePointer(host, ogg_packet.self)?.pointee,
              source.bytes >= 0, source.bytes == 0 || source.packet != nil else { throw KernelFault.invalidAddress }
        let bytes = Array(UnsafeBufferPointer(start: source.packet, count: source.bytes))
        return try withBytes(bytes) { payload in
            let address = try kernel.allocate(48)
            defer { kernel.release(address) }
            try kernel.store(address, payload)
            try kernel.store(address + 8, Int64(source.bytes))
            try kernel.store(address + 16, Int64(source.b_o_s))
            try kernel.store(address + 24, Int64(source.e_o_s))
            try kernel.store(address + 32, Int64(source.granulepos))
            try kernel.store(address + 40, Int64(source.packetno))
            return try body(address)
        }
    }

    func outputPacket(_ address: Int64, to host: Int, storage: NativeStorage?, owned: Bool = false) throws {
        guard let output = nativePointer(host, ogg_packet.self) else { throw KernelFault.invalidAddress }
        let payload = try kernel.load(address, Int64.self)
        guard let count = Int(exactly: try kernel.load(address + 8, Int64.self)), count >= 0 else {
            throw KernelFault.invalidSize
        }
        let bytes = try kernel.bytes(at: payload, count: count)
        if owned {
            guard let copy = malloc(max(1, count))?.assumingMemoryBound(to: UInt8.self) else {
                throw KernelFault.invalidSize
            }
            for (index, byte) in bytes.enumerated() { copy[index] = byte }
            output.pointee.packet = copy
            kernel.release(payload)
        } else {
            output.pointee.packet = storage?.copy(bytes)
        }
        output.pointee.bytes = count
        output.pointee.b_o_s = try long(address + 16)
        output.pointee.e_o_s = try long(address + 24)
        output.pointee.granulepos = try kernel.load(address + 32, Int64.self)
        output.pointee.packetno = try kernel.load(address + 40, Int64.self)
    }

    func withOutputPacket(_ host: Int, owner: NativeRecord, category: String, success: Int32,
                          owned: Bool = false, _ body: (Int64) throws -> Int32) throws -> Int32 {
        if host == 0 { return try body(0) }
        let address = try kernel.allocate(48)
        defer { kernel.release(address) }
        let result = try body(address)
        if result == success { try outputPacket(address, to: host, storage: owned ? nil : owner.storage(category), owned: owned) }
        return result
    }

    func long(_ address: Int64) throws -> Int { Int(truncatingIfNeeded: try kernel.load(address, Int64.self)) }

    func versionString() throws -> Int {
        if let version { return version.1 }
        let storage = NativeStorage()
        let bytes = try kernel.stringBytes(at: kernel.port_vorbis_version_string())
        let address = Int(bitPattern: storage.copy(bytes + [0]))
        version = (storage, address)
        return address
    }

    func project(_ entry: NativeRecord) throws {
        let address = entry.address
        switch entry.kind {
        case .info:
            try projectInfo(address, host: entry.host, owner: entry)
        case .comment:
            try projectComment(address, host: entry.host, owner: entry)
        case .dsp:
            if let host = nativePointer(entry.host, vorbis_dsp_state.self) {
                try projectDSP(address, to: host, owner: entry)
            }
        case .block:
            if let host = nativePointer(entry.host, vorbis_block.self) {
                try projectBlock(address, to: host, owner: entry)
            }
        case .file:
            try projectFile(entry)
        }
    }

    func projectInfo(_ address: Int64, host: Int, owner: NativeRecord) throws {
        guard let target = nativePointer(host, vorbis_info.self) else { return }
        target.pointee.version = try kernel.load(address, Int32.self)
        target.pointee.channels = try kernel.load(address + 4, Int32.self)
        target.pointee.rate = try long(address + 8)
        target.pointee.bitrate_upper = try long(address + 16)
        target.pointee.bitrate_nominal = try long(address + 24)
        target.pointee.bitrate_lower = try long(address + 32)
        target.pointee.bitrate_window = try long(address + 40)
        target.pointee.codec_setup = try owner.opaque("setup-\(address)", present: kernel.load(address + 48, Int64.self) != 0)
    }

    func projectComment(_ address: Int64, host: Int, owner: NativeRecord) throws {
        guard let target = nativePointer(host, vorbis_comment.self) else { return }
        let count = try Int(kernel.load(address + 16, Int32.self))
        guard count >= 0 else { throw KernelFault.invalidSize }
        let list = try kernel.load(address, Int64.self)
        let lengths = try kernel.load(address + 8, Int64.self)
        let vendor = try kernel.load(address + 24, Int64.self)
        if owner.commentList == list, owner.commentVendor == vendor, owner.commentCount == count { return }
        let storage = owner.storage("comment-\(address)")
        owner.commentRanges.removeAll()
        var pointers: [UnsafeMutablePointer<CChar>?] = []
        var sizes: [Int32] = []
        for i in 0..<count {
            let text = try kernel.load(list + Int64(i) * 8, Int64.self)
            let size = try kernel.load(lengths + Int64(i) * 4, Int32.self)
            let copy = try storage.copy(kernel.bytes(at: text, count: Int(size)).map(CChar.init(bitPattern:)) + [0])
            pointers.append(copy)
            sizes.append(size)
            owner.commentRanges.append((text, Int(size), copy))
        }
        target.pointee.comments = Int32(count)
        target.pointee.user_comments = list == 0 ? nil : storage.copy(pointers + [nil])
        target.pointee.comment_lengths = lengths == 0 ? nil : storage.copy(sizes + [0])
        target.pointee.vendor = vendor == 0 ? nil : try storage.copy(kernel.stringBytes(at: vendor).map(CChar.init(bitPattern:)) + [0])
        owner.commentList = list
        owner.commentVendor = vendor
        owner.commentCount = count
    }

    func projectDSP(_ address: Int64, to host: UnsafeMutablePointer<vorbis_dsp_state>, owner: NativeRecord) throws {
        host.pointee.analysisp = try kernel.load(address, Int32.self)
        let info = try kernel.load(address + 8, Int64.self)
        if let native = owners[info] { host.pointee.vi = nativePointer(native, vorbis_info.self) }
        if info == 0 { host.pointee.vi = nil }
        host.pointee.pcm_storage = try kernel.load(address + 32, Int32.self)
        host.pointee.pcm_current = try kernel.load(address + 36, Int32.self)
        host.pointee.pcm_returned = try kernel.load(address + 40, Int32.self)
        host.pointee.preextrapolate = try kernel.load(address + 44, Int32.self)
        host.pointee.eofflag = try kernel.load(address + 48, Int32.self)
        host.pointee.lW = try long(address + 56)
        host.pointee.W = try long(address + 64)
        host.pointee.nW = try long(address + 72)
        host.pointee.centerW = try long(address + 80)
        host.pointee.granulepos = try kernel.load(address + 88, Int64.self)
        host.pointee.sequence = try kernel.load(address + 96, Int64.self)
        host.pointee.glue_bits = try kernel.load(address + 104, Int64.self)
        host.pointee.time_bits = try kernel.load(address + 112, Int64.self)
        host.pointee.floor_bits = try kernel.load(address + 120, Int64.self)
        host.pointee.res_bits = try kernel.load(address + 128, Int64.self)
        host.pointee.backend_state = try owner.opaque("backend-\(address)", present: kernel.load(address + 136, Int64.self) != 0)
    }

    func projectBlock(_ address: Int64, to host: UnsafeMutablePointer<vorbis_block>, owner: NativeRecord) throws {
        host.pointee.lW = try long(address + 48)
        host.pointee.W = try long(address + 56)
        host.pointee.nW = try long(address + 64)
        host.pointee.pcmend = try kernel.load(address + 72, Int32.self)
        host.pointee.mode = try kernel.load(address + 76, Int32.self)
        host.pointee.eofflag = try kernel.load(address + 80, Int32.self)
        host.pointee.granulepos = try kernel.load(address + 88, Int64.self)
        host.pointee.sequence = try kernel.load(address + 96, Int64.self)
        let dsp = try kernel.load(address + 104, Int64.self)
        if let native = owners[dsp] { host.pointee.vd = nativePointer(native, vorbis_dsp_state.self) }
        if dsp == 0 { host.pointee.vd = nil }
        host.pointee.localtop = try long(address + 120)
        host.pointee.localalloc = try long(address + 128)
        host.pointee.totaluse = try long(address + 136)
        host.pointee.glue_bits = try long(address + 152)
        host.pointee.time_bits = try long(address + 160)
        host.pointee.floor_bits = try long(address + 168)
        host.pointee.res_bits = try long(address + 176)
        host.pointee.`internal` = try owner.opaque("block-\(address)", present: kernel.load(address + 184, Int64.self) != 0)
    }
}
