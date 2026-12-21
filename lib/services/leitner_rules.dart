import '../models/aksara_card.dart';

/// Pure Dart business rules for the 5-box Leitner spaced-repetition schedule.
class LeitnerRules {
  const LeitnerRules._();

  static const intervals = [1, 2, 4, 8, 16];

  static DateTime calendarDay(DateTime date, [int offset = 0]) =>
      DateTime(date.year, date.month, date.day + offset);

  static CardProgress schedule({
    required int box,
    required bool correct,
    required DateTime answeredOn,
  }) {
    final nextBox = correct ? (box < intervals.length ? box + 1 : box) : 1;
    return CardProgress(
      box: nextBox,
      nextReviewDate: calendarDay(answeredOn, intervals[nextBox - 1]),
    );
  }

  static double masteryRatio(List<int> counts) {
    final total = counts.fold<int>(0, (sum, c) => sum + c);
    final maxSteps = total * (intervals.length - 1);
    if (maxSteps == 0) return 0;
    var earned = 0;
    for (var i = 0; i < counts.length; i++) {
      earned += counts[i] * i;
    }
    return earned / maxSteps;
  }
}
