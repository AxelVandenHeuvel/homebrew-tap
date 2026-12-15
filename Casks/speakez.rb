cask "speakez" do
  version "0.1.3"
  sha256 "ec1a80e1d2f757a388d6e37127d3b84b64e2318e18d72100921e55720ea750fe"

  url "https://github.com/AxelVandenHeuvel/speak-ez/releases/download/v#{version}/speakEZ-#{version}.zip"
  name "speakEZ"
  desc "On-device dictation with live typing and spoken corrections"
  homepage "https://github.com/AxelVandenHeuvel/speak-ez"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "speakEZ.app"

  zap trash: [
    "~/Library/Application Support/speakEZ",
    "~/Library/Preferences/dev.speakez.SpeakEz.plist",
  ]

  caveats <<~EOS
    Open speakEZ from Applications and allow Microphone, Input Monitoring,
    and Accessibility. Choose "Relaunch speakEZ" from the menu bar.
    Once the speech model downloads (about 1 GB), hold Right Option to dictate.
  EOS
end
