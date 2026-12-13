import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

class ReflectionPage extends StatelessWidget {
  final int meetingNumber;

  const ReflectionPage({super.key, required this.meetingNumber});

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
          'IoT is a technology that connects physical devices through '
          'networks to collect and transmit data. In a monitoring system, '
          'sensors read environmental conditions, the ESP32 processes '
          'data and controls outputs according to the program, while '
          'the network and cloud handle data transmission and storage '
          'for display on a dashboard. In Wokwi simulations, an LED is '
          'controlled through pin configuration and program instructions, '
          'with setup() used for initial configuration and loop() used '
          'to execute commands repeatedly. If the system does not work '
          'as intended, the circuit, program, network connection, and '
          'data transmission process should be checked.',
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
          'while the ESP32 reads and processes the measurements according '
          'to the program. The Serial Monitor is used to verify that '
          'sensor data has been read successfully before it is transmitted '
          'over the network. In the MQTT protocol, a publisher sends '
          'messages to a broker through a specific topic, and the broker '
          'forwards those messages to subscribers who have subscribed '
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
          'and displayed on the dashboard. Testing each stage, from sensor '
          'reading to data reception, helps identify the source of problems '
          'more accurately.',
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
          'and graphs showing changes over time. To ensure the displayed '
          'data reflects actual conditions, the dashboard must retrieve '
          'the latest data from the cloud service, map the data correctly, '
          'and update its display periodically. Testing is performed by '
          'comparing sensor readings in the Serial Monitor, data received '
          'by the cloud service, and values displayed on the dashboard. '
          'This includes verifying that temperature, humidity, and '
          'measurement timestamps are recorded accurately. If cloud '
          'integration is not yet available, sample data can still be '
          'used to learn dashboard visualization, but it does not prove '
          'that real-time monitoring is working.',
    },
  };

  String _getSummary(String languageCode, AppLocalizations l10n) {
    return _summaries[meetingNumber]?[languageCode] ??
        _summaries[meetingNumber]?['id'] ??
        l10n.reflectionUnavailable;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    final summary = _getSummary(languageCode, l10n);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reflectionTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.reflectionTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(l10n.reflectionInstruction),
          const SizedBox(height: 20),
          _buildSummaryCard(context, summary, l10n),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context,
    String summary,
    AppLocalizations l10n,
  ) {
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
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              summary,
              style: const TextStyle(height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}