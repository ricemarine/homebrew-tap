cask "turnlog" do
  version "0.9.0,18"
  sha256 "f9848430c5cebff21ce1d4f408ddb82c18570b1ae23d9cd3f6dcc9d60f4287c5"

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
