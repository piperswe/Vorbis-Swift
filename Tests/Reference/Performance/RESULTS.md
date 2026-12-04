# Release benchmark results

The comparison uses Xiph libvorbis 1.3.7 and libogg 1.3.6, Swift
6.1.3, and Clang 17 on Linux x86-64. Each implementation receives
identical PCM or Ogg input. The native examples share the same C
source. The test host schedules all versions on the same logical
CPU in randomized order within each round. The recorded samples
include process launch, codec setup, and output conversion.

## Original Swift release

The three-second replay compares the original Swift `0d9dc94` with
the selected optimized revision `b263639`. Both encoded streams
matched Xiph packet for packet. The six short decoder checks
met the Float32 tolerance and one-step PCM16 limit. Medians are
process CPU in milliseconds.

| Workload | Xiph | Original Swift | Optimized Swift |
| --- | ---: | ---: | ---: |
| Tonal encode | 56.54 | 7492.68 | 118.32 |
| Tonal packet decode | 5.28 | 1267.23 | 22.08 |
| Tonal file decode | 4.64 | 1224.00 | 19.13 |
| Transient encode | 58.98 | 7492.50 | 122.69 |
| Transient packet decode | 5.99 | 1225.25 | 21.25 |
| Transient file decode | 5.32 | 1297.82 | 21.70 |

An earlier replay of the exact optimized revision `fc19f6c` also
matched all six packet and integer PCM checks byte for byte.

- [Selected release samples](results/original-to-combined-3s.txt)
- [Short decoder sample differences](results/original-to-combined-short-tolerance.txt)
- [Earlier release samples](results/original-to-exact-silent-encoder-3s.txt) and [exact checks](results/original-to-exact-silent-encoder-parity.txt)

## Combined release

The combined source is `b263639`. It includes checked inactive
stereo analysis, a bounded stereo inverse transform, and aligned
setup-table loading. The 60-second silence encoder used 0.93×
Xiph CPU in the selected 13-round run. The earlier exact encoder
used 0.94× and 1.00× Xiph CPU in independent 13-round runs.

| Ordinary 60-second workload | Selected Swift CPU / Xiph CPU |
| --- | ---: |
| Stereo tonal encode | 1.14× |
| Stereo transient encode | 1.56× |
| Stereo packet decode | 1.68–1.69× |
| Stereo file decode | 1.71× |
| Six-channel packet and file decode | 1.35–1.51× |
| Mono packet decode | 2.15× |
| Mono file decode | 2.26–2.29× |

For active stereo encoding, the median per-round Swift-to-Xiph CPU
ratios were 1.17× tonal and 1.31× transient in the first run and 1.14×
and 1.32× in the repeat. The table uses each implementation's median
CPU time. Both raw files show host load spikes, especially in the
repeat. [First run](results/selected-encoder-stereo.txt) and
[repeat](results/selected-encoder-stereo-repeat.txt).

The two paused stereo encodes used 1.50× and 1.59× Xiph CPU.
The short file decoder used 5.0% and 4.2% less paired CPU than
`30cfcda` after the table-loading change. The per-round records
show the host's timing variation and separate startup-sensitive
from sustained workloads.

For sustained six-channel silence, Swift used 1.02× Xiph CPU for
packet decoding and 0.87× for file decoding. The 13-round stereo
silence ratios were 1.30× packet and 1.20× file. Mono silence used
1.86× packet and 2.10× file.

- [Sustained stereo encode](results/selected-encoder-stereo.txt)
- [Paused stereo encode](results/selected-encoder-paused-stereo.txt)
- [Selected silence encode](results/selected-encoder-sustained-silence.txt)
- [Earlier silence runs](results/combined-silent-stereo-encode-first.txt) and [repeat](results/combined-silent-stereo-encode-repeat.txt)
- [Short decode](results/combined-aligned-setup-short.txt)
- [Stereo decode](results/combined-aligned-setup-stereo.txt)
- [Six-channel decode](results/selected-surround-decode.txt)
- [Silence decode](results/selected-silence-decode.txt)
- [Mono decode](results/combined-aligned-setup-mono.txt)

A separate 13-round run timed the shared `ov_read_float` fixture with
Float32 PCM output to `/dev/null`. Selected Swift used 1.54–1.57× Xiph
CPU for stereo, 1.88–1.96× for mono, and 1.25–1.26× for six-channel
audio. [Stereo samples](results/selected-float32-stereo.txt),
[mono samples](results/selected-float32-mono.txt), and
[six-channel samples](results/selected-float32-surround.txt).

## Validation

The selected source passed all 41 Swift 6.1.3 release tests,
Swift 6.3.3 strict memory-safety checking, and the 528-case native
ABI matrix with callback, control, and buffer checks. Six encoded
streams matched Xiph packet for packet. Across 13 decoder inputs
and 39 sample comparisons, the maximum Float32 difference was
2.384e-7 and the maximum PCM16 difference was one least significant
bit. The reference coverage allows Float32 error up to 2e-5.

- [Exact encoded streams](results/combined-aligned-setup-packet-checks.txt)
- [Decoder sample differences](results/combined-aligned-setup-sample-differences.txt)
- [Exact surround and silence PCM](results/selected-surround-and-silence-exact.txt)

## Checked long-block surround refinement

The `29a496f` source fuses validation and input rotation in the checked
six-channel inverse transform. That removes an intermediate packed array
and enables the checked path for 4,096-sample blocks. The managed stereo
to 5.1 projection uses 90 kb/s Vorbis at 44.1 kHz and produces 512- and
4,096-sample blocks. Tests use the same Ogg bytes for every decoder.

| Managed 5.1 workload | First paired CPU change vs `b263639` | Repeat paired CPU change | Refined Swift median CPU / Xiph |
| --- | ---: | ---: | ---: |
| Tonal packet decode | -9.7% | -5.0% | 1.61–1.64× |
| Tonal file decode | -8.9% | -10.4% | 1.58–1.60× |
| Transient packet decode | -1.0% | -4.8% | 1.52–1.55× |
| Transient file decode | -12.5% | -9.8% | 1.47–1.55× |

Both runs use 13 rounds. The initial ordinary 5.1 comparisons at
qualities 4 and 10 changed by -2.8% to +1.4% paired versus `b263639`.
Their repeat changed by -1.1% to +2.5% paired, with the largest increase
on the quality-4 tonal packet decoder. The refined version used
1.23–1.38× Xiph CPU on the quality-10 repeat. All 18 Float32 and PCM16
comparisons across the three corpora matched Xiph byte for byte.

The two-second managed replay used 25.55 ms packet and 34.82 ms file CPU
on the refined build. Original Swift used 2,969.32 ms and 3,304.66 ms.
Xiph used 9.27 ms and 8.00 ms. Both paths produced byte-exact PCM16 on
the original, combined, and refined Swift releases. The raw records
show host-load variation, especially in the short file comparison.

- [Managed 5.1 first run](results/checked-surround-managed-first.txt) and [repeat](results/checked-surround-managed-repeat.txt)
- [Quality-4 samples](results/checked-surround-quality4.txt) and [repeat](results/checked-surround-quality4-repeat.txt)
- [Quality-10 samples](results/checked-surround-quality10.txt) and [repeat](results/checked-surround-quality10-repeat.txt)
- [Managed input hashes](results/checked-surround-managed-hashes.txt) and [exact PCM checks](results/checked-surround-exact-pcm.txt)
- [Short original-to-refined comparison](results/checked-surround-short-original.txt) and [exact PCM checks](results/checked-surround-short-exact.txt)

The refined source passed all 41 Swift 6.1.3 release tests, Swift
6.3.3 strict memory-safety checking, and the 528-case native ABI matrix
with callback, control, and buffer checks. The six encoded streams
continued to match Xiph packet for packet. The full 39-case decoder
sample comparison retained the same Float32 and PCM16 limits.
[Exact encoded streams](results/checked-surround-combined-packet-checks.txt)
and [decoder sample differences](results/checked-surround-combined-pcm-tolerance.txt).

The refined release repeated the sustained silence measurements in 13
rounds. Swift used 0.91× Xiph CPU for stereo encoding, 0.97× for 5.1
packet decoding, and 0.88× for 5.1 file decoding. All 2,589 encoded
packets and both PCM16 outputs matched exactly.
[Encoding samples](results/checked-surround-final-silence-encoder.txt),
[decoding samples](results/checked-surround-final-silence-decode.txt),
and [exact checks](results/checked-surround-final-silence-exact.txt).

The refined source used 1.12× Xiph CPU for active tonal stereo encoding
and 1.29× for transient stereo encoding. The repeated active stereo
PCM16 decoder ratios ranged from 1.63× to 1.73×. Across two mono decoder
runs, they ranged from 2.10× to 2.35×. The first mono run measured up to
4.3% higher paired CPU versus `b263639`. Its repeat ranged from -0.9%
to +1.1%.
[Stereo encode](results/checked-surround-final-active-encode.txt),
[stereo decode](results/checked-surround-final-stereo-decode.txt),
[mono decode](results/checked-surround-final-mono-decode.txt), and
[mono repeat](results/checked-surround-final-mono-repeat.txt).

## Shared decoder setup

The decoder now holds the immutable floor layout and the floor and
residue plans by reference. This reduces repeated copying and retaining
of the arrays they contain. The 13-round native comparisons use the
same inputs and compare CPU times within each randomized round.

| Stereo decode workload | First paired CPU change | Repeat paired CPU change | Refined Swift median CPU / Xiph |
| --- | ---: | ---: | ---: |
| Tonal packet decode | +0.2% | -2.6% | 1.63–1.67× |
| Tonal file decode | -1.7% | -3.8% | 1.66–1.67× |
| Transient packet decode | -3.5% | -3.6% | 1.66–1.71× |
| Transient file decode | -1.2% | -6.2% | 1.65–1.74× |

Changes compare with the checked 5.1 refinement. Mono changes ranged
from -1.9% to +1.5% paired across two runs, using 2.08–2.41× Xiph CPU.
The managed 5.1 repeat changed from -1.3% to +0.5% paired and used
1.52–1.55× Xiph CPU. All 16 PCM16 comparisons with the previous build
and all six full/paused/short encoded streams matched exactly.

- [Stereo first run](results/shared-plans-stereo-first.txt) and [repeat](results/shared-plans-stereo-repeat.txt)
- [Mono first run](results/shared-plans-mono-first.txt) and [repeat](results/shared-plans-mono-repeat.txt)
- [Managed surround run](results/shared-plans-managed-surround.txt)
- [Six encoded streams](results/shared-plans-exact-packets.txt) and [exact PCM checks](results/shared-plans-exact-pcm.txt)

The shared-plan release repeated the sustained quiet workloads at 0.94×
Xiph CPU for stereo encoding, 0.98× for 5.1 packet decoding, and 0.86× for
5.1 file decoding. The stereo silence packets and both 5.1 PCM outputs
matched byte for byte. Active stereo encode medians were 1.11× tonal and
1.30× transient. [Quiet encode](results/shared-plans-silence-encode.txt),
[quiet decode](results/shared-plans-silence-surround.txt),
[exact quiet checks](results/shared-plans-silence-exact.txt), and
[active encode](results/shared-plans-active-encode.txt).

On the two-second managed 5.1 input, native packet and file CPU fell by
about 99% from original Swift. Both PCM16 outputs matched Xiph exactly.
The short timings include setup and showed more variation. One 33-round
managed replay measured 10.6% higher tonal file CPU against the checked
5.1 refinement. The same workload in another 33-round run changed by
+0.7%. The two 33-round managed clips in that run ranged from -3.1% to
+3.7% paired. The short quality-4 5.1 clips ranged from -1.2% to +0.8%.
[Original-to-current samples](results/shared-plans-short-original.txt),
[exact short checks](results/shared-plans-short-exact.txt),
[managed repeat](results/shared-plans-short-managed-repeat.txt),
[first 33 rounds](results/shared-plans-short-managed-first-33.txt),
[second 33 rounds](results/shared-plans-short-managed-holdout.txt),
[quality-4 5.1 holdout](results/shared-plans-short-quality4-holdout.txt),
and [short stereo](results/shared-plans-short-stereo.txt).

The current source passed all 41 Swift 6.1.3 release tests, the Swift
6.3.3 strict memory-safety check, and all 528 native ABI cases with
callback, control, and buffer checks. The 39 general decoder comparisons
had maximum differences of 2.384e-7 Float32 and one PCM16 step. All six
surround Float32 files matched the reference byte for byte.
[Decoder sample differences](results/shared-plans-pcm-tolerance.txt)
and [exact surround Float32](results/shared-plans-surround-exact-float.txt).
