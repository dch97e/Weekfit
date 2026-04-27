import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../responsive/breakpoints.dart';

/// Reusable logo widget that renders the WeekFit brand mark or wordmark.
///
/// Supports three preset sizes and responsive scaling for tablets.
/// Uses SVG assets for crisp rendering at all resolutions.
enum LogoVariant { mark, wordmark }

class AppLogo extends StatelessWidget {
  final double height;
  final LogoVariant variant;
  final bool responsiveScale;

  const AppLogo._({
    super.key,
    required this.height,
    this.variant = LogoVariant.mark,
    this.responsiveScale = true,
  });

  /// 48px on phone, scales on tablet
  const AppLogo.small({Key? key})
      : this._(key: key, height: 48);

  /// 96px on phone, scales on tablet
  const AppLogo.medium({Key? key})
      : this._(key: key, height: 96);

  /// 128px on phone, scales on tablet
  const AppLogo.large({Key? key})
      : this._(key: key, height: 128);

  /// Wordmark (mark + text) at specified height
  const AppLogo.wordmark({Key? key, double height = 48})
      : this._(key: key, height: height, variant: LogoVariant.wordmark);

  /// Custom size with explicit height
  const AppLogo.custom({Key? key, required double height, LogoVariant variant = LogoVariant.mark})
      : this._(key: key, height: height, variant: variant);

  String get _assetPath {
    switch (variant) {
      case LogoVariant.mark:
        return 'assets/logo-mark.svg';
      case LogoVariant.wordmark:
        return 'assets/logo-wordmark.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = ResponsiveInfo.of(context);
    final scaledHeight = responsiveScale ? info.spacing(height) : height;

    return Semantics(
      label: 'WeekFit logo',
      image: true,
      child: SvgPicture.asset(
        _assetPath,
        height: scaledHeight,
        fit: BoxFit.contain,
      ),
    );
  }
}
