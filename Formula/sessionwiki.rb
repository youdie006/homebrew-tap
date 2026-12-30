class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.4/sessionwiki-v0.35.4-aarch64-apple-darwin.tar.gz"
      sha256 "4d035b809c3d3c135a77730e4877b44fbea1cf20c2c72ab7ac38aef45ae2aa93"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.4/sessionwiki-v0.35.4-x86_64-apple-darwin.tar.gz"
      sha256 "beb47a0789afa07b111286052b4ad4d47e1baae5c727676584eea9061246134d"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.4/sessionwiki-v0.35.4-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "386751dbe8b28a68ed6986015009393b5b6a214c7ac3194bc2d0f907ce6ae569"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.4", shell_output("#{bin}/sessionwiki --version")
  end
end
