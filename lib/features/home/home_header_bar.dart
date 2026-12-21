import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import '../../models/learning_level.dart';
import '../mascot/jalak_bali_mascot.dart';
import '../mascot/mascot_mood.dart';

class HomeHeaderBar extends StatelessWidget {
  const HomeHeaderBar({
    super.key,
    required this.level,
    required this.onTapLevel,
  });

  final LearningLevel level;
  final VoidCallback onTapLevel;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacingTokens.space16,
          AppSpacingTokens.space8,
          AppSpacingTokens.space8,
          AppSpacingTokens.space4,
        ),
        child: Row(
          children: [
            const JalakBaliMascot(size: 40, mood: MascotMood.idle),
            const SizedBox(width: AppSpacingTokens.space8),
            Expanded(
              child: Text(
                'Belajar Aksara Bali',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Semantics(
              button: true,
              label: 'Level ${level.label}, ketuk untuk ganti level',
              child: TextButton.icon(
                onPressed: onTapLevel,
                icon: Icon(level.icon, size: 17, color: c.accent),
                label: Text(
                  level.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: c.accent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
