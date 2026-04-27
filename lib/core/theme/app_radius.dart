import 'package:flutter/material.dart';

/// Design tokens: border radii
class AppRadius {
  AppRadius._();

  static const double xs = 6; // Chips, badges
  static const double sm = 10; // Inputs
  static const double md = 16; // Cards
  static const double lg = 20; // Sheets
  static const double xl = 28; // Hero cards
  static const double pill = 999;

  static final BorderRadius xsBr = BorderRadius.circular(xs);
  static final BorderRadius smBr = BorderRadius.circular(sm);
  static final BorderRadius mdBr = BorderRadius.circular(md);
  static final BorderRadius lgBr = BorderRadius.circular(lg);
  static final BorderRadius xlBr = BorderRadius.circular(xl);
  static final BorderRadius pillBr = BorderRadius.circular(pill);
}
