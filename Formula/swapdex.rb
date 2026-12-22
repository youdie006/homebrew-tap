class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.57"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.57/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "f3f16e10c936dda4ad4c6eae924ee63acc8631c64eaef069ff1bbc0dceb9f763"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.57/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "17032995c6cbff0a7d682018ba52c0620d067067e8d2d8713ce805e368f8bf6a"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.57/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf3e6c6b109d2b05bf9f9fee736561ffdcffe4c7f913a1bc6a5fec95c85e10d1"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.57/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc6496fb5a2916152f697169501cef2839e2a0c46a49ba9d1794126ddcf8eadf"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.57", shell_output("#{bin}/swapdex --version")
  end
end
