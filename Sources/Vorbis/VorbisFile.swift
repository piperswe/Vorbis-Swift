import Foundation
@_spi(Port) import VorbisDSP

public protocol VorbisByteSource: AnyObject {
    /// Fill the prefix of the provided buffer and return the byte count, or zero at EOF.
    /// Preserve the buffer count. The reader reuses the array between calls.
    func read(into buffer: inout [UInt8]) throws -> Int
    func close()
}
public extension VorbisByteSource { func close() {} }
public enum VorbisSeekOrigin: Int32, Sendable { case start, current, end }
public protocol VorbisSeekableByteSource: VorbisByteSource {
    func seek(_ offset: Int64, from origin: VorbisSeekOrigin) throws
    func tell() throws -> Int64
}

private final class SourceBuffer {
    private var bytes: [UInt8] = []
    private let source: any VorbisByteSource

    init(_ source: any VorbisByteSource) { self.source = source }

    func read(size: Int, count: Int) throws -> [UInt8] {
        let capacity = size * count
        if bytes.count != capacity { bytes = [UInt8](repeating: 0, count: capacity) }
        let count = try source.read(into: &bytes)
        guard bytes.count == capacity, (0...capacity).contains(count) else { throw KernelFault.readFailure }
        return Array(bytes.prefix(count))
    }
}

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
    private let record: Record
    private var kernel: Kernel { record.kernel }
    private let sourceToken: Int64
    private var opened = false

    public convenience init(path: String) throws {
        guard let handle = try? FileHandle(forReadingFrom: URL(fileURLWithPath: path)) else {
            throw VorbisError(-1)
        }
        let kernel = Kernel()
        do { try self.init(kernel, callbacks: kernel.fileCallbacks(handle)) }
        catch { try? handle.close(); throw error }
    }

    /// With closeOnDeinit, ownership transfers after a successful open.
    public convenience init(source: any VorbisByteSource, closeOnDeinit: Bool = true) throws {
        let buffer = SourceBuffer(source)
        var seek: ((Int64, Int32) throws -> Void)?
        var tell: (() throws -> Int64)?
        if let seekable = source as? any VorbisSeekableByteSource {
            seek = { offset, origin in
                guard let origin = VorbisSeekOrigin(rawValue: origin) else { throw VorbisError.unseekable }
                try seekable.seek(offset, from: origin)
            }
            tell = { try seekable.tell() }
        }
        let callbacks = CodecCallbacks(read: buffer.read, seek: seek, close: closeOnDeinit ? {
            source.close()
            return 0
        } : nil, tell: tell)
        try self.init(Kernel(), callbacks: callbacks)
    }

    private init(_ kernel: Kernel, callbacks: CodecCallbacks) throws {
        do {
            record = try Record(kernel, 944)
            sourceToken = try kernel.register(callbacks)
            let callbackRecord = try kernel.callbackRecord(for: callbacks)
            defer { kernel.release(callbackRecord) }
            let status = try kernel.port_ov_open_callbacks(sourceToken, record.addr, 0, 0, callbackRecord)
            let failedRead = kernel.consumeReadFailure(sourceToken)
            if status != 0 && failedRead { throw VorbisError(-128) }
            try checked(status)
            opened = true
        } catch is KernelFault { throw VorbisError(-129) }
    }

    deinit {
        if opened { _ = try? kernel.port_ov_clear(record.addr) }
        kernel.unregister(sourceToken)
    }

    public var isSeekable: Bool { (try? kernel.port_ov_seekable(record.addr)) == 1 }
    public var linkCount: Int { Int((try? kernel.port_ov_streams(record.addr)) ?? 0) }
    public var rawPosition: Int64 { (try? kernel.port_ov_raw_tell(record.addr)) ?? -131 }
    public var framePosition: Int64 { (try? kernel.port_ov_pcm_tell(record.addr)) ?? -131 }
    public var timePosition: Double { (try? kernel.port_ov_time_tell(record.addr)) ?? -131 }
    public var halfRate: Bool { (try? kernel.port_ov_halfrate_p(record.addr)) == 1 }
    public func setHalfRate(_ enabled: Bool) throws {
        try fileOperation { try checked(kernel.port_ov_halfrate(record.addr, enabled ? 1 : 0)) }
    }
    public func info(link: Int32 = -1) throws -> VorbisStreamInfo {
        try fileOperation {
            let p = try kernel.port_ov_info(record.addr, link)
            guard p != 0 else { throw VorbisError.invalidArgument }
            return try VorbisStreamInfo(kernel, p)
        }
    }
    public func comments(link: Int32 = -1) throws -> VorbisComments {
        try fileOperation {
            let p = try kernel.port_ov_comment(record.addr, link)
            guard p != 0 else { throw VorbisError.invalidArgument }
            return try VorbisComments(kernel, p)
        }
    }
    public func headerByteCount(link: Int32) throws -> Int64 {
        guard isSeekable else { throw VorbisError.unseekable }
        guard link >= 0, Int(link) < linkCount else { throw VorbisError.invalidArgument }
        return try fileOperation {
            let starts = try record.get(Int64.self, at: 72)
            let audio = try record.get(Int64.self, at: 80)
            return try kernel.load(audio + Int64(link) * 8, Int64.self)
                - kernel.load(starts + Int64(link) * 8, Int64.self)
        }
    }
    public func serialNumber(link: Int32 = -1) -> Int64 { (try? kernel.port_ov_serialnumber(record.addr, link)) ?? -131 }
    public func bitrate(link: Int32 = -1) -> Int64 { (try? kernel.port_ov_bitrate(record.addr, link)) ?? -131 }
    public var instantaneousBitrate: Int64 { (try? kernel.port_ov_bitrate_instant(record.addr)) ?? -131 }
    public func rawTotal(link: Int32 = -1) throws -> Int64 {
        try fileOperation { try valid(kernel.port_ov_raw_total(record.addr, link)) }
    }
    public func frameTotal(link: Int32 = -1) throws -> Int64 {
        try fileOperation { try valid(kernel.port_ov_pcm_total(record.addr, link)) }
    }
    public func timeTotal(link: Int32 = -1) throws -> Double {
        try fileOperation {
            let result = try kernel.port_ov_time_total(record.addr, link)
            guard result >= 0 else { throw VorbisError(Int32(exactly: result) ?? -131) }
            return result
        }
    }
    public func seek(_ position: VorbisFilePosition, lapped: Bool = false) throws {
        try fileOperation {
            let p = record.addr
            let status: Int32
            switch position {
            case .byte(let n): status = try lapped ? kernel.port_ov_raw_seek_lap(p,n) : kernel.port_ov_raw_seek(p,n)
            case .frame(let n, false): status = try lapped ? kernel.port_ov_pcm_seek_lap(p,n) : kernel.port_ov_pcm_seek(p,n)
            case .frame(let n, true): status = try lapped ? kernel.port_ov_pcm_seek_page_lap(p,n) : kernel.port_ov_pcm_seek_page(p,n)
            case .time(let t, let page):
                guard t.isFinite else { throw VorbisError.invalidArgument }
                if page { status = try lapped ? kernel.port_ov_time_seek_page_lap(p,t) : kernel.port_ov_time_seek_page(p,t) }
                else { status = try lapped ? kernel.port_ov_time_seek_lap(p,t) : kernel.port_ov_time_seek(p,t) }
            }
            try checked(status)
        }
    }
    public func crosslap(to other: VorbisFile) throws {
        try fileOperation { try checked(kernel.crosslap(record.addr, to: other.kernel, file: other.record.addr)) }
    }
    public func read(maxFrames: Int = 4096) throws -> VorbisFilePCM? {
        guard maxFrames > 0, let count = Int32(exactly: maxFrames) else { throw VorbisError.invalidArgument }
        return try fileOperation {
            let planes = try Record(kernel, 8), link = try Record(kernel, 4)
            let n = try valid(kernel.port_ov_read_float(record.addr, planes.addr, count, link.addr))
            guard n > 0 else { return nil }
            let pcm = try VorbisPCM(kernel, planes.get(Int64.self), channels: info().channels, count: Int(n))
            return try VorbisFilePCM(pcm: pcm, link: Int(link.get(Int32.self)))
        }
    }

    /// Edit samples in place and preserve the frame count for each channel.
    public typealias Filter = (_ channel: Int, _ samples: inout [Float]) -> Void
    public func read(maxBytes: Int, format: VorbisIntegerPCMFormat,
                     filter: Filter? = nil) throws -> (bytes: [UInt8], link: Int)? {
        guard maxBytes > 0, let requested = Int32(exactly: maxBytes) else { throw VorbisError.invalidArgument }
        // One read can return at most a single Vorbis block.
        let count = min(requested, 8192 * 255 * 2)
        return try fileOperation {
            let output = try kernel.acquireIntegerPCMOutput(count: Int64(count))
            defer { kernel.releaseIntegerPCMOutput(output) }
            let word: Int32, sign: Int32, big: Int32
            switch format {
            case .eightBit(let signed): (word, sign, big) = (1, signed ? 1 : 0, 0)
            case .sixteenBit(let signed, let bigEndian): (word, sign, big) = (2, signed ? 1 : 0, bigEndian ? 1 : 0)
            }
            let n: Int64
            if let filter {
                let token = try kernel.filterToken { input in
                    var output = input
                    for i in output.indices {
                        let frames = output[i].count
                        filter(i, &output[i])
                        guard output[i].count == frames else { throw VorbisError.invalidArgument }
                    }
                    return output
                }
                defer { kernel.releaseFilter(token) }
                n = try kernel.port_ov_read_filter(record.addr, output.data, count, big, word, sign, output.link, -5, token)
            } else {
                n = try kernel.port_ov_read(record.addr, output.data, count, big, word, sign, output.link)
            }
            guard try valid(n) > 0 else { return nil }
            return try (kernel.bytes(at: output.data, count: Int(n)), Int(kernel.load(output.link, Int32.self)))
        }
    }

    private func fileOperation<T>(_ body: () throws -> T) throws -> T {
        do {
            let result = try body()
            if kernel.consumeReadFailure(sourceToken) { throw VorbisError(-128) }
            return result
        } catch {
            if kernel.consumeReadFailure(sourceToken) { throw VorbisError(-128) }
            if case KernelFault.invalidSize = error { throw VorbisError.invalidArgument }
            if error is KernelFault { throw VorbisError(-129) }
            throw error
        }
    }

    private func valid(_ n: Int64) throws -> Int64 {
        guard n >= 0 else { throw VorbisError(Int32(exactly: n) ?? -129) }
        return n
    }
}
