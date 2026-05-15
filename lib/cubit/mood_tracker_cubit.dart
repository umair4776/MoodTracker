import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/mood_entry.dart';
import '../models/mood_type.dart';
import 'mood_tracker_state.dart';

class MoodTrackerCubit extends Cubit<MoodTrackerState> {
  MoodTrackerCubit() : super(const MoodTrackerState());

  void logMood(MoodType mood) {
    final entry = MoodEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      mood: mood,
      loggedAt: DateTime.now(),
    );

    final updatedEntries = [entry, ...state.entries];
    if (updatedEntries.length > MoodTrackerState.maxEntries) {
      updatedEntries.removeRange(
        MoodTrackerState.maxEntries,
        updatedEntries.length,
      );
    }

    emit(
      state.copyWith(
        entries: updatedEntries,
        animatingEntryId: entry.id,
      ),
    );
  }

  void clearAnimation() {
    if (state.animatingEntryId == null) return;
    emit(state.copyWith(clearAnimatingEntryId: true));
  }

  void replayEntryAnimation(String entryId) {
    emit(state.copyWith(animatingEntryId: entryId));
  }
}
