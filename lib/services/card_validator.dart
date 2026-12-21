import '../models/aksara_card.dart';

/// Pure Dart form & business validation for CRUD AksaraCard inputs.
class AksaraCardValidator {
  const AksaraCardValidator._();

  static String? validateGlyph(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Huruf aksara Bali wajib diisi.';
    if (trimmed.length > 16) return 'Huruf aksara maksimal 16 karakter.';
    return null;
  }

  static String? validateLatin(
    String? value, {
    required Iterable<AksaraCard> existingCards,
    String? editingLatin,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Nama latin wajib diisi.';
    if (trimmed.length > 24) return 'Nama latin maksimal 24 karakter.';
    final lower = trimmed.toLowerCase();
    final editingLower = editingLatin?.trim().toLowerCase();
    final duplicate = existingCards.any((card) {
      final candidate = card.latin.trim().toLowerCase();
      return candidate == lower && candidate != editingLower;
    });
    if (duplicate) return 'Nama latin "$trimmed" sudah ada di daftar kartu.';
    return null;
  }

  static String? validateWord(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Contoh kata aksara Bali wajib diisi.';
    return null;
  }

  static String? validateTransliteration(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Cara baca contoh kata wajib diisi.';
    return null;
  }

  static String? validateMeaning(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Arti bahasa Indonesia wajib diisi.';
    return null;
  }
}
