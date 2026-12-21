import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/services/tts_service.dart';
import '../core/theme/app_tokens.dart';
import '../core/widgets/window_shell.dart';
import '../features/practice/domain/quiz_state.dart';
import '../features/practice/presentation/widgets/quiz_state_body.dart';
import '../models/aksara_card.dart';
import '../models/aksara_category.dart';
import '../models/learning_level.dart';
import '../services/leitner_service.dart';
import '../services/profile_service.dart';

/// Focus-locked Quizizz / Wayground quiz screen (no timer):
/// opens in Pre-Quiz Lobby, locks navigation & mode switching while active,
/// and auto-advances straight to the next question after answering.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.tts,
    this.onLockChanged,
    this.autoAdvanceDelay = const Duration(milliseconds: 950),
  });

  final TtsService tts;
  final ValueChanged<bool>? onLockChanged;
  final Duration autoAdvanceDelay;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  PracticeMode _mode = PracticeMode.aksara;
  AksaraCategory? _category;
  LearningLevel? _lastLevel;
  int _lastCardCount = -1;
  QuizUiState _uiState = const QuizLoading();
  Timer? _advanceTimer;

  bool get _isLocked => _uiState is QuizActive;

  @override
  void dispose() {
    _advanceTimer?.cancel();
    super.dispose();
  }

  void _syncDependencies(LearningLevel level, List<AksaraCard> cards) {
    if (_isLocked) return;
    final changed = _lastLevel != level;
    if (!changed && _lastCardCount == cards.length) return;
    _lastLevel = level;
    _lastCardCount = cards.length;
    _prepareLobby(changed ? QuizPoolBuilder.defaultModeFor(level) : _mode, cards, _category);
  }

  void _prepareLobby(PracticeMode mode, List<AksaraCard> cards, AksaraCategory? cat) {
    try {
      final pool = QuizPoolBuilder.build(mode, cards: cards, category: cat);
      _mode = mode;
      _category = cat;
      _uiState = pool.isEmpty ? const QuizEmpty() : QuizReady(questions: pool);
    } catch (error, stackTrace) {
      FlutterError.reportError(FlutterErrorDetails(exception: error, stack: stackTrace, library: 'quiz_screen'));
      _uiState = const QuizError('Soal latihan gagal dimuat.');
    }
  }

  void _selectMode(PracticeMode mode, {AksaraCategory? cat, bool updateCat = false}) {
    if (_isLocked) return;
    _advanceTimer?.cancel();
    setState(() => _prepareLobby(mode, context.read<LeitnerService>().cards, updateCat ? cat : _category));
    widget.onLockChanged?.call(false);
  }

  void _startQuiz() {
    final pool = QuizPoolBuilder.build(_mode, cards: context.read<LeitnerService>().cards, category: _category);
    if (pool.isEmpty) {
      setState(() => _uiState = const QuizEmpty());
      return;
    }
    _advanceTimer?.cancel();
    HapticFeedback.mediumImpact();
    setState(() => _uiState = QuizActive(questions: pool, index: 0, score: 0));
    widget.onLockChanged?.call(true);
  }

  void _selectChoice(String choice) {
    final cur = _uiState;
    if (cur is! QuizActive || cur.isAnswered) return;
    final ok = choice == cur.current.answer;
    ok ? HapticFeedback.mediumImpact() : HapticFeedback.heavyImpact();
    final combo = ok ? cur.combo + 1 : 0;
    final earned = QuizScoringRules.computePoints(isCorrect: ok, nextStreak: combo);
    setState(() => _uiState = QuizActive(questions: cur.questions, index: cur.index, score: ok ? cur.score + 1 : cur.score, points: cur.points + earned, lastPointsEarned: earned, combo: combo, bestCombo: combo > cur.bestCombo ? combo : cur.bestCombo, selectedChoice: choice));
    _advanceTimer?.cancel();
    _advanceTimer = Timer(widget.autoAdvanceDelay, _advanceNext);
  }

  void _advanceNext() {
    if (!mounted) return;
    final cur = _uiState;
    if (cur is! QuizActive) return;
    final next = cur.index + 1;
    if (next >= cur.questions.length) {
      HapticFeedback.mediumImpact();
      setState(() => _uiState = QuizCompleted(score: cur.score, total: cur.questions.length, points: cur.points, bestCombo: cur.bestCombo));
      widget.onLockChanged?.call(false);
      return;
    }
    setState(() => _uiState = QuizActive(questions: cur.questions, index: next, score: cur.score, points: cur.points, combo: cur.combo, bestCombo: cur.bestCombo));
  }

  void _showLockNotice() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Selesaikan kuis terlebih dahulu sebelum berpindah halaman.'), duration: Duration(seconds: 2)));
  }

  @override
  Widget build(BuildContext context) {
    _syncDependencies(context.watch<ProfileService>().level, context.watch<LeitnerService>().cards);
    final pts = switch (_uiState) {
      QuizActive(:final points) => points,
      QuizCompleted(:final points) => points,
      _ => 0,
    };

    return PopScope(
      canPop: !_isLocked,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _isLocked) _showLockNotice();
      },
      child: Scaffold(
        backgroundColor: context.colors.canvas,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(_isLocked ? 'Kuis Berlangsung' : 'Mode Kuis'),
          actions: [if (_isLocked || _uiState is QuizCompleted) QuizPointsPill(points: pts)],
        ),
        body: LayoutBuilder(
          builder: (_, box) {
            final g = AdaptiveGutter.horizontalFor(box.maxWidth);
            return Column(
              children: [
                if (!_isLocked && _uiState is! QuizCompleted)
                  QuizModeHeader(gutter: g, mode: _mode, category: _category, onMode: _selectMode, onCategory: (cat) => _selectMode(_mode, cat: cat, updateCat: true)),
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(g, 8, g, 24),
                        sliver: SliverToBoxAdapter(
                          child: QuizStateBody(state: _uiState, mode: _mode, category: _category, onStart: _startQuiz, onSelect: _selectChoice, onRestart: _startQuiz, onBackToLobby: () => _selectMode(_mode), onAudio: (t) => widget.tts.speak(context, t)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
