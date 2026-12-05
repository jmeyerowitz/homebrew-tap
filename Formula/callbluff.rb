class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://github.com/jmeyerowitz/callbluff"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.5/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "bee4f4b679f14d9238b53a95a4374e48218bc4381fc5848755454b7f7211b419"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.5/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "11e5b30777e976686b4e0e116766927c2e90376dd7dc44eb98d332e2027e8bfa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.5/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b11548957e26948a82ec3caa79e9d0850c077055cb93a99839ae9f009b272ae5"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.5/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1662fae25d22909624f3a8f30f7b2326e81ead74a5a65c394687fa60fdc57c06"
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
