// swift-tools-version: 6.4

import PackageDescription

let years = [2026, 2025, 2024]

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("InferIsolatedConformances"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .treatAllWarnings(as: .error),
]

func yearTargets(_ year: Int) -> [Target] {
    [
        .target(
            name: "AdventOfCode\(year)",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "Numerics", package: "swift-numerics"),
                .target(name: "AdventOfCodeKit"),
            ],
            resources: [
                .copy("Inputs")
            ],
            cSettings: [
                .define("ACCELERATE_NEW_LAPACK"),
                .define("ACCELERATE_LAPACK_ILP64"),
            ],
            swiftSettings: swiftSettings + [
                .unsafeFlags([
                    "-O",
                    "-cross-module-optimization",
                ])
            ]
        ),
        .testTarget(
            name: "AdventOfCode\(year)Tests",
            dependencies: [.target(name: "AdventOfCode\(year)")],
            swiftSettings: swiftSettings
        ),
    ]
}

var products: [Product] =
    years.map { .library(name: "AdventOfCode\($0)", targets: ["AdventOfCode\($0)"]) }
    + [.library(name: "AdventOfCodeKit", targets: ["AdventOfCodeKit"])]
var targets: [Target] =
    years.flatMap(yearTargets)
    + [
        .target(
            name: "AdventOfCodeKit",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "DequeModule", package: "swift-collections"),
            ],
            swiftSettings: swiftSettings + [
                .unsafeFlags([
                    "-O",
                    "-cross-module-optimization",
                ])
            ]
        ),
        .testTarget(
            name: "AdventOfCodeKitTests",
            dependencies: ["AdventOfCodeKit"],
            swiftSettings: swiftSettings
        ),
    ]
var dependencies: [Package.Dependency] = [
    .package(url: "https://github.com/apple/swift-algorithms", from: "1.2.1"),
    .package(url: "https://github.com/apple/swift-collections", from: "1.7.7"),
    .package(url: "https://github.com/apple/swift-numerics", from: "1.1.1"),
]
#if os(macOS) || os(Linux)
    products.append(.executable(name: "aoc-cli", targets: ["AdventOfCodeCLI"]))
    targets.append(
        .executableTarget(
            name: "AdventOfCodeCLI",
            dependencies: [
                .product(name: "ArgumentParser", package: "swift-argument-parser")
            ],
            swiftSettings: swiftSettings
        ))
    dependencies.append(
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.8.2"))
#endif

let package = Package(
    name: "AdventOfCode",
    platforms: [.macOS(.v26)],
    products: products,
    dependencies: dependencies,
    targets: targets
)
