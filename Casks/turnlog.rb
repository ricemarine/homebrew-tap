cask "turnlog" do
  version "0.8.0,15"
  sha256 "51fe2f46c2111441efab550c7f01fc8da110b6c1be5a75631b05995025944b54"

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
