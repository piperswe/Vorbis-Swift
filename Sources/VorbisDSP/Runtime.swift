import Foundation

@_spi(Port) public struct CodecCallbacks {
    let read: (Int, Int) throws -> [UInt8]
    let seek: ((Int64, Int32) throws -> Void)?
    let close: (() -> Int32)?
    let tell: (() throws -> Int64)?

    public init(read: @escaping (Int, Int) throws -> [UInt8],
                seek: ((Int64, Int32) throws -> Void)? = nil,
                close: (() -> Int32)? = nil, tell: (() throws -> Int64)? = nil) {
        self.read = read
        self.seek = seek
        self.close = close
        self.tell = tell
    }
}

extension Kernel {
    @inline(__always) func truncateInteger<F: BinaryFloatingPoint, I: FixedWidthInteger>(_ f: F, _ t: I.Type) -> I {
        I(exactly: f.rounded(.towardZero)) ?? I.min
    }

    @inline(__always) func referenceRound(_ f: Double) -> Int32 {
        Int32(exactly: f.rounded(.toNearestOrEven)) ?? .min
    }

    @inline(__always) func signedDivision<T: FixedWidthInteger>(_ lhs: T, _ rhs: T, remainder: Bool) throws -> T {
        let (result, overflow) = remainder
            ? lhs.remainderReportingOverflow(dividingBy: rhs)
            : lhs.dividedReportingOverflow(by: rhs)
        guard !overflow else { throw KernelFault.invalidReferenceState }
        return result
    }

    func port_malloc(_ n: Int64) throws -> Int64 { try allocate(n) }
    func port_calloc(_ n: Int64, _ size: Int64) throws -> Int64 {
        guard n >= 0, size >= 0 else { throw KernelFault.invalidSize }
        return try allocate(scaled(n, size))
    }

    func port_realloc(_ p: Int64, _ n: Int64) throws -> Int64 {
        let capacity = p == 0 ? 0 : try bufferSize(p)
        let result = try allocate(n)
        try copy(to: result, from: p, count: min(capacity, Int(n)))
        release(p)
        return result
    }

    func port_free(_ p: Int64) throws { release(p) }

    func port_llvm_memset_p0_i64(_ address: Int64, _ byte: Int8, _ count: Int64, _ volatile: Bool) throws {
        guard let count = Int(exactly: count) else { throw KernelFault.invalidSize }
        try fill(at: address, count: count, with: UInt8(bitPattern: byte))
    }

    func port_llvm_memcpy_p0_p0_i64(_ destination: Int64, _ source: Int64, _ count: Int64, _ volatile: Bool) throws {
        guard let count = Int(exactly: count) else { throw KernelFault.invalidSize }
        try copy(to: destination, from: source, count: count)
    }

    func port_llvm_memmove_p0_p0_i64(_ destination: Int64, _ source: Int64, _ count: Int64, _ volatile: Bool) throws {
        try port_llvm_memcpy_p0_p0_i64(destination, source, count, volatile)
    }

    func port_strlen(_ p: Int64) throws -> Int64 { Int64(try stringBytes(at: p).count) }

    func port_strcpy(_ destination: Int64, _ source: Int64) throws -> Int64 {
        try write(stringBytes(at: source) + [0], at: destination)
        return destination
    }

    func port_strcat(_ destination: Int64, _ source: Int64) throws -> Int64 {
        let end = try displaced(destination, port_strlen(destination))
        try write(stringBytes(at: source) + [0], at: end)
        return destination
    }

    func port_memcmp(_ a: Int64, _ b: Int64, _ count: Int64) throws -> Int32 {
        guard let count = Int(exactly: count) else { throw KernelFault.invalidSize }
        let lhs = try bytes(at: a, count: count)
        let rhs = try bytes(at: b, count: count)
        for (x, y) in zip(lhs, rhs) where x != y { return Int32(x) - Int32(y) }
        return 0
    }

    func sortAmplitudePointers(_ base: Int64, _ count: Int64) throws {
        guard let length = Int(exactly: count), length >= 0, length <= (try bufferSize(base)) / 8 else {
            throw KernelFault.invalidSize
        }
        var entries: [(address: Int64, amplitude: Float)] = []
        entries.reserveCapacity(length)
        for index in 0..<length {
            let address = try load(base + Int64(index) * 8, Int64.self)
            entries.append((address, try load(address, Float.self)))
        }
        entries.sort { $0.amplitude > $1.amplitude }
        for (index, entry) in entries.enumerated() {
            try store(base + Int64(index) * 8, entry.address)
        }
    }

    func port_qsort(_ base: Int64, _ count: Int64, _ size: Int64, _ comparator: Int64) throws {
        guard count >= 0, size > 0, let n = Int(exactly: count), let width = Int(exactly: size),
              try scaled(count, size) <= Int64(bufferSize(base)) else { throw KernelFault.invalidSize }
        let offsets = try (0..<n).sorted {
            try dispatch_Int64_Int64_Int32(comparator, base + Int64($0) * size, base + Int64($1) * size) < 0
        }
        let original = try bytes(at: base, count: n * width)
        for (destination, source) in offsets.enumerated() {
            try write(original[source * width..<(source + 1) * width], at: base + Int64(destination * width))
        }
    }

    func port_exit(_ status: Int32) throws { throw KernelFault.invalidReferenceState }

    func port___errno_location() throws -> Int64 {
        if fileError == 0 { fileError = try allocate(4) }
        return fileError
    }

    public func register(_ callbacks: CodecCallbacks) throws -> Int64 {
        let source = try allocate(1)
        sources[source] = callbacks
        return source
    }

    public func unregister(_ source: Int64) {
        failedReads.remove(source)
        sources.removeValue(forKey: source)
        release(source)
    }

    public func consumeReadFailure(_ source: Int64) -> Bool { failedReads.remove(source) != nil }

    public func callbackRecord(for callbacks: CodecCallbacks) throws -> Int64 {
        let address = try allocate(32)
        try store(address, Int64(-1))
        try store(address + 8, Int64(callbacks.seek == nil ? 0 : -2))
        try store(address + 16, Int64(callbacks.close == nil ? 0 : -3))
        try store(address + 24, Int64(callbacks.tell == nil ? 0 : -4))
        return address
    }

    public func filterToken(_ filter: @escaping ([[Float]]) throws -> [[Float]]) throws -> Int64 {
        let token = try allocate(1)
        filters[token] = filter
        return token
    }

    public func releaseFilter(_ token: Int64) {
        filters.removeValue(forKey: token)
        release(token)
    }

    func filterSamples(_ planes: Int64, _ channels: Int64, _ frames: Int64, _ token: Int64) throws {
        guard let filter = filters[token], (1...255).contains(channels),
              let count = Int(exactly: frames), count >= 0 else { throw KernelFault.invalidDispatch }
        let addresses = try (0..<channels).map { try load(planes + $0 * 8, Int64.self) }
        let input = try addresses.map { try floats(at: $0, count: count) }
        let output = try filter(input)
        guard output.count == addresses.count, output.allSatisfy({ $0.count == count }) else {
            throw KernelFault.invalidSize
        }
        for (address, samples) in zip(addresses, output) { try writeFloats(samples, at: address) }
    }

    public func fileCallbacks(_ handle: FileHandle) -> CodecCallbacks {
        .init(read: { size, count in
            Array(try handle.read(upToCount: size * count) ?? Data())
        }, seek: { offset, origin in
            let base: UInt64
            switch origin {
            case 0: base = 0
            case 1: base = try handle.offset()
            case 2: base = try handle.seekToEnd()
            default: throw KernelFault.invalidAddress
            }
            let position: UInt64
            if offset >= 0 {
                let (sum, overflow) = base.addingReportingOverflow(UInt64(offset))
                guard !overflow else { throw KernelFault.invalidAddress }
                position = sum
            } else {
                guard offset.magnitude <= base else { throw KernelFault.invalidAddress }
                position = base - offset.magnitude
            }
            try handle.seek(toOffset: position)
        }, close: {
            do { try handle.close(); return 0 } catch { return -1 }
        }, tell: {
            guard let position = Int64(exactly: try handle.offset()) else { throw KernelFault.invalidAddress }
            return position
        })
    }

    func port_fopen(_ path: Int64, _ mode: Int64) throws -> Int64 {
        let url = URL(fileURLWithPath: String(decoding: try stringBytes(at: path), as: UTF8.self))
        guard let handle = try? FileHandle(forReadingFrom: url) else { return 0 }
        return try register(fileCallbacks(handle))
    }

    func port_fread(_ destination: Int64, _ size: Int64, _ count: Int64, _ source: Int64) throws -> Int64 {
        guard let callbacks = sources[source], size > 0, count > 0,
              let capacity = Int(exactly: try scaled(size, count)),
              capacity <= (try bufferSize(destination)) else { return 0 }
        let bytes: [UInt8]
        do {
            bytes = try callbacks.read(Int(size), Int(count))
            guard bytes.count <= capacity else { throw KernelFault.readFailure }
        } catch {
            failedReads.insert(source)
            try store(port___errno_location(), Int32(5))
            return 0
        }
        try write(bytes, at: destination)
        return Int64(bytes.count) / size
    }

    public func port_fclose(_ source: Int64) throws -> Int32 {
        let result = sources[source]?.close?() ?? 0
        unregister(source)
        return result
    }

    func port_ftell(_ source: Int64) throws -> Int64 {
        (try? sources[source]?.tell?()) ?? -1
    }

    func port_fseek(_ source: Int64, _ offset: Int64, _ origin: Int32) throws -> Int32 {
        guard let seek = sources[source]?.seek else { return -1 }
        do { try seek(offset, origin); return 0 } catch { return -1 }
    }

    func port_llvm_abs_i32(_ n: Int32, _ poison: Bool) throws -> Int32 { n < 0 ? 0 &- n : n }
    func port_llvm_abs_i64(_ n: Int64, _ poison: Bool) throws -> Int64 { n < 0 ? 0 &- n : n }
    func port_sin(_ x: Double) throws -> Double { sin(x) }
    func port_atan(_ x: Double) throws -> Double { atan(x) }
    func port_cos(_ x: Double) throws -> Double { cos(x) }
    func port_sqrt(_ x: Double) throws -> Double { sqrt(x) }
    func port_exp(_ x: Double) throws -> Double { exp(x) }
    func port_acos(_ x: Double) throws -> Double { acos(x) }
    func port_log(_ x: Double) throws -> Double { log(x) }
    func port_llvm_fabs_f64(_ x: Double) throws -> Double { abs(x) }
    func port_llvm_floor_f64(_ x: Double) throws -> Double { floor(x) }
    func port_llvm_ceil_f64(_ x: Double) throws -> Double { ceil(x) }
    func port_llvm_rint_f64(_ x: Double) throws -> Double { x.rounded(.toNearestOrEven) }
    func port_pow(_ x: Double, _ e: Double) throws -> Double { pow(x, e) }
    func port_ldexp(_ x: Double, _ e: Int32) throws -> Double { scalbn(x, e) }

    @_spi(Port) public func port_vorbis_synthesis_headerin(_ info: Int64, _ comments: Int64, _ packet: Int64) throws -> Int32 {
        let result = try parseHeader(info, comments, packet)
        if result == 0 {
            let bytes = try load(packet, Int64.self)
            if try load(bytes, UInt8.self) == 3 { try store(comments + 20, load(bytes + 7, Int32.self)) }
        }
        return result
    }
}
