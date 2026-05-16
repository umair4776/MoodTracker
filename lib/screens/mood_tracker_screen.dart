import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../widgets/app_background.dart';
import '../widgets/mood_picker.dart';
import '../widgets/mood_timeline.dart';

class MoodTrackerScreen extends StatelessWidget {
  const MoodTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appBarTitle),
        centerTitle: true,
      ),
      body: AppBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: SingleChildScrollView(
              padding: AppSpacing.screenContentPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppStrings.screenSubtitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: AppColors.withAlphaFactor(
                        theme.colorScheme.onSurface,
                        AppColors.opacitySubtle,
                      ),
                      height: 1.4,
                    ),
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
