# SpeakerNote

SpeakerNote 0.15.1 (26) is a Developer ID signed, Apple-notarized transcription app for Apple silicon and macOS 26 or later.

## Install

```sh
brew install ricemarine/tap/speakernote
```

Homebrew may ask you to trust the cask. No GitHub account is required. You can also [download the signed disk image](https://github.com/ricemarine/homebrew-tap/releases/download/v0.15.1-26/SpeakerNote-0.15.1-26-arm64.dmg).

## Upgrade

Finish any recording and quit SpeakerNote or Turnlog first. Both names use the same local library. Keep only one installed copy.

```sh
brew update && brew upgrade --cask ricemarine/tap/speakernote
```

## Review repeated mic lines

For an existing meeting, choose **Find mic duplicates…** below the transcript search field. Compare the mic and Mac lines, select the copies and choose **Hide selected**. This uses timed words and works even if you removed the audio. No meeting changes until you confirm.

For new recordings, leave **Recording settings → Audio cleanup → Hide matching mic duplicates** on. After Stop, SpeakerNote compares whole mic turns with Mac speech across transcript breaks and checks the sound on both tracks. Brief dropouts, extra Mac hesitations and short trailing fragments no longer have to break a match. Uncertain matches can still appear twice, especially with overlapping speech.

**Hide mic duplicates** in review controls Corrected, search, clipboard and Markdown in both versions. **Original** review shows all lines. No additional models, audio filters or Zoom permissions are needed. Live captions are unchanged.

## Local speech models

Apple Speech handles live captions and may need a language download. For enhanced final transcripts, choose **Download & Enable Parakeet Ultra** in Recording settings or use **Import pack…** with the [633 MB v2 pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.13.0-23/Parakeet-Ultra-v2.turnlogmodel). An existing verified installation still works.

The optional download contacts GitHub. The model pack includes [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra), based on NVIDIA Parakeet TDT 0.6B v3, [converted by Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), plus [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT.

Model pack SHA-256 is `fc00cb6ba3da75b241bcb6fb6c6010ba006a6a3c0c1a1334648566f08fb7c157`.

Record only with permission and on approved devices. Meeting files are local and unencrypted. Check names, duplicate matches and timestamps before sharing. Automated checks use public and synthetic material. Real Zoom behavior, hardware changes, permission prompts and disconnected operation still need manual verification.

## Uninstall

Quit SpeakerNote and run `brew uninstall --cask ricemarine/tap/speakernote`. Local meetings remain in `~/Library/Application Support/Turnlog`.
