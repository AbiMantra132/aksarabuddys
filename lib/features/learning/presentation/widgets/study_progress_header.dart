import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_tile.dart';

class StudyProgressHeader extends StatelessWidget {
  const StudyProgressHeader({
    super.key,
    required this.day,
    required this.simulated,
    required this.dueCount,
    required this.masteryRatio,
    required this.caption,
  });

  final DateTime day;
  final bool simulated;
  final int dueCount;
  final double masteryRatio;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final date = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(day);
    final percent = (masteryRatio * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    simulated ? 'Simulasi · $date' : date,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: c.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    dueCount > 0
                        ? 'Yuk, Belajar Aksara!'
                        : 'Latihan Hari Ini Selesai!',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacingTokens.space8),
            Semantics(
              liveRegion: true,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacingTokens.space12,
                  vertical: AppSpacingTokens.space4 + 2,
                ),
                decoration: BoxDecoration(
                  color: dueCount > 0 ? c.accentBright : c.accentSoft,
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radiusFull,
                  ),
                ),
                child: Text(
                  dueCount > 0 ? 'Sisa $dueCount kartu' : 'Selesai',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: dueCount > 0 ? Colors.white : c.accent,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacingTokens.space12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progres Hafalan',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: c.inkPrimary,
              ),
            ),
            Text(
              '$percent%',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: c.accent,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacingTokens.space4 + 2),
        GlossyProgressBar(value: masteryRatio, height: 12),
        const SizedBox(height: AppSpacingTokens.space4),
        Text(caption, style: TextStyle(fontSize: 12, color: c.inkSecondary)),
      ],
    );
  }
}
