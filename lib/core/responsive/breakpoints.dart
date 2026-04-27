import 'package:flutter/widgets.dart';

/// Responsive breakpoints for adaptive layouts.
enum DeviceType { phone, tablet }

enum Orientation { portrait, landscape }

class Breakpoints {
  Breakpoints._();

  static const double phoneMax = 600;
  static const double tabletMax = 1200;
  static const double maxContentWidth = 600;
  static const double tabletContentWidth = 840;
}

class ResponsiveInfo {
  final DeviceType deviceType;
  final bool isLandscape;
  final double screenWidth;
  final double screenHeight;

  const ResponsiveInfo({
    required this.deviceType,
    required this.isLandscape,
    required this.screenWidth,
    required this.screenHeight,
  });

  bool get isPhone => deviceType == DeviceType.phone;
  bool get isTablet => deviceType == DeviceType.tablet;
  bool get isPhoneLandscape => isPhone && isLandscape;

  double get contentMaxWidth {
    if (isTablet) return Breakpoints.tabletContentWidth;
    return Breakpoints.maxContentWidth;
  }

  /// Scaled spacing for tablets (1.25x)
  double spacing(double base) => isTablet ? base * 1.25 : base;

  factory ResponsiveInfo.of(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final shortestSide = size.shortestSide;
    return ResponsiveInfo(
      deviceType:
          shortestSide >= Breakpoints.phoneMax ? DeviceType.tablet : DeviceType.phone,
      isLandscape: size.width > size.height,
      screenWidth: size.width,
      screenHeight: size.height,
    );
  }
}
