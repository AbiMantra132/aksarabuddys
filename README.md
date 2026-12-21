# Belajar Aksara Bali (AksaraBuddy)

- **Nama:** Ida Bagus Dharma Abimantra
- **NIM:** 2401020051
- **Mata Kuliah:** Pemrograman Mobile (IF23P1903) — Kelas TI PAGI2 (Kelas B)
- **Dosen Pengampu:** Ida Bagus Kresna Sudiatmika, S.Kom., M.T.

Aplikasi kartu belajar (*flashcard*) Flutter untuk menghafal **75 Aksara Bali (7 kategori)** dengan sistem **5 Kotak Leitner (Tahap 1–5)**, dilengkapi mode kuis pilihan ganda fokus bergaya Quizizz/Wayground, statistik distribusi kotak, CRUD kartu aksara persisten, kuesioner penentuan level, serta bonus suara pelafalan (*Text-to-Speech*).

## Fitur Utama

1. **Splash Screen & Kuesioner Penentuan Level:**
   - Animasi pembuka `AksaraBuddy` + tombol tunggal **Lanjut** menuju 5 pertanyaan kuesioner untuk menentukan level awal (*Pemula*, *Menengah*, *Mahir*), tersimpan permanen di perangkat.
2. **Data Kartu Aksara Bali (75 Kartu, 7 Kategori + CRUD & Validasi):**
   - Mencakup *Aksara Wianjana* (18), *Pengangge Suara* (6), *Pengangge Tengenan* (4), *Gantungan & Gempelan* (18), *Aksara Suara* (7), *Aksara Swalalita* (12), dan *Angka Bali* (10) dengan font offline `Noto Sans Balinese`.
   - Mendukung **Tambah, Lihat, Ubah, dan Hapus (CRUD)** kartu aksara dengan validasi form yang jelas dan penyimpanan lokal `shared_preferences`.
3. **Mode Belajar Flashcard (Sistem 5 Kotak Leitner) & Baca Kalimat:**
   - Kartu dibalik 3D 180°, lalu pengguna menekan **Benar** atau **Salah**.
   - Hanya kartu yang **jatuh tempo hari ini** yang muncul di sesi belajar, lengkap dengan simulasi **+1 Hari** ketika sesi hari ini tuntas.
4. **Statistik 5 Kotak Leitner (Tahap 1–5):**
   - Cincin persentase hafalan berbobot, grafik batang kapsul vertikal **Tahap 1–5**, dan kartu **Rincian Hafalan** berisi jumlah kartu, jadwal ulang, serta pratinjau aksara di tiap tahap.
5. **Mode Kuis Pilihan Ganda (Mode Fokus):**
   - Dimulai lewat tombol **MULAI KUIS**, tanpa batas waktu, 4 pilihan vertikal (1–4) rata tengah yang diacak dan unik, halaman terkunci selama kuis berlangsung, auto-lanjut soal berikutnya, serta skor dengan pengali streak (`1.0x–2.0x`).
6. **Bonus — Suara Pelafalan Aksara:**
   - Pelafalan audio setiap aksara dan kalimat menggunakan `flutter_tts` bahasa Indonesia.

## Aturan Bisnis Leitner

- Tersedia **5 kotak** (*Tahap 1* hingga *Tahap 5*). Kartu baru otomatis masuk **Kotak 1** dan siap dipelajari hari ini.
- Jawaban **Benar** memindahkan kartu naik satu kotak (maksimal **Kotak 5**).
- Jawaban **Salah** mengembalikan kartu ke **Kotak 1** (muncul lagi besok).
- Jadwal ulang menurut kotak tujuan:
  - **Tahap 1 (Kotak 1):** 1 hari
  - **Tahap 2 (Kotak 2):** 2 hari
  - **Tahap 3 (Kotak 3):** 4 hari
  - **Tahap 4 (Kotak 4):** 8 hari
  - **Tahap 5 (Kotak 5):** 16 hari

## Struktur Branch Git (`feature/*` Subset Workflow)

Pengembangan fitur di repository ini dipisah menggunakan subset branch `feature/<nama-fitur>` agar tiap modul dapat dikembangkan dan diuji secara terisolasi sebelum digabung ke `develop` lalu dirilis ke `main`:

| Branch | Peran / Cakupan Pengembangan |
| :--- | :--- |
| `main` | Branch produksi/rilis stabil (selalu lulus `flutter test` & `flutter analyze`). |
| `develop` | Branch integrasi utama tempat penggabungan seluruh branch `feature/*`. |
| `feature/onboarding-kuesioner` | Splash screen animasi pembuka, kuesioner 5 langkah, dan penentuan level awal. |
| `feature/belajar-leitner` | Mode Belajar Flashcard 3D, aturan penjadwalan 5 Kotak Leitner, dan Baca Kalimat. |
| `feature/kartu-crud` | Katalog 75 kartu (7 kategori), pencarian, filter tahap, serta form CRUD + validasi. |
| `feature/kuis-wayground` | Mode Kuis pilihan ganda (lobby start, mode fokus terkunci, opsi 1–4, auto-advance, skor streak). |
| `feature/statistik-progres` | Statistik 5 Kotak Leitner, cincin progres hafalan, grafik kapsul vertikal, dan Rincian Hafalan. |

**Alur kerja pengembangan fitur:**
```sh
git checkout develop
git checkout feature/<nama-fitur>
# ... kerjakan perubahan & jalankan flutter test + flutter analyze ...
git push origin feature/<nama-fitur>
# Buat Pull Request: feature/<nama-fitur> -> develop -> main
```

## Arsitektur & Struktur Folder

State management menggunakan **`provider`** (`MultiProvider` + `ChangeNotifierProvider`) dengan pemisahan logika dari tampilan:

- `lib/models/` — Model data (`AksaraCard` & `CardProgress` dengan `fromMap`/`toMap` dan `fromJson`/`toJson`, `AksaraCategory`, `LearningLevel`, `LeitnerStage`).
- `lib/services/` — Logika bisnis murni (`LeitnerRules`, `AksaraCardValidator`), penyimpanan lokal (`LeitnerStorage`), serta state management (`LeitnerService`, `ProfileService`).
- `lib/screens/` — Layar utama aplikasi (`SplashScreen`, `AssessmentScreen`, `HomeShell`, `BerandaScreen`, `StudyScreen`, `BoxStatsScreen`, `QuizScreen`, `CatalogScreen`, `CardFormScreen`).
- `lib/widgets/` & `lib/features/` — Komponen UI modular yang terisolasi per fitur.
- `test/` — 17 pengujian otomatis: 11 unit test aturan bisnis murni ([leitner_test.dart](test/leitner_test.dart)) dan 6 widget test alur lengkap ([widget_test.dart](test/widget_test.dart)).

## Cara Menjalankan

```sh
flutter pub get
flutter run
```

### Analisis, Pengujian & Build APK Release

```sh
flutter analyze
flutter test
flutter build apk --release
```

File APK hasil build tersedia di `build/app/outputs/flutter-apk/aksarabuddy.apk`.

## Screenshot Aplikasi

### 1. Splash Screen & Kuesioner Penentuan Level

| Splash Screen (`AksaraBuddy`) | Kuesioner Penentuan Level | Hasil Kuesioner & Pilih Level |
| :---: | :---: | :---: |
| <img src="screenshots/01_splash_screen.png" alt="Splash Screen AksaraBuddy" width="240" /> | <img src="screenshots/02_kuesioner_pertanyaan.jpg" alt="Kuesioner Pertanyaan 1 dari 5" width="240" /> | <img src="screenshots/03_hasil_kuesioner_level.jpg" alt="Hasil Kuesioner Pilih Level" width="240" /> |

### 2. Mode Belajar Flashcard (Sistem 5 Kotak Leitner)

| Sisi Depan Kartu + Audio Pelafalan | Sisi Belakang Kartu + Benar / Salah |
| :---: | :---: |
| <img src="screenshots/04_flashcard_depan.jpg" alt="Flashcard Sisi Depan" width="240" /> | <img src="screenshots/05_flashcard_belakang.jpg" alt="Flashcard Sisi Belakang" width="240" /> |

### 3. Statistik 5 Kotak Leitner (Tahap 1–5)

| Ringkasan Hafalan, Grafik Distribusi & Rincian Tahap 1–5 |
| :---: |
| <img src="screenshots/09_statistik_leitner.jpg" alt="Statistik 5 Kotak Leitner" width="260" /> |

### 4. Mode Kuis Pilihan Ganda (Mode Fokus)

| Kuis Berlangsung (Opsi 1–4 Vertikal Rata Tengah) | Ringkasan Hasil Kuis (Akurasi, Poin & Streak) |
| :---: | :---: |
| <img src="screenshots/06_mode_kuis_aktif.jpg" alt="Mode Kuis Berlangsung" width="240" /> | <img src="screenshots/07_hasil_kuis.jpg" alt="Ringkasan Hasil Kuis" width="240" /> |

### 5. Manajemen Kartu Aksara (CRUD & Validasi Form)

| Form Tambah Kartu Aksara & Validasi Error |
| :---: |
| <img src="screenshots/08_form_tambah_kartu_validasi.jpg" alt="Form Tambah Kartu dan Validasi" width="260" /> |
