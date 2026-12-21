import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../models/learning_level.dart';
import '../../../mascot/jalak_bali_mascot.dart';
import '../../../mascot/mascot_mood.dart';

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
      padding: const EdgeInsets.all(AppSpacingTokens.space20),
      decoration: BoxDecoration(
        gradient: c.accentGradient,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
        boxShadow: context.elevations.elevationRaised,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const JalakBaliMascot(size: 54, mood: MascotMood.celebrating),
              const SizedBox(width: AppSpacingTokens.space12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isRecommended)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Text(
                          '★ REKOMENDASI',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.7,
                            color: c.janurGold,
                          ),
                        ),
                      ),
                    Text(
                      'Level ${level.label}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacingTokens.space12),
          Text(
            level.headline,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppSpacingTokens.space4),
          Text(
            level.description,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.4,
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}
