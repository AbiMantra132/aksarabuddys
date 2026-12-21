<div align="center">

# AksaraBuddy — Belajar Aksara Bali

**Aplikasi kartu belajar (flashcard) Aksara Bali menggunakan sistem 5 Kotak Leitner**

![Flutter](https://img.shields.io/badge/Flutter-Stable-1D56E8?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=flat-square&logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State-Provider-103399?style=flat-square)
![Tests](https://img.shields.io/badge/Tests-17%20Lulus-00B843?style=flat-square)
![Dataset](https://img.shields.io/badge/Materi-75%20Aksara%20%287%20Kategori%29-2563EB?style=flat-square)

[Fitur Utama](#fitur-utama) · [Aturan 5 Kotak Leitner](#aturan-5-kotak-leitner) · [Alur Kerja Aplikasi](#alur-kerja-aplikasi) · [Pembagian Branch](#pembagian-branch-git) · [Screenshot](#screenshot-aplikasi) · [Cara Menjalankan](#cara-menjalankan)

</div>

---

## Identitas Proyek (UAS)

| Keterangan | Detail |
| :--- | :--- |
| **Nama** | Ida Bagus Dharma Abimantra |
| **NIM** | `2401020051` |
| **Judul Aplikasi** | Belajar Aksara Bali (`AksaraBuddy`) |
| **Mata Kuliah** | Pemrograman Mobile (`IF23P1903`) — Kelas TI PAGI2 (Kelas B) |
| **Dosen Pengampu** | Ida Bagus Kresna Sudiatmika, S.Kom., M.T. |

---

## Fitur Utama

| Fitur | Penjelasan |
| :--- | :--- |
| **Splash Screen & Kuesioner Level** | Saat pertama kali dibuka, aplikasi menampilkan animasi pembuka `AksaraBuddy` dan satu tombol **Lanjut** menuju 5 pertanyaan singkat untuk menentukan level awal (*Pemula*, *Menengah*, atau *Mahir*). Status kuesioner tersimpan di perangkat sehingga tidak muncul berulang kali. |
| **Mode Belajar Flashcard & Baca Kalimat** | Menampilkan kartu aksara yang jadwal belajarnya jatuh hari ini. Kartu bisa dibalik untuk melihat nama Latin serta contoh katanya, lalu pengguna memilih **Salah** atau **Benar**. Tersedia juga tab **Baca Kalimat** dan tombol simulasi **+1 Hari** untuk mengecek jadwal berikutnya. |
| **Daftar 75 Kartu & Kelola Kartu (CRUD)** | Berisi 75 kartu bawaan dalam 7 kategori (*Wianjana*, *Pengangge Suara*, *Pengangge Tengenan*, *Gantungan & Gempelan*, *Aksara Suara*, *Swalalita*, dan *Angka Bali*). Pengguna bisa mencari, memfilter per kategori atau tahap, serta **menambah, mengubah, dan menghapus** kartu dengan validasi input yang jelas. |
| **Mode Kuis Pilihan Ganda** | Kuis dimulai setelah menekan tombol **MULAI KUIS** (tanpa batas waktu). Selama kuis berlangsung, halaman dan mode dikunci agar pengguna fokus menyelesaikan semua soal. Pilihan jawaban (1–4) selalu diacak dan tidak ada yang kembar, otomatis lanjut ke soal berikutnya setelah dijawab, serta menghitung skor dengan bonus streak. |
| **Statistik 5 Kotak Leitner** | Menampilkan persentase hafalan keseluruhan, jumlah aksara siap belajar, jumlah aksara yang sudah hafal, grafik batang distribusi **Tahap 1–5**, dan daftar aksara di masing-masing tahap. |
| **Suara Pelafalan (Bonus)** | Dilengkapi fitur *Text-to-Speech* berbahasa Indonesia untuk mendengarkan pelafalan tiap aksara, kata, maupun kalimat. |

---

## Aturan 5 Kotak Leitner

Sistem Kotak Leitner membagi kartu ke dalam **5 tahap** sesuai tingkat hafalan. Semua kartu baru mulai dari **Tahap 1 (Kotak 1)**. Jika dijawab **Benar**, kartu naik satu kotak (maksimal Kotak 5). Jika dijawab **Salah**, kartu kembali ke **Kotak 1** agar diulang lagi besok.

| Kotak | Tampilan di Aplikasi | Status | Jadwal Ulang | Bobot Progres |
| :---: | :--- | :--- | :---: | :---: |
| **1** | Tahap 1 | Baru Kenal | **1 hari** | `0%` |
| **2** | Tahap 2 | Mulai Ingat | **2 hari** | `25%` |
| **3** | Tahap 3 | Makin Lancar | **4 hari** | `50%` |
| **4** | Tahap 4 | Hampir Hafal | **8 hari** | `75%` |
| **5** | Tahap 5 | Sudah Hafal | **16 hari** | `100%` |

**Contoh pengujian aturan (otomatis diuji di [`test/leitner_test.dart`](test/leitner_test.dart)):**

| Kondisi | Hasil |
| :--- | :--- |
| Kartu Kotak 2 dijawab **Benar** pada 1 Maret | Pindah ke **Kotak 3**, muncul lagi **5 Maret** (+4 hari) |
| Kartu Kotak 4 dijawab **Salah** pada 1 Maret | Kembali ke **Kotak 1**, muncul lagi **2 Maret** (+1 hari) |
| Kartu Kotak 5 dijawab **Benar** pada 1 Maret | Tetap di **Kotak 5**, muncul lagi **17 Maret** (+16 hari) |

---

## Alur Kerja Aplikasi

Aplikasi memisahkan bagian tampilan, perhitungan aturan, dan penyimpanan data agar mudah dirawat dan diuji. Pengelolaan data lintas halaman memakai **Provider**, sedangkan penyimpanan permanen di perangkat memakai **SharedPreferences**.

```mermaid
flowchart LR
    A["Pengguna Memberi Input\n(Benar / Salah / Tambah Kartu)"] --> B["Service Memproses Data\n(Leitner & Profil)"]
    B --> C["Hitung Jadwal Kotak Leitner\n(1, 2, 4, 8, atau 16 hari)"]
    C --> B
    B --> D["Simpan ke Penyimpanan Lokal\n(SharedPreferences)"]
    B --> E["Seluruh Halaman Diperbarui\n(Beranda, Belajar, Kartu, Statistik)"]
```

**Urutan perpindahan data di aplikasi:**
1. **Saat aplikasi dibuka:** Data kartu, progres kotak, dan hasil kuesioner yang tersimpan sebelumnya dibaca dari penyimpanan lokal perangkat, lalu dibagikan ke seluruh halaman lewat Provider.
2. **Splash Screen & Kuesioner:** Pengguna baru menekan tombol **Lanjut** untuk mengisi 5 pertanyaan kuesioner. Setelah memilih level, hasilnya disimpan ke perangkat dan aplikasi otomatis masuk ke **Beranda**.
3. **Saat belajar atau mengubah kartu:** Ketika pengguna menjawab **Benar/Salah** di flashcard atau menambah/mengubah kartu, service menghitung kotak dan tanggal ulang baru sesuai aturan Leitner, lalu menyimpannya ke perangkat.
4. **Tampilan langsung menyesuaikan:** Setelah data berubah, Provider memberi tahu seluruh halaman yang aktif sehingga angka di **Beranda**, antrean di **Mode Belajar**, daftar **Kartu**, dan grafik di **Statistik** langsung ikut berubah tanpa perlu memuat ulang aplikasi.

### Struktur Folder (`lib/`)

```text
lib/
├── main.dart         # Awal jalannya aplikasi, memuat data tersimpan & Provider
├── models/           # Struktur data utama (kartu aksara, progres kotak, level, tahap)
├── data/             # Data bawaan (75 aksara Bali, contoh kalimat, soal kuis)
├── services/         # Logika aturan Leitner, validasi form, penyimpanan lokal & Provider
├── screens/          # Halaman utama (Splash, Kuesioner, Beranda, Belajar, Kartu, Kuis, Statistik)
├── widgets/          # Komponen tampilan yang dipakai di beberapa halaman
├── core/             # Tema warna, huruf Aksara Bali, layanan suara (TTS), dan tombol dasar
└── features/         # Komponen tampilan khusus untuk tiap fitur
```

---

## Pembagian Branch Git

Pengembangan fitur di repository ini dipisah ke dalam beberapa branch agar tiap bagian bisa dikerjakan terpisah sebelum digabung ke `develop` dan dirilis ke `main`:

| Branch | Fokus Pengerjaan |
| :--- | :--- |
| `main` | Versi stabil yang siap dirilis (`v1.0.0`, seluruh pengujian lulus). |
| `develop` | Tempat penggabungan semua fitur sebelum masuk ke `main`. |
| `feature/onboarding-kuesioner` | Splash screen pembuka, kuesioner 5 soal, dan pemilihan level awal. |
| `feature/belajar-leitner` | Mode Belajar flashcard, aturan penjadwalan 5 Kotak Leitner, dan Baca Kalimat. |
| `feature/kartu-crud` | Daftar 75 kartu aksara, pencarian, filter, serta tambah/ubah/hapus kartu. |
| `feature/kuis-wayground` | Mode Kuis pilihan ganda (tombol mulai, kunci halaman, opsi 1–4, auto-lanjut, skor streak). |
| `feature/statistik-progres` | Statistik 5 Kotak Leitner, grafik distribusi Tahap 1–5, dan rincian aksara per tahap. |

---

## Screenshot Aplikasi

### 1. Splash Screen & Kuesioner Penentuan Level

| Splash Screen | Kuesioner (1 dari 5) | Hasil Kuesioner & Pilih Level |
| :---: | :---: | :---: |
| <img src="screenshots/01_splash_screen.png" alt="Splash Screen AksaraBuddy" width="220" /> | <img src="screenshots/02_kuesioner_pertanyaan.jpg" alt="Kuesioner Pertanyaan 1 dari 5" width="220" /> | <img src="screenshots/03_hasil_kuesioner_level.jpg" alt="Hasil Kuesioner Pilih Level" width="220" /> |

### 2. Mode Belajar Flashcard & Statistik 5 Kotak Leitner

| Flashcard Depan + Suara | Flashcard Belakang (Benar/Salah) | Statistik 5 Kotak Leitner |
| :---: | :---: | :---: |
| <img src="screenshots/04_flashcard_depan.jpg" alt="Flashcard Sisi Depan" width="220" /> | <img src="screenshots/05_flashcard_belakang.jpg" alt="Flashcard Sisi Belakang" width="220" /> | <img src="screenshots/09_statistik_leitner.jpg" alt="Statistik 5 Kotak Leitner" width="220" /> |

### 3. Mode Kuis & Form Tambah Kartu

| Kuis Berlangsung (Opsi 1–4) | Ringkasan Hasil Kuis | Form Tambah Kartu & Validasi |
| :---: | :---: | :---: |
| <img src="screenshots/06_mode_kuis_aktif.jpg" alt="Mode Kuis Berlangsung" width="220" /> | <img src="screenshots/07_hasil_kuis.jpg" alt="Ringkasan Hasil Kuis" width="220" /> | <img src="screenshots/08_form_tambah_kartu_validasi.jpg" alt="Form Tambah Kartu dan Validasi" width="220" /> |

---

## Cara Menjalankan

Pastikan **Flutter SDK (versi stable terbaru, Dart 3)** dan emulator atau perangkat Android sudah terpasang.

```sh
# 1. Unduh paket dependensi
flutter pub get

# 2. Jalankan aplikasi di emulator / perangkat Android
flutter run
```

### Pengujian & Build File APK

```sh
# Cek analisis kode (0 error)
flutter analyze

# Jalankan 17 pengujian otomatis (11 unit test + 6 widget test)
flutter test

# Bangun file APK release
flutter build apk --release
```

File APK hasil build tersedia di `build/app/outputs/flutter-apk/aksarabuddy.apk`.
