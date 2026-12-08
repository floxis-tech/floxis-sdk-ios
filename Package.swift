// swift-tools-version:5.9
// Floxis iOS SDK 0.4.0. Guide: https://maven.floxis.tech/docs/ios/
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
            url: "https://maven.floxis.tech/ios/0.4.0/FloxisSDKCore.xcframework.zip",
            checksum: "ab5673e7e884b03cd7c58677da146636e5e03a8a1ed5725571586e59fe9afcbf"
        ),
        .binaryTarget(
            name: "FloxisSDKCommon",
            url: "https://maven.floxis.tech/ios/0.4.0/FloxisSDKCommon.xcframework.zip",
            checksum: "f7fed99370a8446c57c81cd2f773fa93807bf7a0ba04d3bd84dd48bb8b711b51"
        ),
        .binaryTarget(
            name: "FloxisSDK",
            url: "https://maven.floxis.tech/ios/0.4.0/FloxisSDK.xcframework.zip",
            checksum: "5495005fa8efa8c2858fd104ad731d2a3d456063a0e61c03438b8ccf9f692b31"
        ),
        .binaryTarget(
            name: "FloxisSDKMAX",
            url: "https://maven.floxis.tech/ios/0.4.0/FloxisSDKMAX.xcframework.zip",
            checksum: "0776a4a9e94136624f4a705ed757721e34afff41d2dbb24ef7624550dc46d233"
        ),
        .binaryTarget(
            name: "FloxisSDKLevelPlay",
            url: "https://maven.floxis.tech/ios/0.4.0/FloxisSDKLevelPlay.xcframework.zip",
            checksum: "99e792a4a33120896b79ea764e4a23d9531b4a39427f14dd6bbbd0f2ae79fc4c"
        ),
    ]
)
