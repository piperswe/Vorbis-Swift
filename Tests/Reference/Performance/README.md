# Release benchmarks

The driver compares the same two 44.1 kHz, stereo, 16-bit inputs in
every build. The tonal clip uses a synth melody and bass. The transient
clip adds percussive pulses and seeded noise. It generates WAV files
and encodes them once with Xiph. All decoders read those same Ogg
files. The 3-second workload uses the first 3 seconds of each clip.
The 60-second workload repeats the 12-second PCM five times.

The driver uses one warmup per build and operation, then randomizes
build order per round on the same logical CPU. CPU time is the sum of
child user and system time. Wall time includes process launch. Output
goes to `/dev/null`. Each row contains median CPU and wall seconds,
followed by the per-round CPU times. Input paths, executable labels,
and the requested round count are explicit.

Use Swift 6.1.3 and Clang 17 on Linux x86-64. Check out the baseline
and candidate in separate worktrees. Run the repository's reference
verification with Docker and a persistent scratch directory to build
libogg 1.3.6 and libvorbis 1.3.7 from their verified archives.
The corpus helpers use Python 3.11 or later and FFmpeg with libvorbis.

```sh
performance="$PWD/Tests/Reference/Performance"
export VORBIS_REFERENCE_WORK="$PWD/reference-build"
Tests/Reference/verify.sh
reference="$VORBIS_REFERENCE_WORK"
mkdir -p "$reference/examples"
for example in encoder_example decoder_example vorbisfile_example; do
    clang -O2 -fno-fast-math -ffp-contract=off -I"$reference/prefix/include" \
        "$reference/libvorbis-1.3.7/examples/$example.c" -L"$reference/prefix/lib" \
        -lvorbisenc -lvorbisfile -lvorbis -logg -lm -o "$reference/examples/$example"
done
```

Build Swift release binaries from both worktrees. A native comparison
uses the exact same C examples for all three variants. For each Swift
worktree, run the following commands with its own `variant` scratch
directory. The examples need the native library and its Swift runtime
available when they run.

```sh
swift build --package-path Native --scratch-path "$variant/native" -c release
native=$(swift build --package-path Native --scratch-path "$variant/native" \
    -c release --show-bin-path)
mkdir -p "$variant/examples"
for example in encoder_example decoder_example vorbisfile_example; do
    clang -O2 -fno-fast-math -ffp-contract=off -I"$reference/prefix/include" \
        "$reference/libvorbis-1.3.7/examples/$example.c" -L"$native" -lVorbisC \
        "-Wl,-rpath,$native" "$reference/prefix/lib/libogg.a" -lm -o "$variant/examples/$example"
done
```

Set `baseline` and `candidate` to the two variant directories. Set
`VORBIS_BENCHMARK_CPU` to one allowed logical CPU. Reuse the generated
Ogg files on every repeat so each binary receives the same bytes.

```sh
swift_runtime=$(swift -print-target-info | python3 -c \
    'import json, sys; print(json.load(sys.stdin)["paths"]["runtimeLibraryPaths"][0])')
export LD_LIBRARY_PATH="$swift_runtime${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
taskset -c "$VORBIS_BENCHMARK_CPU" python3 "$performance/benchmark-release.py" inputs-12s \
    upstream="$reference/examples" before="$baseline/examples" after="$candidate/examples" \
    --generate --seconds 12 --rounds 9 > measurements-12s.txt
taskset -c "$VORBIS_BENCHMARK_CPU" python3 "$performance/benchmark-release.py" inputs-60s \
    upstream="$reference/examples" before="$baseline/examples" after="$candidate/examples" \
    --generate --seconds 60 --rounds 9 > measurements-60s.txt
python3 "$performance/summarize-paired-bench.py" --before before --after after measurements-60s.txt
```

For the Swift CLI replay, build each worktree with `swift build -c release`
and pass the resulting binary directories as `before` and `after`.
Run the driver with `--generate --seconds 3 --rounds 3` for the original
baseline replay. Save the generated corpus for later timings. The Xiph
example chooses the Ogg stream serial number, which can vary between
generations.

## Correctness checks

Run `swift test -c release` from the candidate checkout with Swift
6.1.3. Run `Tests/Reference/memory-safety.sh` with Swift 6.3.3 for the
strict compiler check. The reference verification command above checks
the C ABI matrix, callbacks, controls, and PCM buffers.

Compare emitted Vorbis packet payloads on the generated stereo inputs.
The packet comparison follows Ogg lacing and excludes page serial
numbers and page boundaries. The script requires Python 3.11 or later.
The decoder commands below check the sample tolerances used by the
selected revision.

```sh
python3 "$performance/verify-release.py" inputs-12s "$reference/examples" "$candidate/examples" --encode-only
python3 "$performance/verify-release.py" inputs-60s "$reference/examples" "$candidate/examples" --encode-only
```

For Float32 PCM, compile `Tests/Reference/fixture.c` from the candidate
checkout with the same compiler options as the examples. Link one
copy against the Xiph archives and one against `libVorbisC` and the
libogg archive. Use the `native` path from the candidate build.

```sh
clang -O2 -fno-fast-math -ffp-contract=off -I"$reference/prefix/include" \
    Tests/Reference/fixture.c -L"$reference/prefix/lib" \
    -lvorbisenc -lvorbisfile -lvorbis -logg -lm -o "$reference/fixture"
clang -O2 -fno-fast-math -ffp-contract=off -I"$reference/prefix/include" \
    Tests/Reference/fixture.c -L"$native" -lVorbisC "-Wl,-rpath,$native" \
    "$reference/prefix/lib/libogg.a" -lm -o "$candidate/fixture"
```

## Mono and six-channel decoder workloads

Use FFmpeg with its libvorbis encoder to convert the same 60-second
WAV files into mono and 5.1 streams. Keep the Ogg files for every repeat.
Record the FFmpeg version and file hashes with the results.

```sh
mkdir -p inputs-mono-60s inputs-surround-60s
for clip in tonal transient; do
    ffmpeg -v error -nostdin -i "inputs-60s/$clip.wav" -ac 1 -c:a libvorbis -q:a 4 \
        "inputs-mono-60s/$clip.ogg"
    ffmpeg -v error -nostdin -i "inputs-60s/$clip.wav" \
        -af 'pan=5.1|FL=FL|FR=FR|FC=0.5*FL+0.5*FR|LFE=0.25*FL|BL=0.7*FR|BR=0.7*FL' \
        -c:a libvorbis -q:a 4 "inputs-surround-60s/$clip.ogg"
done
for corpus in inputs-mono-60s inputs-surround-60s; do
    taskset -c "$VORBIS_BENCHMARK_CPU" python3 "$performance/benchmark-release.py" "$corpus" \
        upstream="$reference/examples" before="$baseline/examples" after="$candidate/examples" \
        --operation decoder_example --operation vorbisfile_example --rounds 7 > "$corpus.tsv"
    python3 "$performance/verify-release.py" "$corpus" "$reference/examples" "$candidate/examples" --decode-only
done
python3 "$performance/verify-float-release.py" "$reference/fixture" "$candidate/fixture" \
    inputs-mono-60s inputs-surround-60s
```

## Sustained silence

This workload measures blocks with no active floor. Generate a separate
60-second Ogg file for each channel layout and reuse those files for all
implementations.

```sh
mkdir -p inputs-silence
for layout in mono stereo 5.1; do
    ffmpeg -nostdin -v error -f lavfi -i "anullsrc=r=44100:cl=$layout" \
        -t 60 -c:a libvorbis -q:a 4 "inputs-silence/$layout.ogg"
done
taskset -c "$VORBIS_BENCHMARK_CPU" python3 "$performance/benchmark-release.py" inputs-silence \
    upstream="$reference/examples" before="$baseline/examples" after="$candidate/examples" \
    --clip mono --clip stereo --clip 5.1 --operation decoder_example \
    --operation vorbisfile_example --rounds 9 > measurements-silence.tsv
python3 "$performance/verify-release.py" inputs-silence "$reference/examples" "$candidate/examples" \
    --decode-only --clip mono --clip stereo --clip 5.1
python3 "$performance/verify-float-release.py" "$reference/fixture" "$candidate/fixture" inputs-silence \
    --clip mono --clip stereo --clip 5.1
```

## Float32 file timing

The existing reference fixture accepts the clip name and uses
`ov_read_float`. Build it once against Xiph and once for each
Swift native library as above. All variants write the same
interleaved binary32 PCM to `/dev/null`.

```sh
taskset -c "$VORBIS_BENCHMARK_CPU" python3 "$performance/benchmark-float.py" inputs-60s \
    upstream="$reference/fixture" before="$baseline/fixture" after="$candidate/fixture" \
    --rounds 9 > measurements-float.tsv
python3 "$performance/summarize-paired-bench.py" --before before --after after measurements-float.tsv
```

## Sustained silence and paused encoding

Generate a canonical 60-second stereo PCM WAV of positive zeros. The
paused workload keeps 0.75 seconds of audio at the start of each
three-second section in the 12-second clips.

```sh
python3 - <<'PY'
from pathlib import Path
import wave

silent = Path('inputs-silent-encoder')
paused = Path('inputs-paused-encoder')
silent.mkdir(exist_ok=True)
paused.mkdir(exist_ok=True)
with wave.open(str(silent / 'silence.wav'), 'wb') as target:
    target.setparams((2, 2, 44100, 0, 'NONE', 'not compressed'))
    second = bytes(44100 * 4)
    for _ in range(60):
        target.writeframesraw(second)
for clip in ('tonal', 'transient'):
    with wave.open(f'inputs-12s/{clip}.wav', 'rb') as source:
        params = source.getparams()
        with wave.open(str(paused / f'{clip}.wav'), 'wb') as target:
            target.setparams(params)
            frames_per_section = params.framerate // 4
            for section in range(params.nframes // frames_per_section):
                block = source.readframes(frames_per_section)
                target.writeframesraw(block if section % 12 < 3 else bytes(len(block)))
PY
"$reference/examples/encoder_example" < inputs-silent-encoder/silence.wav \
    > inputs-silent-encoder/silence.ogg
for clip in tonal transient; do
    "$reference/examples/encoder_example" < "inputs-paused-encoder/$clip.wav" \
        > "inputs-paused-encoder/$clip.ogg"
done
taskset -c "$VORBIS_BENCHMARK_CPU" python3 "$performance/benchmark-release.py" \
    inputs-silent-encoder upstream="$reference/examples" before="$baseline/examples" \
    after="$candidate/examples" --operation encoder_example --clip silence --rounds 13
python3 "$performance/verify-release.py" inputs-silent-encoder \
    "$reference/examples" "$candidate/examples" --clip silence --encode-only
```

For the paused workload, use `inputs-paused-encoder` and omit `--clip silence`.
The WAV bytes used in the recorded runs match these SHA-256 digests.

```text
b223e7f3b714f555eec503c9943563fbb9e9ce693747f4ad24927c67dac8a66d  inputs-silent-encoder/silence.wav
a6f47219bcb9300c620ab5f9f971d4b6bfa535c45438d013ee2274de799f2ca9  inputs-paused-encoder/tonal.wav
4627a0d5cc60eb03a74997b8fcd1125d6b4c6ee4b71e5d88343b809ca1eeb9a9  inputs-paused-encoder/transient.wav
```

## Decoder sample tolerances

The stereo checks measure the maximum sample difference and the number
of changed samples. Use the built Float32 fixtures and the examples
from each build. The benchmark host is little-endian.

```sh
for corpus in inputs-12s inputs-60s inputs-paused-encoder; do
    python3 "$performance/verify-decoder-tolerance.py" "$reference/fixture" "$candidate/fixture" \
        "$reference/examples" "$candidate/examples" "$corpus" \
        --float-tolerance 0.00002 --int16-tolerance 1
done
```

The output columns give the clip, output path, sample count, number of
changed sample values, and maximum absolute difference.

## Managed 5.1 streams with long blocks

Use the same stereo input files and 5.1 projection as above. The managed
bitrate setting below produces 512- and 4,096-sample blocks in FFmpeg
7.1.5 with Xiph libvorbis. Keep the generated Ogg bytes for repeats.
Set `baseline` to the `b263639` build to reproduce the paired refinement
comparison, and `candidate` to the `29a496f` build.

```sh
mkdir -p inputs-surround-managed
for clip in tonal transient; do
    ffmpeg -v error -nostdin -i "inputs-60s/$clip.wav" -t 30 \
        -af 'pan=5.1|FL=FL|FR=FR|FC=0.5*FL+0.5*FR|LFE=0.25*FL|BL=0.7*FR|BR=0.7*FL' \
        -c:a libvorbis -b:a 90000 "inputs-surround-managed/$clip.ogg"
done
taskset -c "$VORBIS_BENCHMARK_CPU" python3 "$performance/benchmark-release.py" \
    inputs-surround-managed upstream="$reference/examples" prior="$baseline/examples" \
    selected="$candidate/examples" --rounds 13 \
    --operation decoder_example --operation vorbisfile_example
python3 "$performance/verify-release.py" inputs-surround-managed \
    "$reference/examples" "$candidate/examples" --decode-only
python3 "$performance/verify-float-release.py" "$reference/fixture" "$candidate/fixture" \
    inputs-surround-managed
```

For the original-to-refined replay, set `-t 2`, keep only the tonal clip,
and run three rounds with the original, combined, and refined Swift
binaries in the same group as Xiph.

For the shared-plan comparisons, use `29a496f` as `baseline` and
`b129aeb` as `candidate`. The same driver runs the ordinary
stereo and mono examples, managed 5.1, and the silence workloads above.
