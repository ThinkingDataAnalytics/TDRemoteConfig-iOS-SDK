// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "TDRemoteConfig",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "TDRemoteConfig", targets: ["TDRemoteConfig", "TDRemoteConfigDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/ThinkingDataAnalytics/ios-sdk.git", exact: "3.6.3")
    ],
    targets: [
        .binaryTarget(
            name: "TDRemoteConfig",
            path: "TDRemoteConfig/Classes/TDRemoteConfig.xcframework"
        ),
        // 静态二进制目标无法直接声明依赖和资源，随产品一起交付。
        .target(
            name: "TDRemoteConfigDependencies",
            dependencies: [.product(name: "ThinkingSDK", package: "ios-sdk")],
            path: "TDRemoteConfig",
            exclude: ["Classes"],
            sources: ["SwiftPM"],
            resources: [.copy("Resources/PrivacyInfo.xcprivacy")]
        )
    ]
)
