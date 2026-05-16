import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

abstract final class AppTheme {
  AppTheme._();

  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.appBarForeground,
      secondary: AppColors.primaryDark,
      onSecondary: AppColors.appBarForeground,
      surface: AppColors.surfaceCard,
      onSurface: Color(0xFF1A1A2E),
      error: Color(0xFFE53935),
      onError: Colors.white,
    );

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.backgroundGradientStart,
      useMaterial3: true,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: AppSpacing.appBarScrolledElevation,
        backgroundColor: AppColors.appBarBackground,
        foregroundColor: AppColors.appBarForeground,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: AppColors.appBarBackground,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'Roboto',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
          color: AppColors.appBarForeground,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.sectionCardRadius),
          side: const BorderSide(color: AppColors.surfaceCardBorder),
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }
}
