import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../widgets/aksara_micro_visuals.dart';

/// Custom-coded animated orbital Balinese glyph stage for the Cobalt welcome screen.
class LandingMascotStage extends StatelessWidget {
  const LandingMascotStage({super.key, required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AksaraOrbitalVisual(
        glyph: 'ᬳ',
        size: compact ? 186 : 224,
        inverted: true,
      ),
    );
  }
}

/// Full-pill CTA button for the Royal Cobalt Splash / Landing screen.
class SplashPillButton extends StatelessWidget {
  const SplashPillButton({
    super.key,
    required this.label,
    required this.outlined,
    required this.onPressed,
  });

  final String label;
  final bool outlined;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SizedBox(
      height: 54,
      child: outlined
          ? OutlinedButton(
              onPressed: onPressed == null
                  ? null
                  : () {
                      HapticFeedback.selectionClick();
                      onPressed!();
                    },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white, width: 1.8),
                shape: const StadiumBorder(),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            )
          : FilledButton(
              onPressed: onPressed == null
                  ? null
                  : () {
                      HapticFeedback.mediumImpact();
                      onPressed!();
                    },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: c.accent,
                shape: const StadiumBorder(),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
    );
  }
}
