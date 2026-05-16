import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_durations.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../cubit/mood_tracker_cubit.dart';
import '../core/widgets/app_text.dart';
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

        return Card(
          child: Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.xxl,
              bottom: AppSpacing.xxl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: AppSpacing.screenPaddingHorizontal,
                  child: Row(
                    children: [
                      Icon(
                        Icons.history_rounded,
                        size: 22,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      AppText.title(AppStrings.timelineTitle),
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        padding: AppSpacing.countBadgePadding,
                        decoration: BoxDecoration(
                          color: AppColors.withAlphaFactor(
                            theme.colorScheme.primary,
                            0.12,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.countBadgeRadius,
                          ),
                        ),
                        child: AppText.badge(
                          AppStrings.timelineCountLabel(entries.length),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Padding(
                  padding: AppSpacing.screenPaddingHorizontal,
                  child: AppText.description(
                    entries.isEmpty
                        ? AppStrings.timelineHintEmpty
                        : AppStrings.timelineHintPopulated,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                SizedBox(
                  height: AppSizes.timelineViewportHeight,
                  child: entries.isEmpty
                      ? const _EmptyTimeline()
                      : ListView.builder(
                          scrollDirection: Axis.horizontal,
                          clipBehavior: Clip.none,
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
            ),
          ),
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
          color: AppColors.withAlphaFactor(
            theme.colorScheme.primary,
            0.04,
          ),
          borderRadius:
              BorderRadius.circular(AppSpacing.emptyTimelineRadius),
          border: Border.all(
            color: AppColors.withAlphaFactor(
              theme.colorScheme.primary,
              AppColors.opacityOutline,
            ),
          ),
        ),
        child: AppText.body(
          AppStrings.timelineEmptyMessage,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
