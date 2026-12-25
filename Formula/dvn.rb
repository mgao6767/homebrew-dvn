class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.4.0/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "491d4dc7cb2b307cff74430013269b96d4d56bdbe1f76a8788103a3ac08c3a95"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.4.0/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "4e5be442247c60305650ef0a523b55681c7b793c71b27a6257b50473f78436dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.4.0/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f20d674c6359cbd5734fdfdebbc927ce058cc748e29679a5677f27974529e607"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.4.0/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d580c1f3af388c8c7d3a237c817f2da5aa6d3b02f63069dbed6eeb4030e028b"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
