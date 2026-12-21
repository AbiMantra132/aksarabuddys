import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Protects Balinese Unicode diacritics (pengangge suara & gantungan in
/// U+1B00-U+1B7F) from vertical clipping under HarfBuzz/Impeller by enforcing
/// >= 1.8 line-height, full ascent/descent behavior, Clip.none, and TalkBack
/// Latin semantics.
class BalineseText extends StatelessWidget {
  const BalineseText(
    this.script, {
    super.key,
    required this.size,
    this.color,
    this.semanticLabel,
    this.textAlign = TextAlign.center,
    this.scaleDown = false,
  });

  final String script;
  final double size;
  final Color? color;
  final String? semanticLabel;
  final TextAlign textAlign;
  final bool scaleDown;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      script,
      textAlign: textAlign,
      semanticsLabel: semanticLabel,
      // Pengangge (ulu, pepet, suku) and gantungan stack vertically; height
      // >= 1.8 prevents vertical clipping across Android renderers.
      textHeightBehavior: const TextHeightBehavior(
        applyHeightToFirstAscent: true,
        applyHeightToLastDescent: true,
      ),
      style: TextStyle(
        fontFamily: 'Noto Sans Balinese',
        fontSize: size,
        height: 1.9,
        color: color ?? context.colors.inkPrimary,
      ),
    );

    final content = scaleDown
        ? FittedBox(
            fit: BoxFit.scaleDown,
            clipBehavior: Clip.none,
            child: text,
          )
        : text;

    return Container(clipBehavior: Clip.none, child: content);
  }
}
