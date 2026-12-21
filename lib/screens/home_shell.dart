import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/services/tts_service.dart';
import '../core/theme/app_tokens.dart';
import '../core/widgets/tactile_tile.dart';
import '../features/home/home_nav_bar.dart';
import '../models/learning_level.dart';
import '../services/profile_service.dart';
import 'beranda_screen.dart';
import 'box_stats_screen.dart';
import 'catalog_screen.dart';
import 'quiz_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _tts = TtsService();
  int _tab = 0;
  bool _quizLocked = false;

  void _openLevelPicker() {
    if (_quizLocked) return;
    HapticFeedback.lightImpact();
    final profile = context.read<ProfileService>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.colors.surfaceLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacingTokens.radius28),
        ),
      ),
      builder: (sheetContext) => _LevelQuickSheet(
        current: profile.level,
        onSelect: (level) async {
          await profile.saveLevel(level);
          if (sheetContext.mounted) Navigator.pop(sheetContext);
        },
      ),
    );
  }

  void _selectTab(int idx) {
    if (_quizLocked || _tab == idx) return;
    HapticFeedback.selectionClick();
    setState(() => _tab = idx);
  }

  void _setQuizLocked(bool locked) {
    if (_quizLocked == locked || !mounted) return;
    setState(() => _quizLocked = locked);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_quizLocked,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _quizLocked) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(
                content: Text(
                  'Selesaikan kuis terlebih dahulu sebelum berpindah halaman.',
                ),
                duration: Duration(seconds: 2),
              ),
            );
        }
      },
      child: Scaffold(
        backgroundColor: context.colors.canvas,
        body: IndexedStack(
          index: _tab,
          children: [
            BerandaScreen(
              tts: _tts,
              onTapLevel: _openLevelPicker,
              onOpenPractice: () => _selectTab(2),
              onOpenStats: () => _selectTab(3),
            ),
            CatalogScreen(tts: _tts),
            QuizScreen(tts: _tts, onLockChanged: _setQuizLocked),
            const BoxStatsScreen(showBack: false),
          ],
        ),
        bottomNavigationBar: _quizLocked
            ? null
            : HomeBottomNav(currentIndex: _tab, onSelect: _selectTab),
      ),
    );
  }
}

class _LevelQuickSheet extends StatelessWidget {
  const _LevelQuickSheet({required this.current, required this.onSelect});

  final LearningLevel current;
  final ValueChanged<LearningLevel> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacingTokens.space20,
          AppSpacingTokens.space12,
          AppSpacingTokens.space20,
          AppSpacingTokens.space20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.outlineVariant,
                  borderRadius: BorderRadius.circular(
                    AppSpacingTokens.radiusFull,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacingTokens.space16),
            Text(
              'Ganti Level Belajar',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacingTokens.space12),
            for (final level in LearningLevel.values) ...[
              if (level != LearningLevel.values.first)
                const SizedBox(height: AppSpacingTokens.space8),
              TactileTile(
                feedback: level == current
                    ? TileFeedback.selected
                    : TileFeedback.idle,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacingTokens.space16,
                  vertical: AppSpacingTokens.space12,
                ),
                onTap: () => onSelect(level),
                child: Row(
                  children: [
                    Icon(level.icon, color: c.accent, size: 22),
                    const SizedBox(width: AppSpacingTokens.space12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            level.label,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: c.inkPrimary,
                            ),
                          ),
                          Text(
                            level.headline,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: c.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (level == current)
                      Icon(Icons.check_circle_rounded, color: c.accent),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
