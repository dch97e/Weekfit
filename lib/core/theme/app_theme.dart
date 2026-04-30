import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

ThemeData buildTheme(Brightness brightness) {
  final c = brightness == Brightness.dark
      ? const AppColors.dark()
      : const AppColors.light();

  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: c.sparkInk,
    onPrimary: brightness == Brightness.dark ? c.background : c.surface,
    secondary: c.ember,
    onSecondary: brightness == Brightness.dark ? c.background : c.surface,
    surface: c.surface,
    onSurface: c.textPrimary,
    error: c.error,
    onError: brightness == Brightness.dark ? c.background : c.surface,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: c.background,
    textTheme: AppTextStyles.textTheme(c),
    extensions: [c],
    appBarTheme: AppBarTheme(
      backgroundColor: c.background,
      foregroundColor: c.textPrimary,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: AppTextStyles.titleLarge(c),
      iconTheme: IconThemeData(color: c.textPrimary),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: c.spark,
        foregroundColor: brightness == Brightness.dark
            ? c.background
            : c.surface,
        disabledBackgroundColor: c.border,
        disabledForegroundColor: c.textDisabled,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 0,
        textStyle: AppTextStyles.labelLarge(c),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.textPrimary,
        side: BorderSide(color: c.borderStrong, width: 1.5),
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: AppTextStyles.labelLarge(c),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surfaceVariant,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      hintStyle: AppTextStyles.bodyLarge(c).copyWith(color: c.textDisabled),
      labelStyle: AppTextStyles.bodyMedium(c).copyWith(color: c.textSecondary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.borderStrong),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.borderStrong),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.sparkInk, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.error, width: 2),
      ),
    ),
  );
}
