cask "deskfleet" do
  arch arm: "arm64", intel: "x64"

  version "0.40.0"
  sha256 arm:   "8a5b74a76c66050bf88a5b93f97f997a6dd6e36d80b1c4132b76188a0e5359bc",
         intel: "ac65d069921a9bd361b91bd380fc0a06848ff2ede59a09eb1d46dd032a12fea4"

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
