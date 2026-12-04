cask "starlight" do
  version "0.2.0"
  sha256 "b47bff221890d78ebf2d94de18ffed708b4ea9e6f04a7dfd66db29219ba126aa"

  url "https://github.com/dena-sohrabi/Starlight/releases/download/v#{version}/Starlight.dmg"
  name "Starlight"
  desc "Native Markdown notebook with daily notes and tabs"
  homepage "https://github.com/dena-sohrabi/Starlight"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Starlight.app"

  zap trash: [
    "~/Library/Caches/app.starlight.notes",
    "~/Library/HTTPStorages/app.starlight.notes",
    "~/Library/Preferences/app.starlight.notes.plist",
  ]
end
