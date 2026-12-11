cask "standsip" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "68ff1fecb32e87766e76db62e4f958780c28af6eefd218c9a5141ee2fa2295b8",
         intel: "ec4af3c48dfba78701f1eb607b7536a4c3cc1652bcf079c2c5dd3599f4f37ed9"

  url "https://github.com/jayshah123/standsip-releases/releases/download/v#{version}/StandSip_#{version}_#{arch}.dmg"
  name "StandSip"
  desc "Menu-bar Pomodoro timer with break-aligned stand-up and hydration reminders"
  homepage "https://github.com/jayshah123/standsip-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "StandSip.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/StandSip.app"],
                   must_succeed: false
    system_command "/usr/bin/codesign",
                   args:         ["--force", "--deep", "--sign", "-", "#{appdir}/StandSip.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.standsip.app",
    "~/Library/Caches/com.standsip.app",
    "~/Library/Preferences/com.standsip.app.plist",
    "~/Library/WebKit/com.standsip.app",
    "~/Library/WebKit/standsip",
  ]

  caveats <<~EOS
    StandSip is currently distributed unsigned. If macOS Gatekeeper blocks first launch, run:
      xattr -cr "/Applications/StandSip.app"
    or allow it in System Settings → Privacy & Security → Open Anyway.
  EOS
end
