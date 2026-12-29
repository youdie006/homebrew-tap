class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.60"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.60/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "6f1dc72410c8663f7451683d9deb8a28ab843fe7151531899aae0731daca2595"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.60/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "04227b3e4b2d8cba2bffb77353ffe0e2252856b4bbb9dbeee4d5b642372a420f"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.60/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "158d4d5ab0792f9ad543aa51c89c9ed1f430a6681140421d24c571a06fe2e96a"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.60/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b2da1d7e2d9ea9a084d85e23470bb35c6403f6c2a2d3f264f8d73e61badb5b0"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.60", shell_output("#{bin}/swapdex --version")
  end
end
