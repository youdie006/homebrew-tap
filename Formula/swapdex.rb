class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.52"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.52/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "a1e22027127f77639c8e4cba16cdeb0f46b6d49cb973cdd5519023ff2c785d55"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.52/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "f22387d8f16112bb2314ea001d79c3d961692bcb5e9ccbcc88f3d04f441eb3b9"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.52/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29e4be454deeaf3c57507fe5f16aad320cf48dff2635e945d929011889929aa5"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.52/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c0cad77935c272afb4d42fee6d2141b05be0cb288ba10ef73e2cd3eba853559"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.52", shell_output("#{bin}/swapdex --version")
  end
end
