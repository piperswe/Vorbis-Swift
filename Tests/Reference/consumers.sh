#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/../.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
ln -s "$root" "$work/Port"
mkdir -p "$work"/{SwiftClient,CClient}/Sources/Client
cat > "$work/SwiftClient/Package.swift" <<'SWIFT'
// swift-tools-version: 6.1
import PackageDescription
let package = Package(name: "SwiftClient", platforms: [.macOS(.v12)],
    dependencies: [.package(name: "Port", path: "../Port")],
    targets: [.executableTarget(name: "Client", dependencies: [.product(name: "Vorbis", package: "Port")])])
SWIFT
cat > "$work/SwiftClient/Sources/Client/main.swift" <<'SWIFT'
import Vorbis
let encoder = try VorbisEncoder(.init(sampleRate: 44100, channels: 1))
let decoder = try VorbisDecoder(headers: encoder.headers)
let packets = try encoder.encode([[Float](repeating: 0.2, count: 1024)]) + encoder.finish()
var frames = 0
for packet in packets { frames += try decoder.decode(packet).frameCount }
precondition(frames == 1024)
print(VorbisVersion.string)
SWIFT
cat > "$work/CClient/Package.swift" <<'SWIFT'
// swift-tools-version: 6.1
import PackageDescription
let package = Package(name: "CClient", platforms: [.macOS(.v12)],
    dependencies: [.package(name: "Native", path: "../Port/Native")],
    targets: [.executableTarget(name: "Client", dependencies: [.product(name: "VorbisC", package: "Native")])])
SWIFT
cat > "$work/CClient/Sources/Client/main.c" <<'C'
#include <stdio.h>
#include <vorbis/codec.h>
#include <vorbis/vorbisenc.h>
#include <vorbis/vorbisfile.h>
int main(int argc, char **argv) {
    if (argc != 2) return 1;
    vorbis_info vi;
    vorbis_info_init(&vi);
    if (vorbis_encode_init_vbr(&vi, 2, 44100, .4f)) return 1;
    vorbis_info_clear(&vi);
    OggVorbis_File vf;
    if (ov_fopen(argv[1], &vf)) return 1;
    if (ov_pcm_total(&vf, -1) != 8193) return 1;
    if (ov_pcm_seek(&vf, 4097) || ov_pcm_tell(&vf) != 4097) return 1;
    float **pcm;
    if (ov_read_float(&vf, &pcm, 16, NULL) != 16) return 1;
    puts(vorbis_version_string());
    return ov_clear(&vf);
}
C
run_client() {
    local package_path=$1 bin
    shift
    local options=(--package-path "$package_path" -c release)
    swift build "${options[@]}" -j 6 --product Client
    bin=$(swift build "${options[@]}" --show-bin-path)
    if [[ $(uname -s) == Darwin ]]; then
        # Ad-hoc sign the downstream binaries before launching them on macOS.
        if [[ -f "$bin/libVorbisC.dylib" ]]; then
            codesign --force --sign - "$bin/libVorbisC.dylib"
        fi
        codesign --force --sign - "$bin/Client"
    fi
    "$bin/Client" "$@"
}

run_client "$work/SwiftClient"
run_client "$work/CClient" "$root/Tests/VorbisTests/Fixtures/stereo.ogg"
