cask "speakernote" do
  version "0.15.4,29"
  sha256 "daa7f660228c23550afbc3cd7721b9ddbe5ca05918a8c6b73d45fb05bd5f7530"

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
