cask "turnlog" do
  version "0.7.0,12"
  sha256 "77f0f34671519d1a1be90c728675eb3836b4284c020dd552af7bc9597de4ac6e"

  url "https://github.com/ricemarine/homebrew-tap/releases/download/v#{version.csv.first}-#{version.csv.second}/Turnlog-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "Turnlog"
  desc "Local meeting transcription and speaker labels"
  homepage "https://github.com/ricemarine/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Turnlog.app"

  caveats <<~EOS
    Record only with permission. Uninstalling leaves local meetings in ~/Library/Application Support/Turnlog.
  EOS
end
