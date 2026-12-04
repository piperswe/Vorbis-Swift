import Ogg

struct OggReadState {
    var reader: PacketBitReader
}

final class OggWriteState {
    let writer = OggBitWriter()
    var exported: Int64 = 0
}

final class OggSyncState {
    let sync = OggSync()
    var pending: Int64 = 0
    var pageBytes: Int64 = 0
}

final class OggStreamState {
    let stream: OggStreamDecoder
    var packetBytes: Int64 = 0

    init(serial: Int32) { stream = OggStreamDecoder(serialNumber: UInt32(bitPattern: serial)) }
}

extension Kernel {
    func port_oggpack_writeinit(_ p: Int64) throws {
        try port_oggpack_writeclear(p)
        bitWriters[p] = OggWriteState()
    }

    func port_oggpack_writeclear(_ p: Int64) throws {
        if let old = bitWriters.removeValue(forKey: p) { release(old.exported) }
    }

    func port_oggpack_write(_ p: Int64, _ value: Int64, _ bits: Int32) throws {
        guard let writer = bitWriters[p], (0...32).contains(bits),
              writer.writer.write(UInt32(truncatingIfNeeded: value), bits: Int(bits)) else {
            throw KernelFault.invalidReferenceState
        }
    }

    func port_oggpack_writetrunc(_ p: Int64, _ bits: Int64) throws {
        guard let writer = bitWriters[p], let n = Int(exactly: bits), writer.writer.truncate(to: n) else {
            throw KernelFault.invalidReferenceState
        }
    }

    func port_oggpack_reset(_ p: Int64) throws { try port_oggpack_writetrunc(p, 0) }

    func port_oggpack_readinit(_ p: Int64, _ bytes: Int64, _ count: Int32) throws {
        bitReaders[p] = .init(reader: try packetReader(at: bytes, count: Int(count)))
        try store(p + 32, Int64(count))
    }

    func port_oggpack_get_buffer(_ p: Int64) throws -> Int64 {
        guard let writer = bitWriters[p] else { throw KernelFault.invalidReferenceState }
        release(writer.exported)
        let bytes = writer.writer.bytes
        writer.exported = try allocate(Int64(bytes.count))
        try write(bytes, at: writer.exported)
        return writer.exported
    }

    func port_oggpack_bytes(_ p: Int64) throws -> Int64 {
        if let writer = bitWriters[p] { return Int64(writer.writer.byteCount) }
        if let reader = bitReaders[p] { return Int64(reader.reader.byteCount) }
        throw KernelFault.invalidReferenceState
    }

    func port_oggpack_look(_ p: Int64, _ bits: Int32) throws -> Int64 {
        bitReaders[p]?.reader.look(bits: Int(bits)).map(Int64.init) ?? -1
    }

    func port_oggpack_adv(_ p: Int64, _ bits: Int32) throws {
        _ = bitReaders[p]?.reader.advance(bits: Int(bits))
    }

    func port_oggpack_read(_ p: Int64, _ bits: Int32) throws -> Int64 {
        bitReaders[p]?.reader.read(bits: Int(bits)).map(Int64.init) ?? -1
    }

    func port_ogg_sync_init(_ p: Int64) throws -> Int32 {
        _ = try port_ogg_sync_clear(p)
        syncs[p] = OggSyncState()
        return 0
    }

    func port_ogg_sync_clear(_ p: Int64) throws -> Int32 {
        if let state = syncs.removeValue(forKey: p) {
            release(state.pending)
            release(state.pageBytes)
        }
        return 0
    }

    func port_ogg_sync_reset(_ p: Int64) throws -> Int32 {
        syncs[p]?.sync.reset()
        return 0
    }

    func port_ogg_sync_buffer(_ p: Int64, _ count: Int64) throws -> Int64 {
        guard let state = syncs[p] else { throw KernelFault.invalidReferenceState }
        release(state.pending)
        state.pending = try allocate(count)
        return state.pending
    }

    func port_ogg_sync_wrote(_ p: Int64, _ count: Int64) throws -> Int32 {
        guard let state = syncs[p], let count = Int(exactly: count), count >= 0 else { return -1 }
        let pending = state.pending
        state.pending = 0
        defer { release(pending) }
        return try state.sync.append(bytes(at: pending, count: count)) ? 0 : -1
    }

    func port_ogg_sync_pageseek(_ p: Int64, _ output: Int64) throws -> Int64 {
        guard let state = syncs[p] else { throw KernelFault.invalidReferenceState }
        switch state.sync.seekPage() {
        case .page(let page):
            let count = page.header.count + page.body.count
            if output != 0 {
                release(state.pageBytes)
                state.pageBytes = try allocate(Int64(count))
                let body = state.pageBytes + Int64(page.header.count)
                try write(page.header, at: state.pageBytes)
                try write(page.body, at: body)
                try store(output, state.pageBytes)
                try store(output + 8, Int64(page.header.count))
                try store(output + 16, body)
                try store(output + 24, Int64(page.body.count))
            }
            return Int64(count)
        case .skipped(let count): return -Int64(count)
        case .needMoreData: return 0
        }
    }

    func port_ogg_stream_init(_ p: Int64, _ serial: Int32) throws -> Int32 {
        _ = try port_ogg_stream_clear(p)
        streams[p] = OggStreamState(serial: serial)
        try store(p + 376, Int64(serial))
        return 0
    }

    func port_ogg_stream_clear(_ p: Int64) throws -> Int32 {
        if let state = streams.removeValue(forKey: p) { release(state.packetBytes) }
        return 0
    }

    func port_ogg_stream_reset(_ p: Int64) throws -> Int32 {
        streams[p]?.stream.reset()
        return 0
    }

    func port_ogg_stream_reset_serialno(_ p: Int64, _ serial: Int32) throws -> Int32 {
        streams[p]?.stream.reset(serialNumber: UInt32(bitPattern: serial))
        try store(p + 376, Int64(serial))
        return 0
    }

    func port_ogg_stream_pagein(_ p: Int64, _ record: Int64) throws -> Int32 {
        guard let state = streams[p],
              let headerCount = Int(exactly: try load(record + 8, Int64.self)),
              let bodyCount = Int(exactly: try load(record + 24, Int64.self)),
              let page = OggPage(header: try bytes(at: load(record, Int64.self), count: headerCount),
                                 body: try bytes(at: load(record + 16, Int64.self), count: bodyCount)) else { return -1 }
        return state.stream.submit(page) ? 0 : -1
    }

    private func nextPacket(_ p: Int64, _ destination: Int64, advance: Bool,
                            prepareReader: Bool = false) throws -> (status: Int32, reader: PacketBitReader?) {
        guard let state = streams[p] else { return (0, nil) }
        switch advance ? state.stream.nextPacket() : state.stream.peekPacket() {
        case .packet(let packet):
            var reader: PacketBitReader?
            if destination != 0 {
                release(state.packetBytes)
                if prepareReader, packet.bytes.count <= 8192 {
                    state.packetBytes = 0
                    reader = PacketBitReader(bytes: packet.bytes)
                } else {
                    state.packetBytes = try allocate(Int64(packet.bytes.count))
                    try write(packet.bytes, at: state.packetBytes)
                }
                try store(destination, state.packetBytes)
                try store(destination + 8, Int64(packet.bytes.count))
                try store(destination + 16, Int64(packet.isBeginning ? 1 : 0))
                try store(destination + 24, Int64(packet.isEnd ? 1 : 0))
                try store(destination + 32, packet.granulePosition)
                try store(destination + 40, packet.number)
            }
            return (1, reader)
        case .gap: return (-1, nil)
        case .needMoreData: return (0, nil)
        }
    }

    func port_ogg_stream_packetout(_ p: Int64, _ destination: Int64) throws -> Int32 {
        try nextPacket(p, destination, advance: true).status
    }

    func port_ogg_stream_packetpeek(_ p: Int64, _ destination: Int64) throws -> Int32 {
        try nextPacket(p, destination, advance: false).status
    }

    func fileSynthesisPacketOut(_ stream: Int64, _ destination: Int64, usesPrivateRecord: Bool)
        throws -> (status: Int32, reader: PacketBitReader?) {
        // Only the private file record can omit the exported payload address.
        try nextPacket(stream, destination, advance: true, prepareReader: usesPrivateRecord)
    }

    func port_ogg_page_granulepos(_ p: Int64) throws -> Int64 { try load(load(p, Int64.self) + 6, Int64.self) }
    func port_ogg_page_serialno(_ p: Int64) throws -> Int32 { try load(load(p, Int64.self) + 14, Int32.self) }
    private func pageFlags(_ p: Int64) throws -> Int32 { Int32(try load(load(p, Int64.self) + 5, UInt8.self)) }
    func port_ogg_page_bos(_ p: Int64) throws -> Int32 { try pageFlags(p) & 2 }
    func port_ogg_page_eos(_ p: Int64) throws -> Int32 { try pageFlags(p) & 4 }
    func port_ogg_page_continued(_ p: Int64) throws -> Int32 { try pageFlags(p) & 1 }
}
