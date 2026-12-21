<div align="center">

# AksaraBuddy — Belajar Aksara Bali

**Aplikasi Flashcard Interaktif Aksara Bali berbasis Sistem 5 Kotak Leitner**

![Flutter](https://img.shields.io/badge/Flutter-Stable-1D56E8?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=flat-square&logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State-Provider-103399?style=flat-square)
![Tests](https://img.shields.io/badge/Tests-17%20Passing-00B843?style=flat-square)
![Dataset](https://img.shields.io/badge/Dataset-75%20Aksara%20%287%20Kategori%29-2563EB?style=flat-square)

[Fitur Utama](#fitur-utama) · [Aturan Leitner](#aturan-bisnis-5-kotak-leitner) · [Arsitektur & Alur Data](#arsitektur--alur-data) · [Struktur Branch](#struktur-branch-git) · [Screenshot](#screenshot-aplikasi) · [Cara Menjalankan](#cara-menjalankan)

</div>

---

## Identitas Proyek (UAS)

| Informasi | Detail |
| :--- | :--- |
| **Nama Mahasiswa** | Ida Bagus Dharma Abimantra |
| **NIM** | `2401020051` |
| **Judul Aplikasi** | Belajar Aksara Bali (`AksaraBuddy`) |
| **Mata Kuliah** | Pemrograman Mobile (`IF23P1903`) — Kelas TI PAGI2 (Kelas B) |
| **Dosen Pengampu** | Ida Bagus Kresna Sudiatmika, S.Kom., M.T. |

---

## Fitur Utama

| Modul | Deskripsi Singkat |
| :--- | :--- |
| **Splash & Kuesioner Level** | Animasi pembuka `AksaraBuddy` dengan tombol tunggal **Lanjut** menuju 5 pertanyaan penentuan level (*Pemula*, *Menengah*, *Mahir*) yang tersimpan permanen. |
| **Mode Belajar Flashcard (Leitner)** | Kartu 3D flip 180° dengan font offline `Noto Sans Balinese`, filter jatuh tempo hari ini, tombol **Salah / Benar**, tab **Baca Kalimat**, serta simulasi **+1 Hari**. |
| **Katalog 75 Kartu & CRUD** | 75 aksara dalam 7 kategori (*Wianjana*, *Pengangge Suara*, *Pengangge Tengenan*, *Gantungan & Gempelan*, *Aksara Suara*, *Swalalita*, *Angka Bali*), lengkap dengan pencarian, filter tahap, dan CRUD tervalidasi. |
| **Mode Kuis Pilihan Ganda** | Dimulai dari lobby (**MULAI KUIS**), tanpa batas waktu, 4 opsi vertikal (1–4) rata tengah yang diacak & unik, halaman terkunci selama kuis, auto-lanjut soal berikutnya, serta skor streak (`1.0x–2.0x`). |
| **Statistik 5 Kotak Leitner** | Cincin persentase hafalan berbobot, metrik ringkas, grafik batang kapsul vertikal **Tahap 1–5**, dan kartu **Rincian Hafalan** dengan pratinjau aksara per tahap. |
| **Audio Pelafalan (Bonus)** | Text-to-Speech (`flutter_tts`) untuk melafalkan setiap huruf aksara, contoh kata, maupun kalimat secara langsung. |

---

## Aturan Bisnis 5 Kotak Leitner

Semua kartu baru dimulai di **Tahap 1 (Kotak 1)**. Jawaban **Benar** menaikkan kartu +1 kotak (maksimal Kotak 5), sedangkan jawaban **Salah** mengembalikan kartu ke **Kotak 1** untuk diulang esok hari.

| Kotak | Label UI | Status Hafalan | Jadwal Ulang | Bobot Progres |
| :---: | :--- | :--- | :---: | :---: |
| **1** | Tahap 1 | Baru Kenal | **1 hari** | `0%` |
| **2** | Tahap 2 | Mulai Ingat | **2 hari** | `25%` |
| **3** | Tahap 3 | Makin Lancar | **4 hari** | `50%` |
| **4** | Tahap 4 | Hampir Hafal | **8 hari** | `75%` |
| **5** | Tahap 5 | Sudah Hafal | **16 hari** | `100%` |

**Contoh Uji Wajib (terverifikasi otomatis di [`test/leitner_test.dart`](test/leitner_test.dart)):**

| Skenario Uji | Hasil Diharapkan |
| :--- | :--- |
| Kotak 2 dijawab **Benar** pada 1 Maret | Pindah ke **Kotak 3**, muncul lagi **5 Maret** (+4 hari) |
| Kotak 4 dijawab **Salah** pada 1 Maret | Kembali ke **Kotak 1**, muncul lagi **2 Maret** (+1 hari) |
| Kotak 5 dijawab **Benar** pada 1 Maret | Tetap di **Kotak 5**, muncul lagi **17 Maret** (+16 hari) |

---

## Arsitektur & Alur Data

Aplikasi menerapkan **Layered + Modular Feature Architecture** dengan state management **`Provider` (`ChangeNotifier`)**, penyimpanan lokal **`SharedPreferences`**, dan **Unidirectional Data Flow**:

```mermaid
flowchart LR
    A["UI Screen (Tap / Input)"] -->|"context.read()"| B["Service (LeitnerService / ProfileService)"]
    B --> C["Pure Dart Rules (LeitnerRules / Validator)"]
    C --> B
    B -->|"JSON Serialize"| D["SharedPreferences (Local Storage)"]
    B -->|"notifyListeners()"| E["UI Rebuild via context.watch()"]
```

```text
lib/
├── main.dart         # Entry point, SharedPreferences init, MultiProvider & routing root
├── models/           # Model data murni (fromMap/toMap, fromJson/toJson)
├── data/             # Dataset bawaan (75 aksara, kalimat, bank soal)
├── services/         # Aturan bisnis murni (LeitnerRules, Validator), Storage & ChangeNotifier
├── screens/          # Layar utama (Splash, Assessment, HomeShell, Beranda, Study, Catalog, Quiz, Stats)
├── widgets/          # Komponen UI lintas layar (HeroCard, BentoGrid, Chart, StatRow)
├── core/             # Theme tokens, TTS service, BalineseText, widget dasar
└── features/         # Sub-komponen spesifik per fitur (onboarding, learning, practice, library, home)
```

---

## Struktur Branch Git

Repository menerapkan workflow subset **`feature/*`** terpisah sebelum integrasi ke `develop` dan rilis ke `main`:

| Branch | Peran / Status |
| :--- | :--- |
| `main` | Branch rilis stabil produksi (`v1.0.0`, lulus `flutter test` & `flutter analyze`). |
| `develop` | Branch integrasi utama penggabungan seluruh modul fitur. |
| `feature/onboarding-kuesioner` | Splash screen animasi pembuka, kuesioner 5 soal, dan penentuan level awal. |
| `feature/belajar-leitner` | Flashcard 3D 180°, penjadwalan 5 Kotak Leitner (`1–16` hari), dan Baca Kalimat. |
| `feature/kartu-crud` | Katalog 75 aksara (7 kategori), pencarian, filter tahap, dan form CRUD tervalidasi. |
| `feature/kuis-wayground` | Mode Kuis fokus (lobby start, opsi vertikal 1–4, auto-advance, skor streak). |
| `feature/statistik-progres` | Ringkasan hafalan berbobot, grafik kapsul Tahap 1–5, dan Rincian Hafalan. |

---

## Screenshot Aplikasi

### 1. Splash Screen & Kuesioner Penentuan Level

| Splash Screen | Kuesioner (1 dari 5) | Hasil Kuesioner & Level |
| :---: | :---: | :---: |
| <img src="screenshots/01_splash_screen.png" alt="Splash Screen AksaraBuddy" width="220" /> | <img src="screenshots/02_kuesioner_pertanyaan.jpg" alt="Kuesioner Pertanyaan 1 dari 5" width="220" /> | <img src="screenshots/03_hasil_kuesioner_level.jpg" alt="Hasil Kuesioner Pilih Level" width="220" /> |

### 2. Mode Belajar Flashcard & Statistik 5 Kotak Leitner

| Flashcard Depan + TTS | Flashcard Belakang (Benar/Salah) | Statistik 5 Kotak Leitner |
| :---: | :---: | :---: |
| <img src="screenshots/04_flashcard_depan.jpg" alt="Flashcard Sisi Depan" width="220" /> | <img src="screenshots/05_flashcard_belakang.jpg" alt="Flashcard Sisi Belakang" width="220" /> | <img src="screenshots/09_statistik_leitner.jpg" alt="Statistik 5 Kotak Leitner" width="220" /> |

### 3. Mode Kuis Pilihan Ganda & CRUD Kartu Aksara

| Kuis Berlangsung (Opsi 1–4) | Ringkasan Hasil Kuis | Form Tambah Kartu & Validasi |
| :---: | :---: | :---: |
| <img src="screenshots/06_mode_kuis_aktif.jpg" alt="Mode Kuis Berlangsung" width="220" /> | <img src="screenshots/07_hasil_kuis.jpg" alt="Ringkasan Hasil Kuis" width="220" /> | <img src="screenshots/08_form_tambah_kartu_validasi.jpg" alt="Form Tambah Kartu dan Validasi" width="220" /> |

---

## Cara Menjalankan

Pastikan **Flutter SDK (stable terbaru, Dart 3)** dan emulator/perangkat Android sudah terpasang.

```sh
# 1. Install dependensi
flutter pub get

# 2. Jalankan di emulator / perangkat Android
flutter run
```

### Pengujian & Build APK Release

```sh
# Analisis statis (0 error)
flutter analyze

# Jalankan 17 unit & widget test
flutter test

# Build APK Release
flutter build apk --release
```

Output APK release: `build/app/outputs/flutter-apk/aksarabuddy.apk`.
