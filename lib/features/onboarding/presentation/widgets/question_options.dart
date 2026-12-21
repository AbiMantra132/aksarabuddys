import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_tile.dart';
import '../../data/assessment_questions.dart';

class QuestionGridOptions extends StatelessWidget {
  const QuestionGridOptions({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  final List<AssessmentOption> options;
  final int? selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      children: [
        for (var i = 0; i < options.length; i += 2) ...[
          if (i > 0) const SizedBox(height: AppSpacingTokens.space12),
          Row(
            children: [
              Expanded(
                child: TactileTile(
                  feedback: selected == i
                      ? TileFeedback.selected
                      : TileFeedback.idle,
                  semanticLabel: options[i].label,
                  onTap: () => onSelect(i),
                  child: Center(
                    child: Text(
                      options[i].label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: selected == i ? c.accent : c.inkPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              if (i + 1 < options.length) ...[
                const SizedBox(width: AppSpacingTokens.space12),
                Expanded(
                  child: TactileTile(
                    feedback: selected == i + 1
                        ? TileFeedback.selected
                        : TileFeedback.idle,
                    semanticLabel: options[i + 1].label,
                    onTap: () => onSelect(i + 1),
                    child: Center(
                      child: Text(
                        options[i + 1].label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: selected == i + 1 ? c.accent : c.inkPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class QuestionRowOptions extends StatelessWidget {
  const QuestionRowOptions({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  final List<AssessmentOption> options;
  final int? selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacingTokens.space8),
          TactileTile(
            feedback: selected == i ? TileFeedback.selected : TileFeedback.idle,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacingTokens.space16,
              vertical: AppSpacingTokens.space12,
            ),
            semanticLabel: options[i].label,
            onTap: () => onSelect(i),
            child: Row(
              children: [
                if (options[i].icon != null) ...[
                  Icon(
                    options[i].icon,
                    size: 20,
                    color: selected == i ? c.accent : c.inkSecondary,
                  ),
                  const SizedBox(width: AppSpacingTokens.space12),
                ],
                Expanded(
                  child: Text(
                    options[i].label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: selected == i ? c.accent : c.inkPrimary,
                    ),
                  ),
                ),
                Icon(
                  selected == i
                      ? Icons.check_circle_rounded
                      : Icons.chevron_right_rounded,
                  size: 20,
                  color: selected == i ? c.accent : c.inkSecondary,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
