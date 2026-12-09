class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.49"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.49/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "b1263849cd077310c03926996c3ac831540a75d6c83169274cb84f23ab17c359"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.49/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "5001a155f698c3b14bc4546a4d6742b2a34dad00050b05226d49be0f33177b87"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.49/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aaf4bff61235f55453b1d4dd9359812313cf99c3d3aa4bc3ad8a7252b84642c1"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.49/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6dabd63bef17ccbdd875afc9315020b46b3393591060819dc673860bb425d5cb"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.49", shell_output("#{bin}/swapdex --version")
  end
end
