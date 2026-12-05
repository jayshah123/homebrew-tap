cask "adb-dumpsys-visualizer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "5bdc97066227be8763047f18e9810e706dbc72a6f71d041a9261775b202c77a0",
         intel: "a7ca419f6ae769139f7a8e872dc620db0609967a994904084585e21ea481028f"

  url "https://github.com/jayshah123/adb-dumpstate-visualizer/releases/download/v#{version}/Android.Visualizer_#{version}_#{arch}.dmg"
  name "Android Visualizer"
  desc "Desktop workbench for inspecting, graphing, and live-polling Android dumpsys"
  homepage "https://github.com/jayshah123/adb-dumpstate-visualizer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Android Visualizer.app"

  zap trash: [
    "~/Library/Application Support/com.adbviz.desktop",
    "~/Library/Caches/com.adbviz.desktop",
    "~/Library/Preferences/com.adbviz.desktop.plist",
    "~/Library/WebKit/com.adbviz.desktop",
  ]

  caveats <<~EOS
    Android Visualizer uses Android Platform Tools (adb) to talk to devices
    (or run in offline Demo mode without adb). If adb is not installed yet:
      brew install --cask android-platform-tools
  EOS
end
