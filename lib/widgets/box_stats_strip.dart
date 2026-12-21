import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../models/leitner_stage.dart';

/// Compact 5-box Leitner count visualization using centralized color tokens
/// and >= 48dp touch targets.
class BoxStatsStrip extends StatelessWidget {
  const BoxStatsStrip({
    super.key,
    required this.counts,
    required this.onOpenDetail,
  });

  final List<int> counts;
  final VoidCallback onOpenDetail;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final total = counts.fold<int>(0, (sum, n) => sum + n);
    final barColors = [
      c.accentBright,
      c.accent,
      c.accent,
      c.accentBright,
      c.success,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Statistik Kotak Leitner',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: c.inkPrimary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacingTokens.space8),
            TextButton(
              onPressed: onOpenDetail,
              style: TextButton.styleFrom(
                minimumSize: const Size(
                  AppSpacingTokens.minTouchTarget,
                  AppSpacingTokens.minTouchTarget,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacingTokens.space8,
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Detail',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(width: 2),
                  Icon(Icons.chevron_right_rounded, size: 18),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: [
            for (var i = 0; i < counts.length; i++) ...[
              if (i > 0) const SizedBox(width: AppSpacingTokens.space8),
              Expanded(
                child: Semantics(
                  button: true,
                  label: 'Kotak ${i + 1} berisi ${counts[i]} kartu, ketuk untuk detail',
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppSpacingTokens.radius12),
                    onTap: onOpenDetail,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: AppSpacingTokens.minTouchTarget,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacingTokens.space4,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${counts[i]}',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: counts[i] > 0
                                    ? barColors[i]
                                    : c.inkSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacingTokens.space4),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppSpacingTokens.radiusFull,
                              ),
                              child: Container(
                                height: 6,
                                width: double.infinity,
                                color: c.surfaceHigh,
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: total == 0
                                      ? 0
                                      : (counts[i] / total).clamp(0.0, 1.0),
                                  child: Container(color: barColors[i]),
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacingTokens.space4),
                            Text(
                              LeitnerStage.forBox(i + 1).shortLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: c.inkSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
