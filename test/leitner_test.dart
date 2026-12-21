import 'package:belajar_aksara_bali/data/aksara_dataset.dart';
import 'package:belajar_aksara_bali/features/practice/domain/quiz_state.dart';
import 'package:belajar_aksara_bali/models/aksara_card.dart';
import 'package:belajar_aksara_bali/models/aksara_category.dart';
import 'package:belajar_aksara_bali/services/card_validator.dart';
import 'package:belajar_aksara_bali/services/leitner_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final answeredOn = DateTime(2026, 3, 1, 19, 45);
  final totalDefault = aksaraDataset.length;

  group('Aturan Bisnis Sistem Kotak Leitner (5 Kotak)', () {
    test('Kartu baru otomatis masuk Kotak 1 dan mencakup 7 kategori aksara (75 kartu)', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final service = LeitnerService(prefs);
      final day = DateTime(2026, 3, 1);

      expect(totalDefault, 75);
      expect(service.dueOn(day, category: AksaraCategory.wianjana).length, 18);
      expect(service.dueOn(day, category: AksaraCategory.penganggeSuara).length, 6);
      expect(service.dueOn(day, category: AksaraCategory.penganggeTengenan).length, 4);
      expect(service.dueOn(day, category: AksaraCategory.gantungan).length, 18);
      expect(service.dueOn(day, category: AksaraCategory.aksaraSuara).length, 7);
      expect(service.dueOn(day, category: AksaraCategory.swalalita).length, 12);
      expect(service.dueOn(day, category: AksaraCategory.angkaBali).length, 10);

      final firstCard = service.cards.first;
      final progress = service.progressFor(firstCard, day);
      expect(progress.box, 1);
      expect(progress.nextReviewDate, day);
      expect(service.countsOn(day), [totalDefault, 0, 0, 0, 0]);
      expect(service.dueOn(day).length, totalDefault);
    });

    test('Contoh uji 1: Kotak 2 dijawab benar 1 Maret -> Kotak 3, muncul 5 Maret', () {
      final result = LeitnerService.schedule(
        box: 2,
        correct: true,
        answeredOn: answeredOn,
      );
      expect(result.box, 3);
      expect(result.nextReviewDate, DateTime(2026, 3, 5));
    });

    test('Contoh uji 2: Kotak 4 dijawab salah -> Kotak 1, muncul besok', () {
      final result = LeitnerService.schedule(
        box: 4,
        correct: false,
        answeredOn: answeredOn,
      );
      expect(result.box, 1);
      expect(result.nextReviewDate, DateTime(2026, 3, 2));
    });

    test('Contoh uji 3: Kotak 5 dijawab benar -> tetap Kotak 5, muncul +16 hari', () {
      final result = LeitnerService.schedule(
        box: 5,
        correct: true,
        answeredOn: answeredOn,
      );
      expect(result.box, 5);
      expect(result.nextReviewDate, DateTime(2026, 3, 17));
    });

    test('Jadwal ulang kelima kotak tepat: 1, 2, 4, 8, dan 16 hari', () {
      expect(LeitnerService.intervals, [1, 2, 4, 8, 16]);
      final toBox2 = LeitnerService.schedule(
        box: 1,
        correct: true,
        answeredOn: answeredOn,
      );
      expect(toBox2.box, 2);
      expect(toBox2.nextReviewDate, DateTime(2026, 3, 3));

      final toBox4 = LeitnerService.schedule(
        box: 3,
        correct: true,
        answeredOn: answeredOn,
      );
      expect(toBox4.box, 4);
      expect(toBox4.nextReviewDate, DateTime(2026, 3, 9));
    });

    test('Hanya kartu jatuh tempo hari ini yang muncul & statistik kotak akurat', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final service = LeitnerService(prefs);
      final day = service.today;
      final ha = service.cards[0];
      final na = service.cards[1];

      await service.answer(ha, true); // Kotak 1 -> Kotak 2 (+2 hari)
      await service.answer(na, false); // Kotak 1 -> Kotak 1 (+1 hari)

      expect(service.countsOn(day), [totalDefault - 1, 1, 0, 0, 0]);
      expect(service.dueOn(day).length, totalDefault - 2);
      expect(service.dueOn(day), isNot(contains(ha)));
      expect(service.dueOn(day), isNot(contains(na)));

      final tomorrow = LeitnerService.calendarDay(day, 1);
      expect(service.dueOn(tomorrow), contains(na));
      expect(service.dueOn(tomorrow), isNot(contains(ha)));

      final inTwoDays = LeitnerService.calendarDay(day, 2);
      expect(service.dueOn(inTwoDays), contains(ha));
    });
  });

  group('Aturan Kuis, Model JSON/Map, Validasi, dan CRUD Persisten', () {
    test('Pilihan jawaban kuis unik (tidak ada duplikat) dan selalu memuat jawaban benar', () {
      for (final mode in PracticeMode.values) {
        final pool = QuizPoolBuilder.build(mode);
        expect(pool, isNotEmpty);
        for (final item in pool) {
          expect(item.choices.toSet().length, item.choices.length);
          expect(item.choices, contains(item.answer));
          expect(item.choices.length, greaterThanOrEqualTo(2));
        }
      }
      final penganggePool = QuizPoolBuilder.build(
        PracticeMode.aksara,
        category: AksaraCategory.penganggeTengenan,
      );
      expect(penganggePool.length, 4);
      for (final item in penganggePool) {
        expect(item.choices.toSet().length, 4);
      }
    });

    test('AksaraCard fromMap/toMap & fromJson/toJson bolak-balik identik', () {
      const card = AksaraCard(
        '\u25CC\u1B36',
        'Ulu',
        'ᬳᬭᬶ',
        'Hari',
        'Matahari',
        emoji: '☀️',
        syllableHint: 'Ha-ri',
        category: AksaraCategory.penganggeSuara,
        usageNote: 'Dipasang di atas aksara untuk bunyi "i".',
      );
      expect(AksaraCard.fromJson(card.toJson()), card);
      expect(AksaraCard.fromMap(card.toMap()), card);
    });

    test('Validasi form menolak input kosong dan nama latin duplikat', () {
      const existing = [AksaraCard('ᬳ', 'Ha', 'ᬳᬭᬶ', 'Hari', 'Matahari')];
      expect(AksaraCardValidator.validateGlyph('  '), isNotNull);
      expect(AksaraCardValidator.validateWord(''), isNotNull);
      expect(AksaraCardValidator.validateTransliteration(''), isNotNull);
      expect(AksaraCardValidator.validateMeaning(''), isNotNull);
      expect(
        AksaraCardValidator.validateLatin('ha', existingCards: existing),
        isNotNull,
      );
      expect(
        AksaraCardValidator.validateLatin(
          'Ha',
          existingCards: existing,
          editingLatin: 'Ha',
        ),
        isNull,
      );
    });

    test('CRUD tambah, ubah, hapus kartu tersimpan dan bertahan setelah restart', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final service = LeitnerService(prefs);

      const added = AksaraCard(
        'ᬦᬵ',
        'Kartu Uji',
        'ᬦᬵᬕ',
        'Naga',
        'Naga',
        category: AksaraCategory.swalalita,
      );
      expect(await service.addCard(added), isTrue);
      expect(service.cards.length, totalDefault + 1);

      final edited = added.copyWith(latin: 'Kartu Uji Baru');
      expect(await service.updateCard('Kartu Uji', edited), isTrue);

      final reloaded = LeitnerService(prefs);
      expect(reloaded.cards.length, totalDefault + 1);
      expect(reloaded.cards.any((c) => c.latin == 'Kartu Uji Baru'), isTrue);

      expect(await reloaded.deleteCard('Kartu Uji Baru'), isTrue);
      final reloadedAfterDelete = LeitnerService(prefs);
      expect(reloadedAfterDelete.cards.length, totalDefault);
      expect(reloadedAfterDelete.cards.any((c) => c.latin == 'Kartu Uji Baru'), isFalse);
    });

    test('Aturan skor Wayground menghitung pengali streak tanpa batas waktu', () {
      expect(
        QuizScoringRules.computePoints(isCorrect: false, nextStreak: 0),
        0,
      );
      expect(
        QuizScoringRules.computePoints(isCorrect: true, nextStreak: 1),
        100,
      );
      expect(
        QuizScoringRules.computePoints(isCorrect: true, nextStreak: 2),
        120,
      );
      expect(
        QuizScoringRules.computePoints(isCorrect: true, nextStreak: 3),
        150,
      );
      expect(
        QuizScoringRules.computePoints(isCorrect: true, nextStreak: 4),
        200,
      );
    });
  });
}
