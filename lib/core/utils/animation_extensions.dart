import 'package:flutter/widgets.dart';

extension AccessibleAnimationContext on BuildContext {
  Duration animatedDuration(Duration base) =>
      MediaQuery.disableAnimationsOf(this) ? Duration.zero : base;
}
