import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Pure crisp white (#FFFFFF) canvas matching the high-contrast color-blocked
/// reference design so solid Royal Blue, Sunny Yellow, Orange, Purple, and
/// Emerald cards pop cleanly without muddy washes.
class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(color: context.colors.canvas, child: child);
  }
}
