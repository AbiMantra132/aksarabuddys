import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';

export 'aksara_orbital_visual.dart';

/// Custom-coded animated circular progress ring with sweeping arc and subtle
/// glowing endpoint pulse — communicates real learning progress cleanly
/// without decorative cartoon mascots.
class LeitnerRingProgress extends StatefulWidget {
  const LeitnerRingProgress({
    super.key,
    required this.value,
    required this.centerText,
    required this.subText,
    this.size = 92,
    this.inverted = true,
  });

  final double value;
  final String centerText;
  final String subText;
  final double size;
  final bool inverted;

  @override
  State<LeitnerRingProgress> createState() => _LeitnerRingProgressState();
}

class _LeitnerRingProgressState extends State<LeitnerRingProgress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final disabled = MediaQuery.disableAnimationsOf(context);
    final fg = widget.inverted ? Colors.white : c.accent;
    final track = widget.inverted
        ? Colors.white.withValues(alpha: 0.22)
        : c.surface;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: RepaintBoundary(
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: widget.value.clamp(0.0, 1.0)),
          duration: disabled ? Duration.zero : const Duration(milliseconds: 520),
          curve: Curves.easeOutCubic,
          builder: (context, progress, child) {
            return AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) => CustomPaint(
                painter: _RingPainter(
                  progress: progress,
                  pulse: disabled ? 0 : _pulse.value,
                  trackColor: track,
                  fillColor: fg,
                ),
                child: child,
              ),
            );
          },
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.centerText,
                  style: TextStyle(
                    fontSize: widget.size * 0.24,
                    fontWeight: FontWeight.w800,
                    color: widget.inverted ? Colors.white : c.inkPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  widget.subText,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: widget.inverted
                        ? Colors.white.withValues(alpha: 0.8)
                        : c.inkSecondary,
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

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.pulse,
    required this.trackColor,
    required this.fillColor,
  });

  final double progress;
  final double pulse;
  final Color trackColor;
  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - 6;
    const stroke = 7.0;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );

    final sweep = math.max(0.14, progress * math.pi * 2);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );

    final tipAngle = -math.pi / 2 + sweep;
    final tip = Offset(
      center.dx + radius * math.cos(tipAngle),
      center.dy + radius * math.sin(tipAngle),
    );
    canvas.drawCircle(
      tip,
      4.5 + pulse * 2.5,
      Paint()..color = fillColor.withValues(alpha: 0.28 * (1 - pulse * 0.4)),
    );
    canvas.drawCircle(tip, 3.5, Paint()..color = fillColor);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.pulse != pulse;
}
