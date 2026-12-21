/// Pure Dart Wayground / Quizizz scoring rules (no timer):
/// base 100 pts scaled by streak multiplier (1.0x -> 2.0x).
class QuizScoringRules {
  const QuizScoringRules._();

  static const int basePoints = 100;

  static double streakMultiplier(int streak) {
    if (streak >= 4) return 2.0;
    if (streak == 3) return 1.5;
    if (streak == 2) return 1.2;
    return 1.0;
  }

  static int computePoints({
    required bool isCorrect,
    required int nextStreak,
  }) {
    if (!isCorrect) return 0;
    return (basePoints * streakMultiplier(nextStreak)).round();
  }
}
