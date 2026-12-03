// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "VorbisNative",
    platforms: [.macOS(.v12), .iOS(.v15), .tvOS(.v15), .watchOS(.v8), .visionOS(.v1)],
    products: [.library(name: "VorbisC", type: .dynamic, targets: ["VorbisC", "Exports"])],
    dependencies: [
        .package(url: "https://github.com/piperswe/Ogg-Swift.git",
                 revision: "7b93ec378653c008db1e2834ccac40e7b03327a9")
    ],
    targets: [
        .target(name: "VorbisC"),
        .target(name: "VorbisNativeDSP", dependencies: [
            .product(name: "Ogg", package: "Ogg-Swift", moduleAliases: ["Ogg": "VorbisNativeOgg"])
        ], resources: [.copy("Tables")]),
        .target(name: "Exports", dependencies: ["VorbisNativeDSP", "VorbisC"])
    ]
)
