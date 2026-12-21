import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import 'mascot_mood.dart';

/// Clean typographic feedback banner (pure Blue & White, zero cartoon mascot).
class MascotBubble extends StatelessWidget {
  const MascotBubble({
    super.key,
    required this.mood,
    required this.message,
    this.subtitle,
    this.mascotSize = 40,
  });

  final MascotMood mood;
  final String message;
  final String? subtitle;
  final double mascotSize;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final positive = mood == MascotMood.happy || mood == MascotMood.celebrating;
    final iconColor = positive ? c.success : c.accent;
    final iconBg = positive ? c.successBg : c.accentSoft;

    return Container(
      padding: const EdgeInsets.all(AppSpacingTokens.space16),
      decoration: BoxDecoration(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
        border: Border.all(color: c.outlineVariant, width: 1.2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(
              positive ? Icons.check_rounded : Icons.lightbulb_outline_rounded,
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSpacingTokens.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                    height: 1.25,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: c.inkSecondary,
                      height: 1.35,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
