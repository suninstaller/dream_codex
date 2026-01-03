# Dream Codex

## Overview
Dream Codex is a Flutter MVP for dual-alarm dream logging. It supports a 3AM
re-entry alarm and a morning wake alarm, each with a dedicated screen for voice
recording and a simple vault for playback.

## Setup
1) Install Flutter and create the project shell:
   - `flutter create dream_codex --org com.dreamcodex`
2) Replace `pubspec.yaml` with the provided one from this repo.
3) Add assets:
   - `assets/audio/` with `delta_432.mp3`, `theta_528.mp3`, `crown_963.mp3`
   - `assets/images/` with `glyph_1.png` through `glyph_16.png`
4) Fetch dependencies:
   - `flutter pub get`
5) Generate Hive adapter code:
   - `flutter pub run build_runner build --delete-conflicting-outputs`
6) Platform setup:
   - Android: add alarm/notification permissions in
     `android/app/src/main/AndroidManifest.xml`
   - iOS: enable notifications/background modes per the `alarm` package docs
7) Run on device or emulator:
   - `flutter run`

## Features
- Dual alarms with custom screens (3AM re-entry and wake)
- One-tap voice recording and playback
- Glyph selection (manual or random)
- Local storage of entries and settings via Hive
- Tone preview and looping return-to-sleep playback

## Assets
- Audio tones (MP3): `assets/audio/`
- Glyph images (PNG placeholders): `assets/images/`
