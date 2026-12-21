import 'package:flutter/material.dart';

import '../core/widgets/state_views.dart';
import '../models/aksara_card.dart';
import 'overlapping_card_deck.dart';

/// Sliver list rendering the overlapping deck (-12dp stack) with empty-state
/// recovery when search/filter returns no matches.
class OverlappingDeckSliver extends StatelessWidget {
  const OverlappingDeckSliver({
    super.key,
    required this.cards,
    required this.day,
    required this.gutter,
    required this.progressFor,
    required this.onTapCard,
    required this.onAudio,
    required this.onEdit,
    required this.onAddCard,
    required this.onResetFilter,
  });

  final List<AksaraCard> cards;
  final DateTime day;
  final double gutter;
  final CardProgress Function(AksaraCard card, DateTime day) progressFor;
  final ValueChanged<AksaraCard> onTapCard;
  final ValueChanged<AksaraCard> onAudio;
  final ValueChanged<AksaraCard> onEdit;
  final VoidCallback onAddCard;
  final VoidCallback onResetFilter;

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return SliverPadding(
        padding: EdgeInsets.all(gutter),
        sliver: SliverToBoxAdapter(
          child: StateEmptyView(
            title: 'Kartu tidak ditemukan',
            subtitle: 'Coba ubah filter atau tambahkan kartu aksara baru.',
            actionLabel: 'Tambah Kartu Baru',
            onAction: onAddCard,
            secondaryLabel: 'Reset Filter',
            onSecondary: onResetFilter,
          ),
        ),
      );
    }
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(gutter, 0, gutter, 96),
      sliver: SliverList.builder(
        itemCount: cards.length,
        itemBuilder: (context, index) {
          final card = cards[index];
          final prog = progressFor(card, day);
          return OverlappingDeckCard(
            key: ValueKey(card.latin),
            card: card,
            index: index,
            box: prog.box,
            nextReviewDate: prog.nextReviewDate,
            today: day,
            isLast: index == cards.length - 1,
            onTap: () => onTapCard(card),
            onAudio: () => onAudio(card),
            onEdit: () => onEdit(card),
          );
        },
      ),
    );
  }
}
