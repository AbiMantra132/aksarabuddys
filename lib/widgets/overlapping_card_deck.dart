import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/balinese_text.dart';
import '../models/aksara_card.dart';

/// Minimalist Blue & White typographic Aksara card with soft blue glyph tile,
/// clear Latin hierarchy, and tonal blue Leitner status (zero rainbow clutter).
class OverlappingDeckCard extends StatelessWidget {
  const OverlappingDeckCard({
    super.key,
    required this.card,
    required this.index,
    required this.box,
    required this.nextReviewDate,
    required this.today,
    required this.isLast,
    required this.onTap,
    required this.onAudio,
    required this.onEdit,
  });

  final AksaraCard card;
  final int index;
  final int box;
  final DateTime nextReviewDate;
  final DateTime today;
  final bool isLast;
  final VoidCallback onTap;
  final VoidCallback onAudio;
  final VoidCallback onEdit;

  String _dueLabel() {
    final diff = nextReviewDate.difference(today).inDays;
    if (diff <= 0) return 'Hari ini';
    if (diff == 1) return 'Besok';
    return DateFormat('d MMM', 'id_ID').format(nextReviewDate);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final tone = c.boxColor(box);

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacingTokens.space12 - 2),
      child: Semantics(
        button: true,
        label: '${card.latin}, Kotak $box, jatuh tempo ${_dueLabel()}',
        child: Material(
          color: c.surfaceLowest,
          borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              onTap();
            },
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacingTokens.space12 + 2,
                AppSpacingTokens.space12,
                AppSpacingTokens.space8,
                AppSpacingTokens.space12,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacingTokens.radius20),
                border: Border.all(color: c.outlineVariant, width: 1.2),
              ),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: c.boxSurface(box),
                      borderRadius: BorderRadius.circular(
                        AppSpacingTokens.radius16,
                      ),
                    ),
                    child: BalineseText(
                      card.glyph,
                      size: 28,
                      color: tone,
                      semanticLabel: card.latin,
                      scaleDown: true,
                    ),
                  ),
                  const SizedBox(width: AppSpacingTokens.space12 + 2),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card.latin,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                            color: c.inkPrimary,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          card.childFriendlyExample,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: c.inkSecondary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Kotak $box · ${_dueLabel()}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: tone,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Dengarkan ${card.latin}',
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      onAudio();
                    },
                    icon: Icon(
                      Icons.volume_up_rounded,
                      color: c.accent,
                      size: 21,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Ubah ${card.latin}',
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      onEdit();
                    },
                    icon: Icon(
                      Icons.edit_outlined,
                      color: c.inkSecondary,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
