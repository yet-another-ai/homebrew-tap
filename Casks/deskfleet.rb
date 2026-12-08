cask "deskfleet" do
  arch arm: "arm64", intel: "x64"

  version "0.30.1"
  sha256 arm:   "90b950da04621eb7011e606e60d603a43803c7b6cb571ed20a2bbd5d3bcb6a20",
         intel: "7b206a14c12cc981f082f6a3649dfff02ed845df12f21b8f9afe647af141c3ba"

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
