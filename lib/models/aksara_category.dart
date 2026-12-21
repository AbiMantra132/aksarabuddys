/// Official categories of Balinese script (Aksara Bali) covered in the app.
enum AksaraCategory {
  wianjana(
    id: 'wianjana',
    label: 'Aksara Wianjana',
    shortLabel: 'Wianjana',
    subtitle: '18 huruf konsonan dasar (Ha sampai Nya)',
  ),
  penganggeSuara(
    id: 'pengangge_suara',
    label: 'Pengangge Suara',
    shortLabel: 'Pengangge Suara',
    subtitle: 'Tanda pengubah bunyi vokal (a, i, u, é, o, e)',
  ),
  penganggeTengenan(
    id: 'pengangge_tengenan',
    label: 'Pengangge Tengenan',
    shortLabel: 'Tengenan',
    subtitle: 'Tanda akhiran bunyi (-ng, -r, -h) & pemati vokal',
  ),
  gantungan(
    id: 'gantungan',
    label: 'Gantungan & Gempelan',
    shortLabel: 'Gantungan',
    subtitle: 'Pasangan aksara di bawah (gantungan) atau samping (gempelan)',
  ),
  aksaraSuara(
    id: 'aksara_suara',
    label: 'Aksara Suara',
    shortLabel: 'Aksara Suara',
    subtitle: 'Aksara vokal mandiri untuk kata serapan & nama khusus',
  ),
  swalalita(
    id: 'swalalita',
    label: 'Aksara Swalalita',
    shortLabel: 'Swalalita',
    subtitle: 'Aksara khusus untuk kata serapan Kawi & Sanskerta',
  ),
  angkaBali(
    id: 'angka_bali',
    label: 'Angka Bali',
    shortLabel: 'Angka Bali',
    subtitle: 'Simbol bilangan 1 sampai 10 dalam Aksara Bali',
  );

  const AksaraCategory({
    required this.id,
    required this.label,
    required this.shortLabel,
    required this.subtitle,
  });

  final String id;
  final String label;
  final String shortLabel;
  final String subtitle;

  static AksaraCategory fromId(String? raw) => AksaraCategory.values.firstWhere(
    (c) => c.id == raw,
    orElse: () => AksaraCategory.wianjana,
  );
}
