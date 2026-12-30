class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.3/sessionwiki-v0.35.3-aarch64-apple-darwin.tar.gz"
      sha256 "0dfa633a4ca8ab9a54f3c7ec818fb47ef7d5d25a236f4e9c065951cf0ee58d21"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.3/sessionwiki-v0.35.3-x86_64-apple-darwin.tar.gz"
      sha256 "804fb815c6f1d2012be4216033108d3e21502b2d1bce543f4c44878e01ab9e99"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.3/sessionwiki-v0.35.3-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9a915a94817a9c77d72a8d3930d5c40ef6200495d7466204ef45541ba1aaae0b"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.3", shell_output("#{bin}/sessionwiki --version")
  end
end
