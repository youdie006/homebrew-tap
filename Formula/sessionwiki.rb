class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.35.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.6/sessionwiki-v0.35.6-aarch64-apple-darwin.tar.gz"
      sha256 "2d13edc35967441acf54fe7a9bf8fb7d5e596d63e2aef51dc14f4b6bea0cb04b"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.6/sessionwiki-v0.35.6-x86_64-apple-darwin.tar.gz"
      sha256 "363de26238685fa7499bc8001c74bc664c6df1e3f7bcaaaaf03a0679c4bc356c"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.35.6/sessionwiki-v0.35.6-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3293809710d59033f339e21b2aabb90b5eddb5685344a3365575f38936343cad"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.35.6", shell_output("#{bin}/sessionwiki --version")
  end
end
