import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../core/widgets/tactile_tile.dart';
import '../../../../models/learning_level.dart';
import 'level_highlight_stage.dart';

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
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacingTokens.space20,
                  AppSpacingTokens.space12,
                  AppSpacingTokens.space20,
                  AppSpacingTokens.space12,
                ),
                sliver: SliverList.list(
                  children: [
                    Text(
                      'Pilih level belajarmu',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacingTokens.space4),
                    Text(
                      'Rekomendasi dari jawabanmu: ${recommended.label}. Ketuk tab untuk melihat level lain.',
                      style: TextStyle(fontSize: 13.5, color: c.inkSecondary),
                    ),
                    const SizedBox(height: AppSpacingTokens.space16),
                    Row(
                      children: [
                        for (final level in LearningLevel.values) ...[
                          if (level != LearningLevel.values.first)
                            const SizedBox(width: AppSpacingTokens.space8),
                          Expanded(
                            child: TactileTile(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacingTokens.space12,
                                horizontal: AppSpacingTokens.space4,
                              ),
                              feedback: level == selected
                                  ? TileFeedback.selected
                                  : TileFeedback.idle,
                              semanticLabel: 'Level ${level.label}',
                              onTap: () => onSelect(level),
                              child: Column(
                                children: [
                                  Icon(
                                    level.icon,
                                    size: 20,
                                    color: level == selected
                                        ? c.accent
                                        : c.inkSecondary,
                                  ),
                                  const SizedBox(
                                    height: AppSpacingTokens.space4,
                                  ),
                                  Text(
                                    level.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: level == selected
                                          ? c.accent
                                          : c.inkPrimary,
                                    ),
                                  ),
                                ],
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
            ],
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
