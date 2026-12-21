import 'dart:async';

import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/tactile_tile.dart';
import '../widgets/aksara_micro_visuals.dart';

/// Pure Blue & White typographic splash screen with custom-coded breathing
/// orbital Balinese glyph micro-animation (zero cartoon PNGs).
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
    this.duration = const Duration(milliseconds: 1800),
  });

  final VoidCallback onFinished;
  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _timer;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _done) return;
      _controller.forward();
      _timer = Timer(widget.duration, _complete);
    });
  }

  void _complete() {
    if (_done || !mounted) return;
    _done = true;
    _timer?.cancel();
    widget.onFinished();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _complete,
      child: Scaffold(
        backgroundColor: c.accent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacingTokens.space24),
            child: Column(
              children: [
                const Spacer(),
                const AksaraOrbitalVisual(
                  glyph: 'ᬳ',
                  size: 176,
                  inverted: true,
                ),
                const SizedBox(height: AppSpacingTokens.space24),
                Text(
                  'SELAMAT DATANG DI',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.6,
                    color: Colors.white.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space4),
                const Text(
                  'Belajar Aksara Bali',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space8),
                Text(
                  'Cara seru mengenal & membaca Aksara Bali',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.86),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacingTokens.space32,
                  ),
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) => GlossyProgressBar(
                      value: _controller.value,
                      height: 10,
                      trackColor: Colors.white.withValues(alpha: 0.24),
                      fillColor: Colors.white,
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
