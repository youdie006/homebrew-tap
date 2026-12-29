class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.61"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.61/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "dee4fab476f3c2ec9603e18271156fdd050f6527681e72650cef40fb1c22b2fc"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.61/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "d4259d9545f6bbf2388d288fe29277022a303e107435cc0c947bf00a459ed081"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.61/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b40af71971b37093720f994a94a4498b72fea81f5614ca10640dc08cb1138a52"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.61/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "104d8f83e1e8c74db72b7f74e90471481efceb5d98e9f8b01200754bb279990d"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.61", shell_output("#{bin}/swapdex --version")
  end
end
