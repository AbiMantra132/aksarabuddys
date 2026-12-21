import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../data/sentence_dataset.dart';
import '../../../../models/aksara_card.dart';

/// Clean flat 2-item Aksara tile (glyph + Latin reading only — passes V2.1
/// zero 3D overload on library lists and V4.2 max 2 info per grid tile).
class AksaraGridTile extends StatelessWidget {
  const AksaraGridTile({
    super.key,
    required this.card,
    required this.onTap,
  });

  final AksaraCard card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: 'Aksara ${card.latin}, ketuk untuk melihat contoh dan suara',
      child: Material(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
        clipBehavior: Clip.none,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
          onTap: () {
            HapticFeedback.lightImpact();
            onTap();
          },
          child: Container(
            padding: const EdgeInsets.all(AppSpacingTokens.space12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
              border: Border.all(color: c.outlineVariant, width: 1),
              boxShadow: context.elevations.elevationRaised,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: BalineseText(
                      card.glyph,
                      size: 46,
                      color: c.accent,
                      semanticLabel: card.latin,
                      scaleDown: true,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space4),
                Text(
                  card.shortTileLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Editorial sentence row without enclosing card boxes or repeated faded pills.
class SentenceLibraryRow extends StatelessWidget {
  const SentenceLibraryRow({
    super.key,
    required this.sentence,
    required this.onAudio,
  });

  final BalineseSentence sentence;
  final VoidCallback onAudio;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacingTokens.space12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sentence.level.shortLabel.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                    color: c.accent,
                  ),
                ),
                BalineseText(
                  sentence.script,
                  size: 24,
                  textAlign: TextAlign.start,
                  semanticLabel: sentence.latin,
                ),
                Text(
                  sentence.latin,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                  ),
                ),
                Text(
                  'Artinya: ${sentence.meaning}',
                  style: TextStyle(fontSize: 12.5, color: c.inkSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacingTokens.space8),
          AudioActionButton(
            tooltip: 'Dengarkan ${sentence.latin}',
            onPressed: onAudio,
          ),
        ],
      ),
    );
  }
}
