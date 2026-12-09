class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.34.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.32/sessionwiki-v0.34.32-aarch64-apple-darwin.tar.gz"
      sha256 "6d1a1a1500372e3c201181866d28b13da75496f7b4f66ff2d43ccf78e3c6bb55"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.32/sessionwiki-v0.34.32-x86_64-apple-darwin.tar.gz"
      sha256 "53c80a381a1bcb01fd07f0768fc484af5425bc3c768d1e72884e33a772a24021"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.32/sessionwiki-v0.34.32-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6a3570cd5bae317655fd40032ea828e4bc091728039183ff1fd949539a1338d9"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.34.32", shell_output("#{bin}/sessionwiki --version")
  end
end
