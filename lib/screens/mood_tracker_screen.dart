import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../widgets/mood_picker.dart';
import '../widgets/mood_timeline.dart';

class MoodTrackerScreen extends StatelessWidget {
  const MoodTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: SingleChildScrollView(
              padding: AppSpacing.screenPaddingVertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Padding(
                    padding: AppSpacing.screenPaddingHorizontal,
                    child: _Header(),
                  ),
                  const SizedBox(height: AppSpacing.sectionLarge),
                  const MoodPicker(),
                  const SizedBox(height: AppSpacing.sectionXLarge),
                  const MoodTimeline(),
                  const SizedBox(height: AppSpacing.xxxl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.screenTitle,
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: AppSizes.letterSpacingTitle,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          AppStrings.screenSubtitle,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: AppColors.withAlphaFactor(
              theme.colorScheme.onSurface,
              AppColors.opacitySubtle,
            ),
          ),
        ),
      ],
    );
  }
}
