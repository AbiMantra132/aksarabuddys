<div align="center">

# AksaraBuddy — Belajar Aksara Bali

**Aplikasi Flashcard Interaktif Aksara Bali berbasis Sistem 5 Kotak Leitner**

![Flutter](https://img.shields.io/badge/Flutter-Stable-1D56E8?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=flat-square&logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State-Provider-103399?style=flat-square)
![Tests](https://img.shields.io/badge/Tests-17%20Passing-00B843?style=flat-square)
![Dataset](https://img.shields.io/badge/Dataset-75%20Aksara%20%287%20Kategori%29-2563EB?style=flat-square)

[Fitur Utama](#fitur-utama) · [Aturan Leitner](#aturan-bisnis-5-kotak-leitner) · [Cara Kerja & Alur Data](#cara-kerja--alur-data-aplikasi) · [Struktur Branch](#struktur-branch-git) · [Screenshot](#screenshot-aplikasi) · [Cara Menjalankan](#cara-menjalankan)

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

## Cara Kerja & Alur Data Aplikasi

Aplikasi memisahkan kode tampilan (*UI*) dari kode logika dan penyimpanan data. Pengelolaan data bersama memakai **`Provider`** (`ChangeNotifier`), sedangkan penyimpanan lokal memakai **`SharedPreferences`** agar progres tetap tersimpan saat aplikasi ditutup.

```mermaid
flowchart LR
    A["1. Pengguna Menekan Tombol\n(Benar / Salah / Simpan Kartu)"] --> B["2. Service Menerima Aksi\n(LeitnerService / ProfileService)"]
    B --> C["3. Hitung Aturan Leitner\n(pindah kotak & tanggal ulang)"]
    C --> B
    B --> D["4. Simpan ke Memori HP\n(SharedPreferences)"]
    B --> E["5. Semua Layar Otomatis Update\n(Beranda, Belajar, Kartu, Statistik)"]
```

**Penjelasan alur data dari input sampai tampil di layar:**
1. **Pengguna Menekan Tombol:** Pengguna melakukan aksi di layar (misalnya menekan **Benar/Salah** di flashcard, menambah kartu baru, atau memilih level kuesioner).
2. **Service Menerima Aksi:** Layar mengirim data ke `LeitnerService` atau `ProfileService` menggunakan `context.read()`.
3. **Hitung Aturan Leitner:** Fungsi di `LeitnerRules` menentukan kotak tujuan baru dan jadwal ulangnya (`1, 2, 4, 8, atau 16 hari`).
4. **Simpan ke Memori HP:** Data terbaru langsung disimpan ke `SharedPreferences` agar tidak hilang saat aplikasi ditutup dan dibuka kembali.
5. **Layar Otomatis Update:** Service memanggil `notifyListeners()`, sehingga semua halaman yang memantau dengan `context.watch()` (**Beranda**, **Mode Belajar**, **Kartu**, dan **Statistik**) langsung menampilkan data terbaru.

### Struktur Folder (`lib/`)

```text
lib/
├── main.dart         # Titik awal aplikasi, inisialisasi SharedPreferences & Provider
├── models/           # Struktur data utama (kartu aksara, progres kotak, level, tahap)
├── data/             # Data bawaan aplikasi (75 aksara Bali, contoh kalimat, soal kuis)
├── services/         # Aturan kotak Leitner, validasi form, penyimpanan lokal & Provider
├── screens/          # Halaman utama (Splash, Kuesioner, Beranda, Belajar, Kartu, Kuis, Statistik)
├── widgets/          # Komponen UI yang dipakai di beberapa halaman (kartu hero, grafik, dll.)
├── core/             # Pengaturan tema/warna, suara pelafalan (TTS), dan widget dasar
└── features/         # Komponen tampilan khusus untuk masing-masing fitur
```

---

## Struktur Branch Git

Pengembangan fitur dipisah per branch **`feature/*`** sebelum digabung ke `develop` dan dirilis ke `main`:

| Branch | Peran / Cakupan Fitur |
| :--- | :--- |
| `main` | Branch rilis stabil produksi (`v1.0.0`, lulus `flutter test` & `flutter analyze`). |
| `develop` | Branch integrasi utama tempat penggabungan seluruh branch fitur. |
| `feature/onboarding-kuesioner` | Splash screen animasi pembuka, kuesioner 5 soal, dan penentuan level awal. |
| `feature/belajar-leitner` | Flashcard 3D 180°, penjadwalan 5 Kotak Leitner (`1–16` hari), dan Baca Kalimat. |
| `feature/kartu-crud` | Katalog 75 aksara (7 kategori), pencarian, filter tahap, dan form CRUD tervalidasi. |
| `feature/kuis-wayground` | Mode Kuis fokus (lobby start, opsi vertikal 1–4, auto-lanjut, skor streak). |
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
