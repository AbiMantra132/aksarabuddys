import 'package:flutter/material.dart';

import '../../features/mascot/mascot_mood.dart';
import '../../widgets/aksara_micro_visuals.dart';
import '../theme/app_tokens.dart';
import 'shimmer_box.dart';
import 'tactile_button.dart';

/// Skeleton loading view for async initialization (never uses raw spinner).
class StateLoadingView extends StatelessWidget {
  const StateLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ShimmerBox(height: 24, width: 180),
        SizedBox(height: AppSpacingTokens.space12),
        ShimmerBox(height: 12),
        SizedBox(height: AppSpacingTokens.space20),
        ShimmerBox(height: 220, radius: AppSpacingTokens.radius24),
        SizedBox(height: AppSpacingTokens.space16),
        ShimmerBox(height: 52),
      ],
    );
  }
}

/// Reusable empty state featuring custom-coded orbital Balinese glyph animation.
class StateEmptyView extends StatelessWidget {
  const StateEmptyView({
    super.key,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
    this.secondaryLabel,
    this.onSecondary,
    this.mood = MascotMood.thinking,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final MascotMood mood;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacingTokens.space20),
      child: Column(
        children: [
          const AksaraOrbitalVisual(glyph: 'ᬅ', size: 112, inverted: false),
          const SizedBox(height: AppSpacingTokens.space16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacingTokens.space4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: c.inkSecondary, height: 1.4),
          ),
          const SizedBox(height: AppSpacingTokens.space20),
          TactileButton(label: actionLabel, onPressed: onAction),
          if (secondaryLabel != null && onSecondary != null) ...[
            const SizedBox(height: AppSpacingTokens.space12),
            TactileButton(
              label: secondaryLabel!,
              secondary: true,
              onPressed: onSecondary,
            ),
          ],
        ],
      ),
    );
  }
}

/// Reusable clean Blue & White error state with retry CTA.
class StateErrorView extends StatelessWidget {
  const StateErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacingTokens.space20),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: c.accentSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.error_outline_rounded, color: c.accent, size: 32),
          ),
          const SizedBox(height: AppSpacingTokens.space16),
          Text(
            'Ada kendala sebentar',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacingTokens.space4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: c.inkSecondary, height: 1.4),
          ),
          const SizedBox(height: AppSpacingTokens.space20),
          TactileButton(
            label: 'Coba Lagi',
            icon: Icons.refresh_rounded,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
