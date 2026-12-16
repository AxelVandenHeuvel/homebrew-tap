cask "speakez" do
  version "0.1.4"
  sha256 "219a10bba8366181d1dd1aea5e22755ff175150bab552ee875dd9083ea2fe3d4"

  url "https://github.com/AxelVandenHeuvel/speak-ez/releases/download/v#{version}/speakEZ.dmg"
  name "speakEZ"
  desc "On-device dictation with live typing and spoken corrections"
  homepage "https://axelvandenheuvel.github.io/speak-ez/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "speakEZ.app"

  zap trash: [
    "~/Library/Application Support/speakEZ",
    "~/Library/Preferences/dev.speakez.SpeakEz.plist",
  ]

  caveats <<~EOS
    Open speakEZ from Applications and follow the setup window.
    The speech model downloads once (about 1 GB).
    Hold Right Option to dictate. Use EZ in the menu bar to reopen Setup.
  EOS
end
