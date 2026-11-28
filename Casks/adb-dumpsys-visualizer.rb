cask "adb-dumpsys-visualizer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   :no_check,
         intel: :no_check

  url "https://github.com/jayshah123/adb-dumpstate-visualizer/releases/download/v#{version}/ADB.Dumpsys.Visualizer_#{version}_#{arch}.dmg"
  name "ADB Dumpsys Visualizer"
  desc "Desktop workbench for inspecting, graphing, and live-polling Android dumpsys"
  homepage "https://github.com/jayshah123/adb-dumpstate-visualizer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ADB Dumpsys Visualizer.app"

  zap trash: [
    "~/Library/Application Support/com.adbviz.desktop",
    "~/Library/Caches/com.adbviz.desktop",
    "~/Library/Preferences/com.adbviz.desktop.plist",
    "~/Library/WebKit/com.adbviz.desktop",
  ]

  caveats <<~EOS
    ADB Dumpsys Visualizer uses Android Platform Tools (adb) to talk to devices
    (or run in offline Demo mode without adb). If adb is not installed yet:
      brew install --cask android-platform-tools
  EOS
end
