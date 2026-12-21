/// Finite State Machine moods for the original Jalak Bali (Bali Starling)
/// mascot across learning, feedback, empty, error, and celebration states.
enum MascotMood {
  idle('Yuk, mulai belajar Aksara Bali!'),
  happy('Bagus! Kamu makin lancar.'),
  thinking('Coba perhatikan bentuk aksaranya ya.'),
  encouraging('Tidak apa-apa, yuk coba sekali lagi!'),
  celebrating('Luar biasa! Kamu menyelesaikannya!'),
  streakActive('Semangat terus, progresmu keren!');

  const MascotMood(this.defaultCaption);

  final String defaultCaption;
}
