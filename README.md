# Aimboard (macOS Widget)

<img src="aimboard/Assets.xcassets/AppIcon.appiconset/AppIcon256x256.png" alt="Aimboard Icon" width="96" height="96" />

Made for macOS 26. A light, no‑overhead aimboard to keep your goals in front of your eyes. No App Groups required — configure directly from the widget.

## Features
- 2×2 layout: Year · Month (top), Week · Today (bottom)
- Bulleted lists (split by newlines, commas, or semicolons)
- Headings show remaining days/hours (auto-refresh hourly)
- Liquid Glass aesthetic with adaptive text colors

## Install (local)
1) Build Release:
```bash
xcodebuild -project aimboard.xcodeproj -scheme aimboard -configuration Release build
```
2) Open the build folder and move the app to Applications:
```bash
open ~/Library/Developer/Xcode/DerivedData/aimboard-*/Build/Products/Release
```
3) Drag `aimboard.app` to `/Applications`.

## Use the Widget
- Right‑click desktop → Edit Widgets → search “Aimboard” → add (Medium/Large).
- Right‑click the widget → Edit → set Year/Month/Week/Today.
- Use commas, semicolons, or new lines for bullets.
- Adjust visible item counts in the widget settings.

## Notes
- Widgets may briefly “wake up” when switching Spaces; we optimize to minimize pop‑in.
- For personal use, local signing is fine. Distribution/notarization requires Apple Developer Program.

## Development
- Xcode 16+/macOS 15+ SDKs recommended.
- App target contains a minimal instructions view; the Widget target holds the UI logic.
