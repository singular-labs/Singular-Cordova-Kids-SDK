# Changelog

## 1.10.0

- Updates underlying native iOS SDK to 12.17.0 and Android to 12.18.0
- Added support for Swift package manager
- Added support for URL scheme deep links
- Added `withLimitDataSharing` to `SingularAdData` and a new `sngAttrLimitDataSharing` attribute.
- iOS: deferred `startSessionWithUserActivity:` until SDK init completes, queuing the user activity if it arrives first.
- iOS: serialized SDK init and launch-options/user-activity handling onto a dedicated dispatch queue instead of `runInBackground:`.
- iOS: added log level mapping from the JS `withLogLevel()` API (Android-style levels) to native `SingularLogLevel`, wired through `enableLogging`/`logLevel` config.
- iOS: guarded `limitDataSharing` config handling against a missing (not just `NSNull`) value.
- iOS: marked `startSessionWithUserActivity:` with `NS_SWIFT_NAME` for Swift interop.
- Android: guarded `limitDataSharing` config handling against a missing (not just `JSONObject.NULL`) value.
- iOS now requires `cordova-ios` 8+ and iOS 15+ (Swift package manager only).
- **Breaking:** Removed `SingularConfig.withOAIDCollection()`. OAID collection was removed from the native Android Kids SDK.
