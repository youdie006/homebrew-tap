class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.2/sessionwiki-v0.35.2-aarch64-apple-darwin.tar.gz"
      sha256 "075121c6ef57f15e4c9888bc3b94474e3a8b09502a0a3c09f700081e15f3bb35"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.2/sessionwiki-v0.35.2-x86_64-apple-darwin.tar.gz"
      sha256 "833b7df73bb71b31a94b244520684b77e7fbdd4e6a0921db37e43221ea473afc"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.2/sessionwiki-v0.35.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f7ab574e4a258025b308389d80052ccd9319806ed81637d3d7fb671c35b06dc1"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.2", shell_output("#{bin}/sessionwiki --version")
  end
end
