import Foundation
import XCTest
import Ogg
@testable import Vorbis

struct ReferenceCase {
    let name: String, channels: Int, rate: Int, frames: Int
    let coupling: Bool?
    static let all = [
        Self(name: "stereo", channels: 2, rate: 44100, frames: 8193, coupling: true),
        Self(name: "managed", channels: 2, rate: 48000, frames: 8193, coupling: nil),
        Self(name: "surround", channels: 6, rate: 48000, frames: 6145, coupling: true),
        Self(name: "uncoupled", channels: 2, rate: 32000, frames: 1025, coupling: false),
        Self(name: "short", channels: 1, rate: 16000, frames: 7, coupling: nil),
        Self(name: "empty", channels: 1, rate: 22050, frames: 0, coupling: nil)
    ]
    func encode() throws -> [OggPacket] {
        var config = VorbisEncoderConfiguration(sampleRate: rate, channels: channels,
            mode: name == "managed" ? .managed(minimum: 96000, nominal: 128000, maximum: 160000) : .quality(0.4))
        config.channelCoupling = coupling
        let encoder = try VorbisEncoder(config, comments: .init(entries: ["ARTIST=one","ARTIST=two"].map { Array($0.utf8) }))
        var result = encoder.headers, offset = 0, chunk = 0
        let schedule = [1,97,512,31,1024]
        while offset < frames {
            let count = min(schedule[chunk % 5], frames - offset)
            let samples: [[Float]] = (0..<channels).map { c in
                (offset..<offset+count).map { i in
                    var value = ((i * (c + 1) * 193) & 16383) - 8192
                    if (2048..<4096).contains(i) { value = i % 257 == 0 ? 30000 - c * 1400 : 0 }
                    return Float(value) / 32768
                }
            }
            result += try encoder.encode(samples)
            offset += count
            chunk += 1
        }
        return result + (try encoder.finish())
    }
}

func fixture(_ name: String, _ ext: String) throws -> Data {
    try Data(contentsOf: XCTUnwrap(Bundle.module.url(forResource: name, withExtension: ext, subdirectory: "Fixtures")))
}
func referencePackets(_ name: String) throws -> [OggPacket] {
    let data = try fixture(name,"packets")
    return try data.withUnsafeBytes { bytes in
        var cursor = 0, result: [OggPacket] = []
        while cursor < bytes.count {
            guard bytes.count - cursor >= 22 else { throw VorbisError.badPacket }
            let count = Int(bytes.loadUnaligned(fromByteOffset: cursor, as: UInt32.self))
            let granule = bytes.loadUnaligned(fromByteOffset: cursor + 4, as: Int64.self)
            let number = bytes.loadUnaligned(fromByteOffset: cursor + 12, as: Int64.self)
            let begin = bytes[cursor + 20] != 0, end = bytes[cursor + 21] != 0
            cursor += 22
            guard count <= bytes.count - cursor else { throw VorbisError.badPacket }
            result.append(OggPacket(Array(bytes[cursor..<cursor+count]), granulePosition: granule,
                                    number: number, isBeginning: begin, isEnd: end))
            cursor += count
        }
        return result
    }
}
func mux(_ packets: [OggPacket], serial: UInt32) -> Data {
    let stream = OggStreamEncoder(serialNumber: serial)
    var data = Data()
    for (i, packet) in packets.enumerated() {
        XCTAssertTrue(stream.submit(packet))
        while let page = stream.nextPage(force: i == 2) { data.append(contentsOf: page.bytes) }
    }
    return data
}

final class ReferenceTests: XCTestCase {
    func testEncoderPackets() throws {
        for config in ReferenceCase.all {
            let actual = try config.encode(), reference = try referencePackets(config.name)
            XCTAssertEqual(actual.count, reference.count, config.name)
            for (i,pair) in zip(actual, reference).enumerated() {
                XCTAssertEqual(pair.0.granulePosition, pair.1.granulePosition, "\(config.name) packet \(i)")
                XCTAssertEqual(pair.0.number, pair.1.number)
                XCTAssertEqual(pair.0.isEnd, pair.1.isEnd)
                XCTAssertEqual(pair.0.isBeginning, pair.1.isBeginning)
                #if os(Linux) && arch(x86_64)
                let requireBytes = true
                #else
                let requireBytes = i < 3
                #endif
                if requireBytes && pair.0.bytes != pair.1.bytes {
                    let first = zip(pair.0.bytes, pair.1.bytes).prefix { $0 == $1 }.count
                    XCTFail("\(config.name) packet \(i) first differs at byte \(first), lengths \(pair.0.bytes.count)/\(pair.1.bytes.count)")
                    return
                }
            }
            if let dir = ProcessInfo.processInfo.environment["VORBIS_EXPORT_DIR"] {
                try mux(actual, serial: 12345678).write(to: URL(fileURLWithPath: dir).appendingPathComponent(config.name + ".ogg"))
            }
        }
    }
    func testReferenceDecoding() throws {
        for config in ReferenceCase.all {
            let data = try fixture(config.name, "f32")
            let expected = data.withUnsafeBytes { bytes in
                stride(from: 0, to: bytes.count, by: 4).map { bytes.loadUnaligned(fromByteOffset: $0, as: Float.self) }
            }
            let packets = try referencePackets(config.name)
            let decoder = try VorbisDecoder(headers: Array(packets.prefix(3)))
            XCTAssertEqual(decoder.info.sampleRate, config.rate)
            var decoded: [Float] = []
            for packet in packets.dropFirst(3) {
                let pcm = try decoder.decode(packet)
                for i in 0..<pcm.frameCount { for channel in pcm.channels { decoded.append(channel[i]) } }
            }
            XCTAssertEqual(decoded.count, config.channels * config.frames, config.name)
            XCTAssertEqual(decoded.count, expected.count)
            let error = zip(decoded, expected).map { abs($0 - $1) }.max() ?? 0
            XCTAssertLessThanOrEqual(error, 0.00002, config.name)
        }
    }
    func testCallbackOwnershipAndChaining() throws {
        let one = try fixture("stereo","ogg")
        let two = try mux(referencePackets("short"), serial: 99)
        let source = MemorySource(Array(one + two), maxRead: 17)
        do {
            let reader = try VorbisFile(source: source)
            XCTAssertFalse(reader.isSeekable)
            XCTAssertThrowsError(try reader.seek(.frame(0)))
            var lengths = [Int:Int]()
            var holes: [Int] = []
            while true {
                do {
                    guard let block = try reader.read(maxFrames: 83) else { break }
                    lengths[block.link, default: 0] += block.pcm.frameCount
                } catch let error as VorbisError where error == .hole {
                    holes.append(lengths.values.reduce(0, +))
                }
            }
            // The 1.3.7 streaming reader reports OV_HOLE once at this boundary.
            XCTAssertEqual(holes, [8193])
            XCTAssertEqual(lengths, [0:8193,1:7])
        }
        XCTAssertEqual(source.closes, 1)
        let bad = MemorySource([0, 1, 2])
        XCTAssertThrowsError(try VorbisFile(source: bad))
        XCTAssertEqual(bad.closes, 0)
        let borrowed = MemorySource(Array(one))
        do { _ = try VorbisFile(source: borrowed, closeOnDeinit: false) }
        XCTAssertEqual(borrowed.closes, 0)
    }
    func testSeekingHalfRateAndFilter() throws {
        let path = try XCTUnwrap(Bundle.module.url(forResource: "stereo", withExtension: "ogg", subdirectory: "Fixtures")).path
        let file = try VorbisFile(path: path)
        XCTAssertEqual(try file.frameTotal(), 8193)
        let format = VorbisIntegerPCMFormat.sixteenBit(signed: true, bigEndian: false)
        var linear: [UInt8] = []
        while let chunk = try file.read(maxBytes: 1024, format: format) { linear += chunk.bytes }
        for frame in [0,1,127,1024,4097,8001,8192] {
            try file.seek(.frame(Int64(frame)))
            XCTAssertEqual(file.framePosition, Int64(frame))
            let chunk = try XCTUnwrap(file.read(maxBytes: 128, format: format))
            XCTAssertEqual(chunk.bytes, Array(linear[4*frame..<4*frame+chunk.bytes.count]))
        }
        try file.seek(.frame(0, pageBoundary: true), lapped: true)
        let filtered = try XCTUnwrap(file.read(maxBytes: 1024, format: format) { _, values in
            for i in values.indices { values[i] = 0 }
        })
        XCTAssertTrue(filtered.bytes.allSatisfy { $0 == 0 })
        try file.setHalfRate(true)
        try file.seek(.frame(201))
        XCTAssertEqual(file.framePosition, 200)
        XCTAssertTrue(file.halfRate)
    }
}
