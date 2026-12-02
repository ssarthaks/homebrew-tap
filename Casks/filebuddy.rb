cask "filebuddy" do
  version "0.2.0"
  sha256 "41133d573d83965d8b00befa2e4a00799af936b5856f779105d1a04f81be2fde"

  url "https://github.com/ssarthaks/filebuddy-dmg/releases/download/v#{version}/FileBuddy-#{version}.dmg"
  name "FileBuddy"
  desc "Private, offline file converter for images, PDFs, audio and video"
  homepage "https://filebuddy.sarthaksharma.com.np/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "FileBuddy.app"

  uninstall quit: "com.sarthaklabs.filebuddy"

  zap trash: [
    "~/Library/Application Support/FileBuddy",
    "~/Library/Preferences/com.sarthaklabs.filebuddy.plist",
    "~/Library/Saved Application State/com.sarthaklabs.filebuddy.savedState",
  ]

  caveats <<~EOS
    FileBuddy is ad-hoc signed without an Apple Developer ID certificate yet.
    macOS may block the first launch. To allow it, open
      System Settings → Privacy & Security
    and click "Open Anyway" next to the FileBuddy message, then confirm.
    Only do this if you installed it from the official tap.
  EOS
end
