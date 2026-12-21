import '../services/leitner_service.dart';

/// Intuitive learning-rate progression metadata mapped 1:1 to the 5 Leitner
/// retention intervals (1, 2, 4, 8, 16 days) without cryptic "K1-K5" labels.
class LeitnerStage {
  const LeitnerStage({
    required this.box,
    required this.shortLabel,
    required this.stageLabel,
    required this.title,
    required this.masteryPercent,
    required this.intervalDays,
    required this.encouragement,
  });

  final int box;
  final String shortLabel;
  final String stageLabel;
  final String title;
  final int masteryPercent;
  final int intervalDays;
  final String encouragement;

  static const List<LeitnerStage> all = [
    LeitnerStage(
      box: 1,
      shortLabel: 'Baru',
      stageLabel: 'Baru',
      title: 'Baru Kenal',
      masteryPercent: 0,
      intervalDays: 1,
      encouragement: 'Diulang tiap 1 hari agar cepat akrab.',
    ),
    LeitnerStage(
      box: 2,
      shortLabel: 'Kenal',
      stageLabel: 'Kenal',
      title: 'Mulai Ingat',
      masteryPercent: 25,
      intervalDays: 2,
      encouragement: 'Diulang tiap 2 hari untuk memperkuat ingatan.',
    ),
    LeitnerStage(
      box: 3,
      shortLabel: 'Ingat',
      stageLabel: 'Ingat',
      title: 'Makin Lancar',
      masteryPercent: 50,
      intervalDays: 4,
      encouragement: 'Diulang tiap 4 hari saat mulai lancar membaca.',
    ),
    LeitnerStage(
      box: 4,
      shortLabel: 'Lancar',
      stageLabel: 'Lancar',
      title: 'Hampir Hafal',
      masteryPercent: 75,
      intervalDays: 8,
      encouragement: 'Diulang tiap 8 hari menuju hafal penuh.',
    ),
    LeitnerStage(
      box: 5,
      shortLabel: 'Hafal',
      stageLabel: 'Hafal',
      title: 'Sudah Hafal',
      masteryPercent: 100,
      intervalDays: 16,
      encouragement: 'Tersimpan di memori jangka panjang (ulang 16 hari).',
    ),
  ];

  static LeitnerStage forBox(int box) =>
      all[(box - 1).clamp(0, LeitnerService.intervals.length - 1)];
}
