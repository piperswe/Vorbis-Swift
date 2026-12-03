#!/bin/sh
set -eu
src=$1
ogg=$2
out=$3
clang=$4
sdk=$(xcrun --sdk watchos --show-sdk-path)
cd "$src/lib"
for unit in mdct smallft block envelope window lsp lpc analysis synthesis psy info floor1 floor0 res0 mapping0 registry codebook sharedbook lookup bitrate vorbisfile vorbisenc; do
    "$clang" -target arm64_32-apple-watchos8 -isysroot "$sdk" -I. -I"$src/include" -I"$ogg" -DHAVE_ALLOCA_H -D_FORTIFY_SOURCE=0 -O0 \
      -Xclang -disable-O0-optnone -fno-discard-value-names -ffp-contract=off -emit-llvm -c "$unit.c" -o "$out/$unit.bc"
done
