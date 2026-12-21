# MK1 iOS launcher integration

A source patch for the nxnative iOS launcher at revision [51904e7](https://github.com/dsi-hub/nxnative/commit/51904e70acb0e183d2dfab9e81400ea27cc17ab8). This is a new integration by OpenAI Codex. The historical 1.29.21 launcher source remains unverified.

## Apply and enable

From a clean checkout of the pinned revision, apply the patch:

```sh
git apply --check /path/to/0001-mk1-launcher-readiness.patch
git apply /path/to/0001-mk1-launcher-readiness.patch
```

Set `MK1ExternalRuntimeRequired` to Boolean `true` in the MK1 target's generated Info.plist before the app is built. Keep the normal upstream launcher configuration in place. The patch uses `CFBundleDisplayName`, `CFBundleShortVersionString` and `CFBundleVersion` for the displayed title, game version and port build.

With the flag enabled, Play requires a readable, nonempty regular file at `Documents/romfs.img` in the app's own container. After placing your existing runtime image there, use **Check again**. This checks the file's local availability. The game host remains responsible for validating and opening the image. The check does not import or rewrite files. Existing save and launcher settings remain under upstream ownership. Other titles keep the upstream launcher when the flag is absent.

## Verify with synthetic inputs

With Xcode installed, compile and run the Foundation checker from the patched checkout. Set `release` to the extracted source release directory and run from a writable test directory of your choosing.

```sh
swiftc dm/ios/Sources/MK1LauncherReadiness.swift \
  "$release/tests/ReadinessCheck.swift" -o /path/to/test-dir/readiness-check
/path/to/test-dir/readiness-check /path/to/test-dir
```

The SwiftUI integration can be compiled in isolation against the iPhoneOS SDK using the three upstream Launcher Swift files, the new helper, and `tests/HostBridgeStubs.swift`. The stubs stand in for the cloud-save bridge in this test only. Building a complete game-host app requires the target's existing generated host configuration and privately supplied game inputs.

Licensed under MIT with the upstream copyright and permission notice retained in [LICENSE](LICENSE).
