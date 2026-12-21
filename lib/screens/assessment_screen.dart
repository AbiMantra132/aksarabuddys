import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/tactile_tile.dart';
import '../features/onboarding/data/assessment_questions.dart';
import '../features/onboarding/presentation/widgets/landing_view.dart';
import '../features/onboarding/presentation/widgets/level_select_view.dart';
import '../features/onboarding/presentation/widgets/question_view.dart';
import '../models/learning_level.dart';

enum _Stage { welcome, questions, levelSelect }

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({
    super.key,
    required this.onCompleted,
    this.canPop = false,
    this.showWelcome = true,
  });

  final Future<void> Function(LearningLevel level) onCompleted;
  final bool canPop;
  final bool showWelcome;

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  _Stage _stage = _Stage.welcome;
  int _step = 0;
  final Map<int, int> _answers = {};
  LearningLevel? _selectedLevel;
  bool _saving = false;
  bool _advancing = false;

  @override
  void initState() {
    super.initState();
    _stage = widget.showWelcome ? _Stage.welcome : _Stage.questions;
  }

  int get _totalScore => _answers.entries.fold<int>(
    0,
    (sum, e) => sum + assessmentQuestions[e.key].options[e.value].points,
  );

  LearningLevel get _recommended =>
      LearningLevel.fromAssessmentScore(_totalScore);

  double get _progress => switch (_stage) {
    _Stage.welcome => 0.0,
    _Stage.questions => (_step + 1) / (assessmentQuestions.length + 1),
    _Stage.levelSelect => 1.0,
  };

  bool get _canGoBackInternally =>
      _stage == _Stage.levelSelect ||
      (_stage == _Stage.questions && (_step > 0 || widget.showWelcome));

  void _handleBack() {
    if (_advancing) return;
    if (_stage == _Stage.levelSelect) {
      setState(() {
        _stage = _Stage.questions;
        _step = assessmentQuestions.length - 1;
      });
    } else if (_stage == _Stage.questions) {
      if (_step > 0) {
        setState(() => _step--);
      } else if (widget.showWelcome) {
        setState(() => _stage = _Stage.welcome);
      } else if (widget.canPop) {
        Navigator.pop(context);
      }
    } else if (widget.canPop) {
      Navigator.pop(context);
    }
  }

  Future<void> _selectAndAdvance(int optionIndex) async {
    if (_advancing || _saving) return;
    setState(() {
      _answers[_step] = optionIndex;
      _advancing = true;
    });
    await Future<void>.delayed(const Duration(milliseconds: 160));
    if (!mounted) return;
    setState(() {
      _advancing = false;
      if (_step + 1 < assessmentQuestions.length) {
        _step++;
      } else {
        _selectedLevel = _recommended;
        _stage = _Stage.levelSelect;
      }
    });
  }

  Future<void> _finish(LearningLevel level) async {
    if (_saving) return;
    setState(() => _saving = true);
    HapticFeedback.mediumImpact();
    try {
      await widget.onCompleted(level);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isWelcome = _stage == _Stage.welcome;
    return PopScope(
      canPop: widget.canPop && !_canGoBackInternally,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _canGoBackInternally) _handleBack();
      },
      child: Scaffold(
        backgroundColor: isWelcome ? c.accent : c.canvas,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacingTokens.maxContentWidth,
              ),
              child: Column(
                children: [
                  if (!isWelcome)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacingTokens.space12,
                        AppSpacingTokens.space8,
                        AppSpacingTokens.space20,
                        AppSpacingTokens.space4,
                      ),
                      child: Row(
                        children: [
                          if (_canGoBackInternally || widget.canPop)
                            IconButton(
                              tooltip: 'Kembali',
                              onPressed: _handleBack,
                              icon: Icon(
                                Icons.arrow_back_rounded,
                                color: c.inkSecondary,
                              ),
                            ),
                          Expanded(
                            child: GlossyProgressBar(value: _progress, height: 13),
                          ),
                        ],
                      ),
                    ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      child: switch (_stage) {
                        _Stage.welcome => LandingView(
                          key: const ValueKey('welcome'),
                          onStartQuiz: _saving
                              ? null
                              : () => setState(() {
                                  _stage = _Stage.questions;
                                  _step = 0;
                                }),
                          onStartDirect: _saving
                              ? null
                              : () => _finish(LearningLevel.pemula),
                        ),
                        _Stage.questions => QuestionView(
                          key: ValueKey('q-$_step'),
                          stepIndex: _step,
                          totalSteps: assessmentQuestions.length,
                          question: assessmentQuestions[_step],
                          selectedOption: _answers[_step],
                          onSelect: _selectAndAdvance,
                        ),
                        _Stage.levelSelect => LevelSelectView(
                          key: const ValueKey('level-select'),
                          recommended: _recommended,
                          selected: _selectedLevel ?? _recommended,
                          saving: _saving,
                          onSelect: (l) => setState(() => _selectedLevel = l),
                          onConfirm: () => _finish(_selectedLevel ?? _recommended),
                        ),
                      },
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
