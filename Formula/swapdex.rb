class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.48"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.48/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "311ad4dce51be566772ea1c9eae99671de61b9eab01d9c59817174507b79fb3d"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.48/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "019266e497b30c8b29776d58d3b7703d1da3733c341acd0f3c614ba1f5092008"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.48/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5071c1ddcf08831c5762fa47e4f02e3eee5e851ac52a3708575810d5e60924e"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.48/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "99c6f04b29b383ba40ee5c65af73b2444652b9a96742ec5327d010ae5c946a0f"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.48", shell_output("#{bin}/swapdex --version")
  end
end
