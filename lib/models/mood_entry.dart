import 'mood_type.dart';

class MoodEntry {
  const MoodEntry({
    required this.id,
    required this.mood,
    required this.loggedAt,
  });

  final String id;
  final MoodType mood;
  final DateTime loggedAt;

  MoodEntry copyWith({
    String? id,
    MoodType? mood,
    DateTime? loggedAt,
  }) {
    return MoodEntry(
      id: id ?? this.id,
      mood: mood ?? this.mood,
      loggedAt: loggedAt ?? this.loggedAt,
    );
  }
}
