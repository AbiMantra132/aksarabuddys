import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import 'landing_mascot_stage.dart';

/// Matches Left Reference Screen (ToDoDo): full #3855E5 Royal Blue canvas,
/// bold white title "Belajar Aksara Bali", 3D clay mascot with floating badges,
/// and side-by-side full-pill CTAs ("Kuisoner" & "Mulai Belajar").
class LandingView extends StatelessWidget {
  const LandingView({
    super.key,
    required this.onStartQuiz,
    required this.onStartDirect,
  });

  final VoidCallback? onStartQuiz;
  final VoidCallback? onStartDirect;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 680;
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacingTokens.space24,
            AppSpacingTokens.space16,
            AppSpacingTokens.space24,
            AppSpacingTokens.space24,
          ),
          child: Column(
            children: [
              const SizedBox(height: AppSpacingTokens.space8),
              Text(
                'SELAMAT DATANG DI',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space4),
              const Text(
                'Belajar Aksara Bali',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: AppSpacingTokens.space4),
              Text(
                'Hafal 75 aksara lebih cepat dengan 5 kotak Leitner',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withValues(alpha: 0.88),
                ),
              ),
              Expanded(child: LandingMascotStage(compact: compact)),
              Row(
                children: [
                  Expanded(
                    child: SplashPillButton(
                      label: 'Kuisoner',
                      outlined: true,
                      onPressed: onStartQuiz,
                    ),
                  ),
                  const SizedBox(width: AppSpacingTokens.space12),
                  Expanded(
                    child: SplashPillButton(
                      label: 'Mulai Belajar',
                      outlined: false,
                      onPressed: onStartDirect,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
