cask "synckey" do
  version "1.0.0"
  sha256 "9bb8e71ddd7c8ed634b034d2c427decda4f53ba1669623cbb654d9cfb968dd7b"

  url "https://github.com/ssarthaks/synckey-dmg/releases/download/v#{version}/SyncKey-#{version}.dmg"
  name "SyncKey"
  desc "Universal offline-first 2FA authenticator for the macOS menu bar with Liquid Glass UI"
  homepage "https://synckey.sarthaksharma.com.np/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
