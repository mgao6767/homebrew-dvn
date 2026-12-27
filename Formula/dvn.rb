class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.1/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "293761e137206806e6d9e8519883a4cd13710fd68654a3438a6b6b5269983290"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.1/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "d02928fbe65addf52cb8cf15e53ef8873fd9ae3f07e4f5cc4086ce2e0fb66ac9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.1/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fecfae99879fa9e943ff930140afaa00437cdf8dfe446fa1de6110a6d1037550"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.1/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25163b39050a417c2a81da4a8b73c6a6f350cb99c5ba07d26a9ad6584b3cc0dd"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
