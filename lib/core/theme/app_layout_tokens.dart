import 'package:flutter/material.dart';

/// Strict 8dp spatial & corner radius tokens matching reference geometry.
@immutable
class AppSpacingTokens extends ThemeExtension<AppSpacingTokens> {
  const AppSpacingTokens();

  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;

  static const double radius12 = 12;
  static const double radius16 = 16;
  static const double radius20 = 20;
  static const double radius24 = 24;
  static const double radius28 = 28;
  static const double radiusFull = 999;

  static const double gutterCompact = 16;
  static const double maxContentWidth = 560;
  static const double minTouchTarget = 48;

  @override
  AppSpacingTokens copyWith() => this;

  @override
  AppSpacingTokens lerp(ThemeExtension<AppSpacingTokens>? other, double t) =>
      this;
}

/// Strictly bounded to 3 named elevation tokens across the entire app.
@immutable
class AppElevationTokens extends ThemeExtension<AppElevationTokens> {
  const AppElevationTokens({
    required this.elevationFlat,
    required this.elevationRaised,
    required this.elevationModal,
  });

  final List<BoxShadow> elevationFlat;
  final List<BoxShadow> elevationRaised;
  final List<BoxShadow> elevationModal;

  static const light = AppElevationTokens(
    elevationFlat: [],
    elevationRaised: [
      BoxShadow(color: Color(0x163855E5), blurRadius: 16, offset: Offset(0, 6)),
    ],
    elevationModal: [
      BoxShadow(color: Color(0x24141826), blurRadius: 24, offset: Offset(0, 12)),
    ],
  );

  static const dark = AppElevationTokens(
    elevationFlat: [],
    elevationRaised: [
      BoxShadow(color: Color(0x33000000), blurRadius: 16, offset: Offset(0, 6)),
    ],
    elevationModal: [
      BoxShadow(color: Color(0x4D000000), blurRadius: 24, offset: Offset(0, 12)),
    ],
  );

  @override
  AppElevationTokens copyWith() => this;

  @override
  AppElevationTokens lerp(ThemeExtension<AppElevationTokens>? other, double t) =>
      other is AppElevationTokens && t >= 0.5 ? other : this;
}
