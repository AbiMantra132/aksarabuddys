import 'package:flutter/foundation.dart';

import 'learning_level.dart';

enum PracticeKind { readWord, readSentence, pickScript }

@immutable
class PracticeExercise {
  const PracticeExercise({
    required this.id,
    required this.level,
    required this.kind,
    required this.prompt,
    required this.displayText,
    required this.displayIsBalinese,
    required this.choices,
    required this.choicesAreBalinese,
    required this.correctAnswer,
    required this.explanation,
    required this.speechText,
  });

  final String id;
  final LearningLevel level;
  final PracticeKind kind;
  final String prompt;
  final String displayText;
  final bool displayIsBalinese;
  final List<String> choices;
  final bool choicesAreBalinese;
  final String correctAnswer;
  final String explanation;
  final String speechText;
}
