# Vorbis for Swift

Encode and decode Vorbis packets, or read an Ogg Vorbis file or stream. The `Vorbis` SwiftPM product implements Xiph’s libvorbis, libvorbisenc, and libvorbisfile 1.3.7 in Swift. Ogg-Swift supplies the bit packing and container framing. The package supports Swift 6.1 or later on Linux, macOS 12, iOS and tvOS 15, watchOS 8, and visionOS 1. A separate local package builds the `VorbisC` dynamic library for C clients.

## Swift clients

Add `.package(path: "../Vorbis-Swift")` to your package dependencies and `.product(name: "Vorbis", package: "Vorbis-Swift")` to your target. In Xcode, add the root checkout as a local package and select **Vorbis**.

Keep one encoder and decoder per logical stream. PCM is planar, with one array per channel in Vorbis channel order. This example sends three chunks through a packet stream and drains the encoder at end of input.

```swift
import Vorbis

let encoder = try VorbisEncoder(
    .init(sampleRate: 48_000, channels: 1, mode: .quality(0.4)),
    comments: .init(entries: [Array("TITLE=Pulse".utf8)])
)
let decoder = try VorbisDecoder(headers: encoder.headers)
var decoded: [Float] = []

for chunk in [[Float](repeating: 0, count: 1000), [1], [Float](repeating: 0, count: 1000)] {
    for packet in try encoder.encode([chunk]) {
        decoded += try decoder.decode(packet).channels[0]
    }
}
for packet in try encoder.finish() {
    decoded += try decoder.decode(packet).channels[0]
}
precondition(decoded.count == 2001)
```

An encoder can buffer several chunks before emitting a packet. Its three headers and each returned `OggPacket` own their bytes. For container output, submit the headers to an `OggStreamEncoder`, flush its pages, then submit the audio packets. Preserve packet numbers, granule positions, and end-of-stream flags when transporting packets separately. The encoder configuration also supports managed bitrates, reservoir and damping settings, coupling, impulse-block noise bias, and low-pass controls.

```swift
let file = try VorbisFile(path: "recording.ogg")
try file.seek(.time(2.5))
while let chunk = try file.read(maxFrames: 1024) {
    let sampleRate = try file.info().sampleRate
    print(chunk.link, sampleRate, chunk.pcm.frameCount)
}
```

Use `VorbisByteSource` for pipes and incremental input, or implement `VorbisSeekableByteSource` to enable totals and seeking. Implement `read(into: inout [UInt8])` by filling the prefix of the supplied array and returning the byte count. Keep the array length fixed and return zero at end of input. A read stays within one logical link. Check the link when processing chained files because channel count and sample rate can change. An integer read supports signed or unsigned 8- and 16-bit PCM, byte order selection, and a synchronous filter that takes an `inout [Float]` for each channel. Edit the samples in place and preserve the array length. The file reader exposes raw, frame, and time positions, page and lapped seeking, crosslap, and half-rate decoding.

A successful open takes responsibility for closing a callback source unless you pass `closeOnDeinit: false`. A failed open leaves ownership with the caller. `VorbisError.code` preserves Xiph’s status code. A live stream can throw `.hole` for a discontinuity. The next read resumes at the next decodable packet. Vendor and comment bytes are available directly, including duplicate entries and embedded NUL bytes.

## C clients and examples

Add the **Native** subdirectory as a local package and select **VorbisC**. Keep the checkout together because both packages compile the same memory-safe Swift codec. The Native package translates C records, callbacks, and buffers at the ABI boundary. Include the usual headers under `<vorbis/>`. Callers using the low-level `ogg_*` C functions can link libogg or Ogg-Swift’s OggC product. VorbisC includes the Ogg type declarations needed by the public Vorbis headers.

For an external C build, run `swift build --package-path Native -c release --product VorbisC`. Add `Native/Sources/VorbisC/include` to the header search path, then link `-lVorbisC` from the directory printed by `swift build --package-path Native -c release --show-bin-path`. Keep the generated SwiftPM resource bundle with the consuming executable when distributing it. The library requires the Swift runtime.

The five executables follow the upstream standard-input and standard-output conventions.

| Executable | Input and output |
| --- | --- |
| `encoder_example` | Reads a stereo, 44.1 kHz, signed 16-bit little-endian WAV on stdin. Writes Ogg Vorbis on stdout at quality 0.1. |
| `decoder_example` | Decodes Ogg pages and packets from stdin to interleaved, native-endian signed 16-bit PCM on stdout. |
| `vorbisfile_example` | Uses the file API to decode stdin to interleaved signed 16-bit little-endian PCM on stdout. |
| `chaining_example` | Prints link metadata, durations, compressed lengths, and header lengths for seekable stdin. |
| `seeking_example` | Checks 5,000 seeded raw, frame, and time seeks against a linear stereo decode. Redirect a file to stdin to enable seeking. |

```sh
swift run -c release encoder_example < input.wav > output.ogg
swift run -c release vorbisfile_example < output.ogg > output.s16le
swift run -c release seeking_example < output.ogg
```

## Verification and source

Run `swift test` and `swift test -c release`. Both execute the full upstream test matrix and use bundled reference fixtures after SwiftPM resolves Ogg-Swift. Run `Tests/Reference/verify.sh` for the pinned Linux differential build. It accepts local copies of the libogg and libvorbis release archives, in that order. Run `Tests/Reference/memory-safety.sh` with a Swift toolchain that supports strict memory safety diagnostics. Details, numerical tolerances, and commands for consumers and simulators are in the [coverage guide](Tests/Reference/COVERAGE.md).

The DSP, psychoacoustics, encoder modes, codebooks, and file state machine are generated as Swift source using bounds-checked storage and typed dispatch from the verified 1.3.7 release. Generation resolves upstream C layouts and floating-point constants and preserves the reference arithmetic. Swift clients build the checked-in source and data with SwiftPM. LLVM and the original C libraries are used during regeneration and reference testing. Both packages use Ogg-Swift 0.1.0. [Xiph release](https://github.com/xiph/vorbis/releases/tag/v1.3.7) · [License](LICENSE)
