cask "lantern" do
  version "0.3.7"
  sha256 "f9f63a71c19afe9970e688503c9b8fa49b180cbec5c2c220d20b6a579c18455a"

  url "https://github.com/snacbot/lantern-releases/releases/download/mac-v#{version}/Lantern-#{version}.dmg"
  name "Lantern"
  desc "Control monitor brightness across computers on your local network"
  homepage "https://khaosstudio.com/lantern/"

  livecheck do
    url "https://raw.githubusercontent.com/snacbot/lantern-releases/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Lantern.app"

  zap trash: [
    "~/Library/Application Support/LightSync",
    "~/Library/Caches/com.lightsync.app",
    "~/Library/HTTPStorages/com.lightsync.app",
    "~/Library/Preferences/com.lightsync.app.plist",
    "~/Library/Saved Application State/com.lightsync.app.savedState",
  ]
end
