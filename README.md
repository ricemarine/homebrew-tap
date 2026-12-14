# SpeakerNote

SpeakerNote 0.15.2 (27) is a Developer ID signed, Apple-notarized transcription app for Apple silicon and macOS 26 or later.

## Install

```sh
brew install ricemarine/tap/speakernote
```

Homebrew may ask you to trust the cask. No GitHub account is required. You can also [download the signed disk image](https://github.com/ricemarine/homebrew-tap/releases/download/v0.15.2-27/SpeakerNote-0.15.2-27-arm64.dmg).

## Upgrade

Finish any recording and quit SpeakerNote or Turnlog first. Both names use the same local library. Keep only one installed copy.

```sh
brew update && brew upgrade --cask ricemarine/tap/speakernote
```

## Long passages and speaker continuity

For new recordings, leave **Recording settings → Audio cleanup → Hide matching mic duplicates** on. After Stop, SpeakerNote aligns longer passages across repeated words, hesitations and different transcript breaks. Automatic hiding requires evidence from the audio.

For existing meetings, choose **Find mic duplicates…** below search. The count shows additional candidates found in the saved text, even without audio. Compare them, check for changes in meaning, select mic copies and choose **Hide selected**. Some wording differences are highlighted. Confirmation also turns on hiding for previous matches. **Original** review keeps every line. **Hide mic duplicates** controls Corrected, search, clipboard and Markdown.

Continuous speech from the same identified speaker can now stay under one timestamp range beyond a minute. For an unclear fragment of up to three seconds, use **Edit → Join previous** or **Join next** when offered, then **Save**. **Reset turn** clears the correction. Use grouped review to see combined speech. Speaker changes, pauses longer than 1.2 seconds and recording boundaries still break paragraphs.

Short echoes may remain visible and quiet interruptions may be missed. Check Original before sharing. No new models or permissions are needed.

## Local speech models

Apple Speech handles live captions and may need a language download. For enhanced final transcripts, choose **Download & Enable Parakeet Ultra** in Recording settings or use **Import pack…** with the [633 MB v2 pack](https://github.com/ricemarine/homebrew-tap/releases/download/v0.13.0-23/Parakeet-Ultra-v2.turnlogmodel). An existing verified installation still works.

The optional download contacts GitHub. The model pack includes [Moondream Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra), based on NVIDIA Parakeet TDT 0.6B v3, [converted by Fluid Inference](https://huggingface.co/FluidInference/parakeet-ultra-coreml) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), plus [Silero VAD](https://huggingface.co/FluidInference/silero-vad-coreml) under MIT.

Model pack SHA-256 is `fc00cb6ba3da75b241bcb6fb6c6010ba006a6a3c0c1a1334648566f08fb7c157`.

Record only with permission and on approved devices. Meeting files are local and unencrypted. Check names, duplicate matches and timestamps before sharing. Automated checks use public and synthetic material. Real Zoom behavior, hardware changes, permission prompts and disconnected operation still need manual verification.

## Uninstall

Quit SpeakerNote and run `brew uninstall --cask ricemarine/tap/speakernote`. Local meetings remain in `~/Library/Application Support/Turnlog`.
