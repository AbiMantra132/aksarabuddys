import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/tactile_button.dart';
import '../../../../widgets/aksara_buddy_logo.dart';

/// Fallback single-CTA onboarding view (only "Lanjut" into questionnaire).
class LandingView extends StatelessWidget {
  const LandingView({
    super.key,
    required this.onStartQuiz,
    this.onStartDirect,
  });

  final VoidCallback? onStartQuiz;
  final VoidCallback? onStartDirect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacingTokens.space24),
      child: Column(
        children: [
          const SizedBox(height: AppSpacingTokens.space8),
          const Text(
            'AksaraBuddy',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.4,
            ),
          ),
          const Spacer(),
          const AksaraBuddyLogo(size: 164),
          const SizedBox(height: AppSpacingTokens.space20),
          const Text(
            'Belajar Aksara Bali',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: AppSpacingTokens.space8),
          Text(
            'Hafal 75 aksara lebih terarah dengan 5 kotak Leitner',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.86),
            ),
          ),
          const Spacer(),
          TactileButton(
            label: 'Lanjut',
            icon: Icons.arrow_forward_rounded,
            secondary: true,
            onPressed: onStartQuiz,
          ),
        ],
      ),
    );
  }
}
