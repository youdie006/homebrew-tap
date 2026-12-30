class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.63"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.63/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "4fb7fb927dfaccd97495e468061958471ae2f1e34cd71a998d244bd6676701fc"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.63/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "f1a95029090f71842064d2eae86e9f17e74b2499d88221e8548ba4320e0a84e0"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.63/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fdabdc1f14d3188465f39ec20666c786f2ceb6c5dcbe291b824000e9109bc0a8"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.63/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1aca36487fed1d7704de1f2c0ceb145ccad7159f9cb8776f51094c2ba4165d0f"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.63", shell_output("#{bin}/swapdex --version")
  end
end
