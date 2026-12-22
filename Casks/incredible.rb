cask "incredible" do
  version "0.3.9"
  sha256 "a473a6d7ec51b024bff2bfef42f75bbf2055344fb47de0f9f52c9ce0ed07a6af"

  url "https://updates.incredible.tech/#{version}/incredible-#{version}-macos.dmg"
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
