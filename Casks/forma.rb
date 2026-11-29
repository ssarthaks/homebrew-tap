cask "forma" do
  version "0.1.0"
  sha256 "1f3c9302e5ef082d8f7d3f34a0c6df141e1914a021e3becf5a451416d156b731"

  url "https://github.com/ssarthaks/forma-dmg/releases/download/v#{version}/Forma-#{version}.dmg"
  name "Forma"
  desc "Private, offline file converter for images, PDFs, audio and video"
  homepage "https://ssarthaks.github.io/forma-dmg/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Forma.app"

  uninstall quit: "com.sarthaklabs.forma"

  zap trash: [
    "~/Library/Application Support/Forma",
    "~/Library/Preferences/com.sarthaklabs.forma.plist",
    "~/Library/Saved Application State/com.sarthaklabs.forma.savedState",
  ]

  caveats <<~EOS
    Forma is ad-hoc signed without an Apple Developer ID certificate yet.
    macOS may block the first launch. To allow it, open
      System Settings → Privacy & Security
    and click "Open Anyway" next to the Forma message, then confirm.
    Only do this if you installed it from the official tap.
  EOS
end
