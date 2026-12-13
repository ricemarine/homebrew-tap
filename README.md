# SpeakerNote

SpeakerNote 0.9.1 (19) is the new name for Turnlog. This Developer ID signed and Apple-notarized release requires Apple silicon and macOS 26 or later.

## Install

```sh
brew install ricemarine/tap/speakernote
```

Open SpeakerNote in Applications. Homebrew may ask you to trust the cask. No GitHub sign-in or server is required. Apple manages the English (US) speech assets and may need to download them.

## Upgrade from the public Turnlog tap

Finish recording and quit Turnlog first. SpeakerNote uses the same local meeting library, preferences and optional model pack. Keep one installed copy.

```sh
brew update && brew upgrade --cask ricemarine/tap/speakernote
```

## Changes

- Start a **New recording** from the sidebar or **Continue recording** beside the current meeting title.
- Click the meeting title to rename it. Edit notes below the title and manage bookmarks from **Bookmarks**. **Move to Trash** shows a count for multiple selections.
- Select a recording part to jump silently to its transcript. Use the play button beside a retained track to listen.
- Speaker detection runs automatically. Click anywhere on **Advanced speaker options** for optional pitch analysis and voice profile preparation. Both default off.

## Local speech models

Apple Speech handles live captions. In **Recording settings → Final transcript**, choose **Download & Enable Parakeet Ultra** to use the optional 653 MB pack after Stop and for imported files. An existing verified pack works without another download. For offline installation, use **Import pack…** with the [model pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.8.0-15/Parakeet-Ultra.turnlogmodel) hosted on the older Turnlog release. Download only the model file from that release.

The download contacts GitHub on request. Meeting audio and transcripts stay on this Mac unless you share them. The pack includes [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra) based on NVIDIA Parakeet TDT 0.6B v3, [converted by Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT and [LocalVQE](https://huggingface.co/FluidInference/localvqe-coreml) under Apache 2.0.

Model pack SHA-256 is `5bd2fe102842c3040e76301f2212f3a57e91e0068eb46f5fb0f3a72497b308ae`.

Record only with consent and on approved devices. Check speaker labels and timestamps, especially during overlaps. Automated tests use public and synthetic inputs. Physical device switching, permissions, real calls and disconnected operation still need manual verification.

## Uninstall

Quit SpeakerNote and run `brew uninstall --cask ricemarine/tap/speakernote`. Local meetings remain in `~/Library/Application Support/Turnlog`.
