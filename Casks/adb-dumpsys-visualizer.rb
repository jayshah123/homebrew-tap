cask "adb-dumpsys-visualizer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.12"
  sha256 arm:   "9a1c97863367dfd1a741feec902b4e5a89c1c4f040de28db5c14738fe3965587",
         intel: "0dd4af98fb3878500c1b6a991212eab8c2f3d9f50bb916dd1fe0c7f15e0625e9"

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
