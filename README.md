# Maaku

<p align="center">
  <img src="Maaku.svg" alt="Maaku Logo" width="128" height="128">
</p>

<p align="center">
  <strong>A simple, native bookmark manager for Apple platforms</strong>
</p>

<p align="center">
  <a href="#features">Features</a> •
  <a href="#screenshots">Screenshots</a> •
  <a href="#requirements">Requirements</a> •
  <a href="#installation">Installation</a> •
  <a href="#building">Building</a> •
  <a href="#architecture">Architecture</a> •
  <a href="#license">License</a>
</p>

---

## Features

- 📚 **Organize with Folders** — Create nested folder hierarchies to keep your bookmarks organized
- 🔗 **Rich Link Previews** — Automatically fetches metadata including titles, descriptions, icons, and images from URLs
- 📋 **Clipboard Integration** — Easily add bookmarks from your clipboard
- 🏷️ **Custom Notes** — Add personal notes to any bookmark
- 🗑️ **Soft Delete & Recovery** — Deleted bookmarks go to a "Recently Deleted" section for easy recovery
- 📱 **Cross-Platform** — Native support for iOS, iPadOS, and macOS
- 🎨 **Native UI** — Built entirely with SwiftUI for a seamless Apple experience
- 💾 **SwiftData Persistence** — Modern data persistence with SwiftData for reliable storage

## Screenshots

<p align="center">
  <img src="Screenshots/iOS-homepage.jpeg" alt="Homepage" width="250">
  &nbsp;&nbsp;
  <img src="Screenshots/iOS-folder.jpeg" alt="Folder" width="250">
  &nbsp;&nbsp;
  <img src="Screenshots/iOS-newbookmark.jpeg" alt="New Bookmark" width="250">
</p>

## Requirements

- iOS 26.0+ / macOS 26.0+
- Xcode 26.0+
- Swift 6.0+

## Installation

### From Source

1. Clone the repository:
   ```bash
   git clone https://github.com/sabercon/maaku.git
   cd Maaku
   ```

2. Open the project in Xcode:
   ```bash
   open Maaku.xcodeproj
   ```

3. Select your target device and run the project (⌘R)

## Building

### Debug Build

Open the project in Xcode and press ⌘R to build and run.

### Release Build

1. Select the target scheme in Xcode
2. Choose **Product → Archive**
3. Follow the distribution workflow

## Architecture

Maaku follows a clean, modular architecture built with modern Swift technologies:

```
Maaku/
├── MaakuApp.swift          # App entry point with SwiftData container
├── ContentView.swift       # Main navigation split view
├── Bookmark/               # Bookmark feature module
│   ├── Bookmark.swift      # SwiftData model
│   ├── Components/         # Reusable UI components
│   ├── Controls/           # Modal controls (Add, Edit, Delete, etc.)
│   └── Views/              # Full-screen views
├── Folder/                 # Folder feature module
│   ├── Folder.swift        # SwiftData model
│   ├── Components/         # Reusable UI components
│   ├── Controls/           # Modal controls (Add, Edit, Delete, etc.)
│   └── Views/              # Full-screen views
├── Page/                   # Main page views
│   ├── Components/         # Page-level components
│   └── Views/              # Full-screen views
├── Settings/               # Settings module
├── Common/                 # Shared utilities and extensions
│   ├── AppExtensions/
│   ├── FoundationExtensions/
│   ├── SwiftUIExtensions/
│   ├── Utils/
│   └── Views/
└── Shared/                 # Shared types and sample data
```

### Key Technologies

- **SwiftUI** — Declarative UI framework
- **SwiftData** — Modern persistence framework

## Development

### Code Style

This project uses `swift-format` for consistent code formatting.

To view the default configuration:

```bash
swift format dump-configuration
```

To lint all Swift files:

```bash
swift format lint . --recursive
```

To format all Swift files:

```bash
swift format . --recursive --in-place
```

### Running Tests

```bash
# Run unit tests
xcodebuild test -scheme Maaku -destination 'platform=iOS Simulator,name=iPhone 16'

# Run UI tests
xcodebuild test -scheme MaakuUITests -destination 'platform=iOS Simulator,name=iPhone 16'
```

## License

This project is open source. See the [LICENSE](LICENSE) file for details.
