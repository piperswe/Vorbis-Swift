#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
work=${VORBIS_SIMULATOR_BUILD:-$(mktemp -d)}
for platform in iOS tvOS watchOS visionOS; do
    options=(-quiet -configuration Release -destination "generic/platform=$platform Simulator" ARCHS=arm64)
    xcodebuild "${options[@]}" -scheme Vorbis -derivedDataPath "$work/Swift" build
    (cd Native && xcodebuild "${options[@]}" -scheme VorbisNative -derivedDataPath "$work/Native" build)
    echo "$platform simulator: built Vorbis and VorbisC"
done
