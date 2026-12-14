// swift-tools-version: 6.3
import PackageDescription

// Standalone package for the TripoSR MLX runtime.
// Product names match the TripoSR submodule manifest so a downstream
// package can keep depending on TripoSRRuntime and TripoSRCLI.
let package = Package(
    name: "TripoSR",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
        .visionOS(.v1),
    ],
    products: [
        .library(
            name: "TripoSRRuntime",
            targets: ["TripoSRRuntime"]
        ),
        .executable(
            name: "TripoSRCLI",
            targets: ["TripoSRCLI"]
        ),
    ],
    dependencies: [
        // Accept patch updates in the MLX Swift 0.33 series.
        // 0.33.1 is the minimum supported release.
        .package(url: "https://github.com/ml-explore/mlx-swift", "0.33.1"..<"0.34.0"),
    ],
    targets: [
        .target(
            name: "TripoSRRuntime",
            dependencies: [
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
            ]
        ),
        .executableTarget(
            name: "TripoSRCLI",
            dependencies: ["TripoSRRuntime"]
        ),
        .testTarget(
            name: "TripoSRRuntimeTests",
            dependencies: ["TripoSRRuntime", "TripoSRCLI"]
        ),
    ]
)
