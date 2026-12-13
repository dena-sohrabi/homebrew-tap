cask "today-notes" do
  version "0.5.0"
  sha256 "11f62b24adcef9eb84bc376c31ff4032db70bf96b02bf7fc7fe97538c5eb0c16"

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
