import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../models/lesson_section.dart';
import '../data/material/meeting_1_material.dart';
import '../data/material/meeting_2_material.dart';
import '../data/material/meeting_3_material.dart';
import '../data/material/meeting_4_material.dart';

class LearningContentPage extends StatefulWidget {
  final int meetingNumber;

  const LearningContentPage({super.key, required this.meetingNumber});

  @override
  State<LearningContentPage> createState() => _LearningContentPageState();
}

class _LearningContentPageState extends State<LearningContentPage> {
  int _currentStep = 0;
  int? _selectedAnswer;
  bool _answerChecked = false;

  late final List<_MaterialStep> _steps;

  @override
  void initState() {
    super.initState();

    _steps = switch (widget.meetingNumber) {
      1 => _buildMeetingOneSteps(),
      2 => _buildMeetingTwoSteps(),
      3 => _buildMeetingThreeSteps(),
      4 => _buildMeetingFourSteps(),
      _ => _buildPlaceholderSteps(),
    };
  }

  List<_MaterialStep> _buildPlaceholderSteps() {
    return [
      _MaterialStep.notice(
        title: 'Materi belum tersedia',
        content:
            'Materi Pertemuan ${widget.meetingNumber} sedang '
            'disiapkan. Materi Pertemuan 1 sudah dapat dipelajari '
            'melalui halaman ini.',
        titleEn: 'Material not available yet',
        contentEn:
            'Meeting ${widget.meetingNumber} material is currently '
            'being prepared. Meeting 1 material is already available '
            'on this page.',
      ),
    ];
  }

  List<_MaterialStep> _buildMeetingOneSteps() {
    final sections = meeting1Sections;
    final steps = <_MaterialStep>[];

    for (var i = 0; i < sections.length; i++) {
      steps.add(_MaterialStep.content(sections[i]));

      if (sections[i].title == 'Pengertian dan Fungsi Mikrokontroler') {
        steps.add(
          const _MaterialStep.quiz(
            title: 'Cek Pemahaman Pertemuan 1',
            titleEn: 'Meeting 1 Knowledge Check',
            question: 'Apa fungsi utama mikrokontroler dalam sistem IoT?',
            questionEn: 'What is the main function of a microcontroller in an IoT system?',
            options: [
              'Mendeteksi suhu dan kelembapan secara langsung',
              'Menampilkan data monitoring dalam bentuk grafik',
              'Menjalankan program untuk memproses data dan mengendalikan komponen',
              'Menyimpan seluruh data monitoring ke dalam cloud',
            ],
            optionsEn: [
              'Directly detecting temperature and humidity',
              'Displaying monitoring data in graphical form',
              'Running programs to process data and control components',
              'Storing all monitoring data in the cloud',
            ],
            correctAnswerIndex: 2,
            explanation:
                'Mikrokontroler berfungsi menjalankan program untuk '
                'menerima masukan, memproses data, dan mengendalikan '
                'komponen lain. Contohnya, ESP32 dapat membaca data '
                'dari sensor dan mengirimkannya melalui jaringan Wi-Fi.',
            explanationEn:
                'A microcontroller runs programs to receive input, '
                'process data, and control other components. For example, '
                'an ESP32 can read sensor data and send it through '
                'a Wi-Fi network.',
          ),
        );
      }
    }

    return steps;
  }

  List<_MaterialStep> _buildMeetingTwoSteps() {
    final sections = meeting2Sections;
    final steps = <_MaterialStep>[];

    for (var i = 0; i < sections.length; i++) {
      steps.add(_MaterialStep.content(sections[i]));

      if (sections[i].title == 'Sensor yang Digunakan dalam Proyek') {
        steps.add(
          const _MaterialStep.quiz(
            title: 'Cek Pemahaman Pertemuan 2',
            titleEn: 'Meeting 2 Knowledge Check',
            question: 'Sensor manakah yang digunakan untuk mengukur suhu dan kelembapan udara?',
            questionEn:
                'Which sensor is used to measure air temperature and humidity?',
            options: [
              'Sensor LDR',
              'Sensor PIR',
              'Sensor DHT22',
              'Sensor HC-SR04',
            ],
            optionsEn: [
              'LDR sensor',
              'PIR sensor',
              'DHT22 sensor',
              'HC-SR04 sensor',
            ],
            correctAnswerIndex: 2,
            explanation:
                'DHT22 digunakan untuk membaca suhu dan kelembapan '
                'udara. LDR mendeteksi cahaya, PIR mendeteksi gerakan, '
                'sedangkan HC-SR04 digunakan untuk mengukur jarak.',
            explanationEn:
                'The DHT22 is used to measure air temperature and humidity. '
                'The LDR detects light, the PIR detects motion, while '
                'the HC-SR04 is used to measure distance.',
          ),
        );
      }
    }

    return steps;
  }

  List<_MaterialStep> _buildMeetingThreeSteps() {
    final sections = meeting3Sections;
    final steps = <_MaterialStep>[];

    for (var i = 0; i < sections.length; i++) {
      steps.add(_MaterialStep.content(sections[i]));

      if (sections[i].title == 'Perbedaan HTTP dan MQTT') {
        steps.add(
          const _MaterialStep.quiz(
            title: 'Cek Pemahaman Pertemuan 3',
            titleEn: 'Meeting 3 Knowledge Check',
            question: 'Apa perbedaan utama antara HTTP dan MQTT dalam komunikasi IoT?',
            questionEn: 'What is the main difference between HTTP and MQTT in IoT communication?',
            options: [
              'HTTP menggunakan broker, sedangkan MQTT menggunakan endpoint web.',
              'HTTP menggunakan pola permintaan dan respons, sedangkan MQTT menggunakan publish-subscribe.',
              'HTTP hanya mengirim data sensor, sedangkan MQTT hanya menerima data.',
              'HTTP tidak membutuhkan konfigurasi, sedangkan MQTT membutuhkannya.',
            ],
            optionsEn: [
              'HTTP uses a broker, while MQTT uses a web endpoint.',
              'HTTP uses a request-response pattern, while MQTT uses publish-subscribe.',
              'HTTP only sends sensor data, while MQTT only receives data.',
              'HTTP does not require configuration, while MQTT does.',
            ],
            correctAnswerIndex: 1,
            explanation:
                'HTTP menggunakan pola permintaan dan respons, '
                'sedangkan MQTT menggunakan mekanisme publish-subscribe '
                'melalui broker. Keduanya perlu disesuaikan dengan '
                'konfigurasi layanan penerima.',
            explanationEn:
                'HTTP uses a request-response pattern, while MQTT uses '
                'a publish-subscribe mechanism through a broker. Both '
                'must be configured according to the receiving service.',
          ),
        );
      }
    }

    return steps;
  }

  List<_MaterialStep> _buildMeetingFourSteps() {
    final sections = meeting4Sections;
    final steps = <_MaterialStep>[];

    for (var i = 0; i < sections.length; i++) {
      steps.add(_MaterialStep.content(sections[i]));

      if (sections[i].title == 'Bentuk Penyajian Data') {
        steps.add(
          const _MaterialStep.quiz(
            title: 'Cek Pemahaman Pertemuan 4',
            titleEn: 'Meeting 4 Knowledge Check',
            question: 'Apa fungsi utama dashboard monitoring dalam sistem IoT?',
            questionEn: 'What is the main function of a monitoring dashboard in an IoT system?',
            options: [
              'Mengubah sensor menjadi perangkat mikrokontroler.',
              'Menampilkan data agar kondisi sistem mudah diamati.',
              'Menggantikan koneksi antara perangkat dan cloud.',
              'Mengirim data tanpa membutuhkan perangkat IoT.',
            ],
            optionsEn: [
              'Converting sensors into microcontroller devices.',
              'Displaying data so system conditions can be easily monitored.',
              'Replacing the connection between devices and the cloud.',
              'Sending data without requiring IoT devices.',
            ],
            correctAnswerIndex: 1,
            explanation:
                'Dashboard monitoring menampilkan data dari perangkat '
                'atau layanan cloud sehingga pengguna dapat mengamati '
                'kondisi sistem dan perubahan data dari waktu ke waktu.',
            explanationEn:
                'A monitoring dashboard displays data from devices '
                'or cloud services, allowing users to observe system '
                'conditions and changes in data over time.',
          ),
        );
      }
    }

    return steps;
  }

  void _nextStep() {
    final l10n = AppLocalizations.of(context)!;
    final step = _steps[_currentStep];

    if (step.isQuiz && !_answerChecked) {
      if (_selectedAnswer == null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.selectAnswerFirst)));
        return;
      }

      setState(() {
        _answerChecked = true;
      });
      return;
    }

    if (step.isQuiz && _selectedAnswer != step.correctAnswerIndex) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.reviewExplanationReminder)));
      return;
    }

    if (_currentStep < _steps.length - 1) {
      setState(() {
        _currentStep++;
        _selectedAnswer = null;
        _answerChecked = false;
      });
      return;
    }

    Navigator.pop(context, true);
  }

  void _previousStep() {
    if (_currentStep == 0) {
      Navigator.pop(context, false);
      return;
    }

    setState(() {
      _currentStep--;
      _selectedAnswer = null;
      _answerChecked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final step = _steps[_currentStep];
    final progress = (_currentStep + 1) / _steps.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.materialMeetingTitle(widget.meetingNumber)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.materialStepProgress(
                        _currentStep + 1,
                        _steps.length,
                      ),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(8),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: SingleChildScrollView(
                key: ValueKey(_currentStep),
                padding: const EdgeInsets.all(20),
                child: _buildStepContent(step),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Row(
                children: [
                  OutlinedButton(
                    onPressed: _previousStep,
                    child: Text(
                      _currentStep == 0 ? l10n.exitButton : l10n.previousButton,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _nextStep,
                      child: Text(
                        _currentStep == _steps.length - 1
                            ? l10n.completeMaterialButton
                            : step.isQuiz && !_answerChecked
                            ? l10n.checkAnswerButton
                            : l10n.nextButton,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent(_MaterialStep step) {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;
    final isEnglish = languageCode == 'en';

    if (step.isQuiz) {
      return _buildQuiz(step);
    }

    if (step.section != null) {
      return _buildSection(step.section!);
    }

    final noticeTitle = isEnglish && step.titleEn.isNotEmpty
        ? step.titleEn
        : step.title;

    final noticeContent = isEnglish && step.contentEn.isNotEmpty
        ? step.contentEn
        : step.content;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          step.title == 'Materi belum tersedia'
              ? l10n.materialUnavailableTitle
              : noticeTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        Text(
          step.title == 'Materi belum tersedia'
              ? l10n.materialUnavailableDescription(widget.meetingNumber)
              : noticeContent,
          style: const TextStyle(fontSize: 16, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildSection(LessonSection section) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section.localizedTitle(languageCode),
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          section.localizedContent(languageCode),
          style: const TextStyle(fontSize: 16, height: 1.6),
        ),
        if (section.type == LessonSectionType.bulletList)
          ...section
              .localizedBulletItems(languageCode)
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        size: 20,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(fontSize: 15, height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        if (section.type == LessonSectionType.image &&
            section.imagePath != null) ...[
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              section.imagePath!,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                color: theme.colorScheme.surfaceContainerHighest,
                child: Text(l10n.imageUnavailable, textAlign: TextAlign.center),
              ),
            ),
          ),
          if (section.localizedCaption(languageCode) != null) ...[
            const SizedBox(height: 8),
            Text(
              section.localizedCaption(languageCode)!,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ],
    );
  }

  Widget _buildQuiz(_MaterialStep step) {
    final l10n = AppLocalizations.of(context)!;
    final isCorrect = _selectedAnswer == step.correctAnswerIndex;
    final languageCode = Localizations.localeOf(context).languageCode;
    final isEnglish = languageCode == 'en';

    final quizTitle = isEnglish && step.titleEn.isNotEmpty
        ? step.titleEn
        : step.title;

    final quizQuestion =
        isEnglish && step.questionEn != null && step.questionEn!.isNotEmpty
        ? step.questionEn!
        : step.question!;

    final quizOptions = isEnglish && step.optionsEn.isNotEmpty
        ? step.optionsEn
        : step.options;

    final quizExplanation =
        isEnglish &&
            step.explanationEn != null &&
            step.explanationEn!.isNotEmpty
        ? step.explanationEn!
        : step.explanation!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.quiz_outlined, size: 42, color: AppColors.primary),
        const SizedBox(height: 16),
        Text(
          quizTitle,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(quizQuestion, style: const TextStyle(fontSize: 17, height: 1.5)),
        const SizedBox(height: 20),
        for (int i = 0; i < quizOptions.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: _answerChecked
                  ? null
                  : () {
                      setState(() {
                        _selectedAnswer = i;
                      });
                    },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _answerChecked && i == step.correctAnswerIndex
                        ? Colors.green
                        : _selectedAnswer == i
                        ? AppColors.primary
                        : Theme.of(context).dividerColor,
                    width:
                        _selectedAnswer == i ||
                            (_answerChecked && i == step.correctAnswerIndex)
                        ? 2
                        : 1,
                  ),
                  color: _selectedAnswer == i
                      ? AppColors.primaryLight.withValues(alpha: 0.25)
                      : null,
                ),
                child: Row(
                  children: [
                    Icon(
                      _answerChecked && i == step.correctAnswerIndex
                          ? Icons.check_circle
                          : _selectedAnswer == i
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: _answerChecked && i == step.correctAnswerIndex
                          ? Colors.green
                          : AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        quizOptions[i],
                        style: const TextStyle(fontSize: 15, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (_answerChecked)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isCorrect
                  ? Colors.green.withValues(alpha: 0.10)
                  : Colors.orange.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${isCorrect ? l10n.answerCorrect : l10n.answerNotQuite} '
              '$quizExplanation',
              style: const TextStyle(height: 1.5),
            ),
          ),
      ],
    );
  }
}

class _MaterialStep {
  final String title;
  final String content;
  final LessonSection? section;
  final bool isQuiz;
  final String? question;
  final List<String> options;
  final int? correctAnswerIndex;
  final String? explanation;

  final String titleEn;
  final String contentEn;
  final String? questionEn;
  final List<String> optionsEn;
  final String? explanationEn;

  const _MaterialStep.content(this.section)
    : title = '',
      content = '',
      isQuiz = false,
      question = null,
      options = const [],
      correctAnswerIndex = null,
      explanation = null,
      titleEn = '',
      contentEn = '',
      questionEn = null,
      optionsEn = const [],
      explanationEn = null;

  const _MaterialStep.quiz({
    required this.title,
    this.titleEn = '',
    required this.question,
    this.questionEn,
    required this.options,
    this.optionsEn = const [],
    required this.correctAnswerIndex,
    required this.explanation,
    this.explanationEn,
  }) : section = null,
       content = '',
       contentEn = '',
       isQuiz = true;

  const _MaterialStep.notice({
    required this.title,
    required this.content,
    this.titleEn = '',
    this.contentEn = '',
  }) : section = null,
       isQuiz = false,
       question = null,
       options = const [],
       correctAnswerIndex = null,
       explanation = null,
       questionEn = null,
       optionsEn = const [],
       explanationEn = null;
}
