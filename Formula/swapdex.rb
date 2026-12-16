class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.56"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.56/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "9989a1026e2a81cac758b98d0b7f799649c564b7b445d926066cd8ea8e8a6b51"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.56/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "9081a50323e3f158f6fd2026b975b377629ccddbb857b08af5ac652c9db4776e"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.56/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5a34072bfd5f395ecab97647619a43ca10f8b5a337aaa233cea9df6329706e1b"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.56/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cbf65e10bd1a2dd4b0ac12df446ebf46e9e4b63dc70b24ac793b1349ce56044f"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.56", shell_output("#{bin}/swapdex --version")
  end
end
