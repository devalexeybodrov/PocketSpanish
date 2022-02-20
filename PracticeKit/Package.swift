// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "PracticeKit",
    platforms: [.iOS(.v15), .macOS(.v10_15)],
    products: [.library(name: "PracticeKit", targets: ["PracticeKit"])],
    targets: [
        .target(name: "PracticeKit"),
        .testTarget(name: "PracticeKitTests", dependencies: ["PracticeKit"])
    ]
)
