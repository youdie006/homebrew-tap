class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.34.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.27/sessionwiki-v0.34.27-aarch64-apple-darwin.tar.gz"
      sha256 "67b9d7cbbd24aedb9959ed4db445b71cefbdc74186206ba3ebba3c7572ff8891"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.27/sessionwiki-v0.34.27-x86_64-apple-darwin.tar.gz"
      sha256 "440f4e925fccd6390f102e1da22639582f961e0f67885f2b00c6a9ce59405601"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.27/sessionwiki-v0.34.27-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "12349bbef21a4e19b7337df6d8e0bbd7e35333686a644371f54df35fd256f750"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.34.27", shell_output("#{bin}/sessionwiki --version")
  end
end
