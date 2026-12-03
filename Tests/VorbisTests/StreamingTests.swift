import Foundation
import XCTest
import Ogg
@testable import Vorbis

final class StreamingTests: XCTestCase {
    func testFloorZeroAndSparseBooks() throws {
        let bytes = try fixture("floor0", "ogg"), reference = try fixture("floor0", "f32")
        let file = try VorbisFile(source: MemorySource(Array(bytes), maxRead: 3))
        var actual: [Float] = []
        while let next = try file.read() { actual += next.pcm.channels[0] }
        XCTAssertEqual(actual.count, 96)
        XCTAssertGreaterThan(actual.map(abs).max() ?? 0, 0.5)
        reference.withUnsafeBytes { expected in
            XCTAssertEqual(expected.count, actual.count * 4)
            for i in actual.indices {
                XCTAssertEqual(actual[i], expected.loadUnaligned(fromByteOffset: i*4, as: Float.self), accuracy: 0.00002)
            }
        }
    }
    func testRawMetadataAcrossPages() throws {
        let entry = [UInt8](repeating: 255, count: 70000)
        let encoder = try VorbisEncoder(.init(sampleRate: 44100, channels: 1), comments: .init(entries: [entry]))
        var packets = encoder.headers
        var bytes = packets[1].bytes
        let oldLength = Int(bytes.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: 7, as: UInt32.self) })
        bytes.replaceSubrange(7..<11+oldLength, with: [3,0,0,0,65,0,255])
        packets[1].bytes = bytes
        packets += try encoder.finish()
        let decoder = try VorbisDecoder(headers: Array(packets.prefix(3)))
        XCTAssertEqual(decoder.comments.vendor, [65,0,255])
        let file = try VorbisFile(source: MemorySource(Array(mux(packets, serial: 101)), maxRead: 73))
        XCTAssertEqual(try file.comments(), decoder.comments)
        XCTAssertEqual(try file.comments().entries, [entry])
    }
    func testHeaderFailuresAndTruncation() throws {
        let packets = try referencePackets("stereo")
        for i in 0..<3 {
            var headers = Array(packets.prefix(3))
            headers[i].bytes = Array(headers[i].bytes.prefix(6))
            XCTAssertThrowsError(try VorbisDecoder(headers: headers))
        }
        let decoder = try VorbisDecoder(headers: Array(packets.prefix(3)))
        XCTAssertThrowsError(try decoder.decode(OggPacket([])))
        let stream = try fixture("stereo","ogg")
        XCTAssertThrowsError(try VorbisFile(source: MemorySource(Array(stream.prefix(15)))))
        var damaged = stream
        damaged[0] = 0
        XCTAssertThrowsError(try VorbisFile(source: MemorySource(Array(damaged))))
    }
    func testIntegerFormatsAndCrosslap() throws {
        let url = try XCTUnwrap(Bundle.module.url(forResource: "stereo", withExtension: "ogg", subdirectory: "Fixtures"))
        let file = try VorbisFile(path: url.path), other = try VorbisFile(path: url.path)
        let signed = try XCTUnwrap(file.read(maxBytes: 256, format: .sixteenBit(signed: true, bigEndian: false))).bytes
        try file.seek(.frame(0))
        let unsigned = try XCTUnwrap(file.read(maxBytes: 256, format: .sixteenBit(signed: false, bigEndian: true))).bytes
        for i in stride(from: 0, to: signed.count, by: 2) {
            XCTAssertEqual(signed[i], unsigned[i+1])
            XCTAssertEqual(signed[i+1] ^ 128, unsigned[i])
        }
        try other.seek(.time(0.05), lapped: true)
        let position = other.framePosition
        try file.crosslap(to: other)
        XCTAssertEqual(other.framePosition, position)
        XCTAssertNotNil(try other.read(maxFrames: 16))
    }
}
