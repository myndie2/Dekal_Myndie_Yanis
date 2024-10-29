// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "dekal",
    products: [
        .library(name: "dekalLib", targets: ["dekalLib"]),
        .executable(name: "dekal", targets: ["dekal"])
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(name: "dekalLib"),
        .executableTarget(
            name: "dekal",
            dependencies: [
                "dekalLib"
            ]
        ),
        .testTarget(
            name: "dekalTests",
            dependencies: [
                "dekalLib"
            ]
        )
    ]
)
