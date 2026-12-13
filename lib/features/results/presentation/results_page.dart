import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:connected_iot/models/learning_progress.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/app_page_header.dart';
import '../../../services/profile_storage.dart';

class ResultsPage extends StatelessWidget {
  final LearningProgress progress;

  const ResultsPage({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final completed = progress.completedStageCount;
    final total = LearningProgress.totalStages;
    final rate = progress.completionRate.clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.background,
      ),
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(
              title: l10n.resultsTitle,
              subtitle: l10n.resultsSubtitle,
              icon: Icons.bar_chart_rounded,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  _buildProgressCard(completed, total, rate, l10n),
                  const SizedBox(height: 24),
                  Text(
                    l10n.scoreComparison,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.scoreComparisonDescription,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(LearningProgress.totalMeetings, (index) {
                    final number = index + 1;
                    final meeting = progress.meetings[number]!;

                    return _buildMeetingResult(
                      context: context,
                      number: number,
                      meeting: meeting,
                      l10n: l10n,
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showMeetingQrCode(
    BuildContext context,
    int number,
    MeetingProgress meeting,
  ) async {
    final l10n = AppLocalizations.of(context)!;

    if (!meeting.isMeetingCompleted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.completeStagesBeforeSharing)));
      return;
    }

    final student = await ProfileStorage.load();
    final preTest = meeting.preTestScore;
    final postTest = meeting.firstPostTestScore;
    final bestPostTest = meeting.bestPostTestScore;

    final nGain = _calculateNGain(preTest, postTest);
    final nGainCategory = _getNGainCategory(preTest, postTest, nGain, l10n);

    if (!context.mounted) return;

    if (student == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.studentProfileUnavailable)));
      return;
    }

    // Format QR dipertahankan agar kompatibel dengan pemindai QR guru.
    final qrData =
        '''${student.name}//${student.nis}//${student.studentClass}//${student.school}//Pertemuan $number//$preTest//$postTest//$bestPostTest//$nGain//$nGainCategory'''
            .trim();

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(l10n.meetingQrTitle(number), textAlign: TextAlign.center),
          content: SizedBox(
            width: 280,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 220,
                  height: 220,
                  child: QrImageView(
                    data: qrData,
                    version: QrVersions.auto,
                    size: 220,
                    backgroundColor: Colors.white,
                    errorCorrectionLevel: QrErrorCorrectLevel.M,
                  ),
                ),
                const SizedBox(height: 16),
                Text(l10n.showQrToTeacher, textAlign: TextAlign.center),
                const SizedBox(height: 8),
              ],
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.closeButton),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProgressCard(
    int completed,
    int total,
    double rate,
    AppLocalizations l10n,
  ) {
    final percentage = (rate * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            SizedBox(
              width: 92,
              height: 92,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 88,
                    height: 88,
                    child: CircularProgressIndicator(
                      value: rate,
                      strokeWidth: 8,
                      strokeCap: StrokeCap.round,
                      backgroundColor: AppColors.primaryLight,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primary,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$percentage%',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        l10n.progressLabel,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.learningProgress,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: rate,
                      minHeight: 8,
                      backgroundColor: AppColors.primaryLight,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.completedStages(completed, total),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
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

  Widget _buildMeetingResult({
    required BuildContext context,
    required int number,
    required MeetingProgress meeting,
    required AppLocalizations l10n,
  }) {
    final preTest = meeting.preTestScore;
    final postTest = meeting.firstPostTestScore;
    final nGain = _calculateNGain(preTest, postTest);
    final nGainMessage = _getNGainCategory(preTest, postTest, nGain, l10n);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.meetingNumber(number),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: meeting.isMeetingCompleted
                      ? () => _showMeetingQrCode(context, number, meeting)
                      : null,
                  icon: const Icon(Icons.qr_code_rounded, size: 20),
                  label: Text(l10n.shareResult),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildScoreBar(
              label: l10n.preTest,
              score: preTest,
              color: AppColors.primary,
              l10n: l10n,
            ),
            const SizedBox(height: 16),
            _buildScoreBar(
              label: l10n.firstPostTest,
              score: postTest,
              color: Colors.teal,
              l10n: l10n,
            ),
            const Divider(height: 32),
            _buildInfoRow(
              l10n.bestPostTest,
              meeting.bestPostTestScore == null
                  ? l10n.notAvailable
                  : '${meeting.bestPostTestScore}/100',
            ),
            const SizedBox(height: 8),
            _buildInfoRow(
              l10n.passStatus,
              meeting.passedPostTest ? l10n.passed : l10n.notPassed,
              valueColor: meeting.passedPostTest
                  ? Colors.green.shade700
                  : AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'N-Gain',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    nGain == null ? '-' : nGain.toStringAsFixed(3),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    nGainMessage,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      height: 1.5,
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

  Widget _buildScoreBar({
    required String label,
    required int? score,
    required Color color,
    required AppLocalizations l10n,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(label)),
            Text(
              score == null ? l10n.notAvailable : '$score/100',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: score == null ? 0 : score / 100,
            minHeight: 12,
            color: score == null ? Colors.grey.shade400 : color,
            backgroundColor: Colors.grey.shade200,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(label)),
        const SizedBox(width: 12),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  double? _calculateNGain(int? preTest, int? postTest) {
    if (preTest == null || postTest == null) {
      return null;
    }

    if (preTest < 0 || preTest >= 100 || postTest < 0 || postTest > 100) {
      return null;
    }

    return (postTest - preTest) / (100 - preTest);
  }

  String _getNGainCategory(
    int? preTest,
    int? postTest,
    double? nGain,
    AppLocalizations l10n,
  ) {
    if (preTest == null || postTest == null) {
      return l10n.nGainUnavailableIncomplete;
    }

    if (preTest < 0 || preTest > 100 || postTest < 0 || postTest > 100) {
      return l10n.invalidTestScore;
    }

    if (preTest == 100 && postTest == 100) {
      return l10n.maximumScoreAchieved;
    }

    if (postTest < preTest) {
      return l10n.scoreDecreased;
    }

    if (preTest == 100) {
      return l10n.preTestMaximum;
    }

    if (postTest == preTest) {
      return l10n.scoreNotImproved;
    }

    if (nGain == null) {
      return l10n.nGainUnavailable;
    }

    if (nGain >= 0.7) {
      return l10n.nGainHigh;
    }

    if (nGain >= 0.3) {
      return l10n.nGainMedium;
    }

    return l10n.nGainLow;
  }
}
