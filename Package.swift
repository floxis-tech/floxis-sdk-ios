// swift-tools-version:5.9
// Floxis iOS SDK 0.5.0. Guide: https://maven.floxis.tech/docs/ios/
import PackageDescription

let package = Package(
    name: "FloxisSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "FloxisSDK", targets: ["FloxisSDKGMALink"]),
        .library(name: "FloxisSDKMAX", targets: ["FloxisSDKMAXLink"]),
        .library(name: "FloxisSDKLevelPlay", targets: ["FloxisSDKLevelPlayLink"]),
        .library(name: "FloxisSDKCore", targets: ["FloxisSDKCoreLink"]),
    ],
    dependencies: [
        .package(url: "https://github.com/prebid/prebid-mobile-ios.git", exact: "3.4.0"),
    ],
    targets: [
        .target(
            name: "FloxisSDKGMALink",
            dependencies: ["FloxisSDK", "FloxisSDKCommon", "FloxisSDKCore", .product(name: "PrebidMobile", package: "prebid-mobile-ios")],
            path: "Sources/FloxisSDKGMALink"
        ),
        .target(
            name: "FloxisSDKMAXLink",
            dependencies: ["FloxisSDKMAX", "FloxisSDKCommon", "FloxisSDKCore", .product(name: "PrebidMobile", package: "prebid-mobile-ios")],
            path: "Sources/FloxisSDKMAXLink"
        ),
        .target(
            name: "FloxisSDKLevelPlayLink",
            dependencies: ["FloxisSDKLevelPlay", "FloxisSDKCommon", "FloxisSDKCore", .product(name: "PrebidMobile", package: "prebid-mobile-ios")],
            path: "Sources/FloxisSDKLevelPlayLink"
        ),
        .target(
            name: "FloxisSDKCoreLink",
            dependencies: ["FloxisSDKCore", .product(name: "PrebidMobile", package: "prebid-mobile-ios")],
            path: "Sources/FloxisSDKCoreLink"
        ),
        .binaryTarget(
            name: "FloxisSDKCore",
            url: "https://maven.floxis.tech/ios/0.5.0/FloxisSDKCore.xcframework.zip",
            checksum: "7b6a185a3e770e9614dc20439aef92bf02b0fda2fe14a990f4184072285292cb"
        ),
        .binaryTarget(
            name: "FloxisSDKCommon",
            url: "https://maven.floxis.tech/ios/0.5.0/FloxisSDKCommon.xcframework.zip",
            checksum: "fb5ea0e498907de2fa42922f44950cdf4222db0ac8e7fed982beda86e409a8dd"
        ),
        .binaryTarget(
            name: "FloxisSDK",
            url: "https://maven.floxis.tech/ios/0.5.0/FloxisSDK.xcframework.zip",
            checksum: "4b598cea190a29fd31a9f7bdf930c72b00b7256f3bae492d7d2599a117b96f3f"
        ),
        .binaryTarget(
            name: "FloxisSDKMAX",
            url: "https://maven.floxis.tech/ios/0.5.0/FloxisSDKMAX.xcframework.zip",
            checksum: "5ba4d8eacf9f13beaf77d904978a204d0a42a2365204bf9bf967538a97ff6c9d"
        ),
        .binaryTarget(
            name: "FloxisSDKLevelPlay",
            url: "https://maven.floxis.tech/ios/0.5.0/FloxisSDKLevelPlay.xcframework.zip",
            checksum: "f5fbaf88109313408b4e8cbe3359a068ac8757532783ac07991e16a48826ad6f"
        ),
    ]
)
