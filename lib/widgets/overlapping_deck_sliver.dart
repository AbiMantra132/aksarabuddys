import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/state_views.dart';
import '../models/aksara_card.dart';
import '../models/leitner_stage.dart';
import 'overlapping_card_deck.dart';

/// AppBar for CatalogScreen with search toggle, Tahap 1-5 filter menu, and
/// inline "+ Tambah" pill CTA.
class CatalogAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CatalogAppBar({
    super.key,
    required this.totalCount,
    required this.searching,
    required this.searchCtrl,
    required this.boxFilter,
    required this.showAdd,
    required this.onToggleSearch,
    required this.onSearchChanged,
    required this.onBoxFilter,
    required this.onAdd,
  });

  final int totalCount;
  final bool searching;
  final TextEditingController searchCtrl;
  final int? boxFilter;
  final bool showAdd;
  final VoidCallback onToggleSearch;
  final VoidCallback onSearchChanged;
  final ValueChanged<int?> onBoxFilter;
  final VoidCallback onAdd;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AppBar(
      automaticallyImplyLeading: false,
      title: searching
          ? TextField(
              controller: searchCtrl,
              autofocus: true,
              style: TextStyle(color: c.inkPrimary, fontWeight: FontWeight.w700),
              decoration: InputDecoration(
                hintText: 'Cari aksara atau arti...',
                hintStyle: TextStyle(color: c.inkSecondary),
                border: InputBorder.none,
              ),
              onChanged: (_) => onSearchChanged(),
            )
          : Text('Kartu Aksara ($totalCount)'),
      actions: [
        IconButton(
          tooltip: searching ? 'Tutup pencarian' : 'Cari kartu',
          icon: Icon(searching ? Icons.close_rounded : Icons.search_rounded),
          onPressed: onToggleSearch,
        ),
        PopupMenuButton<int?>(
          tooltip: 'Filter tahap hafalan',
          icon: Icon(
            Icons.filter_list_rounded,
            color: boxFilter != null ? c.accent : c.inkPrimary,
          ),
          onSelected: (box) => onBoxFilter(box == 0 ? null : box),
          itemBuilder: (_) => [
            const PopupMenuItem(value: 0, child: Text('Semua Tahap')),
            for (final s in LeitnerStage.all)
              PopupMenuItem(
                value: s.box,
                child: Text('${s.stageLabel} · ${s.title} (${s.intervalDays} hari)'),
              ),
          ],
        ),
        if (showAdd)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacingTokens.space12),
            child: FilledButton.icon(
              onPressed: onAdd,
              style: FilledButton.styleFrom(
                minimumSize: const Size(48, 38),
                backgroundColor: c.accent,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text(
                'Tambah',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800),
              ),
            ),
          ),
      ],
    );
  }
}

/// Sliver list rendering the clean white card list with empty-state recovery.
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
