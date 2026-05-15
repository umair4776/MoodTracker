import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/mood_tracker_provider.dart';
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
      duration: const Duration(milliseconds: 650),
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
    context.read<MoodTrackerProvider>().clearAnimation();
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
    final provider = context.watch<MoodTrackerProvider>();
    final entries = provider.entries;
    final animatingId = provider.animatingEntryId;

    if (animatingId != null && animatingId != _lastTriggeredId) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (provider.animatingEntryId == animatingId) {
          _playAnimationFor(animatingId);
        }
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              Text(
                'Recent moods',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${entries.length}/7',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            entries.isEmpty
                ? 'Your last seven check-ins will appear here.'
                : 'Tap an entry to replay its animation.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.65),
                ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 210,
          child: entries.isEmpty
              ? const _EmptyTimeline()
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: entries.length,
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return TimelineEntryCard(
                      entry: entry,
                      isAnimating: animatingId == entry.id,
                      animation: _animation,
                      onTap: () =>
                          provider.replayEntryAnimation(entry.id),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _EmptyTimeline extends StatelessWidget {
  const _EmptyTimeline();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          'No moods logged yet — pick a face above to start.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.7),
              ),
        ),
      ),
    );
  }
}
