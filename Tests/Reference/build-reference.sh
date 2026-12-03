#!/bin/sh
set -eu
# /inputs contains both original release archives; /work caches the build.
cd /work
printf '%s  %s\n' 83e6704730683d004d20e21b8f7f55dcb3383cdf84c0daedf30bde175f774638 /inputs/ogg.tar.gz \
  0e982409a9c3fc82ee06e08205b1355e5c6aa4c36bca58146ef399621b0ce5ab /inputs/vorbis.tar.gz | sha256sum -c -
export CC=clang
export CFLAGS="-O2 -fno-fast-math -ffp-contract=off"
tar xf /inputs/ogg.tar.gz
tar xf /inputs/vorbis.tar.gz
mkdir -p prefix/include/ogg prefix/include/vorbis prefix/lib objects fixtures
cp libogg-1.3.6/include/ogg/ogg.h libogg-1.3.6/include/ogg/os_types.h prefix/include/ogg/
cp libvorbis-1.3.7/include/vorbis/*.h prefix/include/vorbis/
cat >prefix/include/ogg/config_types.h <<'TYPES'
#include <stdint.h>
typedef int16_t ogg_int16_t;
typedef uint16_t ogg_uint16_t;
typedef int32_t ogg_int32_t;
typedef uint32_t ogg_uint32_t;
typedef int64_t ogg_int64_t;
typedef uint64_t ogg_uint64_t;
TYPES
cd objects
for unit in bitwise framing; do
    clang $CFLAGS -I../prefix/include -c ../libogg-1.3.6/src/$unit.c
done
llvm-ar rcs ../prefix/lib/libogg.a bitwise.o framing.o
units="mdct smallft block envelope window lsp lpc analysis synthesis psy info floor1 floor0 res0 mapping0 registry codebook sharedbook lookup bitrate"
objects=""
for unit in $units vorbisenc vorbisfile; do
    clang $CFLAGS -DHAVE_ALLOCA_H -I../prefix/include -I../libvorbis-1.3.7/lib -c ../libvorbis-1.3.7/lib/$unit.c
done
for unit in $units; do objects="$objects $unit.o"; done
llvm-ar rcs ../prefix/lib/libvorbis.a $objects
llvm-ar rcs ../prefix/lib/libvorbisenc.a vorbisenc.o
llvm-ar rcs ../prefix/lib/libvorbisfile.a vorbisfile.o
clang $CFLAGS -DHAVE_ALLOCA_H -D_V_SELFTEST -I../prefix/include ../libvorbis-1.3.7/lib/sharedbook.c -lm -o sharedbook
./sharedbook
clang $CFLAGS -I../prefix/include ../libvorbis-1.3.7/test/*.c -L../prefix/lib -lvorbisenc -lvorbis -logg -lm -o upstream
./upstream
clang $CFLAGS -I/work/prefix/include /project/Tests/Reference/fixture.c -L/work/prefix/lib \
  -lvorbisenc -lvorbisfile -lvorbis -logg -lm -o /work/fixture
mkdir -p /work/fixtures
cd /work/fixtures
/work/fixture
