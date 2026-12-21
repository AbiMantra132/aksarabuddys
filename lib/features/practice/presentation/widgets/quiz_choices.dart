import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../core/widgets/tactile_tile.dart';
import '../../domain/quiz_state.dart';

/// Wayground / Quizizz style vertical 1-2-3-4 option stack with strictly
/// centered option text, staggered entrance, correct pop, and wrong shake.
class QuizChoicesList extends StatelessWidget {
  const QuizChoicesList({
    super.key,
    required this.item,
    required this.feedbackFor,
    required this.onSelect,
  });

  final QuizItem item;
  final TileFeedback Function(String) feedbackFor;
  final ValueChanged<String>? onSelect;

  static const _badgeTones = [
    Color(0xFF6096FF),
    Color(0xFF3E7BFA),
    Color(0xFF1D56E8),
    Color(0xFF103399),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var i = 0; i < item.choices.length; i++) ...[
        if (i > 0) const SizedBox(height: AppSpacingTokens.space12),
        _WaygroundOptionTile(
          key: ValueKey('${item.id}_opt_$i'),
          order: i + 1,
          badgeTone: _badgeTones[i % _badgeTones.length],
          choice: item.choices[i],
          isBalinese: item.choicesAreBalinese,
          feedback: feedbackFor(item.choices[i]),
          onTap: onSelect == null ? null : () => onSelect!(item.choices[i]),
        ),
      ],
    ],
  );
}

class _WaygroundOptionTile extends StatefulWidget {
  const _WaygroundOptionTile({
    super.key,
    required this.order,
    required this.badgeTone,
    required this.choice,
    required this.isBalinese,
    required this.feedback,
    required this.onTap,
  });

  final int order;
  final Color badgeTone;
  final String choice;
  final bool isBalinese;
  final TileFeedback feedback;
  final VoidCallback? onTap;

  @override
  State<_WaygroundOptionTile> createState() => _WaygroundOptionTileState();
}

class _WaygroundOptionTileState extends State<_WaygroundOptionTile>
    with TickerProviderStateMixin {
  late final AnimationController _enterCtrl;
  late final AnimationController _reactCtrl;

  @override
  void initState() {
    super.initState();
    _enterCtrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 240 + widget.order * 55),
    )..forward();
    _reactCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
  }

  @override
  void didUpdateWidget(covariant _WaygroundOptionTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.feedback != widget.feedback &&
        (widget.feedback == TileFeedback.supportive ||
            widget.feedback == TileFeedback.correct)) {
      _reactCtrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _enterCtrl.dispose();
    _reactCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduced = MediaQuery.disableAnimationsOf(context);
    final colored =
        widget.feedback == TileFeedback.correct ||
        widget.feedback == TileFeedback.supportive;
    final fg = colored ? Colors.white : c.inkPrimary;
    final dimmed = widget.feedback == TileFeedback.dimmed;

    return AnimatedBuilder(
      animation: Listenable.merge([_enterCtrl, _reactCtrl]),
      builder: (context, child) {
        final enter = reduced
            ? 1.0
            : Curves.easeOutCubic.transform(_enterCtrl.value);
        final react = reduced ? 0.0 : _reactCtrl.value;
        final shakeX = widget.feedback == TileFeedback.supportive
            ? math.sin(react * math.pi * 4) * (1 - react) * 10
            : 0.0;
        final pop = widget.feedback == TileFeedback.correct
            ? 1.0 + math.sin(react * math.pi) * 0.032
            : (dimmed ? 0.985 : 1.0);
        return Opacity(
          opacity: enter.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(shakeX, (1 - enter) * 16),
            child: Transform.scale(scale: pop, child: child),
          ),
        );
      },
      child: TactileTile(
        feedback: widget.feedback,
        radius: AppSpacingTokens.radius20,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacingTokens.space16,
          vertical: AppSpacingTokens.space12 + 2,
        ),
        semanticLabel: 'Pilihan ${widget.order}: ${widget.choice}',
        onTap: widget.onTap,
        child: SizedBox(
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                left: 0,
                child: Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colored
                        ? Colors.white.withValues(alpha: 0.22)
                        : widget.badgeTone.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSpacingTokens.radius12),
                  ),
                  child: Text(
                    '${widget.order}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: colored ? Colors.white : widget.badgeTone,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 42),
                child: widget.isBalinese
                    ? BalineseText(widget.choice, size: 28, color: fg, scaleDown: true)
                    : Text(
                        widget.choice,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: fg, height: 1.25),
                      ),
              ),
              if (widget.feedback == TileFeedback.correct)
                const Positioned(right: 0, child: Icon(Icons.check_circle_rounded, color: Colors.white, size: 24))
              else if (widget.feedback == TileFeedback.supportive)
                const Positioned(right: 0, child: Icon(Icons.cancel_rounded, color: Colors.white, size: 24)),
            ],
          ),
        ),
      ),
    );
  }
}
