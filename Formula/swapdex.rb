class Swapdex < Formula
  desc "Switch between multiple Claude Code, Codex, Gemini, and Antigravity login accounts, locally and safely"
  homepage "https://github.com/youdie006/swapdex"
  version "0.167.55"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.55/swapdex-aarch64-apple-darwin.tar.gz"
      sha256 "43c4ebf234844f165eb560c00e8bb0288e3d1a32ab53af256986b9281508994a"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.55/swapdex-x86_64-apple-darwin.tar.gz"
      sha256 "1e6ddd22c07fa78313889c8958092aba49492a0d6589689c171b7cbf0520fca6"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.55/swapdex-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f8cc9b788b91ba28fb85224777c3237927627f545ab942783f586bea724d4097"
    else
      url "https://github.com/youdie006/swapdex/releases/download/v0.167.55/swapdex-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f5a0a275103baf6967ba282de4b6be1f611f4fcb97f2fb6d4fb6fdb70ff2e78d"
    end
  end
  def install
    bin.install "swapdex"
    generate_completions_from_executable(bin/"swapdex", "completions")
    (buildpath/"swapdex.1").write Utils.safe_popen_read(bin/"swapdex", "manpage")
    man1.install "swapdex.1"
  end
  test do
    assert_match "swapdex 0.167.55", shell_output("#{bin}/swapdex --version")
  end
end
