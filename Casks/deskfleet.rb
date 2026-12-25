cask "deskfleet" do
  arch arm: "arm64", intel: "x64"

  version "0.38.0"
  sha256 arm:   "d70a256c7f1abdec0d3df06c5470f2181bc051dadeb4fe42b9c518ade3567aec",
         intel: "0c479e2d8d31ec58bad17f3fe37c0bfbc004fd3a07fa8a166e77977d29c02e39"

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
