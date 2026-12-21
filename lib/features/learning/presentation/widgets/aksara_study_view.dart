import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../models/aksara_card.dart';
import '../../../../models/aksara_category.dart';
import '../../../../services/leitner_service.dart';
import '../../../../widgets/category_filter_bar.dart';
import '../../../mascot/mascot_mood.dart';
import 'flashcard_widget.dart';

class AksaraStudyView extends StatelessWidget {
  const AksaraStudyView({
    super.key,
    required this.service,
    required this.category,
    required this.onCategoryChanged,
    required this.revealedLatin,
    required this.onFlip,
    required this.onAnswer,
    required this.onAudio,
    required this.onAdvanceDay,
    required this.onReset,
    this.onOpenPractice,
  });

  final LeitnerService service;
  final AksaraCategory? category;
  final ValueChanged<AksaraCategory?> onCategoryChanged;
  final String? revealedLatin;
  final ValueChanged<String> onFlip;
  final void Function(AksaraCard card, bool correct) onAnswer;
  final ValueChanged<String> onAudio;
  final VoidCallback onAdvanceDay;
  final VoidCallback onReset;
  final VoidCallback? onOpenPractice;

  @override
  Widget build(BuildContext context) {
    final error = service.lastError;
    if (error != null) {
      return StateErrorView(message: error, onRetry: service.clearError);
    }

    final day = service.today;
    final due = service.dueOn(day, category: category);
    final total = service.cardsForCategory(category).length;
    final card = due.firstOrNull;
    final revealed = card != null && revealedLatin == card.latin;
    final currentBox = card != null ? service.progressFor(card, day).box : 1;
    final nextBox = currentBox < 5 ? currentBox + 1 : 5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CategoryFilterBar(selected: category, onSelected: onCategoryChanged),
        const SizedBox(height: AppSpacingTokens.space16),
        if (total == 0)
          StateEmptyView(
            title: 'Belum ada kartu di kategori ini',
            subtitle: 'Pilih kategori lain atau muat ulang kartu bawaan.',
            actionLabel: category != null
                ? 'Tampilkan Semua Kategori'
                : 'Muat Kartu Bawaan',
            onAction: category != null
                ? () => onCategoryChanged(null)
                : (service.saving ? null : service.restoreDefaultCards),
          )
        else if (card != null) ...[
          Center(
            child: Text(
              'Sisa ${due.length} kartu jatuh tempo hari ini',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: context.colors.inkSecondary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacingTokens.space12),
          FlashcardWidget(
            key: ValueKey(card.latin),
            card: card,
            box: currentBox,
            revealed: revealed,
            onFlip: () => onFlip(card.latin),
            onAudio: () => onAudio(card.latin),
          ),
          const SizedBox(height: AppSpacingTokens.space20),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: revealed
                ? Row(
                    key: const ValueKey('answer-row'),
                    children: [
                      Expanded(
                        child: TactileButton(
                          label: 'Salah',
                          subtitle: 'Ke Kotak 1',
                          danger: true,
                          onPressed: service.saving
                              ? null
                              : () {
                                  HapticFeedback.heavyImpact();
                                  onAnswer(card, false);
                                },
                        ),
                      ),
                      const SizedBox(width: AppSpacingTokens.space12),
                      Expanded(
                        child: TactileButton(
                          label: 'Benar',
                          subtitle: currentBox < 5
                              ? 'Naik Kotak $nextBox'
                              : 'Tetap Kotak 5',
                          success: true,
                          onPressed: service.saving
                              ? null
                              : () {
                                  HapticFeedback.mediumImpact();
                                  onAnswer(card, true);
                                },
                        ),
                      ),
                    ],
                  )
                : TactileButton(
                    key: const ValueKey('reveal-btn'),
                    label: 'Balik Kartu',
                    icon: Icons.flip_rounded,
                    onPressed: service.saving ? null : () => onFlip(card.latin),
                  ),
          ),
        ] else
          StateEmptyView(
            mood: MascotMood.celebrating,
            title: 'Tuntas!',
            subtitle: 'Semua kartu jatuh tempo hari ini sudah kamu pelajari.',
            actionLabel: 'Lanjut ke Hari Berikutnya (+1 Hari)',
            onAction: service.saving ? null : onAdvanceDay,
            secondaryLabel: onOpenPractice != null ? 'Coba Kuis Sekarang' : null,
            onSecondary: onOpenPractice,
          ),
        const SizedBox(height: AppSpacingTokens.space8),
        Center(
          child: TextButton.icon(
            onPressed: service.saving ? null : onReset,
            icon: const Icon(Icons.restart_alt_rounded, size: 18),
            label: const Text('Ulangi dari awal'),
          ),
        ),
      ],
    );
  }
}
