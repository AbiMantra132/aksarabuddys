import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/tactile_button.dart';
import '../widgets/aksara_buddy_logo.dart';

/// Choreographed Pure Blue & White opening Splash Screen:
/// 1) "AksaraBuddy" reveals bold in the center.
/// 2) Wordmark glides upward and shrinks while the AksaraBuddy Logo reveals.
/// 3) For new users ([requireAction] = true), a single "Lanjut" CTA appears
///    leading directly into the mandatory placement questionnaire.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
    this.requireAction = false,
    this.duration = const Duration(milliseconds: 1900),
  });

  final VoidCallback onFinished;
  final bool requireAction;
  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  Timer? _autoTimer;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _done) return;
      _ctrl.forward();
      if (!widget.requireAction) {
        _autoTimer = Timer(widget.duration, _complete);
      }
    });
  }

  void _complete() {
    if (_done || !mounted) return;
    _done = true;
    _autoTimer?.cancel();
    HapticFeedback.mediumImpact();
    widget.onFinished();
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduced = MediaQuery.disableAnimationsOf(context);

    final titleFade = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.28, curve: Curves.easeOut),
    );
    final titleMove = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.36, 0.72, curve: Curves.easeInOutCubic),
    );
    final logoReveal = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.56, 0.86, curve: Curves.easeOutBack),
    );
    final ctaReveal = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.76, 1.0, curve: Curves.easeOutCubic),
    );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: c.accentGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacingTokens.space24),
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (context, _) {
                final fade = reduced ? 1.0 : titleFade.value;
                final move = reduced ? 1.0 : titleMove.value;
                final logoT = reduced ? 1.0 : logoReveal.value.clamp(0.0, 1.0);
                final ctaT = reduced ? 1.0 : ctaReveal.value.clamp(0.0, 1.0);

                final titleSize = lerpDouble(38, 22, move)!;
                final titleAlignY = lerpDouble(0.0, -0.84, move)!;
                final letterSpace = lerpDouble(-0.8, 0.4, move)!;

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Align(
                      alignment: Alignment(0, titleAlignY),
                      child: Opacity(
                        opacity: fade,
                        child: Transform.scale(
                          scale: 0.90 + 0.10 * fade,
                          child: Text(
                            'AksaraBuddy',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: titleSize,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: letterSpace,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Opacity(
                        opacity: logoT,
                        child: Transform.scale(
                          scale: 0.78 + 0.22 * logoT,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const AksaraBuddyLogo(size: 164),
                              const SizedBox(height: AppSpacingTokens.space20),
                              const Text(
                                'Belajar Aksara Bali',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: -0.6,
                                ),
                              ),
                              const SizedBox(height: AppSpacingTokens.space8),
                              Text(
                                'Hafal 75 aksara lebih terarah dengan 5 kotak Leitner',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white.withValues(alpha: 0.86),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (widget.requireAction)
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Opacity(
                          opacity: ctaT,
                          child: Transform.translate(
                            offset: Offset(0, (1 - ctaT) * 20),
                            child: IgnorePointer(
                              ignoring: ctaT < 0.8,
                              child: TactileButton(
                                label: 'Lanjut',
                                icon: Icons.arrow_forward_rounded,
                                secondary: true,
                                onPressed: _complete,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
