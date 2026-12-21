import '../services/leitner_service.dart';

/// Clean, natural progression metadata mapped 1:1 to Leitner Boxes 1-5
/// (intervals: 1, 2, 4, 8, 16 days) without over-specifying "Tahap" jargon.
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
      stageLabel: 'Kotak 1',
      title: 'Baru Kenal',
      intervalDays: 1,
      encouragement: 'Diulang tiap 1 hari agar cepat akrab.',
    ),
    LeitnerStage(
      box: 2,
      stageLabel: 'Kotak 2',
      title: 'Mulai Ingat',
      intervalDays: 2,
      encouragement: 'Diulang tiap 2 hari untuk memperkuat ingatan.',
    ),
    LeitnerStage(
      box: 3,
      stageLabel: 'Kotak 3',
      title: 'Makin Lancar',
      intervalDays: 4,
      encouragement: 'Diulang tiap 4 hari saat mulai lancar membaca.',
    ),
    LeitnerStage(
      box: 4,
      stageLabel: 'Kotak 4',
      title: 'Hampir Hafal',
      intervalDays: 8,
      encouragement: 'Diulang tiap 8 hari menuju hafal penuh.',
    ),
    LeitnerStage(
      box: 5,
      stageLabel: 'Kotak 5',
      title: 'Sudah Hafal',
      intervalDays: 16,
      encouragement: 'Tersimpan di memori jangka panjang (ulang 16 hari).',
    ),
  ];

  static LeitnerStage forBox(int box) =>
      all[(box - 1).clamp(0, LeitnerService.intervals.length - 1)];
}
