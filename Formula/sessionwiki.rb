class Sessionwiki < Formula
  desc "Find, search, and resume every AI coding session on your machine"
  homepage "https://github.com/youdie006/sessionwiki"
  version "0.34.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.33/sessionwiki-v0.34.33-aarch64-apple-darwin.tar.gz"
      sha256 "6583b2dfce60b00c7da3eb38984c2011c68f99d342b119c52a65153e9a8aa89d"
    else
      url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.33/sessionwiki-v0.34.33-x86_64-apple-darwin.tar.gz"
      sha256 "d2933824a8adb859f40102779b19c29bfbaede06a54d80224a75c867fce32dc0"
    end
  end

  on_linux do
    url "https://github.com/youdie006/sessionwiki/releases/download/v0.34.33/sessionwiki-v0.34.33-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "448c150fe6d7a02946180355dc6ee92ca75a81a6886ee5a479ae5fab060b6b23"
  end

  def install
    bin.install "sessionwiki"
  end

  test do
    assert_match "sessionwiki 0.34.33", shell_output("#{bin}/sessionwiki --version")
  end
end
