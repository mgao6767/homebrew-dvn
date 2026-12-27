class Dvn < Formula
  desc "Version control for large data files"
  homepage "https://mgao6767.github.io/dvn/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.0/dvn-aarch64-apple-darwin.tar.gz"
      sha256 "ebecf63afce52ed6e7c636527e7fe070fe1732a449a626721e8df9fffb7d5f71"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.0/dvn-x86_64-apple-darwin.tar.gz"
      sha256 "64c84f9739d3dfaaab9d4db153ebd6cfd38acba4eddf11cba6542276e320c934"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.0/dvn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b343558a904b25eab075907a33f21e873cf285be1f56d6d891c6b8b89d99380"
    end
    on_intel do
      url "https://github.com/mgao6767/dvn/releases/download/v0.7.0/dvn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae85a97d1fb41eb5cf850ef2e2524bc187716944da5a31d9ed8c9d6068065de5"
    end
  end

  def install
    bin.install "dvn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dvn --version")
  end
end
