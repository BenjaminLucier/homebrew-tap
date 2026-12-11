cask "incredible" do
  version "0.2.3"
  sha256 "250cfaa1574ccfe0aba3bdea840fbf3f01f287064b1445c11427c132326326ee"

  url "https://updates.useincredible.com/#{version}/incredible-#{version}-macos.dmg"
  name "Incredible"
  desc "Personal everything app: notes, tables, goals, fitness, flashcards and AI chat"
  homepage "https://useincredible.com/"

  livecheck do
    url "https://updates.useincredible.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # The app updates itself.
  auto_updates true
  depends_on macos: :monterey

  app "Incredible.app"

  zap trash: [
    "~/Library/Application Support/com.useincredible.desktop",
    "~/Library/Caches/com.useincredible.desktop",
    "~/Library/Logs/com.useincredible.desktop",
    "~/Library/Preferences/com.useincredible.desktop.plist",
    "~/Library/Saved Application State/com.useincredible.desktop.savedState",
    "~/Library/WebKit/com.useincredible.desktop",
  ]
end
