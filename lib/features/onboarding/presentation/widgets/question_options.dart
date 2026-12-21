import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_tile.dart';
import '../../data/assessment_questions.dart';

/// Strictly consistent 1-column vertical option list for all 5 questionnaire
/// steps: identical font size (16sp w700), centered text, high Blue & White
/// contrast, and zero icons or chevrons.
class QuestionOptionsList extends StatelessWidget {
  const QuestionOptionsList({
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacingTokens.space12),
          TactileTile(
            feedback: TileFeedback.idle,
            solidColor: selected == i ? c.accent : c.surfaceLowest,
            solidLip: selected == i ? c.accentLip : c.surfaceLip,
            radius: AppSpacingTokens.radius20,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacingTokens.space20,
              vertical: AppSpacingTokens.space16,
            ),
            semanticLabel: options[i].label,
            onTap: () => onSelect(i),
            child: Center(
              child: Text(
                options[i].label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                  color: selected == i ? Colors.white : c.inkPrimary,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
