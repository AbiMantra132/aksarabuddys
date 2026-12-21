import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import 'aksara_micro_visuals.dart';

/// Pure Blue & White typographic Mastery Hero Banner for the Statistics screen
/// with custom-coded LeitnerRingProgress micro-animation (zero bird/emojis).
class StatsMasteryBanner extends StatelessWidget {
  const StatsMasteryBanner({
    super.key,
    required this.total,
    required this.dueCount,
    required this.mastered,
    required this.masteryRatio,
    required this.masteryPct,
  });

  final int total;
  final int dueCount;
  final int mastered;
  final double masteryRatio;
  final int masteryPct;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacingTokens.space24),
      decoration: BoxDecoration(
        gradient: c.accentGradient,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
        boxShadow: context.elevations.elevationRaised,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PROGRES HAFALAN',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                        color: Colors.white.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: AppSpacingTokens.space4),
                    Text(
                      masteryPct >= 50
                          ? 'Makin Mahir\nAksara Bali'
                          : 'Terus Naik\nke Tahap 5',
                      style: const TextStyle(
                        fontSize: 22,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacingTokens.space12),
              LeitnerRingProgress(
                value: masteryRatio,
                centerText: '$masteryPct%',
                subText: 'MAHIR',
                size: 86,
                inverted: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacingTokens.space20),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacingTokens.space12,
              horizontal: AppSpacingTokens.space8,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
            ),
            child: Row(
              children: [
                _HeroMetric(label: 'Total Kartu', value: '$total'),
                _HeroMetric(label: 'Jatuh Tempo', value: '$dueCount'),
                _HeroMetric(label: 'Mahir (K5)', value: '$mastered'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.84),
            ),
          ),
        ],
      ),
    );
  }
}
