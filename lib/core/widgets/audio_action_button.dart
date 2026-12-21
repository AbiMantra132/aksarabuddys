import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_tokens.dart';

/// Circular 48x48dp blue audio pronunciation button with animated ripple rings.
class AudioActionButton extends StatefulWidget {
  const AudioActionButton({
    super.key,
    required this.tooltip,
    required this.onPressed,
    this.inverted = false,
    this.solidBlue = false,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final bool inverted;
  final bool solidBlue;

  @override
  State<AudioActionButton> createState() => _AudioActionButtonState();
}

class _AudioActionButtonState extends State<AudioActionButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ripple;

  @override
  void initState() {
    super.initState();
    _ripple = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
  }

  @override
  void dispose() {
    _ripple.dispose();
    super.dispose();
  }

  void _handleTap() {
    HapticFeedback.lightImpact();
    _ripple.forward(from: 0);
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final bg = widget.solidBlue
        ? c.accent
        : widget.inverted
        ? Colors.white.withValues(alpha: 0.22)
        : c.accentSoft;
    final fg = (widget.solidBlue || widget.inverted) ? Colors.white : c.accent;

    return Semantics(
      button: true,
      label: widget.tooltip,
      child: Tooltip(
        message: widget.tooltip,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            AnimatedBuilder(
              animation: _ripple,
              builder: (context, _) {
                if (_ripple.value == 0 || _ripple.value == 1) {
                  return const SizedBox.shrink();
                }
                return IgnorePointer(
                  child: Transform.scale(
                    scale: 1.0 + (_ripple.value * 0.65),
                    child: Container(
                      width: AppSpacingTokens.minTouchTarget,
                      height: AppSpacingTokens.minTouchTarget,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: c.accent.withValues(alpha: 1 - _ripple.value),
                          width: 2.5,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            Material(
              color: bg,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: _handleTap,
                child: SizedBox(
                  width: AppSpacingTokens.minTouchTarget,
                  height: AppSpacingTokens.minTouchTarget,
                  child: Icon(Icons.volume_up_rounded, size: 22, color: fg),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
