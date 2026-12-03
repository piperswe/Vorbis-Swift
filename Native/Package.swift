// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "VorbisNative",
    platforms: [.macOS(.v12), .iOS(.v15), .tvOS(.v15), .watchOS(.v8), .visionOS(.v1)],
    products: [.library(name: "VorbisC", type: .dynamic, targets: ["VorbisC", "Exports"])],
    dependencies: [
        .package(url: "https://github.com/piperswe/Ogg-Swift.git", exact: "0.1.0")
    ],
    targets: [
        .target(name: "VorbisC"),
        .target(name: "VorbisNativeDSP", dependencies: [
            .product(name: "Ogg", package: "Ogg-Swift", moduleAliases: ["Ogg": "VorbisNativeOgg"])
        ], resources: [.copy("Tables")]),
        .target(name: "Exports", dependencies: ["VorbisNativeDSP", "VorbisC"])
    ]
)
