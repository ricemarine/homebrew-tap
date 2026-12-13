cask "turnlog" do
  version "0.5.0,8"
  sha256 "91f171ae6e8b86b7a6ac65f6e4f5ebc9ab7efc1a7aefbd062c12987a84dce8f3"

  url "https://github.com/ricemarine/homebrew-tap/releases/download/v#{version.csv.first}-#{version.csv.second}/Turnlog-#{version.csv.first}-#{version.csv.second}-arm64-local.dmg"
  name "Turnlog"
  desc "Local meeting transcription and speaker labels"
  homepage "https://github.com/ricemarine/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Turnlog.app"

  caveats <<~EOS
    Turnlog is ad hoc signed and unnotarized. macOS or organizational policy may block launch.
    Record only with permission. Uninstalling leaves local meetings in ~/Library/Application Support/Turnlog.
  EOS
end
