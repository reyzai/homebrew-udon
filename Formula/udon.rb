class Udon < Formula
  desc "Coding agent for the terminal, with a fleet of small agents"
  homepage "https://github.com/reyzai/udon"
  version "0.1.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/reyzai/udon/releases/download/v0.1.0/udon-darwin-arm64.tar.gz"
      sha256 "514024726d606346e57bd6efc6e75529666a49056fff2356e7e99dad95bed793"
    end
    on_intel do
      url "https://github.com/reyzai/udon/releases/download/v0.1.0/udon-darwin-x64.tar.gz"
      sha256 "47d79f3a9a01b2b6610a6f067b9b49fa659b1e5c53a50ae62f4c53fb4aa2860c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reyzai/udon/releases/download/v0.1.0/udon-linux-arm64.tar.gz"
      sha256 "8d6c5e63f74997df4900a85586afa9ef20dfede154bb5fa3e6e534e1b9e4fee3"
    end
    on_intel do
      url "https://github.com/reyzai/udon/releases/download/v0.1.0/udon-linux-x64.tar.gz"
      sha256 "33acd092816f9451d4447af1494e8b8d59b1c0ba5e807ef826e40708b5c95253"
    end
  end

  def install
    bin.install "udon"
    doc.install "THIRD-PARTY-LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/udon --version")
  end
end
