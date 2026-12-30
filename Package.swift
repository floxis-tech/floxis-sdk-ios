// swift-tools-version:5.9
// Floxis iOS SDK 0.7.1. Guide: https://maven.floxis.tech/docs/ios/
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
            url: "https://maven.floxis.tech/ios/0.7.1/FloxisSDKCore.xcframework.zip",
            checksum: "b045578156875db1c82933fd492f2e7ec48837e6ee8aff28d597e43a1a1ddb80"
        ),
        .binaryTarget(
            name: "FloxisSDKCommon",
            url: "https://maven.floxis.tech/ios/0.7.1/FloxisSDKCommon.xcframework.zip",
            checksum: "e31e5daaf45a69963fb7efa7144b685d86f9a9c8338b2cf2db2bfc85222b3767"
        ),
        .binaryTarget(
            name: "FloxisSDK",
            url: "https://maven.floxis.tech/ios/0.7.1/FloxisSDK.xcframework.zip",
            checksum: "feaf10f69d65ac402a601e9efafe2c78d2bbe0715be3dd6b2a0dd91ab20696c9"
        ),
        .binaryTarget(
            name: "FloxisSDKMAX",
            url: "https://maven.floxis.tech/ios/0.7.1/FloxisSDKMAX.xcframework.zip",
            checksum: "cafab7803928db634c7bff2f89cb874aed20d9c79071dc0d25cbfebf764523da"
        ),
        .binaryTarget(
            name: "FloxisSDKLevelPlay",
            url: "https://maven.floxis.tech/ios/0.7.1/FloxisSDKLevelPlay.xcframework.zip",
            checksum: "625eaedfeb0393206ac63d062ba042e1d54c1c6c585adf399496610cbd398dbd"
        ),
    ]
)
