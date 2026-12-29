class Udon < Formula
  desc "Coding agent for the terminal, with a fleet of small agents"
  homepage "https://github.com/reyzai/udon"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/reyzai/udon/releases/download/v0.2.1/udon-darwin-arm64.tar.gz"
      sha256 "5e9b485785e3c6361a5d8f0b619d930537e340976e2a167383d1a45fd2319822"
    end
    on_intel do
      url "https://github.com/reyzai/udon/releases/download/v0.2.1/udon-darwin-x64.tar.gz"
      sha256 "a32e9dc5663f0d5e130642c49943569855d80351220d011fcf0fd9aec4d574a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reyzai/udon/releases/download/v0.2.1/udon-linux-arm64.tar.gz"
      sha256 "512c7c635ee4e81e4a274ccaea053a015031774d3fe6e5ab1cd8d6bd8b8338d1"
    end
    on_intel do
      url "https://github.com/reyzai/udon/releases/download/v0.2.1/udon-linux-x64.tar.gz"
      sha256 "930876c17e6a287c504e878cfd4b13c4f65753a06446d8b73390cdd0410b8696"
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
