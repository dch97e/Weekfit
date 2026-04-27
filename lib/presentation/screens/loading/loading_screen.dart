import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../providers/plan_provider.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  int _msgIndex = 0;
  double _progress = 0;
  Timer? _msgTimer;
  Timer? _progressTimer;

  List<String> _messages(S l) => [
        l.loadingMsg1,
        l.loadingMsg2,
        l.loadingMsg3,
        l.loadingMsg4,
        l.loadingMsg5,
      ];

  @override
  void initState() {
    super.initState();
    _msgTimer = Timer.periodic(const Duration(milliseconds: 1800), (_) {
      setState(() => _msgIndex = (_msgIndex + 1) % 5);
    });
    _progressTimer = Timer.periodic(const Duration(milliseconds: 80), (_) {
      if (_progress >= 100) {
        _progressTimer?.cancel();
        return;
      }
      setState(() => _progress = (_progress + 2).clamp(0, 100));
    });
  }

  @override
  void dispose() {
    _msgTimer?.cancel();
    _progressTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final planProvider = context.watch<PlanProvider>();

    // Navigate when plan is ready and progress bar is full
    if (planProvider.hasPlan && _progress >= 100) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go('/home');
      });
    }

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: ContentConstraint(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Pulsing logo
                _PulsingLogo(),
                const SizedBox(height: 32),
                Text(
                  l.loadingTitle,
                  style: AppTypography.h1.copyWith(fontSize: 26),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    _messages(l)[_msgIndex],
                    key: ValueKey(_msgIndex),
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.ink500),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),
                // Progress bar
                SizedBox(
                  width: 240,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: _progress / 100,
                      minHeight: 6,
                      backgroundColor: AppColors.ink100,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(AppColors.ink900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PulsingLogo extends StatefulWidget {
  @override
  State<_PulsingLogo> createState() => _PulsingLogoState();
}

class _PulsingLogoState extends State<_PulsingLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) => Transform.scale(
              scale: 1.0 + _controller.value * 0.6,
              child: Opacity(
                opacity: (1.0 - _controller.value) * 0.5,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.lime400,
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: AppColors.ink900,
              borderRadius: BorderRadius.circular(24),
            ),
            alignment: Alignment.center,
            child: _buildBars(),
          ),
        ],
      ),
    );
  }

  Widget _buildBars() {
    final heights = [36.0, 28.0, 20.0, 32.0, 20.0, 28.0, 36.0];
    final colors = [
      Colors.white,
      Colors.white,
      Colors.white,
      AppColors.lime400,
      Colors.white,
      Colors.white,
      Colors.white,
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(7, (i) {
        return Container(
          width: 4,
          height: heights[i] * 0.55,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          decoration: BoxDecoration(
            color: colors[i],
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}
