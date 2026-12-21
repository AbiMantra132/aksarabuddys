import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../mascot/jalak_bali_mascot.dart';
import '../../../mascot/mascot_mood.dart';
import '../../data/assessment_questions.dart';
import 'question_options.dart';

/// Open-canvas questionnaire step with zero faded metadata pills, balanced
/// visual anchor (Jalak Bali mascot or large Balinese glyph), and adaptive
/// 2x2 grid or row choices.
class QuestionView extends StatelessWidget {
  const QuestionView({
    super.key,
    required this.stepIndex,
    required this.totalSteps,
    required this.question,
    required this.selectedOption,
    required this.onSelect,
  });

  final int stepIndex;
  final int totalSteps;
  final AssessmentQuestion question;
  final int? selectedOption;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final hasScript = question.balinesePrompt != null;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacingTokens.space20,
            AppSpacingTokens.space12,
            AppSpacingTokens.space20,
            AppSpacingTokens.space20,
          ),
          sliver: SliverList.list(
            children: [
              Text(
                'PERTANYAAN ${stepIndex + 1} DARI $totalSteps',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                  color: c.accent,
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space8),
              Text(
                question.question,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacingTokens.space4),
              Text(
                question.subtitle,
                style: TextStyle(fontSize: 14, color: c.inkSecondary),
              ),
              const SizedBox(height: AppSpacingTokens.space20),
              if (hasScript)
                Center(
                  child: Container(
                    width: question.useGrid ? 172 : double.infinity,
                    padding: const EdgeInsets.all(AppSpacingTokens.space16),
                    decoration: BoxDecoration(
                      color: c.accentSoft,
                      borderRadius: BorderRadius.circular(
                        AppSpacingTokens.radius24,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: BalineseText(
                      question.balinesePrompt!,
                      size: question.balinesePrompt!.length <= 2 ? 68 : 36,
                      semanticLabel: question.balineseSemantic,
                      scaleDown: true,
                    ),
                  ),
                )
              else
                Center(
                  child: JalakBaliMascot(
                    size: 92,
                    mood: stepIndex == 0
                        ? MascotMood.happy
                        : MascotMood.thinking,
                  ),
                ),
              const SizedBox(height: AppSpacingTokens.space24),
              if (question.useGrid)
                QuestionGridOptions(
                  options: question.options,
                  selected: selectedOption,
                  onSelect: onSelect,
                )
              else
                QuestionRowOptions(
                  options: question.options,
                  selected: selectedOption,
                  onSelect: onSelect,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
