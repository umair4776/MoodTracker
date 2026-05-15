import 'package:flutter/material.dart';

import '../../models/mood_type.dart';

/// Central palette — no color literals elsewhere in the app.
abstract final class AppColors {
  AppColors._();

  static const Color seed = Color(0xFF5C6BC0);

  static const Color happyAccent = Color(0xFF4CAF50);
  static const Color neutralAccent = Color(0xFF78909C);
  static const Color sadAccent = Color(0xFF5C6BC0);

  static const Color faceFill = Color(0xFFFFE082);
  static const Color faceFeature = Color(0xFF37474F);
  static const Color sadTear = Color(0xFF64B5F6);

  static const Color transparent = Colors.transparent;

  static const double opacityMuted = 0.65;
  static const double opacitySubtle = 0.7;
  static const double opacityOutline = 0.3;
  static const double opacityTimeLabel = 0.6;

  static const double pickerBackgroundIdle = 0.14;
  static const double pickerBackgroundPressed = 0.28;
  static const double pickerBorderIdle = 0.5;
  static const double pickerBorderPressed = 0.9;
  static const double pickerShadow = 0.2;

  static const double timelineBorderIdle = 0.55;
  static const double timelineBorderAnimating = 0.95;
  static const double timelineShadowBase = 0.12;

  static const double faceOutlineAlpha = 0.25;
  static const double pickerLabelDarken = 0.35;

  static Color accentFor(MoodType mood) {
    switch (mood) {
      case MoodType.happy:
        return happyAccent;
      case MoodType.neutral:
        return neutralAccent;
      case MoodType.sad:
        return sadAccent;
    }
  }

  static Color withAlphaFactor(Color color, double alpha) {
    return color.withValues(alpha: alpha);
  }
}
