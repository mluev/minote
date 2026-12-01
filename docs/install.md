# Install Minote

## macOS

You need macOS 15 or later, a Swift 6.2 or later toolchain, and a compatible macOS SDK. The corresponding Apple Command Line Tools are sufficient for the Mac build. If you already have Xcode with a compatible toolchain, you can use that instead.

```bash
xcode-select --install
swift --version
```

Run `swift --version` after the installer finishes. Build the app from a checkout of the repository.

```bash
git clone https://github.com/romaluev/minote.git
cd minote
scripts/build-app.sh
open build/Minote.app
```

For a permanent installation, quit Minote and move `build/Minote.app` to Applications in Finder. The build uses the Mac's architecture by default. Pass `--universal` to build for both Apple silicon and Intel.

The script produces an ad-hoc signed, sandboxed app. The iCloud setting is unavailable in this build. A packaged download for general distribution requires Developer ID signing and Apple notarization. [Apple Developer documentation](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution)

## iPhone and iPad

The iOS app requires iOS or iPadOS 18 or later. To develop or try it, install Xcode with a Swift 6.2 or later toolchain, an iOS Simulator runtime, and XcodeGen.

```bash
brew install xcodegen
xcodegen generate
open Minote.xcodeproj
```

Select the `Minote-iOS` scheme, choose an iPhone or iPad simulator, and run the project. For device signing and iCloud entitlement setup, see the [release guide](releasing.md).

## Next steps

Read the [user guide](guide.md) to start writing or see [Storage and privacy](privacy.md) to find your files.
