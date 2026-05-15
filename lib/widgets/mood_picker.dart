import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_durations.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../core/extensions/color_extensions.dart';
import '../cubit/mood_tracker_cubit.dart';
import '../models/mood_type.dart';
import 'mood_face.dart';

class MoodPicker extends StatelessWidget {
  const MoodPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          AppStrings.pickerTitle,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          AppStrings.pickerSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.withAlphaFactor(
              theme.colorScheme.onSurface,
              AppColors.opacityMuted,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.huge),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: MoodType.values.map((mood) {
            return Padding(
              padding: AppSpacing.moodPickerItemPadding,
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
    final cubit = context.read<MoodTrackerCubit>();

    return Semantics(
      button: true,
      label: AppStrings.logMoodSemantics(widget.mood),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: () => cubit.logMood(widget.mood),
          onHighlightChanged: (value) => setState(() => _pressed = value),
          borderRadius: BorderRadius.circular(AppSpacing.pickerBorderRadius),
          child: AnimatedContainer(
            duration: AppDurations.pickerPress,
            padding: AppSpacing.pickerButtonPadding,
            decoration: BoxDecoration(
              color: AppColors.withAlphaFactor(
                accent,
                _pressed
                    ? AppColors.pickerBackgroundPressed
                    : AppColors.pickerBackgroundIdle,
              ),
              borderRadius:
                  BorderRadius.circular(AppSpacing.pickerBorderRadius),
              border: Border.all(
                color: AppColors.withAlphaFactor(
                  accent,
                  _pressed
                      ? AppColors.pickerBorderPressed
                      : AppColors.pickerBorderIdle,
                ),
                width: AppSpacing.borderThin,
              ),
              boxShadow: _pressed
                  ? []
                  : [
                      BoxShadow(
                        color: AppColors.withAlphaFactor(
                          accent,
                          AppColors.pickerShadow,
                        ),
                        blurRadius: AppSizes.pickerShadowBlur,
                        offset: const Offset(0, AppSpacing.shadowOffsetY),
                      ),
                    ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MoodFace(
                  mood: widget.mood,
                  size: AppSizes.moodFacePicker,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  widget.mood.label,
                  style: TextStyle(
                    color: accent.darken(AppColors.pickerLabelDarken),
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
