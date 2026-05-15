import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
    final accent = entry.mood.accentColor;
    final dateLabel = DateFormat('MMM d').format(entry.loggedAt);
    final timeLabel = DateFormat('h:mm a').format(entry.loggedAt);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final t = isAnimating ? animation.value : 0.0;
          final scale = 1 + t * 0.14;
          final bounce = -t * 8;
          final glow = t * 0.35;

          return Transform.translate(
            offset: Offset(0, bounce),
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: 132,
                margin: const EdgeInsets.only(right: 14),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: accent.withValues(alpha: isAnimating ? 0.95 : 0.55),
                    width: isAnimating ? 3 : 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.12 + glow),
                      blurRadius: isAnimating ? 18 : 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 6,
                      height: 36,
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 10),
                    MoodFace(
                      mood: entry.mood,
                      size: 64,
                      highlight: 1 + t * 0.15,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      dateLabel,
                      style:
                          Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    Text(
                      timeLabel,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.6),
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
