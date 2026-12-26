class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.1/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "837503cd37768c55cccf5f6c9357159837193ac8b20940774840ffb57ccdb4a2"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.1/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "06130f9e097c037e3a855b4aaf7638f7318add84b5def280a47c6a15950c9395"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.1/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95045fd2542f1d30bfd4b8d9dac42b8e2ba9e5e9301b8c6cc8c2f78aa524f649"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.1/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "657eb1c57e417b6a1bc1aa91c8d72bc1e8112ec209d3d0cfcc6936a31dd503c2"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
