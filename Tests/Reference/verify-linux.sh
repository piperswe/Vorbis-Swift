#!/usr/bin/env bash
set -euo pipefail
cd /project
if [[ -d /ogg-swift/.git ]]; then
    git config --global --add safe.directory /ogg-swift
    git config --global --add safe.directory /ogg-swift/.git
    git config --global url.file:///ogg-swift.insteadOf https://github.com/piperswe/Ogg-Swift.git
fi
clang --version
swift --version
sh Tests/Reference/build-reference.sh
cp /work/inputs/floor0.ogg /work/fixtures/
(cd /work/fixtures && /work/fixture floor0)
diff -qr /work/fixtures Tests/VorbisTests/Fixtures
mkdir -p /work/encoded /work/native-test
VORBIS_EXPORT_DIR=/work/encoded swift test --scratch-path /work/swift -c release -j 6
(cd /work/encoded && for name in stereo managed surround uncoupled short empty; do
    /work/fixture "$name"
    cmp "$name.f32" "/work/fixtures/$name.f32"
done)
swift build --package-path Native --scratch-path /work/native -c release -j 6
bin=$(swift build --package-path Native --scratch-path /work/native -c release --show-bin-path)
lib="$bin/libVorbisC.so"
nm -D --defined-only "$lib" > /work/native-test/exports.txt
includes=(-I/work/libvorbis-1.3.7/include -I/work/prefix/include)
link=(-L"$bin" -lVorbisC "-Wl,-rpath,$bin")
clang "${includes[@]}" /work/libvorbis-1.3.7/test/*.c "${link[@]}" /work/prefix/lib/libogg.a -lm -o /work/native-test/upstream
(cd /work/native-test && ./upstream)
clang "${includes[@]}" Tests/Reference/callbacks.c "${link[@]}" -o /work/native-test/callbacks-swift
clang "${includes[@]}" Tests/Reference/callbacks.c -L/work/prefix/lib -lvorbisfile -lvorbis -logg -lm -o /work/native-test/callbacks-c
cat /work/fixtures/stereo.ogg /work/fixtures/floor0.ogg > /work/native-test/chain.ogg
for impl in c swift; do /work/native-test/callbacks-"$impl" /work/native-test/chain.ogg > /work/native-test/"$impl".txt; done
diff -u /work/native-test/{c,swift}.txt
clang "${includes[@]}" Tests/Reference/controls.c "${link[@]}" -o /work/native-test/controls-swift
clang "${includes[@]}" Tests/Reference/controls.c -L/work/prefix/lib -lvorbisenc -lvorbisfile -lvorbis -logg -lm -o /work/native-test/controls-c
for impl in c swift; do /work/native-test/controls-"$impl" /work/fixtures/stereo.ogg > /work/native-test/controls-"$impl".txt; done
diff -u /work/native-test/controls-{c,swift}.txt
clang "${includes[@]}" Tests/Reference/buffers.c "${link[@]}" -lm -o /work/native-test/buffers
/work/native-test/buffers
bin=$(swift build --scratch-path /work/swift -c release --show-bin-path)
"$bin/seeking_example" < /work/fixtures/stereo.ogg
for example in decoder_example vorbisfile_example; do
    clang "${includes[@]}" /work/libvorbis-1.3.7/examples/"$example".c -L/work/prefix/lib -lvorbisfile -lvorbis -logg -lm -o /work/native-test/reference-example
    /work/native-test/reference-example < /work/fixtures/stereo.ogg > /work/native-test/reference.pcm
    "$bin/$example" < /work/fixtures/stereo.ogg > /work/native-test/swift.pcm
    # A small Float32 difference can cross a PCM16 rounding boundary.
    python3 - "$example" /work/native-test/{reference,swift}.pcm <<'PY'
from pathlib import Path
from struct import iter_unpack
import sys

example, reference, swift = sys.argv[1:]
expected, actual = (Path(name).read_bytes() for name in (reference, swift))
if not expected or len(actual) != len(expected) or len(expected) % 2:
    sys.exit(f'{example}: invalid PCM16 lengths ({len(expected)} reference, {len(actual)} Swift bytes)')

for index, ((left,), (right,)) in enumerate(zip(iter_unpack('<h', expected), iter_unpack('<h', actual))):
    if abs(left - right) > 1:
        sys.exit(f'{example}: PCM16 sample {index} differs by more than one step ({left} vs {right})')
print(f'{example}: all {len(expected) // 2} PCM16 samples within one step of Xiph')
PY
done
"$bin/chaining_example" < /work/native-test/chain.ogg
"$bin/encoder_example" < /work/inputs/input.wav > /work/native-test/example.ogg
(cd /work/native-test && /work/fixture example && test "$(wc -c < example.f32)" -eq 65544)
bash Tests/Reference/consumers.sh
echo "Packet parity, independent decoding, C ABI, examples and downstream clients passed."
