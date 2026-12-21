import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../models/aksara_card.dart';
import 'flashcard_front.dart';

/// 180-degree 3D flipping flashcard (350ms easeInOutCubic).
class FlashcardWidget extends StatelessWidget {
  const FlashcardWidget({
    super.key,
    required this.card,
    required this.box,
    required this.revealed,
    required this.onFlip,
    required this.onAudio,
  });

  final AksaraCard card;
  final int box;
  final bool revealed;
  final VoidCallback onFlip;
  final VoidCallback onAudio;

  @override
  Widget build(BuildContext context) {
    final disableAnim = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: revealed ? 1 : 0),
      duration: disableAnim ? Duration.zero : const Duration(milliseconds: 350),
      curve: Curves.easeInOutCubic,
      builder: (context, value, _) {
        final back = value >= 0.5;
        final angle = math.pi * (back ? value - 1 : value);
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateY(angle),
          child: back
              ? _FlashcardBackFace(
                  card: card,
                  box: box,
                  onFlip: _handleFlip,
                  onAudio: onAudio,
                )
              : FlashcardFrontFace(
                  card: card,
                  box: box,
                  onFlip: _handleFlip,
                  onAudio: onAudio,
                ),
        );
      },
    );
  }

  void _handleFlip() {
    HapticFeedback.lightImpact();
    onFlip();
  }
}

class _FlashcardBackFace extends StatelessWidget {
  const _FlashcardBackFace({
    required this.card,
    required this.box,
    required this.onFlip,
    required this.onAudio,
  });

  final AksaraCard card;
  final int box;
  final VoidCallback onFlip;
  final VoidCallback onAudio;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.accent,
      borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
      clipBehavior: Clip.none,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
        onTap: onFlip,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(
            AppSpacingTokens.space24,
            AppSpacingTokens.space20,
            AppSpacingTokens.space24,
            AppSpacingTokens.space24,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
            boxShadow: context.elevations.elevationRaised,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    card.category.label.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.7,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  AudioActionButton(
                    tooltip: 'Dengarkan pelafalan ${card.latin}',
                    onPressed: onAudio,
                    inverted: true,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacingTokens.space8),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  card.latin,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
              if (card.usageNote.isNotEmpty) ...[
                const SizedBox(height: AppSpacingTokens.space4),
                Text(
                  card.usageNote,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacingTokens.space12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacingTokens.space16, vertical: AppSpacingTokens.space12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
                ),
                child: Column(
                  children: [
                    Text('Contoh Kata', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Colors.white.withValues(alpha: 0.85))),
                    BalineseText(card.word, size: 28, color: Colors.white, semanticLabel: card.transliteration, scaleDown: true),
                    Text(card.childFriendlyExample, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space12),
              Text('Ketuk untuk tutup', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.85))),
            ],
          ),
        ),
      ),
    );
  }
}
