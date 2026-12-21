import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/balinese_text.dart';

/// Live Balinese glyph preview strip for the Create/Edit AksaraCard form.
class CardFormPreview extends StatelessWidget {
  const CardFormPreview({
    super.key,
    required this.glyph,
    required this.latin,
    required this.word,
    required this.meaning,
    required this.emoji,
  });

  final String glyph;
  final String latin;
  final String word;
  final String meaning;
  final String emoji;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final shownGlyph = glyph.trim().isEmpty ? 'ᬳ' : glyph.trim();
    final shownLatin = latin.trim().isEmpty ? 'Nama Latin' : latin.trim();
    final shownSub = meaning.trim().isEmpty
        ? 'Pratinjau kartu aksara'
        : 'Arti contoh kata: ${meaning.trim()}';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacingTokens.space20,
        vertical: AppSpacingTokens.space12,
      ),
      decoration: BoxDecoration(
        color: c.accentSoft,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
      ),
      child: Row(
        children: [
          BalineseText(
            shownGlyph,
            size: 46,
            color: c.accent,
            semanticLabel: shownLatin,
          ),
          const SizedBox(width: AppSpacingTokens.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shownLatin,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 2),
                Text(
                  shownSub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, color: c.inkSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Validated styled input field for the Create/Edit AksaraCard form.
class CardInputField extends StatelessWidget {
  const CardInputField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.validator,
    this.textInputAction = TextInputAction.next,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final FormFieldValidator<String>? validator;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacingTokens.space12),
      child: TextFormField(
        controller: controller,
        validator: validator,
        textInputAction: textInputAction,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: c.surfaceLowest,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
            borderSide: BorderSide(color: c.outlineVariant),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
            borderSide: BorderSide(color: c.outlineVariant),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
            borderSide: BorderSide(color: c.accent, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
            borderSide: BorderSide(color: c.crimson, width: 1.8),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
            borderSide: BorderSide(color: c.crimson, width: 2),
          ),
          errorStyle: TextStyle(
            color: c.crimson,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
