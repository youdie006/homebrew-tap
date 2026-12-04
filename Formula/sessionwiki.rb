class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.34.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.29/sessionwiki-v0.34.29-aarch64-apple-darwin.tar.gz"
      sha256 "9a4c7c4226d810557179df5322fe6f312fa9f7c5da6547a3e26bd42ebba16b18"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.29/sessionwiki-v0.34.29-x86_64-apple-darwin.tar.gz"
      sha256 "57fb3e7c832bdc0204707bcb7800d5da4387d08e95076be658a3389bf86acd4e"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.29/sessionwiki-v0.34.29-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f3f1fb722e337844006e133674a3b4f53a5274d6bd27100543151bf4ed86e70e"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.34.29", shell_output("#{bin}/sessionwiki --version")
  end
end
