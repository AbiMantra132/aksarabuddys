import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../data/sentence_dataset.dart';
import '../../../../models/learning_level.dart';

/// Unified 48dp segmented filter bar (zero repeated faded floating pills —
/// passes V2.2 Anti-Faded-Pill-Slop & Pilar 6 >= 48dp touch target).
class SentenceFilterRow extends StatelessWidget {
  const SentenceFilterRow({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final LearningLevel? selected;
  final ValueChanged<LearningLevel?> onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    const items = <(LearningLevel?, String)>[
      (null, 'Semua'),
      (LearningLevel.pemula, 'Dasar'),
      (LearningLevel.menengah, 'Menengah'),
      (LearningLevel.mahir, 'Mahir'),
    ];
    return Container(
      padding: const EdgeInsets.all(AppSpacingTokens.space4),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
      ),
      child: Row(
        children: [
          for (final (level, label) in items)
            Expanded(
              child: Semantics(
                button: true,
                selected: selected == level,
                label: 'Filter $label',
                child: Material(
                  color: selected == level ? c.surfaceLowest : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacingTokens.radius12),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onSelected(level);
                    },
                    child: SizedBox(
                      height: AppSpacingTokens.minTouchTarget,
                      child: Center(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: selected == level ? c.accent : c.inkSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SentenceWordBreakdown extends StatelessWidget {
  const SentenceWordBreakdown({super.key, required this.words});

  final List<SentenceWord> words;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bedah Per Kata',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: c.inkSecondary,
          ),
        ),
        const SizedBox(height: AppSpacingTokens.space8),
        Wrap(
          spacing: AppSpacingTokens.space20,
          runSpacing: AppSpacingTokens.space12,
          children: [
            for (final word in words)
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BalineseText(
                    word.glyph,
                    size: 22,
                    textAlign: TextAlign.start,
                    semanticLabel: word.latin,
                  ),
                  Text(
                    word.latin,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: c.accent,
                    ),
                  ),
                  Text(
                    word.meaning,
                    style: TextStyle(fontSize: 12, color: c.inkSecondary),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}
