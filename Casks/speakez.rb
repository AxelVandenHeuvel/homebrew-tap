cask "speakez" do
  version "0.1.7"
  sha256 "000aa5f3d21bed4dfc0e1c3812e054ea688f4986ff79d893be88dfa50162986c"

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
