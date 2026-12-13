import '../../models/lesson_section.dart';

const String meeting3Title = 'Cloud IoT Integration';
const String meeting3TitleEn = 'Cloud IoT Integration';

const List<LessonSection> meeting3Sections = [
  LessonSection(
    title: 'Pengertian dan Fungsi Cloud dalam IoT',
    titleEn: 'Definition and Functions of Cloud in IoT',
    type: LessonSectionType.image,
    content:
        'Cloud merupakan layanan komputasi yang dapat diakses '
        'melalui jaringan untuk menyimpan, mengolah, atau '
        'menyediakan data.\n\n'
        'Dalam sistem IoT, cloud dapat digunakan untuk menerima '
        'data dari perangkat, menyimpan riwayat pembacaan, dan '
        'menyediakan data agar dapat diakses oleh aplikasi lain.\n\n'
        'Contohnya, data suhu yang dibaca ESP32 dikirim ke '
        'layanan cloud. Data tersebut dapat disimpan sehingga '
        'pengguna dapat melihat perubahan suhu dari waktu ke waktu.',
    contentEn:
        'Cloud is a computing service that can be accessed '
        'through a network to store, process, or provide data.\n\n'
        'In an IoT system, cloud services can receive data from '
        'devices, store reading histories, and make data available '
        'for access by other applications.\n\n'
        'For example, temperature data measured by an ESP32 is '
        'sent to a cloud service. The data can be stored so users '
        'can observe temperature changes over time.',
    imagePath: 'assets/images/materials/meeting_3/gambarcloud.png',
    caption: 'Ilustrasi peran cloud dalam sistem monitoring IoT.',
    captionEn: 'An illustration of the role of cloud services in an IoT monitoring system.',
  ),

  LessonSection(
    title: 'Alur Data dari Perangkat ke Cloud',
    titleEn: 'Data Flow from Device to Cloud',
    type: LessonSectionType.text,
    content:
        'Dalam sistem monitoring, pengiriman data berlangsung '
        'melalui beberapa tahap. Sensor membaca suhu dan '
        'kelembapan, ESP32 mengambil serta mengolah data, '
        'kemudian perangkat terhubung ke jaringan yang diperlukan.\n\n'
        'Program mengirimkan data menggunakan protokol yang '
        'sesuai. Layanan cloud kemudian menerima data dan '
        'menyimpannya jika fitur penyimpanan tersedia.\n\n'
        'Apabila salah satu tahap mengalami masalah, data '
        'mungkin tidak muncul di layanan cloud meskipun sensor '
        'berhasil membaca kondisi lingkungan.\n\n'
        'Alur sederhana: DHT22 → ESP32 → Wi-Fi → Protokol '
        'Komunikasi → Cloud.',
    contentEn:
        'In a monitoring system, data transmission takes place '
        'through several stages. The sensor reads temperature '
        'and humidity, the ESP32 retrieves and processes the '
        'data, and then the device connects to the required network.\n\n'
        'The program sends data using an appropriate protocol. '
        'The cloud service then receives the data and stores it '
        'if storage functionality is available.\n\n'
        'If a problem occurs at any stage, the data may not '
        'appear in the cloud service even if the sensor has '
        'successfully read the environmental conditions.\n\n'
        'Basic workflow: DHT22 → ESP32 → Wi-Fi → Communication '
        'Protocol → Cloud.',
  ),

  LessonSection(
    title: 'Koneksi Perangkat ke Jaringan',
    titleEn: 'Connecting Devices to a Network',
    type: LessonSectionType.text,
    content:
        'Perangkat IoT membutuhkan koneksi jaringan untuk '
        'mengirimkan data ke layanan lain. Pada ESP32 yang '
        'mendukung Wi-Fi, program harus mengatur koneksi ke '
        'jaringan yang sesuai.\n\n'
        'Beberapa hal yang perlu diperiksa ketika koneksi '
        'bermasalah adalah konfigurasi jaringan, status '
        'koneksi, alamat layanan tujuan, dan pengaturan '
        'komunikasi.',
    contentEn:
        'IoT devices require a network connection to transmit '
        'data to other services. For ESP32 boards that support '
        'Wi-Fi, the program must configure a connection to '
        'the appropriate network.\n\n'
        'When connection problems occur, several things should '
        'be checked, including network configuration, connection '
        'status, destination service address, and communication settings.',
  ),

  LessonSection(
    title: 'Pengiriman Data Menggunakan Protokol',
    titleEn: 'Transmitting Data Using Protocols',
    type: LessonSectionType.text,
    content:
        'Data dapat dikirim menggunakan protokol komunikasi '
        'yang sesuai dengan layanan yang dipakai. Dua contoh '
        'pendekatan yang sering digunakan dalam sistem IoT '
        'adalah HTTP dan MQTT.\n\n'
        'HTTP (Hypertext Transfer Protocol) digunakan untuk '
        'komunikasi antara klien dan layanan web. ESP32 dapat '
        'mengirimkan data ke endpoint web sesuai aturan layanan.\n\n'
        'MQTT (Message Queuing Telemetry Transport) menggunakan '
        'mekanisme publish-subscribe. Perangkat mengirim pesan '
        'melalui broker, kemudian pesan diteruskan kepada '
        'subscriber yang berlangganan pada topic terkait.\n\n'
        'Pemilihan protokol harus disesuaikan dengan dukungan '
        'dan konfigurasi layanan cloud.',
    contentEn:
        'Data can be transmitted using a communication protocol '
        'that is compatible with the service being used. Two '
        'common approaches in IoT systems are HTTP and MQTT.\n\n'
        'HTTP (Hypertext Transfer Protocol) is used for '
        'communication between clients and web services. An '
        'ESP32 can send data to a web endpoint according to '
        'the service requirements.\n\n'
        'MQTT (Message Queuing Telemetry Transport) uses the '
        'publish-subscribe mechanism. A device sends messages '
        'through a broker, which then forwards them to subscribers '
        'that have subscribed to the relevant topic.\n\n'
        'The protocol must be selected according to the support '
        'and configuration of the cloud service.',
  ),

  LessonSection(
    title: 'Perbedaan HTTP dan MQTT',
    titleEn: 'Differences Between HTTP and MQTT',
    type: LessonSectionType.bulletList,
    bulletItems: [
      'HTTP: menggunakan pola permintaan dan respons antara klien dan layanan.',
      'MQTT: menggunakan mekanisme publish-subscribe melalui broker.',
      'HTTP: data dikirim ke endpoint layanan web yang sesuai.',
      'MQTT: pesan diterbitkan ke topic dan diterima oleh subscriber yang sesuai.',
      'Keduanya membutuhkan konfigurasi yang sesuai dengan layanan penerima.',
    ],
    bulletItemsEn: [
      'HTTP: uses a request-and-response pattern between clients and services.',
      'MQTT: uses a publish-subscribe mechanism through a broker.',
      'HTTP: data is sent to the appropriate web service endpoint.',
      'MQTT: messages are published to a topic and received by the relevant subscribers.',
      'Both require configuration that matches the receiving service.',
    ],
  ),

  LessonSection(
    title: 'Penerimaan dan Penyimpanan Data',
    titleEn: 'Data Reception and Storage',
    type: LessonSectionType.text,
    content:
        'Setelah data dikirim, layanan cloud perlu menerima '
        'data sesuai format dan aturan yang ditentukan. Jika '
        'layanan mendukung penyimpanan, data dapat disimpan '
        'dan digunakan untuk menampilkan riwayat pembacaan '
        'atau melakukan analisis berikutnya.\n\n'
        'Sebagai contoh, data suhu dapat dikirim secara berkala '
        'sehingga perubahan suhu ruangan dapat diamati '
        'sepanjang waktu. Fitur penyimpanan riwayat bergantung '
        'pada kemampuan dan konfigurasi layanan yang digunakan.',
    contentEn:
        'After data is transmitted, the cloud service must '
        'receive it according to the specified format and rules. '
        'If the service supports storage, the data can be saved '
        'and used to display reading histories or perform further analysis.\n\n'
        'For example, temperature data can be sent periodically '
        'so changes in room temperature can be observed over time. '
        'The availability of historical data storage depends on '
        'the capabilities and configuration of the service being used.',
  ),

  LessonSection(
    title: 'Analisis Masalah Pengiriman Data',
    titleEn: 'Analyzing Data Transmission Problems',
    type: LessonSectionType.text,
    content:
        'Data yang tidak muncul pada cloud belum tentu '
        'disebabkan oleh sensor yang rusak. Gangguan dapat '
        'terjadi pada tahap pembacaan sensor, koneksi jaringan, '
        'pengiriman data, maupun penerimaan oleh layanan cloud.\n\n'
        'Pemeriksaan perlu dilakukan secara bertahap agar '
        'sumber masalah dapat diketahui dengan lebih tepat.',
    contentEn:
        'Data that does not appear in the cloud is not '
        'necessarily caused by a faulty sensor. Problems may '
        'occur during sensor reading, network connection, '
        'data transmission, or data reception by the cloud service.\n\n'
        'Checks should be performed step by step to identify '
        'the source of the problem more accurately.',
  ),

  LessonSection(
    title: 'Langkah Pemeriksaan Pengiriman Data',
    titleEn: 'Steps for Checking Data Transmission',
    type: LessonSectionType.bulletList,
    bulletItems: [
      'Pastikan sensor menghasilkan data dengan benar.',
      'Periksa apakah ESP32 berhasil membaca data sensor.',
      'Periksa status koneksi jaringan.',
      'Pastikan alamat layanan atau endpoint sudah sesuai.',
      'Periksa protokol dan format data yang dikirim.',
      'Pastikan autentikasi dan izin akses sudah benar.',
      'Pastikan layanan cloud menerima data yang dikirim.',
    ],
    bulletItemsEn: [
      'Make sure the sensor generates data correctly.',
      'Check whether the ESP32 successfully reads the sensor data.',
      'Check the network connection status.',
      'Make sure the service address or endpoint is correct.',
      'Check the protocol and format of the transmitted data.',
      'Make sure authentication and access permissions are configured correctly.',
      'Make sure the cloud service receives the transmitted data.',
    ],
  ),
];
