cask "speakernote" do
  version "0.13.0,23"
  sha256 "e8b4626e53ac2a7590d5becce2fa3dd4f619cd3aaf8de7162c8384bf6f2f0a4e"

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
