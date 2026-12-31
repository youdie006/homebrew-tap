class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.5/sessionwiki-v0.35.5-aarch64-apple-darwin.tar.gz"
      sha256 "08f7d5461f68eaf0edaf79b782aedd613568d6a846ae81d79cc12ca0299438e2"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.5/sessionwiki-v0.35.5-x86_64-apple-darwin.tar.gz"
      sha256 "cc7cff8f6b672df364c2513a8d9de1c3b9acfa826724b02ea74415f70e4173b2"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.5/sessionwiki-v0.35.5-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "208bf10103ecb6e71f21d4497949441dba0b2a17c89d4b12b540008696482c88"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.5", shell_output("#{bin}/sessionwiki --version")
  end
end
