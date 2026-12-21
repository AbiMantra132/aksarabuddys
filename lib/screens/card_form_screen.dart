import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/ambient_background.dart';
import '../core/widgets/window_shell.dart';
import '../models/aksara_card.dart';
import '../models/aksara_category.dart';
import '../services/leitner_service.dart';
import '../widgets/card_form_fields.dart';

/// Validated CRUD form screen using CustomScrollView + Sliver and IME-safe insets.
class CardFormScreen extends StatefulWidget {
  const CardFormScreen({super.key, this.editing, this.initialCategory});
  final AksaraCard? editing;
  final AksaraCategory? initialCategory;

  @override
  State<CardFormScreen> createState() => _CardFormScreenState();
}

class _CardFormScreenState extends State<CardFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _glyph;
  late final TextEditingController _latin;
  late final TextEditingController _word;
  late final TextEditingController _translit;
  late final TextEditingController _meaning;
  late final TextEditingController _emoji;
  late final TextEditingController _usageNote;
  late AksaraCategory _category;
  bool _dirty = false;

  bool get _isEditing => widget.editing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.editing;
    _category = e?.category ?? widget.initialCategory ?? AksaraCategory.wianjana;
    _glyph = TextEditingController(text: e?.glyph ?? '');
    _latin = TextEditingController(text: e?.latin ?? '');
    _word = TextEditingController(text: e?.word ?? '');
    _translit = TextEditingController(text: e?.transliteration ?? '');
    _meaning = TextEditingController(text: e?.meaning ?? '');
    _emoji = TextEditingController(text: e?.emoji ?? '');
    _usageNote = TextEditingController(text: e?.usageNote ?? '');
    for (final ctrl in [
      _glyph,
      _latin,
      _word,
      _translit,
      _meaning,
      _emoji,
      _usageNote,
    ]) {
      ctrl.addListener(_onFieldChanged);
    }
  }

  void _onFieldChanged() {
    if (mounted) setState(() => _dirty = true);
  }

  @override
  void dispose() {
    for (final ctrl in [
      _glyph,
      _latin,
      _word,
      _translit,
      _meaning,
      _emoji,
      _usageNote,
    ]) {
      ctrl.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final service = context.read<LeitnerService>();
    final emojiText = _emoji.text.trim();
    final card = AksaraCard(
      _glyph.text.trim(),
      _latin.text.trim(),
      _word.text.trim(),
      _translit.text.trim(),
      _meaning.text.trim(),
      emoji: emojiText.isEmpty ? '✨' : emojiText,
      syllableHint: widget.editing?.syllableHint ?? '',
      category: _category,
      usageNote: _usageNote.text.trim(),
    );
    HapticFeedback.mediumImpact();
    final ok = _isEditing
        ? await service.updateCard(widget.editing!.latin, card)
        : await service.addCard(card);
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context, true);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(service.lastError ?? 'Kartu gagal disimpan.')),
    );
  }

  Future<void> _confirmDiscard() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Batalkan perubahan?'),
        content: const Text('Isian kartu yang belum disimpan akan hilang.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Lanjut Isi')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Batalkan')),
        ],
      ),
    );
    if (leave == true && mounted) Navigator.pop(context, false);
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<LeitnerService>();
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _dirty) _confirmDiscard();
      },
      child: AmbientBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            title: Text(_isEditing ? 'Ubah Kartu Aksara' : 'Tambah Kartu Aksara'),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final gutter = AdaptiveGutter.horizontalFor(constraints.maxWidth);
              return CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      gutter,
                      AppSpacingTokens.space12,
                      gutter,
                      AppSpacingTokens.space24 + bottomInset,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            _isEditing
                                ? 'Perbarui detail aksara atau contoh kata untuk latihan flashcard.'
                                : 'Buat kartu aksara buatan sendiri untuk melatih huruf atau kosakata Bali tambahanmu.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: AppSpacingTokens.space12),
                          CardFormFields(
                            formKey: _formKey,
                            glyph: _glyph,
                            latin: _latin,
                            word: _word,
                            translit: _translit,
                            meaning: _meaning,
                            emoji: _emoji,
                            usageNote: _usageNote,
                            category: _category,
                            onCategoryChanged: (cat) => setState(() {
                              _category = cat;
                              _dirty = true;
                            }),
                            existingCards: service.cards,
                            editingLatin: widget.editing?.latin,
                            isEditing: _isEditing,
                            saving: service.saving,
                            onSubmit: _submit,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
