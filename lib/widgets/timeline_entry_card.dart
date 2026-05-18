import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../core/widgets/app_text.dart';
import '../models/mood_entry.dart';
import 'mood_face.dart';

class TimelineEntryCard extends StatelessWidget {
  const TimelineEntryCard({
    super.key,
    required this.entry,
    required this.isAnimating,
    required this.animation,
    required this.onTap,
  });

  final MoodEntry entry;
  final bool isAnimating;
  final Animation<double> animation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = entry.mood.accentColor;
    final dateLabel =
        DateFormat(AppStrings.dateFormatPattern).format(entry.loggedAt);
    final timeLabel =
        DateFormat(AppStrings.timeFormatPattern).format(entry.loggedAt);

    return Padding(
      padding: AppSpacing.timelineItemPadding,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final t = isAnimating ? animation.value : 0.0;
          final scale = 1 + t * AppSizes.animationScaleFactor;
          final lift = -t * AppSizes.animationBounceFactor;
          final faceSize = isAnimating
              ? AppSizes.moodFaceTimeline +
                  t *
                      (AppSizes.moodFaceTimelineAnimating -
                          AppSizes.moodFaceTimeline)
              : AppSizes.moodFaceTimeline;
          return Transform.translate(
            offset: Offset(0, lift),
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.center,
              child: Material(
                color: theme.colorScheme.surface,
                shadowColor: AppColors.withAlphaFactor(accent, 0.45),
                borderRadius:
                BorderRadius.circular(AppSpacing.timelineCardRadius),
                elevation: isAnimating
                    ? AppSizes.timelineAnimatingElevation * t
                    : AppSpacing.timelineCardIdleElevation,
                child: InkWell(
                  onTap: onTap,
                  borderRadius:
                  BorderRadius.circular(AppSpacing.timelineCardRadius),
                  splashColor: AppColors.withAlphaFactor(accent, 0.2),
                  highlightColor: AppColors.withAlphaFactor(accent, 0.1),
                  child: Container(
                    width: AppSizes.timelineCardWidth,
                    padding: AppSpacing.timelineCardPadding,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.timelineCardRadius,
                      ),
                      border: Border.all(
                        color: AppColors.withAlphaFactor(
                          accent,
                          isAnimating
                              ? AppColors.timelineBorderAnimating
                              : AppColors.timelineBorderIdle,
                        ),
                        width: isAnimating
                            ? AppSpacing.borderThick
                            : AppSpacing.borderThin,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: AppSizes.accentBarWidth,
                          height: AppSizes.accentBarHeight,
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.accentBarRadius,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        SizedBox(
                          height: AppSizes.timelineFaceSlotHeight,
                          child: Center(
                            child: MoodFace(
                              mood: entry.mood,
                              size: faceSize,
                              highlight:
                                  1 + t * AppSizes.animationHighlightFactor,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AppText.label(
                          dateLabel,
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                        AppText.caption(timeLabel),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
