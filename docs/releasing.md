# Releasing Minote

## Before creating a release

1. Confirm that the project license and any third-party notices cover what the release distributes. IBM Plex Mono carries its [own license](../Resources/Fonts/OFL.txt).
2. Set the version and build number in [`Support/Minote.xcconfig`](../Support/Minote.xcconfig). Update the [changelog](../CHANGELOG.md) and keep an `Unreleased` heading for subsequent work.
3. Run `scripts/test.sh --no-parallel`, run the iOS tests in Xcode, and smoke-test writing, reopening, and locking a sample library.

## GitHub Releases for macOS

Build both architectures and check the resulting executable.

```bash
scripts/build-app.sh --universal
lipo -archs build/Minote.app/Contents/MacOS/Minote
```

Sign the bundle with the project's Developer ID Application identity and the intended distribution entitlements. The local build script uses `Support/Minote.entitlements` for sandboxing, printing, and user-selected file access. Submit the signed app to Apple's notary service, staple the ticket, and verify the app before making the final ZIP. [Apple notarization guide](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution)

```bash
codesign --verify --strict build/Minote.app
xcrun stapler validate build/Minote.app
syspolicy_check distribution build/Minote.app
ditto -c -k --sequesterRsrc --keepParent build/Minote.app build/Minote-macOS-universal.zip
shasum -a 256 build/Minote-macOS-universal.zip > build/Minote-macOS-universal.zip.sha256
```

Test the unpacked ZIP. Create a draft release against the tested commit and attach the ZIP and checksum. Include the minimum macOS version, build type, and iCloud availability in the release notes.

## App Store builds

Generate the project with `xcodegen generate`. In Xcode, select the Apple Developer team and configure the iCloud container before archiving `Minote-macOS` and `Minote-iOS`. With builds signed for that container, test iCloud on two devices. Include nested folders, files waiting to download, conflicting edits, and the vault and folder metadata files. Confirm App Store Connect's privacy and encryption declarations before submitting.
