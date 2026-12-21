import '../models/aksara_card.dart';
import '../models/aksara_category.dart';

/// 18 Gantungan & Gempelan forms of Aksara Wianjana (subjoined below or
/// attached to the right of a consonant with U+1B44 adeg-adeg).
const List<AksaraCard> gantunganDataset = [
  AksaraCard('\u25CC\u1B44ᬳ', 'Gantungan Ha', 'ᬫᬦ᭄ᬳᬭ', 'Manhara', 'Menawan hati', emoji: '🌸', syllableHint: 'Man-ha-ra', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ha" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬦ', 'Gantungan Na', 'ᬭᬢ᭄ᬦ', 'Ratna', 'Permata', emoji: '💎', syllableHint: 'Rat-na', category: AksaraCategory.gantungan, usageNote: 'Pasangan "na" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬘ', 'Gantungan Ca', 'ᬧᬜ᭄ᬘ', 'Panca', 'Lima', emoji: '🖐️', syllableHint: 'Pan-ca', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ca" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬭ', 'Gantungan Ra', 'ᬧᬸᬢ᭄ᬭ', 'Putra', 'Anak laki-laki', emoji: '👦', syllableHint: 'Put-ra', category: AksaraCategory.gantungan, usageNote: 'Disebut Guwung, dipasang di bawah aksara untuk bunyi "-ra".'),
  AksaraCard('\u25CC\u1B44ᬓ', 'Gantungan Ka', 'ᬲᬓ᭄ᬓ', 'Sakka', 'Kuat', emoji: '🛡️', syllableHint: 'Sak-ka', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ka" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬤ', 'Gantungan Da', 'ᬘᬦ᭄ᬤᬶ', 'Candi', 'Candi', emoji: '🛕', syllableHint: 'Can-di', category: AksaraCategory.gantungan, usageNote: 'Pasangan "da" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬢ', 'Gantungan Ta', 'ᬩᬓ᭄ᬢᬶ', 'Bakti', 'Berbakti', emoji: '🙏', syllableHint: 'Bak-ti', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ta" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬲ', 'Gempelan Sa', 'ᬅᬓ᭄ᬲᬭ', 'Aksara', 'Huruf aksara', emoji: '📜', syllableHint: 'Ak-sa-ra', category: AksaraCategory.gantungan, usageNote: 'Gempelan "sa" menempel di kanan aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬯ', 'Gantungan Wa', 'ᬲ᭄ᬯᬭ', 'Swara', 'Suara', emoji: '🔊', syllableHint: 'Swa-ra', category: AksaraCategory.gantungan, usageNote: 'Disebut Suku Kembung, dipasang di bawah untuk bunyi "-wa".'),
  AksaraCard('\u25CC\u1B44ᬮ', 'Gantungan La', 'ᬚ᭄ᬮᭂᬫ', 'Jelema', 'Orang', emoji: '🧑', syllableHint: 'Je-le-ma', category: AksaraCategory.gantungan, usageNote: 'Pasangan "la" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬫ', 'Gantungan Ma', 'ᬅᬢ᭄ᬫ', 'Atma', 'Jiwa', emoji: '✨', syllableHint: 'At-ma', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ma" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬕ', 'Gantungan Ga', 'ᬫᬗ᭄ᬕ', 'Mangga', 'Buah mangga', emoji: '🥭', syllableHint: 'Mang-ga', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ga" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬩ', 'Gantungan Ba', 'ᬢᬫ᭄ᬩ', 'Tamba', 'Obat', emoji: '🌿', syllableHint: 'Tam-ba', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ba" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬗ', 'Gantungan Nga', 'ᬓᬗ᭄ᬗᬦ᭄', 'Kangan', 'Sangat suka', emoji: '😊', syllableHint: 'Ka-ngan', category: AksaraCategory.gantungan, usageNote: 'Pasangan "nga" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬧ', 'Gempelan Pa', 'ᬲᬫ᭄ᬧᬶ', 'Sampi', 'Sapi', emoji: '🐄', syllableHint: 'Sam-pi', category: AksaraCategory.gantungan, usageNote: 'Gempelan "pa" menempel di kanan aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬚ', 'Gantungan Ja', 'ᬧᬜ᭄ᬚᬶ', 'Panji', 'Bendera', emoji: '🚩', syllableHint: 'Pan-ji', category: AksaraCategory.gantungan, usageNote: 'Pasangan "ja" dipasang di bawah aksara mati.'),
  AksaraCard('\u25CC\u1B44ᬬ', 'Gantungan Ya', 'ᬓᬭ᭄ᬬ', 'Karya', 'Upacara / karya', emoji: '🎨', syllableHint: 'Kar-ya', category: AksaraCategory.gantungan, usageNote: 'Disebut Nania, dipasang di bawah aksara untuk bunyi "-ya".'),
  AksaraCard('\u25CC\u1B44ᬜ', 'Gantungan Nya', 'ᬓᬦ᭄ᬜ', 'Kanya', 'Gadis', emoji: '👧', syllableHint: 'Kan-ya', category: AksaraCategory.gantungan, usageNote: 'Pasangan "nya" dipasang di bawah aksara mati.'),
];
