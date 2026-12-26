class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.0/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "a5d057dd99f30c0be4528abf5f0d332a7ee7f48ae3192a5980c2d9d87ced5001"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.0/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "0213c7c8a1a47f85cdbf2701c53e2652bd9179a3332052a673503b221a412d93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.0/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6617ba73b2aa8705f53ae664f739ac5e6345750ce784c12d6407bc86e940d5f"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.6.0/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db4e22d57bf7dcd7ce9082e2e640c8aa812c5cf7667f009a9f447c38741cad5f"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
