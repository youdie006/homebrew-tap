class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.58"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.58/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "f5bcb0ea37390979633a4cc73dc2e4fc7b49139d445e3ece804987a3e7472960"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.58/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "3d0e996f9b614ee3635b060b4ea524e6d04aa81429175d5e8fe6f505c55f8c2e"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.58/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ffa2063acb184a7812d83bdb6e2227459624c3c82224318666bf27779633e67"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.58/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "365e26cbf466c50ce5905eaf5ca17dc538c2c41ceab4ccfea0bec26977676c12"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.58", shell_output("#{bin}/swapdex --version")
  end
end
