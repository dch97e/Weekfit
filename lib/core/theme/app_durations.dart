import 'package:flutter/animation.dart';

/// Design tokens: animation durations and curves
class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 140);
  static const Duration base = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 360);
}

class AppCurves {
  AppCurves._();

  static const easeOut = Cubic(0.2, 0.8, 0.2, 1);
  static const spring = Cubic(0.34, 1.56, 0.64, 1);
}
