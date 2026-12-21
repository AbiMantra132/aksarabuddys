import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/balinese_text.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../models/aksara_card.dart';

/// Child-friendly modal detail sheet connecting the Balinese glyph to an
/// emoji visual, syllable breakdown, pronunciation audio, and CRUD actions.
class AksaraDetailSheet extends StatelessWidget {
  const AksaraDetailSheet({
    super.key,
    required this.card,
    required this.onAudio,
    this.onEdit,
    this.onDelete,
  });

  final AksaraCard card;
  final VoidCallback onAudio;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacingTokens.space24,
          AppSpacingTokens.space12,
          AppSpacingTokens.space24,
          AppSpacingTokens.space24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: c.outlineVariant,
                borderRadius: BorderRadius.circular(
                  AppSpacingTokens.radiusFull,
                ),
              ),
            ),
            const SizedBox(height: AppSpacingTokens.space16),
            Text(
              card.category.label.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
                color: c.accent,
              ),
            ),
            const SizedBox(height: AppSpacingTokens.space4),
            BalineseText(
              card.glyph,
              size: 64,
              color: c.accent,
              semanticLabel: card.latin,
              scaleDown: true,
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                card.latin,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            if (card.usageNote.isNotEmpty) ...[
              const SizedBox(height: AppSpacingTokens.space4),
              Text(
                card.usageNote,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: c.inkSecondary,
                ),
              ),
            ],
            const Divider(),
            BalineseText(
              card.word,
              size: 28,
              color: c.inkPrimary,
              semanticLabel: card.transliteration,
            ),
            Text(
              card.childFriendlyExample,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: c.inkSecondary,
              ),
            ),
            const SizedBox(height: AppSpacingTokens.space20),
            TactileButton(
              label: 'Dengarkan "${card.latin}"',
              icon: Icons.volume_up_rounded,
              onPressed: onAudio,
            ),
            if (onEdit != null || onDelete != null) ...[
              const SizedBox(height: AppSpacingTokens.space12),
              Row(
                children: [
                  if (onEdit != null)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onEdit,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 48),
                          foregroundColor: c.accent,
                          side: BorderSide(color: c.outlineVariant),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacingTokens.radius16,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.edit_rounded, size: 18),
                        label: const Text('Ubah'),
                      ),
                    ),
                  if (onEdit != null && onDelete != null)
                    const SizedBox(width: AppSpacingTokens.space12),
                  if (onDelete != null)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onDelete,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 48),
                          foregroundColor: c.supportive,
                          side: BorderSide(
                            color: c.supportive.withValues(alpha: 0.45),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacingTokens.radius16,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.delete_outline_rounded, size: 18),
                        label: const Text('Hapus'),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
