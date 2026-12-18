cask "speakez" do
  version "0.1.6"
  sha256 "2127437189670e91ebe1225d7efccc18fc49ce47b57888c9d99021e996888a11"

  url "https://github.com/AxelVandenHeuvel/speak-ez/releases/download/v#{version}/speakEZ.dmg"
  name "speakEZ"
  desc "On-device dictation with live typing and spoken corrections"
  homepage "https://speakez.live/"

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
