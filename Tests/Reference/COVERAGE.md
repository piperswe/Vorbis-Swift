# Vorbis 1.3.7 verification

## Reference and acceptance criteria

The reference job runs the amd64 Swift 6.1.3 Ubuntu Noble image at digest `sha256:e38e277944fab5b019177455679ffc4fdb2b19dd7eecf37698e5b6c5e58a1710`. Its Clang 17.0.0 is built from Swift LLVM revision `1026de6a0a1b60acae9cf0515b529c2a9aaebcab`. The reference libraries use `-O2 -fno-fast-math -ffp-contract=off`.

| Reference archive | SHA-256 |
| --- | --- |
| libvorbis-1.3.7.tar.gz | `0e982409a9c3fc82ee06e08205b1355e5c6aa4c36bca58146ef399621b0ce5ab` |
| libogg-1.3.6.tar.gz | `83e6704730683d004d20e21b8f7f55dcb3383cdf84c0daedf30bde175f774638` |

| Upstream case or interface | Verification |
| --- | --- |
| `lib/sharedbook.c`, `_V_SELFTEST` | All five hand-calculated map type 0, 1, and 2 vectors, including sequential accumulation. Original tolerance of 0.0001. |
| `test/test.c`, `util.c`, and `write_read.c` | 528 Ogg round trips. One through eight channels, 44.1/48/32/22.05/16/96 kHz, and eleven Float quality values stepped from −0.05 through 0.95. Check the original 2,048-frame windowed sine, decoded rate, peak bound, and frame count. The original C test also runs against VorbisC. |
| Packet encoder | Six reference cases cover a transient surrounded by tonal audio, VBR, managed bitrate, coupled and uncoupled stereo, 5.1, seven frames, and an empty stream. Compare all three headers, every audio packet, packet number, granule, BOS, and EOS on Linux x86-64. |
| Packet decoder | Compare every interleaved channel sample and frame count with Xiph float PCM. The portable absolute per-sample tolerance is 0.00002. Opposite-polarity stereo and channel-specific surround input detect channel swaps. |
| Decoder examples | The packet and file CLI examples must produce the same number of PCM16 samples as Xiph. Each signed sample may differ by at most one quantization step. |
| Floor 0 | An original 96-frame fixture uses a nonzero LSP floor, ordered and sparse codebooks, and residue type 0. Xiph independently produces its PCM. |
| Independent interoperability | Decode Xiph packets in Swift. Re-encode the original input in Swift, mux it, decode the result using Xiph, and compare its PCM byte-for-byte on the pinned reference platform. |
| File and streaming behavior | Fragmented callbacks, binary comments crossing pages, failed and borrowed opens, changing formats in a chain, corruption, truncation, filtered PCM, endian and signedness conversion, half rate, crosslap, and exact seek positions. The C callback client compares status transitions and close counts with Xiph. |
| Seeking example | 1,000 cases each for raw, page-frame, exact-frame, page-time, and exact-time seeking. The sample data after each seek must match a linear decode. |
| `codec.h` | Verify all 36 public functions are exported. The original C test exercises the analysis, bitrate, and synthesis lifecycle. C and Swift tests cover owned and borrowed buffers, tags, and headers. |
| `vorbisenc.h` | Verify all six public functions are exported. Compare C transcripts for legacy and modern rate controls, coupling, low-pass filtering, impulse tuning, and controls after setup finalization. |
| `vorbisfile.h` | Verify all 36 public functions are exported, including `ov_read_filter`. Compile the original headers into independent clients. Compare partial opens, callbacks, seek/lap variants, and half-rate behavior with Xiph. |
| Package consumers | Compile and run a new SwiftPM Swift client and a new SwiftPM C client. Cross-build both products for iOS, tvOS, watchOS, and visionOS simulators. Check public struct sizes at compile time on 64-bit and arm64_32 native builds. |

On other architectures the decoder tolerance and metadata checks apply. Encoder packet byte equality is gated on the reference architecture, where the floating-point implementation is pinned. The bundled packet transcripts use little-endian fields for byte length (4), granule (8), packet number (8), and two one-byte flags, followed by the packet payload. The PCM fixtures contain little-endian interleaved binary32 samples.

## Commands

```sh
swift test
swift test -c release
Tests/Reference/consumers.sh
Tests/Reference/verify.sh /path/to/libogg-1.3.6.tar.gz /path/to/libvorbis-1.3.7.tar.gz
Tests/Reference/simulators.sh
```

The reference script requires Bash, Python 3, Docker with linux/amd64 support, and either the local archives or network access to download them. It first verifies both archives, compiles Xiph’s libraries, runs both original upstream tests, and regenerates every fixture. It then runs the Swift tests, builds VorbisC, compiles the unmodified C matrix against it, exercises the five examples, and compiles clean package consumers. Set `OGG_SWIFT_CHECKOUT` to a local Git checkout containing the pinned Ogg-Swift release tag for offline dependency resolution. Set `VORBIS_REFERENCE_WORK` to retain the intermediate streams, reference binaries, and comparison transcripts.

The simulator script uses the installed Xcode SDKs. Its result is a cross-build. The arm64_32 native build checks the physical Apple Watch ABI separately.

## Regenerating the Swift kernel

```sh
Tools/Port/regenerate.sh /path/to/libogg-1.3.6.tar.gz /path/to/libvorbis-1.3.7.tar.gz
```

The default command regenerates into a temporary directory, then compares every emitted Swift unit and the complete data tables. Add `--write` to update them. The maintainer build uses Docker, Python 3, Xcode, and LLVM 23.1.5. Set `LLVM_BIN` to the LLVM bin directory when using a toolchain outside Homebrew.

The emitted functions use Swift arithmetic, checked allocation-relative loads and stores, and signature-checked dispatch. The generator recovers structured loops and branches where each source block has a unique structured placement. Other functions retain explicit control flow. Tables include the numeric data and relocations needed to reconstruct reference codebooks and mode templates. The root Swift API owns its records. The separate Native package projects caller records and buffers into the same internal layout for both C ABIs. The native product builds Ogg under a distinct module name. `Tests/Reference/memory-safety.sh` checks the Swift library targets with strict memory safety diagnostics.
