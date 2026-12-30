class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.64"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.64/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "114c5a7a6f9aad1678ca1f22b5b28aa00019f35dbaef78a7914eb35170d0a40f"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.64/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "26e0b0d5b4a7c36e371998e7e591e971f2cf391884b82d65b56406603f2808a9"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.64/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4145b66b6bbd9d1a686ea338df13e0e1edc12d405bac37c2687f1e86b7e11a29"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.64/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "161e0b848e033bd790ea17c4d3b7ead69b1ec73c80b90fb6fa23fb4d6519e7a7"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.64", shell_output("#{bin}/swapdex --version")
  end
end
