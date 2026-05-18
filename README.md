# Mood Tracker (Flutter Web)

Single-screen Flutter web app to log mood entries with custom drawn faces.

## Features

- Tap to log one of three moods: Happy, Neutral, Sad.
- CustomPainter mood faces rendered directly on canvas primitives.
- Horizontal timeline with the latest 7 entries.
- Each entry shows date, painted mood face, and matching mood accent color.
- Tap any past entry to replay a brief animation.
- Browser local persistence using shared_preferences (web local storage backend).

## Tech Notes

- Flutter 3.x web app.
- Mood faces are drawn with CustomPainter only.
- Timeline data is truncated to most recent 7 entries.

## Run Locally

1. Install Flutter and enable web support.
2. Install dependencies:

```bash
flutter pub get
```

3. Run in browser:

```bash
flutter run -d chrome
```

## Validate

```bash
dart format lib test
flutter analyze
flutter test
flutter build web --release
```

## Deploy To Vercel

This repository includes:

- `vercel.json`
- `vercel-build.sh`

The build script installs Flutter in the Vercel build environment (if missing),
then runs `flutter build web --release` and outputs to `build/web`.

### CLI Deploy

```bash
npm i -g vercel
vercel login
vercel
vercel --prod
```

When prompted in the first `vercel` run:

- Set framework preset to `Other`.
- Use project root as the current repository root.
- Confirm output directory as `build/web`.

## Deliverables To Share

- Public GitHub repository URL.
- Live Vercel deployment URL.
