import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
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

    return GestureDetector(
      onTap: onTap,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final t = isAnimating ? animation.value : 0.0;
          final scale = 1 + t * AppSizes.animationScaleFactor;
          final bounce = -t * AppSizes.animationBounceFactor;
          final glow = t * AppSizes.animationGlowFactor;

          return Transform.translate(
            offset: Offset(0, bounce),
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: AppSizes.timelineCardWidth,
                margin: const EdgeInsets.only(right: AppSpacing.xl),
                padding: AppSpacing.timelineCardPadding,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius:
                      BorderRadius.circular(AppSpacing.timelineCardRadius),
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
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.withAlphaFactor(
                        accent,
                        AppColors.timelineShadowBase + glow,
                      ),
                      blurRadius: isAnimating
                          ? AppSizes.timelineShadowBlurAnimating
                          : AppSizes.timelineShadowBlurIdle,
                      offset: const Offset(0, AppSpacing.shadowOffsetY),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: AppSizes.accentBarWidth,
                      height: AppSizes.accentBarHeight,
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.accentBarRadius),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    MoodFace(
                      mood: entry.mood,
                      size: AppSizes.moodFaceTimeline,
                      highlight: 1 + t * AppSizes.animationHighlightFactor,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      dateLabel,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      timeLabel,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.withAlphaFactor(
                          theme.colorScheme.onSurface,
                          AppColors.opacityTimeLabel,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
