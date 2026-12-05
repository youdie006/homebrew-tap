class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.34.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.30/sessionwiki-v0.34.30-aarch64-apple-darwin.tar.gz"
      sha256 "0f3ae280464fa703467215244e7a4b4423ecfd7065ac9d0958562f00bf6aaf59"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.30/sessionwiki-v0.34.30-x86_64-apple-darwin.tar.gz"
      sha256 "7dae3a23a197a2fead4caee02100cdee025f626dba41d29ce1efd72d92ef225b"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.30/sessionwiki-v0.34.30-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b8c7f0ba2dd18250d0f1b53314d1c64d7c74a0ddc021c5105848d39d837ffe7e"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.34.30", shell_output("#{bin}/sessionwiki --version")
  end
end
