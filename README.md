# Turnlog

Turnlog is a Mac menu bar app for local meeting transcription, speaker labels, timestamped review and Markdown export.

## Install with Homebrew

```sh
brew install ricemarine/tap/turnlog
```

Homebrew adds this tap automatically and verifies the disk image checksum. No GitHub account, GitHub CLI or server is required. Open **Turnlog** in Applications after installation.

- Requires an Apple silicon Mac with macOS 26 or later. The current build supports English (US). Apple speech assets may need a first-time download.
- Turnlog 0.9.0 build 18 is Developer ID signed and notarized by Apple. Use it only on approved devices and follow macOS security prompts.
- Record only with permission. Turnlog can capture the selected microphone and Mac audio from other applications. Transcripts and any retained audio are unencrypted files under `~/Library/Application Support/Turnlog`.

To install in your own Applications folder, use `brew install --cask --appdir="$HOME/Applications" ricemarine/tap/turnlog` instead. Keep only one installed copy.

For a manual install, download the DMG from the [latest release](https://github.com/ricemarine/homebrew-tap/releases/latest) and drag Turnlog into Applications.

## Continue a stopped meeting

Select a finished meeting in the sidebar and click **Continue recording**. To start a separate meeting instead, click **New recording**. While recording, the live view shows the meeting title. **Stop and finalize** processes only the new part. The combined transcript keeps the original title, date, notes, corrections, speaker edits and bookmarks. The timeline excludes the stopped interval. With older transcripts lacking audio and a saved duration, Turnlog uses the last known timestamp. You cannot recover speech from the break.

Each part uses the current sources, cleanup and audio retention settings. Enable **Keep local audio for replay** before recording any part you want to replay or use for future speaker matching. Earlier retained tracks stay intact. **Remove audio** applies to all parts. Re-transcribing a copy requires audio for every part. If a join fails, look for a separate recording in the sidebar. Use this version or newer when editing continued meetings.

With earlier audio available, Turnlog compares short voice samples on this Mac after Stop. It looks only within this meeting and the same audio source. Strong mutual matches reuse an earlier corrected speaker number and any name attached to it. The comparison saves no voice vectors. Similar voices, short samples and changing devices can cause mistakes. Live numbers are provisional. In **Review speakers**, choose a speaker, then **Same speaker as…** and compare before linking. **Undo merge** reverses a link. A link leaves original labels, individual overrides and timestamps intact.

Continuous speech from one speaker appears as a paragraph. Expand a paragraph with its turn count to edit individual turns, or choose **Show all** in **Group turns**. Speaker changes, overlaps, recording joins and gaps longer than 1.2 seconds break paragraphs. Corrected Markdown uses paragraphs. Original Markdown keeps individual turns.

## Optional Enhanced transcription

Click the sliders at the top of the sidebar to open **Recording settings**. Under **Final transcript**, click **Download & Enable Ultra**. Turnlog downloads 653 MB from GitHub inside the app, verifies all 29 files and selects **Enhanced · Ultra**. No browser, sign-in or manual import is needed. Progress and Cancel are available during download. Canceling discards partial data. A retry starts over. Apple remains available if setup fails.

The optional download starts only on request. GitHub sees the file request and network address. Turnlog sends no meeting data or stored credentials. For an offline install, choose **Import pack…** and select a previously saved [model pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.8.0-15/Parakeet-Ultra.turnlogmodel). An existing 0.8.0 pack works without downloading it again.

Choose **Standard** or **Enhanced** under **Final transcript**. Enhanced keeps live captions on Apple and runs Parakeet Ultra locally on saved tracks and imports. First use may take longer while macOS prepares the model. If the pack fails to load, or recognition fails or returns no words on a track, the app tries Apple and records a warning. The meeting shows the engine used per track. The trash button next to the quality selector moves the installed pack to macOS Trash.

- **Check words** filters the review to turns with low-confidence words. Orange hints use Ultra token scores, which can be wrong. Correcting or omitting a turn hides its original hints in Corrected view.
- **Possible gaps** shows stretches of likely speech without nearby words. With audio retained, select a timestamp to listen. Silero runs after recording. It never removes audio or changes word times.
- **Reduce mic noise** uses LocalVQE (beta) with Enhanced. Enable **Reduce speaker echo** too to use Mac playback as the reference. The extra processing runs after Stop on a temporary copy. Cleanup can soften speech. Both controls default off.

To compare results, enable **Keep local audio for replay** before recording. Open **Audio → Re-transcribe as a copy…** in the saved meeting and choose an engine. The new transcript includes notes and bookmarks. Audio, corrections and renamed speakers stay with the original. A new transcription can include speech omitted from a corrected transcript. Review before exporting.

The optional pack contains [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra), based on NVIDIA Parakeet TDT 0.6B v3, converted to Core ML by [Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml), distributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The pack also includes [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT and [LocalVQE](https://huggingface.co/FluidInference/localvqe-coreml) under Apache 2.0. No speech service account or server is needed.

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
