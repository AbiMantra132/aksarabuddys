import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../models/leitner_stage.dart';

/// Playful 3D Bento Vertical Capsule Bar Chart matching Beranda's exact 5-Box
/// high-saturation palette, chunky rounded capsules, and crisp glossy sheen.
class VerticalBoxChart extends StatelessWidget {
  const VerticalBoxChart({super.key, required this.counts});

  final List<int> counts;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final maxCount = counts.fold<int>(1, (m, v) => v > m ? v : m);

    return Container(
      padding: const EdgeInsets.all(AppSpacingTokens.space20),
      decoration: BoxDecoration(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
        border: Border.all(color: c.outlineVariant, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Distribusi Kartu per Kotak',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                  ),
                ),
              ),
              Text(
                'Kotak 1–5',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: c.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacingTokens.space16),
          SizedBox(
            height: 174,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final stage in LeitnerStage.all) ...[
                  if (stage.box > 1)
                    const SizedBox(width: AppSpacingTokens.space8),
                  Expanded(
                    child: _CapsuleBarColumn(
                      stage: stage,
                      count: counts[stage.box - 1],
                      ratio: counts[stage.box - 1] / maxCount,
                      color: c.boxColor(stage.box),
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

class _CapsuleBarColumn extends StatelessWidget {
  const _CapsuleBarColumn({
    required this.stage,
    required this.count,
    required this.ratio,
    required this.color,
  });

  final LeitnerStage stage;
  final int count;
  final double ratio;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    const trackHeight = 100.0;
    final fillHeight = count == 0
        ? 12.0
        : (24.0 + ((trackHeight - 24.0) * ratio.clamp(0.0, 1.0)));

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '$count',
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
            color: count > 0 ? c.inkPrimary : c.inkSecondary,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 36,
          height: trackHeight,
          alignment: Alignment.bottomCenter,
          decoration: BoxDecoration(
            color: c.surfaceLow,
            borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 380),
            curve: Curves.easeOutBack,
            width: 36,
            height: fillHeight,
            decoration: BoxDecoration(
              color: count > 0 ? color : c.surface,
              borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
            ),
            child: count > 0
                ? Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      margin: const EdgeInsets.only(top: 5),
                      width: 16,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(
                          AppSpacingTokens.radiusFull,
                        ),
                      ),
                    ),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'K${stage.box}',
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: c.inkPrimary,
          ),
        ),
        Text(
          '${stage.intervalDays}h',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: c.inkSecondary,
          ),
        ),
      ],
    );
  }
}
