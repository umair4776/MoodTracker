import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_durations.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../core/extensions/color_extensions.dart';
import '../core/widgets/app_text.dart';
import '../cubit/mood_tracker_cubit.dart';
import '../models/mood_type.dart';
import 'mood_face.dart';

class MoodPicker extends StatelessWidget {
  const MoodPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppSpacing.sectionCardPadding,
        child: Column(
          children: [
            AppText.title(AppStrings.pickerTitle),
            const SizedBox(height: AppSpacing.sm),
            AppText.description(AppStrings.pickerSubtitle),
            const SizedBox(height: AppSpacing.huge),
            Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: MoodType.values.map((mood) {
                    return Padding(
                      padding: AppSpacing.moodPickerItemPadding,
                      child: _MoodPickerButton(mood: mood),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodPickerButton extends StatefulWidget {
  const _MoodPickerButton({required this.mood});

  final MoodType mood;

  @override
  State<_MoodPickerButton> createState() => _MoodPickerButtonState();
}

class _MoodPickerButtonState extends State<_MoodPickerButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _tapController;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _faceScaleAnimation;
  late final Animation<double> _rotationAnimation;
  late final Animation<double> _glowAnimation;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _tapController = AnimationController(
      vsync: this,
      duration: AppDurations.moodTapSpring,
    );

    const curve = Curves.easeOutCubic;

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: AppSizes.moodTapScaleDown),
        weight: 18,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: AppSizes.moodTapScaleDown,
          end: AppSizes.moodTapScaleOvershoot,
        ),
        weight: 32,
      ),
      TweenSequenceItem(
        tween: Tween(begin: AppSizes.moodTapScaleOvershoot, end: 1.0),
        weight: 50,
      ),
    ]).animate(CurvedAnimation(parent: _tapController, curve: curve));

    _faceScaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.92), weight: 18),
      TweenSequenceItem(
        tween: Tween(begin: 0.92, end: AppSizes.moodTapFaceOvershoot),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween(begin: AppSizes.moodTapFaceOvershoot, end: 1.0),
        weight: 47,
      ),
    ]).animate(CurvedAnimation(parent: _tapController, curve: curve));

    _rotationAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: AppSizes.moodTapRotationPeak),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: AppSizes.moodTapRotationPeak,
          end: -AppSizes.moodTapRotationPeak,
        ),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween(begin: -AppSizes.moodTapRotationPeak, end: 0.0),
        weight: 40,
      ),
    ]).animate(CurvedAnimation(parent: _tapController, curve: Curves.easeInOut));

    _glowAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _tapController,
        curve: const Interval(0, 0.55, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _tapController.dispose();
    super.dispose();
  }

  Future<void> _onTap() async {
    if (_tapController.isAnimating) return;

    HapticFeedback.lightImpact();
    await _tapController.forward(from: 0);
    if (!mounted) return;
    context.read<MoodTrackerCubit>().logMood(widget.mood);
    _tapController.reset();
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.mood.accentColor;

    return Semantics(
      button: true,
      label: AppStrings.logMoodSemantics(widget.mood),
      child: AnimatedBuilder(
        animation: _tapController,
        builder: (context, _) {
          final scale = _scaleAnimation.value.clamp(0.7, 1.25);
          final faceScale = _faceScaleAnimation.value.clamp(0.7, 1.25);
          final rotation = _rotationAnimation.value.clamp(-0.2, 0.2);
          final glow = _glowAnimation.value.clamp(0.0, 1.0);

          return Transform.scale(
            scale: scale,
            child: Material(
              color: AppColors.transparent,
              child: InkWell(
                onTap: _onTap,
                onHighlightChanged: (value) => setState(() => _pressed = value),
                borderRadius:
                    BorderRadius.circular(AppSpacing.pickerBorderRadius),
                splashColor: AppColors.withAlphaFactor(accent, 0.2),
                highlightColor: AppColors.withAlphaFactor(accent, 0.1),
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
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.withAlphaFactor(
                          accent,
                          AppColors.pickerShadow +
                              glow * AppColors.pickerGlowPeak,
                        ),
                        blurRadius:
                            AppSizes.pickerShadowBlur + glow * 10,
                        spreadRadius: glow * 4,
                        offset: Offset(
                          0,
                          AppSpacing.shadowOffsetY + glow * 2,
                        ),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      if (glow > 0)
                        Transform.scale(
                          scale: 1 + glow * (AppSizes.moodTapGlowExpand - 1),
                          child: Container(
                            width: AppSizes.moodFacePicker,
                            height: AppSizes.moodFacePicker,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.withAlphaFactor(
                                accent,
                                0.18 * (1 - glow * 0.5),
                              ),
                            ),
                          ),
                        ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Transform.rotate(
                            angle: rotation,
                            child: Transform.scale(
                              scale: faceScale,
                              child: MoodFace(
                                mood: widget.mood,
                                size: AppSizes.moodFacePicker,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          AppText.label(
                            widget.mood.label,
                            color: accent.darken(AppColors.pickerLabelDarken),
                          ),
                        ],
                      ),
                    ],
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
