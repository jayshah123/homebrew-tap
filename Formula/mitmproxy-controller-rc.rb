class MitmproxyControllerRc < Formula
  desc "System tray controller for mitmproxy (Release Candidate channel)"
  homepage "https://github.com/jayshah123/mitmproxy-controller"
  version "0.6.0-rc.1"
  license "MIT"

  conflicts_with "mitmproxy-controller", because: "both install the mitmproxy-controller binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jayshah123/mitmproxy-controller/releases/download/v0.6.0-rc.1/mitmproxy-controller_darwin_arm64.tar.gz"
      sha256 "83cb3044171d292bd803bf50e2e4814d819e28b5888f68b9427761cc935a1faf"
    end
  end

  def install
    bin.install "mitmproxy-controller_darwin_arm64" => "mitmproxy-controller"
  end

  test do
    assert_path_exists bin/"mitmproxy-controller"
  end
end
