import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/app_page_header.dart';
import '../../simulation/data/simulation_cases.dart';
import '../../simulation/presentation/simulation_detail_page.dart';

class TeacherMaterialsPage extends StatelessWidget {
  final ValueChanged<int> onOpenMeeting;

  const TeacherMaterialsPage({super.key, required this.onOpenMeeting});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(
              title: l10n.navMaterials,
              subtitle: l10n.teacherMaterialsSubtitle,
              icon: Icons.menu_book_rounded,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  Text(
                    l10n.teacherReference,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.materialCatalog,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.teacherMaterialsIntro,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(
                    4,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildMeetingCard(context, index),
                    ),
                  ),
                  _buildSimulationCaseCard(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMeetingCard(BuildContext context, int index) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final meetingNumber = index + 1;

    final meetingInfo = [
      (
        title: l10n.meetingTopic1,
        description: l10n.meetingDescription1,
        icon: Icons.auto_awesome_rounded,
        color: const Color(0xFF2563EB),
        background: const Color(0xFFEAF2FF),
      ),
      (
        title: l10n.meetingTopic2,
        description: l10n.meetingDescription2,
        icon: Icons.memory_rounded,
        color: const Color(0xFF0891B2),
        background: const Color(0xFFE1FAFA),
      ),
      (
        title: l10n.meetingTopic3,
        description: l10n.meetingDescription3,
        icon: Icons.cloud_outlined,
        color: const Color(0xFF7C5CFA),
        background: const Color(0xFFF0EBFF),
      ),
      (
        title: l10n.meetingTopic4,
        description: l10n.meetingDescription4,
        icon: Icons.build_circle_outlined,
        color: const Color(0xFFC56B13),
        background: const Color(0xFFFFF0E2),
      ),
    ];

    final info = meetingInfo[index];

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => onOpenMeeting(meetingNumber),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: theme.colorScheme.outlineVariant),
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
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(info.icon, color: info.color, size: 25),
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
                          info.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          info.description,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 17,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSimulationCaseCard(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => _showSimulationCases(context),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              Container(
                width: 76,
                padding: const EdgeInsets.symmetric(vertical: 20),
                color: const Color(0xFFF3E8FF),
                child: const Icon(
                  Icons.science_rounded,
                  color: Color(0xFF7C3AED),
                  size: 28,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.simulationCaseStudy,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.simulationCaseDescription,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 17,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSimulationCases(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(sheetContext).size.height * 0.85,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  l10n.selectSimulationCase,
                  style: Theme.of(sheetContext).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...simulationCases.map(
                  (simulationCase) => ListTile(
                    leading: const Icon(Icons.science_rounded),
                    title: Text(
                      isEnglish ? simulationCase.titleEn : simulationCase.title,
                    ),
                    subtitle: Text(
                      l10n.meetingNumber(simulationCase.meetingNumber),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.pop(sheetContext);

                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => SimulationDetailPage(
                            meetingNumber: simulationCase.meetingNumber,
                            simulationCase: simulationCase,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
