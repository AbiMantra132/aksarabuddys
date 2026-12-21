import 'package:flutter/material.dart';

import 'app_tokens.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData light() => _build(
    brightness: Brightness.light,
    tokens: AppColorTokens.light,
    elevations: AppElevationTokens.light,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    tokens: AppColorTokens.dark,
    elevations: AppElevationTokens.dark,
  );

  static ThemeData _build({
    required Brightness brightness,
    required AppColorTokens tokens,
    required AppElevationTokens elevations,
  }) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: 'Plus Jakarta Sans',
      scaffoldBackgroundColor: tokens.canvas,
      appBarTheme: AppBarTheme(
        backgroundColor: tokens.canvas,
        foregroundColor: tokens.inkPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: tokens.inkPrimary,
          letterSpacing: -0.4,
        ),
        iconTheme: IconThemeData(color: tokens.inkPrimary),
      ),
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: tokens.accent,
        onPrimary: Colors.white,
        secondary: tokens.janurGold,
        onSecondary: tokens.inkPrimary,
        error: tokens.crimson,
        onError: Colors.white,
        surface: tokens.surfaceLowest,
        onSurface: tokens.inkPrimary,
        surfaceContainerLowest: tokens.surfaceLowest,
        surfaceContainerLow: tokens.surfaceLow,
        surfaceContainer: tokens.surface,
        surfaceContainerHigh: tokens.surfaceHigh,
        outlineVariant: tokens.outlineVariant,
      ),
      dividerTheme: DividerThemeData(
        color: tokens.outlineVariant,
        thickness: 1,
        space: AppSpacingTokens.space20,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: tokens.inkSecondary,
          minimumSize: const Size(
            AppSpacingTokens.minTouchTarget,
            AppSpacingTokens.minTouchTarget,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius12),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Plus Jakarta Sans',
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: tokens.surfaceLowest,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: tokens.inkPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacingTokens.radius12),
        ),
        contentTextStyle: TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          color: tokens.surfaceLowest,
          fontWeight: FontWeight.w600,
        ),
      ),
      extensions: [tokens, const AppSpacingTokens(), elevations],
    );

    return base.copyWith(
      textTheme: base.textTheme
          .apply(bodyColor: tokens.inkPrimary, displayColor: tokens.inkPrimary)
          .copyWith(
            headlineMedium: base.textTheme.headlineMedium?.copyWith(
              color: tokens.inkPrimary,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
            headlineSmall: base.textTheme.headlineSmall?.copyWith(
              color: tokens.inkPrimary,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
            titleLarge: base.textTheme.titleLarge?.copyWith(
              color: tokens.inkPrimary,
              fontWeight: FontWeight.w800,
            ),
            titleMedium: base.textTheme.titleMedium?.copyWith(
              color: tokens.inkPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
    );
  }
}
