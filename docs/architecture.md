# Architecture

Minote uses SwiftUI for the app interface and TextKit 2 for editing and layout. Both apps share the note library, Markdown engine, and rendering code through the root Swift package. `Package.swift` lists the products and dependencies, and `project.yml` defines the Xcode app targets.

| Directory | Responsibility |
| --- | --- |
| [`Sources/MinoteKit`](../Sources/MinoteKit) | Library state, disk I/O, folders, search, Markdown parsing and editing, and the note vault. |
| [`Sources/MinoteEditor`](../Sources/MinoteEditor) | Shared TextKit 2 engine, formatting, typography, rendering, and outline geometry. |
| [`Sources/Minote`](../Sources/Minote) | macOS app, windows and tabs, sidebar, AppKit editor, search palette, and settings. |
| [`Apps/iOS`](../Apps/iOS) | iPhone and iPad app, library and editor screens, and locking controls. |
| [`Support`](../Support) | App metadata, deployment targets, version, entitlements, and privacy manifest. |
| [`Tests`](../Tests) | Shared unit tests and iOS simulator UI tests. |

Start with `Library` for note lifecycle and autosave, `NoteFileStore` for disk operations, and `EditorTextEngine` for editing and rendering. The [engineering reference](../CLAUDE.md) records constraints around per-note writes, tab placement, file moves, and platform-specific layout.
