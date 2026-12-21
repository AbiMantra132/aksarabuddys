import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Adaptive horizontal gutter helper obeying Android WindowSizeClass
/// (Compact < 600dp uses 16dp gutter; Medium/Expanded centers max 560dp).
class AdaptiveGutter {
  const AdaptiveGutter._();

  static double horizontalFor(double maxWidth) {
    if (maxWidth >= 600) {
      return ((maxWidth - AppSpacingTokens.maxContentWidth) / 2).clamp(
        AppSpacingTokens.gutterCompact,
        double.infinity,
      );
    }
    return AppSpacingTokens.gutterCompact;
  }
}

/// Clean unboxed segmented pill bar directly on the canvas (no card wrapper).
class ModeSegmentBar extends StatelessWidget {
  const ModeSegmentBar({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.icons,
  });

  final List<String> labels;
  final List<IconData>? icons;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.all(AppSpacingTokens.space4),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacingTokens.space4),
            Expanded(
              child: Semantics(
                button: true,
                selected: selectedIndex == i,
                label: labels[i],
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radius12,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => onSelected(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      constraints: const BoxConstraints(
                        minHeight: AppSpacingTokens.minTouchTarget - 4,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacingTokens.space8,
                      ),
                      decoration: BoxDecoration(
                        color: selectedIndex == i
                            ? c.surfaceLowest
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          AppSpacingTokens.radius12,
                        ),
                        boxShadow: selectedIndex == i
                            ? context.elevations.elevationRaised
                            : context.elevations.elevationFlat,
                      ),
                      alignment: Alignment.center,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (icons != null) ...[
                              Icon(
                                icons![i],
                                size: 17,
                                color: selectedIndex == i
                                    ? c.accent
                                    : c.inkSecondary,
                              ),
                              const SizedBox(width: AppSpacingTokens.space4),
                            ],
                            Text(
                              labels[i],
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: selectedIndex == i
                                    ? c.accent
                                    : c.inkSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
