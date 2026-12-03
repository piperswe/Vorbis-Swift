import XCTest
import Ogg
@testable import Vorbis
@_spi(Port) import VorbisDSP

final class CodecTests: XCTestCase {
    // Matches test/util.c: the second half of this buffer is silent.
    func sine() -> [Float] {
        (0..<2048).map { k in
            guard k < 1024 else { return 0 }
            let phase = 2 * Double.pi * Double(k)
            let tone = Float(sin(phase / 32 + 0.4))
            return Float(Double(tone) * 0.95 * (0.5 - 0.5 * cos(phase / 1023)))
        }
    }
    func testPacketRoundTrip() throws {
        let samples = sine()
        let tags = VorbisComments(entries: [Array("ARTIST=first".utf8), Array("artist=second".utf8), [65,61,0,255]])
        let encoder = try VorbisEncoder(.init(sampleRate: 44100, channels: 2), comments: tags)
        let decoder = try VorbisDecoder(headers: encoder.headers)
        XCTAssertEqual(decoder.comments.entries, tags.entries)
        let packets = try encoder.encode([samples, samples.map { -$0 }]) + encoder.finish()
        XCTAssertEqual(packets.last?.granulePosition, 2048)
        XCTAssertEqual(packets.last?.isEnd, true)
        var output = [[Float]](repeating: [], count: 2)
        for packet in packets {
            let pcm = try decoder.decode(packet)
            for ch in output.indices { output[ch] += pcm.channels[ch] }
        }
        XCTAssertEqual(output[0].count, 2048)
        let energy = samples.reduce(Float(0)) { $0 + $1 * $1 }
        let left = zip(samples, output[0]).reduce(Float(0)) { $0 + $1.0 * $1.1 }
        let right = zip(samples, output[1]).reduce(Float(0)) { $0 + $1.0 * $1.1 }
        XCTAssertGreaterThan(left / energy, 0.9)
        XCTAssertLessThan(right / energy, -0.9)
        XCTAssertEqual(try encoder.finish(), [])
    }
    func testEncoderControls() throws {
        var config = VorbisEncoderConfiguration(sampleRate: 48000, channels: 2,
            mode: .managed(minimum: 96000, nominal: 128000, maximum: 160000))
        var limits = VorbisBitrateManagement()
        limits.reservoirBits = 64000
        limits.reservoirBias = 0.4
        limits.averageDampingSeconds = 2
        config.bitrateManagement = limits
        config.channelCoupling = true
        config.impulseBlockNoiseBias = -4
        config.lowpassKilohertz = 14
        let encoder = try VorbisEncoder(config)
        let signal = sine()
        let packets = try encoder.encode([signal, signal]) + encoder.finish()
        XCTAssertEqual(packets.last?.granulePosition, 2048)
        XCTAssertThrowsError(try encoder.encode([signal, signal]))
        limits.reservoirBias = 2
        config.bitrateManagement = limits
        XCTAssertThrowsError(try VorbisEncoder(config))
        config.bitrateManagement = .init(enabled: false)
        XCTAssertNoThrow(try VorbisEncoder(config))
    }

}
