# SpeakerNote

SpeakerNote 0.15.0 (25) is a Developer ID signed, Apple-notarized transcription app for Apple silicon and macOS 26 or later.

## Install

```sh
brew install ricemarine/tap/speakernote
```

Homebrew may ask you to trust the cask. No GitHub account is required. You can also [download the signed disk image](https://github.com/ricemarine/homebrew-tap/releases/download/v0.15.0-25/SpeakerNote-0.15.0-25-arm64.dmg).

## Upgrade

Finish any recording and quit SpeakerNote or Turnlog first. Both names use the same local library. Keep only one installed copy.

```sh
brew update && brew upgrade --cask ricemarine/tap/speakernote
```

## Fewer duplicate lines when using speakers

Leave **Recording settings → Audio cleanup → Hide matching mic duplicates** on. After Stop, SpeakerNote compares the timing and loudness of both tracks, aligns phrases across transcript breaks and allows small recognition differences. A recurring pattern for the same mic voice can support a borderline match. SpeakerNote still checks each phrase separately.

- No new model, Zoom permission or audio filter is needed. Live drafts may still show both copies.
- **Hide mic duplicates** in a saved meeting is reversible. It affects the corrected transcript, search, copies and both Markdown exports. **Original** review shows every turn.
- Existing meetings are unchanged. To try the new analysis on a meeting with both tracks retained, select **Audio → Re-transcribe as a copy**.
- Some duplicates may remain with long or unstable playback delays, short replies or simultaneous speech. Check the original if words appear to be missing.

## Local speech models

Apple Speech handles live captions and may need a language download. For enhanced final transcripts, choose **Download & Enable Parakeet Ultra** in Recording settings or use **Import pack…** with the [633 MB v2 pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.13.0-23/Parakeet-Ultra-v2.turnlogmodel). An existing verified installation still works.

The optional download contacts GitHub. The model pack includes [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra), based on NVIDIA Parakeet TDT 0.6B v3, [converted by Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), plus [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT.

Model pack SHA-256 is `fc00cb6ba3da75b241bcb6fb6c6010ba006a6a3c0c1a1334648566f08fb7c157`.

Record only with permission and on approved devices. Meeting files are local and unencrypted. Check names, duplicate matches and timestamps before sharing. Automated checks use public and synthetic material. Real Zoom behavior, hardware changes, permission prompts and disconnected operation still need manual verification.

## Uninstall

Quit SpeakerNote and run `brew uninstall --cask ricemarine/tap/speakernote`. Local meetings remain in `~/Library/Application Support/Turnlog`.
