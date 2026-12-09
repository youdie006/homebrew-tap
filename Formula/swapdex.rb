class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.50"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.50/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "094e3e0dc3129e9f71c036b3d8d4e4ee9fb59ed670f17f8b2b4d18c037074424"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.50/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "a1f6e7f38fd2beb1efc7483356f3295f9a16ea59651470965c1ec5111fd12324"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.50/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44d024eec18f3191df7ae55eec6906ba50dffb98275e537c95098a568b6dff34"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.50/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb0de5d6340a5e633654e5b4f33957e05c90b28ad7872175aff7645d0356656c"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.50", shell_output("#{bin}/swapdex --version")
  end
end
