// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "noma-macos-use",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "noma-macos-use", type: .dynamic, targets: ["noma_macos_use"])
    ],
    targets: [
        .target(
            name: "noma_macos_use",
            path: "Sources/noma_macos_use",
            linkerSettings: [
                .linkedFramework("ApplicationServices"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("AppKit")
            ]
        ),
        .testTarget(
            name: "noma_macos_use_tests",
            dependencies: ["noma_macos_use"],
            path: "Tests/noma_macos_use_tests"
        )
    ]
)
