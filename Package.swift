// swift-tools-version: 6.1
import PackageDescription

let examples = ["encoder_example", "decoder_example", "chaining_example", "vorbisfile_example", "seeking_example"]

let package = Package(
    name: "Vorbis",
    platforms: [.macOS(.v12), .iOS(.v15), .tvOS(.v15), .watchOS(.v8), .visionOS(.v1)],
    products: [.library(name: "Vorbis", targets: ["Vorbis"])] + examples.map { .executable(name: $0, targets: [$0]) },
    dependencies: [
        .package(url: "https://github.com/piperswe/Ogg-Swift.git",
                 revision: "7b93ec378653c008db1e2834ccac40e7b03327a9")
    ],
    targets: [
        .target(name: "VorbisDSP", dependencies: [.product(name: "Ogg", package: "Ogg-Swift")],
                resources: [.copy("Tables")]),
        .target(name: "Vorbis", dependencies: ["VorbisDSP", .product(name: "Ogg", package: "Ogg-Swift")]),
        .target(name: "ExampleSupport", dependencies: ["Vorbis", .product(name: "Ogg", package: "Ogg-Swift")]),
        .testTarget(name: "VorbisTests", dependencies: ["Vorbis", "VorbisDSP"],
                    resources: [.copy("Fixtures")])
    ] + examples.map { .executableTarget(name: $0, dependencies: ["ExampleSupport"]) }
)
