import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Builds the app's ThemeData from design tokens.
/// Architecture supports adding a darkTheme method later.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.canvas,
      colorScheme: const ColorScheme.light(
        primary: AppColors.lime400,
        onPrimary: AppColors.ink900,
        secondary: AppColors.orange500,
        onSecondary: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.ink900,
        error: AppColors.danger,
        onError: Colors.white,
        outline: AppColors.ink200,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.canvas,
        foregroundColor: AppColors.ink900,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.h2,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space4,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.smBr,
          borderSide: const BorderSide(color: AppColors.ink200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.smBr,
          borderSide: const BorderSide(color: AppColors.ink200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.smBr,
          borderSide: const BorderSide(color: AppColors.ink900, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.smBr,
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        hintStyle: AppTypography.body.copyWith(color: AppColors.ink300),
        labelStyle: AppTypography.small,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lime400,
          foregroundColor: AppColors.ink900,
          textStyle: AppTypography.button,
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 15,
          ),
          shape: const StadiumBorder(),
          elevation: 0,
          minimumSize: const Size(double.infinity, AppSpacing.tapTarget),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink900,
          textStyle: AppTypography.button,
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 15,
          ),
          shape: const StadiumBorder(),
          side: const BorderSide(color: AppColors.ink900, width: 1.5),
          minimumSize: const Size(double.infinity, AppSpacing.tapTarget),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.ink900,
          textStyle: AppTypography.button,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.mdBr),
        margin: EdgeInsets.zero,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.ink900,
        unselectedItemColor: AppColors.ink500,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.ink100,
        thickness: 1,
      ),
    );
  }
}
