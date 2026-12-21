<div align="center">

# AksaraBuddy — Belajar Aksara Bali

**Aplikasi Flashcard Aksara Bali dengan Flutter, Provider, SharedPreferences, dan Sistem 5 Kotak Leitner**

![Flutter](https://img.shields.io/badge/Flutter-Stable-1D56E8?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=flat-square&logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State-Provider-103399?style=flat-square)
![Tests](https://img.shields.io/badge/Tests-17%20Passed-00B843?style=flat-square)
![Dataset](https://img.shields.io/badge/Dataset-75%20Cards%20%287%20Categories%29-2563EB?style=flat-square)

[Fitur & Implementasi](#fitur--implementasi) · [Aturan Bisnis Leitner](#aturan-bisnis-5-kotak-leitner) · [Arsitektur & Alur Data](#arsitektur--alur-data) · [Struktur Branch Git](#struktur-branch-git) · [Screenshot](#screenshot-aplikasi) · [Build & Test](#cara-menjalankan-pengujian--build)

</div>

---

## Identitas Proyek (UAS)

| Field | Nilai |
| :--- | :--- |
| **Nama** | Ida Bagus Dharma Abimantra |
| **NIM** | `2401020051` |
| **Aplikasi** | Belajar Aksara Bali (`AksaraBuddy`) |
| **Mata Kuliah** | Pemrograman Mobile (`IF23P1903`) — Kelas TI PAGI2 (Kelas B) |
| **Dosen Pengampu** | Ida Bagus Kresna Sudiatmika, S.Kom., M.T. |

---

## Fitur & Implementasi

| Fitur | Implementasi Teknis |
| :--- | :--- |
| **Splash & Onboarding Kuesioner** | `SplashScreen` dengan `AnimationController` + tombol tunggal **Lanjut** ke `AssessmentScreen` (5 soal). Hasil skor dihitung `LearningLevel.fromAssessmentScore()` dan disimpan ke `SharedPreferences` (`onboarding_done_v1`, `learning_level_v1`) via `ProfileService`. |
| **Mode Belajar Flashcard (Leitner)** | `StudyScreen` menampilkan kartu hasil filter `LeitnerService.dueOn(today)` (`nextReviewDate <= today`). Kartu memakai animasi flip 3D (`Matrix4`), font offline `Noto Sans Balinese`, tombol **Salah / Benar** ke `LeitnerService.answer()`, tab `SentenceStudyView`, serta simulasi `advanceDay()` (+1 hari). |
| **Katalog 75 Kartu & CRUD** | `CatalogScreen` & `CardFormScreen` mengelola 75 `AksaraCard` dalam 7 `AksaraCategory` (*Wianjana*, *Pengangge Suara*, *Pengangge Tengenan*, *Gantungan*, *Aksara Suara*, *Swalalita*, *Angka Bali*). Mendukung pencarian, filter kategori/tahap, validasi via `AksaraCardValidator`, dan persistensi JSON di `SharedPreferences` melalui `LeitnerStorage`. |
| **Mode Kuis Pilihan Ganda** | `QuizScreen` memakai sealed state (`QuizReady`, `QuizActive`, `QuizCompleted`). Pilihan jawaban unik dan diacak oleh `QuizPoolBuilder`. Saat `QuizActive`, navigasi bawah dan tombol back dikunci dengan `PopScope`, opsi tersusun vertikal 1–4, auto-advance via `Timer`, dan skor dihitung `QuizScoringRules` (multiplier streak `1.0x–2.0x`). |
| **Statistik 5 Kotak Leitner** | `BoxStatsScreen` membaca `countsOn(today)`, `cardsInBox()`, dan `masteryRatioOn(today)` secara reaktif via `context.watch<LeitnerService>()`, lalu merender `StatsMasteryBanner`, `VerticalBoxChart`, dan `BoxStatRow` untuk Tahap 1–5. |
| **Audio Pelafalan (Bonus)** | `TtsService` berbasis `flutter_tts` (`id-ID`) untuk pelafalan aksara, contoh kata, dan kalimat. |

---

## Aturan Bisnis 5 Kotak Leitner

Aturan penjadwalan diimplementasikan sebagai pure Dart class tanpa dependency widget di [`lib/services/leitner_rules.dart`](lib/services/leitner_rules.dart):

- `intervals = [1, 2, 4, 8, 16]` hari untuk Kotak 1–5.
- Kartu baru masuk `box = 1` dengan `nextReviewDate = today`.
- `correct == true` → `nextBox = min(box + 1, 5)`, `nextReviewDate = answeredOn + intervals[nextBox - 1]`.
- `correct == false` → `nextBox = 1`, `nextReviewDate = answeredOn + 1 hari`.

| Kotak (`box`) | Label UI (`LeitnerStage`) | Interval (`intervals`) | Bobot `masteryRatio()` |
| :---: | :--- | :---: | :---: |
| `1` | Tahap 1 · Baru Kenal | `1` hari | `0 / 4` (`0%`) |
| `2` | Tahap 2 · Mulai Ingat | `2` hari | `1 / 4` (`25%`) |
| `3` | Tahap 3 · Makin Lancar | `4` hari | `2 / 4` (`50%`) |
| `4` | Tahap 4 · Hampir Hafal | `8` hari | `3 / 4` (`75%`) |
| `5` | Tahap 5 · Sudah Hafal | `16` hari | `4 / 4` (`100%`) |

**Unit Test Contoh Uji Wajib ([`test/leitner_test.dart`](test/leitner_test.dart)):**

| Input `LeitnerRules.schedule()` | Output `CardProgress` |
| :--- | :--- |
| `box: 2, correct: true, answeredOn: 2026-03-01` | `box: 3, nextReviewDate: 2026-03-05` |
| `box: 4, correct: false, answeredOn: 2026-03-01` | `box: 1, nextReviewDate: 2026-03-02` |
| `box: 5, correct: true, answeredOn: 2026-03-01` | `box: 5, nextReviewDate: 2026-03-17` |

---

## Arsitektur & Alur Data

State management menggunakan **`MultiProvider`** + **`ChangeNotifierProvider`** (`LeitnerService`, `ProfileService`). Pemisahan layer mengikuti pola `UI -> Service -> Pure Logic & Local Storage -> notifyListeners() -> UI Rebuild`:

```mermaid
flowchart LR
    A["Widget Event\n(onTap / onSubmit)"] -->|"context.read()"| B["ChangeNotifier Service\n(LeitnerService / ProfileService)"]
    B --> C["Pure Dart Logic\n(LeitnerRules / AksaraCardValidator)"]
    C --> B
    B -->|"toJson() / setString()"| D["SharedPreferences\n(LeitnerStorage)"]
    B -->|"notifyListeners()"| E["Widget Rebuild\n(context.watch())"]
```

**Alur eksekusi data secara berurutan:**
1. **`main.dart`:** Membuka `SharedPreferences.getInstance()`, menginisialisasi `LeitnerService` & `ProfileService` (hydrating data tersimpan), lalu menyediakan keduanya melalui `MultiProvider`.
2. **Routing Root (`_AppRoot`):** Menggunakan `context.watch<ProfileService>()` untuk menentukan layar aktif: `SplashScreen` → `AssessmentScreen` (jika `!completedOnboarding`) → `HomeShell` (jika `completedOnboarding == true`).
3. **Mutasi State:** Event tombol di UI memanggil method service lewat `context.read<T>()` (misalnya `answer()`, `addCard()`, `updateCard()`, `deleteCard()`, `saveLevel()`).
4. **Validasi & Persistensi:** Service memanggil `LeitnerRules` / `AksaraCardValidator`, meng-update state di memory, memanggil `notifyListeners()`, dan menyimpan snapshot JSON ke `SharedPreferences` (dengan rollback jika proses tulis gagal).
5. **Reaktif UI:** Seluruh screen yang memanggil `context.watch<LeitnerService>()` (`BerandaScreen`, `StudyScreen`, `CatalogScreen`, `BoxStatsScreen`) otomatis rebuild dengan state terbaru.

### Struktur Folder (`lib/`)

```text
lib/
├── main.dart         # Entry point, SharedPreferences init, MultiProvider & _AppRoot
├── models/           # Entity model + fromMap/toMap & fromJson/toJson
├── data/             # Static dataset (75 AksaraCard, SentenceItem, PracticeExercise)
├── services/         # LeitnerRules, AksaraCardValidator, LeitnerStorage, ChangeNotifier services
├── screens/          # Top-level screens (Splash, Assessment, HomeShell, Beranda, Study, Catalog, Quiz, BoxStats, CardForm)
├── widgets/          # Shared reusable widgets (BerandaHeroCard, BerandaBentoGrid, VerticalBoxChart, BoxStatRow)
├── core/             # AppTheme, AppColorTokens, TtsService, BalineseText, base widgets
└── features/         # Feature-scoped presentation & domain widgets (onboarding, learning, practice, library, home)
```

---

## Struktur Branch Git

Pengembangan dipisah menggunakan subset branch `feature/*` sebelum integrasi ke `develop` dan rilis ke `main`:

| Branch | Scope Modul |
| :--- | :--- |
| `main` | Branch release stabil (`v1.0.0`, lolos `flutter analyze` & `flutter test`). |
| `develop` | Branch integrasi seluruh branch `feature/*`. |
| `feature/onboarding-kuesioner` | `SplashScreen`, `AksaraBuddyLogo`, `AssessmentScreen`, `ProfileService`. |
| `feature/belajar-leitner` | `StudyScreen`, `FlashcardWidget`, `LeitnerRules`, `LeitnerService`, `SentenceStudyView`. |
| `feature/kartu-crud` | `CatalogScreen`, `CardFormScreen`, `AksaraCardValidator`, `LeitnerStorage`. |
| `feature/kuis-wayground` | `QuizScreen`, `QuizLobbyView`, `QuizChoicesList`, `QuizScoringRules`, `QuizPoolBuilder`. |
| `feature/statistik-progres` | `BoxStatsScreen`, `StatsMasteryBanner`, `VerticalBoxChart`, `BoxStatRow`. |

---

## Screenshot Aplikasi

### 1. Splash Screen & Onboarding Kuesioner

| Splash Screen | Kuesioner (1 dari 5) | Hasil Kuesioner & Pilih Level |
| :---: | :---: | :---: |
| <img src="screenshots/01_splash_screen.png" alt="Splash Screen AksaraBuddy" width="220" /> | <img src="screenshots/02_kuesioner_pertanyaan.jpg" alt="Kuesioner Pertanyaan 1 dari 5" width="220" /> | <img src="screenshots/03_hasil_kuesioner_level.jpg" alt="Hasil Kuesioner Pilih Level" width="220" /> |

### 2. Mode Belajar Flashcard & Statistik 5 Kotak Leitner

| Flashcard Front + TTS | Flashcard Back (Salah / Benar) | Statistik 5 Kotak Leitner |
| :---: | :---: | :---: |
| <img src="screenshots/04_flashcard_depan.jpg" alt="Flashcard Sisi Depan" width="220" /> | <img src="screenshots/05_flashcard_belakang.jpg" alt="Flashcard Sisi Belakang" width="220" /> | <img src="screenshots/09_statistik_leitner.jpg" alt="Statistik 5 Kotak Leitner" width="220" /> |

### 3. Mode Kuis & Form CRUD Kartu Aksara

| QuizActive (Opsi 1–4 Vertikal) | QuizCompleted (Skor & Streak) | CardFormScreen (Validasi Error) |
| :---: | :---: | :---: |
| <img src="screenshots/06_mode_kuis_aktif.jpg" alt="Mode Kuis Berlangsung" width="220" /> | <img src="screenshots/07_hasil_kuis.jpg" alt="Ringkasan Hasil Kuis" width="220" /> | <img src="screenshots/08_form_tambah_kartu_validasi.jpg" alt="Form Tambah Kartu dan Validasi" width="220" /> |

---

## Cara Menjalankan, Pengujian & Build

Prasyarat: **Flutter SDK (stable, Dart 3)** dan Android SDK / emulator.

```sh
# Install dependencies
flutter pub get

# Jalankan aplikasi (debug)
flutter run

# Static analysis (0 error)
flutter analyze

# Jalankan 17 automated tests (11 unit test + 6 widget test)
flutter test

# Build release APK
flutter build apk --release
```

Output release APK: `build/app/outputs/flutter-apk/aksarabuddy.apk`.
