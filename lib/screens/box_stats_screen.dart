import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/state_views.dart';
import '../core/widgets/window_shell.dart';
import '../services/leitner_service.dart';
import '../widgets/box_stat_row.dart';
import '../widgets/stats_mastery_banner.dart';
import '../widgets/vertical_box_chart.dart';

/// Unified Playful 3D Bento Statistics screen mirroring Beranda's exact
/// color saturation, chunky glossy progress bars, capsule chart, and 5-Stage
/// Leitner Mastery Ladder (Tahap 1 Baru Kenal -> Tahap 5 Mahir Aksara).
class BoxStatsScreen extends StatelessWidget {
  const BoxStatsScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final service = context.watch<LeitnerService>();
    final c = context.colors;
    final day = service.today;
    final total = service.cards.length;
    final dueCount = service.dueOn(day).length;
    final counts = service.countsOn(day);
    final mastered = counts.last;
    final learned = total - counts.first;
    final streakDays = 1 + (learned ~/ 3);
    final masteryRatio = service.masteryRatioOn(day);
    final masteryPct = (masteryRatio * 100).round();

    return Scaffold(
      backgroundColor: c.canvas,
      appBar: AppBar(
        automaticallyImplyLeading: showBack,
        title: const Text('Statistik 5 Kotak Leitner'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacingTokens.space16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacingTokens.space12,
                  vertical: AppSpacingTokens.space4 + 1,
                ),
                decoration: BoxDecoration(
                  color: c.accentSoft,
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radiusFull,
                  ),
                ),
                child: Text(
                  'HARI KE-$streakDays',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    color: c.accent,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final gutter = AdaptiveGutter.horizontalFor(constraints.maxWidth);
          if (service.lastError != null) {
            return Padding(
              padding: EdgeInsets.all(gutter),
              child: StateErrorView(
                message: service.lastError!,
                onRetry: service.clearError,
              ),
            );
          }
          if (total == 0) {
            return Padding(
              padding: EdgeInsets.all(gutter),
              child: StateEmptyView(
                title: 'Tuntas!',
                subtitle: 'Tambahkan kartu baru atau muat ulang kartu bawaan.',
                actionLabel: 'Muat Kartu Bawaan',
                onAction: service.saving ? null : service.restoreDefaultCards,
              ),
            );
          }
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  gutter,
                  AppSpacingTokens.space20,
                  gutter,
                  AppSpacingTokens.space24,
                ),
                sliver: SliverList.list(
                  children: [
                    StatsMasteryBanner(
                      total: total,
                      dueCount: dueCount,
                      mastered: mastered,
                      masteryRatio: masteryRatio,
                      masteryPct: masteryPct,
                    ),
                    const SizedBox(height: AppSpacingTokens.space16),
                    VerticalBoxChart(counts: counts),
                    const SizedBox(height: AppSpacingTokens.space20),
                    Text(
                      'Tangga Kemahiran (Tahap 1–5)',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacingTokens.space12),
                    for (var box = 1; box <= LeitnerService.intervals.length; box++)
                      BoxStatRow(
                        box: box,
                        intervalDays: LeitnerService.intervals[box - 1],
                        cards: service.cardsInBox(box, day),
                        totalCards: total,
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
