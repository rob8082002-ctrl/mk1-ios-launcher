# v0.1.0 source preview · draft

- Adds the opt-in MK1 title, game version and port build display to the pinned nxnative launcher.
- Shows whether the app can read its local `Documents/romfs.img` and checks again before Play. Existing startup settings and save handling remain upstream-owned.
- The patch applied to clean pinned source. Synthetic checks passed for missing, empty and readable files, directories, symlinks, bundle metadata and save preservation. The patched SwiftUI integration compiled and linked for iOS arm64 with cloud-save bridge stubs.
- Full game-host packaging, Duo launch and gameplay of this new integration are unverified. The archive contains source, tests, documentation and the upstream MIT license.
