class Frisk < Formula
  desc "Pre-clone Git quarantine, agent shell hooks, and MCP security gate in Rust"
  homepage "https://roothere.github.io/frisk/"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/roothere/frisk/releases/download/v0.3.0/frisk-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "5080305aef822d842797a1828451e2e29d1206abdced7ce82cd4290d1b846600"
    else
      url "https://github.com/roothere/frisk/releases/download/v0.3.0/frisk-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "a68aa0449886b8e491392f87091daf6ebe3490b1389257eb1fef37fd3ac142d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/roothere/frisk/releases/download/v0.3.0/frisk-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1a1912b3ff7aa9a2aab91b9cb3420b69c61cf951d19e9ddaec29abc7608d961"
    else
      url "https://github.com/roothere/frisk/releases/download/v0.3.0/frisk-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "05391bee01525bf66ca5c1b05d04f2e69195760664b4cf6c4c4aec64034c85a1"
    end
  end

  def install
    bin.install "frisk"
  end

  test do
    assert_match "frisk #{version}", shell_output("#{bin}/frisk --version")
  end
end