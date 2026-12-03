// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.
#if _pointerBitWidth(_32)
import Darwin
func load<T>(_ p: Int32, _ t: T.Type) -> T { load(Int64(p), t) }
func store<T>(_ p: Int32, _ value: T) { store(Int64(p), value) }
func replacingLane(_ v: SIMD4<Int32>, _ i: Int, _ x: Int32) -> SIMD4<Int32> {
    var result = v
    result[i] = x
    return result
}
private func packRecord<T>(_ p: Int32, _ read: Bool, _ write: Bool,
    _ body: (Int64) -> T) -> T {
    if p == 0 { return body(0) }
    return withUnsafeTemporaryAllocation(byteCount: 40, alignment: 16) { storage in
        let base = address(storage.baseAddress)
        if read {
            store(base + 0, Int64(load(p &+ 0, Int32.self)))
            store(base + 8, Int32(load(p &+ 4, Int32.self)))
            store(base + 16, Int64(load(p &+ 8, Int32.self)))
            store(base + 24, Int64(load(p &+ 12, Int32.self)))
            store(base + 32, Int64(load(p &+ 16, Int32.self)))
        } else { storage.initializeMemory(as: UInt8.self, repeating: 0) }
        let result = body(base)
        if write {
            store(p &+ 0, Int32(truncatingIfNeeded: load(base + 0, Int64.self)))
            store(p &+ 4, Int32(truncatingIfNeeded: load(base + 8, Int32.self)))
            store(p &+ 8, Int32(truncatingIfNeeded: load(base + 16, Int64.self)))
            store(p &+ 12, Int32(truncatingIfNeeded: load(base + 24, Int64.self)))
            store(p &+ 16, Int32(truncatingIfNeeded: load(base + 32, Int64.self)))
        }
        return result
    }
}
private func streamRecord<T>(_ p: Int32, _ read: Bool, _ write: Bool,
    _ body: (Int64) -> T) -> T {
    if p == 0 { return body(0) }
    return withUnsafeTemporaryAllocation(byteCount: 408, alignment: 16) { storage in
        let base = address(storage.baseAddress)
        if read {
            store(base + 0, Int64(load(p &+ 0, Int32.self)))
            store(base + 8, Int64(load(p &+ 4, Int32.self)))
            store(base + 16, Int64(load(p &+ 8, Int32.self)))
            store(base + 24, Int64(load(p &+ 12, Int32.self)))
            store(base + 32, Int64(load(p &+ 16, Int32.self)))
            store(base + 40, Int64(load(p &+ 20, Int32.self)))
            store(base + 48, Int64(load(p &+ 24, Int32.self)))
            store(base + 56, Int64(load(p &+ 28, Int32.self)))
            store(base + 64, Int64(load(p &+ 32, Int32.self)))
            store(base + 72, Int64(load(p &+ 36, Int32.self)))
            store(base + 364, Int32(load(p &+ 324, Int32.self)))
            store(base + 368, Int32(load(p &+ 328, Int32.self)))
            store(base + 372, Int32(load(p &+ 332, Int32.self)))
            store(base + 376, Int64(load(p &+ 336, Int32.self)))
            store(base + 384, Int64(load(p &+ 340, Int32.self)))
            store(base + 392, Int64(load(p &+ 344, Int64.self)))
            store(base + 400, Int64(load(p &+ 352, Int64.self)))
        } else { storage.initializeMemory(as: UInt8.self, repeating: 0) }
        let result = body(base)
        if write {
            store(p &+ 0, Int32(truncatingIfNeeded: load(base + 0, Int64.self)))
            store(p &+ 4, Int32(truncatingIfNeeded: load(base + 8, Int64.self)))
            store(p &+ 8, Int32(truncatingIfNeeded: load(base + 16, Int64.self)))
            store(p &+ 12, Int32(truncatingIfNeeded: load(base + 24, Int64.self)))
            store(p &+ 16, Int32(truncatingIfNeeded: load(base + 32, Int64.self)))
            store(p &+ 20, Int32(truncatingIfNeeded: load(base + 40, Int64.self)))
            store(p &+ 24, Int32(truncatingIfNeeded: load(base + 48, Int64.self)))
            store(p &+ 28, Int32(truncatingIfNeeded: load(base + 56, Int64.self)))
            store(p &+ 32, Int32(truncatingIfNeeded: load(base + 64, Int64.self)))
            store(p &+ 36, Int32(truncatingIfNeeded: load(base + 72, Int64.self)))
            store(p &+ 324, Int32(truncatingIfNeeded: load(base + 364, Int32.self)))
            store(p &+ 328, Int32(truncatingIfNeeded: load(base + 368, Int32.self)))
            store(p &+ 332, Int32(truncatingIfNeeded: load(base + 372, Int32.self)))
            store(p &+ 336, Int32(truncatingIfNeeded: load(base + 376, Int64.self)))
            store(p &+ 340, Int32(truncatingIfNeeded: load(base + 384, Int64.self)))
            store(p &+ 344, Int64(truncatingIfNeeded: load(base + 392, Int64.self)))
            store(p &+ 352, Int64(truncatingIfNeeded: load(base + 400, Int64.self)))
        }
        return result
    }
}
private func syncRecord<T>(_ p: Int32, _ read: Bool, _ write: Bool,
    _ body: (Int64) -> T) -> T {
    if p == 0 { return body(0) }
    return withUnsafeTemporaryAllocation(byteCount: 32, alignment: 16) { storage in
        let base = address(storage.baseAddress)
        if read {
            store(base + 0, Int64(load(p &+ 0, Int32.self)))
            store(base + 8, Int32(load(p &+ 4, Int32.self)))
            store(base + 12, Int32(load(p &+ 8, Int32.self)))
            store(base + 16, Int32(load(p &+ 12, Int32.self)))
            store(base + 20, Int32(load(p &+ 16, Int32.self)))
            store(base + 24, Int32(load(p &+ 20, Int32.self)))
            store(base + 28, Int32(load(p &+ 24, Int32.self)))
        } else { storage.initializeMemory(as: UInt8.self, repeating: 0) }
        let result = body(base)
        if write {
            store(p &+ 0, Int32(truncatingIfNeeded: load(base + 0, Int64.self)))
            store(p &+ 4, Int32(truncatingIfNeeded: load(base + 8, Int32.self)))
            store(p &+ 8, Int32(truncatingIfNeeded: load(base + 12, Int32.self)))
            store(p &+ 12, Int32(truncatingIfNeeded: load(base + 16, Int32.self)))
            store(p &+ 16, Int32(truncatingIfNeeded: load(base + 20, Int32.self)))
            store(p &+ 20, Int32(truncatingIfNeeded: load(base + 24, Int32.self)))
            store(p &+ 24, Int32(truncatingIfNeeded: load(base + 28, Int32.self)))
        }
        return result
    }
}
private func packetRecord<T>(_ p: Int32, _ read: Bool, _ write: Bool,
    _ body: (Int64) -> T) -> T {
    if p == 0 { return body(0) }
    return withUnsafeTemporaryAllocation(byteCount: 48, alignment: 16) { storage in
        let base = address(storage.baseAddress)
        if read {
            store(base + 0, Int64(load(p &+ 0, Int32.self)))
            store(base + 8, Int64(load(p &+ 4, Int32.self)))
            store(base + 16, Int64(load(p &+ 8, Int32.self)))
            store(base + 24, Int64(load(p &+ 12, Int32.self)))
            store(base + 32, Int64(load(p &+ 16, Int64.self)))
            store(base + 40, Int64(load(p &+ 24, Int64.self)))
        } else { storage.initializeMemory(as: UInt8.self, repeating: 0) }
        let result = body(base)
        if write {
            store(p &+ 0, Int32(truncatingIfNeeded: load(base + 0, Int64.self)))
            store(p &+ 4, Int32(truncatingIfNeeded: load(base + 8, Int64.self)))
            store(p &+ 8, Int32(truncatingIfNeeded: load(base + 16, Int64.self)))
            store(p &+ 12, Int32(truncatingIfNeeded: load(base + 24, Int64.self)))
            store(p &+ 16, Int64(truncatingIfNeeded: load(base + 32, Int64.self)))
            store(p &+ 24, Int64(truncatingIfNeeded: load(base + 40, Int64.self)))
        }
        return result
    }
}
private func pageRecord<T>(_ p: Int32, _ read: Bool, _ write: Bool,
    _ body: (Int64) -> T) -> T {
    if p == 0 { return body(0) }
    return withUnsafeTemporaryAllocation(byteCount: 32, alignment: 16) { storage in
        let base = address(storage.baseAddress)
        if read {
            store(base + 0, Int64(load(p &+ 0, Int32.self)))
            store(base + 8, Int64(load(p &+ 4, Int32.self)))
            store(base + 16, Int64(load(p &+ 8, Int32.self)))
            store(base + 24, Int64(load(p &+ 12, Int32.self)))
        } else { storage.initializeMemory(as: UInt8.self, repeating: 0) }
        let result = body(base)
        if write {
            store(p &+ 0, Int32(truncatingIfNeeded: load(base + 0, Int64.self)))
            store(p &+ 4, Int32(truncatingIfNeeded: load(base + 8, Int64.self)))
            store(p &+ 8, Int32(truncatingIfNeeded: load(base + 16, Int64.self)))
            store(p &+ 12, Int32(truncatingIfNeeded: load(base + 24, Int64.self)))
        }
        return result
    }
}
func watch___fopen(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_fopen(Int64(v_value0), Int64(v_value1)))
}
func watch___error() -> Int32 {
    return Int32(truncatingIfNeeded: port___errno_location())
}
func watch_calloc(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_calloc(Int64(v_value0), Int64(v_value1)))
}
func watch_exit(_ v_value0: Int32) -> Void {
    port_exit(v_value0)
}
func watch_fclose(_ v_value0: Int32) -> Int32 {
    return port_fclose(Int64(v_value0))
}
func watch_fread(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32, _ v_value3: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_fread(Int64(v_value0), Int64(v_value1), Int64(v_value2), Int64(v_value3)))
}
func watch_free(_ v_value0: Int32) -> Void {
    port_free(Int64(v_value0))
}
func watch_fseek(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32) -> Int32 {
    return port_fseek(Int64(v_value0), Int64(v_value1), v_value2)
}
func watch_ftell(_ v_value0: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_ftell(Int64(v_value0)))
}
func watch_ldexp(_ v_value0: Double, _ v_value1: Int32) -> Double {
    return port_ldexp(v_value0, v_value1)
}
func watch_llvm_abs_i32(_ v_value0: Int32, _ v_value1: Bool) -> Int32 {
    return port_llvm_abs_i32(v_value0, v_value1)
}
func watch_llvm_acos_f64(_ v_value0: Double) -> Double {
    return port_acos(v_value0)
}
func watch_llvm_atan_f64(_ v_value0: Double) -> Double {
    return port_atan(v_value0)
}
func watch_llvm_ceil_f64(_ v_value0: Double) -> Double {
    return port_llvm_ceil_f64(v_value0)
}
func watch_llvm_cos_f64(_ v_value0: Double) -> Double {
    return port_cos(v_value0)
}
func watch_llvm_exp_f64(_ v_value0: Double) -> Double {
    return port_exp(v_value0)
}
func watch_llvm_fabs_f64(_ v_value0: Double) -> Double {
    return port_llvm_fabs_f64(v_value0)
}
func watch_llvm_floor_f64(_ v_value0: Double) -> Double {
    return port_llvm_floor_f64(v_value0)
}
func watch_llvm_log_f64(_ v_value0: Double) -> Double {
    return port_log(v_value0)
}
func watch_llvm_memcpy_p0_p0_i32(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32, _ v_value3: Bool) -> Void {
    port_llvm_memcpy_p0_p0_i64(Int64(v_value0), Int64(v_value1), Int64(v_value2), v_value3)
}
func watch_llvm_memmove_p0_p0_i32(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32, _ v_value3: Bool) -> Void {
    port_llvm_memmove_p0_p0_i64(Int64(v_value0), Int64(v_value1), Int64(v_value2), v_value3)
}
func watch_llvm_memset_p0_i32(_ v_value0: Int32, _ v_value1: Int8, _ v_value2: Int32, _ v_value3: Bool) -> Void {
    port_llvm_memset_p0_i64(Int64(v_value0), v_value1, Int64(v_value2), v_value3)
}
func watch_llvm_pow_f64(_ v_value0: Double, _ v_value1: Double) -> Double {
    return port_pow(v_value0, v_value1)
}
func watch_llvm_rint_f64(_ v_value0: Double) -> Double {
    return port_llvm_rint_f64(v_value0)
}
func watch_llvm_sin_f64(_ v_value0: Double) -> Double {
    return port_sin(v_value0)
}
func watch_llvm_sqrt_f64(_ v_value0: Double) -> Double {
    return port_sqrt(v_value0)
}
func watch_malloc(_ v_value0: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_malloc(Int64(v_value0)))
}
func watch_memcmp(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32) -> Int32 {
    return port_memcmp(Int64(v_value0), Int64(v_value1), Int64(v_value2))
}
func watch_ogg_page_bos(_ v_value0: Int32) -> Int32 {
    return pageRecord(v_value0, true, false) { record0 in
        return port_ogg_page_bos(record0)
    }
}
func watch_ogg_page_continued(_ v_value0: Int32) -> Int32 {
    return pageRecord(v_value0, true, false) { record0 in
        return port_ogg_page_continued(record0)
    }
}
func watch_ogg_page_eos(_ v_value0: Int32) -> Int32 {
    return pageRecord(v_value0, true, false) { record0 in
        return port_ogg_page_eos(record0)
    }
}
func watch_ogg_page_granulepos(_ v_value0: Int32) -> Int64 {
    return pageRecord(v_value0, true, false) { record0 in
        return port_ogg_page_granulepos(record0)
    }
}
func watch_ogg_page_serialno(_ v_value0: Int32) -> Int32 {
    return pageRecord(v_value0, true, false) { record0 in
        return port_ogg_page_serialno(record0)
    }
}
func watch_ogg_stream_clear(_ v_value0: Int32) -> Int32 {
    return streamRecord(v_value0, true, true) { record0 in
        return port_ogg_stream_clear(record0)
    }
}
func watch_ogg_stream_init(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return streamRecord(v_value0, false, true) { record0 in
        return port_ogg_stream_init(record0, v_value1)
    }
}
func watch_ogg_stream_packetout(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return streamRecord(v_value0, true, true) { record0 in
        return packetRecord(v_value1, false, true) { record1 in
            return port_ogg_stream_packetout(record0, record1)
        }
    }
}
func watch_ogg_stream_packetpeek(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return streamRecord(v_value0, true, true) { record0 in
        return packetRecord(v_value1, false, true) { record1 in
            return port_ogg_stream_packetpeek(record0, record1)
        }
    }
}
func watch_ogg_stream_pagein(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return streamRecord(v_value0, true, true) { record0 in
        return pageRecord(v_value1, true, false) { record1 in
            return port_ogg_stream_pagein(record0, record1)
        }
    }
}
func watch_ogg_stream_reset(_ v_value0: Int32) -> Int32 {
    return streamRecord(v_value0, true, true) { record0 in
        return port_ogg_stream_reset(record0)
    }
}
func watch_ogg_stream_reset_serialno(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return streamRecord(v_value0, true, true) { record0 in
        return port_ogg_stream_reset_serialno(record0, v_value1)
    }
}
func watch_ogg_sync_buffer(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return syncRecord(v_value0, true, true) { record0 in
        return Int32(truncatingIfNeeded: port_ogg_sync_buffer(record0, Int64(v_value1)))
    }
}
func watch_ogg_sync_clear(_ v_value0: Int32) -> Int32 {
    return syncRecord(v_value0, true, true) { record0 in
        return port_ogg_sync_clear(record0)
    }
}
func watch_ogg_sync_init(_ v_value0: Int32) -> Int32 {
    return syncRecord(v_value0, false, true) { record0 in
        return port_ogg_sync_init(record0)
    }
}
func watch_ogg_sync_pageseek(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return syncRecord(v_value0, true, true) { record0 in
        return pageRecord(v_value1, false, true) { record1 in
            return Int32(truncatingIfNeeded: port_ogg_sync_pageseek(record0, record1))
        }
    }
}
func watch_ogg_sync_reset(_ v_value0: Int32) -> Int32 {
    return syncRecord(v_value0, true, true) { record0 in
        return port_ogg_sync_reset(record0)
    }
}
func watch_ogg_sync_wrote(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return syncRecord(v_value0, true, true) { record0 in
        return port_ogg_sync_wrote(record0, Int64(v_value1))
    }
}
func watch_oggpack_adv(_ v_value0: Int32, _ v_value1: Int32) -> Void {
    return packRecord(v_value0, true, true) { record0 in
        port_oggpack_adv(record0, v_value1)
    }
}
func watch_oggpack_bytes(_ v_value0: Int32) -> Int32 {
    return packRecord(v_value0, true, true) { record0 in
        return Int32(truncatingIfNeeded: port_oggpack_bytes(record0))
    }
}
func watch_oggpack_get_buffer(_ v_value0: Int32) -> Int32 {
    return packRecord(v_value0, true, true) { record0 in
        return Int32(truncatingIfNeeded: port_oggpack_get_buffer(record0))
    }
}
func watch_oggpack_look(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return packRecord(v_value0, true, true) { record0 in
        return Int32(truncatingIfNeeded: port_oggpack_look(record0, v_value1))
    }
}
func watch_oggpack_read(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return packRecord(v_value0, true, true) { record0 in
        return Int32(truncatingIfNeeded: port_oggpack_read(record0, v_value1))
    }
}
func watch_oggpack_readinit(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32) -> Void {
    return packRecord(v_value0, false, true) { record0 in
        port_oggpack_readinit(record0, Int64(v_value1), v_value2)
    }
}
func watch_oggpack_reset(_ v_value0: Int32) -> Void {
    return packRecord(v_value0, true, true) { record0 in
        port_oggpack_reset(record0)
    }
}
func watch_oggpack_write(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32) -> Void {
    return packRecord(v_value0, true, true) { record0 in
        port_oggpack_write(record0, Int64(v_value1), v_value2)
    }
}
func watch_oggpack_writeclear(_ v_value0: Int32) -> Void {
    return packRecord(v_value0, true, true) { record0 in
        port_oggpack_writeclear(record0)
    }
}
func watch_oggpack_writeinit(_ v_value0: Int32) -> Void {
    return packRecord(v_value0, false, true) { record0 in
        port_oggpack_writeinit(record0)
    }
}
func watch_oggpack_writetrunc(_ v_value0: Int32, _ v_value1: Int32) -> Void {
    return packRecord(v_value0, true, true) { record0 in
        port_oggpack_writetrunc(record0, Int64(v_value1))
    }
}
func watch_qsort(_ v_value0: Int32, _ v_value1: Int32, _ v_value2: Int32, _ v_value3: Int32) -> Void {
    typealias Compare = @convention(c) (UnsafeRawPointer?, UnsafeRawPointer?) -> Int32
    qsort(pointer(Int64(v_value0))!, Int(v_value1), Int(v_value2),
          unsafeBitCast(Int(v_value3), to: Compare.self))
}
func watch_realloc(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_realloc(Int64(v_value0), Int64(v_value1)))
}
func watch_strcat(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_strcat(Int64(v_value0), Int64(v_value1)))
}
func watch_strcpy(_ v_value0: Int32, _ v_value1: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_strcpy(Int64(v_value0), Int64(v_value1)))
}
func watch_strlen(_ v_value0: Int32) -> Int32 {
    return Int32(truncatingIfNeeded: port_strlen(Int64(v_value0)))
}
#endif
