# HondaDash

**Start local CarPlay on your iPhone and project it to a Honda motorcycle dashboard.**

HondaDash is a brand-new standalone iOS project for Wuyang-Honda, Sundiro Honda, and other Honda-family motorcycle dashboards using the PXC / EasyConn protocol. It shows and controls CarPlay navigation, music and touch input directly on the dashboard.

> Not an official Honda app. Honda is a trademark of Honda Motor Co., Ltd. This project is for personal device adaptation and learning only.

**English** · [简体中文](README.md)

[Website hondadash.us](https://hondadash.us) · [Download page](https://hondadash.us/download/) · [GitHub Releases](https://github.com/gcjer/HondaDash-iOS/releases) · [Issues](https://github.com/gcjer/HondaDash-iOS/issues)

<p align="center"><a href="https://hondadash.us"><img src="docs/screenshots/app-home.jpg" alt="HondaDash iOS home screen" width="360"></a></p>


[![Platform: iOS 16–18](https://img.shields.io/badge/iOS-16.0--18.x-blue)](#download--install)
[![Version](https://img.shields.io/badge/version-0.1.9-brightgreen)](https://github.com/gcjer/HondaDash-iOS/releases/latest)
[![License: AGPL-3.0](https://img.shields.io/badge/license-AGPL--3.0-orange)](LICENSE)

---

## Features

### Honda dashboard CarPlay projection

- Supports Wuyang-Honda, Sundiro Honda and other PXC / EasyConn dashboards
- Touch-enabled dashboards (e.g. NWZ150) can control CarPlay directly on the dashboard
- Learns the dashboard-reported resolution and adapts automatically
- Custom dashboard size, vertical image placement (top / center / bottom), icon size
- Night-mode switching when the dashboard reports night state
- Network adaptation: infers the dashboard gateway from the local Wi-Fi subnet when IP is blank
- Browser mode is retained for local validation and LAN viewing

### New dashboard UI

- Three tabs: **Display Settings / WiFi Settings / Settings**
- Dark glass style with light-mode support
- Home vehicle card:
  - Current model, color, year, FPS
  - Fixed vehicle image and status areas; no overlap or squeezing
  - Left-side status rows: `Wi-Fi / Instrument / Projection`
  - Instrument status probes real dashboard connectivity every 5 seconds
  - Projection status only reflects real dashboard streaming, never local preview
- Video preview auto-scrolls into view so fullscreen / PiP / control bars are not hidden by the tab bar

### Official vehicle catalog (remote GitHub updates)

- Catalog lives in `docs/catalog/`; vehicle images are not bundled in the app
- GitHub Pages: <https://gcjer.github.io/HondaDash-iOS/catalog/manifest.json>
- Current official catalog:
  - Wuyang-Honda: 65 models
  - Sundiro Honda: 48 models (including 13 export models)
  - 113 models, 391 color variants
- Categories: scooter / motorcycle / underbone / electric / utility / collaboration & other
- Color selection for multi-color models
- Images are auto-cropped and normalized to a 600×400 transparent canvas
- Search, brand filter, pull-to-refresh, lazy download and local cache
- Updating `docs/catalog/` updates the catalog without rebuilding the app

### Vehicle card customization

- Default image: official Honda wing logo
- Pick a custom vehicle image from Photos
- Select brand, model and color from the official catalog
- Manually edit brand, model, color and year
- Default vehicle name: `Honda`
- Default CarPlay vehicle button icon: Honda logo

### In-app updates and GitHub acceleration

- `Settings → Help & About → Check for Updates`
- In-app update check, IPA download, SHA-256 verification, share / save
- `GitHub download acceleration` switch in Settings, enabled by default
- Update metadata and IPA use mirror acceleration with automatic fallback to GitHub
- Downloaded IPA still needs to be signed and installed with a signing tool

### Other features

- Foreground auto-start when a dashboard is detected (can be disabled)
- Shortcuts actions: `Start Projection` / `Stop Projection`
- Background keep-alive and Picture-in-Picture
- Wi-Fi preset management
- Bundled MFi identity; no separate certificate import needed in release builds

---

## Interface and Settings

### Display Settings

- Home vehicle card and status
- `Start CarPlay` / `Stop CarPlay`
- Local video preview, fullscreen, PiP, CarPlay control bar
- Display settings shortcuts

### WiFi Settings

- Current Wi-Fi preset summary
- Saved Wi-Fi preset list
- Add / edit / manage presets (swipe left to delete)
- Connection guide

### Settings

Grouped into four sections:

1. **Connection & Output**
   - Current output
   - Output settings
   - Wi-Fi & Network (switches to the WiFi Settings tab)
   - HTTPS settings (browser mode)

2. **CarPlay & Vehicle**
   - Display
   - Vehicle
   - Sound
   - Driver side
   - CarPlay appearance

3. **Background & Advanced**
   - Lock screen & background running
   - Picture-in-Picture timing
   - GitHub download acceleration
   - Diagnostics & experiments

4. **Help & About**
   - Usage guide
   - About & Support
     - Check for updates
     - Version history
     - Support the author
     - Follow the author
     - GitHub links

---

## Download & Install

Download the latest `HondaDash-unsigned.ipa` from [Releases](https://github.com/gcjer/HondaDash-iOS/releases/latest).

- Bundle ID: `com.gcjer.HondaDash`
- App name: `HondaDash`
- Requires iOS / iPadOS **16.0 – 18.x**, arm64
- **iOS 26 is not supported** (the local CarPlay private receive path is broken on iOS 26)
- Unsigned IPA: sign and install with Sideloadly / AltStore or a similar tool
- MFi identity files are bundled in the IPA; no manual certificate import needed

### Upgrading from old CarWithin

HondaDash is a new standalone project, not an in-place upgrade of CarWithin:

- Bundle ID changed from `com.gcjer.CarWithinWuyang` to `com.gcjer.HondaDash`
- It cannot overwrite the old CarWithin app; it installs as a separate app
- After installing, set up dashboard Wi-Fi again:
  1. Join the dashboard / head-unit Wi-Fi in iPhone `Settings → Wi-Fi`
  2. Open HondaDash `WiFi Settings` and select or add the matching Wi-Fi preset
  3. Return to the home screen and tap `Start CarPlay`
- Old CarWithin preferences, Wi-Fi presets and custom vehicle images are not migrated
- If CarPlay pairing fails: `Settings → General → CarPlay → My Cars`, delete the old virtual vehicle entry and reconnect

---

## Usage (Honda dashboard)

1. Open the phone-projection page on the dashboard and keep it waiting
2. Join the dashboard Wi-Fi on the iPhone (`192.168.0.x` or `192.168.49.x`)
3. Open HondaDash and confirm the matching network in `WiFi Settings`
4. Return to the home screen and tap `Start CarPlay`
5. Control CarPlay directly on the dashboard once video appears

> Start projection before playing Bluetooth music. A2DP routing can prevent the CarPlay session from establishing.

### Size or placement mismatch

```
Settings → CarPlay & Vehicle → Display
  Dashboard size: Auto / presets / custom
  Placement: Top / Center / Bottom
```

- Accepted separators: `x`, `×`, `*`, `,`
- Custom range 64–4096; dimensions are rounded down to even numbers
- Stop and restart CarPlay after changing display settings
- Use dashboard size probing or clear learned sizes after switching dashboards

---

## Vehicle Catalog Updates

The catalog lives in this repository:

```text
docs/catalog/
  manifest.json
  wuyang-honda/models.json
  wuyang-honda/images/*.png
  sundiro-honda/models.json
  sundiro-honda/images/*.png
```

The app reads `manifest.json` and per-brand model data from GitHub Pages, and downloads images on demand with a local cache. When the catalog `updatedAt` changes, the app clears stale cached images.

---

## Troubleshooting

**Stuck on connecting / no video after starting**

- Make sure the iPhone is connected to the dashboard Wi-Fi, not home Wi-Fi
- Make sure the dashboard is on its projection waiting page
- Verify the dashboard IP (usually the subnet `.1`)

**Home shows Instrument: Not connected**

- Instrument status is probed every 5 seconds
- On home Wi-Fi with no dashboard present, `Not connected` is expected
- It changes to `Connected` after joining dashboard Wi-Fi and opening the dashboard projection page

**CarPlay does not start (0x4301 retries in logs)**

- Remove stale virtual accessory pairing records:
- `Settings → General → CarPlay → My Cars`, delete entries related to this app, then retry

**Stuttering video**

- Check that the rendering size matches the dashboard-reported resolution
- Re-probe dashboard size and restart projection

**App crashes after install**

- Signing or trust is incomplete; re-sideload
- Or trust the developer certificate in `Settings → General → VPN & Device Management`

**Update check fails**

- Turn off `GitHub download acceleration` in `Settings → Background & Advanced` and retry
- GitHub anonymous API rate limits may apply; retry later

---

## Build

```bash
# Generate the Xcode project
python3 Tools/generate_project.py

# Build unsigned iOS Release (requires macOS + Xcode)
xcodebuild -project TDSCarKit.xcodeproj -scheme TDSCarKit \
  -configuration Release -sdk iphoneos \
  CODE_SIGNING_ALLOWED=NO
```

GitHub Actions automatically:

- Injects bundled MFi identity files from repository secrets
- Generates the Xcode project
- Builds unsigned arm64
- Validates Bundle ID, version and MFi files
- Packages `HondaDash-unsigned.ipa`

Core protocol code lives in `Sources/TDSCarKitCore/`; app entry and UI live in `App/`.

---

## Credits & License

HondaDash is a standalone project; parts of the protocol and design reference the open-source project [xmz28/CarWithin](https://github.com/xmz28/CarWithin) v1.0.6.

- License: [AGPL-3.0](LICENSE)
- Original author: xmz28
- HondaDash author: gcjer ｜ Douyin: 贝贝南瓜狗
- Repository: <https://github.com/gcjer/HondaDash-iOS>
- Issues: <https://github.com/gcjer/HondaDash-iOS/issues>
