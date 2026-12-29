cask "passbar" do
  version "1.0.3"
  sha256 "adde3f5fcd07e668367295498e69193c46989ca8b7f290511172fb0c0cafdaa6"

  url "https://github.com/ssarthaks/passbar-dmg/releases/download/v#{version}/PassBar-#{version}.dmg"
  name "PassBar"
  desc "Offline-first, locally encrypted macOS menu bar password manager with Liquid Glass UI"
  homepage "https://passbar.sarthaksharma.com.np/"

  livecheck do
    url :url
    strategy :github_latest
  end

  deprecate! date: "2026-12-29", because: "is no longer in production", replacement_cask: "ssarthaks/tap/synckey"

  depends_on macos: :sonoma

  app "PassBar.app"

  uninstall quit: "com.passbar.app"

  zap trash: [
    "~/Library/Application Support/PassBar",
    "~/Library/Preferences/com.passbar.app.plist",
  ]

  caveats <<~EOS
    PassBar is no longer in production. Please use SyncKey instead.
    SyncKey keeps 2FA codes. It has no passwords yet and can't open PassBar
    vaults, so if you already use PassBar, keep it and export a backup.
    "brew uninstall --zap" deletes your PassBar vault.
      https://passbar.sarthaksharma.com.np/download

    PassBar is ad-hoc signed without an Apple Developer ID certificate yet.
    macOS may block the first launch. To allow it, open
      System Settings → Privacy & Security
    and click "Open Anyway" next to the PassBar message, then confirm.
    Only do this if you installed it from the official tap.
  EOS
end
