class MitmproxyController < Formula
  desc "System tray controller for mitmproxy"
  homepage "https://github.com/jayshah123/mitmproxy-controller"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jayshah123/mitmproxy-controller/releases/download/v0.6.0/mitmproxy-controller_darwin_arm64.tar.gz"
      sha256 "8f4d31d30ad896df5599a06f2681591373c02e773e58b3b69a81dc7d043cfa65"
    end
  end

  def install
    bin.install "mitmproxy-controller_darwin_arm64" => "mitmproxy-controller"
  end

  test do
    assert_path_exists bin/"mitmproxy-controller"
  end
end
