import 'package:flutter/foundation.dart';

@immutable
class AssessmentOption {
  const AssessmentOption(this.label, this.points);

  final String label;
  final int points;
}

@immutable
class AssessmentQuestion {
  const AssessmentQuestion({
    required this.tag,
    required this.question,
    required this.subtitle,
    required this.options,
    this.balinesePrompt,
    this.balineseSemantic,
  });

  final String tag;
  final String question;
  final String subtitle;
  final String? balinesePrompt;
  final String? balineseSemantic;
  final List<AssessmentOption> options;
}

const assessmentQuestions = <AssessmentQuestion>[
  AssessmentQuestion(
    tag: 'PENGALAMAN',
    question: 'Halo! Seberapa kenal kamu dengan Aksara Bali?',
    subtitle: 'Pilih kondisi yang paling menggambarkan dirimu.',
    options: [
      AssessmentOption('Belum pernah belajar', 0),
      AssessmentOption('Hafal beberapa aksara dasar', 2),
      AssessmentOption('Sudah bisa baca kata & kalimat', 3),
    ],
  ),
  AssessmentQuestion(
    tag: 'CEK HURUF',
    question: 'Aksara Bali ini dibaca apa?',
    subtitle: 'Ketuk salah satu jawaban di bawah.',
    balinesePrompt: 'ᬳ',
    balineseSemantic: 'Aksara Bali yang ditanyakan',
    options: [
      AssessmentOption('Ha', 2),
      AssessmentOption('Na', 0),
      AssessmentOption('Ca', 0),
      AssessmentOption('Belum tahu', 0),
    ],
  ),
  AssessmentQuestion(
    tag: 'CEK KATA',
    question: 'Kata Aksara Bali ini dibaca apa?',
    subtitle: 'Coba gabungkan bunyi kedua aksaranya.',
    balinesePrompt: 'ᬫᬢ',
    balineseSemantic: 'Kata Aksara Bali dua huruf',
    options: [
      AssessmentOption('Mata', 2),
      AssessmentOption('Raja', 0),
      AssessmentOption('Naga', 0),
      AssessmentOption('Belum tahu', 0),
    ],
  ),
  AssessmentQuestion(
    tag: 'CEK KALIMAT',
    question: 'Apa arti kalimat Aksara Bali ini?',
    subtitle: 'Pilih arti yang paling sesuai menurutmu.',
    balinesePrompt: 'ᬭᬵᬚ ᬓ ᬧᬸᬭ',
    balineseSemantic: 'Kalimat Aksara Bali pendek',
    options: [
      AssessmentOption('Raja pergi ke pura', 3),
      AssessmentOption('Ayah pergi ke pasar', 0),
      AssessmentOption('Sapi di sungai', 0),
      AssessmentOption('Belum tahu', 0),
    ],
  ),
  AssessmentQuestion(
    tag: 'FOKUS BELAJAR',
    question: 'Apa yang paling ingin kamu mulai dulu?',
    subtitle: 'Semua materi tetap terbuka kapan saja.',
    options: [
      AssessmentOption('Mengenal 18 aksara dasar', 0),
      AssessmentOption('Latihan soal kata & arti', 1),
      AssessmentOption('Membaca kalimat Aksara Bali', 2),
    ],
  ),
];
