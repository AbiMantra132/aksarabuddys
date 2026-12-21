import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_tokens.dart';
import 'aksara_micro_visuals.dart';

/// Pure Blue & White Hero Card on Beranda with clean left-aligned vertical
/// typography (no awkward multi-line Row baseline wrap), live progress ring,
/// and natural Indonesian copywriting.
class BerandaHeroCard extends StatelessWidget {
  const BerandaHeroCard({
    super.key,
    required this.dueCount,
    required this.totalCount,
    required this.onStartStudy,
    required this.onAdvanceDay,
  });

  final int dueCount;
  final int totalCount;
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
                      'LATIHAN HARI INI',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: AppSpacingTokens.space8),
                    Text(
                      hasDue ? '$dueCount Aksara' : 'Semua Selesai',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 30,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.8,
                      ),
                    ),
                    const SizedBox(height: AppSpacingTokens.space4),
                    Text(
                      hasDue
                          ? 'Siap dipelajari hari ini'
                          : 'Target hari ini sudah tuntas',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.35,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                    const SizedBox(height: AppSpacingTokens.space8),
                    Text(
                      'Selesai $doneCount dari $totalCount aksara',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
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
