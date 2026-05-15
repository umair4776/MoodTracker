# Mood Tracker (Flutter Web Assessment)

A single-screen Flutter web mood tracker. Tap a hand-drawn face to log how you feel, browse your last seven entries in a horizontal timeline, and tap any entry to replay its bounce animation.

## Features

- **CustomPainter faces** — Happy, neutral, and sad expressions built with `drawCircle`, `drawArc`, `drawLine`, and `drawPath` (no images, emoji, or icon fonts).
- **Timeline** — Horizontal scroll of the seven most recent entries, each showing date, time, drawn face, and mood accent color.
- **Animations** — Elastic scale/bounce when logging or tapping a past entry.
- **State management** — [flutter_bloc](https://pub.dev/packages/flutter_bloc) `Cubit` (`MoodTrackerCubit` + `MoodTrackerState`).
- **Constants** — `AppColors`, `AppSpacing`, `AppSizes`, `AppStrings` (no hardcoded UI values in widgets).

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

**iOS simulator error?** See [docs/IOS_SIMULATOR_FIX.md](docs/IOS_SIMULATOR_FIX.md) (`AssetCatalogSimulatorAgent` is an Xcode/simulator issue, not app code).

## Build for web

```bash
flutter build web --release
```

Output is in `build/web`.

## Deploy

### Vercel

1. Push this repo to GitHub.
2. Import the project in [Vercel](https://vercel.com).
3. Use the included `vercel.json` (or set build command to `flutter build web --release` and output directory to `build/web` with Flutter available in the build environment).

### Firebase Hosting

```bash
flutter build web --release
firebase login
firebase use --add   # select your project, update .firebaserc
firebase deploy --only hosting
```

## Project structure

```
lib/
  main.dart
  app.dart
  models/          # MoodType, MoodEntry
  painters/        # MoodFacePainter (CustomPainter)
  core/constants/  # AppColors, AppSpacing, AppSizes, AppStrings
  cubit/           # MoodTrackerCubit + MoodTrackerState
  screens/         # MoodTrackerScreen
  widgets/         # MoodPicker, MoodTimeline, MoodFace
```

## Loom walkthrough (for submission)

When recording your Loom (&lt; 5 min), cover:

1. **State management** — `MoodTrackerCubit` holds entries (max 7), exposes `logMood`, `replayEntryAnimation`, and `clearAnimation`; UI uses `BlocProvider` / `BlocConsumer`.
2. **CustomPainter** — `lib/painters/mood_face_painter.dart` — how each mood varies eyebrows, mouth arcs, and the sad tear path.
3. **One improvement** — e.g. persist entries with `shared_preferences` or Hive, add weekly insights chart, or extract animation into a dedicated controller per card.

## License

Assessment submission — use as needed for evaluation.
