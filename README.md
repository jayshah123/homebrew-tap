# Homebrew Tap

Homebrew formulae and casks for [jayshah123](https://github.com/jayshah123) projects.

## Installation

```bash
brew tap jayshah123/tap
```

## Available Casks (Desktop Apps)

| Cask | App | Description | Platforms |
|------|-----|-------------|-----------|
| `adb-dumpsys-visualizer` | **Android Visualizer** | Local-first Android engineering workbench: Dumpsys Viz (13 parsers), AVD Manager, App Inspection & Inline SQLite Browser, Perfetto Control, Service-Scoped Logs & Network Control | macOS arm64 & Intel |
| `standsip` | **StandSip** | Lightweight menu-bar Pomodoro timer with break-aligned stand-up and hydration reminders, synthesized chimes, and daily wellness goals | macOS arm64 & Intel |

### `adb-dumpsys-visualizer` (Android Visualizer)

Latest release, walkthrough GIFs, and release notes: **[jayshah123/android-visualizer-releases](https://github.com/jayshah123/android-visualizer-releases)**

```bash
# Install Android Visualizer directly
brew install --cask jayshah123/tap/adb-dumpsys-visualizer

# Or tap once, then install by short name
brew tap jayshah123/tap
brew install --cask adb-dumpsys-visualizer

# Optional: install adb if you don't already have Android Platform Tools
brew install --cask android-platform-tools

# Upgrade to the latest release
brew update
brew upgrade --cask adb-dumpsys-visualizer

# Uninstall (or add --zap to also remove local SQLite DB & app caches)
brew uninstall --cask adb-dumpsys-visualizer
brew uninstall --cask --zap adb-dumpsys-visualizer
```

> While unsigned (no Apple Developer notarization yet), if macOS Gatekeeper blocks first launch, run:
> ```bash
> xattr -cr "/Applications/Android Visualizer.app"
> ```
> (or allow it in **System Settings → Privacy & Security → Open Anyway**).

### `standsip` (StandSip)

Latest release, screenshots, and release notes: **[jayshah123/standsip-releases](https://github.com/jayshah123/standsip-releases)**

```bash
# Install StandSip directly
brew install --cask jayshah123/tap/standsip

# Or tap once, then install by short name
brew tap jayshah123/tap
brew install --cask standsip

# Upgrade to the latest release
brew update
brew upgrade --cask standsip

# Uninstall (or add --zap to also remove saved stats, settings & cached chimes)
brew uninstall --cask standsip
brew uninstall --cask --zap standsip
```

> While unsigned (no Apple Developer notarization yet), if macOS Gatekeeper blocks first launch, run:
> ```bash
> xattr -cr "/Applications/StandSip.app"
> ```
> (or allow it in **System Settings → Privacy & Security → Open Anyway**).

## Available Formulae (CLI / Tray Apps)

| Formula | Channel | Description | Platforms |
|---------|---------|-------------|-----------|
| `mitmproxy-controller` | Stable | System tray controller for mitmproxy | macOS arm64 |
| `mitmproxy-controller-rc` | Release Candidate | Pre-release test channel for upcoming `mitmproxy-controller` builds | macOS arm64 |
| `logviewer` | Stable | ImGui + libuv live log tailer with multi-tab Filter/Highlight views | macOS arm64 |

## Usage

```bash
# Install directly
brew install jayshah123/tap/mitmproxy-controller
brew install jayshah123/tap/logviewer

# Or tap once, then install short names
brew tap jayshah123/tap
brew install mitmproxy-controller
brew install logviewer
```

### `mitmproxy-controller` (Stable & RC Channel)

Source code and release notes: **[jayshah123/mitmproxy-controller](https://github.com/jayshah123/mitmproxy-controller/releases)**

#### Stable channel

```bash
brew install jayshah123/tap/mitmproxy-controller
mitmproxy-controller
```

#### Release Candidate (RC) test channel

`mitmproxy-controller-rc` tracks `-rc` GitHub Pre-releases so you can test upcoming features without overwriting the stable formula. Because both formulae install the `mitmproxy-controller` binary, unlink stable before installing the RC (and swap back anytime):

```bash
# Install the RC channel (if stable is not installed)
brew install jayshah123/tap/mitmproxy-controller-rc

# Or switch from stable -> RC
brew unlink mitmproxy-controller
brew install jayshah123/tap/mitmproxy-controller-rc

# Upgrade to a newer RC build
brew update
brew upgrade mitmproxy-controller-rc

# Switch back RC -> stable
brew unlink mitmproxy-controller-rc
brew link mitmproxy-controller
# (optional) remove RC completely
brew uninstall mitmproxy-controller-rc
```

### `logviewer`

Launches an ImGui window for tailing a log file with multiple Filter /
Highlight tabs over a single shared source buffer. The latest published
release is `0.2.0`.

```bash
brew install jayshah123/tap/logviewer
logviewer
logviewer /path/to/app.log
```

Inside the app:

1. Type or `Browse...` to a log file in **Source Controls**.
2. Toggle **Load existing content on start** if you want the file's existing
   contents loaded once before live-tailing.
3. Click **Start Watching**. New lines appear live; **Stop** halts the watch
   without closing the buffer.
4. Use **Add Tab** to open another view. Each tab has its own:
   - **View Mode** — `Filter` (show only matches) or `Highlight` (show all,
     emphasize matches).
   - Per-mode query input.
   - **Auto-scroll** and **Word wrap** toggles.
   - **Copy Visible** / **Save Visible...** actions.

Source code (private repo): `github.com/jayshah123/cppplayground`. The release
tarball under this tap is fully self-contained — libuv, glfw, glew, ImGui, and
portable-file-dialogs are statically linked, so no runtime Homebrew
dependencies are needed.

### Updating

```bash
brew update                  # refresh all taps
brew upgrade logviewer       # pull the latest version published here
```

### Uninstalling

```bash
brew uninstall logviewer
brew untap jayshah123/tap    # only if no other formulae/casks from this tap remain
```

## Platform Notes

- `adb-dumpsys-visualizer` (**Android Visualizer**) ships **macOS Apple Silicon (arm64) & Intel (x64)** `.dmg` installers hosted at [jayshah123/android-visualizer-releases](https://github.com/jayshah123/android-visualizer-releases/releases).
- `standsip` (**StandSip**) ships **macOS Apple Silicon (arm64) & Intel (x64)** `.dmg` installers hosted at [jayshah123/standsip-releases](https://github.com/jayshah123/standsip-releases/releases) (plus Windows & Linux installers).
- CLI formulae (`mitmproxy-controller`, `mitmproxy-controller-rc`, `logviewer`) currently ship **macOS arm64** binaries only.
