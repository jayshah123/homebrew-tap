# Homebrew Tap

Homebrew formulae and casks for [jayshah123](https://github.com/jayshah123) projects.

## Installation

```bash
brew tap jayshah123/tap
```

## Available Casks (Desktop Apps)

| Cask | Description | Platforms |
|------|-------------|-----------|
| `adb-dumpsys-visualizer` | Desktop workbench for inspecting, graphing, and live-polling Android `dumpsys` state over ADB | macOS arm64 & Intel |

```bash
# Install directly
brew install --cask jayshah123/tap/adb-dumpsys-visualizer

# If installing an unsigned release (skip Gatekeeper quarantine)
brew install --cask --no-quarantine jayshah123/tap/adb-dumpsys-visualizer

# Upgrade / Uninstall
brew upgrade --cask adb-dumpsys-visualizer
brew uninstall --cask adb-dumpsys-visualizer
```

## Available Formulae (CLI / Tray Apps)

| Formula | Description | Platforms |
|---------|-------------|-----------|
| `mitmproxy-controller` | System tray controller for mitmproxy | macOS arm64 |
| `logviewer` | ImGui + libuv live log tailer with multi-tab Filter/Highlight views | macOS arm64 |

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

- `adb-dumpsys-visualizer` ships universal **macOS arm64 & Intel (x64)** `.dmg` builds (plus Windows & Linux installers on its GitHub Releases page).
- CLI formulae (`mitmproxy-controller`, `logviewer`) currently ship **macOS arm64** binaries only.
