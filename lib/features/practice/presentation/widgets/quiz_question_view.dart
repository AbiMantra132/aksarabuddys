import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../core/widgets/tactile_tile.dart';
import '../../domain/quiz_state.dart';
import 'quiz_choices.dart';
import 'quiz_feedback_banner.dart';
import 'quiz_hud_bar.dart';

/// Wayground / Quizizz question stage (no timer) with animated question
/// transitions, floating points pop, centered 1-2-3-4 options, and auto-advance.
class QuizQuestionView extends StatelessWidget {
  const QuizQuestionView({
    super.key,
    required this.state,
    required this.onSelect,
    required this.onAudio,
  });

  final QuizActive state;
  final ValueChanged<String> onSelect;
  final ValueChanged<String> onAudio;

  TileFeedback _feedbackFor(String choice) {
    if (!state.isAnswered) return TileFeedback.idle;
    if (choice == state.current.answer) return TileFeedback.correct;
    if (choice == state.selectedChoice) return TileFeedback.supportive;
    return TileFeedback.dimmed;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final item = state.current;
    final reduced = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QuizHudBar(
          index: state.index,
          total: state.questions.length,
          combo: state.combo,
        ),
        const SizedBox(height: AppSpacingTokens.space16),
        AnimatedSwitcher(
          duration: reduced ? Duration.zero : const Duration(milliseconds: 280),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, anim) => FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.06, 0),
                end: Offset.zero,
              ).animate(anim),
              child: child,
            ),
          ),
          child: Column(
            key: ValueKey('qstage_${state.index}_${item.id}'),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _QuestionPromptCard(
                item: item,
                isAnswered: state.isAnswered,
                isCorrect: state.isCorrect,
                pointsEarned: state.lastPointsEarned,
                onAudio: () => onAudio(item.speechText),
              ),
              const SizedBox(height: AppSpacingTokens.space16),
              QuizChoicesList(
                item: item,
                feedbackFor: _feedbackFor,
                onSelect: state.isAnswered ? null : onSelect,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacingTokens.space12),
        if (state.isAnswered)
          QuizAutoFeedbackBanner(state: state)
        else
          Text(
            'Pilih jawaban 1–4 · Soal lanjut otomatis setelah dijawab',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: c.inkSecondary,
            ),
          ),
      ],
    );
  }
}

class _QuestionPromptCard extends StatelessWidget {
  const _QuestionPromptCard({
    required this.item,
    required this.isAnswered,
    required this.isCorrect,
    required this.pointsEarned,
    required this.onAudio,
  });

  final QuizItem item;
  final bool isAnswered;
  final bool isCorrect;
  final int pointsEarned;
  final VoidCallback onAudio;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final borderColor = !isAnswered
        ? c.flashcardBorder
        : (isCorrect ? c.success : c.crimson);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      decoration: BoxDecoration(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [BoxShadow(color: c.surfaceLip, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: c.accentSoft,
                  borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
                ),
                child: Text(
                  item.badge.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                    color: c.accent,
                  ),
                ),
              ),
              const Spacer(),
              if (isAnswered && isCorrect && pointsEarned > 0)
                FloatingPointsPop(points: pointsEarned)
              else
                AudioActionButton(
                  tooltip: 'Dengarkan pelafalan',
                  solidBlue: true,
                  onPressed: onAudio,
                ),
            ],
          ),
          const SizedBox(height: AppSpacingTokens.space8),
          Text(
            item.prompt,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: c.inkSecondary,
            ),
          ),
          const SizedBox(height: AppSpacingTokens.space8),
          item.displayIsBalinese
              ? BalineseText(
                  item.displayText,
                  size: item.displaySize,
                  semanticLabel: item.speechText,
                  scaleDown: true,
                )
              : Text(
                  item.displayText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                  ),
                ),
        ],
      ),
    );
  }
}
