class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.51"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.51/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "ffe33101a2079952c711f70915c2d3883df1515702d39ad50c7e513e4ba8abbe"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.51/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "b6fc27021dc803da4e12511e9859f91c7a8acf1f7b8790882c6aa442e747355b"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.51/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a0078a71edf9204eb6964d1d9fb9c9167bcf1dfdc10c3e29993820a51f95430"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.51/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ae749cc5d809c79d555bc2d87f9ae551754d77f6e6fb0e4f358d1fc83c1aa64"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.51", shell_output("#{bin}/swapdex --version")
  end
end
