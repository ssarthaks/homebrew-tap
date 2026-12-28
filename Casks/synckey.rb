cask "synckey" do
  version "2.0.0"
  sha256 "33f103196f41b9b1dd29adf4b352e5b01dedc6eed26e4e4c5126023acffb9dba"

  url "https://github.com/ssarthaks/synckey-dmg/releases/download/v#{version}/SyncKey-#{version}.dmg"
  name "SyncKey"
  desc "Universal offline-first 2FA authenticator for the macOS menu bar with Liquid Glass UI"
  homepage "https://synckey.sarthaksharma.com.np/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # SyncKey installs its own updates (Settings → General → About & Updates).
  auto_updates true
  depends_on macos: :sonoma

  app "SyncKey.app"

  uninstall quit: "com.synckey.app"

  zap trash: [
    "~/Library/Application Support/AuthBar",
    "~/Library/Preferences/com.synckey.app.plist",
  ]

  caveats <<~EOS
    SyncKey is ad-hoc signed without an Apple Developer ID certificate yet.
    macOS may block the first launch. To allow it, open
      System Settings → Privacy & Security
    and click "Open Anyway" next to the SyncKey message, then confirm.
    Only do this if you installed it from the official tap.
  EOS
end
