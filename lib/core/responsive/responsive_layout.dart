import 'package:flutter/widgets.dart';

import 'breakpoints.dart';

/// Widget that provides different layouts based on device type.
class ResponsiveLayout extends StatelessWidget {
  final Widget phone;
  final Widget? phoneLandscape;
  final Widget? tablet;
  final Widget? tabletLandscape;

  const ResponsiveLayout({
    super.key,
    required this.phone,
    this.phoneLandscape,
    this.tablet,
    this.tabletLandscape,
  });

  @override
  Widget build(BuildContext context) {
    final info = ResponsiveInfo.of(context);

    if (info.isTablet && info.isLandscape && tabletLandscape != null) {
      return tabletLandscape!;
    }
    if (info.isTablet && tablet != null) {
      return tablet!;
    }
    if (info.isPhoneLandscape && phoneLandscape != null) {
      return phoneLandscape!;
    }
    return phone;
  }
}

/// Centers content with max width for large screens.
class ContentConstraint extends StatelessWidget {
  final Widget child;
  final double? maxWidth;

  const ContentConstraint({super.key, required this.child, this.maxWidth});

  @override
  Widget build(BuildContext context) {
    final info = ResponsiveInfo.of(context);
    final max = maxWidth ?? info.contentMaxWidth;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: max),
        child: child,
      ),
    );
  }
}
