class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://github.com/jmeyerowitz/callbluff"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.3/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "74f19581226f5c936e5a99865d92fc560003916f679458ba39459b9b8799953b"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.3/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "94b9bc2d6d2dfeb3cacd09e1ebf5878103bb2f957afcfc0f638041b590a45246"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.3/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "822ba22fb03236b017fd12b8a3e7914cd1c543752c83096e419156c2cae007a9"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.3/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7277818b53bd0f6e85db6d1afef1231ef4241f4858d75ce392c694f61dd94340"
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
