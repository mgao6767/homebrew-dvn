class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.2/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "b6dc5b9c094f80dd41bee5122c124c89fb26d75717606915552f32d7fc5dfefc"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.2/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "67935b2bfdc20ab359c0249b354c83d8136a093cdca19add6334103c58fb0bde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.2/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3b4e0af3bfbc0ff1797d1e4bc085f047b37f563ac13e030aacfda3f2dfa8b76"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.2/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d89c467a183ff4bdeac75d64851346861d040243a74c4ea970cbd56dd35f3db4"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
