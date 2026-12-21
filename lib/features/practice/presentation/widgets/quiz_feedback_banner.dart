import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../domain/quiz_state.dart';

/// Floating "+120 POIN" badge that animates upward on correct answer.
class FloatingPointsPop extends StatelessWidget {
  const FloatingPointsPop({super.key, required this.points});
  final int points;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduced = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      key: ValueKey('pts_$points'),
      tween: Tween(begin: reduced ? 1.0 : 0.0, end: 1.0),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutBack,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, (1 - t) * 14),
          child: Transform.scale(scale: 0.85 + 0.15 * t, child: child),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacingTokens.space12,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: c.success,
          borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
          boxShadow: [BoxShadow(color: c.successLip, offset: const Offset(0, 3))],
        ),
        child: Text(
          '+$points POIN',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/// Compact Wayground auto-advance feedback toast shown briefly before
/// moving straight to the next question.
class QuizAutoFeedbackBanner extends StatelessWidget {
  const QuizAutoFeedbackBanner({super.key, required this.state});
  final QuizActive state;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduced = MediaQuery.disableAnimationsOf(context);
    final isCorrect = state.isCorrect;
    final accent = isCorrect ? c.success : c.crimson;
    final title = isCorrect
        ? 'TEPAT · +${state.lastPointsEarned} POIN'
        : 'BELUM TEPAT · JAWABAN: ${state.current.answer.toUpperCase()}';

    return TweenAnimationBuilder<double>(
      key: ValueKey('fb_${state.index}_${state.selectedChoice}'),
      tween: Tween(begin: reduced ? 1.0 : 0.0, end: 1.0),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.translate(offset: Offset(0, (1 - t) * 14), child: child),
      ),
      child: Semantics(
        liveRegion: true,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacingTokens.space16,
            vertical: AppSpacingTokens.space12,
          ),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
            border: Border.all(color: accent.withValues(alpha: 0.32), width: 1.5),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                child: Icon(
                  isCorrect ? Icons.check_rounded : Icons.close_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppSpacingTokens.space12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                        color: accent,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      state.current.feedbackHint,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: c.inkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
