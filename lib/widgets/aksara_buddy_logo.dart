import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/balinese_text.dart';

/// Custom-coded AksaraBuddy emblem: rounded white squircle crest carrying the
/// Balinese "A Kara" glyph (ᬅ) surrounded by breathing concentric orbital rings.
class AksaraBuddyLogo extends StatefulWidget {
  const AksaraBuddyLogo({super.key, this.size = 152});
  final double size;

  @override
  State<AksaraBuddyLogo> createState() => _AksaraBuddyLogoState();
}

class _AksaraBuddyLogoState extends State<AksaraBuddyLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduced = MediaQuery.disableAnimationsOf(context);
    final badgeSize = widget.size * 0.54;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, _) => CustomPaint(
                size: Size.square(widget.size),
                painter: _LogoOrbitPainter(progress: reduced ? 0.15 : _ctrl.value),
              ),
            ),
          ),
          Container(
            width: badgeSize,
            height: badgeSize,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(badgeSize * 0.30),
              boxShadow: [
                BoxShadow(
                  color: c.accentLip.withValues(alpha: 0.4),
                  offset: const Offset(0, 8),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: badgeSize * 0.14,
                  right: badgeSize * 0.14,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: c.accent.withValues(alpha: 0.22),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                BalineseText(
                  'ᬅ',
                  size: badgeSize * 0.46,
                  color: c.accent,
                  semanticLabel: 'Logo AksaraBuddy',
                  scaleDown: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoOrbitPainter extends CustomPainter {
  const _LogoOrbitPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final pulse = 1.0 + math.sin(progress * math.pi * 2) * 0.035;
    final r1 = size.width * 0.36 * pulse;
    final r2 = size.width * 0.46 * (2.0 - pulse);

    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white.withValues(alpha: 0.24);
    canvas.drawCircle(center, r1, ringPaint);
    canvas.drawCircle(
      center,
      r2,
      ringPaint..color = Colors.white.withValues(alpha: 0.14),
    );

    final angle1 = progress * math.pi * 2 - math.pi / 4;
    final angle2 = -progress * math.pi * 2 + math.pi * 0.75;
    final dot1 = Offset(center.dx + math.cos(angle1) * r1, center.dy + math.sin(angle1) * r1);
    final dot2 = Offset(center.dx + math.cos(angle2) * r2, center.dy + math.sin(angle2) * r2);

    canvas.drawCircle(dot1, 4.0, Paint()..color = Colors.white.withValues(alpha: 0.9));
    canvas.drawCircle(dot2, 2.8, Paint()..color = Colors.white.withValues(alpha: 0.6));
  }

  @override
  bool shouldRepaint(covariant _LogoOrbitPainter old) => old.progress != progress;
}
