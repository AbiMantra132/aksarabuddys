import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/glossy_progress_bar.dart';
import '../../domain/quiz_state.dart';

/// Wayground / Quizizz live HUD (no timer): smooth question progress bar,
/// question counter, and 4-segment blue streak momentum meter.
class QuizHudBar extends StatelessWidget {
  const QuizHudBar({
    super.key,
    required this.index,
    required this.total,
    required this.combo,
  });

  final int index;
  final int total;
  final int combo;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final progress = total == 0 ? 0.0 : (index + 1) / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlossyProgressBar(
          value: progress,
          height: 10,
          fillColor: c.accent,
        ),
        const SizedBox(height: AppSpacingTokens.space12 - 2),
        Row(
          children: [
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  'Soal ${index + 1} dari $total',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: c.inkPrimary,
                  ),
                ),
              ),
            ),
            _StreakMomentumMeter(combo: combo),
          ],
        ),
      ],
    );
  }
}

class _StreakMomentumMeter extends StatelessWidget {
  const _StreakMomentumMeter({required this.combo});
  final int combo;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final filled = combo.clamp(0, 4);
    final mult = QuizScoringRules.streakMultiplier(combo);
    final reduced = MediaQuery.disableAnimationsOf(context);
    final active = combo >= 2;

    return TweenAnimationBuilder<double>(
      key: ValueKey('streak_$combo'),
      tween: Tween(begin: reduced || combo == 0 ? 1.0 : 0.88, end: 1.0),
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacingTokens.space12 - 2,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: active ? c.accent : c.surfaceLowest,
          borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
          border: Border.all(
            color: active ? c.accent : c.outlineVariant,
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              active ? 'STREAK ${mult}x' : 'STREAK',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
                color: active ? Colors.white : c.inkSecondary,
              ),
            ),
            const SizedBox(width: 6),
            for (var i = 0; i < 4; i++) ...[
              if (i > 0) const SizedBox(width: 3),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 9,
                height: 6,
                decoration: BoxDecoration(
                  color: i < filled
                      ? (active ? Colors.white : c.accent)
                      : (active
                            ? Colors.white.withValues(alpha: 0.28)
                            : c.surfaceHigh),
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radiusFull,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
