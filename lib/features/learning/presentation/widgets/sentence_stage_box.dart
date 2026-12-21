import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../data/sentence_dataset.dart';

/// Interactive sentence reading stage with clear figure-ground contrast
/// against canvas and Clip.none Balinese glyph protection.
class SentenceStageBox extends StatelessWidget {
  const SentenceStageBox({
    super.key,
    required this.sentence,
    required this.revealed,
    required this.onToggleReveal,
  });

  final BalineseSentence sentence;
  final bool revealed;
  final VoidCallback onToggleReveal;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: 'Kalimat ${sentence.latin}, ketuk untuk melihat bacaan',
      child: Material(
        color: revealed ? c.selectedBg : c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
        clipBehavior: Clip.none,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
          onTap: () {
            HapticFeedback.lightImpact();
            onToggleReveal();
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacingTokens.space20,
              vertical: AppSpacingTokens.space24,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
              border: Border.all(
                color: revealed ? c.accentBright : c.outlineVariant,
                width: revealed ? 1.8 : 1.2,
              ),
              boxShadow: context.elevations.elevationRaised,
            ),
            child: Column(
              children: [
                BalineseText(
                  sentence.script,
                  size: 34,
                  semanticLabel: sentence.latin,
                  scaleDown: true,
                ),
                const SizedBox(height: AppSpacingTokens.space8),
                if (!revealed)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.touch_app_rounded, size: 16, color: c.accent),
                      const SizedBox(width: AppSpacingTokens.space4),
                      Flexible(
                        child: Text(
                          'Ketuk untuk lihat bacaan & arti',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: c.accent,
                          ),
                        ),
                      ),
                    ],
                  )
                else ...[
                  Text(
                    sentence.latin,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: c.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacingTokens.space4),
                  Text(
                    'Artinya: ${sentence.meaning}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: c.accent,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
