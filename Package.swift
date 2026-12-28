// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "UUIDBar",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(url: "https://github.com/SwiftDuet/SwiftDuet.git", from: "1.7.0"),
        // The model, a dynamic library.
        .package(path: "UUIDModel"),
    ],
    targets: [
        // The application's identity, which sd-cli bundle writes into AppIdentity.swift as Distribute.yaml's profile
        // says.
        .target(name: "SDBundlerMailbox"),
        .executableTarget(
            name: "UUIDBar",
            dependencies: [
                "SDBundlerMailbox",
                .product(name: "UUIDModel", package: "UUIDModel"),
                .product(name: "SwiftDuet", package: "SwiftDuet"),
            ],
            // The page of the popover, and its module, which `sd-cli generate` generates; and the icon in Windows's
            // notification area.
            resources: [.copy("Frontend"), .copy("Icons")],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ]
        ),
        .testTarget(
            name: "UUIDBarTests",
            dependencies: [
                "UUIDBar",
                .product(name: "SwiftDuetTesting", package: "SwiftDuet"),
                .product(name: "UUIDModel", package: "UUIDModel"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
            // Generates the members of TestPage for the application's window.
            plugins: [.plugin(name: "SwiftDuetTestPagePlugin", package: "SwiftDuet")]
        ),
    ]
)
