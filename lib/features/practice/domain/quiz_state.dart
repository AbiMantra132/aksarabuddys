import 'package:flutter/foundation.dart';

import '../../../data/aksara_dataset.dart';
import '../../../data/practice_dataset.dart';
import '../../../data/sentence_dataset.dart';
import '../../../models/aksara_card.dart';
import '../../../models/aksara_category.dart';
import '../../../models/learning_level.dart';

export 'quiz_scoring_rules.dart';

enum PracticeMode { campuran, aksara, kalimat }

@immutable
class QuizItem {
  const QuizItem({
    required this.id,
    required this.prompt,
    required this.displayText,
    required this.displayIsBalinese,
    required this.choices,
    required this.choicesAreBalinese,
    required this.answer,
    required this.displaySize,
    required this.feedbackHint,
    required this.speechText,
    required this.badge,
  });

  final String id;
  final String prompt;
  final String displayText;
  final bool displayIsBalinese;
  final List<String> choices;
  final bool choicesAreBalinese;
  final String answer;
  final double displaySize;
  final String feedbackHint;
  final String speechText;
  final String badge;
}

sealed class QuizUiState {
  const QuizUiState();
}

final class QuizLoading extends QuizUiState {
  const QuizLoading();
}

final class QuizEmpty extends QuizUiState {
  const QuizEmpty();
}

final class QuizError extends QuizUiState {
  const QuizError(this.message);
  final String message;
}

/// Pre-quiz lobby state: questions are prepared, waiting for user to press Start.
final class QuizReady extends QuizUiState {
  const QuizReady({required this.questions});
  final List<QuizItem> questions;
}

final class QuizActive extends QuizUiState {
  const QuizActive({
    required this.questions,
    required this.index,
    required this.score,
    this.points = 0,
    this.lastPointsEarned = 0,
    this.combo = 0,
    this.bestCombo = 0,
    this.selectedChoice,
  });

  final List<QuizItem> questions;
  final int index;
  final int score;
  final int points;
  final int lastPointsEarned;
  final int combo;
  final int bestCombo;
  final String? selectedChoice;

  QuizItem get current => questions[index];
  bool get isAnswered => selectedChoice != null;
  bool get isCorrect => selectedChoice == current.answer;
}

final class QuizCompleted extends QuizUiState {
  const QuizCompleted({
    required this.score,
    required this.total,
    this.points = 0,
    this.bestCombo = 0,
  });

  final int score;
  final int total;
  final int points;
  final int bestCombo;
}

/// Single Source of Truth for building quiz pools with unique shuffled choices.
class QuizPoolBuilder {
  const QuizPoolBuilder._();

  static PracticeMode defaultModeFor(LearningLevel level) => switch (level) {
    LearningLevel.pemula => PracticeMode.aksara,
    LearningLevel.menengah => PracticeMode.campuran,
    LearningLevel.mahir => PracticeMode.kalimat,
  };

  static List<QuizItem> build(
    PracticeMode mode, {
    List<AksaraCard>? cards,
    AksaraCategory? category,
  }) {
    final fullDeck = cards ?? aksaraDataset;
    final filtered = category == null
        ? fullDeck
        : fullDeck.where((c) => c.category == category).toList();
    final items = switch (mode) {
      PracticeMode.campuran => [
        for (final ex in practiceExercises)
          QuizItem(
            id: ex.id,
            prompt: ex.prompt,
            displayText: ex.displayText,
            displayIsBalinese: ex.displayIsBalinese,
            choices: [...ex.choices.toSet()]..shuffle(),
            choicesAreBalinese: ex.choicesAreBalinese,
            answer: ex.correctAnswer,
            displaySize: ex.displayIsBalinese ? 38 : 22,
            feedbackHint: ex.explanation,
            speechText: ex.speechText,
            badge: switch (ex.kind) {
              PracticeKind.readWord => 'Baca Kata',
              PracticeKind.readSentence => 'Baca Kalimat',
              PracticeKind.pickScript => 'Pilih Aksara',
            },
          ),
      ],
      PracticeMode.aksara => [
        for (final card in filtered)
          QuizItem(
            id: 'aksara_${card.latin}',
            prompt: 'Apa nama ${card.category.label.toLowerCase()} ini?',
            displayText: card.glyph,
            displayIsBalinese: true,
            choices: _choicesForCard(card, fullDeck),
            choicesAreBalinese: false,
            answer: card.latin,
            displaySize: 64,
            feedbackHint: card.usageNote.isNotEmpty
                ? '${card.latin}: ${card.usageNote}'
                : 'Ini adalah ${card.latin} (${card.transliteration} = ${card.meaning}).',
            speechText: card.latin,
            badge: card.category.shortLabel,
          ),
      ],
      PracticeMode.kalimat => [
        for (final s in sentenceDataset)
          QuizItem(
            id: 'kalimat_${s.id}',
            prompt: 'Apa arti kalimat Aksara Bali ini?',
            displayText: s.script,
            displayIsBalinese: true,
            choices: _choices(s.meaning, sentenceDataset.map((e) => e.meaning)),
            choicesAreBalinese: false,
            answer: s.meaning,
            displaySize: 32,
            feedbackHint: '${s.latin} — artinya "${s.meaning}".',
            speechText: s.latin,
            badge: s.level.shortLabel,
          ),
      ],
    };
    items.shuffle();
    if (mode == PracticeMode.aksara && category == null && items.length > 18) {
      return items.take(18).toList();
    }
    return items;
  }

  static List<String> _choicesForCard(AksaraCard card, List<AksaraCard> deck) {
    final same = deck.where((c) => c.category == card.category).map((c) => c.latin);
    return _choices(card.latin, same.length >= 4 ? same : deck.map((c) => c.latin));
  }

  static List<String> _choices(String answer, Iterable<String> pool) {
    final distractors = pool.toSet()..remove(answer);
    final list = distractors.toList()..shuffle();
    return [answer, ...list.take(3)]..shuffle();
  }
}
