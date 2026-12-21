import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/balinese_text.dart';

/// Custom-coded breathing concentric orbital rings around a Balinese glyph —
/// replaces cartoon PNG mascots on Splash, Landing, Empty, and Result screens.
class AksaraOrbitalVisual extends StatefulWidget {
  const AksaraOrbitalVisual({
    super.key,
    this.glyph = 'ᬳ',
    this.size = 152,
    this.inverted = true,
  });

  final String glyph;
  final double size;
  final bool inverted;

  @override
  State<AksaraOrbitalVisual> createState() => _AksaraOrbitalVisualState();
}

class _AksaraOrbitalVisualState extends State<AksaraOrbitalVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbit;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final disabled = MediaQuery.disableAnimationsOf(context);
    final ringColor = widget.inverted ? Colors.white : c.accent;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _orbit,
          builder: (context, child) => CustomPaint(
            painter: _OrbitPainter(
              t: disabled ? 0 : _orbit.value,
              color: ringColor,
            ),
            child: child,
          ),
          child: Center(
            child: Container(
              width: widget.size * 0.56,
              height: widget.size * 0.56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: widget.inverted
                    ? Colors.white.withValues(alpha: 0.16)
                    : c.accentSoft,
                shape: BoxShape.circle,
              ),
              child: BalineseText(
                widget.glyph,
                size: widget.size * 0.28,
                color: ringColor,
                semanticLabel: 'Aksara Bali',
                scaleDown: true,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  const _OrbitPainter({required this.t, required this.color});
  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final rOuter = size.shortestSide * 0.46;
    final rMid = size.shortestSide * 0.36;
    final breath = math.sin(t * math.pi * 2) * 3;

    canvas.drawCircle(
      c,
      rOuter + breath,
      Paint()
        ..color = color.withValues(alpha: 0.14)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    canvas.drawCircle(
      c,
      rMid - breath * 0.5,
      Paint()
        ..color = color.withValues(alpha: 0.24)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final a1 = t * math.pi * 2;
    final a2 = a1 + math.pi;
    canvas.drawCircle(
      Offset(
        c.dx + (rOuter + breath) * math.cos(a1),
        c.dy + (rOuter + breath) * math.sin(a1),
      ),
      4.5,
      Paint()..color = color.withValues(alpha: 0.88),
    );
    canvas.drawCircle(
      Offset(c.dx + rMid * math.cos(a2), c.dy + rMid * math.sin(a2)),
      3.0,
      Paint()..color = color.withValues(alpha: 0.55),
    );
  }

  @override
  bool shouldRepaint(_OrbitPainter old) => old.t != t;
}
