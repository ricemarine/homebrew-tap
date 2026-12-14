# SpeakerNote

SpeakerNote 0.15.3 (28) is a Developer ID signed, Apple-notarized transcription app for Apple silicon and macOS 26 or later.

## Install

```sh
brew install ricemarine/tap/speakernote
```

Homebrew may ask you to trust the cask. No GitHub account is required. You can also [download the signed disk image](https://github.com/ricemarine/homebrew-tap/releases/download/v0.15.3-28/SpeakerNote-0.15.3-28-arm64.dmg).

## Upgrade

Finish any recording and quit SpeakerNote or Turnlog first. Both names use the same local library. Keep only one installed copy.

```sh
brew update && brew upgrade --cask ricemarine/tap/speakernote
```

## Fewer repeated lines after Stop

With **Recording settings → Audio cleanup → Hide matching mic duplicates** enabled, SpeakerNote can now match a repeated sentence when the final speaker labels put a word such as “not” on a separate unclear mic line. The surrounding lines must have the same mic speaker and each line needs acoustic support. Changing a linked line restores the group. A short spelling difference inside a longer passage can also qualify when the audio matches closely.

In a saved meeting, choose **Find mic duplicates…** below search. Compare the mic lines with Mac playback, then choose **Hide selected**. Related lines around a qualifier are selected together. This works with saved words and timestamps even if you deleted the audio. If you retained both tracks for every part, **Audio → Re-transcribe as a copy…** reruns the audio checks.

**Original** review keeps every line. **Hide mic duplicates** controls Corrected, search, clipboard and Markdown. Short echoes can remain and quiet interruptions can be missed. Check Original before sharing. No additional models or permissions are needed.

## Local speech models

Apple Speech handles live captions and may need a language download. For enhanced final transcripts, choose **Download & Enable Parakeet Ultra** in Recording settings or use **Import pack…** with the [633 MB v2 pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.13.0-23/Parakeet-Ultra-v2.turnlogmodel). An existing verified installation still works.

The optional download contacts GitHub. The model pack includes [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra), based on NVIDIA Parakeet TDT 0.6B v3, [converted by Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), plus [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT.

Model pack SHA-256 is `fc00cb6ba3da75b241bcb6fb6c6010ba006a6a3c0c1a1334648566f08fb7c157`.

Record only with permission and on approved devices. Meeting files are local and unencrypted. Check names, duplicate matches and timestamps before sharing. Automated checks use public and synthetic material. Real Zoom behavior, hardware changes, permission prompts and disconnected operation still need manual verification.

## Uninstall

Quit SpeakerNote and run `brew uninstall --cask ricemarine/tap/speakernote`. Local meetings remain in `~/Library/Application Support/Turnlog`.
