cask "passbar" do
  version "1.0.4"
  sha256 "5d4335a31698cb5a8650a9ac21e57f872da7dce21004384b4868e01f21752eea"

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
    SyncKey 3.0 or later keeps passwords and 2FA codes, and brings your
    PassBar vault over. Export a backup in PassBar first.
    "brew uninstall --zap" deletes your PassBar vault.
      https://passbar.sarthaksharma.com.np/download

    PassBar is ad-hoc signed without an Apple Developer ID certificate yet.
    macOS may block the first launch. To allow it, open
      System Settings → Privacy & Security
    and click "Open Anyway" next to the PassBar message, then confirm.
    Only do this if you installed it from the official tap.
  EOS
end
