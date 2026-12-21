import 'package:flutter/material.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/tactile_button.dart';
import '../models/aksara_card.dart';
import '../models/aksara_category.dart';
import '../services/card_validator.dart';
import 'card_form_preview.dart';

/// Stateless form body for creating or editing an AksaraCard entry.
class CardFormFields extends StatelessWidget {
  const CardFormFields({
    super.key,
    required this.formKey,
    required this.glyph,
    required this.latin,
    required this.word,
    required this.translit,
    required this.meaning,
    required this.emoji,
    required this.usageNote,
    required this.category,
    required this.onCategoryChanged,
    required this.existingCards,
    required this.editingLatin,
    required this.isEditing,
    required this.saving,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController glyph;
  final TextEditingController latin;
  final TextEditingController word;
  final TextEditingController translit;
  final TextEditingController meaning;
  final TextEditingController emoji;
  final TextEditingController usageNote;
  final AksaraCategory category;
  final ValueChanged<AksaraCategory> onCategoryChanged;
  final List<AksaraCard> existingCards;
  final String? editingLatin;
  final bool isEditing;
  final bool saving;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardFormPreview(
            glyph: glyph.text,
            latin: latin.text,
            word: word.text,
            meaning: meaning.text,
            emoji: emoji.text,
          ),
          const SizedBox(height: AppSpacingTokens.space16),
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacingTokens.space12),
            child: DropdownButtonFormField<AksaraCategory>(
              initialValue: category,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'Kategori Aksara',
                filled: true,
                fillColor: c.surfaceLowest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
                  borderSide: BorderSide(color: c.outlineVariant),
                ),
              ),
              items: [
                for (final item in AksaraCategory.values)
                  DropdownMenuItem(value: item, child: Text(item.label)),
              ],
              onChanged: (value) {
                if (value != null) onCategoryChanged(value);
              },
            ),
          ),
          CardInputField(
            controller: glyph,
            label: 'Huruf Aksara Bali',
            hint: 'Contoh: ᬳ atau ◌ᬶ',
            validator: AksaraCardValidator.validateGlyph,
          ),
          CardInputField(
            controller: latin,
            label: 'Nama Latin',
            hint: 'Contoh: Ha, Ulu, atau Gantungan Ha',
            validator: (v) => AksaraCardValidator.validateLatin(
              v,
              existingCards: existingCards,
              editingLatin: editingLatin,
            ),
          ),
          CardInputField(
            controller: word,
            label: 'Contoh Kata (Aksara Bali)',
            hint: 'Contoh: ᬳᬭᬶ',
            validator: AksaraCardValidator.validateWord,
          ),
          CardInputField(
            controller: translit,
            label: 'Cara Baca Contoh Kata',
            hint: 'Contoh: Hari',
            validator: AksaraCardValidator.validateTransliteration,
          ),
          CardInputField(
            controller: meaning,
            label: 'Arti Bahasa Indonesia',
            hint: 'Contoh: Matahari',
            validator: AksaraCardValidator.validateMeaning,
          ),
          CardInputField(
            controller: usageNote,
            label: 'Catatan Cara Pakai (Opsional)',
            hint: 'Contoh: Dipasang di atas aksara untuk bunyi "i"',
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: AppSpacingTokens.space12),
          TactileButton(
            label: saving
                ? 'Menyimpan...'
                : isEditing
                ? 'Simpan Perubahan'
                : 'Simpan Kartu',
            icon: Icons.check_rounded,
            onPressed: saving ? null : onSubmit,
          ),
        ],
      ),
    );
  }
}
