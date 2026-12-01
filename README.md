<p align="center">
  <img src="Resources/Assets.xcassets/AppIcon.appiconset/mac-128@1x.png" width="80" height="80" alt="">
</p>

<h1 align="center">Minote</h1>

<p align="center"><strong>A quiet Markdown editor for Mac, iPhone, and iPad.</strong></p>

<p align="center">
  An open-source writing app with live Markdown rendering, nested folders, and plain-text notes.
</p>

<p align="center">
  <a href="docs/install.md">Build for Mac</a> ·
  <a href="docs/guide.md">User guide</a> ·
  <a href="docs/README.md">Documentation</a> ·
  <a href="CONTRIBUTING.md">Contribute</a>
</p>

![Minote on macOS with a folder sidebar, open tabs, and a rendered Markdown note with a task list and table.](docs/assets/minote-macos.png)

## Write and organize

- **Live Markdown.** See headings, quotes, task lists, links, and tables as you write. Switch to visible Markdown syntax or read-only Preview when you need it.
- **Plain-text files.** Minote autosaves library notes as `.md`. On Mac, open a Markdown or text file from Finder and edit it where it lives.
- **A library you can navigate by keyboard.** Organize notes in nested folders. On Mac, use tabs and search across note titles, contents, folders, and commands.
- **A page for focused writing.** Adjust the typeface, size, and paper color. On Mac, use Focus and Typewriter modes or jump between headings in Preview.
- **Optional note locking.** Encrypt selected notes or the whole library. Unlock with a password or supported biometrics. Locked note titles stay visible in filenames.

## Install

Build the Mac app from source with a Swift 6.2 or later toolchain. Minote runs on macOS 15 or later.

```bash
git clone https://github.com/romaluev/minote.git
cd minote
scripts/build-app.sh
open build/Minote.app
```

The iPhone and iPad app targets iOS and iPadOS 18 or later and builds with Xcode. See the [installation guide](docs/install.md) for platform setup and the [privacy guide](docs/privacy.md) for storage, backups, and iCloud requirements.

## Project status

Minote is built with Swift, SwiftUI, AppKit, UIKit, and TextKit 2. The repository has no published binary release. See the [changelog](CHANGELOG.md) for what is in development.

## License

Minote is released under the [MIT License](LICENSE). The bundled [IBM Plex Mono fonts](Resources/Fonts/OFL.txt) are licensed under the SIL Open Font License 1.1.
