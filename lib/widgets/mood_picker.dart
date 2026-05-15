import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/mood_type.dart';
import '../providers/mood_tracker_provider.dart';
import 'mood_face.dart';

class MoodPicker extends StatelessWidget {
  const MoodPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          'How are you feeling?',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Tap a face to log your mood',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
          ),
        ),
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: MoodType.values.map((mood) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _MoodPickerButton(mood: mood),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _MoodPickerButton extends StatefulWidget {
  const _MoodPickerButton({required this.mood});

  final MoodType mood;

  @override
  State<_MoodPickerButton> createState() => _MoodPickerButtonState();
}

class _MoodPickerButtonState extends State<_MoodPickerButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final accent = widget.mood.accentColor;

    return Semantics(
      button: true,
      label: 'Log ${widget.mood.label} mood',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.read<MoodTrackerProvider>().logMood(widget.mood),
          onHighlightChanged: (value) => setState(() => _pressed = value),
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: _pressed ? 0.28 : 0.14),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: accent.withValues(alpha: _pressed ? 0.9 : 0.5),
                width: 2,
              ),
              boxShadow: _pressed
                  ? []
                  : [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MoodFace(mood: widget.mood, size: 88),
                const SizedBox(height: 10),
                Text(
                  widget.mood.label,
                  style: TextStyle(
                    color: accent.darken(0.35),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension on Color {
  Color darken(double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }
}
