class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.54"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.54/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "ca5d73be74bb60449a162169692d2087ceaa5f122156d3d11c9542d4d5ceafe8"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.54/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "4f9d67ed988380b773a32e322fcb9a3180f392e2b8734ffda8cc531df3196151"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.54/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10320a9289be52afed9851ac3f3a08626ec96c36b121abce3f9e6466ae79b08a"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.54/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "232d4df02bbfbc2f03e7e4f2173f0c0ff75ab60fa39236a56b6393d823c03872"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.54", shell_output("#{bin}/swapdex --version")
  end
end
