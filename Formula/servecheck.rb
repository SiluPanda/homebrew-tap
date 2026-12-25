class Servecheck < Formula
  desc "Conformance probe and offline GGUF/Jinja2 doctor for local LLM servers"
  homepage "https://github.com/SiluPanda/servecheck"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/servecheck/releases/download/v#{version}/servecheck_v#{version}_darwin_arm64.tar.gz"
      sha256 "a6e034a47046be7a34133d50aaafe5c06bdde6f6de825615e2fc7a66003436d7"
    else
      url "https://github.com/SiluPanda/servecheck/releases/download/v#{version}/servecheck_v#{version}_darwin_amd64.tar.gz"
      sha256 "517c737a10562f919ab72803a5d2835c3c347be37e26db7bff800366400a7fec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/servecheck/releases/download/v#{version}/servecheck_v#{version}_linux_arm64.tar.gz"
      sha256 "0d23dabca6c0f77abc9add230be88cf82608ecf29aea2ce77acd6c79bf6e8006"
    else
      url "https://github.com/SiluPanda/servecheck/releases/download/v#{version}/servecheck_v#{version}_linux_amd64.tar.gz"
      sha256 "100907fc88e7ef9994f71b987e3da016130e4c30505ab5af6149a97f5cddf54c"
    end
  end

  def install
    bin.install "servecheck"
  end

  test do
    assert_match "servecheck v#{version}", shell_output("#{bin}/servecheck version")
  end
end
