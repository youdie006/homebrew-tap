class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.59"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.59/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "45b0e3ca96c9393cf6ae430cfd7446adafefc6a588990171c8b26e54f28aac01"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.59/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "a95b89c485eb220aa38bc42d09cdfb82e4afd050b982804c2d92215670df5108"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.59/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a64a149a5c206db6d1f0ee9c2e97242e548efaba7093f6563d560da23d1ba63a"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.59/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ada5111aae9ec9d2c20eecdb1942a1a175de6cd8adc8a5fddad072a3bf6bb77"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.59", shell_output("#{bin}/swapdex --version")
  end
end
