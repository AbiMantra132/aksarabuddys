import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../models/aksara_category.dart';
import '../../../../widgets/aksara_orbital_visual.dart';
import '../../domain/quiz_state.dart';

/// Pure Blue & White Wayground-inspired Pre-Quiz Lobby shown before the user
/// starts the quiz. Allows choosing mode/category first, then pressing Start.
class QuizLobbyView extends StatelessWidget {
  const QuizLobbyView({
    super.key,
    required this.mode,
    required this.category,
    required this.questionCount,
    required this.onStart,
  });

  final PracticeMode mode;
  final AksaraCategory? category;
  final int questionCount;
  final VoidCallback onStart;

  String get _modeTitle => switch (mode) {
    PracticeMode.campuran => 'Kuis Campuran',
    PracticeMode.aksara => category == null
        ? 'Kuis Semua Aksara'
        : 'Kuis ${category!.label}',
    PracticeMode.kalimat => 'Kuis Baca Kalimat',
  };

  String get _modeSubtitle => switch (mode) {
    PracticeMode.campuran => 'Gabungan baca kata, kalimat, dan pilih aksara',
    PracticeMode.aksara => 'Kenali bentuk dan nama Latin Aksara Bali',
    PracticeMode.kalimat => 'Pahami arti kalimat pendek beraksara Bali',
  };

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacingTokens.space24),
          decoration: BoxDecoration(
            gradient: c.accentGradient,
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius28),
            boxShadow: context.elevations.elevationRaised,
          ),
          child: Column(
            children: [
              const AksaraOrbitalVisual(glyph: 'ᬅ', size: 92, inverted: true),
              const SizedBox(height: AppSpacingTokens.space16),
              Text(
                'MODE FOKUS · TANPA BATAS WAKTU',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space8),
              Text(
                _modeTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space8),
              Text(
                _modeSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.88),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space20),
              Row(
                children: [
                  Expanded(child: _LobbyMetricPill(value: '$questionCount', label: 'SOAL')),
                  const SizedBox(width: AppSpacingTokens.space8),
                  const Expanded(child: _LobbyMetricPill(value: '1–4', label: 'PILIHAN')),
                  const SizedBox(width: AppSpacingTokens.space8),
                  const Expanded(child: _LobbyMetricPill(value: '2.0x', label: 'MAX STREAK')),
                ],
              ),
              const SizedBox(height: AppSpacingTokens.space24),
              TactileButton(
                label: 'MULAI KUIS',
                icon: Icons.play_arrow_rounded,
                secondary: true,
                onPressed: onStart,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacingTokens.space16),
        Container(
          padding: const EdgeInsets.all(AppSpacingTokens.space16),
          decoration: BoxDecoration(
            color: c.surfaceLowest,
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
            border: Border.all(color: c.outlineVariant, width: 1.2),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: c.accentSoft, shape: BoxShape.circle),
                child: Icon(Icons.lock_outline_rounded, color: c.accent, size: 18),
              ),
              const SizedBox(width: AppSpacingTokens.space12),
              Expanded(
                child: Text(
                  'Saat kuis dimulai, halaman terkunci hingga semua soal selesai. Soal berpindah otomatis setelah dijawab.',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.inkSecondary, height: 1.35),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LobbyMetricPill extends StatelessWidget {
  const _LobbyMetricPill({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
    ),
    child: Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white, height: 1.0)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.6, color: Colors.white.withValues(alpha: 0.85))),
      ],
    ),
  );
}
