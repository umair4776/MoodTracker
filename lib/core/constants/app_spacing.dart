import 'package:flutter/material.dart';

/// Padding, margins, gaps, and radii — no spacing literals elsewhere in the app.
abstract final class AppSpacing {
  AppSpacing._();

  static const double none = 0;
  static const double xxs = 4;
  static const double xs = 6;
  static const double sm = 8;
  static const double md = 10;
  static const double lg = 12;
  static const double xl = 14;
  static const double xxl = 16;
  static const double xxxl = 24;
  static const double huge = 28;
  static const double section = 32;
  static const double sectionLarge = 40;
  static const double sectionXLarge = 56;

  static const double screenHorizontal = xxxl;
  static const double screenVertical = section;
  static const double maxContentWidth = 900;
  static const double appBarScrolledElevation = 4;

  static const double sectionCardRadius = 24;
  static const double sectionCardElevation = 6;
  static const double timelineCardIdleElevation = 2;

  static const EdgeInsets screenContentPadding = EdgeInsets.fromLTRB(
    screenHorizontal,
    lg,
    screenHorizontal,
    section,
  );
  static const EdgeInsets sectionCardPadding = EdgeInsets.all(xxl);

  static const EdgeInsets screenPaddingVertical =
      EdgeInsets.symmetric(vertical: screenVertical);
  static const EdgeInsets screenPaddingHorizontal =
      EdgeInsets.symmetric(horizontal: screenHorizontal);
  static const EdgeInsets timelineListPadding = EdgeInsets.symmetric(
    horizontal: screenHorizontal,
    vertical: lg,
  );
  static const EdgeInsets timelineItemPadding = EdgeInsets.symmetric(
    horizontal: sm,
    vertical: md,
  );
  static const EdgeInsets emptyTimelineMargin =
      EdgeInsets.symmetric(horizontal: screenHorizontal);
  static const EdgeInsets emptyTimelinePadding = EdgeInsets.all(xxxl);
  static const EdgeInsets countBadgePadding =
      EdgeInsets.symmetric(horizontal: md, vertical: xxs);
  static const EdgeInsets pickerButtonPadding = EdgeInsets.all(lg);
  static const EdgeInsets timelineCardPadding =
      EdgeInsets.symmetric(horizontal: lg, vertical: xl);
  static const EdgeInsets moodPickerItemPadding =
      EdgeInsets.symmetric(horizontal: lg);

  static const double pickerBorderRadius = 20;
  static const double timelineCardRadius = 18;
  static const double emptyTimelineRadius = xxl;
  static const double countBadgeRadius = lg;
  static const double accentBarRadius = xxs;
  static const double shadowOffsetY = 6;

  static const double borderThin = 2;
  static const double borderThick = 3;
}
