# Belajar Aksara Bali

- **Nama:** Ida Bagus Dharma Abimantra
- **NIM:** 2401020051
- **Mata Kuliah:** Pemrograman Mobile (IF23P1903) — Kelas TI PAGI2 (Kelas B)
- **Dosen Pengampu:** Ida Bagus Kresna Sudiatmika, S.Kom., M.T.

Aplikasi kartu belajar (*flashcard*) Flutter untuk menghafal Aksara Bali dengan sistem **5 Kotak Leitner**, dilengkapi kuis pilihan ganda, statistik distribusi kotak, CRUD kartu aksara persisten, kuesioner penentuan level, serta bonus suara pelafalan (*Text-to-Speech*).

## Fitur Utama

1. **Data Kartu Aksara Bali (CRUD + Validasi):**
   - Menampilkan huruf Aksara Bali (`Noto Sans Balinese` offline), nama Latin, contoh kata beserta arti, dan ikon visual.
   - Pengguna dapat **menambah, melihat, mengubah, dan menghapus** kartu aksara melalui form dengan validasi pesan error yang jelas.
   - Seluruh kartu dan progres disimpan lokal menggunakan `shared_preferences` sehingga tetap tersimpan setelah aplikasi ditutup dan dibuka kembali.
2. **Mode Belajar Flashcard (Sistem 5 Kotak Leitner):**
   - Ketuk kartu untuk membalik, lalu tekan **Benar** atau **Salah**.
   - Hanya kartu yang **jatuh tempo hari ini** yang muncul di sesi belajar.
   - Dilengkapi tombol simulasi **+1 Hari** ketika sesi hari ini selesai untuk menguji penjadwalan tanpa mengubah jam perangkat.
3. **Statistik Jumlah Kartu per Kotak:**
   - Ringkasan distribusi Kotak 1–5 pada layar Pembelajaran dan layar detail **Statistik 5 Kotak Leitner** (jumlah kartu, persentase, jadwal ulang, dan daftar aksara di tiap kotak).
4. **Mode Kuis Pilihan Ganda dengan Skor:**
   - Pilihan jawaban selalu diacak dan dijamin unik (tidak ada duplikat), menampilkan skor real-time serta umpan balik tiap soal.
5. **Bonus — Suara Pelafalan Aksara:**
   - Pelafalan audio setiap aksara dan kalimat menggunakan `flutter_tts` bahasa Indonesia.

## Aturan Bisnis Leitner

- Tersedia **5 kotak**. Kartu baru otomatis masuk **Kotak 1** dan jatuh tempo hari ini.
- Jawaban **Benar** memindahkan kartu naik satu kotak (maksimal **Kotak 5**).
- Jawaban **Salah** mengembalikan kartu ke **Kotak 1**.
- Jadwal ulang menurut kotak tujuan:
  - Kotak 1: **1 hari**
  - Kotak 2: **2 hari**
  - Kotak 3: **4 hari**
  - Kotak 4: **8 hari**
  - Kotak 5: **16 hari**

## Arsitektur & Struktur Folder

State management menggunakan **`provider`** (`MultiProvider` + `ChangeNotifierProvider`) dengan pemisahan logika dari tampilan:

- `lib/models/` — Model data (`AksaraCard` & `CardProgress` dengan `fromMap`/`toMap` dan `fromJson`/`toJson`, `LearningLevel`, `PracticeExercise`).
- `lib/services/` — Logika bisnis murni (`LeitnerRules`, `AksaraCardValidator`), penyimpanan lokal (`LeitnerStorage`), serta state management (`LeitnerService`, `ProfileService`).
- `lib/screens/` — Layar aplikasi yang terhubung lewat `Navigator` (`SplashScreen`, `AssessmentScreen`, `HomeShell`, `StudyScreen`, `BoxStatsScreen`, `QuizScreen`, `CatalogScreen`, `CardFormScreen`).
- `lib/widgets/` — Komponen UI modular (`BoxStatsStrip`, `BoxStatRow`, `CardFormPreview`, `CatalogHeader`, dll.).
- `test/` — Unit test aturan bisnis murni (`leitner_test.dart`, 10 pengujian) dan widget test alur aplikasi (`widget_test.dart`).

## Cara Menjalankan

Pastikan Flutter SDK (stable terbaru, Dart 3) dan emulator/perangkat Android sudah siap, lalu jalankan:

```sh
flutter pub get
flutter run
```

### Menjalankan Analisis & Pengujian

```sh
flutter analyze
flutter test
```

### Membangun File APK Release

```sh
flutter build apk --release
```

File APK hasil build tersedia di `build/app/outputs/flutter-apk/app-release.apk`.

## Screenshot Aplikasi

> Tambahkan minimal 4 screenshot di folder `screenshots/` sebelum pengumpulan (misalnya: Mode Belajar Flashcard, Statistik 5 Kotak Leitner, Mode Kuis Pilihan Ganda, dan Library Aksara / Form Tambah Kartu).

1. **Mode Belajar Flashcard & Kotak Leitner:** `screenshots/01_belajar_flashcard.png`
2. **Statistik 5 Kotak Leitner:** `screenshots/02_statistik_kotak.png`
3. **Mode Kuis Pilihan Ganda:** `screenshots/03_kuis_pilihan_ganda.png`
4. **Library Aksara & Form CRUD Kartu:** `screenshots/04_library_crud.png`
