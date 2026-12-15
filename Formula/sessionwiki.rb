class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.0/sessionwiki-v0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "81778c25f71d0d811171fec757584fc8974a620fe888731c2981ce23d6ab4db3"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.0/sessionwiki-v0.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ed6456c46c1787145ddbf7d1037a3e690834d50cc9641f013d0eb4f8ae591ed"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.0/sessionwiki-v0.35.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ab431b2bc16588c51dd6a5cdfd86a3071133ffc8d5374881751e65b7d14f83eb"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.0", shell_output("#{bin}/sessionwiki --version")
  end
end
