class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.8.0/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "242b5d1c83edbde4193b86ff6a9898f9a8cb77927b2bbc9f774a600c285635aa"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.8.0/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "d97f29e0b14042bcee8411aef99cb561fb035bb436ae9a84165f56a918552183"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.8.0/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "027702e1e8fe8e8f7047755ecca90d75ffe54bd3ee80b9c8243b9e039765514c"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.8.0/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98da20788e35ce5eac4b9b75aae20ab5d6fe4ea049bbcc520afdef720b992d66"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
