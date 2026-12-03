cask "deskfleet" do
  arch arm: "arm64", intel: "x64"

  version "0.27.1"
  sha256 arm:   "495da987721734863367febceb861887de89553cc736a83b05b7d8ef3cc989a3",
         intel: "ac308cd67472d65a0cb6db0d4b2a5639546102a5da9c93daa0759dc804da90f1"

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
