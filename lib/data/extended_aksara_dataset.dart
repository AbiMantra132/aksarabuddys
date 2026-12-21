import '../models/aksara_card.dart';
import '../models/aksara_category.dart';

/// Aksara Suara (7), Aksara Swalalita (12), and Angka Bali (10) from the
/// standard Balinese script chart.
const List<AksaraCard> extendedAksaraDataset = [
  // Aksara Suara (7)
  AksaraCard('ᬅ', 'A Kara', 'ᬅᬓ᭄ᬲᬭ', 'Aksara', 'Huruf aksara', emoji: '🅰️', category: AksaraCategory.aksaraSuara, usageNote: 'Huruf vokal mandiri "A".'),
  AksaraCard('ᬇ', 'I Kara', 'ᬇᬲ᭄ᬯᬭ', 'Iswara', 'Dewa Iswara', emoji: '✨', category: AksaraCategory.aksaraSuara, usageNote: 'Huruf vokal mandiri "I".'),
  AksaraCard('ᬉ', 'U Kara', 'ᬉᬫ', 'Uma', 'Dewi Uma', emoji: '🌺', category: AksaraCategory.aksaraSuara, usageNote: 'Huruf vokal mandiri "U".'),
  AksaraCard('ᬏ', 'E Kara', 'ᬏᬓ', 'Eka', 'Satu / tunggal', emoji: '1️⃣', category: AksaraCategory.aksaraSuara, usageNote: 'Huruf vokal mandiri "E".'),
  AksaraCard('ᬑ', 'O Kara', 'ᬑᬂ', 'Om', 'Salam suci Om', emoji: '🕉️', category: AksaraCategory.aksaraSuara, usageNote: 'Huruf vokal mandiri "O".'),
  AksaraCard('ᬋ', 'Ra Repa', 'ᬋᬱᬶ', 'Resi', 'Orang suci', emoji: '🧘', category: AksaraCategory.aksaraSuara, usageNote: 'Aksara khusus untuk bunyi "Re".'),
  AksaraCard('ᬍ', 'Le Lenga', 'ᬍᬕ', 'Lega', 'Lega / lapang', emoji: '🌬️', category: AksaraCategory.aksaraSuara, usageNote: 'Aksara khusus untuk bunyi "Le".'),

  // Aksara Swalalita (12)
  AksaraCard('ᬡ', 'Na Rambat', 'ᬯᬃᬡ', 'Warna', 'Warna', emoji: '🎨', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Na" serapan.'),
  AksaraCard('ᬥ', 'Da Madu', 'ᬥᬃᬫ', 'Dharma', 'Kebaikan', emoji: '⚖️', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Dha".'),
  AksaraCard('ᬝ', 'Ta Latik', 'ᬕᬡ᭄ᬝ', 'Ganta', 'Genta / lonceng', emoji: '🔔', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Ta" lidah atas.'),
  AksaraCard('ᬣ', 'Ta Tawa', 'ᬣᬸᬮᬸᬲ᭄', 'Tulus', 'Tulus ikhlas', emoji: '💛', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Tha".'),
  AksaraCard('ᬱ', 'Sa Sapa', 'ᬪᬵᬱ', 'Bhasa', 'Bahasa', emoji: '🗣️', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Sha".'),
  AksaraCard('ᬰ', 'Sa Saga', 'ᬰᬵᬦ᭄ᬢᬶ', 'Santi', 'Damai', emoji: '🕊️', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Sya".'),
  AksaraCard('ᬖ', 'Ga Gora', 'ᬖᬦ', 'Ghana', 'Awan mendung', emoji: '☁️', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Gha".'),
  AksaraCard('ᬪ', 'Ba Kembang', 'ᬪᬸᬫᬶ', 'Bhumi', 'Bumi', emoji: '🌏', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Bha".'),
  AksaraCard('ᬨ', 'Pa Kapal', 'ᬨᬮ', 'Phala', 'Buah / hasil', emoji: '🍎', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Pha".'),
  AksaraCard('ᬔ', 'Kha', 'ᬔᬕ', 'Khaga', 'Burung', emoji: '🐦', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Kha".'),
  AksaraCard('ᬙ', 'Ca Laca', 'ᬙᬢ᭄ᬭ', 'Catra', 'Payung kebesaran', emoji: '☂️', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Cha".'),
  AksaraCard('ᬛ', 'Ja Jera', 'ᬛᬗ᭄ᬓᬵᬭ', 'Jhangkara', 'Dengung lebah', emoji: '🐝', category: AksaraCategory.swalalita, usageNote: 'Aksara Swalalita untuk "Jha".'),

  // Angka Bali (10)
  AksaraCard('᭑', 'Sa (1)', '᭑', 'Siki', 'Angka 1', emoji: '1️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan satu (1).'),
  AksaraCard('᭒', 'Dua (2)', '᭒', 'Kalih', 'Angka 2', emoji: '2️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan dua (2).'),
  AksaraCard('᭓', 'Telu (3)', '᭓', 'Tiga', 'Angka 3', emoji: '3️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan tiga (3).'),
  AksaraCard('᭔', 'Papat (4)', '᭔', 'Papat', 'Angka 4', emoji: '4️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan empat (4).'),
  AksaraCard('᭕', 'Lima (5)', '᭕', 'Lima', 'Angka 5', emoji: '5️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan lima (5).'),
  AksaraCard('᭖', 'Nem (6)', '᭖', 'Nem', 'Angka 6', emoji: '6️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan enam (6).'),
  AksaraCard('᭗', 'Pitu (7)', '᭗', 'Pitu', 'Angka 7', emoji: '7️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan tujuh (7).'),
  AksaraCard('᭘', 'Kutus (8)', '᭘', 'Kutus', 'Angka 8', emoji: '8️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan delapan (8).'),
  AksaraCard('᭙', 'Sia (9)', '᭙', 'Sia', 'Angka 9', emoji: '9️⃣', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan sembilan (9).'),
  AksaraCard('᭑᭐', 'Dasa (10)', '᭑᭐', 'Dasa', 'Angka 10', emoji: '🔟', category: AksaraCategory.angkaBali, usageNote: 'Angka Bali untuk bilangan sepuluh (10).'),
];
