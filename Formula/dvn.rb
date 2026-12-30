class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.9.0/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "a4d3634f163eacd67f1fe6de704960ef1aa4d652cc1d8f9ffad4cd6ffed0620f"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.9.0/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "603de357a9d4930bb4ff59d4bad6dbac3d9303c58b1814b199fa5be35199fe1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.9.0/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7be62040a284b35de22a1e978e67859cb041f74f7ddab3daff606e9a03402b13"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.9.0/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "433bbb08e342f59a8fd481ba9534f1aeaec3df4a68fdcec7c933da869a1e5416"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
