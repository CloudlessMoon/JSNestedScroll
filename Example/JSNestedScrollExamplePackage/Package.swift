// swift-tools-version:6.4
import PackageDescription

// 示例工程的壳包：把 Example 直接 import 的依赖收拢成一个静态产品，target 只链接它。
let package = Package(
    name: "JSNestedScrollExamplePackage",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(name: "JSNestedScrollExampleDeps", type: .static, targets: ["Default", "Debug"])
    ],
    dependencies: [
        .package(path: "../.."),
        .package(url: "https://github.com/CoderMJLee/MJRefresh", .upToNextMinor(from: "3.7.9")),
        .package(url: "https://github.com/SnapKit/SnapKit", .upToNextMinor(from: "5.7.1")),
        .package(url: "https://github.com/devxoul/Then", .upToNextMinor(from: "3.0.0")),
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", .upToNextMinor(from: "0.65.1")),
        .package(url: "https://github.com/LookInsideApp/LookInside-Release.git", .upToNextMinor(from: "1.2.0"))
    ],
    targets: [
        .target(
            name: "Default",
            dependencies: [
                .product(name: "JSNestedScroll", package: "JSNestedScroll"),
                .product(name: "MJRefresh", package: "MJRefresh"),
                .product(name: "SnapKit", package: "SnapKit"),
                .product(name: "Then", package: "Then")
            ]
        ),
        .target(
            name: "Debug",
            dependencies: [
                .product(name: "LookInsideServer", package: "LookInside-Release")
            ],
            plugins: [
                .plugin(name: "SwiftLintBuildToolPlugin", package: "SwiftLintPlugins")
            ]
        )
    ],
    swiftLanguageModes: [.v5]
)
