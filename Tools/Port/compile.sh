#!/bin/sh
# Run inside the pinned reference image with unpacked archives at /src and /ogg.
set -eu
cd /src/lib
for unit in mdct smallft block envelope window lsp lpc analysis synthesis psy info floor1 floor0 res0 mapping0 registry codebook sharedbook lookup bitrate vorbisfile vorbisenc; do
    clang -I. -I/src/include -I/ogg -DHAVE_ALLOCA_H -O0 -Xclang -disable-O0-optnone \
        -fno-discard-value-names -ffp-contract=off -emit-llvm -c "$unit.c" -o "/ir/$unit.bc"
done
