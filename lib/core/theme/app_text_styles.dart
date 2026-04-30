import 'package:fitai/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTextStyles {
  static TextStyle displayLarge(AppColors c) => GoogleFonts.sora(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: c.textPrimary,
        height: 1.15,
      );

  static TextStyle headlineMedium(AppColors c) => GoogleFonts.sora(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: c.textPrimary,
        height: 1.25,
      );

  static TextStyle titleLarge(AppColors c) => GoogleFonts.sora(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: c.textPrimary,
        height: 1.3,
      );

  static TextStyle bodyLarge(AppColors c) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: c.textPrimary,
        height: 1.4,
      );

  static TextStyle bodyMedium(AppColors c) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: c.textPrimary,
        height: 1.4,
      );

  static TextStyle labelLarge(AppColors c) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: c.textPrimary,
        height: 1.3,
      );

  static TextStyle labelSmall(AppColors c) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: c.textSecondary,
        height: 1.3,
      );

  static TextTheme textTheme(AppColors c) => TextTheme(
        displayLarge: displayLarge(c),
        headlineMedium: headlineMedium(c),
        titleLarge: titleLarge(c),
        bodyLarge: bodyLarge(c),
        bodyMedium: bodyMedium(c),
        labelLarge: labelLarge(c),
        labelSmall: labelSmall(c),
      );
}
