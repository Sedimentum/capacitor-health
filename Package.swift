// swift-tools-version: 5.9
import PackageDescription

// Keep in sync with @capacitor/core in package.json
let capacitorVersion: Version = "8.0.0"

let package = Package(
    name: "CapacitorHealth",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "CapacitorHealth",
            targets: ["HealthPluginPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: capacitorVersion)
    ],
    targets: [
        .target(
            name: "HealthPluginPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm")
            ],
            path: "ios/Sources/HealthPluginPlugin")
    ]
)