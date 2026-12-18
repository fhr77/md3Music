// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "kugou_server_ios",
    platforms: [.iOS("13.0")],
    products: [
        .library(name: "kugou-server-ios", targets: ["kugou_server_ios"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .binaryTarget(
            name: "KugouServerRust",
            path: "Frameworks/kugou_server.xcframework"
        ),
        .target(
            name: "kugou_server_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "KugouServerRust"
            ],
            path: "Sources/kugou_server_ios",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("CoreFoundation"),
                .linkedFramework("Security"),
                .linkedFramework("SystemConfiguration")
            ]
        )
    ]
)
