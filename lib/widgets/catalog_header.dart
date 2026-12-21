import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/state_views.dart';
import '../data/sentence_dataset.dart';
import '../features/library/presentation/widgets/library_tiles.dart';
import '../models/aksara_card.dart';

/// Editorial header for Library Aksara with primary "+ Tambah" CRUD action.
class CatalogHeader extends StatelessWidget {
  const CatalogHeader({
    super.key,
    required this.showSentences,
    required this.cardCount,
    required this.sentenceCount,
    required this.onAddCard,
  });

  final bool showSentences;
  final int cardCount;
  final int sentenceCount;
  final VoidCallback onAddCard;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                showSentences ? 'Library Kalimat Bali' : 'Library Aksara Bali',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 2),
              Text(
                showSentences
                    ? '$sentenceCount contoh kalimat. Ketuk ikon suara untuk mendengar.'
                    : '$cardCount kartu aksara. Ketuk huruf untuk detail, ubah, atau hapus.',
                style: TextStyle(fontSize: 12.5, color: c.inkSecondary),
              ),
            ],
          ),
        ),
        if (!showSentences) ...[
          const SizedBox(width: AppSpacingTokens.space8),
          FilledButton.icon(
            onPressed: onAddCard,
            style: FilledButton.styleFrom(
              minimumSize: const Size(
                AppSpacingTokens.minTouchTarget,
                AppSpacingTokens.minTouchTarget,
              ),
              backgroundColor: c.accentBright,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacingTokens.space12,
              ),
            ),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Tambah'),
          ),
        ],
      ],
    );
  }
}

/// Sliver grid for AksaraCard entries with empty-state recovery actions.
class CatalogAksaraSliver extends StatelessWidget {
  const CatalogAksaraSliver({
    super.key,
    required this.cards,
    required this.gutter,
    required this.onTapCard,
    required this.onAddCard,
    required this.onRestoreDefaults,
  });

  final List<AksaraCard> cards;
  final double gutter;
  final ValueChanged<AksaraCard> onTapCard;
  final VoidCallback onAddCard;
  final VoidCallback onRestoreDefaults;

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return SliverPadding(
        padding: EdgeInsets.all(gutter),
        sliver: SliverToBoxAdapter(
          child: StateEmptyView(
            title: 'Daftar kartu kosong',
            subtitle:
                'Tambahkan kartu aksara baru atau muat ulang 18 aksara bawaan.',
            actionLabel: 'Tambah Kartu Baru',
            onAction: onAddCard,
            secondaryLabel: 'Muat 18 Aksara Bawaan',
            onSecondary: onRestoreDefaults,
          ),
        ),
      );
    }
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(gutter, 0, gutter, AppSpacingTokens.space24),
      sliver: SliverGrid.builder(
        itemCount: cards.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: AppSpacingTokens.space12,
          crossAxisSpacing: AppSpacingTokens.space12,
          childAspectRatio: 0.96,
        ),
        itemBuilder: (context, index) {
          final card = cards[index];
          return AksaraGridTile(
            key: ValueKey(card.latin),
            card: card,
            onTap: () => onTapCard(card),
          );
        },
      ),
    );
  }
}

/// Sliver list for Balinese sentences in Library Aksara.
class CatalogSentenceSliver extends StatelessWidget {
  const CatalogSentenceSliver({
    super.key,
    required this.gutter,
    required this.onAudio,
  });

  final double gutter;
  final ValueChanged<String> onAudio;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(gutter, 0, gutter, AppSpacingTokens.space24),
      sliver: SliverList.separated(
        itemCount: sentenceDataset.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final sentence = sentenceDataset[index];
          return SentenceLibraryRow(
            key: ValueKey(sentence.id),
            sentence: sentence,
            onAudio: () => onAudio(sentence.latin),
          );
        },
      ),
    );
  }
}
