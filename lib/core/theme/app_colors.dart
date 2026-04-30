import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.spark,
    required this.sparkInk,
    required this.sparkMuted,
    required this.ember,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.error,
    required this.feedbackEasy,
    required this.feedbackHard,
  });

  const AppColors.light()
      : spark = const Color(0xFFC84A1F),
        sparkInk = const Color(0xFFA8390F),
        sparkMuted = const Color(0x1FC84A1F),
        ember = const Color(0xFF5E7C40),
        background = const Color(0xFFFAF7F2),
        surface = const Color(0xFFFFFFFF),
        surfaceVariant = const Color(0xFFF0EBE3),
        border = const Color(0xFFE5DFD4),
        borderStrong = const Color(0xFF948A72),
        textPrimary = const Color(0xFF1A1714),
        textSecondary = const Color(0xFF5C544A),
        textDisabled = const Color(0xFF8A8377),
        error = const Color(0xFFB91C1C),
        feedbackEasy = const Color(0xFFC9D9B5),
        feedbackHard = const Color(0xFFE8B8A8);

  const AppColors.dark()
      : spark = const Color(0xFFFF7849),
        sparkInk = const Color(0xFFFF8E63),
        sparkMuted = const Color(0x29FF7849),
        ember = const Color(0xFF9FB870),
        background = const Color(0xFF14110E),
        surface = const Color(0xFF1F1B16),
        surfaceVariant = const Color(0xFF2A251F),
        border = const Color(0xFF3A342B),
        borderStrong = const Color(0xFF7A7060),
        textPrimary = const Color(0xFFF5F1EA),
        textSecondary = const Color(0xFFC4BBAA),
        textDisabled = const Color(0xFF7A7264),
        error = const Color(0xFFEF4444),
        feedbackEasy = const Color(0xFF3D5230),
        feedbackHard = const Color(0xFF6B4233);

  final Color spark;
  final Color sparkInk;
  final Color sparkMuted;
  final Color ember;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color border;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;
  final Color error;
  final Color feedbackEasy;
  final Color feedbackHard;

  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>()!;

  @override
  AppColors copyWith({
    Color? spark,
    Color? sparkInk,
    Color? sparkMuted,
    Color? ember,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? border,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? error,
    Color? feedbackEasy,
    Color? feedbackHard,
  }) =>
      AppColors(
        spark: spark ?? this.spark,
        sparkInk: sparkInk ?? this.sparkInk,
        sparkMuted: sparkMuted ?? this.sparkMuted,
        ember: ember ?? this.ember,
        background: background ?? this.background,
        surface: surface ?? this.surface,
        surfaceVariant: surfaceVariant ?? this.surfaceVariant,
        border: border ?? this.border,
        borderStrong: borderStrong ?? this.borderStrong,
        textPrimary: textPrimary ?? this.textPrimary,
        textSecondary: textSecondary ?? this.textSecondary,
        textDisabled: textDisabled ?? this.textDisabled,
        error: error ?? this.error,
        feedbackEasy: feedbackEasy ?? this.feedbackEasy,
        feedbackHard: feedbackHard ?? this.feedbackHard,
      );

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      spark: Color.lerp(spark, other.spark, t)!,
      sparkInk: Color.lerp(sparkInk, other.sparkInk, t)!,
      sparkMuted: Color.lerp(sparkMuted, other.sparkMuted, t)!,
      ember: Color.lerp(ember, other.ember, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      error: Color.lerp(error, other.error, t)!,
      feedbackEasy: Color.lerp(feedbackEasy, other.feedbackEasy, t)!,
      feedbackHard: Color.lerp(feedbackHard, other.feedbackHard, t)!,
    );
  }
}
