import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/services/tts_service.dart';
import '../core/theme/app_tokens.dart';
import '../core/widgets/window_shell.dart';
import '../features/library/presentation/widgets/aksara_detail_sheet.dart';
import '../models/aksara_card.dart';
import '../models/aksara_category.dart';
import '../services/leitner_service.dart';
import '../widgets/catalog_header.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/overlapping_deck_sliver.dart';
import 'card_form_screen.dart';

/// Daftar Kartu Aksara screen with clear Indonesian helper copy, Tahap 1-5
/// filters, and clean white cards.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.tts});
  final TtsService tts;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _searchCtrl = TextEditingController();
  bool _searching = false;
  bool _showSentences = false;
  int? _boxFilter;
  AksaraCategory? _category;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openForm([AksaraCard? editing]) async {
    HapticFeedback.lightImpact();
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CardFormScreen(
          editing: editing,
          initialCategory: editing?.category ?? _category,
        ),
      ),
    );
    if (saved == true && mounted) {
      final msg = editing == null
          ? 'Kartu aksara baru berhasil ditambahkan.'
          : 'Perubahan kartu berhasil disimpan.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _confirmDelete(AksaraCard card) async {
    final okDialog = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Hapus kartu "${card.latin}"?'),
        content: const Text('Kartu dan progres hafalan aksara ini akan dihapus.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (okDialog != true || !mounted) return;
    final ok = await context.read<LeitnerService>().deleteCard(card.latin);
    if (mounted) {
      final msg = ok ? 'Kartu "${card.latin}" berhasil dihapus.' : 'Kartu gagal dihapus.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  void _openDetail(AksaraCard card) {
    widget.tts.speak(context, card.latin);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.colors.surfaceLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSpacingTokens.radius28)),
      ),
      builder: (sheetCtx) => AksaraDetailSheet(
        card: card,
        onAudio: () => widget.tts.speak(sheetCtx, card.latin),
        onEdit: () { Navigator.pop(sheetCtx); _openForm(card); },
        onDelete: () { Navigator.pop(sheetCtx); _confirmDelete(card); },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<LeitnerService>();
    final t = Theme.of(context).textTheme;
    final day = service.today;
    final q = _searchCtrl.text.trim().toLowerCase();
    final visible = service.cardsForCategory(_category).where((card) {
      if (_boxFilter != null && service.progressFor(card, day).box != _boxFilter) return false;
      return q.isEmpty ||
          card.latin.toLowerCase().contains(q) ||
          card.meaning.toLowerCase().contains(q) ||
          card.transliteration.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: context.colors.canvas,
      appBar: CatalogAppBar(
        totalCount: service.cards.length,
        searching: _searching,
        searchCtrl: _searchCtrl,
        boxFilter: _boxFilter,
        showAdd: !_showSentences,
        onToggleSearch: () => setState(() {
          _searching = !_searching;
          if (!_searching) _searchCtrl.clear();
        }),
        onSearchChanged: () => setState(() {}),
        onBoxFilter: (box) => setState(() => _boxFilter = box),
        onAdd: _openForm,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final gutter = AdaptiveGutter.horizontalFor(constraints.maxWidth);
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(gutter, 8, gutter, 12),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Daftar aksara untuk latihan flashcard. Ketuk Tambah untuk membuat kartu catatan sendiri.',
                        style: t.bodySmall,
                      ),
                      const SizedBox(height: AppSpacingTokens.space12),
                      ModeSegmentBar(
                        labels: ['${service.cards.length} Aksara', 'Contoh Kalimat'],
                        selectedIndex: _showSentences ? 1 : 0,
                        onSelected: (i) => setState(() => _showSentences = i == 1),
                      ),
                      if (!_showSentences) ...[
                        const SizedBox(height: AppSpacingTokens.space8),
                        CategoryFilterBar(
                          selected: _category,
                          onSelected: (cat) => setState(() => _category = cat),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (!_showSentences)
                OverlappingDeckSliver(
                  cards: visible,
                  day: day,
                  gutter: gutter,
                  progressFor: service.progressFor,
                  onTapCard: _openDetail,
                  onAudio: (card) => widget.tts.speak(context, card.latin),
                  onEdit: _openForm,
                  onAddCard: _openForm,
                  onResetFilter: () => setState(() {
                    _searchCtrl.clear();
                    _boxFilter = null;
                    _category = null;
                  }),
                )
              else
                CatalogSentenceSliver(
                  gutter: gutter,
                  onAudio: (text) => widget.tts.speak(context, text),
                ),
            ],
          );
        },
      ),
    );
  }
}
