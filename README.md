# SpeakerNote

SpeakerNote 0.14.0 (24) is a Developer ID signed, Apple-notarized transcription app for Apple silicon and macOS 26 or later.

## Install

```sh
brew install ricemarine/tap/speakernote
```

Homebrew may ask you to trust the cask. No GitHub account is required. You can also [download the signed disk image](https://github.com/ricemarine/homebrew-tap/releases/download/v0.14.0-24/SpeakerNote-0.14.0-24-arm64.dmg).

## Upgrade

Finish any recording and quit SpeakerNote or Turnlog first. Both names use the same local library. Keep only one installed copy.

```sh
brew update && brew upgrade --cask ricemarine/tap/speakernote
```

## Zoom participant names

In **Recording settings → Speakers**, enable **Identify Zoom participants for the next recording**. With permission, open Participants in the English Zoom desktop app and click **Test Zoom Connection**. This one-time check reports tile and roster counts, self detection and mute state without recording or saving names.

- SpeakerNote checks participant rows and floating speaker indicators in addition to Zoom tiles. It accounts for delayed speaker indicators when matching remote speech.
- **Apply strong speaker matches after Stop** can name remote voices in the corrected transcript from repeated speaker indicators or a verified two-person roster. Review and undo matches in **Zoom names**.
- Longer calls can also produce suggestions from consistent mute patterns. Mute patterns or tile order alone require review.
- **Follow my Zoom mute** is separate and resets for every recording. Keep Zoom’s toolbar visible. An unclear state can silence your SpeakerNote mic track. Changes may lag. Check both apps separately before a private aside.

## Local speech models

Apple Speech handles live captions and may need a language download. For enhanced final transcripts, choose **Download & Enable Parakeet Ultra** in Recording settings or use **Import pack…** with the [633 MB v2 pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.13.0-23/Parakeet-Ultra-v2.turnlogmodel). An existing verified installation still works.

The optional download contacts GitHub. The model pack includes [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra), based on NVIDIA Parakeet TDT 0.6B v3, [converted by Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), plus [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT.

Model pack SHA-256 is `fc00cb6ba3da75b241bcb6fb6c6010ba006a6a3c0c1a1334648566f08fb7c157`.

Record only with permission and on approved devices. Meeting files are local and unencrypted. Check names, duplicate matches and timestamps before sharing. Automated checks use public and synthetic material. Real Zoom behavior, hardware changes, permission prompts and disconnected operation still need manual verification.

## Uninstall

Quit SpeakerNote and run `brew uninstall --cask ricemarine/tap/speakernote`. Local meetings remain in `~/Library/Application Support/Turnlog`.
