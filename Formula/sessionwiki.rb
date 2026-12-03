class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.34.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.28/sessionwiki-v0.34.28-aarch64-apple-darwin.tar.gz"
      sha256 "6ee4f06931162420dd659108c60869bee6fd17e7e128d8b64fd28735cd88f90f"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.28/sessionwiki-v0.34.28-x86_64-apple-darwin.tar.gz"
      sha256 "5570602f768db8f5db2e819153ef0790f3793882d4661538c18bc3df5ac4532d"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.28/sessionwiki-v0.34.28-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "194b00173a2cce950b6c8b11f7d1aa349b1e6944d738d30c31460ec604f8e2f0"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.34.28", shell_output("#{bin}/sessionwiki --version")
  end
end
