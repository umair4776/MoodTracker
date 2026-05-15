import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';

enum MoodType {
  happy,
  neutral,
  sad;

  String get label => AppStrings.moodLabel(this);

  Color get accentColor => AppColors.accentFor(this);
}
