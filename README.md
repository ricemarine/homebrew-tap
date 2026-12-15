# SpeakerNote

SpeakerNote 0.15.5 (30) is a Developer ID signed, Apple-notarized transcription app for Apple silicon and macOS 26 or later.

## Install

```sh
brew install ricemarine/tap/speakernote
```

Homebrew may ask you to trust the cask. No GitHub account is required. You can also [download the signed disk image](https://github.com/ricemarine/homebrew-tap/releases/download/v0.15.5-30/SpeakerNote-0.15.5-30-arm64.dmg).

## Upgrade

Finish any recording and quit SpeakerNote or Turnlog first. Both names use the same local library. Keep only one installed copy.

```sh
brew update && brew upgrade --cask ricemarine/tap/speakernote
```

## Opening mic echoes

SpeakerNote now checks for small differences in capture timing when the microphone track starts ahead of Mac playback. Shared vocabulary corrections can keep a confirmed match hidden when one track includes extra words at either end. The Mac words remain visible.

In **Corrected**, use **Hide as echo** on an unconfirmed warning only after checking that the mic line repeats the Mac. This hides the line from Corrected, search, both clipboard versions and Markdown. Open **Original** and choose **Restore mic line** to undo a manual hide. The **Hide mic duplicates** switch controls automatic and manual matches for that meeting.

For earlier meetings, **Find mic duplicates…** compares saved words and times. If you kept both tracks for every part, **Audio → Re-transcribe as a copy…** reruns the audio checks in a separate copy.

Short echoes can remain and quiet interruptions can be missed. Review the original before sharing. No new permissions or models are required.

## Local speech models

Apple Speech handles live captions and may need a language download. For enhanced final transcripts, choose **Download & Enable Parakeet Ultra** in Recording settings or use **Import pack…** with the [633 MB v2 pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.13.0-23/Parakeet-Ultra-v2.turnlogmodel). An existing verified installation still works.

The optional download contacts GitHub. The model pack includes [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra), based on NVIDIA Parakeet TDT 0.6B v3, [converted by Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), plus [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT.

Model pack SHA-256 is `fc00cb6ba3da75b241bcb6fb6c6010ba006a6a3c0c1a1334648566f08fb7c157`.

Record only with permission and on approved devices. Meeting files are local and unencrypted. Check names, duplicate matches and timestamps before sharing. Automated checks use public and synthetic material. Real Zoom behavior, hardware changes, permission prompts and disconnected operation still need manual verification.

## Uninstall

Quit SpeakerNote and run `brew uninstall --cask ricemarine/tap/speakernote`. Local meetings remain in `~/Library/Application Support/Turnlog`.
