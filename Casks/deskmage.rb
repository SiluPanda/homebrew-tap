cask "deskmage" do
  version "0.1.1"
  sha256 "c43a8d7784e39fd03b62e9f69dc90e4009875c5a5e94b96721f88ec91665cb7a"

  url "https://github.com/SiluPanda/deskmage/releases/download/v#{version}/Deskmage-#{version}.dmg",
      verified: "github.com/SiluPanda/deskmage/"
  name "Deskmage"
  desc "Local Rust runtime for computer-use agents with a code-enforced safety firewall"
  homepage "https://silupanda.github.io/deskmage/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Deskmage.app"
  binary "#{appdir}/Deskmage.app/Contents/MacOS/Deskmage", target: "deskmage"

  zap trash: [
    "~/Library/Application Support/deskmage",
    "~/Library/Caches/deskmage",
    "~/Library/Preferences/com.silupanda.deskmage.plist",
  ]

  caveats <<~EOS
    Deskmage v#{version} is currently ad-hoc signed (not Apple notarized).
    If macOS Gatekeeper blocks launch, run:
      brew reinstall --cask --no-quarantine SiluPanda/tap/deskmage
    To try the engine offline with zero OS permissions or API keys:
      deskmage demo
  EOS
end
