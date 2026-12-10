cask "adb-dumpsys-visualizer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "003194d970e8a3dd8e779c95853d3bf8e62860f3db2eede82a10aa3d39237949",
         intel: "1543c68331c90f69bc5c2bb1bff1208218d5f660857109e023c511e394398f25"

  url "https://github.com/jayshah123/android-visualizer-releases/releases/download/v#{version}/Android.Visualizer_#{version}_#{arch}.dmg"
  name "Android Visualizer"
  desc "Desktop workbench for Android dumpsys, AVDs, inline SQLite, Perfetto, logs & network"
  homepage "https://github.com/jayshah123/android-visualizer-releases"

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
