import XCTest
import Foundation
import Ogg
@testable import Vorbis
@_spi(Port) import VorbisDSP

final class UpstreamTests: XCTestCase {
    func testSharedbookDequantization() throws {
        let complete: [Int64] = [0,1,2,3,4,5,6,7,8,3,6,1]
        let partial: [Int64] = [0,7,2]
        let cases: [(dimension: Int64, entries: Int64, map: Int32, sequential: Int32, quant: [Int64], expected: [Float]?)] = [
            (4,16,0,0,[],nil),
            (4,3,2,0,complete,[-3,-2,-1,0,1,2,3,4,5,0,3,-2]),
            (4,3,2,1,complete,[-3,-5,-6,-6,1,3,6,10,5,5,8,6]),
            (3,27,1,0,partial,[
                -3,-3,-3,4,-3,-3,-1,-3,-3,-3,4,-3,4,4,-3,-1,4,-3,-3,-1,-3,4,-1,-3,-1,-1,-3,
                -3,-3,4,4,-3,4,-1,-3,4,-3,4,4,4,4,4,-1,4,4,-3,-1,4,4,-1,4,-1,-1,4,
                -3,-3,-1,4,-3,-1,-1,-3,-1,-3,4,-1,4,4,-1,-1,4,-1,-3,-1,-1,4,-1,-1,-1,-1,-1]),
            (3,27,1,1,partial,[
                -3,-6,-9,4,1,-2,-1,-4,-7,-3,1,-2,4,8,5,-1,3,0,-3,-4,-7,4,3,0,-1,-2,-5,
                -3,-6,-2,4,1,5,-1,-4,0,-3,1,5,4,8,12,-1,3,7,-3,-4,0,4,3,7,-1,-2,2,
                -3,-6,-7,4,1,0,-1,-4,-5,-3,1,0,4,8,7,-1,3,2,-3,-4,-5,4,3,2,-1,-2,-3])
        ]
        for c in cases {
            let kernel = Kernel()
            let book = try Record(kernel, 72)
            let quant = try Record(kernel, Int64(c.quant.count) * 8)
            try book.set(c.dimension)
            try book.set(c.entries, at: 8)
            try book.set(c.map, at: 24)
            try book.set(Int64(-533200896), at: 32)
            try book.set(Int64(1611661312), at: 40)
            try book.set(Int32(4), at: 48)
            try book.set(c.sequential, at: 52)
            try book.set(c.quant.isEmpty ? Int64(0) : quant.addr, at: 56)
            for (i, value) in c.quant.enumerated() { try quant.set(value, at: Int64(i) * 8) }
            let result = try kernel.port__book_unquantize(book.addr, Int32(c.entries), 0)
            if let expected = c.expected {
                XCTAssertNotEqual(result, 0)
                defer { kernel.release(result) }
                for (i, sample) in expected.enumerated() {
                    XCTAssertEqual(try kernel.load(result + Int64(i) * 4, Float.self), sample, accuracy: 0.0001)
                }
            } else {
                XCTAssertEqual(result, 0)
            }
        }
    }
    func testWriteReadMatrix() throws {
        let signal: [Float] = (0..<2048).map { i in
            guard i < 1024 else { return 0 }
            let x = 2 * Double.pi * Double(i)
            let tone = Float(sin(x / 32 + 0.4))
            let window: Double = Double(Float(0.95)) * (0.5 - 0.5 * cos(x / 1023))
            return Float(Double(tone) * window)
        }
        var cases = 0
        for channels in 1...8 {
            var q: Float = -0.05
            while q < 1 {
                for rate in [44100, 48000, 32000, 22050, 16000, 96000] {
                    let configuration = VorbisEncoderConfiguration(sampleRate: rate, channels: channels, mode: .quality(q))
                    let encoder = try VorbisEncoder(configuration, comments: .init(entries: [Array("ENCODER=test/util.c".utf8)]))
                    let mux = OggStreamEncoder(serialNumber: 12345678)
                    var file: [UInt8] = []
                    for header in encoder.headers { XCTAssertTrue(mux.submit(header)) }
                    while let page = mux.nextPage(force: true) { file += page.bytes }
                    for packet in try encoder.encode(Array(repeating: signal, count: channels)) + encoder.finish() {
                        XCTAssertTrue(mux.submit(packet))
                        while let page = mux.nextPage() { file += page.bytes }
                    }
                    let (sampleRate, decoded) = try decodeFirstChannel(file)
                    XCTAssertEqual(sampleRate, rate)
                    XCTAssertEqual(decoded.count, signal.count)
                    let peak = Double(decoded.map(abs).max() ?? 0)
                    let tolerance = Double(0.15 - 0.1 * q)
                    XCTAssertEqual(peak, 0.95, accuracy: tolerance, "channels=\(channels) rate=\(rate) q=\(q)")
                    cases += 1
                }
                q = Float(Double(q) + 0.1)
            }
        }
        XCTAssertEqual(cases, 528)
    }
    private func decodeFirstChannel(_ file: [UInt8]) throws -> (Int, [Float]) {
        let sync = OggSync()
        var stream: OggStreamDecoder?, decoder: VorbisDecoder?
        var headers: [OggPacket] = [], samples: [Float] = []
        var offset = 0
        while offset < file.count {
            let end = min(file.count, offset + (offset == 0 ? 8192 : 4096))
            XCTAssertTrue(sync.append(file[offset..<end]))
            offset = end
            pages: while true {
                switch sync.nextPage() {
                case .needMoreData: break pages
                case .lostSync: throw VorbisError.hole
                case .page(let page):
                    if stream == nil { stream = OggStreamDecoder(serialNumber: page.serialNumber) }
                    guard let stream, stream.submit(page) else { throw VorbisError.badPacket }
                    packets: while true {
                        switch stream.nextPacket() {
                        case .needMoreData: break packets
                        case .gap: throw VorbisError.hole
                        case .packet(let packet):
                            if let decoder { samples += try decoder.decode(packet).channels[0] }
                            else {
                                headers.append(packet)
                                if headers.count == 3 { decoder = try VorbisDecoder(headers: headers) }
                            }
                        }
                    }
                }
            }
        }
        return (try XCTUnwrap(decoder).info.sampleRate, samples)
    }
}

final class MemorySource: VorbisByteSource {
    let bytes: [UInt8]
    let maxRead: Int
    var offset = 0
    var closes = 0
    init(_ bytes: [UInt8], maxRead: Int = 4096) { self.bytes = bytes; self.maxRead = maxRead }
    func read(into buffer: inout [UInt8]) -> Int {
        let n = min(buffer.count, maxRead, bytes.count - offset)
        if n > 0 {
            buffer.replaceSubrange(0..<n, with: bytes[offset..<offset + n])
            offset += n
        }
        return n
    }
    func close() { closes += 1 }
}
