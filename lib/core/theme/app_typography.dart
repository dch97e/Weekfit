import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Design tokens: typography scale mapped from CSS tokens.
/// Display: Sora, Body: Inter, Mono: JetBrains Mono
class AppTypography {
  AppTypography._();

  static TextStyle get _sora => GoogleFonts.sora();
  static TextStyle get _inter => GoogleFonts.inter();
  static TextStyle get _jetBrainsMono => GoogleFonts.jetBrainsMono();

  // Display — 40/1.05, Sora 600
  static TextStyle get display => _sora.copyWith(
        fontSize: 40,
        height: 1.05,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.0, // -0.025em
        color: AppColors.ink900,
      );

  // H1 — 28/1.15, Sora 700
  static TextStyle get h1 => _sora.copyWith(
        fontSize: 28,
        height: 1.15,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.56, // -0.02em
        color: AppColors.ink900,
      );

  // H2 — 22/1.2, Sora 600
  static TextStyle get h2 => _sora.copyWith(
        fontSize: 22,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.22, // -0.01em
        color: AppColors.ink900,
      );

  // H3 — 18/1.25, Sora 600
  static TextStyle get h3 => _sora.copyWith(
        fontSize: 18,
        height: 1.25,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.09, // -0.005em
        color: AppColors.ink900,
      );

  // Body — 16/1.45, Inter 400
  static TextStyle get body => _inter.copyWith(
        fontSize: 16,
        height: 1.45,
        fontWeight: FontWeight.w400,
        color: AppColors.ink700,
      );

  // Body medium — 16/1.45, Inter 500
  static TextStyle get bodyMedium => _inter.copyWith(
        fontSize: 16,
        height: 1.45,
        fontWeight: FontWeight.w500,
        color: AppColors.ink700,
      );

  // Small — 14/1.4, Inter 400
  static TextStyle get small => _inter.copyWith(
        fontSize: 14,
        height: 1.4,
        fontWeight: FontWeight.w400,
        color: AppColors.ink500,
      );

  // Caption — 12/1.3, Inter 500
  static TextStyle get caption => _inter.copyWith(
        fontSize: 12,
        height: 1.3,
        fontWeight: FontWeight.w500,
        color: AppColors.ink500,
      );

  // Button — 16/1, Inter 600
  static TextStyle get button => _inter.copyWith(
        fontSize: 16,
        height: 1.0,
        fontWeight: FontWeight.w600,
        color: AppColors.ink900,
      );

  // Overline — 11/1.2, Inter 600, uppercase
  static TextStyle get overline => _inter.copyWith(
        fontSize: 11,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.88, // 0.08em
        color: AppColors.ink500,
      );

  // Mono — 14/1.4, JetBrains Mono 500
  static TextStyle get mono => _jetBrainsMono.copyWith(
        fontSize: 14,
        height: 1.4,
        fontWeight: FontWeight.w500,
        color: AppColors.ink900,
      );
}
