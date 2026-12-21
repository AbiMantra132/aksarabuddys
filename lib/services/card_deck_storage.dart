import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/aksara_dataset.dart';
import '../models/aksara_card.dart';

class LeitnerSnapshot {
  const LeitnerSnapshot({
    required this.cards,
    required this.progress,
    required this.demoDate,
  });

  final List<AksaraCard> cards;
  final Map<String, CardProgress> progress;
  final DateTime? demoDate;
}

/// Offline local storage adapter for AksaraCard CRUD deck & Leitner progress.
class LeitnerStorage {
  const LeitnerStorage(this._prefs);

  static const progressKey = 'leitner_v1';
  static const cardsKey = 'aksara_cards_v1';

  final SharedPreferences _prefs;

  LeitnerSnapshot load({required int maxBox}) {
    final cards = _loadCards();
    final saved = _prefs.getString(progressKey);
    if (saved == null) {
      return LeitnerSnapshot(cards: cards, progress: {}, demoDate: null);
    }
    final json = jsonDecode(saved) as Map<String, dynamic>;
    final demoDate = DateTime.tryParse(json['demoDate'] as String? ?? '');
    final rawProgress = json['cards'];
    final progress = <String, CardProgress>{};
    if (rawProgress is Map<String, dynamic>) {
      for (final entry in rawProgress.entries) {
        final parsed = CardProgress.fromJson(
          entry.value as Map<String, dynamic>,
        );
        progress[entry.key] = parsed.copyWith(
          box: parsed.box.clamp(1, maxBox),
        );
      }
    }
    return LeitnerSnapshot(
      cards: cards,
      progress: progress,
      demoDate: demoDate,
    );
  }

  List<AksaraCard> _loadCards() {
    final raw = _prefs.getString(cardsKey);
    if (raw == null) return List<AksaraCard>.of(aksaraDataset);
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => AksaraCard.fromJson(item as Map<String, dynamic>))
        .where((c) => c.glyph.isNotEmpty && c.latin.isNotEmpty)
        .toList();
  }

  Future<bool> saveProgress(
    Map<String, CardProgress> progress,
    DateTime? demoDate,
  ) => _prefs.setString(
    progressKey,
    jsonEncode({
      'demoDate': demoDate?.toIso8601String(),
      'cards': progress.map((k, v) => MapEntry(k, v.toJson())),
    }),
  );

  Future<bool> saveCards(List<AksaraCard> cards) => _prefs.setString(
    cardsKey,
    jsonEncode(cards.map((c) => c.toJson()).toList()),
  );
}
