import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/services/tts_service.dart';
import '../core/theme/app_tokens.dart';
import '../core/widgets/tactile_tile.dart';
import '../core/widgets/window_shell.dart';
import '../features/learning/presentation/widgets/aksara_study_view.dart';
import '../features/learning/presentation/widgets/sentence_study_view.dart';
import '../models/aksara_card.dart';
import '../models/aksara_category.dart';
import '../models/learning_level.dart';
import '../services/leitner_service.dart';

/// Mode Belajar screen in pure Blue & White with chunky Cobalt progress bar.
class StudyScreen extends StatefulWidget {
  const StudyScreen({
    super.key,
    required this.tts,
    this.initialMode = 0,
    this.onOpenPractice,
  });

  final TtsService tts;
  final int initialMode;
  final VoidCallback? onOpenPractice;

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late int _modeIndex;
  AksaraCategory? _category;
  String? _revealedLatin;
  LearningLevel? _sentenceFilter;
  int _sentenceIndex = 0;
  bool _sentenceRevealed = false;

  @override
  void initState() {
    super.initState();
    _modeIndex = widget.initialMode;
  }

  Future<void> _answer(AksaraCard card, bool correct) async {
    await context.read<LeitnerService>().answer(card, correct);
    if (mounted) setState(() => _revealedLatin = null);
  }

  Future<void> _advanceDay() async {
    await context.read<LeitnerService>().advanceDay();
    if (mounted) setState(() => _revealedLatin = null);
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ulangi progres belajar?'),
        content: const Text('Semua aksara akan kembali ke Kotak 1 dan simulasi hari dihapus.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Ulangi')),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await context.read<LeitnerService>().reset();
      if (mounted) setState(() => _revealedLatin = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<LeitnerService>();
    final c = context.colors;
    final day = service.today;
    final due = service.dueOn(day, category: _category);
    final total = service.cardsForCategory(_category).length;
    final activeCard = due.firstOrNull;
    final activeBox =
        activeCard != null ? service.progressFor(activeCard, day).box : 1;
    final interval = LeitnerService.intervals[activeBox - 1];
    final doneRatio =
        total == 0 ? 1.0 : ((total - due.length) / total).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: c.canvas,
      appBar: AppBar(
        title: Text(_modeIndex == 0 ? 'Mode Belajar' : 'Baca Kalimat'),
        actions: [
          if (_modeIndex == 0 && activeCard != null)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacingTokens.space16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacingTokens.space12, vertical: AppSpacingTokens.space4 + 1),
                  decoration: BoxDecoration(color: c.accentSoft, borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull)),
                  child: Text('Kotak $activeBox • $interval Hari', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: c.accent)),
                ),
              ),
            ),
        ],
        bottom: _modeIndex == 0
            ? PreferredSize(
                preferredSize: const Size.fromHeight(20),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(AppSpacingTokens.space16, 0, AppSpacingTokens.space16, AppSpacingTokens.space8),
                  child: GlossyProgressBar(value: doneRatio, height: 12, trackColor: c.surface, fillColor: c.accent),
                ),
              )
            : null,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final gutter = AdaptiveGutter.horizontalFor(constraints.maxWidth);
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(gutter, AppSpacingTokens.space8, gutter, AppSpacingTokens.space8),
                child: ModeSegmentBar(
                  labels: const ['Kartu Aksara', 'Baca Kalimat'],
                  icons: const [Icons.style_rounded, Icons.short_text_rounded],
                  selectedIndex: _modeIndex,
                  onSelected: (index) {
                    HapticFeedback.selectionClick();
                    setState(() => _modeIndex = index);
                  },
                ),
              ),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(gutter, AppSpacingTokens.space8, gutter, AppSpacingTokens.space24),
                      sliver: SliverToBoxAdapter(
                        child: _modeIndex == 0
                            ? AksaraStudyView(
                                service: service,
                                category: _category,
                                onCategoryChanged: (cat) => setState(() {
                                  _category = cat;
                                  _revealedLatin = null;
                                }),
                                revealedLatin: _revealedLatin,
                                onFlip: (latin) {
                                  if (service.saving) return;
                                  setState(() => _revealedLatin = _revealedLatin == latin ? null : latin);
                                },
                                onAnswer: _answer,
                                onAudio: (text) => widget.tts.speak(context, text),
                                onAdvanceDay: _advanceDay,
                                onReset: _confirmReset,
                                onOpenPractice: () {
                                  Navigator.pop(context);
                                  widget.onOpenPractice?.call();
                                },
                              )
                            : SentenceStudyView(
                                filter: _sentenceFilter,
                                index: _sentenceIndex,
                                revealed: _sentenceRevealed,
                                onFilterChanged: (level) => setState(() {
                                  _sentenceFilter = level;
                                  _sentenceIndex = 0;
                                  _sentenceRevealed = false;
                                }),
                                onToggleReveal: () => setState(() => _sentenceRevealed = !_sentenceRevealed),
                                onNavigate: (idx) => setState(() {
                                  _sentenceIndex = idx;
                                  _sentenceRevealed = false;
                                }),
                                onAudio: (text) => widget.tts.speak(context, text),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
