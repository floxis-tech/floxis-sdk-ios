# Floxis iOS SDK

Floxis demand for iOS apps that mediate with AdMob, Google Ad Manager, AppLovin MAX or Unity LevelPlay.

In Xcode, File > Add Package Dependencies, enter `https://github.com/floxis-tech/floxis-sdk-ios`, choose version `0.3.1` (Up to Next Major) and add the product for your mediation, and `FloxisSDKCore`, to your app target:

| Your mediation | Product | Your app also links |
| --- | --- | --- |
| AdMob or Google Ad Manager | `FloxisSDK` | Google Mobile Ads 13.8.0 or later |
| AppLovin MAX | `FloxisSDKMAX` | AppLovin SDK 13.1.0 or later |
| Unity LevelPlay | `FloxisSDKLevelPlay` | Unity LevelPlay 9.6.1 or later |

Setup, consent and the mediation entries: https://maven.floxis.tech/docs/ios/. Release notes: https://maven.floxis.tech/docs/release-notes/.

This repository holds only the package manifest; the SDK ships as XCFrameworks under the Floxis iOS SDK Licence (`LICENSE`). Third-party notices: `NOTICE`.
