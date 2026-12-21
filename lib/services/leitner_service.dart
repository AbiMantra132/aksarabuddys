import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/aksara_dataset.dart';
import '../models/aksara_card.dart';
import '../models/aksara_category.dart';
import 'card_deck_storage.dart';
import 'card_validator.dart';
import 'leitner_rules.dart';

/// Single Source of Truth for offline Leitner 5-box scheduling and CRUD cards.
class LeitnerService extends ChangeNotifier {
  LeitnerService(this._prefs) : _storage = LeitnerStorage(_prefs) {
    _hydrate();
  }

  static const intervals = LeitnerRules.intervals;

  final SharedPreferences _prefs;
  final LeitnerStorage _storage;
  SharedPreferences get preferences => _prefs;

  List<AksaraCard> _cards = List<AksaraCard>.of(aksaraDataset);
  Map<String, CardProgress> _progress = {};
  DateTime? _demoDate;
  bool _saving = false;
  String? _lastError;

  List<AksaraCard> get cards => List.unmodifiable(_cards);
  bool get saving => _saving;
  String? get lastError => _lastError;

  static DateTime calendarDay(DateTime date, [int offset = 0]) =>
      LeitnerRules.calendarDay(date, offset);

  static CardProgress schedule({
    required int box,
    required bool correct,
    required DateTime answeredOn,
  }) => LeitnerRules.schedule(box: box, correct: correct, answeredOn: answeredOn);

  DateTime get today {
    final realDay = calendarDay(DateTime.now());
    return _demoDate != null && _demoDate!.isAfter(realDay) ? _demoDate! : realDay;
  }

  bool get simulated =>
      _demoDate != null && _demoDate!.isAfter(calendarDay(DateTime.now()));

  void clearError() {
    if (_lastError == null) return;
    _lastError = null;
    notifyListeners();
  }

  void _hydrate() {
    try {
      final snapshot = _storage.load(maxBox: intervals.length);
      _cards = snapshot.cards;
      _progress = snapshot.progress;
      _demoDate = snapshot.demoDate;
    } catch (error, stack) {
      _report(error, stack, 'hydrating saved progress');
      _cards = List<AksaraCard>.of(aksaraDataset);
      _progress = {};
      _demoDate = null;
      _lastError = 'Data tersimpan tidak valid dan sudah disegarkan.';
    }
  }

  List<AksaraCard> cardsForCategory(AksaraCategory? category) => category == null
      ? cards
      : _cards.where((c) => c.category == category).toList();

  CardProgress progressFor(AksaraCard card, DateTime day) =>
      _progress[card.latin] ?? CardProgress(box: 1, nextReviewDate: day);

  List<AksaraCard> dueOn(DateTime date, {AksaraCategory? category}) {
    final day = calendarDay(date);
    return cardsForCategory(category)
        .where((card) => !progressFor(card, day).nextReviewDate.isAfter(day))
        .toList();
  }

  List<int> countsOn(DateTime day, {AksaraCategory? category}) {
    final counts = List.filled(intervals.length, 0);
    for (final card in cardsForCategory(category)) {
      counts[progressFor(card, day).box - 1]++;
    }
    return counts;
  }

  List<AksaraCard> cardsInBox(int box, DateTime day, {AksaraCategory? category}) =>
      cardsForCategory(category)
          .where((c) => progressFor(c, day).box == box)
          .toList();

  double masteryRatioOn(DateTime day, {AksaraCategory? category}) =>
      LeitnerRules.masteryRatio(countsOn(day, category: category));

  Future<void> answer(AksaraCard card, bool correct) async {
    final day = today;
    final progress = progressFor(card, day);
    if (progress.nextReviewDate.isAfter(day)) return;
    final next = schedule(box: progress.box, correct: correct, answeredOn: day);
    await _persist(_cards, {..._progress, card.latin: next}, _demoDate, false);
  }

  Future<bool> addCard(AksaraCard card) async {
    final err = AksaraCardValidator.validateLatin(card.latin, existingCards: _cards);
    if (err != null) return _failValidation(err);
    return _persist([..._cards, card], _progress, _demoDate, true);
  }

  Future<bool> updateCard(String oldLatin, AksaraCard updated) async {
    final idx = _cards.indexWhere((c) => c.latin == oldLatin);
    if (idx < 0) return false;
    final err = AksaraCardValidator.validateLatin(
      updated.latin,
      existingCards: _cards,
      editingLatin: oldLatin,
    );
    if (err != null) return _failValidation(err);
    final nextCards = [..._cards]..[idx] = updated;
    final nextProgress = {..._progress};
    if (oldLatin != updated.latin && nextProgress.containsKey(oldLatin)) {
      nextProgress[updated.latin] = nextProgress.remove(oldLatin)!;
    }
    return _persist(nextCards, nextProgress, _demoDate, true);
  }

  Future<bool> deleteCard(String latin) async {
    final nextCards = _cards.where((c) => c.latin != latin).toList();
    if (nextCards.length == _cards.length) return false;
    return _persist(nextCards, {..._progress}..remove(latin), _demoDate, true);
  }

  Future<void> restoreDefaultCards() =>
      _persist(List<AksaraCard>.of(aksaraDataset), {}, null, true);

  Future<void> advanceDay() =>
      _persist(_cards, _progress, calendarDay(today, 1), false);

  Future<void> reset() => _persist(_cards, {}, null, false);

  bool _failValidation(String err) {
    _lastError = err;
    notifyListeners();
    return false;
  }

  Future<bool> _persist(
    List<AksaraCard> nextCards,
    Map<String, CardProgress> nextProgress,
    DateTime? nextDemoDate,
    bool saveCards,
  ) async {
    if (_saving) return false;
    final prev = (_cards, _progress, _demoDate);
    _saving = true;
    _lastError = null;
    _cards = nextCards;
    _progress = nextProgress;
    _demoDate = nextDemoDate;
    notifyListeners();
    try {
      final okP = await _storage.saveProgress(nextProgress, nextDemoDate);
      final okC = !saveCards || await _storage.saveCards(nextCards);
      if (!okP || !okC) throw StateError('Gagal menulis data lokal.');
      return true;
    } catch (error, stack) {
      _cards = prev.$1;
      _progress = prev.$2;
      _demoDate = prev.$3;
      _lastError = 'Perubahan belum tersimpan. Silakan coba lagi.';
      _report(error, stack, 'persisting leitner state');
      return false;
    } finally {
      _saving = false;
      notifyListeners();
    }
  }

  void _report(Object error, StackTrace stack, String context) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        library: 'leitner_service',
        context: ErrorDescription(context),
      ),
    );
  }
}
