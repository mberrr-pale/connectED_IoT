const List<Map<String, dynamic>> meeting2PreTestQuestions = [
  {
    'question': 'Apa fungsi sensor dalam sistem IoT?',
    'options': [
      'Mengubah tampilan data menjadi grafik',
      'Membaca kondisi atau perubahan dari lingkungan fisik',
      'Menyimpan semua data secara permanen',
      'Menentukan jalur internet secara otomatis',
    ],
    'correctAnswer': 1,
  },
  {
    'question': 'Sensor DHT22 umumnya digunakan untuk mengukur ...',
    'options': [
      'Jarak dan kecepatan',
      'Cahaya dan suara',
      'Tekanan dan ketinggian',
      'Suhu dan kelembapan',
    ],
    'correctAnswer': 3,
  },
  {
    'question':
        'Pada rangkaian ESP32 dan DHT22, perangkat yang memproses data hasil pembacaan sensor adalah ...',
    'options': [
      'ESP32',
      'Dashboard',
      'Kabel USB saja',
      'Cloud',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Apa kegunaan Serial Monitor saat mengembangkan program ESP32?',
    'options': [
      'Mengganti sensor dengan perangkat lunak',
      'Menghubungkan ESP32 langsung ke semua cloud',
      'Melihat informasi atau data yang dikirim program melalui komunikasi serial',
      'Membuat rangkaian elektronik secara otomatis',
    ],
    'correctAnswer': 2,
  },
  {
    'question': 'Mengapa perangkat IoT memerlukan protokol komunikasi?',
    'options': [
      'Agar semua perangkat memakai jenis sensor yang sama',
      'Agar perangkat dapat bertukar data berdasarkan aturan komunikasi yang disepakati',
      'Agar program tidak memerlukan mikrokontroler',
      'Agar semua data selalu tersimpan di perangkat sensor',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'MQTT dikenal sebagai protokol komunikasi yang menggunakan pola ...',
    'options': [
      'Publish dan subscribe melalui broker',
      'Penyimpanan file melalui folder lokal',
      'Pengiriman daya listrik melalui kabel',
      'Pengolahan gambar pada sensor',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Ketika nilai suhu berubah pada simulasi DHT22, tindakan yang paling tepat untuk mengamati hasil pembacaan adalah ...',
    'options': [
      'Mengubah nama proyek saja',
      'Menutup program sebelum membaca hasil',
      'Menghapus konfigurasi sensor',
      'Menjalankan simulasi dan memeriksa nilai pada Serial Monitor',
    ],
    'correctAnswer': 3,
  },
  {
    'question':
        'Dalam sistem IoT, peran utama sensor sebelum data diproses oleh mikrokontroler adalah ...',
    'options': [
      'Menjadi sumber data dari kondisi lingkungan',
      'Menyimpan riwayat suhu pada server jarak jauh',
      'Menggantikan fungsi jaringan nirkabel Wi-Fi',
      'Menampilkan grafik garis pada layar ponsel',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Sensor yang bekerja dengan cara mengubah nilai resistansinya sesuai intensitas cahaya adalah ...',
    'options': [
      'DHT22',
      'PIR',
      'LDR',
      'HC-SR04',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Sensor yang memanfaatkan gelombang ultrasonik untuk memperkirakan jarak suatu objek adalah ...',
    'options': [
      'LDR',
      'HC-SR04',
      'DHT22',
      'PIR',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Sensor PIR (Passive Infrared) digunakan dalam sistem elektronik untuk mendeteksi ...',
    'options': [
      'Kadar uap air di udara terbuka',
      'Tingkat kecerahan cahaya matahari',
      'Jarak pantulan gelombang bunyi',
      'Pergerakan melalui radiasi inframerah',
    ],
    'correctAnswer': 3,
  },
  {
    'question':
        'Contoh penerapan sensor cahaya LDR yang sering dijumpai dalam kehidupan sehari-hari adalah ...',
    'options': [
      'Alat ukur kadar kelembapan tanah kebun',
      'Lampu otomatis yang menyala saat gelap',
      'Sistem parkir pendeteksi jarak kendaraan',
      'Pendeteksi suhu ruangan berpendingin',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Urutan alur pembacaan data sensor pada proyek monitoring sebelum dikirim ke jaringan adalah ...',
    'options': [
      'Serial Monitor → ESP32 → DHT22',
      'ESP32 → Serial Monitor → DHT22',
      'DHT22 → ESP32 → Serial Monitor',
      'DHT22 → Serial Monitor → ESP32',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Fasilitas pada Arduino IDE yang berfungsi menampilkan data atau pesan dari program saat ESP32 berjalan adalah ...',
    'options': [
      'Serial Monitor',
      'Cloud Dashboard',
      'MQTT Broker',
      'Port Analog',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Kepanjangan dari protokol komunikasi MQTT yang umum digunakan dalam sistem IoT adalah ...',
    'options': [
      'Message Queue Transfer Terminal',
      'Modern Quick Telemetry Transport',
      'Message Queuing Telemetry Transport',
      'Micro Query Transmission Tool',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Dalam komunikasi MQTT, perangkat atau aplikasi yang bertugas mengirimkan pesan ke broker disebut ...',
    'options': [
      'Subscriber',
      'Publisher',
      'Sensor',
      'Client',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Komponen pada arsitektur MQTT yang menjadi perantara untuk menerima dan meneruskan pesan adalah ...',
    'options': [
      'Topic',
      'Publisher',
      'Subscriber',
      'Broker',
    ],
    'correctAnswer': 3,
  },
  {
    'question':
        'Dalam MQTT, pihak yang berlangganan pada jalur tertentu untuk menerima pesan dari broker disebut ...',
    'options': [
      'Subscriber',
      'Publisher',
      'Mikrokontroler',
      'Transmitter',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Fungsi topic seperti "ruangan/suhu" dalam pertukaran pesan menggunakan protokol MQTT adalah ...',
    'options': [
      'Menyimpan cadangan kode program di mikrokontroler',
      'Mengubah sinyal analog menjadi data suhu digital',
      'Mengelompokkan jalur pesan agar sesuai sasaran',
      'Mempercepat koneksi kabel USB ke komputer',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Jika nilai suhu DHT22 sudah muncul di Serial Monitor, hal tersebut menunjukkan bahwa ...',
    'options': [
      'Data suhu pasti sudah masuk ke layanan cloud',
      'Pembacaan sensor oleh ESP32 berjalan secara lokal',
      'Broker MQTT telah meneruskan pesan ke pengguna',
      'Dashboard web otomatis menampilkan grafik suhu',
    ],
    'correctAnswer': 1,
  },
];