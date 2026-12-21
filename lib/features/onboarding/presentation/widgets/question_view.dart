import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../data/assessment_questions.dart';
import 'question_options.dart';

/// Unified, high-contrast Pure Blue & White questionnaire step:
/// identical typography scale, spacing, full-width prompt card when script is
/// present, zero icons/mascots, and strictly consistent 1-column options.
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

    return SizedBox.expand(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacingTokens.space20,
          AppSpacingTokens.space16,
          AppSpacingTokens.space20,
          AppSpacingTokens.space24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'PERTANYAAN ${stepIndex + 1} DARI $totalSteps',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
                color: c.accent,
              ),
            ),
            const SizedBox(height: AppSpacingTokens.space8),
            Text(
              question.question,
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
              question.subtitle,
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w500,
                color: c.inkSecondary,
                height: 1.35,
              ),
            ),
            if (hasScript) ...[
              const SizedBox(height: AppSpacingTokens.space20),
              Container(
                width: double.infinity,
                height: 132,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacingTokens.space20,
                  vertical: AppSpacingTokens.space12,
                ),
                decoration: BoxDecoration(
                  color: c.surfaceLowest,
                  borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
                  border: Border.all(color: c.flashcardBorder, width: 2),
                  boxShadow: [
                    BoxShadow(color: c.surfaceLip, offset: const Offset(0, 4)),
                  ],
                ),
                alignment: Alignment.center,
                child: BalineseText(
                  question.balinesePrompt!,
                  size: question.balinesePrompt!.length <= 2 ? 60 : 38,
                  color: c.inkPrimary,
                  semanticLabel: question.balineseSemantic,
                  scaleDown: true,
                ),
              ),
            ],
            const SizedBox(height: AppSpacingTokens.space20),
            QuestionOptionsList(
              options: question.options,
              selected: selectedOption,
              onSelect: onSelect,
            ),
          ],
        ),
      ),
    );
  }
}
