class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.47"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.47/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "1a33552264dd48e546ccec0273a7f7094d56a9654b45242c3a4f26acd01e642c"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.47/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "74bf8d611f62f57f1381e4575b505ae03467da6fec9eb492ed749e8f1d8a116a"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.47/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0809fe129910902bcd13587c055941aa3a259d5e3c50a9303066b90a13a2be5f"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.47/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "05aa6400216b17462578f14f8f62ed42712eedbf3fccdc5542e04709f585ac00"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.47", shell_output("#{bin}/swapdex --version")
  end
end
