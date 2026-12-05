class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://github.com/jmeyerowitz/callbluff"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.0/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "e7d5d3f975c6b984e6b242e9743064ce052e9a21b4825a10e10a3ea978c4004e"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.0/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "d467fd738ee50524f0938c319d2fa9c2dc9ae061b4896f3879828560d77afb8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.0/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8eee0558c6ece92138da929c2311af77a8bf68afb665e46834ae3a765a59bb90"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.0/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03035103efeadd51a3028034a08354161dcdbfd192edd9cdcebe7605b16d3899"
    end
  end

  def install
    bin.install "callbluff"
  end

  test do
    assert_match "callbluff", shell_output("#{bin}/callbluff --version")
    assert_match "assertion-weakened", shell_output("#{bin}/callbluff rules")
  end
end
