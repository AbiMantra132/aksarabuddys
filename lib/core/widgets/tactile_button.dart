import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_tokens.dart';

export 'audio_action_button.dart';

/// Full-pill (999dp) tactile CTA button with 4dp darker bottom lip (80ms press
/// depress) enforcing >= 48dp touch targets and native Android haptics.
class TactileButton extends StatefulWidget {
  const TactileButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.secondary = false,
    this.supportive = false,
    this.danger = false,
    this.success = false,
    this.subtitle,
    this.semanticLabel,
  });

  final String label;
  final String? subtitle;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool secondary;
  final bool supportive;
  final bool danger;
  final bool success;
  final String? semanticLabel;

  @override
  State<TactileButton> createState() => _TactileButtonState();
}

class _TactileButtonState extends State<TactileButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final enabled = widget.onPressed != null;
    final bg = !enabled
        ? c.surface
        : widget.secondary
        ? c.surfaceLowest
        : widget.danger
        ? c.crimson
        : widget.success
        ? c.success
        : widget.supportive
        ? c.supportive
        : c.accent;
    final lip = !enabled
        ? c.outlineVariant
        : widget.secondary
        ? c.surfaceLip
        : widget.danger
        ? c.crimsonLip
        : widget.success
        ? c.successLip
        : widget.supportive
        ? c.supportiveLip
        : c.accentLip;
    final fg = !enabled
        ? c.inkSecondary
        : widget.secondary
        ? c.inkPrimary
        : Colors.white;
    final lipHeight = _pressed && enabled ? 2.0 : 4.0;
    final topShift = _pressed && enabled ? 2.0 : 0.0;

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.semanticLabel ?? widget.label,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled
            ? (_) {
                setState(() => _pressed = false);
                HapticFeedback.selectionClick();
                widget.onPressed?.call();
              }
            : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        child: SizedBox(
          height:
              widget.subtitle != null ? 60 : AppSpacingTokens.minTouchTarget + 8,
          child: AnimatedPadding(
            duration: const Duration(milliseconds: 80),
            padding: EdgeInsets.only(top: topShift),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 80),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacingTokens.space16,
              ),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull),
                border: widget.secondary
                    ? Border.all(color: c.outlineVariant, width: 1.5)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: lip,
                    offset: Offset(0, lipHeight),
                    blurRadius: 0,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.icon != null) ...[
                          Icon(widget.icon, size: 19, color: fg),
                          const SizedBox(width: AppSpacingTokens.space8),
                        ],
                        Text(
                          widget.label,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: fg,
                          ),
                        ),
                      ],
                    ),
                    if (widget.subtitle != null)
                      Text(
                        widget.subtitle!,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: fg.withValues(alpha: 0.9),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
