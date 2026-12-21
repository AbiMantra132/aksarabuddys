import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../features/mascot/jalak_bali_mascot.dart';
import '../features/mascot/mascot_mood.dart';

enum ClayMascotKind { learner, jalak }

/// Renders our transparent 3D clay Balinese mascot PNGs inside a
/// RepaintBoundary with a subtle reduced-motion-aware floating bob.
class ClayMascotImage extends StatefulWidget {
  const ClayMascotImage({
    super.key,
    required this.kind,
    required this.height,
    this.animate = true,
  });

  final ClayMascotKind kind;
  final double height;
  final bool animate;

  String get _assetPath => switch (kind) {
    ClayMascotKind.learner => 'assets/images/mascot_learner.png',
    ClayMascotKind.jalak => 'assets/images/mascot_jalak.png',
  };

  @override
  State<ClayMascotImage> createState() => _ClayMascotImageState();
}

class _ClayMascotImageState extends State<ClayMascotImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bob;

  @override
  void initState() {
    super.initState();
    _bob = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    if (widget.animate) _bob.repeat();
  }

  @override
  void dispose() {
    _bob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.disableAnimationsOf(context) || !widget.animate;
    final img = Image.asset(
      widget._assetPath,
      height: widget.height,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, _, _) =>
          JalakBaliMascot(size: widget.height * 0.8, mood: MascotMood.happy),
    );
    if (disabled) return img;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _bob,
        builder: (context, child) {
          final dy = math.sin(_bob.value * math.pi * 2) * 4;
          return Transform.translate(offset: Offset(0, dy), child: child);
        },
        child: img,
      ),
    );
  }
}
