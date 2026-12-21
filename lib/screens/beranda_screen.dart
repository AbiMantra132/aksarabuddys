import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/services/tts_service.dart';
import '../core/theme/app_tokens.dart';
import '../core/widgets/state_views.dart';
import '../core/widgets/window_shell.dart';
import '../models/leitner_stage.dart';
import '../services/leitner_service.dart';
import '../services/profile_service.dart';
import '../widgets/beranda_bento_grid.dart';
import '../widgets/beranda_hero_card.dart';
import 'card_form_screen.dart';
import 'study_screen.dart';

/// Beranda — Minimalist Blue & White typographic Home screen anchored around
/// a clear 5-stage Leitner journey (Tahap 1 -> Tahap 5).
class BerandaScreen extends StatelessWidget {
  const BerandaScreen({
    super.key,
    required this.tts,
    required this.onTapLevel,
    required this.onOpenPractice,
    required this.onOpenStats,
  });

  final TtsService tts;
  final VoidCallback onTapLevel;
  final VoidCallback onOpenPractice;
  final VoidCallback onOpenStats;

  void _openStudy(BuildContext context, {int initialMode = 0}) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => StudyScreen(
          tts: tts,
          initialMode: initialMode,
          onOpenPractice: onOpenPractice,
        ),
      ),
    );
  }

  Future<void> _openAddCard(BuildContext context) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const CardFormScreen()),
    );
    if (saved == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kartu aksara baru berhasil ditambahkan.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<LeitnerService>();
    final profile = context.watch<ProfileService>();
    final c = context.colors;
    final day = service.today;
    final due = service.dueOn(day);
    final counts = service.countsOn(day);
    final total = counts.fold<int>(0, (sum, n) => sum + n);
    final learned = total - counts.first;
    final streakDays = 1 + (learned ~/ 3);
    final activeBox = due.isNotEmpty
        ? service.progressFor(due.first, day).box
        : 5;
    final activeStage = LeitnerStage.forBox(activeBox);

    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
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
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  gutter,
                  AppSpacingTokens.space16,
                  gutter,
                  AppSpacingTokens.space24,
                ),
                sliver: SliverList.list(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Belajar Aksara Bali', maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleLarge),
                              InkWell(
                                onTap: onTapLevel,
                                borderRadius: BorderRadius.circular(AppSpacingTokens.radius12),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('Level ${profile.level.label}', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: c.accent)),
                                      Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: c.accent),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacingTokens.space12,
                            vertical: AppSpacingTokens.space4 + 2,
                          ),
                          decoration: BoxDecoration(color: c.accentSoft, borderRadius: BorderRadius.circular(AppSpacingTokens.radiusFull)),
                          child: Text('HARI KE-$streakDays', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.7, color: c.accent)),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacingTokens.space20),
                    BerandaHeroCard(
                      dueCount: due.length,
                      totalCount: total,
                      activeStageLabel: activeStage.stageLabel.toUpperCase(),
                      onStartStudy: () => _openStudy(context),
                      onAdvanceDay: () => service.advanceDay(),
                    ),
                    const SizedBox(height: AppSpacingTokens.space20),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Jalur 5 Tahap Leitner',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: AppSpacingTokens.space8),
                        TextButton.icon(
                          onPressed: () {
                            HapticFeedback.selectionClick();
                            _openStudy(context, initialMode: 1);
                          },
                          icon: Icon(
                            Icons.short_text_rounded,
                            size: 18,
                            color: c.accent,
                          ),
                          label: Text(
                            'Baca Kalimat',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: c.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacingTokens.space8),
                    BerandaBentoGrid(
                      counts: counts,
                      onTapBox: (_) => onOpenStats(),
                      onAddCard: () => _openAddCard(context),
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
