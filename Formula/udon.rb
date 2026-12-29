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
      url "https://github.com/reyzai/udon/releases/download/v0.2.0/udon-darwin-arm64.tar.gz"
      sha256 "0c8cff2ec3811ec3103853e3de6e5c5d5540cfb14bc7e42d85df019548497353"
    end
    on_intel do
      url "https://github.com/reyzai/udon/releases/download/v0.2.0/udon-darwin-x64.tar.gz"
      sha256 "003d01a3d2100dd7dc6bd8f11fd3d78dd8b48997bf885947dfbd577d37c562f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reyzai/udon/releases/download/v0.2.0/udon-linux-arm64.tar.gz"
      sha256 "9f569251690d587a207778ba12a5a885da286fcf95f1f186dbc29af5136bfed0"
    end
    on_intel do
      url "https://github.com/reyzai/udon/releases/download/v0.2.0/udon-linux-x64.tar.gz"
      sha256 "d5fa33a0e0542a4b91c92b20646778e4963cbbb582d81817daa2effbdb8d6169"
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
