class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.62"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.62/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "d9bd549f8b026e52a28ce8c780150943a699e9986429b72fdabbd960877e3b29"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.62/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "1f5e28a0c91b70266731bbfa4ed01285eaeefa437893781f55f65fb93008ac9e"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.62/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f6469526efe1efc2140f4b4c3b925e7652edab60b708ba50ae2e2a40b01f71f"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.62/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45e81809d6dfeb17729fa05538a57a8cf2d5f514878a512e13fea17d29343b51"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.62", shell_output("#{bin}/swapdex --version")
  end
end
