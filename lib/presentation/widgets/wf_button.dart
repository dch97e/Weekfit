import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

enum WfButtonVariant { primary, secondary, ghost }

class WfButton extends StatefulWidget {
  final String label;
  final WfButtonVariant variant;
  final VoidCallback? onPressed;
  final bool fullWidth;
  final IconData? icon;

  const WfButton({
    super.key,
    required this.label,
    this.variant = WfButtonVariant.primary,
    this.onPressed,
    this.fullWidth = true,
    this.icon,
  });

  @override
  State<WfButton> createState() => _WfButtonState();
}

class _WfButtonState extends State<WfButton> {
  bool _isPressed = false;

  bool get _isDisabled => widget.onPressed == null;

  Color get _backgroundColor {
    switch (widget.variant) {
      case WfButtonVariant.primary:
        return AppColors.lime400;
      case WfButtonVariant.secondary:
        return AppColors.ink900;
      case WfButtonVariant.ghost:
        return Colors.transparent;
    }
  }

  Color get _foregroundColor {
    switch (widget.variant) {
      case WfButtonVariant.primary:
        return AppColors.ink900;
      case WfButtonVariant.secondary:
        return Colors.white;
      case WfButtonVariant.ghost:
        return AppColors.ink900;
    }
  }

  List<BoxShadow>? get _shadow {
    if (widget.variant == WfButtonVariant.primary && !_isDisabled) {
      return AppShadows.shadowAccent;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _isDisabled ? null : (_) => setState(() => _isPressed = true),
      onTapUp: _isDisabled ? null : (_) => setState(() => _isPressed = false),
      onTapCancel: _isDisabled ? null : () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 80),
        curve: const Cubic(0.2, 0.8, 0.2, 1),
        child: AnimatedOpacity(
          opacity: _isDisabled ? 0.4 : 1.0,
          duration: const Duration(milliseconds: 140),
          child: Container(
            width: widget.fullWidth ? double.infinity : null,
            height: AppSpacing.tapTarget,
            padding: const EdgeInsets.symmetric(horizontal: 28),
            decoration: BoxDecoration(
              color: _backgroundColor,
              borderRadius: AppRadius.pillBr,
              border: widget.variant == WfButtonVariant.ghost
                  ? Border.all(color: AppColors.ink900, width: 1.5)
                  : null,
              boxShadow: _shadow,
            ),
            child: Row(
              mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  Icon(widget.icon, size: 18, color: _foregroundColor),
                  const SizedBox(width: 8),
                ],
                Text(
                  widget.label,
                  style: AppTypography.button.copyWith(color: _foregroundColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
