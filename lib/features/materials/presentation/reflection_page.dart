import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

class ReflectionPage extends StatelessWidget {
  final int meetingNumber;
  final List<Map<String, dynamic>> questions;
  final List<int?> answers;

  const ReflectionPage({
    super.key,
    required this.meetingNumber,
    required this.questions,
    required this.answers,
  });

  static const Map<int, Map<String, String>> _summaries = {
    1: {
      'id':
          'IoT merupakan teknologi yang menghubungkan perangkat fisik '
          'melalui jaringan untuk mengumpulkan dan mengirimkan data. '
          'Dalam sistem monitoring, sensor membaca kondisi lingkungan, '
          'ESP32 memproses data dan mengendalikan keluaran sesuai program, '
          'sedangkan jaringan dan cloud berperan dalam pengiriman serta '
          'penyimpanan data untuk ditampilkan pada dashboard. Pada simulasi '
          'Wokwi, LED dikendalikan melalui pengaturan pin dan instruksi '
          'program, dengan setup() untuk inisialisasi awal dan loop() '
          'untuk menjalankan perintah secara berulang. Jika sistem tidak '
          'berjalan sesuai tujuan, pemeriksaan dilakukan pada rangkaian, '
          'program, koneksi jaringan, dan proses pengiriman data.',
      'en':
          'The Internet of Things (IoT) is a technology that connects '
          'physical devices through networks to collect and transmit data. '
          'In a monitoring system, sensors read environmental conditions, '
          'while the ESP32 processes data and controls outputs according '
          'to the program. Networks and cloud services handle data '
          'transmission and storage so the information can be displayed '
          'on a dashboard. In Wokwi simulations, LEDs are controlled '
          'through pin configurations and program instructions, with '
          'setup() used for initial configuration and loop() used to '
          'execute instructions repeatedly. If the system does not work '
          'as intended, check the circuit, program, network connection, '
          'and data transmission process.',
    },
    2: {
      'id':
          'DHT22 berfungsi mengukur suhu dan kelembapan lingkungan, '
          'sedangkan ESP32 membaca dan memproses hasil pengukuran sesuai '
          'program. Serial Monitor digunakan untuk memastikan data sensor '
          'berhasil dibaca sebelum dikirim melalui jaringan. Pada protokol '
          'MQTT, publisher mengirim pesan ke broker melalui topik tertentu, '
          'kemudian broker meneruskan pesan kepada subscriber yang '
          'berlangganan pada topik tersebut. Jika data berhasil muncul '
          'di Serial Monitor tetapi tidak diterima oleh aplikasi, '
          'pemeriksaan perlu dilakukan pada koneksi jaringan, konfigurasi '
          'broker, alamat dan port, autentikasi jika diperlukan, serta '
          'kesesuaian topik MQTT.',
      'en':
          'The DHT22 measures environmental temperature and humidity, '
          'while the ESP32 reads and processes the measurement results '
          'according to the program. The Serial Monitor is used to verify '
          'that sensor data is read successfully before it is transmitted '
          'over the network. In the MQTT protocol, a publisher sends '
          'messages to a broker through a specific topic. The broker then '
          'forwards those messages to subscribers that have subscribed '
          'to that topic. If data appears in the Serial Monitor but is '
          'not received by the application, check the network connection, '
          'broker configuration, address and port, authentication if '
          'required, and MQTT topic consistency.',
    },
    3: {
      'id':
          'Integrasi cloud menghubungkan ESP32 dengan layanan daring agar '
          'data sensor dapat dikirim dan diterima untuk keperluan monitoring. '
          'Keberhasilan pembacaan sensor melalui Serial Monitor belum '
          'menjamin data berhasil sampai ke cloud, sehingga koneksi jaringan, '
          'konfigurasi layanan, alamat dan port, autentikasi, serta proses '
          'pengiriman perlu diperiksa. Pada komunikasi MQTT, kesesuaian '
          'topik dan konfigurasi publisher, broker, serta subscriber juga '
          'perlu diperhatikan. Selain itu, format data harus sesuai dengan '
          'kebutuhan layanan penerima agar dapat diproses dan ditampilkan '
          'pada dashboard. Pengujian secara bertahap dari pembacaan sensor '
          'hingga penerimaan data membantu menemukan sumber masalah '
          'dengan lebih tepat.',
      'en':
          'Cloud integration connects the ESP32 to online services so '
          'sensor data can be transmitted and received for monitoring. '
          'Successfully reading sensor data through the Serial Monitor '
          'does not guarantee that the data has reached the cloud. '
          'Therefore, the network connection, service configuration, '
          'address and port, authentication, and transmission process '
          'must be checked. In MQTT communication, topic consistency '
          'and the configuration of the publisher, broker, and subscriber '
          'must also be considered. In addition, the data format must '
          'match the receiving service requirements so it can be processed '
          'and displayed on a dashboard. Testing each stage, from sensor '
          'reading to data reception, helps identify problems more accurately.',
    },
    4: {
      'id':
          'Dashboard monitoring digunakan untuk menampilkan data sensor '
          'dalam bentuk nilai terkini dan grafik perubahan dari waktu ke '
          'waktu. Agar data yang ditampilkan sesuai dengan kondisi sebenarnya, '
          'dashboard harus mengambil data terbaru dari layanan cloud, '
          'memetakan data dengan benar, dan memperbarui tampilannya secara '
          'berkala. Pengujian dilakukan dengan membandingkan hasil pembacaan '
          'sensor pada Serial Monitor, data yang diterima layanan cloud, '
          'dan nilai yang ditampilkan pada dashboard, termasuk memastikan '
          'data suhu, kelembapan, serta waktu pengukuran tercatat dengan '
          'tepat. Jika integrasi cloud belum tersedia, data contoh tetap '
          'dapat digunakan untuk mempelajari visualisasi dashboard, tetapi '
          'belum membuktikan bahwa pemantauan berjalan secara langsung.',
      'en':
          'A monitoring dashboard displays sensor data as current values '
          'and graphs showing changes over time. To ensure that the '
          'displayed data reflects actual conditions, the dashboard must '
          'retrieve the latest data from the cloud service, map the data '
          'correctly, and refresh its display periodically. Testing is '
          'performed by comparing sensor readings in the Serial Monitor, '
          'data received by the cloud service, and values displayed on '
          'the dashboard. This includes verifying that temperature, '
          'humidity, and measurement timestamps are recorded accurately. '
          'If cloud integration is not yet available, sample data can '
          'still be used to study dashboard visualization, but it does '
          'not demonstrate real-time monitoring.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    final summary =
        _summaries[meetingNumber]?[languageCode] ??
        _summaries[meetingNumber]?['id'] ??
        l10n.reflectionSummary;

    final correctCount = questions.asMap().entries.where((entry) {
      final index = entry.key;
      return index < answers.length &&
          answers[index] == entry.value['correctAnswer'];
    }).length;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reflectionTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.postTestDiscussion,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(l10n.reflectionInstruction),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.fact_check_outlined, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.yourAnswerResult),
                        Text(
                          l10n.correctAnswerCount(
                            correctCount,
                            questions.length,
                          ),
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < questions.length; i++)
            _buildQuestionCard(context, i),
          const SizedBox(height: 12),
          _buildSummaryCard(context, summary),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            icon: const Icon(Icons.check_circle_outline),
            label: Text(l10n.understoodButton),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(BuildContext context, int index) {
    final l10n = AppLocalizations.of(context)!;
    final question = questions[index];
    final options = List<String>.from(question['options'] as List);
    final correctAnswer = question['correctAnswer'] as int;
    final selectedAnswer = index < answers.length ? answers[index] : null;

    final isCorrect = selectedAnswer != null && selectedAnswer == correctAnswer;

    final statusColor = isCorrect
        ? const Color(0xFF16834A)
        : const Color(0xFFC0392B);

    final statusBackground = isCorrect
        ? const Color(0xFFE4F6EC)
        : const Color(0xFFFCE8E6);

    final answerText = selectedAnswer == null
        ? l10n.unanswered
        : selectedAnswer >= 0 && selectedAnswer < options.length
        ? l10n.yourAnswer(
            '${String.fromCharCode(65 + selectedAnswer)}. '
            '${options[selectedAnswer]}',
          )
        : l10n.yourAnswer('-');

    final explanation =
        question['explanation'] as String? ?? l10n.explanationUnavailable;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.questionProgress(index + 1, questions.length),
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: statusColor,
                ),
                const SizedBox(width: 6),
                Text(
                  isCorrect ? l10n.correct : l10n.incorrect,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(question['question'] as String),
            const SizedBox(height: 12),
            Text(
              answerText,
              style: TextStyle(
                color: statusColor,
                fontSize: 15,
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: statusBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.answerExplanation,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(explanation, style: const TextStyle(height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, String summary) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.menu_book_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.reflectionSummary,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(summary, style: const TextStyle(height: 1.6)),
          ],
        ),
      ),
    );
  }
}
