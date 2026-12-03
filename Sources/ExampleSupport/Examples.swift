import Foundation
import Ogg
import Vorbis

enum ExampleError: Error { case invalidWAV, truncatedHeader, inconsistentSeek, stereoRequired }

private func message(_ text: String) { FileHandle.standardError.write(Data((text + "\n").utf8)) }

private class StandardInput: VorbisByteSource {
    let input = FileHandle.standardInput
    func read(into buffer: inout [UInt8]) throws -> Int {
        let data = try input.read(upToCount: buffer.count) ?? Data()
        buffer.replaceSubrange(0..<data.count, with: data)
        return data.count
    }
}
private final class SeekableInput: StandardInput, VorbisSeekableByteSource {
    func seek(_ offset: Int64, from origin: VorbisSeekOrigin) throws {
        guard lseek(input.fileDescriptor, off_t(offset), origin.rawValue) >= 0 else { throw VorbisError.unseekable }
    }
    func tell() throws -> Int64 { Int64(lseek(input.fileDescriptor, 0, SEEK_CUR)) }
}
private func openInput() throws -> VorbisFile {
    if lseek(FileHandle.standardInput.fileDescriptor, 0, SEEK_CUR) >= 0 {
        return try VorbisFile(source: SeekableInput(), closeOnDeinit: false)
    }
    return try VorbisFile(source: StandardInput(), closeOnDeinit: false)
}

public enum Examples {
    public static func encode() throws {
        let input = FileHandle.standardInput, output = FileHandle.standardOutput
        func read(_ count: Int) throws -> Data {
            var data = Data()
            while data.count < count {
                guard let chunk = try input.read(upToCount: count - data.count), !chunk.isEmpty else { break }
                data.append(chunk)
            }
            return data
        }
        let prefix = try read(12)
        guard prefix.count == 12, prefix.prefix(4) == Data("RIFF".utf8),
              prefix.suffix(4) == Data("WAVE".utf8) else { throw ExampleError.invalidWAV }
        var remaining = 0
        while true {
            let chunk = try read(8)
            guard chunk.count == 8 else { throw ExampleError.invalidWAV }
            let size = Int(chunk.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: 4, as: UInt32.self) })
            if chunk.prefix(4) == Data("data".utf8) { remaining = size; break }
            var skip = size + (size & 1)
            while skip > 0 {
                let n = min(skip, 4096)
                guard try read(n).count == n else { throw ExampleError.invalidWAV }
                skip -= n
            }
        }
        let encoder = try VorbisEncoder(.init(sampleRate: 44100, channels: 2, mode: .quality(0.1)),
            comments: .init(entries: [Array("ENCODER=encoder_example.c".utf8)]))
        let stream = OggStreamEncoder(serialNumber: UInt32.random(in: .min ... .max))
        func write(_ packets: [OggPacket], flush: Bool = false) throws {
            for packet in packets {
                guard stream.submit(packet) else { throw VorbisError(-129) }
                while let page = stream.nextPage() { output.write(Data(page.bytes)) }
            }
            if flush { while let page = stream.nextPage(force: true) { output.write(Data(page.bytes)) } }
        }
        try write(encoder.headers, flush: true)
        while remaining > 0 {
            let data = try read(min(remaining, 4096))
            guard !data.isEmpty else { break }
            guard data.count % 4 == 0 else { throw ExampleError.invalidWAV }
            let channels: [[Float]] = data.withUnsafeBytes { bytes in
                (0..<2).map { ch in
                    stride(from: 2 * ch, to: bytes.count, by: 4).map {
                        Float(bytes.loadUnaligned(fromByteOffset: $0, as: Int16.self)) / 32768
                    }
                }
            }
            try write(encoder.encode(channels))
            remaining -= data.count
        }
        try write(encoder.finish(), flush: true)
    }

    public static func decodePackets() throws {
        let sync = OggSync(), input = FileHandle.standardInput
        var stream: OggStreamDecoder?, decoder: VorbisDecoder?, headers: [OggPacket] = []
        while let data = try input.read(upToCount: 4096), !data.isEmpty {
            guard sync.append(data) else { throw VorbisError(-129) }
            pages: while true {
                switch sync.nextPage() {
                case .needMoreData: break pages
                case .lostSync: message("Lost Ogg page synchronization")
                case .page(let page):
                    if page.isBeginning {
                        stream = OggStreamDecoder(serialNumber: page.serialNumber)
                        decoder = nil
                        headers = []
                    }
                    guard let stream, stream.serialNumber == page.serialNumber, stream.submit(page) else { continue }
                    packets: while true {
                        switch stream.nextPacket() {
                        case .needMoreData: break packets
                        case .gap: message("Missing Ogg packet")
                        case .packet(let packet):
                            if headers.count < 3 {
                                headers.append(packet)
                                if headers.count == 3 {
                                    let opened = try VorbisDecoder(headers: headers)
                                    decoder = opened
                                    describe(opened.info, opened.comments)
                                }
                            } else if let decoder {
                                let pcm = try decoder.decode(packet)
                                var output: [Int16] = []
                                output.reserveCapacity(pcm.frameCount * pcm.channels.count)
                                for i in 0..<pcm.frameCount {
                                    for ch in pcm.channels {
                                        let value = floor(ch[i] * 32767 + 0.5)
                                        output.append(Int16(max(-32768, min(32767, value))))
                                    }
                                }
                                output.withUnsafeBytes { FileHandle.standardOutput.write(Data($0)) }
                            }
                        }
                    }
                }
            }
        }
        guard headers.count == 3 else { throw ExampleError.truncatedHeader }
    }

    private static func describe(_ info: VorbisStreamInfo, _ comments: VorbisComments) {
        for entry in comments.entries { message(String(decoding: entry, as: UTF8.self)) }
        message("Bitstream is \(info.channels) channel, \(info.sampleRate)Hz")
        message("Encoded by: " + String(decoding: comments.vendor, as: UTF8.self))
    }
    public static func decodeFile() throws {
        let file = try openInput()
        describe(try file.info(), try file.comments())
        message("Decoded length: \((try? file.frameTotal()) ?? -1) samples")
        while true {
            do {
                guard let chunk = try file.read(maxBytes: 4096, format: .sixteenBit(signed: true, bigEndian: false)) else { break }
                FileHandle.standardOutput.write(Data(chunk.bytes))
            } catch let error as VorbisError where error == .hole { continue }
        }
    }
    public static func chaining() throws {
        let file = try openInput()
        if file.isSeekable {
            print("Input bitstream contained \(file.linkCount) logical bitstream section(s).")
            print("Total bitstream samples: \(try file.frameTotal())")
            print("Total bitstream playing time: \(Int(try file.timeTotal())) seconds")
        } else { print("Standard input was not seekable.\nFirst logical bitstream information:") }
        for i in 0..<file.linkCount {
            let link = Int32(i), info = try file.info(link: link)
            print("Logical bitstream section \(i + 1)")
            print("\(info.sampleRate)Hz \(info.channels) channels bitrate \(file.bitrate(link: link) / 1000)kbps serial number=\(file.serialNumber(link: link))")
            if file.isSeekable {
                print("Header length: \(try file.headerByteCount(link: link)) bytes")
                print("Compressed length: \(try file.rawTotal(link: link)) bytes")
                print("Play time: \(Int(try file.timeTotal(link: link)))s")
            }
        }
    }
    public static func seeking() throws {
        let file = try openInput()
        guard file.isSeekable else { message("Standard input was not seekable."); return }
        for i in 0..<file.linkCount {
            guard try file.info(link: Int32(i)).channels == 2 else { throw ExampleError.stereoRequired }
        }
        let format = VorbisIntegerPCMFormat.eightBit(signed: true)
        var linear: [UInt8] = []
        while let chunk = try file.read(maxBytes: 4096, format: format) { linear += chunk.bytes }
        let frames = try file.frameTotal(), duration = try file.timeTotal(), bytes = try file.rawTotal()
        var seed: UInt64 = 1
        for mode in 0..<5 {
            for _ in 0..<1000 {
                seed = seed &* 6364136223846793005 &+ 1
                let fraction = Double(seed >> 11) / 9_007_199_254_740_992
                let frame = Int64(Double(frames) * fraction), time = duration * fraction
                let offset = Int64(Double(bytes) * fraction)
                switch mode {
                case 0: try file.seek(.byte(offset))
                case 1: try file.seek(.frame(frame, pageBoundary: true))
                case 2: try file.seek(.frame(frame))
                case 3: try file.seek(.time(time, pageBoundary: true))
                default: try file.seek(.time(time))
                }
                let actual = file.framePosition
                let timeTolerance = 1.0 / Double(try file.info().sampleRate)
                guard (0...frames).contains(actual), mode != 0 || file.rawPosition >= offset,
                      mode != 1 || actual <= frame, mode != 2 || actual == frame,
                      mode != 3 || file.timePosition <= time,
                      mode != 4 || abs(file.timePosition - time) <= timeTolerance else {
                    throw ExampleError.inconsistentSeek
                }
                if let chunk = try file.read(maxBytes: 4096, format: format) {
                    let start = Int(actual) * 2, end = start + chunk.bytes.count
                    guard end <= linear.count, linear[start..<end].elementsEqual(chunk.bytes) else {
                        throw ExampleError.inconsistentSeek
                    }
                }
            }
        }
        message("OK. 5000 seeks matched linear PCM.")
    }
}
