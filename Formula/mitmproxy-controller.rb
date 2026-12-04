class MitmproxyController < Formula
  desc "System tray controller for mitmproxy"
  homepage "https://github.com/jayshah123/mitmproxy-controller"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jayshah123/mitmproxy-controller/releases/download/v0.4.0/mitmproxy-controller_darwin_arm64.tar.gz"
      sha256 "ba7b372f7ae9f43a589ae81a8cd990b2e4e7ad64bd368734d0e64a7953ec186c"
    end
  end

  def install
    bin.install "mitmproxy-controller_darwin_arm64" => "mitmproxy-controller"
  end

  test do
    assert_path_exists bin/"mitmproxy-controller"
  end
end
