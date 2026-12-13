## 1.0.26 13-12-2026

* Requires Flutter 3.35.5 or later, with CocoaPods or Swift Package Manager. With Xcode 27, Flutter before 3.44 needs `ARCHS[sdk=iphonesimulator*] = arm64` in `ios/Flutter/Debug.xcconfig` and `Release.xcconfig` for simulator builds (a Flutter bug that also hits apps without plugins); see the README.
* Android: update Card-Android 1.0.18 → 1.0.20.
  * Card-Android 1.0.19 fixes Card-Android's findings from Tap's 2026 security review. A TLS
    certificate error on the card page or the 3DS page now always cancels the load and calls
    `onError`, with no "Continue" dialog; behind a proxy that intercepts TLS, the card form now
    fails instead of asking. Card prefill, the device IP and the 3DS return URL reach the card page
    as JSON values, not as script source. The CDN configuration can only point the card page at an
    https `tap.company` address, and the encryption keys always come from the SDK. Card data, the
    card configuration, request URLs and the card page's console messages are no longer written to
    logcat. Malformed 3DS data or a non-https 3DS address ends in `onError` instead of a crash. The
    card view stays on `tap.company` pages, and file and content access are off in its web views.
  * Card-Android 1.0.20 blocks copy and cut in the card fields itself, from the start of every
    page where the WebView supports it. The plugin passes `disableCopyAndCut` to it, so
    `disableCopyAndCut: false` still allows copying.
  * Card-Android 1.0.20 lists all its dependencies when it is published, so apps get Glide (used
    by the NFC view) and androidx.webkit. A release build with R8 no longer stops with
    "Missing class com.bumptech.glide.Glide".
* iOS: update Card-iOS 1.0.10 → 1.0.11.
  * Swift Package Manager takes Card-iOS 1.0.11. CocoaPods takes it when the app's `ios/Podfile`
    lists Tap's spec repo (https://github.com/Tap-Payments/PodSpecs); otherwise it stays on 1.0.10,
    the last version on CocoaPods trunk, which became read-only in December 2026.
  * Card-iOS 1.0.11 fixes Card-iOS's findings from Tap's 2026 security review: values reach the
    card page as JSON, never as script source; the CDN configuration can only point at an https
    `tap.company` address; the 3DS page loads only an https address; the card view stays on
    `tap.company` pages.
  * It requires TapFontKit-iOS 0.0.13, so the Lato and Tajawal licences (SIL OFL 1.1) ship in the
    app together with the fonts, and iOS 15 throughout, which fixes Xcode's "Target Integrity"
    error when archiving.
  * The payer can no longer copy or cut text out of the card fields; pasting still works. Like on
    Android, this is on by default: set `disableCopyAndCut: false` on `TapCardViewWidget`, and on
    `TapCardSDK.preload` if you preload, to allow it. With Card-iOS 1.0.10 from CocoaPods trunk,
    iOS ignores the setting.

## 1.0.25 13-12-2026

* Security (Android): the plugin no longer starts Firebase inside your app with a hard-coded Google
  API key, and drops the unused `firebase-core` and `firebase-common` dependencies (which used `+`
  versions). If your app uses Firebase, nothing changes for it: the plugin never needed Firebase.
* Security (Android): the plugin no longer writes the card configuration (customer name and
  contact, publishable key), method arguments or results to the device log.
* Security (Android): the plugin adds JitPack to your app for Tap's libraries
  (`com.github.Tap-Payments`) only, instead of for every library. If another library in your app
  comes from JitPack and your app relied on the plugin for that, add JitPack to your own
  `android/build.gradle`.
* Android: the payer can no longer copy or cut text out of the card fields (card number, expiry,
  CVV, card holder name); pasting still works. On by default: set `disableCopyAndCut: false` on
  `TapCardViewWidget`, and on `TapCardSDK.preload` if you preload, to allow it. iOS ignores the
  setting for now.
* Update Card-Android 1.0.17 → 1.0.18:
  * Android: the CVV field is no longer drawn squished once the card number and expiry are filled.
    The card form now uses hardware rendering.
  * Removes the Circe fonts, which no code used and which are under a commercial licence.
  * Ships the licences of the bundled Lato, Roboto and Tajawal fonts in the AAR, under
    `assets/fonts/licenses/`.
  * A missing font file no longer crashes the old NFC view: it falls back to the system font.
* iOS: no change, still Card-iOS 1.0.10. Card-iOS 1.0.11 comes in a later release, once it is
  published to Tap's spec repo.
* Add `THIRD_PARTY_NOTICES.md` with the licences of the fonts the native SDKs bundle, and a
  "Bundled fonts and licences" section in the README, including how to leave the fonts out on
  Android.

## 1.0.24 26-11-2026

* Add `TapCardSDK.preload` and `TapCardSDK.cancelPreload`: load the card form ahead of time, so
  `TapCardViewWidget` shows it ready as soon as it is built. See "Preload the card form" in the README.
* iOS: support Swift Package Manager. The plugin now ships `ios/card_flutter/Package.swift`, which
  pulls in Card-iOS as a Swift package; CocoaPods keeps working from the same sources. See
  "iOS: Swift Package Manager or CocoaPods" in the README.
* Add `example_spm`, an example app that uses Swift Package Manager. `example` now opts out of
  Swift Package Manager to show the CocoaPods setup.
* Update Card-iOS 1.0.8 → 1.0.10:
  * Removes a duplicate IP lookup made on every card load.
  * Sends the Card-iOS version to the server, instead of the app's version, when Card-iOS is
    linked statically (Swift Package Manager, or CocoaPods without `use_frameworks!`).
* Update Card-Android 1.0.13 → 1.0.17: the card form loads faster. The SDK no longer waits for its
  IP lookup before loading the page, reuses the config from the last launch, and no longer loads the
  page twice on the first launch after install.
* iOS: start the card SDK as soon as the card view is created, instead of 300 ms later.
* The card form now shows the `cardNumber` and `cardExpiry` passed to `TapCardViewWidget`. On
  Android they were set on a form that was never shown; on iOS they were never passed to Card-iOS.
* `TapCardViewWidget` stops listening to card events when it is disposed.

## 1.0.23 04-10-2026

* Update Card-iOS 1.0.6 → 1.0.8:
  * Drops the SwiftyRSA dependency, whose exported Objective-C class names could clash with
    classes in the host app. Header encryption now uses the Security framework.
  * Drops the SnapKit dependency.
  * Builds on Xcode 27, which only supports iOS 15+.
* **Breaking:** the minimum iOS version is now **15.0** (was 13.0). Apps must set
  `platform :ios, '15.0'` (or higher) in their `ios/Podfile`.

## 1.0.22 24-06-2026

* Fix Android build failure on AGP 9.x / Gradle 9.6+:
  * Remove unsupported `jcenter()` repositories (caused "Could not find method jcenter()").
  * Stop pinning the Android Gradle Plugin in the plugin's `buildscript`; AGP is now
    provided by the consuming app, so the plugin works with AGP 8.x and 9.x. The
    previously pinned AGP 8.13.2 is incompatible with Gradle 9.6+ and broke AGP 9 clients.
  * Use `compileSdk` / `minSdk` (the `*Version` forms are removed in AGP 9).
  * Set `namespace` unconditionally (required since AGP 8).
  * Verified against AGP 8.13.2/Gradle 8.14.3 and AGP 9.2.1/Gradle 9.6.1.

## 1.0.21 23-06-2026

* Security: upgrade outdated Android build components flagged by security review.
  * Android Gradle Plugin 7.3.0 → 8.13.2 (plugin) and example 8.7.0 → 8.13.2
  * Gradle wrapper 8.4/8.9 → 8.14.3
  * Bump plugin compileSdk 34 → 35
* Note: AGP 8.13.x requires Gradle 8.13+ and JDK 17+.

## 1.0.20 07-01-2026

* Added shimmer loading effect for improved UX during SDK initialization
* Update native dependence 
* Fix onValidInput callback

### How to Use showLoading

To enable the shimmer loading effect, pass the `showLoading` parameter to `TapCardViewWidget`:

```dart
TapCardViewWidget(
  generateToken: false,
  sdkConfiguration: yourConfig,
  showLoading: true, // Enable shimmer effect during SDK initialization
  onReady: () {
    // SDK is ready
  },
  // ... other callbacks
)
```

**Features:**
- Set to `false` (default) to disable the loading effect

## 1.0.19 24-09-2025

* Support android 15

## ProGuard Rules

If you're using ProGuard in your Android project, add the following rules to your ProGuard configuration file:

```proguard
# Card Flutter ProGuard Rules
# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

-dontwarn com.bumptech.glide.Glide
-dontwarn com.bumptech.glide.RequestBuilder
-dontwarn com.bumptech.glide.RequestManager
-dontwarn com.bumptech.glide.request.target.ViewTarget

-keep class company.tap.tapnetworkkit.** { *; }
-keep class com.tap.** { *; }
-keep class com.tap.commondatamodels.** { *; }
```

## 1.0.18 24-09-2025
* Support android 15

## 1.0.17 24-09-2025

* Support android 15

## 1.0.16 06-08-2025

* Fix android firebase dependency

## 1.0.15 02-06-2025

* Fix android NFC 

## 1.0.14 05-05-2025

* Fix android crash issue when user move from portrait to landscape mode

## 1.0.13 21-APR-2025

* Fix android crash issue when using scanner with card reader

## 1.0.12 21-APR-2025

* Fix android Scanner Crash issue

## 1.0.11 1-MAR-2025

* Fix eventSink payload in onChangeSaveCard method to reflect correct enabled state

## 1.0.10 27-FEB-2025

* Enhance example app
* Android SDK updated
* iOS SDK updated
* Add save card option callback

## 1.0.9 20-FEB-2025

* Android SDK updated
* iOS SDK updated
* Add save card option callback

## 1.0.8 07-Aug-2024

* Android SDK updated
* Duplicated class/variables names issue fixed

## 1.0.7 13-June-2024

* Android SDK updated
* iOS SDK updated
* Merchant Id is required now

## 1.0.6 06-June-2024

* Configuration updated, enhancements done

## 1.0.5 25-Jan-2024

* Android SDK updated.
* Update to latest android card sdk version with handling of ssl
* Bug fixes

## 1.0.4 24-Jan-2024

* Android SDK updated.
* iOS SDK updated

## 1.0.3

* Android SDK updated.

## 1.0.2

* Bug fixes for Android SDK.

## 1.0.1

* iOS SDK updated.

## 1.0.0

* Initial release of card_flutter.