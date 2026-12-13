# Turnlog

Turnlog is a Mac menu bar app for local meeting transcription, speaker labels, timestamped review and Markdown export.

## Install with Homebrew

```sh
brew install ricemarine/tap/turnlog
```

Homebrew adds this tap automatically and verifies the disk image checksum. No GitHub account, GitHub CLI or server is required. Open **Turnlog** in Applications after installation.

- Requires an Apple silicon Mac with macOS 26 or later. The current build supports English (US). Apple speech assets may need a first-time download.
- Turnlog 0.7.0 build 12 is Developer ID signed and notarized by Apple. Use it only on approved devices and follow macOS security prompts.
- Record only with permission. Turnlog can capture the selected microphone and Mac audio from other applications. Transcripts and any retained audio are unencrypted files under `~/Library/Application Support/Turnlog`.

To install in your own Applications folder, use `brew install --cask --appdir="$HOME/Applications" ricemarine/tap/turnlog` instead. Keep only one installed copy.

For a manual install, download the DMG from the [latest release](https://github.com/ricemarine/homebrew-tap/releases/latest) and drag Turnlog into Applications.

## During a meeting

- Use **Pause** and **Resume** to leave a break out of the recording. **Bookmark** or **⇧⌘B** saves the current recorded time.
- Before sharing your screen, close editors and file dialogs, then choose **Hide for screen sharing** from the eye icon or the menu bar. **⇧⌘H** works in the main window. This hides the app locally. Opening it again shows controls with meeting content covered until you confirm **Reveal**. Recording continues with its indicator. Share only the intended window. Other apps, exported files and frames already shared remain outside Turnlog's control.
- Search your meetings from the sidebar. Open **Recording settings → Vocabulary** for local spelling corrections. Optional mic noise and speaker echo reduction run after Stop.

## Speaker tracking

Live speaker numbers are provisional and specific to one audio source. They can change during final analysis. **Group turns** changes the review layout only. Choose **Show all** to inspect individual turns. Very brief or overlapping speech may be missed.

Open **Recording settings → Advanced speaker options** for experimental pitch and formant analysis or optional voice profiles. With permission, enable preparation for the next session and use **Voice profiles** within 15 minutes after Stop. **Remember** saves a name and voice template to the local Keychain. To remove a profile, use **Recording settings → Saved voices**. Removing a meeting or uninstalling the app does not remove saved voices. Suggestions require review and can be wrong.

## Update or remove

Quit Turnlog before upgrading. macOS may ask for recording permissions again after the change in signing identity.

```sh
brew update && brew upgrade --cask ricemarine/tap/turnlog
```

Remove the app with `brew uninstall --cask ricemarine/tap/turnlog`. The cask leaves your meetings in place.

## Credits

The app includes MIT-licensed code from Frigade's Yogurt. Speaker analysis uses Community-1 models converted to Core ML by Fluid Inference. Credit to pyannote, WeSpeaker, BUT Speech@FIT and Fluid Inference. Model conversions are distributed unchanged under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The app bundle includes the license texts, model card and attribution notices.
