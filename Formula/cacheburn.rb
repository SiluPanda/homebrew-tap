class Cacheburn < Formula
  desc "See why your Claude Code and Codex prompt cache keeps busting, in dollars"
  homepage "https://github.com/SiluPanda/cacheburn"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/cacheburn/releases/download/v#{version}/cacheburn_v#{version}_darwin_arm64.tar.gz"
      sha256 "ed0de0ca4428ab4c7e350527542fb8f407e8028f08318d53a9058c606fcb6cf8"
    else
      url "https://github.com/SiluPanda/cacheburn/releases/download/v#{version}/cacheburn_v#{version}_darwin_amd64.tar.gz"
      sha256 "805df5959bb948c028c50e1cbd95a636ab55a3fdb7f9050115b688bd811491e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/cacheburn/releases/download/v#{version}/cacheburn_v#{version}_linux_arm64.tar.gz"
      sha256 "957affdfe00b6696fcb349e40269114aacdd710fdaf875f0fb0180fb1bedfbac"
    else
      url "https://github.com/SiluPanda/cacheburn/releases/download/v#{version}/cacheburn_v#{version}_linux_amd64.tar.gz"
      sha256 "9a022b71fe1a66626fce446a6b9ba3870af12a0c787a3626b7bc08ea34543125"
    end
  end

  def install
    bin.install "cacheburn"
  end

  test do
    assert_match "cacheburn v#{version}", shell_output("#{bin}/cacheburn version")
  end
end
