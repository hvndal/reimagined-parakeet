// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Parakeet",
    platforms: [.iOS(.v16)],
    products: [
        .executable(name: "Parakeet", targets: ["Parakeet")]
    ],
    targets: [
        .target(name: "Parakeet", path: "Sources/Parakeet")
    ]
)
