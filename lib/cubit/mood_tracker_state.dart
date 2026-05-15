import 'package:equatable/equatable.dart';

import '../core/constants/app_strings.dart';
import '../models/mood_entry.dart';

class MoodTrackerState extends Equatable {
  const MoodTrackerState({
    this.entries = const [],
    this.animatingEntryId,
  });

  static const int maxEntries = AppStrings.timelineMaxEntries;

  final List<MoodEntry> entries;
  final String? animatingEntryId;

  MoodTrackerState copyWith({
    List<MoodEntry>? entries,
    String? animatingEntryId,
    bool clearAnimatingEntryId = false,
  }) {
    return MoodTrackerState(
      entries: entries ?? this.entries,
      animatingEntryId: clearAnimatingEntryId
          ? null
          : animatingEntryId ?? this.animatingEntryId,
    );
  }

  @override
  List<Object?> get props => [entries, animatingEntryId];
}
