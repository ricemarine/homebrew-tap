cask "speakernote" do
  version "0.14.0,24"
  sha256 "ba9fdd35d214f34f1eebf9c55a4a3e347c300980952fa05d7e15c078f4f040c2"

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
