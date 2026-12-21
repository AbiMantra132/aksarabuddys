import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../widgets/aksara_micro_visuals.dart';

/// Wayground-inspired Blue & White Quiz Result Summary with rolling score
/// counter, animated accuracy ring, 3-column stat tiles, and replay/lobby CTAs.
class QuizResultView extends StatelessWidget {
  const QuizResultView({
    super.key,
    required this.score,
    required this.total,
    this.points = 0,
    this.bestCombo = 0,
    required this.onRestart,
    required this.onBackToLobby,
  });

  final int score;
  final int total;
  final int points;
  final int bestCombo;
  final VoidCallback onRestart;
  final VoidCallback onBackToLobby;

  int get _percent => total == 0 ? 0 : ((score / total) * 100).round();
  int get _wrong => (total - score).clamp(0, total);
  String get _headline => _percent >= 85
      ? 'Luar Biasa'
      : (_percent >= 60 ? 'Bagus Sekali' : 'Terus Berlatih');

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduced = MediaQuery.disableAnimationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacingTokens.space24),
          decoration: BoxDecoration(
            gradient: c.accentGradient,
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
            boxShadow: context.elevations.elevationRaised,
          ),
          child: Column(
            children: [
              LeitnerRingProgress(
                value: total == 0 ? 0 : score / total,
                centerText: '$_percent%',
                subText: 'AKURASI',
                size: 112,
                inverted: true,
              ),
              const SizedBox(height: AppSpacingTokens.space16),
              Text(
                _headline,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space8),
              TweenAnimationBuilder<int>(
                tween: IntTween(begin: reduced ? points : 0, end: points),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, val, _) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacingTokens.space16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
                  ),
                  child: Text(
                    '$val POIN',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacingTokens.space12),
        Row(
          children: [
            Expanded(child: _ResultStatTile(label: 'BENAR', value: '$score', accent: c.success)),
            const SizedBox(width: AppSpacingTokens.space8),
            Expanded(child: _ResultStatTile(label: 'SALAH', value: '$_wrong', accent: c.crimson)),
            const SizedBox(width: AppSpacingTokens.space8),
            Expanded(child: _ResultStatTile(label: 'STREAK', value: 'x$bestCombo', accent: c.accent)),
          ],
        ),
        const SizedBox(height: AppSpacingTokens.space20),
        TactileButton(label: 'MAIN LAGI', icon: Icons.replay_rounded, onPressed: onRestart),
        const SizedBox(height: AppSpacingTokens.space8),
        TactileButton(
          label: 'GANTI MODE KUIS',
          icon: Icons.tune_rounded,
          secondary: true,
          onPressed: onBackToLobby,
        ),
      ],
    );
  }
}

class _ResultStatTile extends StatelessWidget {
  const _ResultStatTile({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacingTokens.space16, horizontal: 8),
      decoration: BoxDecoration(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
        border: Border.all(color: c.outlineVariant, width: 1.2),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: accent, height: 1.0),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 0.6, color: c.inkSecondary),
          ),
        ],
      ),
    );
  }
}
