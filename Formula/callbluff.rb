class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://github.com/jmeyerowitz/callbluff"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.4/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "c542f5987f19b13cee02a44720df6910a7da3bccf40f7523cf3c9c3f222af14d"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.4/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "0b6208aadb787e78887f3a72119382d9cb9c0bd7952b54aae2013cfd613d0835"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.4/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3b50c04fb245bcd8e3c5f1f29ec9a5746f656ccc0932f2a0159458b2405346f"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.4/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "056d499943a4387454dc29fbd2acdb60b6a771414c5585f2691814e299f3f008"
    end
  end

  def install
    bin.install "callbluff"
  end

  def caveats
    <<~EOS
      Run `callbluff setup` once to automatically connect callbluff to
      Antigravity, Claude Code, Cursor, OpenAI Codex, and Gemini CLI.
    EOS
  end

  test do
    assert_match "callbluff", shell_output("#{bin}/callbluff --version")
    assert_match "assertion-weakened", shell_output("#{bin}/callbluff rules")
  end
end
