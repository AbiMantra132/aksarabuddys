import 'package:flutter/foundation.dart';

import 'aksara_category.dart';

@immutable
class AksaraCard {
  const AksaraCard(
    this.glyph,
    this.latin,
    this.word,
    this.transliteration,
    this.meaning, {
    this.emoji = '✨',
    this.syllableHint = '',
    this.category = AksaraCategory.wianjana,
    this.usageNote = '',
  });

  final String glyph;
  final String latin;
  final String word;
  final String transliteration;
  final String meaning;
  final String emoji;
  final String syllableHint;
  final AksaraCategory category;
  final String usageNote;

  /// Child-friendly phrase connecting the Balinese letter to an everyday word
  /// without dictionary-style "kata1 · kata2" or redundant "Naga — Naga".
  String get childFriendlyExample {
    final spoken = syllableHint.isNotEmpty ? syllableHint : transliteration;
    final sameWord = transliteration.toLowerCase() == meaning.toLowerCase();
    if (sameWord) return 'Seperti kata $spoken';
    return 'Seperti kata $spoken (artinya $meaning)';
  }

  /// Compact grid tile label so long names like "Gantungan Ha" fit cleanly.
  String get shortTileLabel => latin
      .replaceFirst('Gantungan ', 'Gnt. ')
      .replaceFirst('Gempelan ', 'Gmp. ');

  factory AksaraCard.fromJson(Map<String, dynamic> json) => AksaraCard(
    (json['glyph'] as String? ?? '').trim(),
    (json['latin'] as String? ?? '').trim(),
    (json['word'] as String? ?? '').trim(),
    (json['transliteration'] as String? ?? '').trim(),
    (json['meaning'] as String? ?? '').trim(),
    emoji: (json['emoji'] as String?)?.trim().isNotEmpty == true
        ? (json['emoji'] as String).trim()
        : '✨',
    syllableHint: (json['syllableHint'] as String? ?? '').trim(),
    category: AksaraCategory.fromId(json['category'] as String?),
    usageNote: (json['usageNote'] as String? ?? '').trim(),
  );

  factory AksaraCard.fromMap(Map<String, dynamic> map) =>
      AksaraCard.fromJson(map);

  Map<String, dynamic> toJson() => {
    'glyph': glyph,
    'latin': latin,
    'word': word,
    'transliteration': transliteration,
    'meaning': meaning,
    'emoji': emoji,
    'syllableHint': syllableHint,
    'category': category.id,
    'usageNote': usageNote,
  };

  Map<String, dynamic> toMap() => toJson();

  AksaraCard copyWith({
    String? glyph,
    String? latin,
    String? word,
    String? transliteration,
    String? meaning,
    String? emoji,
    String? syllableHint,
    AksaraCategory? category,
    String? usageNote,
  }) => AksaraCard(
    glyph ?? this.glyph,
    latin ?? this.latin,
    word ?? this.word,
    transliteration ?? this.transliteration,
    meaning ?? this.meaning,
    emoji: emoji ?? this.emoji,
    syllableHint: syllableHint ?? this.syllableHint,
    category: category ?? this.category,
    usageNote: usageNote ?? this.usageNote,
  );

  @override
  bool operator ==(Object other) =>
      other is AksaraCard &&
      other.glyph == glyph &&
      other.latin == latin &&
      other.word == word &&
      other.transliteration == transliteration &&
      other.meaning == meaning &&
      other.emoji == emoji &&
      other.syllableHint == syllableHint &&
      other.category == category &&
      other.usageNote == usageNote;

  @override
  int get hashCode => Object.hash(
    glyph,
    latin,
    word,
    transliteration,
    meaning,
    emoji,
    syllableHint,
    category,
    usageNote,
  );
}

@immutable
class CardProgress {
  const CardProgress({required this.box, required this.nextReviewDate});

  final int box;
  final DateTime nextReviewDate;

  factory CardProgress.fromJson(Map<String, dynamic> json) {
    final date = DateTime.parse(json['nextReviewDate'] as String);
    return CardProgress(
      box: json['box'] as int,
      nextReviewDate: DateTime(date.year, date.month, date.day),
    );
  }

  factory CardProgress.fromMap(Map<String, dynamic> map) =>
      CardProgress.fromJson(map);

  CardProgress copyWith({int? box, DateTime? nextReviewDate}) => CardProgress(
    box: box ?? this.box,
    nextReviewDate: nextReviewDate ?? this.nextReviewDate,
  );

  Map<String, dynamic> toJson() => {
    'box': box,
    'nextReviewDate': nextReviewDate.toIso8601String().split('T').first,
  };

  Map<String, dynamic> toMap() => toJson();

  @override
  bool operator ==(Object other) =>
      other is CardProgress &&
      other.box == box &&
      other.nextReviewDate == nextReviewDate;

  @override
  int get hashCode => Object.hash(box, nextReviewDate);
}
