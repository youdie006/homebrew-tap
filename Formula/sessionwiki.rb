class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.1/sessionwiki-v0.35.1-aarch64-apple-darwin.tar.gz"
      sha256 "a0cb34ad184eb472adc798f89bc458b7ba9c2c2fe5c93ccf435c343c44efe1fa"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.1/sessionwiki-v0.35.1-x86_64-apple-darwin.tar.gz"
      sha256 "5daeabc80b1dc511514687148abbc6936aa846c1e63ce1cc22f82a525a513d3a"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.1/sessionwiki-v0.35.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0b88e51fccb8be1cf0fd8f392067958f2295fbf205b66d44f4c011d2d1a175f3"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.1", shell_output("#{bin}/sessionwiki --version")
  end
end
