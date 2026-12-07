class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.34.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.31/sessionwiki-v0.34.31-aarch64-apple-darwin.tar.gz"
      sha256 "2ab6c7c6227285fd49225d9dc4daa61fe006393250f96071b9f0aa94af9930a4"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.31/sessionwiki-v0.34.31-x86_64-apple-darwin.tar.gz"
      sha256 "284de916ae409640cbbaa962985adc192325bddb39d1b6010afcf27a29833849"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.31/sessionwiki-v0.34.31-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9cc3fc4ea6bf5d4bfcf575cba5641f9fa5ab06038368e93c13c957b99e72c162"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.34.31", shell_output("#{bin}/sessionwiki --version")
  end
end
