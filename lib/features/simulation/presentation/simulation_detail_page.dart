import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../models/simulation_case.dart';

class SimulationDetailPage extends StatelessWidget {
  final int meetingNumber;
  final SimulationCase simulationCase;

  const SimulationDetailPage({
    super.key,
    required this.meetingNumber,
    required this.simulationCase,
  });

  static const Color _accent = Color(0xFF087E8B);

  String _localizedText(
    String languageCode,
    String english,
    String indonesian,
  ) {
    if (languageCode == 'en' && english.trim().isNotEmpty) {
      return english;
    }
    return indonesian;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    final title = _localizedText(
      languageCode,
      simulationCase.titleEn,
      simulationCase.title,
    );

    final description = _localizedText(
      languageCode,
      simulationCase.descriptionEn,
      simulationCase.description,
    );

    final scenario = _localizedText(
      languageCode,
      simulationCase.scenarioEn,
      simulationCase.scenario,
    );

    final tasks = languageCode == 'en' && simulationCase.tasksEn.isNotEmpty
        ? simulationCase.tasksEn
        : simulationCase.tasks;

    final targetResult = _localizedText(
      languageCode,
      simulationCase.targetResultEn,
      simulationCase.targetResult,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.caseDetailTitle(meetingNumber))),
      body: ListView(
        padding: const EdgeInsets.all(20),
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
          const SizedBox(height: 10),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(description),
          const SizedBox(height: 24),

          _buildSection(
            icon: Icons.assignment_outlined,
            title: l10n.caseAndTarget,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.caseSituation,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(scenario),
                const SizedBox(height: 16),
                Text(
                  l10n.yourTask,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ...tasks.asMap().entries.map(
                  (entry) =>
                      _TaskItem(number: '${entry.key + 1}', text: entry.value),
                ),
                const SizedBox(height: 8),
                const Divider(),
                const SizedBox(height: 8),
                Text(
                  l10n.targetResult,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(targetResult),
              ],
            ),
          ),

          const SizedBox(height: 16),

          _buildSection(
            icon: Icons.format_list_numbered,
            title: l10n.solutionGuide,
            child: simulationCase.steps.isEmpty
                ? Text(l10n.guideUnavailable)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: simulationCase.steps.asMap().entries.map((entry) {
                      final step = entry.value;

                      return _StepItem(
                        number: '${entry.key + 1}',
                        title: _localizedText(
                          languageCode,
                          step.titleEn,
                          step.title,
                        ),
                        description: _localizedText(
                          languageCode,
                          step.descriptionEn,
                          step.description,
                        ),
                      );
                    }).toList(),
                  ),
          ),

          const SizedBox(height: 16),

          _buildSection(
            icon: Icons.code_rounded,
            title: l10n.codeReference,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.codeReferenceDescription),
                const SizedBox(height: 12),
                _CodeReference(code: simulationCase.code),
              ],
            ),
          ),

          const SizedBox(height: 16),

          _buildSection(
            icon: Icons.open_in_new_rounded,
            title: l10n.wokwiPractice,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.wokwiDescription),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _openWokwi(context),
                    icon: const Icon(Icons.open_in_new),
                    label: Text(l10n.openWokwiButton),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Text(
            l10n.simulationTargetReminder,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: _accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Future<void> _openWokwi(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final uri = Uri.tryParse(simulationCase.wokwiUrl);

    if (uri == null ||
        !uri.hasScheme ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host != 'wokwi.com') {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.invalidWokwiLink)));
      return;
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (!context.mounted) return;

      if (!opened) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.wokwiUnavailable)));
      }
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.wokwiOpenError)));
    }
  }
}

class _TaskItem extends StatelessWidget {
  final String number;
  final String text;

  const _TaskItem({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFFE6F7F8),
            child: Text(
              number,
              style: const TextStyle(
                color: Color(0xFF087E8B),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _StepItem({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: const Color(0xFFE6F7F8),
            child: Text(
              number,
              style: const TextStyle(
                color: Color(0xFF087E8B),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeReference extends StatelessWidget {
  final String code;

  const _CodeReference({required this.code});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SelectableText(
        code,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 13,
          height: 1.6,
        ),
      ),
    );
  }
}
