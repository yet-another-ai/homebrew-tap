cask "deskfleet" do
  arch arm: "arm64", intel: "x64"

  version "0.34.1"
  sha256 arm:   "acbc68061cdc75595bb446f3ae8c4c39136d4c951893e9f9e2fdfb6d0270e6fc",
         intel: "7e3fad14a4e12f4df20fead95a78dd6acdcedf7e9e9e83b05205365c8b69e6f0"

  url "https://github.com/yet-another-ai/deskfleet/releases/download/v#{version}/deskfleet-#{version}-mac-#{arch}.dmg"
  name "DeskFleet"
  desc "Manage a team's AI agents and working environments across machines"
  homepage "https://www.deskfleet.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "DeskFleet.app"
end
