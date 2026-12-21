import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_tokens.dart';
import '../models/leitner_stage.dart';

/// Typography-first Blue & White Bento Grid for the 5 Leitner boxes + Tambah
/// Kartu with clear, consistent copywriting and zero overflow on narrow screens.
class BerandaBentoGrid extends StatelessWidget {
  const BerandaBentoGrid({
    super.key,
    required this.counts,
    required this.onTapBox,
    required this.onAddCard,
  });

  final List<int> counts;
  final ValueChanged<int> onTapBox;
  final VoidCallback onAddCard;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: AppSpacingTokens.space12,
      crossAxisSpacing: AppSpacingTokens.space12,
      childAspectRatio: 1.44,
      children: [
        for (final stage in LeitnerStage.all)
          _StageBentoTile(
            stage: stage,
            count: counts[stage.box - 1],
            tone: c.boxColor(stage.box),
            onTap: () => onTapBox(stage.box),
          ),
        _AddCardBentoTile(onTap: onAddCard),
      ],
    );
  }
}

class _StageBentoTile extends StatelessWidget {
  const _StageBentoTile({
    required this.stage,
    required this.count,
    required this.tone,
    required this.onTap,
  });

  final LeitnerStage stage;
  final int count;
  final Color tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: '${stage.title}, $count aksara, ulang ${stage.intervalDays} hari',
      child: Material(
        color: c.surfaceLowest,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Container(
            padding: const EdgeInsets.all(AppSpacingTokens.space16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
              border: Border.all(color: c.outlineVariant, width: 1.2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        stage.shortLabel.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 0.6, color: tone),
                      ),
                    ),
                    Text(
                      '${stage.intervalDays} hr',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: c.inkSecondary),
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$count',
                      style: TextStyle(fontSize: 28, height: 1.0, fontWeight: FontWeight.w800, color: count > 0 ? c.inkPrimary : c.inkSecondary, letterSpacing: -0.8),
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        'aksara',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.inkSecondary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  stage.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: c.inkPrimary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddCardBentoTile extends StatelessWidget {
  const _AddCardBentoTile({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: 'Tambah kartu aksara buatan sendiri',
      child: Material(
        color: c.accentSoft,
        borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            onTap();
          },
          child: Container(
            padding: const EdgeInsets.all(AppSpacingTokens.space16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacingTokens.radius24),
              border: Border.all(color: c.accent.withValues(alpha: 0.25), width: 1.2),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
                    child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
                  ),
                  const SizedBox(height: 6),
                  Text('Tambah Kartu', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: c.accent)),
                  const SizedBox(height: 2),
                  Text('Buat catatan sendiri', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: c.inkSecondary)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
