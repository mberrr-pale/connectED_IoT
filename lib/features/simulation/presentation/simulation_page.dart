import 'package:flutter/material.dart';
import 'package:connected_iot/models/learning_progress.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/app_page_header.dart';
import '../data/simulation_cases.dart';
import '../models/simulation_case.dart';
import 'simulation_detail_page.dart';

class SimulationPage extends StatelessWidget {
  final LearningProgress progress;

  const SimulationPage({super.key, required this.progress});

  static const Color _accent = Color(0xFF087E8B);

  bool get _isUnlocked {
    final meetingOne = progress.meetings[1];

    if (meetingOne == null) return false;

    return LearningStage.values.every(
      (stage) => meetingOne.isStageCompleted(stage),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    final cases = [...simulationCases]
      ..sort((a, b) {
        final meetingComparison = a.meetingNumber.compareTo(b.meetingNumber);

        if (meetingComparison != 0) {
          return meetingComparison;
        }

        final titleA = isEnglish ? a.titleEn : a.title;
        final titleB = isEnglish ? b.titleEn : b.title;

        return titleA.compareTo(titleB);
      });

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(
              title: l10n.simulationTitle,
              subtitle: l10n.simulationSubtitle,
              icon: Icons.memory_rounded,
            ),
            Expanded(
              child: !_isUnlocked
                  ? _buildLockedContent(context, l10n)
                  : _buildCatalog(context, cases, l10n, isEnglish),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockedContent(BuildContext context, AppLocalizations l10n) {
    final meetingOne = progress.meetings[1]!;

    final completedCount = LearningStage.values
        .where((stage) => meetingOne.isStageCompleted(stage))
        .length;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: const Color(0xFFE6F7F8),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.lock_outline_rounded,
                size: 42,
                color: _accent,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.simulationLockedTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(l10n.simulationLockedDescription, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: completedCount / LearningProgress.stagesPerMeeting,
                minHeight: 8,
                backgroundColor: Colors.grey.shade200,
                color: _accent,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.stagesCompleted(
                completedCount,
                LearningProgress.stagesPerMeeting,
              ),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Text(
              l10n.stagesToComplete,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            ...LearningStage.values.map((stage) {
              final isCompleted = meetingOne.isStageCompleted(stage);

              return ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: isCompleted ? Colors.green : Colors.grey,
                ),
                title: Text(_stageLabel(stage, l10n)),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _stageLabel(LearningStage stage, AppLocalizations l10n) {
    switch (stage.name) {
      case 'preTest':
        return l10n.stagePreTest;
      case 'material':
        return l10n.stageMaterial;
      case 'video':
        return l10n.stageVideo;
      case 'postTest':
        return l10n.stagePostTest;
      case 'reflection':
        return l10n.stageReflection;
      case 'preview':
        return l10n.stagePreview;
      default:
        return stage.label;
    }
  }

  Widget _buildCatalog(
    BuildContext context,
    List<SimulationCase> cases,
    AppLocalizations l10n,
    bool isEnglish,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Text(
          l10n.simulationPracticeLabel,
          style: const TextStyle(
            color: _accent,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.simulationCatalogTitle,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(l10n.simulationCatalogDescription),
        const SizedBox(height: 20),
        if (cases.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(l10n.simulationEmpty, textAlign: TextAlign.center),
            ),
          )
        else
          ...cases.map(
            (item) => _SimulationCaseCard(
              simulationCase: item,
              isEnglish: isEnglish,
              onTap: () => _openDetail(context, item),
            ),
          ),
      ],
    );
  }

  void _openDetail(BuildContext context, SimulationCase item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SimulationDetailPage(
          meetingNumber: item.meetingNumber,
          simulationCase: item,
        ),
      ),
    );
  }
}

class _SimulationCaseCard extends StatelessWidget {
  final SimulationCase simulationCase;
  final bool isEnglish;
  final VoidCallback onTap;

  const _SimulationCaseCard({
    required this.simulationCase,
    required this.isEnglish,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final meetingTitle = switch (simulationCase.meetingNumber) {
      1 => l10n.meetingTitle1,
      2 => l10n.meetingTitle2,
      3 => l10n.meetingTitle3,
      4 => l10n.meetingTitle4,
      _ => '',
    };

    final title = isEnglish ? simulationCase.titleEn : simulationCase.title;

    final description = isEnglish
        ? simulationCase.descriptionEn
        : simulationCase.description;

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F7F8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.memory_rounded,
                      color: Color(0xFF087E8B),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.meetingLabel(
                            simulationCase.meetingNumber,
                            meetingTitle,
                          ),
                          style: const TextStyle(
                            color: Color(0xFF087E8B),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.4,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
              const SizedBox(height: 12),
              Text(description),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(
                    Icons.play_circle_outline_rounded,
                    size: 18,
                    color: Color(0xFF087E8B),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.simulationPracticePlatform,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF087E8B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onTap,
                  child: Text(l10n.openCaseButton),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
