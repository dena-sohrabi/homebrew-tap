cask "today-notes" do
  version "0.7.1"
  sha256 "97d7bbb786595b74c3001fcb82dcafb2915f02751aee0bb8aad5ed077b5e791e"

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
