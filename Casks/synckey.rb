cask "synckey" do
  version "3.1.0"
  sha256 "73bd050baf55b0b99f1dc0ed4e2d98abbc085bfb527c1ca2a55f849320f92374"

  url "https://github.com/ssarthaks/synckey-dmg/releases/download/v#{version}/SyncKey-#{version}.dmg"
  name "SyncKey"
  desc "Offline 2FA authenticator and password manager for the menu bar"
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
    "brew uninstall --zap" deletes your 2FA codes and your passwords.
    Save a backup in SyncKey first.

    SyncKey is ad-hoc signed without an Apple Developer ID certificate yet.
    macOS may block the first launch. To allow it, open
      System Settings → Privacy & Security
    and click "Open Anyway" next to the SyncKey message, then confirm.
    Only do this if you installed it from the official tap.
  EOS
end
