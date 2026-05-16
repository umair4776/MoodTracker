import 'package:flutter/material.dart';

import '../../models/mood_type.dart';

/// Central palette — no color literals elsewhere in the app.
abstract final class AppColors {
  AppColors._();

  static const Color seed = Color(0xFF6C63FF);
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5348E0);

  static const Color backgroundGradientStart = Color(0xFFF5F3FF);
  static const Color backgroundGradientEnd = Color(0xFFE3F2FD);

  static const Color appBarBackground = Color(0xFF6C63FF);
  static const Color appBarForeground = Color(0xFFFFFFFF);

  static const Color surfaceCard = Color(0xFFFFFFFF);
  static const Color surfaceCardBorder = Color(0xFFE8EAF6);

  static const Color happyAccent = Color(0xFF43A047);
  static const Color neutralAccent = Color(0xFF78909C);
  static const Color sadAccent = Color(0xFF7E57C2);

  static const Color faceFill = Color(0xFFFFE082);
  static const Color faceFeature = Color(0xFF37474F);
  static const Color sadTear = Color(0xFF64B5F6);

  static const Color transparent = Colors.transparent;
  static const Color pickerRipple = Color(0xFFFFFFFF);

  static const double opacityMuted = 0.65;
  static const double opacitySubtle = 0.72;
  static const double opacityOutline = 0.35;
  static const double opacityTimeLabel = 0.55;
  static const double opacitySectionShadow = 0.08;

  static const double pickerBackgroundIdle = 0.12;
  static const double pickerBackgroundPressed = 0.22;
  static const double pickerBorderIdle = 0.45;
  static const double pickerBorderPressed = 0.85;
  static const double pickerShadow = 0.18;
  static const double pickerGlowPeak = 0.45;

  static const double timelineBorderIdle = 0.5;
  static const double timelineBorderAnimating = 0.95;
  static const double timelineShadowBase = 0.1;

  static const double faceOutlineAlpha = 0.22;
  static const double pickerLabelDarken = 0.3;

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
