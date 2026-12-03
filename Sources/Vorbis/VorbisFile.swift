import Foundation
@_spi(Port) import VorbisDSP

public protocol VorbisByteSource: AnyObject {
    /// Return the number of bytes copied, or zero at end of input.
    func read(into buffer: UnsafeMutableRawBufferPointer) throws -> Int
    func close()
}
public extension VorbisByteSource { func close() {} }
public enum VorbisSeekOrigin: Int32, Sendable { case start, current, end }
public protocol VorbisSeekableByteSource: VorbisByteSource {
    func seek(_ offset: Int64, from origin: VorbisSeekOrigin) throws
    func tell() throws -> Int64
}

private final class SourceContext {
    let source: any VorbisByteSource
    init(_ source: any VorbisByteSource) { self.source = source }
    static func get(_ address: Int64) -> SourceContext {
        Unmanaged<SourceContext>.fromOpaque(raw(address)).takeUnretainedValue()
    }
}
private typealias ReadCallback = @convention(c) (Int64, Int64, Int64, Int64) -> Int64
private typealias SeekCallback = @convention(c) (Int64, Int64, Int32) -> Int32
private typealias CloseCallback = @convention(c) (Int64) -> Int32
private typealias TellCallback = @convention(c) (Int64) -> Int64
private let readSource: ReadCallback = { dst, size, count, ctx in
    guard size > 0, count > 0, count <= Int64(Int.max) / size else { return 0 }
    do {
        let capacity = Int(size * count)
        let n = try SourceContext.get(ctx).source.read(into: .init(start: raw(dst), count: capacity))
        guard (0...capacity).contains(n) else { throw VorbisError.invalidArgument }
        return Int64(n) / size
    } catch { errno = EIO; return 0 }
}
private let seekSource: SeekCallback = { ctx, offset, origin in
    guard let source = SourceContext.get(ctx).source as? any VorbisSeekableByteSource,
          let origin = VorbisSeekOrigin(rawValue: origin) else { return -1 }
    do { try source.seek(offset, from: origin); return 0 } catch { return -1 }
}
private let tellSource: TellCallback = { ctx in
    guard let source = SourceContext.get(ctx).source as? any VorbisSeekableByteSource else { return -1 }
    return (try? source.tell()) ?? -1
}
private let closeSource: CloseCallback = { ctx in SourceContext.get(ctx).source.close(); return 0 }

public struct VorbisFilePCM: Sendable {
    public let pcm: VorbisPCM
    public let link: Int
}
public enum VorbisIntegerPCMFormat: Sendable {
    case eightBit(signed: Bool)
    case sixteenBit(signed: Bool, bigEndian: Bool)
}
public enum VorbisFilePosition: Sendable {
    case byte(Int64)
    case frame(Int64, pageBoundary: Bool = false)
    case time(Double, pageBoundary: Bool = false)
}

/// A logical stream can change its format at a link boundary. Each read returns
/// data from a single link. Frame positions always use the original sample rate.
public final class VorbisFile {
    private let record = Record(944)
    private let context: SourceContext?
    private var opened = false
    public init(path: String) throws {
        context = nil
        let state = record.addr
        try path.withCString { try checked(port_ov_fopen(location($0), state)) }
        opened = true
    }
    /// With closeOnDeinit, ownership transfers after a successful open.
    public init(source: any VorbisByteSource, closeOnDeinit: Bool = true) throws {
        let context = SourceContext(source)
        self.context = context
        let callbacks = Record(32)
        callbacks.set(Int64(unsafeBitCast(readSource, to: Int.self)))
        if source is any VorbisSeekableByteSource {
            callbacks.set(Int64(unsafeBitCast(seekSource, to: Int.self)), at: 8)
            callbacks.set(Int64(unsafeBitCast(tellSource, to: Int.self)), at: 24)
        }
        if closeOnDeinit { callbacks.set(Int64(unsafeBitCast(closeSource, to: Int.self)), at: 16) }
        try checked(port_ov_open_callbacks(location(Unmanaged.passUnretained(context).toOpaque()),
                                           record.addr, 0, 0, callbacks.addr))
        opened = true
    }
    deinit { if opened { _ = port_ov_clear(record.addr) } }
    public var isSeekable: Bool { port_ov_seekable(record.addr) != 0 }
    public var linkCount: Int { Int(port_ov_streams(record.addr)) }
    public var rawPosition: Int64 { port_ov_raw_tell(record.addr) }
    public var framePosition: Int64 { port_ov_pcm_tell(record.addr) }
    public var timePosition: Double { port_ov_time_tell(record.addr) }
    public var halfRate: Bool { port_ov_halfrate_p(record.addr) != 0 }
    public func setHalfRate(_ enabled: Bool) throws { try checked(port_ov_halfrate(record.addr, enabled ? 1 : 0)) }
    public func info(link: Int32 = -1) throws -> VorbisStreamInfo {
        let p = port_ov_info(record.addr, link)
        guard p != 0 else { throw VorbisError.invalidArgument }
        return VorbisStreamInfo(p)
    }
    public func comments(link: Int32 = -1) throws -> VorbisComments {
        let p = port_ov_comment(record.addr, link)
        guard p != 0 else { throw VorbisError.invalidArgument }
        return VorbisComments(p)
    }
    public func headerByteCount(link: Int32) throws -> Int64 {
        guard isSeekable else { throw VorbisError.unseekable }
        guard link >= 0, Int(link) < linkCount else { throw VorbisError.invalidArgument }
        let starts = field(record.addr, 72, as: Int64.self)
        let audio = field(record.addr, 80, as: Int64.self)
        return field(audio, Int(link) * 8, as: Int64.self) - field(starts, Int(link) * 8, as: Int64.self)
    }
    public func serialNumber(link: Int32 = -1) -> Int64 { port_ov_serialnumber(record.addr, link) }
    public func bitrate(link: Int32 = -1) -> Int64 { port_ov_bitrate(record.addr, link) }
    public var instantaneousBitrate: Int64 { port_ov_bitrate_instant(record.addr) }
    public func rawTotal(link: Int32 = -1) throws -> Int64 { try valid(port_ov_raw_total(record.addr, link)) }
    public func frameTotal(link: Int32 = -1) throws -> Int64 { try valid(port_ov_pcm_total(record.addr, link)) }
    public func timeTotal(link: Int32 = -1) throws -> Double {
        let result = port_ov_time_total(record.addr, link)
        guard result >= 0 else { throw VorbisError(Int32(result)) }
        return result
    }
    public func seek(_ position: VorbisFilePosition, lapped: Bool = false) throws {
        let p = record.addr
        let status: Int32
        switch position {
        case .byte(let n): status = lapped ? port_ov_raw_seek_lap(p,n) : port_ov_raw_seek(p,n)
        case .frame(let n, false): status = lapped ? port_ov_pcm_seek_lap(p,n) : port_ov_pcm_seek(p,n)
        case .frame(let n, true): status = lapped ? port_ov_pcm_seek_page_lap(p,n) : port_ov_pcm_seek_page(p,n)
        case .time(let t, let page):
            guard t.isFinite else { throw VorbisError.invalidArgument }
            if page { status = lapped ? port_ov_time_seek_page_lap(p,t) : port_ov_time_seek_page(p,t) }
            else { status = lapped ? port_ov_time_seek_lap(p,t) : port_ov_time_seek(p,t) }
        }
        try checked(status)
    }
    public func crosslap(to other: VorbisFile) throws { try checked(port_ov_crosslap(record.addr, other.record.addr)) }
    public func read(maxFrames: Int = 4096) throws -> VorbisFilePCM? {
        guard maxFrames > 0, let count = Int32(exactly: maxFrames) else { throw VorbisError.invalidArgument }
        let planes = Record(8), link = Record(4)
        let n = try valid(port_ov_read_float(record.addr, planes.addr, count, link.addr))
        guard n > 0 else { return nil }
        let pcm = VorbisPCM(field(planes.addr, 0, as: Int64.self), channels: try info().channels, count: Int(n))
        return VorbisFilePCM(pcm: pcm, link: Int(field(link.addr, 0, as: Int32.self)))
    }
    public typealias Filter = (_ channel: Int, _ samples: UnsafeMutableBufferPointer<Float>) -> Void
    public func read(maxBytes: Int, format: VorbisIntegerPCMFormat,
                     filter: Filter? = nil) throws -> (bytes: [UInt8], link: Int)? {
        guard maxBytes > 0, let count = Int32(exactly: maxBytes) else { throw VorbisError.invalidArgument }
        let buffer = Record(maxBytes), link = Record(4)
        let word: Int32, sign: Int32, big: Int32
        switch format {
        case .eightBit(let signed): (word,sign,big) = (1,signed ? 1 : 0,0)
        case .sixteenBit(let signed, let bigEndian): (word,sign,big) = (2,signed ? 1 : 0,bigEndian ? 1 : 0)
        }
        let n: Int64
        if let filter {
            let context = FilterContext(filter)
            n = withExtendedLifetime(context) {
                port_ov_read_filter(record.addr, buffer.addr, count, big, word, sign, link.addr,
                                    Int64(unsafeBitCast(filterPlanes, to: Int.self)),
                                    location(Unmanaged.passUnretained(context).toOpaque()))
            }
        } else { n = port_ov_read(record.addr, buffer.addr, count, big, word, sign, link.addr) }
        guard try valid(n) > 0 else { return nil }
        return (Array(UnsafeBufferPointer(start: buffer.storage.assumingMemoryBound(to: UInt8.self), count: Int(n))),
                Int(field(link.addr, 0, as: Int32.self)))
    }
    private func valid(_ n: Int64) throws -> Int64 {
        guard n >= 0 else { throw VorbisError(Int32(n)) }
        return n
    }
}
private final class FilterContext {
    let callback: VorbisFile.Filter
    init(_ callback: @escaping VorbisFile.Filter) { self.callback = callback }
}
private let filterPlanes: @convention(c) (Int64, Int64, Int64, Int64) -> Void = { planes, channels, frames, ctx in
    let box = Unmanaged<FilterContext>.fromOpaque(raw(ctx)).takeUnretainedValue()
    for i in 0..<Int(channels) {
        let p = field(planes, i * 8, as: Int64.self)
        box.callback(i, .init(start: raw(p).assumingMemoryBound(to: Float.self), count: Int(frames)))
    }
}
