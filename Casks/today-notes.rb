cask "today-notes" do
  version "0.7.0"
  sha256 "5df415664e0d3cdd4222a184d167fb176e9870ad60f52f59cec7de98e1f74dcb"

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
