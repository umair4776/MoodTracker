/// Widths, heights, and icon/face dimensions.
abstract final class AppSizes {
  AppSizes._();

  static const double moodFaceDefault = 72;
  static const double moodFacePicker = 80;
  static const double moodFaceTimeline = 64;
  static const double moodFaceTimelineAnimating = 76;

  static const double timelineViewportHeight = 248;
  static const double timelineCardWidth = 132;
  static const double timelineCardBaseHeight = 188;

  static const double accentBarWidth = 6;
  static const double accentBarHeight = 36;

  static const double pickerShadowBlur = 12;
  static const double timelineShadowBlurIdle = 10;
  static const double timelineShadowBlurAnimating = 18;

  static const double animationScaleFactor = 0.22;
  static const double animationBounceFactor = 16;
  static const double animationGlowFactor = 0.45;
  static const double animationHighlightFactor = 0.2;
  static const double timelineAnimatingElevation = 14;

  static const double moodTapScaleDown = 0.82;
  static const double moodTapScaleOvershoot = 1.18;
  static const double moodTapFaceOvershoot = 1.14;
  static const double moodTapRotationPeak = 0.12;
  static const double moodTapGlowExpand = 1.35;

  static const double letterSpacingTitle = -0.5;
  static const double appBarTitleLetterSpacing = 0.2;

  /// Reserved vertical space for the timeline face so scale animation never overflows.
  static const double timelineFaceSlotHeight = moodFaceTimelineAnimating;
}
