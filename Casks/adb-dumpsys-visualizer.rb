cask "adb-dumpsys-visualizer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.13"
  sha256 arm:   "6d75b68b51dfafced7342bf27749d10dc0ecb55130b82e55d55fb41a1b8daead",
         intel: "6dfd6f75733156c6403deecf4fd0b7ac459bc307c037fd0f91a7c6f9f9531774"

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
