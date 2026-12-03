#!/usr/bin/env bash
# Generate into a temporary package and compare it with the checked-in Swift.
# Pass --write to update the generated files deliberately.
set -euo pipefail
cd "$(dirname "$0")/../.."
root=$PWD
write=false
if [[ ${1:-} == --write ]]; then write=true; shift; fi
if [[ $# != 2 ]]; then echo "usage: $0 [--write] libogg-1.3.6.tar.gz libvorbis-1.3.7.tar.gz" >&2; exit 2; fi
printf '%s  %s\n' 83e6704730683d004d20e21b8f7f55dcb3383cdf84c0daedf30bde175f774638 "$1" \
    0e982409a9c3fc82ee06e08205b1355e5c6aa4c36bca58146ef399621b0ce5ab "$2" | shasum -a 256 -c -
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
tar xf "$1" -C "$work"
tar xf "$2" -C "$work"
ogg="$work/libogg-1.3.6/include"
src="$work/libvorbis-1.3.7"
cp Native/Sources/VorbisC/include/ogg/config_types.h "$ogg/ogg/"
mkdir -p "$work"/{wide,watch,out,Native/Sources/Exports}
cp -R Native/Sources/VorbisC "$work/Native/Sources/"
image=swift@sha256:e38e277944fab5b019177455679ffc4fdb2b19dd7eecf37698e5b6c5e58a1710
docker run --rm --platform linux/amd64 -v "$src:/src:ro" -v "$ogg:/ogg:ro" \
    -v "$root/Tools/Port:/tools:ro" -v "$work/wide:/ir" "$image" sh /tools/compile.sh
llvm=${LLVM_BIN:-$(brew --prefix llvm)/bin}
[[ $("$llvm/llvm-config" --version) == 23.1.5 ]]
sh Tools/Port/compile-watch.sh "$src" "$ogg" "$work/watch" "$llvm/clang"
"$llvm/clang++" $("$llvm/llvm-config" --cxxflags --ldflags --libs core irreader) \
    -std=c++17 -isysroot "$(xcrun --show-sdk-path)" Tools/Port/extract.cpp -o "$work/extract"
export LC_ALL=C
for layout in wide watch; do
    ir="$work/$layout"
    "$llvm/llvm-link" "$ir"/*.bc -o "$ir/all.link"
    "$llvm/opt" -passes='always-inline,function(sroa,mem2reg,simplifycfg),globaldce' "$ir/all.link" -o "$ir/codec.ir"
    "$work/extract" "$ir/codec.ir" "$ir/tables.bin" > "$ir/module.json"
    if [[ $layout == watch ]]; then
        python3 Tools/Port/units.py "$ir" "$llvm" darwin
        python3 Tools/Port/emit.py "$ir/module.json" "$ir/tables.bin" "$work/out" "$work/Native" "$work/wide/module.json" --watch32
    else
        python3 Tools/Port/units.py "$ir" "$llvm"
        python3 Tools/Port/emit.py "$ir/module.json" "$ir/tables.bin" "$work/out" "$work/Native"
    fi
done
for dir in Generated Tables Watch32; do
    if $write; then cp -R "$work/out/$dir/." "Sources/VorbisDSP/$dir/"; fi
    diff -qr "$work/out/$dir" "Sources/VorbisDSP/$dir"
done
for file in Exports.swift WatchExports.swift; do
    if $write; then cp "$work/Native/Sources/Exports/$file" "Native/Sources/Exports/$file"; fi
    cmp "$work/Native/Sources/Exports/$file" "Native/Sources/Exports/$file"
done
echo "Both Swift layouts, C exports and all tables match the verified archives."
