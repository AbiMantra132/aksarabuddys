import 'package:flutter/foundation.dart';

import '../models/learning_level.dart';

@immutable
class SentenceWord {
  const SentenceWord({
    required this.glyph,
    required this.latin,
    required this.meaning,
  });

  final String glyph;
  final String latin;
  final String meaning;
}

@immutable
class BalineseSentence {
  const BalineseSentence({
    required this.id,
    required this.script,
    required this.latin,
    required this.meaning,
    required this.level,
    required this.words,
  });

  final String id;
  final String script;
  final String latin;
  final String meaning;
  final LearningLevel level;
  final List<SentenceWord> words;
}

const sentenceDataset = [
  BalineseSentence(
    id: 'mata_gajah',
    script: 'ᬫᬢ ᬕᬚᬄ',
    latin: 'Mata gajah',
    meaning: 'Mata gajah',
    level: LearningLevel.pemula,
    words: [
      SentenceWord(glyph: 'ᬫᬢ', latin: 'Mata', meaning: 'Mata'),
      SentenceWord(glyph: 'ᬕᬚᬄ', latin: 'Gajah', meaning: 'Gajah'),
    ],
  ),
  BalineseSentence(
    id: 'yeh_tukad',
    script: 'ᬬᬾᬄ ᬢᬸᬓᬤ᭄',
    latin: 'Yéh tukad',
    meaning: 'Air sungai',
    level: LearningLevel.pemula,
    words: [
      SentenceWord(glyph: 'ᬬᬾᬄ', latin: 'Yéh', meaning: 'Air'),
      SentenceWord(glyph: 'ᬢᬸᬓᬤ᭄', latin: 'Tukad', meaning: 'Sungai'),
    ],
  ),
  BalineseSentence(
    id: 'pura_kaja',
    script: 'ᬧᬸᬭ ᬓᬚ',
    latin: 'Pura kaja',
    meaning: 'Pura di arah gunung',
    level: LearningLevel.pemula,
    words: [
      SentenceWord(glyph: 'ᬧᬸᬭ', latin: 'Pura', meaning: 'Pura'),
      SentenceWord(glyph: 'ᬓᬚ', latin: 'Kaja', meaning: 'Arah gunung'),
    ],
  ),
  BalineseSentence(
    id: 'nyuh_muda',
    script: 'ᬜᬸᬄ ᬫᬸᬤ',
    latin: 'Nyuh muda',
    meaning: 'Kelapa muda',
    level: LearningLevel.pemula,
    words: [
      SentenceWord(glyph: 'ᬜᬸᬄ', latin: 'Nyuh', meaning: 'Kelapa'),
      SentenceWord(glyph: 'ᬫᬸᬤ', latin: 'Muda', meaning: 'Muda'),
    ],
  ),
  BalineseSentence(
    id: 'raja_ka_pura',
    script: 'ᬭᬵᬚ ᬓ ᬧᬸᬭ',
    latin: 'Raja ka pura',
    meaning: 'Raja pergi ke pura',
    level: LearningLevel.menengah,
    words: [
      SentenceWord(glyph: 'ᬭᬵᬚ', latin: 'Raja', meaning: 'Raja'),
      SentenceWord(glyph: 'ᬓ', latin: 'Ka', meaning: 'Ke'),
      SentenceWord(glyph: 'ᬧᬸᬭ', latin: 'Pura', meaning: 'Pura'),
    ],
  ),
  BalineseSentence(
    id: 'sampi_di_tukad',
    script: 'ᬲᬫ᭄ᬧᬶ ᬤᬶ ᬢᬸᬓᬤ᭄',
    latin: 'Sampi di tukad',
    meaning: 'Sapi di sungai',
    level: LearningLevel.menengah,
    words: [
      SentenceWord(glyph: 'ᬲᬫ᭄ᬧᬶ', latin: 'Sampi', meaning: 'Sapi'),
      SentenceWord(glyph: 'ᬤᬶ', latin: 'Di', meaning: 'Di'),
      SentenceWord(glyph: 'ᬢᬸᬓᬤ᭄', latin: 'Tukad', meaning: 'Sungai'),
    ],
  ),
  BalineseSentence(
    id: 'bapa_ka_pasar',
    script: 'ᬩᬧ ᬓ ᬧᬲᬃ',
    latin: 'Bapa ka pasar',
    meaning: 'Ayah pergi ke pasar',
    level: LearningLevel.menengah,
    words: [
      SentenceWord(glyph: 'ᬩᬧ', latin: 'Bapa', meaning: 'Ayah'),
      SentenceWord(glyph: 'ᬓ', latin: 'Ka', meaning: 'Ke'),
      SentenceWord(glyph: 'ᬧᬲᬃ', latin: 'Pasar', meaning: 'Pasar'),
    ],
  ),
  BalineseSentence(
    id: 'meme_meli_nyuh',
    script: 'ᬫᬾᬫᬾ ᬫᭂᬮᬶ ᬜᬸᬄ',
    latin: 'Mémé meli nyuh',
    meaning: 'Ibu membeli kelapa',
    level: LearningLevel.menengah,
    words: [
      SentenceWord(glyph: 'ᬫᬾᬫᬾ', latin: 'Mémé', meaning: 'Ibu'),
      SentenceWord(glyph: 'ᬫᭂᬮᬶ', latin: 'Meli', meaning: 'Membeli'),
      SentenceWord(glyph: 'ᬜᬸᬄ', latin: 'Nyuh', meaning: 'Kelapa'),
    ],
  ),
  BalineseSentence(
    id: 'titiang_malajah_basa_bali',
    script: 'ᬢᬶᬢᬶᬬᬂ ᬫᬮᬚᬄ ᬩᬲ ᬩᬮᬶ',
    latin: 'Titiang malajah basa Bali',
    meaning: 'Saya belajar bahasa Bali',
    level: LearningLevel.mahir,
    words: [
      SentenceWord(glyph: 'ᬢᬶᬢᬶᬬᬂ', latin: 'Titiang', meaning: 'Saya'),
      SentenceWord(glyph: 'ᬫᬮᬚᬄ', latin: 'Malajah', meaning: 'Belajar'),
      SentenceWord(glyph: 'ᬩᬲ', latin: 'Basa', meaning: 'Bahasa'),
      SentenceWord(glyph: 'ᬩᬮᬶ', latin: 'Bali', meaning: 'Bali'),
    ],
  ),
  BalineseSentence(
    id: 'adi_malali_ka_tukad',
    script: 'ᬳᬤᬶ ᬫᬮᬮᬶ ᬓ ᬢᬸᬓᬤ᭄',
    latin: 'Adi malali ka tukad',
    meaning: 'Adik bermain ke sungai',
    level: LearningLevel.mahir,
    words: [
      SentenceWord(glyph: 'ᬳᬤᬶ', latin: 'Adi', meaning: 'Adik'),
      SentenceWord(glyph: 'ᬫᬮᬮᬶ', latin: 'Malali', meaning: 'Bermain'),
      SentenceWord(glyph: 'ᬓ', latin: 'Ka', meaning: 'Ke'),
      SentenceWord(glyph: 'ᬢᬸᬓᬤ᭄', latin: 'Tukad', meaning: 'Sungai'),
    ],
  ),
  BalineseSentence(
    id: 'bali_pulo_dewata',
    script: 'ᬩᬮᬶ ᬧᬸᬮᭀ ᬤᬾᬯᬢ',
    latin: 'Bali pulo déwata',
    meaning: 'Bali pulau dewata',
    level: LearningLevel.mahir,
    words: [
      SentenceWord(glyph: 'ᬩᬮᬶ', latin: 'Bali', meaning: 'Bali'),
      SentenceWord(glyph: 'ᬧᬸᬮᭀ', latin: 'Pulo', meaning: 'Pulau'),
      SentenceWord(glyph: 'ᬤᬾᬯᬢ', latin: 'Déwata', meaning: 'Dewata'),
    ],
  ),
];
