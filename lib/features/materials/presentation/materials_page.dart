import 'package:flutter/material.dart';
import 'package:connected_iot/models/learning_progress.dart';

import '../../../l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_page_header.dart';

class MaterialsPage extends StatelessWidget {
  const MaterialsPage({
    super.key,
    required this.progress,
    required this.onOpenMeeting,
  });

  final LearningProgress progress;
  final ValueChanged<int> onOpenMeeting;

  static const List<_MeetingInfo> _meetings = [
    _MeetingInfo(
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFF2563EB),
      background: Color(0xFFEAF2FF),
    ),
    _MeetingInfo(
      icon: Icons.memory_rounded,
      color: Color(0xFF0891B2),
      background: Color(0xFFE1FAFA),
    ),
    _MeetingInfo(
      icon: Icons.cloud_outlined,
      color: Color(0xFF7C5CFA),
      background: Color(0xFFF0EBFF),
    ),
    _MeetingInfo(
      icon: Icons.build_circle_outlined,
      color: Color(0xFFC56B13),
      background: Color(0xFFFFF0E2),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(
              title: l10n.materialsTitle,
              subtitle: l10n.materialsSubtitle,
              icon: Icons.menu_book_rounded,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  Text(
                    l10n.learningCatalogLabel,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.iotMaterialsTitle,
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.materialsDescription,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textSecondary, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  _buildSummary(context, l10n),
                  const SizedBox(height: 20),
                  ...List.generate(
                    _meetings.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildMeetingCard(context, index, l10n),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer
            .withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            Icons.menu_book_rounded,
            color: Theme.of(context).colorScheme.primary,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.meetingCount,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(l10n.learningStepCount),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingCard(
    BuildContext context,
    int index,
    AppLocalizations l10n,
  ) {
    final meetingNumber = index + 1;
    final info = _meetings[index];
    final meeting = progress.meetings[meetingNumber]!;
    final isUnlocked = progress.isMeetingUnlocked(meetingNumber);
    final completedCount = meeting.completedStages.length;
    final isComplete = completedCount == LearningProgress.stagesPerMeeting;

    final status = isComplete
        ? l10n.meetingCompleted
        : !isUnlocked
        ? l10n.meetingLocked
        : completedCount > 0
        ? l10n.meetingInProgress
        : l10n.meetingUnlocked;

    return Opacity(
      opacity: isUnlocked ? 1 : 0.72,
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            if (isUnlocked) {
              onOpenMeeting(meetingNumber);
              return;
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.previousPostTestRequired)),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Container(
                    width: 76,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    color: info.background,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          meetingNumber.toString().padLeft(2, '0'),
                          style: TextStyle(
                            color: info.color,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          isUnlocked ? info.icon : Icons.lock_outline_rounded,
                          color: info.color,
                          size: 25,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            status,
                            style: TextStyle(
                              color: isUnlocked
                                  ? info.color
                                  : AppColors.textSecondary,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            _meetingTitle(meetingNumber, l10n),
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _meetingDescription(meetingNumber, l10n),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                  height: 1.4,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.learningStepsProgress(
                              completedCount,
                              LearningProgress.stagesPerMeeting,
                            ),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Icon(
                      isUnlocked
                          ? Icons.arrow_forward_ios_rounded
                          : Icons.lock_outline_rounded,
                      size: 17,
                      color: isUnlocked
                          ? AppColors.textSecondary
                          : AppColors.textSecondary.withValues(alpha: 0.7),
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

  String _meetingTitle(int meetingNumber, AppLocalizations l10n) {
    switch (meetingNumber) {
      case 1:
        return l10n.materialsMeeting1Title;
      case 2:
        return l10n.materialsMeeting2Title;
      case 3:
        return l10n.materialsMeeting3Title;
      case 4:
        return l10n.materialsMeeting4Title;
      default:
        return '';
    }
  }

  String _meetingDescription(int meetingNumber, AppLocalizations l10n) {
    switch (meetingNumber) {
      case 1:
        return l10n.materialsMeeting1Description;
      case 2:
        return l10n.materialsMeeting2Description;
      case 3:
        return l10n.materialsMeeting3Description;
      case 4:
        return l10n.materialsMeeting4Description;
      default:
        return '';
    }
  }
}

class _MeetingInfo {
  const _MeetingInfo({
    required this.icon,
    required this.color,
    required this.background,
  });

  final IconData icon;
  final Color color;
  final Color background;
}
