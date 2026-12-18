// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "swift-forms-ui",
    platforms: [.macOS(.v15), .iOS(.v18)],
    products: [.library(name: "FormsUI", targets: ["FormsUI"])],
    targets: [
        .target(name: "FormsUI"),
        .testTarget(name: "FormsUITests", dependencies: ["FormsUI"])
    ]
)
