import 'package:flutter/material.dart';

enum LearningLevel {
  pemula(
    id: 'pemula',
    label: 'Pemula',
    shortLabel: 'Dasar',
    headline: 'Mulai dari Aksara Dasar',
    description:
        'Cocok untuk mengenal 18 aksara Bali (Ha–Nya) lengkap dengan bunyi dan contoh katanya.',
    recommendedFocus: 'Kartu Aksara & Suara',
    icon: Icons.auto_awesome_rounded,
  ),
  menengah(
    id: 'menengah',
    label: 'Menengah',
    shortLabel: 'Menengah',
    headline: 'Latih Membaca Kata & Arti',
    description:
        'Cocok untuk kamu yang sudah kenal beberapa aksara dan siap berlatih membaca kata serta menjawab soal.',
    recommendedFocus: 'Latihan Soal Kata & Kalimat',
    icon: Icons.trending_up_rounded,
  ),
  mahir(
    id: 'mahir',
    label: 'Mahir',
    shortLabel: 'Mahir',
    headline: 'Tantangan Kalimat Aksara Bali',
    description:
        'Cocok untuk kamu yang sudah lancar aksara dasar dan ingin membiasakan diri membaca kalimat lengkap.',
    recommendedFocus: 'Membaca Kalimat Aksara Bali',
    icon: Icons.workspace_premium_rounded,
  );

  const LearningLevel({
    required this.id,
    required this.label,
    required this.shortLabel,
    required this.headline,
    required this.description,
    required this.recommendedFocus,
    required this.icon,
  });

  final String id;
  final String label;
  final String shortLabel;
  final String headline;
  final String description;
  final String recommendedFocus;
  final IconData icon;

  static LearningLevel fromId(String? id) => LearningLevel.values.firstWhere(
    (level) => level.id == id,
    orElse: () => LearningLevel.pemula,
  );

  static LearningLevel fromAssessmentScore(int score) {
    if (score >= 7) return LearningLevel.mahir;
    if (score >= 4) return LearningLevel.menengah;
    return LearningLevel.pemula;
  }
}
