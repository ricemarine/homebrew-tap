# Turnlog

Turnlog is a Mac menu bar app for local meeting transcription, speaker labels, timestamped review and Markdown export.

## Install with Homebrew

```sh
brew install ricemarine/tap/turnlog
```

Homebrew adds this tap automatically and verifies the disk image checksum. No GitHub account, GitHub CLI or server is required. Open **Turnlog** in Applications after installation.

- Requires an Apple silicon Mac with macOS 26 or later. The current build supports English (US). Apple speech assets may need a first-time download.
- Turnlog 0.5.0 build 9 is Developer ID signed and notarized by Apple. Use it only on approved devices and follow macOS security prompts.
- Record only with permission. Turnlog can capture the selected microphone and Mac audio from other applications. Transcripts and any retained audio are unencrypted files under `~/Library/Application Support/Turnlog`.

To install in your own Applications folder, use `brew install --cask --appdir="$HOME/Applications" ricemarine/tap/turnlog` instead. Keep only one installed copy.

For a manual install, download the DMG from the [latest release](https://github.com/ricemarine/homebrew-tap/releases/latest) and drag Turnlog into Applications.

## Update or remove

Quit Turnlog before upgrading. macOS may ask for recording permissions again after the change in signing identity.

```sh
brew update && brew upgrade --cask ricemarine/tap/turnlog
```

Remove the app with `brew uninstall --cask ricemarine/tap/turnlog`. The cask leaves your meetings in place.

## Credits

The app includes MIT-licensed code from Frigade's Yogurt. Speaker analysis uses Community-1 models converted to Core ML by Fluid Inference. Credit to pyannote, WeSpeaker, BUT Speech@FIT and Fluid Inference. Model conversions are distributed unchanged under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The app bundle includes the license texts, model card and attribution notices.
