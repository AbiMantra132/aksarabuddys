import '../services/leitner_service.dart';

/// Staged Duolingo-inspired progression metadata mapped 1:1 to Leitner Boxes 1-5.
class LeitnerStage {
  const LeitnerStage({
    required this.box,
    required this.stageLabel,
    required this.title,
    required this.intervalDays,
    required this.encouragement,
  });

  final int box;
  final String stageLabel;
  final String title;
  final int intervalDays;
  final String encouragement;

  static const List<LeitnerStage> all = [
    LeitnerStage(
      box: 1,
      stageLabel: 'Tahap 1',
      title: 'Baru Kenal',
      intervalDays: 1,
      encouragement: 'Ulang setiap 1 hari agar makin akrab!',
    ),
    LeitnerStage(
      box: 2,
      stageLabel: 'Tahap 2',
      title: 'Mulai Ingat',
      intervalDays: 2,
      encouragement: 'Keren! Ulang lagi setiap 2 hari.',
    ),
    LeitnerStage(
      box: 3,
      stageLabel: 'Tahap 3',
      title: 'Makin Lancar',
      intervalDays: 4,
      encouragement: 'Ingatan makin kuat, ulang tiap 4 hari.',
    ),
    LeitnerStage(
      box: 4,
      stageLabel: 'Tahap 4',
      title: 'Hampir Hafal',
      intervalDays: 8,
      encouragement: 'Sedikit lagi mahir! Ulang tiap 8 hari.',
    ),
    LeitnerStage(
      box: 5,
      stageLabel: 'Tahap 5',
      title: 'Mahir Aksara',
      intervalDays: 16,
      encouragement: 'Mantap! Kartu bertahan di memori jangka panjang.',
    ),
  ];

  static LeitnerStage forBox(int box) =>
      all[(box - 1).clamp(0, LeitnerService.intervals.length - 1)];
}
