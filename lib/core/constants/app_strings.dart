import '../../models/mood_type.dart';

/// Central copy — no user-facing string literals elsewhere in the app.
abstract final class AppStrings {
  AppStrings._();

  static const String appTitle = 'Mood Tracker';
  static const String appBarTitle = 'Mood Tracker';

  static const String screenTitle = 'Mood Tracker';
  static const String screenSubtitle =
      'A quick daily check-in, drawn by hand on canvas.';

  static const String pickerTitle = 'How are you feeling?';
  static const String pickerSubtitle = 'Tap a face to log your mood';

  static const String timelineTitle = 'Recent moods';
  static const String timelineHintEmpty =
      'Your last seven check-ins will appear here.';
  static const String timelineHintPopulated =
      'Tap an entry to replay its animation.';
  static const String timelineEmptyMessage =
      'No moods logged yet — pick a face above to start.';

  static const String moodHappy = 'Happy';
  static const String moodNeutral = 'Neutral';
  static const String moodSad = 'Sad';

  static const String timelineCountSeparator = '/';
  static const int timelineMaxEntries = 7;

  static const String dateFormatPattern = 'MMM d';
  static const String timeFormatPattern = 'h:mm a';

  static String moodLabel(MoodType mood) {
    switch (mood) {
      case MoodType.happy:
        return moodHappy;
      case MoodType.neutral:
        return moodNeutral;
      case MoodType.sad:
        return moodSad;
    }
  }

  static String logMoodSemantics(MoodType mood) =>
      'Log ${moodLabel(mood)} mood';

  static String timelineCountLabel(int current) =>
      '$current$timelineCountSeparator$timelineMaxEntries';
}
