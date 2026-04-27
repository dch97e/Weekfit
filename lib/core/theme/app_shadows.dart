import 'package:flutter/material.dart';

/// Design tokens: elevation shadows
class AppShadows {
  AppShadows._();

  static const shadow1 = [
    BoxShadow(
      offset: Offset(0, 1),
      blurRadius: 2,
      color: Color(0x0A0E1014),
    ),
    BoxShadow(
      offset: Offset(0, 1),
      blurRadius: 1,
      color: Color(0x080E1014),
    ),
  ];

  static const shadow2 = [
    BoxShadow(
      offset: Offset(0, 4),
      blurRadius: 12,
      color: Color(0x0F0E1014),
    ),
    BoxShadow(
      offset: Offset(0, 2),
      blurRadius: 4,
      color: Color(0x0A0E1014),
    ),
  ];

  static const shadow3 = [
    BoxShadow(
      offset: Offset(0, 12),
      blurRadius: 32,
      color: Color(0x140E1014),
    ),
    BoxShadow(
      offset: Offset(0, 4),
      blurRadius: 8,
      color: Color(0x0A0E1014),
    ),
  ];

  static const shadowAccent = [
    BoxShadow(
      offset: Offset(0, 8),
      blurRadius: 24,
      color: Color(0x66B8FF3C),
    ),
  ];
}
