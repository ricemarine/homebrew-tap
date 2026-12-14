cask "speakernote" do
  version "0.15.1,26"
  sha256 "ca7869419ff73f3d1634c4cda4844618854571ef86ba62fe5235ae412bf2a660"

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
