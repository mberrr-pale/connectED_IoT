import '../../models/lesson_section.dart';

const String meeting4Title = 'Dashboard Monitoring IoT';
const String meeting4TitleEn = 'IoT Monitoring Dashboard';

const List<LessonSection> meeting4Sections = [
  LessonSection(
    title: 'Pengertian dan Fungsi Dashboard Monitoring',
    titleEn: 'Definition and Functions of a Monitoring Dashboard',
    type: LessonSectionType.image,
    content:
        'Dashboard monitoring merupakan antarmuka yang digunakan '
        'untuk menampilkan data dari suatu sistem agar mudah '
        'diamati oleh pengguna.\n\n'
        'Dalam sistem IoT, dashboard dapat menampilkan data '
        'yang diterima dari perangkat atau layanan cloud. '
        'Pengguna dapat memanfaatkan informasi tersebut untuk '
        'memahami kondisi yang sedang dipantau dan melihat '
        'perubahan data dari waktu ke waktu.',
    contentEn:
        'A monitoring dashboard is an interface used to display '
        'data from a system so that users can easily observe it.\n\n'
        'In an IoT system, a dashboard can display data received '
        'from devices or cloud services. Users can use this '
        'information to understand the conditions being monitored '
        'and observe how the data changes over time.',
    imagePath: 'assets/images/materials/meeting_4/dashboard.png',
    caption: 'Contoh tampilan dashboard monitoring suhu dan kelembapan.',
    captionEn: 'An example of a temperature and humidity monitoring dashboard.',
  ),

  LessonSection(
    title: 'Bentuk Penyajian Data',
    titleEn: 'Data Presentation Formats',
    type: LessonSectionType.image,
    content:
        'Data monitoring dapat ditampilkan melalui beberapa '
        'bentuk sesuai kebutuhan pengguna.\n\n'
        '• Angka: menampilkan nilai terbaru, misalnya suhu 28 °C.\n\n'
        '• Tabel: menampilkan sejumlah data beserta waktu '
        'pembacaannya.\n\n'
        '• Grafik garis: menunjukkan perubahan data dari waktu '
        'ke waktu.\n\n'
        '• Indikator: memberikan gambaran kondisi berdasarkan '
        'batas yang telah ditentukan.\n\n'
        'Angka cocok untuk melihat nilai saat ini, sedangkan '
        'grafik membantu pengguna memahami kecenderungan '
        'perubahan data.',
    contentEn:
        'Monitoring data can be displayed in several formats '
        'depending on the users needs.\n\n'
        '• Numbers: display the latest value, for example, '
        'a temperature of 28 °C.\n\n'
        '• Tables: display multiple data entries along with '
        'their reading timestamps.\n\n'
        '• Line charts: show how data changes over time.\n\n'
        '• Indicators: provide an overview of conditions based '
        'on predefined thresholds.\n\n'
        'Numbers are suitable for viewing current values, '
        'while charts help users understand data trends.',
    imagePath: 'assets/images/materials/meeting_4/db_monitoring.png',
    caption: 'Contoh tampilan dashboard monitoring suhu dan kelembapan.',
    captionEn: 'An example of a temperature and humidity monitoring dashboard.',
  ),

  LessonSection(
    title: 'Membaca dan Menafsirkan Data Monitoring',
    titleEn: 'Reading and Interpreting Monitoring Data',
    type: LessonSectionType.text,
    content:
        'Data pada dashboard perlu dipahami, bukan hanya '
        'dilihat. Pengguna perlu mengamati nilai, waktu '
        'pembacaan, serta perubahan yang terjadi.\n\n'
        'Contohnya, apabila grafik suhu menunjukkan peningkatan '
        'dari 26 °C menjadi 29 °C, pengguna dapat menyimpulkan '
        'bahwa suhu meningkat pada rentang waktu yang ditampilkan.\n\n'
        'Namun, penyebab peningkatan suhu tidak dapat dipastikan '
        'hanya berdasarkan grafik tanpa informasi tambahan.',
    contentEn:
        'Dashboard data should be understood, not merely viewed. '
        'Users need to observe the values, reading timestamps, '
        'and any changes that occur.\n\n'
        'For example, if a temperature chart shows an increase '
        'from 26 °C to 29 °C, users can conclude that the '
        'temperature increased during the displayed time range.\n\n'
        'However, the cause of the temperature increase cannot '
        'be determined from the chart alone without additional information.',
  ),

  LessonSection(
    title: 'Hubungan Perangkat, Cloud, dan Dashboard',
    titleEn: 'Relationship Between Devices, Cloud, and Dashboard',
    type: LessonSectionType.text,
    content:
        'Sistem monitoring IoT menghubungkan beberapa komponen '
        'yang memiliki fungsi berbeda.\n\n'
        '1. Sensor membaca suhu dan kelembapan.\n\n'
        '2. ESP32 membaca dan memproses data sensor.\n\n'
        '3. Jaringan dan protokol komunikasi mengirimkan data.\n\n'
        '4. Cloud atau layanan penerima mengelola data sesuai '
        'kemampuannya.\n\n'
        '5. Dashboard menampilkan data agar dapat diamati pengguna.\n\n'
        'Dengan demikian, dashboard bukanlah sensor atau '
        'mikrokontroler. Dashboard merupakan bagian penyajian '
        'informasi dari sistem monitoring.',
    contentEn:
        'An IoT monitoring system connects several components '
        'that have different functions.\n\n'
        '1. The sensor reads temperature and humidity.\n\n'
        '2. The ESP32 reads and processes the sensor data.\n\n'
        '3. The network and communication protocol transmit the data.\n\n'
        '4. The cloud or receiving service manages the data '
        'according to its capabilities.\n\n'
        '5. The dashboard displays the data so users can observe it.\n\n'
        'Therefore, a dashboard is neither a sensor nor a '
        'microcontroller. It is the information presentation '
        'component of a monitoring system.',
  ),

  LessonSection(
    title: 'Evaluasi dan Pemecahan Masalah',
    titleEn: 'Evaluation and Troubleshooting',
    type: LessonSectionType.text,
    content:
        'Ketika dashboard tidak menampilkan data, pemeriksaan '
        'perlu dilakukan secara berurutan. Pastikan sensor '
        'menghasilkan data, ESP32 dapat membacanya, koneksi '
        'dan pengiriman berjalan, layanan penerima mendapatkan '
        'data, lalu dashboard menggunakan sumber data yang tepat.\n\n'
        'Langkah ini membantu peserta didik membedakan masalah '
        'pada pembacaan sensor, pengiriman data, penyimpanan, '
        'dan penyajian informasi.',
    contentEn:
        'When the dashboard does not display data, checks '
        'should be performed in sequence. Make sure the sensor '
        'generates data, the ESP32 can read it, the connection '
        'and transmission work correctly, the receiving service '
        'gets the data, and the dashboard uses the correct data source.\n\n'
        'This process helps students distinguish problems '
        'related to sensor reading, data transmission, storage, '
        'and information presentation.',
  ),

  LessonSection(
    title: 'Tahapan Pemeriksaan Sistem Monitoring',
    titleEn: 'Monitoring System Inspection Steps',
    type: LessonSectionType.bulletList,
    bulletItems: [
      'Periksa apakah sensor menghasilkan data suhu dan kelembapan.',
      'Pastikan ESP32 membaca data sensor dengan benar.',
      'Periksa koneksi jaringan dan proses pengiriman data.',
      'Pastikan layanan penerima mendapatkan data.',
      'Periksa apakah dashboard menggunakan sumber data yang tepat.',
      'Amati apakah nilai yang ditampilkan sesuai dengan data yang diterima.',
    ],
    bulletItemsEn: [
      'Check whether the sensor generates temperature and humidity data.',
      'Make sure the ESP32 reads the sensor data correctly.',
      'Check the network connection and data transmission process.',
      'Make sure the receiving service gets the data.',
      'Check whether the dashboard uses the correct data source.',
      'Observe whether the displayed values match the received data.',
    ],
  ),
];
