import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/balinese_text.dart';
import '../core/widgets/tactile_tile.dart';
import '../models/aksara_card.dart';
import '../models/leitner_stage.dart';

/// Playful 3D Bento Stage Mastery Card mirroring Beranda's exact color-coded
/// 5-Box Leitner system with chunky Duolingo glossy progress bar.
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
    final stage = LeitnerStage.forBox(box);
    final ratio = totalCards == 0 ? 0.0 : cards.length / totalCards;
    final color = c.boxColor(box);
    final badgeFg = c.boxForeground(box);
    final preview = cards.take(6).toList();
    final extra = cards.length - preview.length;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacingTokens.space12),
      padding: const EdgeInsets.all(AppSpacingTokens.space16),
      decoration: BoxDecoration(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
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
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: badgeFg,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacingTokens.space12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${stage.stageLabel} • ${stage.title}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: c.inkPrimary,
                      ),
                    ),
                    Text(
                      'Kotak $box · Ulang tiap $intervalDays hari',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: c.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacingTokens.space8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacingTokens.space12,
                  vertical: AppSpacingTokens.space4 + 1,
                ),
                decoration: BoxDecoration(
                  color: c.surfaceLowest,
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radiusFull,
                  ),
                ),
                child: Text(
                  '${cards.length} kartu',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacingTokens.space12),
          GlossyProgressBar(
            value: ratio,
            height: 14,
            trackColor: c.surfaceLowest,
            fillColor: color,
          ),
          if (preview.isNotEmpty) ...[
            const SizedBox(height: AppSpacingTokens.space12),
            Wrap(
              spacing: AppSpacingTokens.space8,
              runSpacing: AppSpacingTokens.space4,
              children: [
                for (final card in preview)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacingTokens.space8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: c.surfaceLowest,
                      borderRadius: BorderRadius.circular(
                        AppSpacingTokens.radius12,
                      ),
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
                        const SizedBox(width: 4),
                        Text(
                          card.shortTileLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: c.inkPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (extra > 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      '+$extra lainnya',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: c.inkSecondary,
                      ),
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
