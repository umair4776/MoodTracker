import 'package:flutter/material.dart';

import '../core/constants/app_spacing.dart';
import '../core/constants/app_strings.dart';
import '../core/widgets/app_text.dart';
import '../widgets/app_background.dart';
import '../widgets/mood_picker.dart';
import '../widgets/mood_timeline.dart';

class MoodTrackerScreen extends StatelessWidget {
  const MoodTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppText.appBar(AppStrings.appBarTitle),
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
                  AppText.body(
                    AppStrings.screenSubtitle,
                    textAlign: TextAlign.center,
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
