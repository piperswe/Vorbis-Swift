import Foundation
#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif

// The translated kernel uses LP64 field layouts. Addresses in those fields
// are always eight bytes, including in owned storage on smaller platforms.
@inline(__always) func pointer(_ p: Int64) -> UnsafeMutableRawPointer? {
    UnsafeMutableRawPointer(bitPattern: UInt(truncatingIfNeeded: p))
}
@inline(__always) func address(_ p: UnsafeRawPointer?) -> Int64 { Int64(Int(bitPattern: p)) }
@inline(__always) func load<T>(_ p: Int64, _ type: T.Type) -> T {
    pointer(p)!.loadUnaligned(as: type)
}
@inline(__always) func store<T>(_ p: Int64, _ value: T) {
    pointer(p)!.storeBytes(of: value, as: T.self)
}

struct ScratchStorage {
    private var allocations: [UnsafeMutableRawPointer] = []
    mutating func allocate(_ bytes: Int) -> Int64 {
        let storage = UnsafeMutableRawPointer.allocate(byteCount: max(1, bytes), alignment: 16)
        allocations.append(storage)
        return address(storage)
    }
    mutating func release() { for p in allocations { p.deallocate() } }
}

let tableBase: Int64 = {
    func bytes(_ name: String) -> Data {
        guard let url = Bundle.module.url(forResource: name, withExtension: "bin", subdirectory: "Tables"),
              let data = try? Data(contentsOf: url) else { preconditionFailure("Missing Vorbis table: " + name) }
        return data
    }
    let data = bytes("Setup")
    let storage = UnsafeMutableRawPointer.allocate(byteCount: data.count, alignment: 32)
    data.copyBytes(to: storage.assumingMemoryBound(to: UInt8.self), count: data.count)
    let base = address(storage)
    bytes("Relocations").withUnsafeBytes { relocations in
        for i in stride(from: 0, to: relocations.count, by: 8) {
            let slot = relocations.loadUnaligned(fromByteOffset: i, as: UInt32.self)
            let target = relocations.loadUnaligned(fromByteOffset: i + 4, as: UInt32.self)
            store(base + Int64(slot), base + Int64(target))
        }
    }
    bindFunctions(base)
    return base
}()

@inline(__always) func truncateInteger<F: BinaryFloatingPoint, I: FixedWidthInteger>(_ f: F, _ t: I.Type) -> I {
    I(exactly: f.rounded(.towardZero)) ?? I.min
}
@inline(__always) func referenceRound(_ f: Double) -> Int32 {
    Int32(exactly: f.rounded(.toNearestOrEven)) ?? .min
}

func port_malloc(_ n: Int64) -> Int64 { address(malloc(Int(n))) }
func port_calloc(_ n: Int64, _ size: Int64) -> Int64 { address(calloc(Int(n), Int(size))) }
func port_realloc(_ p: Int64, _ n: Int64) -> Int64 { address(realloc(pointer(p), Int(n))) }
func port_free(_ p: Int64) { free(pointer(p)) }
func port_llvm_memset_p0_i64(_ p: Int64, _ v: Int8, _ n: Int64, _ volatile: Bool) {
    if n > 0 { memset(pointer(p)!, Int32(v), Int(n)) }
}
func port_llvm_memcpy_p0_p0_i64(_ dst: Int64, _ src: Int64, _ n: Int64, _ volatile: Bool) {
    if n > 0 { memcpy(pointer(dst)!, pointer(src)!, Int(n)) }
}
func port_llvm_memmove_p0_p0_i64(_ dst: Int64, _ src: Int64, _ n: Int64, _ volatile: Bool) {
    if n > 0 { memmove(pointer(dst)!, pointer(src)!, Int(n)) }
}
func port_llvm_abs_i32(_ n: Int32, _ poison: Bool) -> Int32 { n < 0 ? 0 &- n : n }
func port_llvm_abs_i64(_ n: Int64, _ poison: Bool) -> Int64 { n < 0 ? 0 &- n : n }
func port_strlen(_ p: Int64) -> Int64 { Int64(strlen(string(p))) }
private func string(_ p: Int64) -> UnsafeMutablePointer<CChar> { pointer(p)!.assumingMemoryBound(to: CChar.self) }
func port_strcpy(_ d: Int64, _ s: Int64) -> Int64 { address(strcpy(string(d), string(s))) }
func port_strcat(_ d: Int64, _ s: Int64) -> Int64 { address(strcat(string(d), string(s))) }
func port_memcmp(_ a: Int64, _ b: Int64, _ size: Int64) -> Int32 {
    size == 0 ? 0 : memcmp(pointer(a)!, pointer(b)!, Int(size))
}
func port_qsort(_ base: Int64, _ count: Int64, _ size: Int64, _ compare: Int64) {
    typealias Compare = @convention(c) (UnsafeRawPointer?, UnsafeRawPointer?) -> Int32
    #if _pointerBitWidth(_32) && canImport(Darwin)
    let less = unsafeBitCast(Int(truncatingIfNeeded: compare), to: (@convention(c) (Int64, Int64) -> Int32).self)
    qsort_b(pointer(base)!, Int(count), Int(size)) { less(address($0), address($1)) }
    #else
    qsort(pointer(base)!, Int(count), Int(size), unsafeBitCast(Int(truncatingIfNeeded: compare), to: Compare.self))
    #endif
}
func port_exit(_ status: Int32) { preconditionFailure("Vorbis internal invariant failed (\(status))") }
func port___errno_location() -> Int64 {
    #if canImport(Darwin)
    return address(__error())
    #else
    return address(__errno_location())
    #endif
}
private func file(_ p: Int64) -> UnsafeMutablePointer<FILE> { pointer(p)!.assumingMemoryBound(to: FILE.self) }
func port_fopen(_ path: Int64, _ mode: Int64) -> Int64 { address(fopen(string(path), string(mode))) }
func port_fread(_ p: Int64, _ size: Int64, _ count: Int64, _ stream: Int64) -> Int64 {
    Int64(fread(pointer(p), Int(size), Int(count), file(stream)))
}
func port_fclose(_ p: Int64) -> Int32 { fclose(file(p)) }
func port_ftell(_ p: Int64) -> Int64 { Int64(ftell(file(p))) }
func port_fseek(_ p: Int64, _ offset: Int64, _ whence: Int32) -> Int32 { fseeko(file(p), off_t(offset), whence) }
func port_sin(_ x: Double) -> Double { sin(x) }
func port_atan(_ x: Double) -> Double { atan(x) }
func port_cos(_ x: Double) -> Double { cos(x) }
func port_sqrt(_ x: Double) -> Double { sqrt(x) }
func port_exp(_ x: Double) -> Double { exp(x) }
func port_acos(_ x: Double) -> Double { acos(x) }
func port_log(_ x: Double) -> Double { log(x) }
func port_llvm_fabs_f64(_ x: Double) -> Double { abs(x) }
func port_llvm_floor_f64(_ x: Double) -> Double { floor(x) }
func port_llvm_ceil_f64(_ x: Double) -> Double { ceil(x) }
func port_llvm_rint_f64(_ x: Double) -> Double { rint(x) }
func port_pow(_ x: Double, _ e: Double) -> Double { pow(x, e) }
func port_ldexp(_ x: Double, _ e: Int32) -> Double { scalbn(x, e) }

// The C ABI exposes a NUL-terminated vendor string. Preserve its wire length
// in the four padding bytes after comments for Swift clients reading binary tags.
@_spi(Port) public func port_vorbis_synthesis_headerin(_ info: Int64, _ comments: Int64, _ packet: Int64) -> Int32 {
    let result = parseHeader(info, comments, packet)
    if result == 0 {
        let bytes = load(packet, Int64.self)
        if load(bytes, UInt8.self) == 3 { store(comments + 20, load(bytes + 7, Int32.self)) }
    }
    return result
}
