import 'package:belajar_aksara_bali/data/aksara_dataset.dart';
import 'package:belajar_aksara_bali/data/practice_dataset.dart';
import 'package:belajar_aksara_bali/data/sentence_dataset.dart';
import 'package:belajar_aksara_bali/main.dart';
import 'package:belajar_aksara_bali/models/learning_level.dart';
import 'package:belajar_aksara_bali/services/leitner_service.dart';
import 'package:belajar_aksara_bali/services/profile_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('Skor kuesioner menentukan level Pemula, Menengah, dan Mahir', () {
    expect(LearningLevel.fromAssessmentScore(0), LearningLevel.pemula);
    expect(LearningLevel.fromAssessmentScore(3), LearningLevel.pemula);
    expect(LearningLevel.fromAssessmentScore(4), LearningLevel.menengah);
    expect(LearningLevel.fromAssessmentScore(6), LearningLevel.menengah);
    expect(LearningLevel.fromAssessmentScore(7), LearningLevel.mahir);
    expect(LearningLevel.fromAssessmentScore(12), LearningLevel.mahir);
  });

  test('Contoh kata aksara ramah anak tanpa format kamus atau pengulangan', () {
    expect(
      aksaraDataset.first.childFriendlyExample,
      'Seperti kata Ha-ri (artinya Matahari)',
    );
    expect(aksaraDataset[1].childFriendlyExample, 'Seperti kata Na-ga');
    for (final card in aksaraDataset) {
      expect(card.childFriendlyExample.contains('·'), isFalse);
      expect(card.childFriendlyExample.contains('—'), isFalse);
    }
  });

  test('Dataset kalimat dan latihan soal valid dan memiliki jawaban benar', () {
    final meanings = sentenceDataset.map((s) => s.meaning).toSet();
    expect(meanings.length, sentenceDataset.length);
    for (final sentence in sentenceDataset) {
      expect(sentence.words, isNotEmpty);
    }
    for (final exercise in practiceExercises) {
      expect(exercise.choices, contains(exercise.correctAnswer));
      expect(exercise.choices.length, 4);
    }
  });

  testWidgets('Kuesioner terkunci persisten setelah selesai (V5.1)', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({
      'onboarding_done_v1': true,
      'learning_level_v1': 'menengah',
    });
    await initializeDateFormatting('id_ID');
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      AksaraApp(
        service: LeitnerService(prefs),
        profile: ProfileService(prefs),
        splashDuration: Duration.zero,
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Level Menengah'), findsOneWidget);
    expect(find.text('PERTANYAAN 1 DARI 5'), findsNothing);
  });

  testWidgets(
    'Splash screen AksaraBuddy beranimasi ke atas + logo dengan 1 tombol Lanjut ke kuesioner',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      SharedPreferences.setMockInitialValues({});
      await initializeDateFormatting('id_ID');
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        AksaraApp(
          service: LeitnerService(prefs),
          splashDuration: const Duration(milliseconds: 500),
        ),
      );
      await tester.pump(const Duration(milliseconds: 120));
      expect(find.text('AksaraBuddy'), findsOneWidget);
      final initialY = tester.getCenter(find.text('AksaraBuddy')).dy;

      // Selesaikan animasi pembuka: AksaraBuddy naik ke atas, logo muncul, hanya 1 tombol Lanjut
      await tester.pump(const Duration(milliseconds: 1750));
      final finalY = tester.getCenter(find.text('AksaraBuddy')).dy;
      expect(finalY, lessThan(initialY - 120));
      expect(find.text('Lanjut'), findsOneWidget);
      expect(find.text('Kuisoner'), findsNothing);
      expect(find.text('Mulai Belajar'), findsNothing);

      // Tekan Lanjut langsung masuk ke kuesioner
      await tester.tap(find.text('Lanjut'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      expect(
        find.text('Halo! Seberapa kenal kamu dengan Aksara Bali?'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Alur lengkap splash -> kuisoner -> beranda bento -> flashcard -> statistik -> kuis -> deck CRUD',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      SharedPreferences.setMockInitialValues({});
      await initializeDateFormatting('id_ID');
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        AksaraApp(
          service: LeitnerService(prefs),
          profile: ProfileService(prefs),
          splashDuration: const Duration(milliseconds: 300),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('AksaraBuddy'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 1800));
      await tester.tap(find.text('Lanjut'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      expect(
        find.text('Halo! Seberapa kenal kamu dengan Aksara Bali?'),
        findsOneWidget,
      );

      Future<void> tapAndAdvance(String label) async {
        await tester.tap(find.text(label));
        await tester.pump(const Duration(milliseconds: 200));
        await tester.pump(const Duration(milliseconds: 350));
      }

      await tapAndAdvance('Belum pernah belajar');
      // Verifikasi pertanyaan 2 memakai 1 kolom vertikal (bukan grid 2x2) & tanpa ikon chevron
      final q2y1 = tester.getCenter(find.text('Ha')).dy;
      final q2y2 = tester.getCenter(find.text('Na')).dy;
      final q2y3 = tester.getCenter(find.text('Ca')).dy;
      final q2y4 = tester.getCenter(find.text('Belum tahu')).dy;
      expect(q2y1 < q2y2 && q2y2 < q2y3 && q2y3 < q2y4, isTrue);
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
      await tapAndAdvance('Belum tahu');
      await tapAndAdvance('Belum tahu');
      await tapAndAdvance('Belum tahu');
      await tapAndAdvance('Mengenal 18 aksara dasar');

      await tester.tap(find.text('Mulai Belajar (Pemula)'));
      await tester.pump(const Duration(milliseconds: 500));

      // Beranda Bento Grid
      expect(find.text('Beranda'), findsOneWidget);
      expect(find.text('Kartu'), findsOneWidget);
      expect(find.text('Kuis'), findsOneWidget);
      expect(find.text('Statistik'), findsOneWidget);
      expect(find.text('LANJUT BELAJAR'), findsOneWidget);
      expect(find.text('Baru Kenal'), findsOneWidget);

      // Buka Mode Belajar Flashcard via LANJUT BELAJAR
      await tester.tap(find.text('LANJUT BELAJAR'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Mode Belajar'), findsOneWidget);
      expect(find.text('Kotak 1 • 1 Hari'), findsOneWidget);

      // Filter Pengangge Suara, balik kartu, tekan Benar
      await tester.tap(find.text('Pengangge Suara'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Sisa 6 kartu jatuh tempo hari ini'), findsOneWidget);

      await tester.ensureVisible(find.text('Ketuk untuk balik kartu'));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.text('Ketuk untuk balik kartu'));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.ensureVisible(find.text('Benar'));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.text('Benar'));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Sisa 5 kartu jatuh tempo hari ini'), findsOneWidget);

      // Kembali ke Beranda
      await tester.tap(find.byType(BackButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 200));

      // Tab Statistik (Vertical Bar Chart)
      await tester.tap(find.text('Statistik'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Statistik 5 Kotak Leitner'), findsOneWidget);
      expect(find.text('Distribusi Kartu per Kotak'), findsOneWidget);

      // Tab Kuis: Lobby Start (belum mulai), pilih Tengenan (4 soal), lalu Start & kunci navigasi
      await tester.tap(find.text('Kuis'));
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text('Mode Kuis'), findsOneWidget);
      expect(find.text('MULAI KUIS'), findsOneWidget);
      expect(find.text('Soal 1 dari 18'), findsNothing);

      // Pilih kategori Pengangge Suara (6 soal) lalu tekan MULAI KUIS
      await tester.tap(find.text('Pengangge Suara'));
      await tester.pump(const Duration(milliseconds: 250));
      await tester.ensureVisible(find.text('MULAI KUIS'));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.tap(find.text('MULAI KUIS'));
      await tester.pump(const Duration(milliseconds: 400));

      // Kuis terkunci: bottom nav & mode switcher hilang, opsi 1-2-3-4 vertikal
      expect(find.text('Kuis Berlangsung'), findsOneWidget);
      expect(find.text('Kartu'), findsNothing);
      expect(find.text('Campuran'), findsNothing);
      expect(find.text('Soal 1 dari 6'), findsOneWidget);
      final y1 = tester.getCenter(find.text('1')).dy;
      final y2 = tester.getCenter(find.text('2')).dy;
      final y3 = tester.getCenter(find.text('3')).dy;
      final y4 = tester.getCenter(find.text('4')).dy;
      expect(y1 < y2 && y2 < y3 && y3 < y4, isTrue);

      // Jawab seluruh 6 soal (otomatis lanjut ke soal berikutnya) hingga selesai
      for (var q = 1; q <= 6; q++) {
        expect(find.text('Soal $q dari 6'), findsOneWidget);
        await tester.tap(find.text('1'));
        await tester.pump(const Duration(milliseconds: 1000));
        await tester.pump(const Duration(milliseconds: 450));
      }
      expect(find.text('MAIN LAGI'), findsOneWidget);
      // Navigasi terbuka kembali setelah kuis selesai
      expect(find.text('Kartu'), findsOneWidget);

      // Tab Kartu (Overlapping Deck) & CRUD Form
      await tester.tap(find.text('Kartu'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Kartu Aksara (75)'), findsOneWidget);

      await tester.tap(find.text('Tambah'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text('Tambah Kartu Aksara'), findsOneWidget);

      // Validasi kosong
      await tester.ensureVisible(find.text('Simpan Kartu'));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.text('Simpan Kartu'));
      await tester.pump();
      expect(find.text('Huruf aksara Bali wajib diisi.'), findsOneWidget);

      // Tambah kartu valid
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'ᬔ');
      await tester.enterText(fields.at(1), 'Kha Custom');
      await tester.enterText(fields.at(2), 'ᬔᬦ');
      await tester.enterText(fields.at(3), 'Khana');
      await tester.enterText(fields.at(4), 'Contoh');
      await tester.ensureVisible(find.text('Simpan Kartu'));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.text('Simpan Kartu'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Kartu Aksara (76)'), findsOneWidget);
    },
  );
}
