// swift-tools-version:5.9
// Floxis iOS SDK 0.3.1. Guide: https://maven.floxis.tech/docs/ios/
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
            url: "https://maven.floxis.tech/ios/0.3.1/FloxisSDKCore.xcframework.zip",
            checksum: "6b090f73955a9ec2abc300a73c48fc6935470618a6da445edb26c3e3c14d1f46"
        ),
        .binaryTarget(
            name: "FloxisSDKCommon",
            url: "https://maven.floxis.tech/ios/0.3.1/FloxisSDKCommon.xcframework.zip",
            checksum: "9f2f37560b1050cf8a455ae247195a53bfc6f2aaa8c172ce66da7abb23ef9685"
        ),
        .binaryTarget(
            name: "FloxisSDK",
            url: "https://maven.floxis.tech/ios/0.3.1/FloxisSDK.xcframework.zip",
            checksum: "b9f63686e82a90592e7648cbebd1daefe2e88b3717070f40b50229f10ce03ff9"
        ),
        .binaryTarget(
            name: "FloxisSDKMAX",
            url: "https://maven.floxis.tech/ios/0.3.1/FloxisSDKMAX.xcframework.zip",
            checksum: "1175600d66f2d72355dc516d24b4b414a8aa74d56ca666079f74a85e2d1bbf4f"
        ),
        .binaryTarget(
            name: "FloxisSDKLevelPlay",
            url: "https://maven.floxis.tech/ios/0.3.1/FloxisSDKLevelPlay.xcframework.zip",
            checksum: "d18f0dfadfdbec893a497ca9513e2d6b23b880e0841fd0e7fed7e24b232a2842"
        ),
    ]
)
