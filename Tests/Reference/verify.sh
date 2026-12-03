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
python3 "$root/Tests/Reference/symbols.py" "$work/libvorbis-1.3.7/include/vorbis" --dump "$work/native-test/exports.txt"
