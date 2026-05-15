import 'package:flutter/material.dart';

enum MoodType {
  happy,
  neutral,
  sad;

  String get label {
    switch (this) {
      case MoodType.happy:
        return 'Happy';
      case MoodType.neutral:
        return 'Neutral';
      case MoodType.sad:
        return 'Sad';
    }
  }

  Color get accentColor {
    switch (this) {
      case MoodType.happy:
        return const Color(0xFF4CAF50);
      case MoodType.neutral:
        return const Color(0xFF78909C);
      case MoodType.sad:
        return const Color(0xFF5C6BC0);
    }
  }
}
