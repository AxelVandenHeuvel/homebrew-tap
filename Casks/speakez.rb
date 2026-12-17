cask "speakez" do
  version "0.1.5"
  sha256 "3637745e5e25be13231fbca59c033eb0e75056d667f263ecb521cde77aa16c6c"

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
