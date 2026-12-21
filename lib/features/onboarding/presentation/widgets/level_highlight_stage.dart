import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../models/learning_level.dart';

/// Pure Blue & White typographic Level Highlight Card (zero mascots/emojis).
class LevelHighlightStage extends StatelessWidget {
  const LevelHighlightStage({
    super.key,
    required this.level,
    required this.isRecommended,
  });

  final LearningLevel level;
  final bool isRecommended;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacingTokens.space24),
      decoration: BoxDecoration(
        gradient: c.accentGradient,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
        boxShadow: context.elevations.elevationRaised,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isRecommended) ...[
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacingTokens.space12,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(
                  AppSpacingTokens.radiusFull,
                ),
              ),
              child: const Text(
                'REKOMENDASI UNTUKMU',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.9,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: AppSpacingTokens.space12),
          ],
          Text(
            'Level ${level.label}',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: AppSpacingTokens.space8),
          Text(
            level.headline,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.3,
            ),
          ),
          const SizedBox(height: AppSpacingTokens.space8),
          Text(
            level.description,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 1.45,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}
