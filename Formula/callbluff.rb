class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://github.com/jmeyerowitz/callbluff"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.2/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "1db120d9756e43eff8499a562a004e21afd76608b493040bd380dabb53adb1e3"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.2/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "08fa3a858f3c648e6571bf7053789c5cbb24937ff279f86411cd81ebf123a89e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.2/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6d92f06804430ca54a4572e832f6a2641216d5e369b8c39d05f1d84df02d0e6"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.2/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c6fffc815652d8828cbf79847598d1636af4a336a95fb4382914592ab79aa97"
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
