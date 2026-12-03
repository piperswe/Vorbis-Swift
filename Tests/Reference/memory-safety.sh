#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
if rg --no-ignore -n --glob '*.swift' \
    '\b(Unsafe[A-Za-z0-9_]*|[A-Za-z0-9_]*Unsafe[A-Za-z0-9_]*|Unmanaged|unsafe|unsafeBitCast|unsafeDowncast|malloc|calloc|realloc|free|memcpy|memmove|memset)\b|@(safe|_silgen_name|_cdecl|unchecked)\b|@convention\(c\)' \
    Sources/Vorbis Sources/VorbisDSP; then
    exit 1
fi
if rg -n -- 'unsafeFlags|-Ounchecked|-disable-safety-checks|-enforce-exclusivity=unchecked' Package.swift .github/workflows; then
    exit 1
fi
# Build dependencies with their own settings. Diagnose the two Vorbis modules separately.
swift build "$@" --build-system native --target Vorbis
bin=$(swift build "$@" --build-system native --show-bin-path)
flags=(-module-cache-path "$bin/ModuleCache" -typecheck -swift-version 6 -strict-memory-safety -warnings-as-errors -I "$bin/Modules")
swiftc "${flags[@]}" -module-name VorbisDSP Sources/VorbisDSP/*.swift Sources/VorbisDSP/Generated/*.swift \
    "$bin/VorbisDSP.build/DerivedSources/resource_bundle_accessor.swift"
swiftc "${flags[@]}" -module-name Vorbis Sources/Vorbis/*.swift
