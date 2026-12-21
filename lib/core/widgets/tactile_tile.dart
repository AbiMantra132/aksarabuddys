import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_tokens.dart';

export 'glossy_progress_bar.dart';

enum TileFeedback { idle, selected, correct, supportive, dimmed }

/// Tactile 3D interactive option tile with crisp 4dp bottom lip that depresses
/// on tap (80ms press) and supports high-contrast Quizizz/Duolingo feedback.
class TactileTile extends StatefulWidget {
  const TactileTile({
    super.key,
    required this.child,
    this.onTap,
    this.feedback = TileFeedback.idle,
    this.solidColor,
    this.solidLip,
    this.padding = const EdgeInsets.all(AppSpacingTokens.space16),
    this.radius = AppSpacingTokens.radius20,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final TileFeedback feedback;
  final Color? solidColor;
  final Color? solidLip;
  final EdgeInsetsGeometry padding;
  final double radius;
  final String? semanticLabel;

  @override
  State<TactileTile> createState() => _TactileTileState();
}

class _TactileTileState extends State<TactileTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final enabled = widget.onTap != null;
    final hasSolid = widget.solidColor != null && widget.feedback == TileFeedback.idle;
    final bg = switch (widget.feedback) {
      TileFeedback.idle => widget.solidColor ?? c.surfaceLowest,
      TileFeedback.selected => c.selectedBg,
      TileFeedback.correct => c.success,
      TileFeedback.supportive => c.crimson,
      TileFeedback.dimmed => c.surfaceLow,
    };
    final border = switch (widget.feedback) {
      TileFeedback.idle => hasSolid ? widget.solidColor! : c.outlineVariant,
      TileFeedback.selected => c.accent,
      TileFeedback.correct => c.success,
      TileFeedback.supportive => c.crimson,
      TileFeedback.dimmed => c.surface,
    };
    final lip = switch (widget.feedback) {
      TileFeedback.idle => widget.solidLip ?? c.surfaceLip,
      TileFeedback.selected => c.accentLip,
      TileFeedback.correct => c.successLip,
      TileFeedback.supportive => c.crimsonLip,
      TileFeedback.dimmed => c.surface,
    };
    final lipHeight = _pressed && enabled ? 1.5 : 4.0;
    final topShift = _pressed && enabled ? 2.5 : 0.0;

    return Semantics(
      button: enabled,
      selected: widget.feedback == TileFeedback.selected,
      label: widget.semanticLabel,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled
            ? (_) {
                setState(() => _pressed = false);
                HapticFeedback.selectionClick();
                widget.onTap?.call();
              }
            : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 160),
          opacity: widget.feedback == TileFeedback.dimmed ? 0.55 : 1,
          child: AnimatedPadding(
            duration: const Duration(milliseconds: 80),
            padding: EdgeInsets.only(top: topShift),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              constraints: const BoxConstraints(
                minHeight: AppSpacingTokens.minTouchTarget,
              ),
              padding: widget.padding,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(widget.radius),
                border: Border.all(
                  color: border,
                  width: widget.feedback == TileFeedback.selected ? 2 : 1.5,
                ),
                boxShadow: [
                  BoxShadow(color: lip, offset: Offset(0, lipHeight), blurRadius: 0),
                ],
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
