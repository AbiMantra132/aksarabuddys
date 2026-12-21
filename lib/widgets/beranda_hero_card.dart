import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_tokens.dart';
import 'aksara_micro_visuals.dart';

/// Pure Blue & White typographic Hero Card on Beranda with giant numeral scale,
/// custom-coded live progress ring micro-animation, and crisp white pill CTA.
class BerandaHeroCard extends StatelessWidget {
  const BerandaHeroCard({
    super.key,
    required this.dueCount,
    required this.totalCount,
    required this.activeStageLabel,
    required this.onStartStudy,
    required this.onAdvanceDay,
  });

  final int dueCount;
  final int totalCount;
  final String activeStageLabel;
  final VoidCallback onStartStudy;
  final VoidCallback onAdvanceDay;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final hasDue = dueCount > 0;
    final doneCount = (totalCount - dueCount).clamp(0, totalCount);
    final ratio = totalCount == 0 ? 1.0 : doneCount / totalCount;
    final pct = (ratio * 100).round();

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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$activeStageLabel · HARI INI',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                        color: Colors.white.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: AppSpacingTokens.space8),
                    if (hasDue)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '$dueCount',
                            style: const TextStyle(
                              fontSize: 44,
                              height: 1.0,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: -1.5,
                            ),
                          ),
                          const SizedBox(width: AppSpacingTokens.space8),
                          Expanded(
                            child: Text(
                              'kartu\njatuh tempo',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.2,
                                fontWeight: FontWeight.w700,
                                color: Colors.white.withValues(alpha: 0.92),
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      const Text(
                        'Target Hari Ini\nTuntas',
                        style: TextStyle(
                          fontSize: 24,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                    const SizedBox(height: AppSpacingTokens.space8),
                    Text(
                      hasDue
                          ? 'Selesai $doneCount dari $totalCount kartu hari ini'
                          : 'Semua jadwal hari ini sudah dipelajari.',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacingTokens.space12),
              LeitnerRingProgress(
                value: ratio,
                centerText: '$pct%',
                subText: 'SELESAI',
                size: 88,
                inverted: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacingTokens.space20),
          SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: () {
                HapticFeedback.mediumImpact();
                hasDue ? onStartStudy() : onAdvanceDay();
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: c.accent,
                shape: const StadiumBorder(),
              ),
              icon: Icon(
                hasDue ? Icons.play_arrow_rounded : Icons.fast_forward_rounded,
                size: 22,
              ),
              label: Text(
                hasDue ? 'LANJUT BELAJAR' : 'MAJUKAN +1 HARI',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
