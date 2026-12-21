import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/window_shell.dart';
import '../../../../models/aksara_category.dart';
import '../../../../widgets/category_filter_bar.dart';
import '../../domain/quiz_state.dart';
import 'quiz_lobby_view.dart';
import 'quiz_question_view.dart';
import 'quiz_result_view.dart';

/// Mode switcher + optional category filter bar (only shown before quiz starts).
class QuizModeHeader extends StatelessWidget {
  const QuizModeHeader({
    super.key,
    required this.gutter,
    required this.mode,
    required this.category,
    required this.onMode,
    required this.onCategory,
  });

  final double gutter;
  final PracticeMode mode;
  final AksaraCategory? category;
  final ValueChanged<PracticeMode> onMode;
  final ValueChanged<AksaraCategory?> onCategory;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: EdgeInsets.fromLTRB(gutter, 8, gutter, 8),
        child: ModeSegmentBar(
          labels: const ['Campuran', 'Aksara', 'Kalimat'],
          selectedIndex: mode.index,
          onSelected: (i) {
            HapticFeedback.selectionClick();
            onMode(PracticeMode.values[i]);
          },
        ),
      ),
      if (mode == PracticeMode.aksara)
        Padding(
          padding: EdgeInsets.fromLTRB(gutter, 0, gutter, 8),
          child: CategoryFilterBar(selected: category, onSelected: onCategory),
        ),
    ],
  );
}

/// Rolling animated Wayground points pill for the Quiz AppBar.
class QuizPointsPill extends StatelessWidget {
  const QuizPointsPill({super.key, required this.points});
  final int points;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacingTokens.space16),
      child: Center(
        child: TweenAnimationBuilder<int>(
          tween: IntTween(begin: 0, end: points),
          duration: const Duration(milliseconds: 360),
          builder: (_, val, _) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: c.accentSoft,
              borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
            ),
            child: Text(
              '$val POIN',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
                color: c.accent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Exhaustive renderer for [QuizUiState] (Loading, Empty, Error, Ready, Active, Done).
class QuizStateBody extends StatelessWidget {
  const QuizStateBody({
    super.key,
    required this.state,
    required this.mode,
    required this.category,
    required this.onStart,
    required this.onSelect,
    required this.onRestart,
    required this.onBackToLobby,
    required this.onAudio,
  });

  final QuizUiState state;
  final PracticeMode mode;
  final AksaraCategory? category;
  final VoidCallback onStart;
  final ValueChanged<String> onSelect;
  final VoidCallback onRestart;
  final VoidCallback onBackToLobby;
  final ValueChanged<String> onAudio;

  @override
  Widget build(BuildContext context) => switch (state) {
    QuizLoading() => const StateLoadingView(),
    QuizEmpty() => StateEmptyView(
      title: 'Belum ada soal',
      subtitle: 'Coba pilih kategori soal lainnya.',
      actionLabel: 'Muat Ulang',
      onAction: onBackToLobby,
    ),
    QuizError(:final message) => StateErrorView(
      message: message,
      onRetry: onBackToLobby,
    ),
    QuizReady(:final questions) => QuizLobbyView(
      mode: mode,
      category: category,
      questionCount: questions.length,
      onStart: onStart,
    ),
    final QuizActive active => QuizQuestionView(
      state: active,
      onSelect: onSelect,
      onAudio: onAudio,
    ),
    QuizCompleted(:final score, :final total, :final points, :final bestCombo) =>
      QuizResultView(
        score: score,
        total: total,
        points: points,
        bestCombo: bestCombo,
        onRestart: onRestart,
        onBackToLobby: onBackToLobby,
      ),
  };
}
