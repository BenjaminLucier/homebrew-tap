cask "incredible" do
  version "0.3.1"
  sha256 "9e0b7826a52725a0c0f049b74f8fa55b439524e5df4655c29349c6f16a65805c"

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
