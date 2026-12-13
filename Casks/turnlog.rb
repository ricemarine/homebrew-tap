cask "turnlog" do
  version "0.8.1,17"
  sha256 "b8f0a4a481c049d4c1579e4caf5f51b6b2b117af47819a7f12f691a6a29cbf1f"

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
