cask "deskfleet" do
  arch arm: "arm64", intel: "x64"

  version "0.31.0"
  sha256 arm:   "af0133b9a074c4d0d8078d31c120163888bbaf300bd55d670b09c8ad4c0e199f",
         intel: "507c31cf05a0629e4a84710951c545b793c142c3c37dc407152477c476384117"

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
