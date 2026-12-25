class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.5.0/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "88203bc8fc13526ecdf9c656b957d80df336d98d675697d610928d6182edccb9"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.5.0/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "b0e4de9638ec33d45fc626c3711c1778471c473c767a556eff3fb2427ad2be55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.5.0/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b86913ffd80d112db32b0632ae56229c9c084a2257a62abcba802c50b88f8ca8"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.5.0/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dcee51b6ad41c9d161bbf6051fc17bd1c07e172adaaad59ad121278c2c50ae2"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
