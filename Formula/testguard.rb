class Testguard < Formula
  desc "Git-diff AST integrity gate that catches coding agents tampering with tests"
  homepage "https://github.com/SiluPanda/testguard"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/testguard/releases/download/v#{version}/testguard_v#{version}_darwin_arm64.tar.gz"
      sha256 "76264c3edbd376513ae396e92729c8cf973869ef8b97a5aa355c0af277d46881"
    else
      url "https://github.com/SiluPanda/testguard/releases/download/v#{version}/testguard_v#{version}_darwin_amd64.tar.gz"
      sha256 "e7a073ee4023bbc3135ab63a783a07b2389068fac2152abf4069bf03f20db805"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/testguard/releases/download/v#{version}/testguard_v#{version}_linux_arm64.tar.gz"
      sha256 "50b561890116cd1d81c58ff38155710a43312e0ec7e33c0a8ca7c79b8d19c2da"
    else
      url "https://github.com/SiluPanda/testguard/releases/download/v#{version}/testguard_v#{version}_linux_amd64.tar.gz"
      sha256 "630b1d3e324bb01f98d561f16c579802d3b30e0060d8d866a9efc2e9270f1088"
    end
  end

  def install
    bin.install "testguard"
  end

  test do
    assert_match "testguard #{version}", shell_output("#{bin}/testguard version")
  end
end
