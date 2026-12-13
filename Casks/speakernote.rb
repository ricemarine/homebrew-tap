cask "speakernote" do
  version "0.9.1,19"
  sha256 "a6531563ea019213cd911dd08aae682503760883a43baa75911a88d74e2df953"

  url "https://github.com/ricemarine/homebrew-tap/releases/download/v#{version.csv.first}-#{version.csv.second}/SpeakerNote-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "SpeakerNote"
  desc "Local meeting transcription and speaker labels"
  homepage "https://github.com/ricemarine/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "SpeakerNote.app"

  caveats <<~EOS
    Record only with permission. Uninstalling leaves local meetings in ~/Library/Application Support/Turnlog.
  EOS
end
