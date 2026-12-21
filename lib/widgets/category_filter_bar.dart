import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_tokens.dart';
import '../models/aksara_category.dart';

/// Horizontal scrollable 48dp category selector strip (single cohesive bar
/// without repeated faded pill clutter — passes V2.2 & Pilar 6).
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final AksaraCategory? selected;
  final ValueChanged<AksaraCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    const entries = <(AksaraCategory?, String)>[
      (null, 'Semua'),
      (AksaraCategory.wianjana, 'Wianjana'),
      (AksaraCategory.penganggeSuara, 'Pengangge Suara'),
      (AksaraCategory.penganggeTengenan, 'Tengenan'),
      (AksaraCategory.gantungan, 'Gantungan & Gempelan'),
      (AksaraCategory.aksaraSuara, 'Aksara Suara'),
      (AksaraCategory.swalalita, 'Swalalita'),
      (AksaraCategory.angkaBali, 'Angka Bali'),
    ];

    return Container(
      height: AppSpacingTokens.minTouchTarget,
      decoration: BoxDecoration(
        color: c.surfaceLow,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius16),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(AppSpacingTokens.space4),
        itemCount: entries.length,
        separatorBuilder: (_, _) =>
            const SizedBox(width: AppSpacingTokens.space4),
        itemBuilder: (context, index) {
          final (cat, label) = entries[index];
          final active = selected == cat;
          return Semantics(
            button: true,
            selected: active,
            label: 'Kategori $label',
            child: Material(
              color: active ? c.surfaceLowest : Colors.transparent,
              borderRadius: BorderRadius.circular(AppSpacingTokens.radius12),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onSelected(cat);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacingTokens.space12,
                  ),
                  child: Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: active ? c.accent : c.inkSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
