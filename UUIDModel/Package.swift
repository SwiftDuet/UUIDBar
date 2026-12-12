// swift-tools-version: 6.4

import PackageDescription

// UUIDBar's model, in a package of its own with a dynamic library, so that UUIDBar links it as one and sd-cli bundle
// puts it in the application bundle. Within one package, SwiftPM links a target statically even when a dynamic
// library product holds it.
let package = Package(
    name: "UUIDModel",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "UUIDModel", type: .dynamic, targets: ["UUIDModel"]),
    ],
    targets: [
        .target(
            name: "UUIDModel",
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ]
        ),
    ]
)
