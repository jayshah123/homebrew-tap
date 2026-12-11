cask "adb-dumpsys-visualizer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "33b794024404ff134595cbbfbedf7544a9134d545d7cd770f8e3e4fd25667215",
         intel: "28b7b471012571f05051bf3e7a52e05aebe8f0335aef23dd290b0846d4b07174"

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

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/Android Visualizer.app"],
                   must_succeed: false
    system_command "/usr/bin/codesign",
                   args:         ["--force", "--deep", "--sign", "-", "#{appdir}/Android Visualizer.app"],
                   must_succeed: false
  end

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
