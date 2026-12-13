cask "today-notes" do
  version "0.7.2"
  sha256 "d3a36f224dbfad146193a36f6721f8fc0c7c0e78ba052c8d43c09e04748b9a8c"

  url "https://github.com/dena-sohrabi/Today/releases/download/v#{version}/Dawn.dmg"
  name "Dawn"
  desc "Native Markdown notebook with daily notes and tabs"
  homepage "https://github.com/dena-sohrabi/Today"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Dawn.app"

  zap trash: [
    "~/Library/Caches/app.starlight.notes",
    "~/Library/HTTPStorages/app.starlight.notes",
    "~/Library/Preferences/app.starlight.notes.plist",
  ]
end
