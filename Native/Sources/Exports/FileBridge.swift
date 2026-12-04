import Foundation
#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif
import VorbisC
@_spi(Port) import VorbisNativeDSP

public typealias NativeFilter = @convention(c) (
    UnsafeMutablePointer<UnsafeMutablePointer<Float>?>?, Int, Int, UnsafeMutableRawPointer?
) -> Void

private func stdioCallbacks() -> ov_callbacks {
    ov_callbacks(read_func: { output, size, count, source in
        guard let file = source?.assumingMemoryBound(to: FILE.self) else { return 0 }
        return fread(output, size, count, file)
    }, seek_func: { source, offset, origin in
        guard let file = source?.assumingMemoryBound(to: FILE.self),
              let offset = off_t(exactly: offset) else { return -1 }
        return fseeko(file, offset, origin)
    }, close_func: { source in
        guard let file = source?.assumingMemoryBound(to: FILE.self) else { return -1 }
        return fclose(file)
    }, tell_func: { source in
        guard let file = source?.assumingMemoryBound(to: FILE.self) else { return -1 }
        return ftell(file)
    })
}

extension NativeBridge {
    func open(_ source: Int, file host: Int, initial: Int, count: Int,
              callbacks: ov_callbacks, testing: Bool) throws -> Int32 {
        guard let target = nativePointer(host, OggVorbis_File.self), count >= 0,
              initial != 0 || count == 0 else { return -131 }
        let data = UnsafeMutableRawPointer(bitPattern: source)
        var seek: ((Int64, Int32) throws -> Void)?
        var tell: (() throws -> Int64)?
        var close: (() -> Int32)?
        if let seekFunction = callbacks.seek_func {
            seek = { offset, origin in
                guard seekFunction(data, offset, origin) == 0 else { throw KernelFault.readFailure }
            }
        }
        if let tellFunction = callbacks.tell_func { tell = { Int64(tellFunction(data)) } }
        if let closeFunction = callbacks.close_func { close = { closeFunction(data) } }
        let adapter = CodecCallbacks(read: { size, count in
            guard let read = callbacks.read_func else { throw KernelFault.readFailure }
            let buffer = UnsafeMutableRawPointer.allocate(byteCount: size * count, alignment: 16)
            defer { buffer.deallocate() }
            errno = 0
            let result = read(buffer, size, count, data)
            guard (0...count).contains(result), result != 0 || errno == 0 else { throw KernelFault.readFailure }
            return Array(UnsafeRawBufferPointer(start: buffer, count: size * result))
        }, seek: seek, close: close, tell: tell)
        let entry = try record(host, as: .file, create: true)
        target.pointee = OggVorbis_File()
        let token = try kernel.register(adapter)
        entry.fileSource = token
        var opened = false
        defer {
            if !opened {
                // The caller still owns the source on a failed open.
                try? kernel.store(entry.address, Int64(0))
                _ = try? kernel.port_ov_clear(entry.address)
                remove(entry)
                target.pointee = OggVorbis_File()
            }
        }
        let configuration = try kernel.callbackRecord(for: adapter)
        defer { kernel.release(configuration) }
        let bytes = Array(UnsafeBufferPointer(start: nativePointer(initial, UInt8.self), count: count))
        let result = try withBytes(bytes) { input in
            let context = source == 0 ? 0 : token
            if testing { return try kernel.port_ov_test_callbacks(context, entry.address, input, Int64(count), configuration) }
            return try kernel.port_ov_open_callbacks(context, entry.address, input, Int64(count), configuration)
        }
        if result == 0 {
            target.pointee.datasource = data
            target.pointee.callbacks = callbacks
            try projectFile(entry)
            opened = true
        }
        return result
    }

    func openStdio(_ source: Int, file host: Int, initial: Int, count: Int, testing: Bool) throws -> Int32 {
        guard source != 0 else { return -131 }
        return try open(source, file: host, initial: initial, count: count,
                        callbacks: stdioCallbacks(), testing: testing)
    }

    func openPath(_ path: Int, file host: Int) throws -> Int32 {
        guard let path = nativePointer(path, CChar.self), let file = fopen(path, "rb") else { return -1 }
        var opened = false
        defer { if !opened { fclose(file) } }
        let result = try openStdio(Int(bitPattern: file), file: host, initial: 0, count: 0, testing: false)
        opened = result == 0
        return result
    }

    func clearFile(_ host: Int) throws -> Int32 {
        guard let target = nativePointer(host, OggVorbis_File.self) else { return 0 }
        guard let entry = try? record(host, as: .file) else { return 0 }
        defer { target.pointee = OggVorbis_File(); remove(entry) }
        return try kernel.port_ov_clear(entry.address)
    }

    func projectFile(_ entry: NativeRecord, reuseMetadata: Bool = false) throws {
        guard let host = nativePointer(entry.host, OggVorbis_File.self) else { return }
        let file = entry.address
        host.pointee.seekable = try kernel.load(file + 8, Int32.self)
        host.pointee.offset = try kernel.load(file + 16, Int64.self)
        host.pointee.end = try kernel.load(file + 24, Int64.self)
        host.pointee.links = try kernel.load(file + 64, Int32.self)
        host.pointee.pcm_offset = try kernel.load(file + 120, Int64.self)
        host.pointee.ready_state = try kernel.load(file + 128, Int32.self)
        host.pointee.current_serialno = try long(file + 136)
        host.pointee.current_link = try kernel.load(file + 144, Int32.self)
        host.pointee.bittrack = try kernel.load(file + 152, Double.self)
        host.pointee.samptrack = try kernel.load(file + 160, Double.self)
        let links = max(0, Int(host.pointee.links))
        let info = try kernel.load(file + 104, Int64.self)
        let comments = try kernel.load(file + 112, Int64.self)
        let headerState = try NativeFileHeaderState(links: kernel.load(file + 64, Int32.self),
                                                    ready: kernel.load(file + 128, Int32.self),
                                                    currentLink: kernel.load(file + 144, Int32.self))
        let basesChanged = info != entry.fileInfoBase || comments != entry.fileCommentBase
        let refreshMetadata = !reuseMetadata || basesChanged || headerState != entry.fileHeaderState
        if basesChanged {
            clearAliases(entry)
            entry.fileInfoBase = info
            entry.fileCommentBase = comments
            host.pointee.vi = info == 0 ? nil : entry.storage("file-info").copy(Array(repeating: vorbis_info(), count: max(1, links)))
            host.pointee.vc = comments == 0 ? nil : entry.storage("file-comments").copy(Array(repeating: vorbis_comment(), count: max(1, links)))
        }
        // A successful read in the same link preserves its header records.
        for index in 0..<(refreshMetadata ? max(1, links) : 0) {
            if let hostInfo = host.pointee.vi?.advanced(by: index) {
                let address = info + Int64(index) * 56
                let owner = alias(Int(bitPattern: hostInfo), logical: address, kind: .info, owner: entry)
                try project(owner)
            }
            if let hostComment = host.pointee.vc?.advanced(by: index) {
                let address = comments + Int64(index) * 32
                let owner = alias(Int(bitPattern: hostComment), logical: address, kind: .comment, owner: entry)
                try project(owner)
            }
        }
        entry.fileHeaderState = headerState
        // File setup owns these arrays. A successful read in the same link does not replace them.
        let indexFields = refreshMetadata ? [("offsets", 72), ("data", 80), ("serials", 88), ("lengths", 96)] : []
        for (key, offset) in indexFields {
            let base = try kernel.load(file + Int64(offset), Int64.self)
            if entry.fileArrayBases[key] == base { continue }
            entry.fileArrayBases[key] = base
            let count = base == 0 ? 0 : try kernel.bufferSize(base) / 8
            let values = try (0..<count).map { try kernel.load(base + Int64($0) * 8, Int64.self) }
            let storage = entry.storage(key)
            switch key {
            case "offsets": host.pointee.offsets = base == 0 ? nil : storage.copy(values)
            case "data": host.pointee.dataoffsets = base == 0 ? nil : storage.copy(values)
            case "serials": host.pointee.serialnos = base == 0 ? nil : storage.copy(values.map(Int.init(truncatingIfNeeded:)))
            default: host.pointee.pcmlengths = base == 0 ? nil : storage.copy(values)
            }
        }
        try withUnsafeMutablePointer(to: &host.pointee.vd) { try projectDSP(file + 576, to: $0, owner: entry) }
        try withUnsafeMutablePointer(to: &host.pointee.vb) { try projectBlock(file + 720, to: $0, owner: entry) }
    }

    func linkedRecord(_ host: Int, link: Int32, comments: Bool) throws -> Int {
        let file = try lookup(host, as: .file)
        let result = try comments ? kernel.port_ov_comment(file, link) : kernel.port_ov_info(file, link)
        return hostAddress(result)
    }

    func floatPlanes(_ planes: Int64, channels: Int, count: Int) throws -> [[Float]] {
        guard (0...255).contains(channels), count >= 0 else { throw KernelFault.invalidSize }
        return try (0..<channels).map {
            try kernel.floats(at: kernel.load(planes + Int64($0) * 8, Int64.self), count: count)
        }
    }

    func readFloat(_ host: Int, output: Int, count: Int32, link: Int) throws -> Int {
        guard count >= 0 else { return -131 }
        let entry = try record(host, as: .file)
        let planes = try kernel.allocate(8)
        defer { kernel.release(planes) }
        let bitstream = try kernel.allocate(4)
        defer { kernel.release(bitstream) }
        let result = try kernel.port_ov_read_float(entry.address, output == 0 ? 0 : planes, count, bitstream)
        try projectFile(entry, reuseMetadata: result > 0)
        if result > 0 {
            if let output = nativePointer(output, UnsafeMutablePointer<UnsafeMutablePointer<Float>?>?.self) {
                let info = try kernel.port_ov_info(entry.address, -1)
                let channels = try Int(kernel.load(info + 4, Int32.self))
                let data = try floatPlanes(kernel.load(planes, Int64.self), channels: channels, count: Int(result))
                output.pointee = entry.storage("pcm").planes(data)
            }
            try nativePointer(link, Int32.self)?.pointee = kernel.load(bitstream, Int32.self)
        }
        return Int(result)
    }

    func readInteger(_ host: Int, output: Int, count: Int32, endian: Int32, word: Int32,
                     signed: Int32, link: Int, filter: NativeFilter? = nil, parameter: Int = 0) throws -> Int {
        guard let output = nativePointer(output, UInt8.self), count >= 0, word == 1 || word == 2 else { return -131 }
        let entry = try record(host, as: .file)
        let scratch = try kernel.acquireIntegerPCMOutput(count: Int64(count))
        defer { kernel.releaseIntegerPCMOutput(scratch) }
        let bytes = scratch.data
        let bitstream = scratch.link
        var token: Int64 = 0
        defer { if token != 0 { kernel.releaseFilter(token) } }
        if let filter {
            token = try kernel.filterToken { input in
                let storage = NativeStorage()
                let planes = storage.planes(input)
                let frames = input.first?.count ?? 0
                filter(planes, input.count, frames, UnsafeMutableRawPointer(bitPattern: parameter))
                return input.indices.map { Array(UnsafeBufferPointer(start: planes[$0], count: frames)) }
            }
        }
        let result = try kernel.port_ov_read_filter(entry.address, bytes, count, endian, word, signed, bitstream,
                                                    token == 0 ? 0 : -5, token)
        try projectFile(entry, reuseMetadata: result > 0)
        if result > 0 {
            for (index, byte) in try kernel.bytes(at: bytes, count: Int(result)).enumerated() { output[index] = byte }
            try nativePointer(link, Int32.self)?.pointee = kernel.load(bitstream, Int32.self)
        }
        return Int(result)
    }
}
