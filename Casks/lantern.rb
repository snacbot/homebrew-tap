cask "lantern" do
  version "0.3.2"
  sha256 "c716c44b547b97599adb6f0be9827f922c8a720450e4afa4aa16e2bb2b707115"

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
