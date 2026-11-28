// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Notchify",
    platforms: [.macOS(.v13)],
    products: [.executable(name: "Notchify", targets: ["Notchify"])],
    targets: [
        .executableTarget(name: "Notchify"),
        .testTarget(name: "NotchifyTests", dependencies: ["Notchify"])
    ]
)
