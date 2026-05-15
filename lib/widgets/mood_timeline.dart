import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_durations.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../cubit/mood_tracker_cubit.dart';
import '../cubit/mood_tracker_state.dart';
import 'timeline_entry_card.dart';

class MoodTimeline extends StatefulWidget {
  const MoodTimeline({super.key});

  @override
  State<MoodTimeline> createState() => _MoodTimelineState();
}

class _MoodTimelineState extends State<MoodTimeline>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  String? _lastTriggeredId;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.timelineBounce,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _controller.addStatusListener(_onAnimationStatus);
  }

  void _onAnimationStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || !mounted) return;
    _lastTriggeredId = null;
    context.read<MoodTrackerCubit>().clearAnimation();
    _controller.reset();
  }

  void _playAnimationFor(String entryId) {
    if (_controller.isAnimating && _lastTriggeredId == entryId) {
      _controller.reset();
    }
    _lastTriggeredId = entryId;
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_onAnimationStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<MoodTrackerCubit, MoodTrackerState>(
      listener: (context, state) {
        final animatingId = state.animatingEntryId;
        if (animatingId != null && animatingId != _lastTriggeredId) {
          _playAnimationFor(animatingId);
        }
      },
      builder: (context, state) {
        final entries = state.entries;
        final animatingId = state.animatingEntryId;
        final cubit = context.read<MoodTrackerCubit>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: AppSpacing.screenPaddingHorizontal,
              child: Row(
                children: [
                  Text(
                    AppStrings.timelineTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Container(
                    padding: AppSpacing.countBadgePadding,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.countBadgeRadius),
                    ),
                    child: Text(
                      AppStrings.timelineCountLabel(entries.length),
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Padding(
              padding: AppSpacing.screenPaddingHorizontal,
              child: Text(
                entries.isEmpty
                    ? AppStrings.timelineHintEmpty
                    : AppStrings.timelineHintPopulated,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.withAlphaFactor(
                    theme.colorScheme.onSurface,
                    AppColors.opacityMuted,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            SizedBox(
              height: AppSizes.timelineHeight,
              child: entries.isEmpty
                  ? const _EmptyTimeline()
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: AppSpacing.timelineListPadding,
                      itemCount: entries.length,
                      itemBuilder: (context, index) {
                        final entry = entries[index];
                        return TimelineEntryCard(
                          entry: entry,
                          isAnimating: animatingId == entry.id,
                          animation: _animation,
                          onTap: () =>
                              cubit.replayEntryAnimation(entry.id),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _EmptyTimeline extends StatelessWidget {
  const _EmptyTimeline();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Container(
        margin: AppSpacing.emptyTimelineMargin,
        padding: AppSpacing.emptyTimelinePadding,
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(AppSpacing.emptyTimelineRadius),
          border: Border.all(
            color: AppColors.withAlphaFactor(
              theme.colorScheme.outline,
              AppColors.opacityOutline,
            ),
          ),
        ),
        child: Text(
          AppStrings.timelineEmptyMessage,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: AppColors.withAlphaFactor(
              theme.colorScheme.onSurface,
              AppColors.opacitySubtle,
            ),
          ),
        ),
      ),
    );
  }
}
