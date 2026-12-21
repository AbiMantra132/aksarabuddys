import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../core/widgets/tactile_tile.dart';
import '../../../../data/sentence_dataset.dart';
import '../../../../models/learning_level.dart';
import 'sentence_stage_box.dart';
import 'sentence_word_breakdown.dart';

class SentenceStudyView extends StatelessWidget {
  const SentenceStudyView({
    super.key,
    required this.filter,
    required this.index,
    required this.revealed,
    required this.onFilterChanged,
    required this.onToggleReveal,
    required this.onNavigate,
    required this.onAudio,
  });

  final LearningLevel? filter;
  final int index;
  final bool revealed;
  final ValueChanged<LearningLevel?> onFilterChanged;
  final VoidCallback onToggleReveal;
  final ValueChanged<int> onNavigate;
  final ValueChanged<String> onAudio;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final sentences = filter == null
        ? sentenceDataset
        : sentenceDataset.where((s) => s.level == filter).toList();

    if (sentences.isEmpty) {
      return StateEmptyView(
        title: 'Belum ada kalimat',
        subtitle: 'Coba pilih filter tingkat lainnya.',
        actionLabel: 'Tampilkan Semua',
        onAction: () => onFilterChanged(null),
      );
    }

    final safeIndex = index.clamp(0, sentences.length - 1);
    final sentence = sentences[safeIndex];
    final progress = (safeIndex + 1) / sentences.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Baca Kalimat Aksara Bali',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    'Kalimat ${safeIndex + 1} dari ${sentences.length} (${sentence.level.shortLabel})',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: c.accent,
                    ),
                  ),
                ],
              ),
            ),
            AudioActionButton(
              tooltip: 'Dengarkan ${sentence.latin}',
              onPressed: () => onAudio(sentence.latin),
            ),
          ],
        ),
        const SizedBox(height: AppSpacingTokens.space8),
        GlossyProgressBar(value: progress, height: 10),
        const SizedBox(height: AppSpacingTokens.space12),
        SentenceFilterRow(selected: filter, onSelected: onFilterChanged),
        const SizedBox(height: AppSpacingTokens.space16),
        SentenceStageBox(
          sentence: sentence,
          revealed: revealed,
          onToggleReveal: onToggleReveal,
        ),
        if (revealed) ...[
          const SizedBox(height: AppSpacingTokens.space16),
          SentenceWordBreakdown(words: sentence.words),
        ],
        const SizedBox(height: AppSpacingTokens.space20),
        Row(
          children: [
            Expanded(
              child: TactileButton(
                label: 'Sebelumnya',
                icon: Icons.arrow_back_rounded,
                secondary: true,
                onPressed: safeIndex > 0
                    ? () => onNavigate(safeIndex - 1)
                    : null,
              ),
            ),
            const SizedBox(width: AppSpacingTokens.space12),
            Expanded(
              child: TactileButton(
                label: safeIndex + 1 < sentences.length
                    ? 'Berikutnya'
                    : 'Ulangi',
                icon: Icons.arrow_forward_rounded,
                onPressed: () => onNavigate(
                  safeIndex + 1 < sentences.length ? safeIndex + 1 : 0,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
