cask "lantern" do
  version "3.16.3"
  sha256 "a962f34b9abe809008f5330fd773c634f854b867b1979fa1795e1c72148168e0"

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
