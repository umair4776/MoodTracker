import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

/// App-wide text with preset styles via named constructors.
///
/// Example: `AppText.title('How are you feeling?')`
class AppText extends StatelessWidget {
  const AppText.title(
    this.data, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontWeight,
  }) : _variant = _AppTextVariant.title;

  const AppText.description(
    this.data, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontWeight,
  }) : _variant = _AppTextVariant.description;

  const AppText.body(
    this.data, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontWeight,
  }) : _variant = _AppTextVariant.body;

  const AppText.caption(
    this.data, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontWeight,
  }) : _variant = _AppTextVariant.caption;

  const AppText.label(
    this.data, {
    super.key,
    required this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontWeight,
  }) : _variant = _AppTextVariant.label;

  const AppText.badge(
    this.data, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.overflow,
  })  : color = null,
        fontWeight = FontWeight.w700,
        _variant = _AppTextVariant.badge;

  const AppText.appBar(
    this.data, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.overflow,
  })  : color = AppColors.appBarForeground,
        fontWeight = FontWeight.w700,
        _variant = _AppTextVariant.appBar;

  final String data;
  final _AppTextVariant _variant;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final primary = theme.colorScheme.primary;

    final TextStyle style = switch (_variant) {
      _AppTextVariant.title => theme.textTheme.titleLarge!.copyWith(
          fontWeight: fontWeight ?? FontWeight.w700,
          color: color ?? onSurface,
        ),
      _AppTextVariant.description => theme.textTheme.bodyMedium!.copyWith(
          fontWeight: fontWeight,
          color: color ??
              AppColors.withAlphaFactor(onSurface, AppColors.opacityMuted),
          height: 1.4,
        ),
      _AppTextVariant.body => theme.textTheme.bodyLarge!.copyWith(
          fontWeight: fontWeight,
          color: color ??
              AppColors.withAlphaFactor(onSurface, AppColors.opacitySubtle),
          height: 1.4,
        ),
      _AppTextVariant.caption => theme.textTheme.bodySmall!.copyWith(
          fontWeight: fontWeight,
          color: color ??
              AppColors.withAlphaFactor(onSurface, AppColors.opacityTimeLabel),
        ),
      _AppTextVariant.label => theme.textTheme.labelLarge!.copyWith(
          fontWeight: fontWeight ?? FontWeight.w600,
          color: color!,
        ),
      _AppTextVariant.badge => theme.textTheme.labelMedium!.copyWith(
          fontWeight: fontWeight ?? FontWeight.w700,
          color: color ?? primary,
        ),
      _AppTextVariant.appBar => theme.textTheme.titleMedium!.copyWith(
          fontWeight: fontWeight ?? FontWeight.w700,
          letterSpacing: AppSizes.appBarTitleLetterSpacing,
          color: color ?? AppColors.appBarForeground,
        ),
    };

    return Text(
      data,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

enum _AppTextVariant {
  title,
  description,
  body,
  caption,
  label,
  badge,
  appBar,
}
