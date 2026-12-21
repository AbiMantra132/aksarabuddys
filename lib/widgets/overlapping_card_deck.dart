import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/balinese_text.dart';
import '../models/aksara_card.dart';
import '../models/leitner_stage.dart';

/// Clean pure-white Aksara card with balanced text hierarchy, clear Indonesian
/// status pill, and consistent typography scale across the app.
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

  String _reviewLabel() {
    final diff = nextReviewDate.difference(today).inDays;
    if (diff <= 0) return 'Siap dipelajari';
    if (diff == 1) return 'Ulang besok';
    return 'Ulang ${DateFormat('d MMM', 'id_ID').format(nextReviewDate)}';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = Theme.of(context).textTheme;
    final tone = c.boxColor(box);
    final stage = LeitnerStage.forBox(box);

    return Padding(
      padding: EdgeInsets.only(
        bottom: isLast ? 0 : AppSpacingTokens.space12 - 2,
      ),
      child: Semantics(
        button: true,
        label: '${card.latin}, ${stage.title}, ${_reviewLabel()}',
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
                    width: 56,
                    height: 56,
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
                          style: t.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          card.childFriendlyExample,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: t.bodySmall,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacingTokens.space8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: c.surfaceLow,
                            borderRadius: BorderRadius.circular(
                              AppSpacingTokens.radiusFull,
                            ),
                          ),
                          child: Text(
                            '${stage.title} · ${_reviewLabel()}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: tone,
                            ),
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
