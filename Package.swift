// swift-tools-version:5.9
// Floxis iOS SDK 0.3.4. Guide: https://maven.floxis.tech/docs/ios/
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
            url: "https://maven.floxis.tech/ios/0.3.4/FloxisSDKCore.xcframework.zip",
            checksum: "6e03ae4cfbb6afcf47f9879b49802089e85df11eb984d08c4f88a694a0ed015a"
        ),
        .binaryTarget(
            name: "FloxisSDKCommon",
            url: "https://maven.floxis.tech/ios/0.3.4/FloxisSDKCommon.xcframework.zip",
            checksum: "5d4eabacc8d5fba50c72937aacf7cc100864c67eafc105c76193cd65d8a9b1bd"
        ),
        .binaryTarget(
            name: "FloxisSDK",
            url: "https://maven.floxis.tech/ios/0.3.4/FloxisSDK.xcframework.zip",
            checksum: "ec17f6fb81852fc5ef092da7263655628dc07679c70b1d800e776a7ab332573d"
        ),
        .binaryTarget(
            name: "FloxisSDKMAX",
            url: "https://maven.floxis.tech/ios/0.3.4/FloxisSDKMAX.xcframework.zip",
            checksum: "2e756491863f90282809f1a9a9859b05fbc8d5410c3de7ad785059e80cf40044"
        ),
        .binaryTarget(
            name: "FloxisSDKLevelPlay",
            url: "https://maven.floxis.tech/ios/0.3.4/FloxisSDKLevelPlay.xcframework.zip",
            checksum: "73a6fcc59f3c73e04138411d0fc3243cbe345ac6976c11524e21aa87f90c8a9f"
        ),
    ]
)
