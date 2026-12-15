class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.53"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.53/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "927c9940f0977c20dfb0eb3b8689f90eb49437ea93889b6802ddee7a00fc2afe"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.53/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "13d127cbeabcbd4bec0fb11cd70a9e1d971d927bc263a691dc700f95aa2ffdaa"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.53/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fc156d305d906d16ed1f277f1defbd782f0569a32d9b22488ece18350811f6f4"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.53/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "385322fa3e70017561342b7512759df3d153661934ef7bcd977ea8c5f46e9071"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.53", shell_output("#{bin}/swapdex --version")
  end
end
