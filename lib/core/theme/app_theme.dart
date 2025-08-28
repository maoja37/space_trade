// Design System Colors
import 'package:flutter/material.dart';
import 'package:space_trade_test/core/theme/app_colors.dart';
import 'package:space_trade_test/core/theme/app_text_styles.dart';





// Custom theme data using design system
class AppThemes {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.spaceColor500,
    scaffoldBackgroundColor: AppColors.bg50,
    cardColor: AppColors.white,
    fontFamily: AppTextStyles.fontFamily,
    colorScheme: const ColorScheme.light(
      primary: AppColors.spaceColor500,
      onPrimary: AppColors.white,
      secondary: AppColors.secondary1_500,
      onSecondary: AppColors.white,
      surface: AppColors.bg500,
      onSurface: AppColors.dark,
      error: AppColors.error,
      onError: AppColors.white,
      outline: AppColors.grey500,
      outlineVariant: AppColors.grey50,
      shadow: AppColors.grey300,
      surfaceContainerHighest: AppColors.success50,
      onSurfaceVariant: AppColors.success900,
    ),
    textTheme: TextTheme(
      displayLarge: AppTextStyles.heading1Bold.copyWith(color: AppColors.dark),
      displayMedium: AppTextStyles.heading2Bold.copyWith(color: AppColors.dark),
      displaySmall: AppTextStyles.heading3Bold.copyWith(color: AppColors.dark),
      headlineLarge: AppTextStyles.heading2Medium.copyWith(color: AppColors.dark),
      headlineMedium: AppTextStyles.subHeading1Bold.copyWith(color: AppColors.dark),
      headlineSmall: AppTextStyles.subHeading2Medium.copyWith(color: AppColors.dark),
      titleLarge: AppTextStyles.subHeading1Medium.copyWith(color: AppColors.dark),
      titleMedium: AppTextStyles.subHeading2Medium.copyWith(color: AppColors.dark),
      titleSmall: AppTextStyles.body1Medium.copyWith(color: AppColors.dark),
      bodyLarge: AppTextStyles.body1Regular.copyWith(color: AppColors.dark),
      bodyMedium: AppTextStyles.body1Regular.copyWith(color: AppColors.grey500),
      bodySmall: AppTextStyles.body2Regular.copyWith(color: AppColors.grey500),
      labelLarge: AppTextStyles.body1Medium.copyWith(color: AppColors.dark),
      labelMedium: AppTextStyles.body2Medium.copyWith(color: AppColors.grey500),
      labelSmall: AppTextStyles.smallMedium.copyWith(color: AppColors.grey300),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.spaceColor500,
        foregroundColor: AppColors.white,
        textStyle: AppTextStyles.subHeading2Medium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 2,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: AppColors.bg500,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.grey50),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.grey100),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.spaceColor500, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      hintStyle: AppTextStyles.body1Regular.copyWith(color: AppColors.grey300),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.grey500,
      size: 24,
    ),
    dividerColor: AppColors.grey100,
    cardTheme: const CardTheme(
      color: AppColors.white,
      elevation: 2,
      shadowColor: AppColors.grey300,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.spaceColor400,
    scaffoldBackgroundColor: AppColors.dark900,
    cardColor: AppColors.dark200,
    fontFamily: AppTextStyles.fontFamily,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.spaceColor400,
      onPrimary: AppColors.dark,
      secondary: AppColors.secondary1_500,
      onSecondary: AppColors.white,
      surface: AppColors.dark500,
      onSurface: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      outline: AppColors.grey500,
      outlineVariant: AppColors.grey50,
      shadow: AppColors.dark,
      surfaceContainerHighest: AppColors.success900,
      onSurfaceVariant: AppColors.success50,
    ),
    textTheme: TextTheme(
      displayLarge: AppTextStyles.heading1Bold.copyWith(color: AppColors.white),
      displayMedium: AppTextStyles.heading2Bold.copyWith(color: AppColors.white),
      displaySmall: AppTextStyles.heading3Bold.copyWith(color: AppColors.white),
      headlineLarge: AppTextStyles.heading2Medium.copyWith(color: AppColors.white),
      headlineMedium: AppTextStyles.subHeading1Bold.copyWith(color: AppColors.white),
      headlineSmall: AppTextStyles.subHeading2Medium.copyWith(color: AppColors.white),
      titleLarge: AppTextStyles.subHeading1Medium.copyWith(color: AppColors.white),
      titleMedium: AppTextStyles.subHeading2Medium.copyWith(color: AppColors.white),
      titleSmall: AppTextStyles.body1Medium.copyWith(color: AppColors.white),
      bodyLarge: AppTextStyles.body1Regular.copyWith(color: AppColors.white),
      bodyMedium: AppTextStyles.body1Regular.copyWith(color: AppColors.grey100),
      bodySmall: AppTextStyles.body2Regular.copyWith(color: AppColors.grey300),
      labelLarge: AppTextStyles.body1Medium.copyWith(color: AppColors.white),
      labelMedium: AppTextStyles.body2Medium.copyWith(color: AppColors.grey100),
      labelSmall: AppTextStyles.smallMedium.copyWith(color: AppColors.grey300),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.spaceColor400,
        foregroundColor: AppColors.white,
        textStyle: AppTextStyles.subHeading2Medium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 10,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: AppColors.dark500,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.grey500),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.grey500),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.spaceColor400, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: AppTextStyles.body1Regular.copyWith(color: AppColors.grey300),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.grey100,
      size: 24,
    ),
    dividerColor: AppColors.grey500,
    cardTheme: const CardTheme(
      color: AppColors.dark200,
      elevation: 10,
      shadowColor: AppColors.dark,
    ),
  );
}
