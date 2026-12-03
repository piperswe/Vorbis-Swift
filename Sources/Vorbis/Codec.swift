import Foundation
import Ogg
@_spi(Port) import VorbisDSP

/// The original libvorbis status code is available for callback and stream errors.
public struct VorbisError: Error, Equatable, Sendable {
    public let code: Int32
    public init(_ code: Int32) { self.code = code }
    public static let invalidArgument = VorbisError(-131)
    public static let badHeader = VorbisError(-133)
    public static let badPacket = VorbisError(-136)
    public static let hole = VorbisError(-3)
    public static let unseekable = VorbisError(-138)
}

func checked(_ code: Int32) throws {
    guard code == 0 else { throw VorbisError(code) }
}

func location(_ p: UnsafeRawPointer?) -> Int64 { Int64(Int(bitPattern: p)) }
func raw(_ address: Int64) -> UnsafeMutableRawPointer {
    UnsafeMutableRawPointer(bitPattern: Int(address))!
}
func field<T>(_ base: Int64, _ offset: Int, as: T.Type) -> T {
    raw(base).loadUnaligned(fromByteOffset: offset, as: T.self)
}
/// Storage for an LP64 reference record. The Swift interface always owns it.
final class Record {
    let storage: UnsafeMutableRawPointer
    var addr: Int64 { location(storage) }
    init(_ bytes: Int) {
        storage = .allocate(byteCount: bytes, alignment: 16)
        storage.initializeMemory(as: UInt8.self, repeating: 0, count: bytes)
    }
    deinit { storage.deallocate() }
    func set<T>(_ value: T, at offset: Int = 0) { storage.storeBytes(of: value, toByteOffset: offset, as: T.self) }
}

public struct VorbisStreamInfo: Equatable, Sendable {
    public let channels: Int
    public let sampleRate: Int
    public let nominalBitrate: Int
    public let minimumBitrate: Int
    public let maximumBitrate: Int
    init(_ address: Int64) {
        channels = Int(field(address, 4, as: Int32.self))
        sampleRate = Int(field(address, 8, as: Int64.self))
        maximumBitrate = Int(field(address, 16, as: Int64.self))
        nominalBitrate = Int(field(address, 24, as: Int64.self))
        minimumBitrate = Int(field(address, 32, as: Int64.self))
    }
}

/// Comments retain their original order and bytes, including duplicate or non-UTF-8 entries.
public struct VorbisComments: Equatable, Sendable {
    public let vendor: [UInt8]
    public var entries: [[UInt8]]
    public init(entries: [[UInt8]] = []) { self.vendor = []; self.entries = entries }
    init(_ address: Int64) {
        let vendorPointer = field(address, 24, as: Int64.self)
        vendor = vendorPointer == 0 ? [] : Array(UnsafeBufferPointer(
            start: raw(vendorPointer).assumingMemoryBound(to: UInt8.self),
            count: Int(field(address, 20, as: Int32.self))))
        let count = Int(field(address, 16, as: Int32.self))
        let list = field(address, 0, as: Int64.self)
        let lengths = field(address, 8, as: Int64.self)
        entries = (0..<count).map { i in
            let p = field(list, i * 8, as: Int64.self)
            return Array(UnsafeBufferPointer(start: raw(p).assumingMemoryBound(to: UInt8.self),
                         count: Int(field(lengths, i * 4, as: Int32.self))))
        }
    }
    func populate(_ record: Record) throws {
        guard entries.count < Int(Int32.max), entries.allSatisfy({ $0.count < Int(Int32.max) }) else {
            throw VorbisError.invalidArgument
        }
        let list = calloc(entries.count + 1, 8)!
        let lengths = calloc(entries.count + 1, 4)!
        record.set(location(list)); record.set(location(lengths), at: 8)
        record.set(Int32(entries.count), at: 16)
        for (i, entry) in entries.enumerated() {
            let p = calloc(entry.count + 1, 1)!
            entry.withUnsafeBytes { bytes in
                if let src = bytes.baseAddress { p.copyMemory(from: src, byteCount: bytes.count) }
            }
            list.storeBytes(of: location(p), toByteOffset: i * 8, as: Int64.self)
            lengths.storeBytes(of: Int32(entry.count), toByteOffset: i * 4, as: Int32.self)
        }
    }
}

public struct VorbisPCM: Sendable, Equatable {
    public let channels: [[Float]]
    public let frameCount: Int
    init(_ planes: Int64, channels: Int, count: Int) {
        frameCount = count
        self.channels = (0..<channels).map { channel in
            guard count > 0 else { return [] }
            let plane = field(planes, channel * 8, as: Int64.self)
            return Array(UnsafeBufferPointer(start: raw(plane).assumingMemoryBound(to: Float.self), count: count))
        }
    }
}

final class CodecState {
    let info = Record(56), comments = Record(32), dsp = Record(144), block = Record(192)
    init() {
        port_vorbis_info_init(info.addr)
        port_vorbis_comment_init(comments.addr)
    }
    deinit {
        _ = port_vorbis_block_clear(block.addr)
        port_vorbis_dsp_clear(dsp.addr)
        port_vorbis_comment_clear(comments.addr)
        port_vorbis_info_clear(info.addr)
    }
}

func withPacket<T>(_ packet: OggPacket, _ body: (Int64) throws -> T) rethrows -> T {
    try packet.bytes.withUnsafeBufferPointer { bytes in
        let record = Record(48)
        record.set(location(bytes.baseAddress))
        record.set(Int64(bytes.count), at: 8)
        record.set(Int64(packet.isBeginning ? 1 : 0), at: 16)
        record.set(Int64(packet.isEnd ? 1 : 0), at: 24)
        record.set(packet.granulePosition, at: 32)
        record.set(packet.number, at: 40)
        return try body(record.addr)
    }
}

func copyPacket(_ record: Record) -> OggPacket {
    let p = record.addr
    let n = Int(field(p, 8, as: Int64.self))
    let content = n == 0 ? [] : Array(UnsafeBufferPointer(
        start: raw(field(p, 0, as: Int64.self)).assumingMemoryBound(to: UInt8.self), count: n))
    return OggPacket(content, granulePosition: field(p, 32, as: Int64.self),
                     number: field(p, 40, as: Int64.self), isBeginning: field(p, 16, as: Int64.self) != 0,
                     isEnd: field(p, 24, as: Int64.self) != 0)
}

public final class VorbisDecoder {
    private let state = CodecState()
    public let info: VorbisStreamInfo
    public let comments: VorbisComments
    public init(headers: [OggPacket], halfRate: Bool = false) throws {
        let state = self.state
        guard headers.count == 3 else { throw VorbisError.badHeader }
        for header in headers {
            guard header.bytes.count <= Int(Int32.max) else { throw VorbisError.badHeader }
            try withPacket(header) { try checked(port_vorbis_synthesis_headerin(state.info.addr, state.comments.addr, $0)) }
        }
        info = VorbisStreamInfo(state.info.addr)
        comments = VorbisComments(state.comments.addr)
        if halfRate { try checked(port_vorbis_synthesis_halfrate(state.info.addr, 1)) }
        try checked(port_vorbis_synthesis_init(state.dsp.addr, state.info.addr))
        try checked(port_vorbis_block_init(state.dsp.addr, state.block.addr))
    }
    public func decode(_ packet: OggPacket) throws -> VorbisPCM {
        guard !packet.bytes.isEmpty, packet.bytes.count <= Int(Int32.max) else { throw VorbisError.badPacket }
        try withPacket(packet) { try checked(port_vorbis_synthesis(state.block.addr, $0)) }
        try checked(port_vorbis_synthesis_blockin(state.dsp.addr, state.block.addr))
        let planes = Record(8)
        let count = port_vorbis_synthesis_pcmout(state.dsp.addr, planes.addr)
        guard count >= 0 else { throw VorbisError(count) }
        let pcm = VorbisPCM(field(planes.addr, 0, as: Int64.self), channels: info.channels, count: Int(count))
        try checked(port_vorbis_synthesis_read(state.dsp.addr, count))
        return pcm
    }
    public func restart() throws { try checked(port_vorbis_synthesis_restart(state.dsp.addr)) }
}

/// Overrides for the reference bitrate manager. Omitted values inherit the selected mode.
public struct VorbisBitrateManagement: Sendable {
    public var enabled: Bool
    public var minimumKilobitsPerSecond: Int?
    public var maximumKilobitsPerSecond: Int?
    public var averageKilobitsPerSecond: Int?
    public var reservoirBits: Int?
    public var reservoirBias: Double?
    public var averageDampingSeconds: Double?
    public init(enabled: Bool = true) { self.enabled = enabled }
    func apply(to info: Int64) throws {
        guard enabled else { try checked(port_vorbis_encode_ctl(info, 0x15, 0)); return }
        let settings = Record(56)
        try checked(port_vorbis_encode_ctl(info, 0x14, settings.addr))
        settings.set(Int32(1))
        for (offset, value) in [(8, minimumKilobitsPerSecond), (16, maximumKilobitsPerSecond),
                                (24, reservoirBits), (40, averageKilobitsPerSecond)] {
            if let value {
                guard (0...Int(Int32.max)).contains(value) else { throw VorbisError.invalidArgument }
                settings.set(Int64(value), at: offset)
            }
        }
        for (offset, value) in [(32, reservoirBias), (48, averageDampingSeconds)] {
            if let value {
                guard value.isFinite else { throw VorbisError.invalidArgument }
                settings.set(value, at: offset)
            }
        }
        try checked(port_vorbis_encode_ctl(info, 0x15, settings.addr))
    }
}

public struct VorbisEncoderConfiguration: Sendable {
    public enum Mode: Sendable {
        case quality(Float)
        /// Bits per second. Omit a bound to leave it unconstrained.
        case managed(minimum: Int?, nominal: Int, maximum: Int?)
    }
    public var sampleRate: Int
    public var channels: Int
    public var mode: Mode
    public var bitrateManagement: VorbisBitrateManagement?
    public var lowpassKilohertz: Double?
    public var impulseBlockNoiseBias: Double?
    public var channelCoupling: Bool?
    public init(sampleRate: Int, channels: Int, mode: Mode = .quality(0.4)) {
        self.sampleRate = sampleRate; self.channels = channels; self.mode = mode
    }
}

public final class VorbisEncoder {
    private let state = CodecState()
    public let headers: [OggPacket]
    public let info: VorbisStreamInfo
    private var finished = false
    public init(_ configuration: VorbisEncoderConfiguration, comments: VorbisComments = .init()) throws {
        let config = configuration
        guard (1...255).contains(config.channels), (1...Int(Int32.max)).contains(config.sampleRate) else {
            throw VorbisError.invalidArgument
        }
        let vi = state.info.addr, channels = Int64(config.channels), rate = Int64(config.sampleRate)
        switch config.mode {
        case .quality(let q):
            guard q.isFinite, (-0.1...1).contains(q) else { throw VorbisError.invalidArgument }
            try checked(port_vorbis_encode_setup_vbr(vi, channels, rate, q))
        case let .managed(minimum, nominal, maximum):
            try checked(port_vorbis_encode_setup_managed(vi, channels, rate, Int64(maximum ?? -1),
                                                         Int64(nominal), Int64(minimum ?? -1)))
        }
        let argument = Record(8)
        if let coupling = config.channelCoupling {
            argument.set(Int32(coupling ? 1 : 0))
            try checked(port_vorbis_encode_ctl(vi, 0x41, argument.addr))
        }
        for (control, value) in [(Int32(0x21), config.lowpassKilohertz), (Int32(0x31), config.impulseBlockNoiseBias)] {
            if let value {
                guard value.isFinite else { throw VorbisError.invalidArgument }
                argument.set(value)
                try checked(port_vorbis_encode_ctl(vi, control, argument.addr))
            }
        }
        try config.bitrateManagement?.apply(to: vi)
        try checked(port_vorbis_encode_setup_init(vi))
        try comments.populate(state.comments)
        try checked(port_vorbis_analysis_init(state.dsp.addr, vi))
        try checked(port_vorbis_block_init(state.dsp.addr, state.block.addr))
        info = VorbisStreamInfo(vi)
        let id = Record(48), tags = Record(48), setup = Record(48)
        try checked(port_vorbis_analysis_headerout(state.dsp.addr, state.comments.addr, id.addr, tags.addr, setup.addr))
        headers = [id, tags, setup].map(copyPacket)
    }
    /// Submit planar PCM in Vorbis channel order. An empty chunk has no effect.
    public func encode(_ channels: [[Float]]) throws -> [OggPacket] {
        guard !finished, channels.count == info.channels, let count = channels.first?.count,
              count <= Int(Int32.max) / 4, channels.allSatisfy({ $0.count == count }) else {
            throw VorbisError.invalidArgument
        }
        guard count > 0 else { return [] }
        let buffer = port_vorbis_analysis_buffer(state.dsp.addr, Int32(count))
        guard buffer != 0 else { throw VorbisError(-129) }
        for (i, samples) in channels.enumerated() {
            samples.withUnsafeBytes { bytes in
                raw(field(buffer, i * 8, as: Int64.self)).copyMemory(from: bytes.baseAddress!, byteCount: bytes.count)
            }
        }
        try checked(port_vorbis_analysis_wrote(state.dsp.addr, Int32(count)))
        return try drain()
    }
    public func finish() throws -> [OggPacket] {
        guard !finished else { return [] }
        finished = true
        try checked(port_vorbis_analysis_wrote(state.dsp.addr, 0))
        return try drain()
    }
    private func drain() throws -> [OggPacket] {
        var packets: [OggPacket] = []
        let packet = Record(48)
        while port_vorbis_analysis_blockout(state.dsp.addr, state.block.addr) == 1 {
            try checked(port_vorbis_analysis(state.block.addr, 0))
            try checked(port_vorbis_bitrate_addblock(state.block.addr))
            while port_vorbis_bitrate_flushpacket(state.dsp.addr, packet.addr) == 1 {
                packets.append(copyPacket(packet))
            }
        }
        return packets
    }
}
