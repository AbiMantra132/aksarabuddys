import '../models/aksara_card.dart';
import 'extended_aksara_dataset.dart';
import 'gantungan_dataset.dart';
import 'pengangge_dataset.dart';

/// 18 core Aksara Wianjana (Ha Na Ca Ra Ka ... Ya Nya).
const List<AksaraCard> wianjanaDataset = [
  AksaraCard('ᬳ', 'Ha', 'ᬳᬭᬶ', 'Hari', 'Matahari', emoji: '☀️', syllableHint: 'Ha-ri'),
  AksaraCard('ᬦ', 'Na', 'ᬦᬵᬕ', 'Naga', 'Naga', emoji: '🐉', syllableHint: 'Na-ga'),
  AksaraCard('ᬘ', 'Ca', 'ᬘᬘᬶᬂ', 'Cacing', 'Cacing', emoji: '🪱', syllableHint: 'Ca-cing'),
  AksaraCard('ᬭ', 'Ra', 'ᬭᬵᬚ', 'Raja', 'Raja', emoji: '👑', syllableHint: 'Ra-ja'),
  AksaraCard('ᬓ', 'Ka', 'ᬓᬚ', 'Kaja', 'Arah ke gunung', emoji: '⛰️', syllableHint: 'Ka-ja'),
  AksaraCard('ᬤ', 'Da', 'ᬤᬤ', 'Dada', 'Dada', emoji: '🧍', syllableHint: 'Da-da'),
  AksaraCard('ᬢ', 'Ta', 'ᬢᬸᬓᬤ᭄', 'Tukad', 'Sungai', emoji: '🏞️', syllableHint: 'Tu-kad'),
  AksaraCard('ᬲ', 'Sa', 'ᬲᬫ᭄ᬧᬶ', 'Sampi', 'Sapi', emoji: '🐄', syllableHint: 'Sam-pi'),
  AksaraCard('ᬯ', 'Wa', 'ᬯᬬᬂ', 'Wayang', 'Wayang', emoji: '🎭', syllableHint: 'Wa-yang'),
  AksaraCard('ᬮ', 'La', 'ᬮᬶᬫ', 'Lima', 'Tangan', emoji: '✋', syllableHint: 'Li-ma'),
  AksaraCard('ᬫ', 'Ma', 'ᬫᬢ', 'Mata', 'Mata', emoji: '👀', syllableHint: 'Ma-ta'),
  AksaraCard('ᬕ', 'Ga', 'ᬕᬚᬄ', 'Gajah', 'Gajah', emoji: '🐘', syllableHint: 'Ga-jah'),
  AksaraCard('ᬩ', 'Ba', 'ᬩᬳᬸ', 'Bahu', 'Bahu', emoji: '💪', syllableHint: 'Ba-hu'),
  AksaraCard('ᬗ', 'Nga', 'ᬗᬭᬦ᭄', 'Ngaran', 'Nama', emoji: '🏷️', syllableHint: 'Nga-ran'),
  AksaraCard('ᬧ', 'Pa', 'ᬧᬸᬭ', 'Pura', 'Tempat ibadah', emoji: '🛕', syllableHint: 'Pu-ra'),
  AksaraCard('ᬚ', 'Ja', 'ᬚ᭄ᬮᭂᬫ', 'Jelema', 'Orang', emoji: '🧑', syllableHint: 'Je-le-ma'),
  AksaraCard('ᬬ', 'Ya', 'ᬬᬾᬄ', 'Yéh', 'Air', emoji: '💧', syllableHint: 'Yéh'),
  AksaraCard('ᬜ', 'Nya', 'ᬜᬸᬄ', 'Nyuh', 'Kelapa', emoji: '🥥', syllableHint: 'Nyuh'),
];

/// Complete 75-card Balinese script deck covering Wianjana (18), Pengangge
/// Suara (6), Pengangge Tengenan (4), Gantungan & Gempelan (18), Aksara
/// Suara (7), Aksara Swalalita (12), and Angka Bali (10).
const List<AksaraCard> aksaraDataset = [
  ...wianjanaDataset,
  ...penganggeDataset,
  ...gantunganDataset,
  ...extendedAksaraDataset,
];
