class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.7/sessionwiki-v0.35.7-aarch64-apple-darwin.tar.gz"
      sha256 "900a1948c7ef78948e53bdf20e892891fe9ef8c32010aa4510e37ab27ad9200c"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.7/sessionwiki-v0.35.7-x86_64-apple-darwin.tar.gz"
      sha256 "a1e3d27a00b46337810ad5d1012fdc668f03e06a95cc7f2cd83889be4a6030fc"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.7/sessionwiki-v0.35.7-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9e518935db708f0b0142bdc512fca085ec8bd61260e54f2434ffddfa8fa19ac9"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.7", shell_output("#{bin}/sessionwiki --version")
  end
end
