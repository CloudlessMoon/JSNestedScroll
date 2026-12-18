// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "JSNestedScroll",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17),
    ],
    products: [
        .library(
            name: "JSNestedScroll",
            targets: ["JSNestedScroll"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/JSCoreKit", .upToNextMinor(from: "2.2.1")),
    ],
    targets: [
        .target(
            name: "JSNestedScrollObjC",
            dependencies: [
                .product(name: "JSCoreKit", package: "JSCoreKit"),
            ],
            path: "Sources/Private"
        ),
        .target(
            name: "JSNestedScroll",
            dependencies: [
                .target(name: "JSNestedScrollObjC"),
                .product(name: "JSCoreKit", package: "JSCoreKit"),
            ],
            path: "Sources/Swift"
        ),
    ],
    swiftLanguageModes: [.v5]
)
