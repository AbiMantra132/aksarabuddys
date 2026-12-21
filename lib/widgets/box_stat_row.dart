import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/balinese_text.dart';
import '../core/widgets/tactile_tile.dart';
import '../models/aksara_card.dart';
import '../models/leitner_stage.dart';

/// Redesigned pure-white Statistics breakdown card for each Leitner box:
/// clean alignment, high-contrast soft-blue pills & progress track, and crisp
/// Balinese script preview chips.
class BoxStatRow extends StatelessWidget {
  const BoxStatRow({
    super.key,
    required this.box,
    required this.intervalDays,
    required this.cards,
    required this.totalCards,
  });

  final int box;
  final int intervalDays;
  final List<AksaraCard> cards;
  final int totalCards;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = Theme.of(context).textTheme;
    final stage = LeitnerStage.forBox(box);
    final ratio = totalCards == 0 ? 0.0 : cards.length / totalCards;
    final color = c.boxColor(box);
    final preview = cards.take(6).toList();
    final extra = cards.length - preview.length;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacingTokens.space12),
      padding: const EdgeInsets.all(AppSpacingTokens.space16),
      decoration: BoxDecoration(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
        border: Border.all(color: c.outlineVariant, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radius12,
                  ),
                ),
                child: Text(
                  '$box',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacingTokens.space12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${stage.stageLabel} · ${stage.title}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: t.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Diulang tiap $intervalDays hari',
                      style: t.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacingTokens.space8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacingTokens.space12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: cards.isEmpty ? c.surfaceLow : c.accentSoft,
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radiusFull,
                  ),
                ),
                child: Text(
                  '${cards.length} aksara',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: cards.isEmpty ? c.inkSecondary : c.accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacingTokens.space12),
          GlossyProgressBar(
            value: ratio,
            height: 10,
            trackColor: c.surfaceHigh,
            fillColor: color,
          ),
          if (preview.isNotEmpty) ...[
            const SizedBox(height: AppSpacingTokens.space12),
            Wrap(
              spacing: AppSpacingTokens.space8,
              runSpacing: AppSpacingTokens.space8 - 2,
              children: [
                for (final card in preview)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacingTokens.space8 + 2,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: c.surfaceLow,
                      borderRadius: BorderRadius.circular(
                        AppSpacingTokens.radius12,
                      ),
                      border: Border.all(color: c.outlineVariant, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BalineseText(
                          card.glyph,
                          size: 16,
                          color: c.inkPrimary,
                          semanticLabel: card.latin,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          card.shortTileLabel,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: c.inkPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (extra > 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Text(
                      '+$extra lainnya',
                      style: t.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
