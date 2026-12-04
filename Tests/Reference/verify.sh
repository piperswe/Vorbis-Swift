#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/../.." && pwd)
work=${VORBIS_REFERENCE_WORK:-$(mktemp -d)}
if [[ -z ${VORBIS_REFERENCE_WORK:-} ]]; then trap 'rm -rf "$work"' EXIT; fi
mkdir -p "$work/inputs"
if [[ $# == 2 ]]; then
    cp "$1" "$work/inputs/ogg.tar.gz"
    cp "$2" "$work/inputs/vorbis.tar.gz"
elif [[ $# == 0 ]]; then
    curl -fsSL https://github.com/xiph/ogg/releases/download/v1.3.6/libogg-1.3.6.tar.gz -o "$work/inputs/ogg.tar.gz"
    curl -fsSL https://github.com/xiph/vorbis/releases/download/v1.3.7/libvorbis-1.3.7.tar.gz -o "$work/inputs/vorbis.tar.gz"
else
    echo "usage: $0 [libogg-1.3.6.tar.gz libvorbis-1.3.7.tar.gz]" >&2
    exit 2
fi
python3 "$root/Tests/Reference/floor0.py" "$work/inputs"
python3 - "$work/inputs/input.wav" <<'PY'
import struct, sys, wave
with wave.open(sys.argv[1],'wb') as out:
    out.setparams((2,2,44100,0,'NONE','not compressed'))
    out.writeframes(b''.join(struct.pack('<hh',i,-i) for i in range(8193)))
PY
# Match the host user so it can remove or reuse the generated files.
options=(--rm --platform linux/amd64 --user "$(id -u):$(id -g)" -e HOME=/work
    -v "$root:/project:ro" -v "$work:/work" -v "$work/inputs:/inputs:ro")
if [[ -n ${OGG_SWIFT_CHECKOUT:-} ]]; then options+=(-v "$OGG_SWIFT_CHECKOUT:/ogg-swift:ro"); fi
docker run "${options[@]}" swift@sha256:e38e277944fab5b019177455679ffc4fdb2b19dd7eecf37698e5b6c5e58a1710 \
    bash /project/Tests/Reference/verify-linux.sh
# A small Float32 difference can cross a PCM16 rounding boundary.
python3 - "$work/native-test" <<'PY'
from pathlib import Path
from struct import iter_unpack
import sys

root = Path(sys.argv[1])
for example in ('decoder_example', 'vorbisfile_example'):
    expected = (root / f'{example}-reference.pcm').read_bytes()
    actual = (root / f'{example}-swift.pcm').read_bytes()
    if not expected or len(actual) != len(expected) or len(expected) % 2:
        sys.exit(f'{example}: invalid PCM16 lengths ({len(expected)} reference, {len(actual)} Swift bytes)')

    for index, ((left,), (right,)) in enumerate(zip(iter_unpack('<h', expected), iter_unpack('<h', actual))):
        if abs(left - right) > 1:
            sys.exit(f'{example}: PCM16 sample {index} differs by more than one step ({left} vs {right})')
    print(f'{example}: all {len(expected) // 2} PCM16 samples within one step of Xiph')
PY
python3 "$root/Tests/Reference/symbols.py" "$work/libvorbis-1.3.7/include/vorbis" --dump "$work/native-test/exports.txt"
echo "Packet parity, independent decoding, C ABI, examples and downstream clients passed."
