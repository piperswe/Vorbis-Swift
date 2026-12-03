@_spi(Native) import Ogg

// Translate the codec's public Ogg storage into the pinned Swift package's
// borrowed cursors. Ogg owns the actual bit packing, sync and framing logic.
private func bitCursor<R>(_ p: Int64, _ body: (inout BitCursor) -> R) -> R {
    var b = BitCursor()
    b.byte = Int(load(p, Int64.self))
    b.bit = Int(load(p + 8, Int32.self))
    b.buffer = pointer(load(p + 16, Int64.self))?.assumingMemoryBound(to: UInt8.self)
    b.failed = load(p + 24, Int64.self) == 0
    b.capacity = Int(load(p + 32, Int64.self))
    let result = body(&b)
    store(p, Int64(b.byte))
    store(p + 8, Int32(b.bit))
    store(p + 16, address(b.buffer))
    store(p + 24, b.failed ? 0 : address(b.buffer?.advanced(by: b.byte)))
    store(p + 32, Int64(b.capacity))
    return result
}
func port_oggpack_writeinit(_ p: Int64) {
    port_llvm_memset_p0_i64(p, 0, 40, false)
    bitCursor(p) { $0.initializeWriter() }
}
func port_oggpack_writeclear(_ p: Int64) { bitCursor(p) { $0.clearWriter() } }
func port_oggpack_write(_ p: Int64, _ v: Int64, _ n: Int32) {
    bitCursor(p) { $0.write(UInt32(truncatingIfNeeded: v), Int(n), .leastSignificantFirst) }
}
func port_oggpack_writetrunc(_ p: Int64, _ bits: Int64) {
    bitCursor(p) { $0.truncate(Int(bits), .leastSignificantFirst) }
}
func port_oggpack_reset(_ p: Int64) { port_oggpack_writetrunc(p, 0) }
func port_oggpack_readinit(_ p: Int64, _ buffer: Int64, _ n: Int32) {
    store(p, Int64(0))
    store(p + 8, Int32(0))
    store(p + 16, buffer)
    store(p + 24, buffer)
    store(p + 32, Int64(n))
}
func port_oggpack_get_buffer(_ p: Int64) -> Int64 { load(p + 16, Int64.self) }
func port_oggpack_bytes(_ p: Int64) -> Int64 { bitCursor(p) { Int64($0.byteCount) } }
func port_oggpack_look(_ p: Int64, _ n: Int32) -> Int64 {
    bitCursor(p) { $0.look(Int(n), .leastSignificantFirst).map(Int64.init) ?? -1 }
}
func port_oggpack_adv(_ p: Int64, _ n: Int32) { bitCursor(p) { _ = $0.advance(Int(n)) } }
func port_oggpack_read(_ p: Int64, _ n: Int32) -> Int64 {
    bitCursor(p) { b in
        let result = b.look(Int(n), .leastSignificantFirst)
        _ = b.advance(result == nil ? -1 : Int(n))
        return result.map(Int64.init) ?? -1
    }
}

private func stream<R>(_ p: Int64, _ body: (inout StreamStorage) -> R) -> R {
    var state = StreamStorage()
    state.body = pointer(load(p, Int64.self))?.assumingMemoryBound(to: UInt8.self)
    state.bodyCapacity = Int(load(p + 8, Int64.self))
    state.bodyFill = Int(load(p + 16, Int64.self))
    state.bodyReturned = Int(load(p + 24, Int64.self))
    state.laces = pointer(load(p + 32, Int64.self))?.assumingMemoryBound(to: Int32.self)
    state.granules = pointer(load(p + 40, Int64.self))?.assumingMemoryBound(to: Int64.self)
    state.laceCapacity = Int(load(p + 48, Int64.self))
    state.laceFill = Int(load(p + 56, Int64.self))
    state.lacePacket = Int(load(p + 64, Int64.self))
    state.laceReturned = Int(load(p + 72, Int64.self))
    state.headerFill = Int(load(p + 364, Int32.self))
    state.eos = load(p + 368, Int32.self) != 0
    state.bos = load(p + 372, Int32.self) != 0
    state.serial = Int(load(p + 376, Int64.self))
    state.pageNumber = Int(load(p + 384, Int64.self))
    state.packetNumber = load(p + 392, Int64.self)
    state.granule = load(p + 400, Int64.self)
    let result = body(&state)
    store(p, address(state.body))
    store(p + 8, Int64(state.bodyCapacity))
    store(p + 16, Int64(state.bodyFill))
    store(p + 24, Int64(state.bodyReturned))
    store(p + 32, address(state.laces))
    store(p + 40, address(state.granules))
    store(p + 48, Int64(state.laceCapacity))
    store(p + 56, Int64(state.laceFill))
    store(p + 64, Int64(state.lacePacket))
    store(p + 72, Int64(state.laceReturned))
    store(p + 364, Int32(state.headerFill))
    store(p + 368, Int32(state.eos ? 1 : 0))
    store(p + 372, Int32(state.bos ? 1 : 0))
    store(p + 376, Int64(state.serial))
    store(p + 384, Int64(state.pageNumber))
    store(p + 392, state.packetNumber)
    store(p + 400, state.granule)
    return result
}

private func sync<R>(_ p: Int64, _ body: (inout SyncStorage) -> R) -> R {
    var state = SyncStorage()
    state.data = pointer(load(p, Int64.self))?.assumingMemoryBound(to: UInt8.self)
    state.capacity = Int(load(p + 8, Int32.self))
    state.fill = Int(load(p + 12, Int32.self))
    state.returned = Int(load(p + 16, Int32.self))
    state.unsynced = load(p + 20, Int32.self) != 0
    state.headerBytes = Int(load(p + 24, Int32.self))
    state.bodyBytes = Int(load(p + 28, Int32.self))
    let result = body(&state)
    store(p, address(state.data))
    store(p + 8, Int32(state.capacity))
    store(p + 12, Int32(state.fill))
    store(p + 16, Int32(state.returned))
    store(p + 20, Int32(state.unsynced ? 1 : 0))
    store(p + 24, Int32(state.headerBytes))
    store(p + 28, Int32(state.bodyBytes))
    return result
}
func port_ogg_sync_init(_ p: Int64) -> Int32 { port_llvm_memset_p0_i64(p, 0, 32, false); return 0 }
func port_ogg_sync_clear(_ p: Int64) -> Int32 { sync(p) { $0.clear() }; return 0 }
func port_ogg_sync_reset(_ p: Int64) -> Int32 { sync(p) { $0.reset() }; return 0 }
func port_ogg_sync_buffer(_ p: Int64, _ n: Int64) -> Int64 { sync(p) { address($0.reserve(Int(n))) } }
func port_ogg_sync_wrote(_ p: Int64, _ n: Int64) -> Int32 { sync(p) { $0.wrote(Int(n)) ? 0 : -1 } }
func port_ogg_sync_pageseek(_ p: Int64, _ page: Int64) -> Int64 {
    sync(p) { s in
        var header = 0
        let size = s.seek(verifyChecksum: true, headerLength: &header)
        if size > 0, page != 0 {
            let start = address(s.data) + Int64(s.returned - size)
            store(page, start)
            store(page + 8, Int64(header))
            store(page + 16, start + Int64(header))
            store(page + 24, Int64(size - header))
        }
        return Int64(size)
    }
}
func port_ogg_stream_init(_ p: Int64, _ serial: Int32) -> Int32 {
    port_llvm_memset_p0_i64(p, 0, 408, false)
    return stream(p) { $0.initialize(serial: Int(serial)) ? 0 : -1 }
}
func port_ogg_stream_clear(_ p: Int64) -> Int32 { stream(p) { $0.clear() }; return 0 }
func port_ogg_stream_reset(_ p: Int64) -> Int32 { stream(p) { $0.reset() }; return 0 }
func port_ogg_stream_reset_serialno(_ p: Int64, _ serial: Int32) -> Int32 {
    stream(p) { $0.reset(); $0.serial = Int(serial) }; return 0
}
private func bytes(_ p: Int64) -> UnsafeBufferPointer<UInt8> {
    .init(start: pointer(load(p, Int64.self))?.assumingMemoryBound(to: UInt8.self),
          count: Int(load(p + 8, Int64.self)))
}
func port_ogg_stream_pagein(_ p: Int64, _ page: Int64) -> Int32 {
    stream(p) { $0.ingest(header: bytes(page), payload: bytes(page + 16)) ? 0 : -1 }
}
private func nextPacket(_ p: Int64, _ packet: Int64, advance: Bool) -> Int32 {
    stream(p) { s in
        s.packet(advance: advance) { payload, granule, number, begin, end in
            guard packet != 0 else { return }
            store(packet, address(payload.baseAddress))
            store(packet + 8, Int64(payload.count))
            store(packet + 16, Int64(begin))
            store(packet + 24, Int64(end))
            store(packet + 32, granule)
            store(packet + 40, number)
        }
    }
}
func port_ogg_stream_packetout(_ p: Int64, _ out: Int64) -> Int32 { nextPacket(p, out, advance: true) }
func port_ogg_stream_packetpeek(_ p: Int64, _ out: Int64) -> Int32 { nextPacket(p, out, advance: false) }
func port_ogg_page_granulepos(_ p: Int64) -> Int64 { load(load(p, Int64.self) + 6, Int64.self) }
func port_ogg_page_serialno(_ p: Int64) -> Int32 { load(load(p, Int64.self) + 14, Int32.self) }
private func flags(_ p: Int64) -> Int32 { Int32(load(load(p, Int64.self) + 5, UInt8.self)) }
func port_ogg_page_bos(_ p: Int64) -> Int32 { flags(p) & 2 }
func port_ogg_page_eos(_ p: Int64) -> Int32 { flags(p) & 4 }
func port_ogg_page_continued(_ p: Int64) -> Int32 { flags(p) & 1 }
