cask "adb-dumpsys-visualizer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.8"
  sha256 arm:   "eb3f07b1a1e17e7c34c03f7e8b11a0529679e3693dd794056d931252dbccda10",
         intel: "5e69a43b5efe7c5a99e7bd6286325c1a69b1021729eaf19fa53999037dccbb9e"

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
