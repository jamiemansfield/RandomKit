// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "RandomKit",
    products: [
        .library(
            name: "RandomKit",
            targets: ["RandomKit"]
        ),
        .library(
            name: "NoiseKit",
            targets: ["NoiseKit"]
        ),
        .library(
            name: "InterpolationKit",
            targets: ["InterpolationKit"]
        ),
    ],
    targets: [
        .target(
            name: "RandomKit",
        ),
        .testTarget(
            name: "RandomKitTests",
            dependencies: ["RandomKit"],
        ),

        .target(
            name: "NoiseKit",
        ),
        .testTarget(
            name: "NoiseKitTests",
            dependencies: ["NoiseKit"],
        ),

        .target(
            name: "InterpolationKit",
        ),
        .testTarget(
            name: "InterpolationKitTests",
            dependencies: ["InterpolationKit"],
        ),
    ],
    swiftLanguageModes: [.v6]
)
