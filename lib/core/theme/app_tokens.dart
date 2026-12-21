import 'package:flutter/material.dart';

import 'app_layout_tokens.dart';

export 'app_layout_tokens.dart';

/// Refined monochrome Blue & White tonal color system:
/// Pure white surfaces, calm ice-blue canvas, signature Royal Cobalt (#1D56E8),
/// and 5 tonal blue steps for the Leitner progression (zero rainbow clutter).
@immutable
class AppColorTokens extends ThemeExtension<AppColorTokens> {
  const AppColorTokens({
    required this.canvas,
    required this.surfaceLowest,
    required this.surfaceLow,
    required this.surface,
    required this.surfaceHigh,
    required this.outlineVariant,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.accent,
    required this.accentBright,
    required this.accentLip,
    required this.accentBrightLip,
    required this.accentSoft,
    required this.selectedBg,
    required this.janurGold,
    required this.goldLip,
    required this.goldSoft,
    required this.success,
    required this.successBg,
    required this.successLip,
    required this.supportive,
    required this.supportiveBg,
    required this.supportiveLip,
    required this.crimson,
    required this.crimsonLip,
    required this.purple,
    required this.purpleLip,
    required this.addSlot,
    required this.flashcardBorder,
    required this.surfaceLip,
  });

  final Color canvas;
  final Color surfaceLowest;
  final Color surfaceLow;
  final Color surface;
  final Color surfaceHigh;
  final Color outlineVariant;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color accent;
  final Color accentBright;
  final Color accentLip;
  final Color accentBrightLip;
  final Color accentSoft;
  final Color selectedBg;
  final Color janurGold;
  final Color goldLip;
  final Color goldSoft;
  final Color success;
  final Color successBg;
  final Color successLip;
  final Color supportive;
  final Color supportiveBg;
  final Color supportiveLip;
  final Color crimson;
  final Color crimsonLip;
  final Color purple;
  final Color purpleLip;
  final Color addSlot;
  final Color flashcardBorder;
  final Color surfaceLip;

  /// Pure Blue tonal progression across Leitner Boxes 1-5:
  /// Light Sky -> Bright Sky -> Vivid Cobalt -> Royal Blue -> Deep Navy Blue.
  Color boxColor(int box) => switch (box) {
    1 => const Color(0xFF6096FF),
    2 => const Color(0xFF3E7BFA),
    3 => const Color(0xFF2563EB),
    4 => const Color(0xFF1A4BD3),
    _ => const Color(0xFF103399),
  };

  Color boxLip(int box) => switch (box) {
    1 => const Color(0xFF3F76E0),
    2 => const Color(0xFF255ED9),
    3 => const Color(0xFF1A48B8),
    4 => const Color(0xFF11359C),
    _ => const Color(0xFF0A216B),
  };

  Color boxSurface(int box) => switch (box) {
    1 => const Color(0xFFF3F7FF),
    2 => const Color(0xFFECF3FF),
    3 => const Color(0xFFE4EEFF),
    4 => const Color(0xFFDCE8FF),
    _ => const Color(0xFFD2E2FF),
  };

  Color boxForeground(int box) => Colors.white;

  static const light = AppColorTokens(
    canvas: Color(0xFFF7FAFF),
    surfaceLowest: Color(0xFFFFFFFF),
    surfaceLow: Color(0xFFEFF4FF),
    surface: Color(0xFFE3ECFF),
    surfaceHigh: Color(0xFFD4E2FF),
    outlineVariant: Color(0xFFDCE6FA),
    inkPrimary: Color(0xFF0D1B3E),
    inkSecondary: Color(0xFF556789),
    accent: Color(0xFF1D56E8),
    accentBright: Color(0xFF2F6BFF),
    accentLip: Color(0xFF133DA8),
    accentBrightLip: Color(0xFF1B4EC7),
    accentSoft: Color(0xFFEBF2FF),
    selectedBg: Color(0xFFE0EBFF),
    janurGold: Color(0xFF1D56E8),
    goldLip: Color(0xFF133DA8),
    goldSoft: Color(0xFFEBF2FF),
    success: Color(0xFF0E9F6E),
    successBg: Color(0xFFE6F7F1),
    successLip: Color(0xFF097550),
    supportive: Color(0xFF1D56E8),
    supportiveBg: Color(0xFFEBF2FF),
    supportiveLip: Color(0xFF133DA8),
    crimson: Color(0xFFDC2626),
    crimsonLip: Color(0xFFB91C1C),
    purple: Color(0xFF2563EB),
    purpleLip: Color(0xFF1A48B8),
    addSlot: Color(0xFFEFF4FF),
    flashcardBorder: Color(0xFFD5E2FA),
    surfaceLip: Color(0xFFCEDBF5),
  );

  static const dark = AppColorTokens(
    canvas: Color(0xFF0F1524),
    surfaceLowest: Color(0xFF161F33),
    surfaceLow: Color(0xFF1C2740),
    surface: Color(0xFF243252),
    surfaceHigh: Color(0xFF2E3F66),
    outlineVariant: Color(0xFF33456E),
    inkPrimary: Color(0xFFF4F7FF),
    inkSecondary: Color(0xFF9EB0D1),
    accent: Color(0xFF5B8EFF),
    accentBright: Color(0xFF6B9AFF),
    accentLip: Color(0xFF3364D4),
    accentBrightLip: Color(0xFF3E70E0),
    accentSoft: Color(0xFF1C2C4F),
    selectedBg: Color(0xFF223561),
    janurGold: Color(0xFF5B8EFF),
    goldLip: Color(0xFF3364D4),
    goldSoft: Color(0xFF1C2C4F),
    success: Color(0xFF22C58B),
    successBg: Color(0xFF12362B),
    successLip: Color(0xFF159467),
    supportive: Color(0xFF5B8EFF),
    supportiveBg: Color(0xFF1C2C4F),
    supportiveLip: Color(0xFF3364D4),
    crimson: Color(0xFFEF4444),
    crimsonLip: Color(0xFFB91C1C),
    purple: Color(0xFF6B9AFF),
    purpleLip: Color(0xFF3E70E0),
    addSlot: Color(0xFF1C2740),
    flashcardBorder: Color(0xFF2E406B),
    surfaceLip: Color(0xFF0B101C),
  );

  LinearGradient get accentGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentBright, accent],
  );

  @override
  AppColorTokens copyWith() => this;

  @override
  AppColorTokens lerp(ThemeExtension<AppColorTokens>? other, double t) =>
      other is AppColorTokens && t >= 0.5 ? other : this;
}

extension AppThemeAccess on BuildContext {
  AppColorTokens get colors =>
      Theme.of(this).extension<AppColorTokens>() ?? AppColorTokens.light;

  AppElevationTokens get elevations =>
      Theme.of(this).extension<AppElevationTokens>() ??
      AppElevationTokens.light;
}
