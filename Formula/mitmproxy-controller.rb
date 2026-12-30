class MitmproxyController < Formula
  desc "System tray controller for mitmproxy"
  homepage "https://github.com/jayshah123/mitmproxy-controller"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jayshah123/mitmproxy-controller/releases/download/v0.6.1/mitmproxy-controller_darwin_arm64.tar.gz"
      sha256 "112ee827d2150ee046fb58107f2691217d47cbf03bb15dd53812644ee0600616"
    end
  end

  def install
    bin.install "mitmproxy-controller_darwin_arm64" => "mitmproxy-controller"
  end

  test do
    assert_path_exists bin/"mitmproxy-controller"
  end
end
