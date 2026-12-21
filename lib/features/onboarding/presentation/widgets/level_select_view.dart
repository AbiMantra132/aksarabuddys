import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../core/widgets/tactile_tile.dart';
import '../../../../models/learning_level.dart';
import 'level_highlight_stage.dart';

/// Unified Blue & White level confirmation step matching the questionnaire's
/// typography scale, high contrast, and icon-free option style.
class LevelSelectView extends StatelessWidget {
  const LevelSelectView({
    super.key,
    required this.recommended,
    required this.selected,
    required this.saving,
    required this.onSelect,
    required this.onConfirm,
  });

  final LearningLevel recommended;
  final LearningLevel selected;
  final bool saving;
  final ValueChanged<LearningLevel> onSelect;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacingTokens.space20,
              AppSpacingTokens.space16,
              AppSpacingTokens.space20,
              AppSpacingTokens.space16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'HASIL KUESIONER',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                    color: c.accent,
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space8),
                Text(
                  'Pilih level belajarmu',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                    letterSpacing: -0.5,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space8),
                Text(
                  'Rekomendasi dari jawabanmu: ${recommended.label}. Ketuk tab di bawah jika ingin memilih level lain.',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: c.inkSecondary,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: AppSpacingTokens.space20),
                Row(
                  children: [
                    for (final level in LearningLevel.values) ...[
                      if (level != LearningLevel.values.first)
                        const SizedBox(width: AppSpacingTokens.space8),
                      Expanded(
                        child: TactileTile(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacingTokens.space12 + 2,
                            horizontal: AppSpacingTokens.space8,
                          ),
                          solidColor: level == selected
                              ? c.accent
                              : c.surfaceLowest,
                          solidLip: level == selected
                              ? c.accentLip
                              : c.surfaceLip,
                          semanticLabel: 'Level ${level.label}',
                          onTap: () => onSelect(level),
                          child: Center(
                            child: Text(
                              level.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: level == selected
                                    ? Colors.white
                                    : c.inkPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSpacingTokens.space16),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: LevelHighlightStage(
                    key: ValueKey(selected.id),
                    level: selected,
                    isRecommended: selected == recommended,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacingTokens.space20,
            AppSpacingTokens.space8,
            AppSpacingTokens.space20,
            AppSpacingTokens.space16,
          ),
          child: TactileButton(
            label: 'Mulai Belajar (${selected.label})',
            onPressed: saving ? null : onConfirm,
          ),
        ),
      ],
    );
  }
}
