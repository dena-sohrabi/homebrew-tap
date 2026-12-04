cask "today-notes" do
  version "0.3.0"
  sha256 "14bb318182ce7632bbeef7aa1aeb6a062e0217962cda95ab0f28ce7d0147b0d4"

  url "https://github.com/dena-sohrabi/Today/releases/download/v#{version}/Today.dmg"
  name "Today"
  desc "Native Markdown notebook with daily notes and tabs"
  homepage "https://github.com/dena-sohrabi/Today"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Today Notes.app"

  zap trash: [
    "~/Library/Caches/app.starlight.notes",
    "~/Library/HTTPStorages/app.starlight.notes",
    "~/Library/Preferences/app.starlight.notes.plist",
  ]
end
