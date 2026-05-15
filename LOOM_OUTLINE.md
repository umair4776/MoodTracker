# Loom recording outline (&lt; 5 minutes)

Use this script when recording your submission video.

## 1. App demo (30 sec)

- Log happy, neutral, and sad moods.
- Scroll the horizontal timeline (up to 7 entries).
- Tap a past entry to replay the elastic bounce animation.

## 2. State management (1–2 min)

Open `lib/providers/mood_tracker_provider.dart` and `lib/app.dart`.

- **Provider + ChangeNotifier**: `MoodTrackerApp` registers `MoodTrackerProvider` at the root.
- **Single source of truth**: `_entries` list (newest first, capped at 7).
- **Actions**: `logMood()` inserts and sets `_animatingEntryId`; `replayEntryAnimation()` re-triggers animation; `clearAnimation()` resets after the timeline controller completes.
- **UI**: widgets use `context.watch<MoodTrackerProvider>()` and `context.read` for one-off actions.

## 3. CustomPainter faces (1–2 min)

Open `lib/painters/mood_face_painter.dart`.

- Face: `drawCircle` for head and eyes.
- Eyebrows: `drawArc` (happy/sad curves) vs `drawLine` (neutral).
- Mouth: `drawArc` smile/frown vs straight `drawLine` for neutral.
- Sad: extra `drawPath` tear with quadratic beziers.
- `MoodFace` widget wraps `CustomPaint`; `shouldRepaint` compares mood and highlight.

## 4. One improvement with more time (30 sec)

Examples you can mention:

- Persist entries (`shared_preferences` / IndexedDB on web).
- Mood statistics chart (weekly averages).
- Separate `AnimationController` per timeline card for overlapping animations.
- Accessibility: larger tap targets, screen reader labels (partially started with `Semantics` on picker).
