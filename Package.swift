// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorNativegeocoder",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorNativegeocoder",
            targets: ["NativeGeocoderPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "NativeGeocoderPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/NativeGeocoderPlugin"),
        .testTarget(
            name: "NativeGeocoderPluginTests",
            dependencies: ["NativeGeocoderPlugin"],
            path: "ios/Tests/NativeGeocoderPluginTests")
    ]
)
