cask "today-notes" do
  version "0.6.0"
  sha256 "42acce01c9576bb134bfa3c51c1e1530be923d4f7c0887eb3462db3d98764946"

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
