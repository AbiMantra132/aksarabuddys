import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../models/aksara_card.dart';

/// 28dp white flashcard with #C5D9FF 2dp border, 72sp Noto Sans Balinese glyph
/// (Clip.none + generous vertical padding), and circular blue Audio button with
/// animated soundwave ripple.
class FlashcardFrontFace extends StatelessWidget {
  const FlashcardFrontFace({
    super.key,
    required this.card,
    required this.box,
    required this.onFlip,
    required this.onAudio,
  });

  final AksaraCard card;
  final int box;
  final VoidCallback onFlip;
  final VoidCallback onAudio;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: 'Kartu Aksara ${card.latin}, ketuk untuk balik kartu',
      child: Material(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
        clipBehavior: Clip.none,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
          onTap: onFlip,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(
              AppSpacingTokens.space24,
              AppSpacingTokens.space20,
              AppSpacingTokens.space24,
              AppSpacingTokens.space24,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
              border: Border.all(color: c.flashcardBorder, width: 2),
              boxShadow: context.elevations.elevationRaised,
            ),
            child: Column(
              children: [
                Text(
                  card.category.label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: c.accent,
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space12),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacingTokens.space8,
                  ),
                  child: BalineseText(
                    card.glyph,
                    size: 72,
                    color: c.inkPrimary,
                    semanticLabel: 'Aksara ${card.latin}',
                    scaleDown: true,
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space12),
                AudioActionButton(
                  tooltip: 'Dengarkan pelafalan ${card.latin}',
                  solidBlue: true,
                  onPressed: onAudio,
                ),
                const SizedBox(height: AppSpacingTokens.space16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.touch_app_rounded, size: 16, color: c.accent),
                    const SizedBox(width: AppSpacingTokens.space4),
                    Flexible(
                      child: Text(
                        'Ketuk untuk balik kartu',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: c.inkSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
