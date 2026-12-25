// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "chart",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Chart", targets: ["Chart"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/svg", branch: "main"),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Number"]),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "Chart",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "SVG", package: "svg"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "Chart Tests",
            dependencies: [
                .target(name: "Chart")
            ],
            path: "Tests/Chart Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
