import 'package:flutter/material.dart';

/// Design tokens: colors mapped from colors_and_type.css
class AppColors {
  AppColors._();

  // Brand — Lime ("Spark")
  static const lime50 = Color(0xFFF4FFE0);
  static const lime100 = Color(0xFFE8FFC2);
  static const lime200 = Color(0xFFD6FF8A);
  static const lime300 = Color(0xFFC7FF5C);
  static const lime400 = Color(0xFFB8FF3C); // PRIMARY
  static const lime500 = Color(0xFF9EE817);
  static const lime600 = Color(0xFF7BC400);
  static const lime700 = Color(0xFF588D00);

  // Brand — Orange ("Ember")
  static const orange50 = Color(0xFFFFF1EA);
  static const orange100 = Color(0xFFFFD9C4);
  static const orange300 = Color(0xFFFF9466);
  static const orange500 = Color(0xFFFF6B35); // SECONDARY
  static const orange600 = Color(0xFFE04E18);
  static const orange700 = Color(0xFFB33A0F);

  // Neutrals (warm)
  static const ink900 = Color(0xFF0E1014); // Primary text
  static const ink700 = Color(0xFF2A2D33); // Secondary text
  static const ink500 = Color(0xFF6B7079); // Tertiary text
  static const ink300 = Color(0xFFB5B9C0); // Disabled
  static const ink200 = Color(0xFFDFE2E6); // Borders
  static const ink100 = Color(0xFFECEEF1); // Subtle surfaces
  static const ink50 = Color(0xFFF5F6F8); // Card bg on canvas

  static const canvas = Color(0xFFFAFAF7); // App background
  static const surface = Color(0xFFFFFFFF); // Cards

  // Semantic
  static const success = Color(0xFF2BB673);
  static const warning = Color(0xFFF2B233);
  static const danger = Color(0xFFE0463C);
  static const info = Color(0xFF3B7FE0);
}
