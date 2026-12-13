import 'package:flutter/material.dart';
import 'package:connected_iot/models/learning_progress.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../materials/data/meeting_learning_objectives.dart';
import '../../materials/presentation/pre_test_page.dart';
import '../../materials/presentation/learning_content_page.dart';
import '../../materials/presentation/learning_video_page.dart';
import '../../materials/presentation/post_test_page.dart';
import '../../materials/presentation/reflection_page.dart';
import '../../materials/presentation/preview_page.dart';

class MeetingDetailPage extends StatefulWidget {
  final int meetingNumber;
  final String meetingTitle;
  final MeetingProgress progress;
  final bool isUnlocked;
  final VoidCallback onProgressChanged;
  final VoidCallback onOpenSimulation;

  final LearningStage? initialStage;

  const MeetingDetailPage({
    super.key,
    required this.meetingNumber,
    required this.meetingTitle,
    required this.progress,
    required this.isUnlocked,
    required this.onProgressChanged,
    required this.onOpenSimulation,
    this.initialStage,
  });

  @override
  State<MeetingDetailPage> createState() => _MeetingDetailPageState();
}

class _MeetingDetailPageState extends State<MeetingDetailPage> {
  bool _initialStageOpened = false;

  List<Map<String, dynamic>> get _lastQuestions =>
      widget.progress.lastPostTestQuestions;

  List<int?> get _lastAnswer => widget.progress.lastPostTestAnswers;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_initialStageOpened) return;
    _initialStageOpened = true;

    final stage = widget.initialStage;
    if (stage == null) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _openStage(stage);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final stages = LearningStage.values;
    final completed = widget.progress.completedStages.length;

    final locale = Localizations.localeOf(context).languageCode;

    final objective =
        meetingLearningObjectives[widget.meetingNumber]?[locale] ??
        meetingLearningObjectives[widget.meetingNumber]?['id'] ??
        l10n.learningObjectivesUnavailable;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.meetingNumber(widget.meetingNumber))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            widget.meetingTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.learningObjectives,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  objective,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.completedStages(completed, stages.length),
            style: const TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: completed / stages.length,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.learningStages,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < stages.length; i++)
            _buildStageTile(stages[i], i, l10n),
        ],
      ),
    );
  }

  bool _isStageAvailable(LearningStage stage) {
    if (!widget.isUnlocked) return false;

    final index = LearningStage.values.indexOf(stage);
    if (index == 0) return true;

    return widget.progress.isStageCompleted(LearningStage.values[index - 1]);
  }

  String _getStageLabel(LearningStage stage, AppLocalizations l10n) {
    switch (stage) {
      case LearningStage.preTest:
        return l10n.stagePreTest;
      case LearningStage.material:
        return l10n.stageMaterial;
      case LearningStage.video:
        return l10n.stageVideo;
      case LearningStage.postTest:
        return l10n.stagePostTest;
      case LearningStage.reflection:
        return l10n.stageReflection;
      case LearningStage.preview:
        return l10n.stagePreview;
    }
  }

  String _getStageSubtitle(
    LearningStage stage,
    bool isCompleted,
    bool isStageAvailable,
    AppLocalizations l10n,
  ) {
    if (stage == LearningStage.postTest) {
      if (widget.progress.passedPostTest) {
        return l10n.postTestPassedSubtitle(
          widget.progress.bestPostTestScore ?? 0,
        );
      }

      if (widget.progress.requiresReview) {
        return l10n.postTestRequiresReview;
      }

      if (widget.progress.attemptsInCurrentRound > 0) {
        return l10n.postTestAttemptSubtitle(
          widget.progress.attemptsInCurrentRound,
          MeetingProgress.maxAttemptsPerRound,
          widget.progress.bestPostTestScore ?? 0,
        );
      }
    }

    if (isCompleted) return l10n.stageCompleted;
    if (isStageAvailable) return l10n.stageReady;
    return l10n.completePreviousStage;
  }

  Widget _buildStageTile(
    LearningStage stage,
    int index,
    AppLocalizations l10n,
  ) {
    final isCompleted = widget.progress.isStageCompleted(stage);
    final isStageAvailable = _isStageAvailable(stage);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isCompleted
              ? AppColors.primaryLight
              : const Color(0xFFF0F2F5),
          child: Icon(
            isCompleted
                ? Icons.check_circle_rounded
                : isStageAvailable
                ? Icons.play_arrow_rounded
                : Icons.lock_outline_rounded,
            color: isCompleted ? AppColors.primary : AppColors.textMuted,
          ),
        ),
        title: Text(_getStageLabel(stage, l10n)),
        subtitle: Text(
          _getStageSubtitle(stage, isCompleted, isStageAvailable, l10n),
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
        enabled: isStageAvailable,
        onTap: isStageAvailable ? () => _openStage(stage) : null,
      ),
    );
  }

  Future<void> _openStage(LearningStage stage) async {
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;

    if (!_isStageAvailable(stage)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.completePreviousStageFirst)));
      return;
    }

    if (stage == LearningStage.preTest) {
      final result = await Navigator.push<Map<String, dynamic>>(
        context,
        MaterialPageRoute(
          builder: (_) => PreTestPage(meetingNumber: widget.meetingNumber),
        ),
      );

      if (result != null && result['completed'] == true && mounted) {
        final score = result['score'] as int;

        setState(() {
          widget.progress.recordPreTestResult(score: score);
          widget.progress.completeStage(LearningStage.preTest);
        });

        widget.onProgressChanged();
      }
      return;
    }

    if (stage == LearningStage.material) {
      final completed = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) =>
              LearningContentPage(meetingNumber: widget.meetingNumber),
        ),
      );

      if (completed == true && mounted) {
        setState(() {
          widget.progress.completeStage(LearningStage.material);
        });
        widget.onProgressChanged();
      }
      return;
    }

    if (stage == LearningStage.video) {
      final completed = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) =>
              LearningVideoPage(meetingNumber: widget.meetingNumber),
        ),
      );

      if (completed == true && mounted) {
        setState(() {
          widget.progress.completeStage(LearningStage.video);
        });
        widget.onProgressChanged();
      }
      return;
    }

    if (stage == LearningStage.postTest) {
      await _openPostTest();
      return;
    }

    if (stage == LearningStage.reflection) {
      await _openReflection(questions: _lastQuestions, answers: _lastAnswer);
      return;
    }

    if (stage == LearningStage.preview) {
      final openSimulation = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => PreviewPage(
            meetingNumber: widget.meetingNumber,
            onOpenSimulation: () {
              Navigator.pop(context, true);
            },
          ),
        ),
      );

      if (!mounted) return;

      if (openSimulation == true) {
        setState(() {
          widget.progress.completeStage(LearningStage.preview);
        });
        widget.onProgressChanged();

        widget.onOpenSimulation();
        Navigator.pop(context);
      }
      return;
    }
  }

  Future<void> _openPostTest() async {
    final navigator = Navigator.of(context);
    final l10n = AppLocalizations.of(context)!;

    while (mounted && widget.progress.canRetryPostTest) {
      final attemptNumber = widget.progress.attemptsInCurrentRound + 1;

      final result = await navigator.push<Map<String, dynamic>>(
        MaterialPageRoute(
          builder: (_) => PostTestPage(meetingNumber: widget.meetingNumber),
        ),
      );

      if (result == null || !mounted) return;

      final score = result['score'] as int;
      final answers = List<int?>.from(result['answers'] as List);
      final questions = List<Map<String, dynamic>>.from(
        result['questions'] as List,
      );

      setState(() {
        widget.progress.recordPostTestResult(score: score);
        widget.progress.lastPostTestQuestions = questions;
        widget.progress.lastPostTestAnswers = answers;
      });
      widget.onProgressChanged();

      final passed = score >= MeetingProgress.passingScore;
      final canRetry = widget.progress.canRetryPostTest;
      final requiresReview = widget.progress.requiresReview;

      final retryNow = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text(
              passed ? l10n.postTestPassedTitle : l10n.postTestResultTitle,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.yourScore(score)),
                const SizedBox(height: 8),
                Text(
                  passed
                      ? l10n.postTestPassedMessage(MeetingProgress.passingScore)
                      : requiresReview
                      ? l10n.postTestReviewMessage(MeetingProgress.passingScore)
                      : l10n.postTestRetryMessage(MeetingProgress.passingScore),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.postTestAttemptNumber(
                    attemptNumber,
                    MeetingProgress.maxAttemptsPerRound,
                  ),
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            actions: [
              if (canRetry)
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: Text(l10n.laterButton),
                ),
              if (canRetry)
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  child: Text(l10n.retryPostTest),
                ),
              if (!canRetry)
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: Text(
                    passed ? l10n.continueButton : l10n.understoodButton,
                  ),
                ),
            ],
          );
        },
      );

      if (!mounted) return;

      if (passed) {
        if (retryNow == false) {
          await _openReflection(questions: questions, answers: answers);
        }
        return;
      }

      if (retryNow != true) return;
    }
  }

  Future<void> _openReflection({
    required List<Map<String, dynamic>> questions,
    required List<int?> answers,
  }) async {
    final completed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ReflectionPage(
          meetingNumber: widget.meetingNumber,
          questions: questions,
          answers: answers,
        ),
      ),
    );

    if (completed == true && mounted) {
      setState(() {
        widget.progress.completeStage(LearningStage.reflection);
      });
      widget.onProgressChanged();
    }
  }
}
