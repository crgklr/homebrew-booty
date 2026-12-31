# Written by Booty's release. What is changed here by hand is replaced by the next version.
cask "booty" do
  version "0.3.3"
  sha256 "738c14fbd3e392e649685fb2923385183081607fc9fa41fcb9654ecf305fc1ee"

  url "https://github.com/crgklr/booty/releases/download/v#{version}/Booty.dmg"
  name "Booty"
  desc "Put arcade games on an SD card for the Booty netboot system"
  homepage "https://github.com/crgklr/booty"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "Booty.app"

  zap trash: "~/Library/Caches/booty"

  caveats <<~CAVEATS
    Booty isn't signed by Apple yet. The first time you open it (and after
    each update), macOS says it couldn't verify it: click Done, open System
    Settings → Privacy & Security, and click Open Anyway next to Booty.
  CAVEATS
end
