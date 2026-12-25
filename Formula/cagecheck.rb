class Cagecheck < Formula
  desc "Non-destructive escape and secret-leak probes for coding-agent sandboxes"
  homepage "https://github.com/SiluPanda/cagecheck"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/cagecheck/releases/download/v#{version}/cagecheck_v#{version}_darwin_arm64.tar.gz"
      sha256 "c0e5f1f26b5fa29fd2896f44fcee2a4204e0572729681b4303b8ec47c4f4f62d"
    else
      url "https://github.com/SiluPanda/cagecheck/releases/download/v#{version}/cagecheck_v#{version}_darwin_amd64.tar.gz"
      sha256 "28fe96e5452b645d4456991affabd9c8dd0cd4562060921d52e3d8f667deaf45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SiluPanda/cagecheck/releases/download/v#{version}/cagecheck_v#{version}_linux_arm64.tar.gz"
      sha256 "a71fdae4e864b07a5317d9bec5460e19bfe9f73486ea4a703b007861fc21cc2d"
    else
      url "https://github.com/SiluPanda/cagecheck/releases/download/v#{version}/cagecheck_v#{version}_linux_amd64.tar.gz"
      sha256 "dd50c04e6ca64ccf7e37c8e02d51e3243d7d6c36ca445801729040410b6027ec"
    end
  end

  def install
    bin.install "cagecheck"
    pkgshare.install "profiles/strict-seatbelt.sb" if File.exist?("profiles/strict-seatbelt.sb")
  end

  test do
    assert_match "cagecheck v#{version}", shell_output("#{bin}/cagecheck version")
  end
end
