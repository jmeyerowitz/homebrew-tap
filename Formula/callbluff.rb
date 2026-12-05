class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://github.com/jmeyerowitz/callbluff"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.1/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "35c9c13fee2b2dd666f2f112b726753688c91e2eaf8fb4de5ce1e36b6487e9ec"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.1/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "e982fdafefe0b96b87dc7526983cad11e0cd7ffc86731db7c7e04e9ffb8b3799"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.1/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25a87dc70c927986334e70ff04a95c29bf1b7b11e002d3537e4c7a3c894a8587"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.1/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "90e49dff7dbeb76ed9ae301fb7bdedbfd6856087b15c72d86a1ffb7dfc9a5691"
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
