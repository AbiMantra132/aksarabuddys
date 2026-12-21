import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import 'mascot_mood.dart';

/// Original geometric minimalist Jalak Bali (Bali Starling) mascot wrapped
/// in RepaintBoundary for 60/120fps isolation.
class JalakBaliMascot extends StatelessWidget {
  const JalakBaliMascot({
    super.key,
    this.size = 64,
    this.mood = MascotMood.idle,
  });

  final double size;
  final MascotMood mood;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return RepaintBoundary(
      child: Semantics(
        image: true,
        label: 'Maskot Jalak Bali (${mood.name})',
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _JalakBaliPainter(
              mood: mood,
              accent: c.accent,
              accentBright: c.accentBright,
              ink: c.inkPrimary,
              janurGold: c.janurGold,
            ),
          ),
        ),
      ),
    );
  }
}

class _JalakBaliPainter extends CustomPainter {
  const _JalakBaliPainter({
    required this.mood,
    required this.accent,
    required this.accentBright,
    required this.ink,
    required this.janurGold,
  });

  final MascotMood mood;
  final Color accent;
  final Color accentBright;
  final Color ink;
  final Color janurGold;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;

    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, h * 0.93), width: w * 0.56, height: h * 0.1),
      Paint()..color = accent.withValues(alpha: 0.18),
    );

    final tilt = mood == MascotMood.celebrating || mood == MascotMood.happy ? -0.06 : 0.0;
    final crest = Path()
      ..moveTo(w * 0.36, h * 0.24)
      ..quadraticBezierTo(w * (0.28 + tilt), h * 0.05, w * 0.54, h * 0.08)
      ..quadraticBezierTo(w * 0.48, h * 0.16, w * 0.58, h * 0.22)
      ..close();
    canvas.drawPath(crest, Paint()..color = Colors.white);
    canvas.drawPath(
      crest,
      Paint()
        ..color = accentBright
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.028,
    );

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.16, h * 0.18, w * 0.84, h * 0.88),
      Radius.circular(w * 0.34),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFEAF3FC)],
        ).createShader(body.outerRect),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..color = accent.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.025,
    );

    final wingPaint = Paint()..color = accent;
    final lift = mood == MascotMood.celebrating ? -h * 0.06 : 0.0;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.17, h * 0.62 + lift), width: w * 0.14, height: h * 0.26),
      wingPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.83, h * 0.62 + lift), width: w * 0.14, height: h * 0.26),
      wingPaint,
    );

    final mask = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.22, h * 0.34, w * 0.78, h * 0.56),
      Radius.circular(w * 0.16),
    );
    canvas.drawRRect(
      mask,
      Paint()..shader = LinearGradient(colors: [accentBright, accent]).createShader(mask.outerRect),
    );

    _drawEyes(canvas, w, h, cx);

    final beak = Path()
      ..moveTo(cx - w * 0.085, h * 0.57)
      ..lineTo(cx + w * 0.085, h * 0.57)
      ..quadraticBezierTo(cx, h * 0.70, cx - w * 0.085, h * 0.57)
      ..close();
    canvas.drawPath(beak, Paint()..color = janurGold);

    if (mood == MascotMood.streakActive || mood == MascotMood.celebrating) {
      canvas.drawCircle(Offset(cx, h * 0.77), w * 0.06, Paint()..color = janurGold);
    }
  }

  void _drawEyes(Canvas canvas, double w, double h, double cx) {
    final left = Offset(cx - w * 0.14, h * 0.45);
    final right = Offset(cx + w * 0.14, h * 0.45);
    final r = w * 0.072;
    if (mood == MascotMood.happy || mood == MascotMood.celebrating) {
      final arc = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = w * 0.045;
      canvas.drawArc(Rect.fromCircle(center: left, radius: r), math.pi * 1.1, math.pi * 0.8, false, arc);
      canvas.drawArc(Rect.fromCircle(center: right, radius: r), math.pi * 1.1, math.pi * 0.8, false, arc);
      return;
    }
    final white = Paint()..color = Colors.white;
    final pupil = Paint()..color = ink;
    final shift = mood == MascotMood.thinking ? -w * 0.025 : 0.0;
    for (final eye in [left, right]) {
      canvas.drawCircle(eye, r * 1.25, white);
      canvas.drawCircle(Offset(eye.dx, eye.dy + shift), r * 0.65, pupil);
      canvas.drawCircle(Offset(eye.dx - r * 0.22, eye.dy - r * 0.25), r * 0.24, white);
    }
  }

  @override
  bool shouldRepaint(covariant _JalakBaliPainter old) =>
      old.mood != mood || old.accent != accent;
}
