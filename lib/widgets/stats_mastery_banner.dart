import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import 'aksara_micro_visuals.dart';

/// Pure Blue & White Mastery Hero Banner for the Statistics screen with
/// natural Indonesian copywriting and consistent typography scale.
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
                      'RINGKASAN HAFALAN',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: AppSpacingTokens.space4),
                    Text(
                      masteryPct >= 50
                          ? 'Hafalan Aksara\nSemakin Kuat'
                          : 'Progres Hafalan\nAksara Bali',
                      style: const TextStyle(
                        fontSize: 22,
                        height: 1.2,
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
                subText: 'HAFAL',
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
                _HeroMetric(label: 'Total Aksara', value: '$total'),
                _HeroMetric(label: 'Siap Belajar', value: '$dueCount'),
                _HeroMetric(label: 'Sudah Hafal', value: '$mastered'),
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
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.86),
            ),
          ),
        ],
      ),
    );
  }
}
