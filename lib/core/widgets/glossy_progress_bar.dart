import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Chunky Duolingo-style tactile pill progress bar with solid vibrant fill,
/// crisp top highlight sheen, rounded caps, and optional milestone star.
class GlossyProgressBar extends StatelessWidget {
  const GlossyProgressBar({
    super.key,
    required this.value,
    this.height = 16,
    this.trackColor,
    this.fillColor,
    this.showMilestone = false,
  });

  final double value;
  final double height;
  final Color? trackColor;
  final Color? fillColor;
  final bool showMilestone;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final clamped = value.clamp(0.0, 1.0);
    final barFill = fillColor ?? c.accent;
    final barTrack = trackColor ?? c.surface;
    final visualWidth = clamped == 0 ? 0.0 : clamped.clamp(0.08, 1.0);

    final bar = Container(
      height: height,
      decoration: BoxDecoration(
        color: barTrack,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fillW = constraints.maxWidth * visualWidth;
          return Stack(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 360),
                curve: Curves.easeOutCubic,
                width: fillW,
                height: height,
                decoration: BoxDecoration(
                  color: barFill,
                  borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
                ),
                child: fillW >= 18
                    ? Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          margin: EdgeInsets.fromLTRB(6, height >= 14 ? 3 : 2, 6, 0),
                          height: height >= 14 ? 4 : 2.5,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.36),
                            borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
                          ),
                        ),
                      )
                    : null,
              ),
            ],
          );
        },
      ),
    );

    if (!showMilestone) return bar;
    return Row(
      children: [
        Expanded(child: bar),
        const SizedBox(width: AppSpacingTokens.space8),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: clamped >= 1.0 ? c.janurGold : barTrack,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.star_rounded,
            size: 18,
            color: clamped >= 1.0 ? c.inkPrimary : c.inkSecondary,
          ),
        ),
      ],
    );
  }
}
