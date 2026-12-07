class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.46"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.46/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "56d3bd250236b9cba1860a3f59cdfd42d6075486fbcdbbac7a7c8143b804e544"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.46/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "3d092ac7d2becd1a2d8fb1466d7bebe8dd8d407c755a39ab5415d55ca0afee86"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.46/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d85c384db6f6e5f09d80b99431360be292cc13a34eca9bdcdc3a32b3d63fd3c1"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.46/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17d0665d7e42f60c8f05a51e200a3a4fb22e9cef99e4f8d040be2a713b0a7de9"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.46", shell_output("#{bin}/swapdex --version")
  end
end
