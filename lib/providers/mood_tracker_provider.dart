import 'package:flutter/foundation.dart';

import '../models/mood_entry.dart';
import '../models/mood_type.dart';

class MoodTrackerProvider extends ChangeNotifier {
  static const int maxEntries = 7;

  final List<MoodEntry> _entries = [];
  String? _animatingEntryId;

  List<MoodEntry> get entries => List.unmodifiable(_entries);
  String? get animatingEntryId => _animatingEntryId;

  void logMood(MoodType mood) {
    final entry = MoodEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      mood: mood,
      loggedAt: DateTime.now(),
    );

    _entries.insert(0, entry);
    if (_entries.length > maxEntries) {
      _entries.removeRange(maxEntries, _entries.length);
    }

    _animatingEntryId = entry.id;
    notifyListeners();
  }

  void clearAnimation() {
    if (_animatingEntryId == null) return;
    _animatingEntryId = null;
    notifyListeners();
  }

  void replayEntryAnimation(String entryId) {
    _animatingEntryId = entryId;
    notifyListeners();
  }
}
