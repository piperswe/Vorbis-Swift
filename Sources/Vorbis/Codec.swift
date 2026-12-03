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

final class Record {
    let kernel: Kernel
    let addr: Int64

    init(_ kernel: Kernel, _ count: Int64) throws {
        self.kernel = kernel
        addr = try kernel.allocate(count)
    }

    deinit { kernel.release(addr) }

    func set<T: CodecScalar>(_ value: T, at offset: Int64 = 0) throws {
        try kernel.store(addr + offset, value)
    }

    func get<T: CodecScalar>(_ type: T.Type, at offset: Int64 = 0) throws -> T {
        try kernel.load(addr + offset, type)
    }
}

public struct VorbisStreamInfo: Equatable, Sendable {
    public let channels: Int
    public let sampleRate: Int
    public let nominalBitrate: Int
    public let minimumBitrate: Int
    public let maximumBitrate: Int
    init(_ kernel: Kernel, _ address: Int64) throws {
        channels = Int(try kernel.load(address + (4), Int32.self))
        sampleRate = Int(try kernel.load(address + (8), Int64.self))
        maximumBitrate = Int(try kernel.load(address + (16), Int64.self))
        nominalBitrate = Int(try kernel.load(address + (24), Int64.self))
        minimumBitrate = Int(try kernel.load(address + (32), Int64.self))
    }
}

/// Comments retain their original order and bytes, including duplicate or non-UTF-8 entries.
public struct VorbisComments: Equatable, Sendable {
    public let vendor: [UInt8]
    public var entries: [[UInt8]]
    public init(entries: [[UInt8]] = []) { self.vendor = []; self.entries = entries }
    init(_ kernel: Kernel, _ address: Int64) throws {
        let vendorPointer = try kernel.load(address + (24), Int64.self)
        vendor = vendorPointer == 0 ? [] : try kernel.bytes(at: vendorPointer, count: Int(kernel.load(address + 20, Int32.self)))
        let count = Int(try kernel.load(address + (16), Int32.self))
        let list = try kernel.load(address + (0), Int64.self)
        let lengths = try kernel.load(address + (8), Int64.self)
        guard count >= 0 else { throw KernelFault.invalidSize }
        entries = try (0..<count).map { i in
            let p = try kernel.load(list + Int64(i) * 8, Int64.self)
            return try kernel.bytes(at: p, count: Int(kernel.load(lengths + Int64(i) * 4, Int32.self)))
        }
    }
    func populate(_ record: Record) throws {
        guard entries.count < Int(Int32.max), entries.allSatisfy({ $0.count < Int(Int32.max) }) else {
            throw VorbisError.invalidArgument
        }
        let kernel = record.kernel
        let list = try kernel.allocate(Int64(entries.count + 1) * 8)
        try record.set(list)
        let lengths = try kernel.allocate(Int64(entries.count + 1) * 4)
        try record.set(lengths, at: 8)
        for (i, entry) in entries.enumerated() {
            let p = try kernel.allocate(Int64(entry.count) + 1)
            try kernel.store(list + Int64(i) * 8, p)
            try kernel.store(lengths + Int64(i) * 4, Int32(entry.count))
            try kernel.write(entry, at: p)
            try record.set(Int32(i + 1), at: 16)
        }
    }
}

public struct VorbisPCM: Sendable, Equatable {
    public let channels: [[Float]]
    public let frameCount: Int
    init(_ kernel: Kernel, _ planes: Int64, channels: Int, count: Int) throws {
        frameCount = count
        guard (0...255).contains(channels) else { throw KernelFault.invalidSize }
        self.channels = try (0..<channels).map { channel in
            guard count > 0 else { return [] }
            let plane = try kernel.load(planes + Int64(channel * 8), Int64.self)
            return try kernel.floats(at: plane, count: count)
        }
    }
}

final class CodecState {
    let kernel = Kernel()
    let info, comments, dsp, block: Record

    init() throws {
        info = try Record(kernel, 56)
        comments = try Record(kernel, 32)
        dsp = try Record(kernel, 144)
        block = try Record(kernel, 192)
        try kernel.port_vorbis_info_init(info.addr)
        try kernel.port_vorbis_comment_init(comments.addr)
    }

    deinit {
        _ = try? kernel.port_vorbis_block_clear(block.addr)
        try? kernel.port_vorbis_dsp_clear(dsp.addr)
        try? kernel.port_vorbis_comment_clear(comments.addr)
        try? kernel.port_vorbis_info_clear(info.addr)
    }
}

func withPacket<T>(_ kernel: Kernel, _ packet: OggPacket, _ body: (Int64) throws -> T) throws -> T {
    let bytes = try Record(kernel, Int64(packet.bytes.count))
    try kernel.write(packet.bytes, at: bytes.addr)
    let record = try Record(kernel, 48)
    try record.set(bytes.addr)
    try record.set(Int64(packet.bytes.count), at: 8)
    try record.set(Int64(packet.isBeginning ? 1 : 0), at: 16)
    try record.set(Int64(packet.isEnd ? 1 : 0), at: 24)
    try record.set(packet.granulePosition, at: 32)
    try record.set(packet.number, at: 40)
    return try body(record.addr)
}

func copyPacket(_ record: Record) throws -> OggPacket {
    let n = try record.get(Int64.self, at: 8)
    guard let count = Int(exactly: n) else { throw KernelFault.invalidSize }
    return try OggPacket(record.kernel.bytes(at: record.get(Int64.self), count: count),
                         granulePosition: record.get(Int64.self, at: 32),
                         number: record.get(Int64.self, at: 40),
                         isBeginning: record.get(Int64.self, at: 16) != 0,
                         isEnd: record.get(Int64.self, at: 24) != 0)
}

public final class VorbisDecoder {
    private let state: CodecState
    private var kernel: Kernel { state.kernel }
    public let info: VorbisStreamInfo
    public let comments: VorbisComments
    public init(headers: [OggPacket], halfRate: Bool = false) throws {
        do {
            let state = try CodecState()
            self.state = state
            let kernel = state.kernel
            guard headers.count == 3 else { throw VorbisError.badHeader }
            for header in headers {
                guard header.bytes.count <= Int(Int32.max) else { throw VorbisError.badHeader }
                try withPacket(kernel, header) { try checked(kernel.port_vorbis_synthesis_headerin(state.info.addr, state.comments.addr, $0)) }
            }
            info = try VorbisStreamInfo(kernel, state.info.addr)
            comments = try VorbisComments(kernel, state.comments.addr)
            if halfRate { try checked(kernel.port_vorbis_synthesis_halfrate(state.info.addr, 1)) }
            try checked(kernel.port_vorbis_synthesis_init(state.dsp.addr, state.info.addr))
            try checked(kernel.port_vorbis_block_init(state.dsp.addr, state.block.addr))
        } catch is KernelFault { throw VorbisError.badHeader }
    }
    public func decode(_ packet: OggPacket) throws -> VorbisPCM {
        do {
            guard !packet.bytes.isEmpty, packet.bytes.count <= Int(Int32.max) else { throw VorbisError.badPacket }
            try withPacket(kernel, packet) { try checked(kernel.port_vorbis_synthesis(state.block.addr, $0)) }
            try checked(kernel.port_vorbis_synthesis_blockin(state.dsp.addr, state.block.addr))
            let planes = try Record(kernel, 8)
            let count = try kernel.port_vorbis_synthesis_pcmout(state.dsp.addr, planes.addr)
            guard count >= 0 else { throw VorbisError(count) }
            let pcm = try VorbisPCM(kernel, planes.get(Int64.self), channels: info.channels, count: Int(count))
            try checked(kernel.port_vorbis_synthesis_read(state.dsp.addr, count))
            return pcm
        } catch is KernelFault { throw VorbisError.badPacket }
    }
    public func restart() throws {
        do { try checked(kernel.port_vorbis_synthesis_restart(state.dsp.addr)) }
        catch is KernelFault { throw VorbisError.badPacket }
    }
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
    func apply(_ kernel: Kernel, to info: Int64) throws {
        guard enabled else { try checked(kernel.port_vorbis_encode_ctl(info, 0x15, 0)); return }
        let settings = try Record(kernel, 56)
        try checked(kernel.port_vorbis_encode_ctl(info, 0x14, settings.addr))
        try settings.set(Int32(1))
        for (offset, value) in [(8, minimumKilobitsPerSecond), (16, maximumKilobitsPerSecond),
                                (24, reservoirBits), (40, averageKilobitsPerSecond)] {
            if let value {
                guard (0...Int(Int32.max)).contains(value) else { throw VorbisError.invalidArgument }
                try settings.set(Int64(value), at: Int64(offset))
            }
        }
        for (offset, value) in [(32, reservoirBias), (48, averageDampingSeconds)] {
            if let value {
                guard value.isFinite else { throw VorbisError.invalidArgument }
                try settings.set(value, at: Int64(offset))
            }
        }
        try checked(kernel.port_vorbis_encode_ctl(info, 0x15, settings.addr))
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
    private let state: CodecState
    private var kernel: Kernel { state.kernel }
    public let headers: [OggPacket]
    public let info: VorbisStreamInfo
    private var finished = false
    public init(_ configuration: VorbisEncoderConfiguration, comments: VorbisComments = .init()) throws {
        do {
            let state = try CodecState()
            self.state = state
            let kernel = state.kernel
            let config = configuration
            guard (1...255).contains(config.channels), (1...Int(Int32.max)).contains(config.sampleRate) else {
                throw VorbisError.invalidArgument
            }
            let vi = state.info.addr, channels = Int64(config.channels), rate = Int64(config.sampleRate)
            switch config.mode {
            case .quality(let q):
                guard q.isFinite, (-0.1...1).contains(q) else { throw VorbisError.invalidArgument }
                try checked(kernel.port_vorbis_encode_setup_vbr(vi, channels, rate, q))
            case let .managed(minimum, nominal, maximum):
                try checked(kernel.port_vorbis_encode_setup_managed(vi, channels, rate, Int64(maximum ?? -1),
                                                             Int64(nominal), Int64(minimum ?? -1)))
            }
            let argument = try Record(kernel, 8)
            if let coupling = config.channelCoupling {
                try argument.set(Int32(coupling ? 1 : 0))
                try checked(kernel.port_vorbis_encode_ctl(vi, 0x41, argument.addr))
            }
            for (control, value) in [(Int32(0x21), config.lowpassKilohertz), (Int32(0x31), config.impulseBlockNoiseBias)] {
                if let value {
                    guard value.isFinite else { throw VorbisError.invalidArgument }
                    try argument.set(value)
                    try checked(kernel.port_vorbis_encode_ctl(vi, control, argument.addr))
                }
            }
            try config.bitrateManagement?.apply(kernel, to: vi)
            try checked(kernel.port_vorbis_encode_setup_init(vi))
            try comments.populate(state.comments)
            try checked(kernel.port_vorbis_analysis_init(state.dsp.addr, vi))
            try checked(kernel.port_vorbis_block_init(state.dsp.addr, state.block.addr))
            info = try VorbisStreamInfo(kernel, vi)
            let id = try Record(kernel, 48), tags = try Record(kernel, 48), setup = try Record(kernel, 48)
            try checked(kernel.port_vorbis_analysis_headerout(state.dsp.addr, state.comments.addr, id.addr, tags.addr, setup.addr))
            headers = try [id, tags, setup].map(copyPacket)
        } catch is KernelFault { throw VorbisError.invalidArgument }
    }
    /// Submit planar PCM in Vorbis channel order. An empty chunk has no effect.
    public func encode(_ channels: [[Float]]) throws -> [OggPacket] {
        do {
            guard !finished, channels.count == info.channels, let count = channels.first?.count,
                  count <= Int(Int32.max) / 4, channels.allSatisfy({ $0.count == count }) else {
                throw VorbisError.invalidArgument
            }
            guard count > 0 else { return [] }
            let buffer = try kernel.port_vorbis_analysis_buffer(state.dsp.addr, Int32(count))
            guard buffer != 0 else { throw VorbisError(-129) }
            for (i, samples) in channels.enumerated() {
                try kernel.writeFloats(samples, at: kernel.load(buffer + Int64(i) * 8, Int64.self))
            }
            try checked(kernel.port_vorbis_analysis_wrote(state.dsp.addr, Int32(count)))
            return try drain()
        } catch is KernelFault { throw VorbisError.invalidArgument }
    }
    public func finish() throws -> [OggPacket] {
        do {
            guard !finished else { return [] }
            finished = true
            try checked(kernel.port_vorbis_analysis_wrote(state.dsp.addr, 0))
            return try drain()
        } catch is KernelFault { throw VorbisError.invalidArgument }
    }
    private func drain() throws -> [OggPacket] {
        var packets: [OggPacket] = []
        let packet = try Record(kernel, 48)
        while try kernel.port_vorbis_analysis_blockout(state.dsp.addr, state.block.addr) == 1 {
            try checked(kernel.port_vorbis_analysis(state.block.addr, 0))
            try checked(kernel.port_vorbis_bitrate_addblock(state.block.addr))
            while try kernel.port_vorbis_bitrate_flushpacket(state.dsp.addr, packet.addr) == 1 {
                try packets.append(copyPacket(packet))
            }
        }
        return packets
    }
}
