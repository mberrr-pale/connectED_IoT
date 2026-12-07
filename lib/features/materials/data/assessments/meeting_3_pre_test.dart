const List<Map<String, dynamic>> meeting3PreTestQuestions = [
  {
    'question': 'Apa yang dimaksud dengan cloud dalam sistem IoT?',
    'options': [
      'Komponen yang membaca suhu secara langsung',
      'Pin pada mikrokontroler untuk menghubungkan sensor',
      'Layanan komputasi melalui jaringan yang dapat digunakan untuk menerima atau menyimpan data',
      'Program yang hanya mengatur kedipan LED',
    ],
    'correctAnswer': 2,
  },
  {
    'question': 'Apa tujuan mengirim data sensor ke cloud?',
    'options': [
      'Agar data dapat diakses atau dikelola melalui layanan jaringan sesuai konfigurasi',
      'Agar sensor tidak perlu melakukan pengukuran',
      'Agar ESP32 tidak membutuhkan program',
      'Agar semua data hanya dapat dilihat melalui kabel USB',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Data suhu telah tampil pada Serial Monitor. Hal ini paling kuat menunjukkan bahwa ...',
    'options': [
      'Dashboard pasti sudah menerima data',
      'Cloud sudah menyimpan semua data',
      'Koneksi internet dan broker pasti berjalan',
      'Proses pembacaan data pada perangkat lokal setidaknya telah menghasilkan keluaran yang dapat diamati',
    ],
    'correctAnswer': 3,
  },
  {
    'question':
        'Komponen yang umumnya dibutuhkan ESP32 untuk mengirim data ke layanan cloud melalui internet adalah ...',
    'options': [
      'LED dan resistor saja',
      'Koneksi jaringan serta konfigurasi komunikasi ke layanan tujuan',
      'Sensor kedua yang selalu identik',
      'Program dashboard yang berjalan pada monitor komputer',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Jika data tidak muncul di cloud, langkah awal yang paling membantu adalah ...',
    'options': [
      'Memeriksa seluruh proses secara berurutan dari pembacaan sensor hingga pengiriman data',
      'Mengganti semua komponen tanpa pengujian',
      'Membuat grafik baru dan menganggap data telah terkirim',
      'Menghapus kode pembacaan sensor',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Dalam integrasi IoT, informasi seperti alamat server, port, topik, atau kredensial layanan digunakan untuk ...',
    'options': [
      'Mengukur suhu dan kelembapan',
      'Mengatur nyala LED secara langsung',
      'Mengonfigurasi koneksi dan komunikasi dengan layanan tujuan',
      'Menggantikan fungsi ESP32 sebagai pengendali',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Apa perbedaan utama Serial Monitor dan layanan cloud pada proyek IoT?',
    'options': [
      'Serial Monitor selalu menyimpan data online, sedangkan cloud hanya lokal',
      'Serial Monitor digunakan untuk mengganti sensor, sedangkan cloud mengendalikan pin',
      'Keduanya hanya digunakan untuk mengedit kode',
      'Serial Monitor membantu mengamati keluaran lokal, sedangkan cloud menyediakan layanan data melalui jaringan',
    ],
    'correctAnswer': 3,
  },
  {
    'question':
        'Selain menerima data dari perangkat IoT, fungsi penting layanan cloud dalam sistem monitoring adalah ...',
    'options': [
      'Menyimpan riwayat pembacaan dan menyediakan data',
      'Mengubah sensor analog menjadi mikrokontroler utama',
      'Menggantikan kabel daya listrik pada papan ESP32',
      'Mengukur suhu ruangan secara langsung tanpa sensor',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Urutan alur data dari perangkat hingga sampai ke layanan cloud pada sistem monitoring adalah ...',
    'options': [
      'Wi-Fi → DHT22 → Cloud → ESP32 → Protokol',
      'ESP32 → Wi-Fi → DHT22 → Protokol → Cloud',
      'DHT22 → ESP32 → Wi-Fi → Protokol → Cloud',
      'Cloud → Protokol → Wi-Fi → ESP32 → DHT22',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Sebelum ESP32 dapat mengirimkan data suhu ke layanan cloud melalui internet, hal pertama yang perlu diatur adalah ...',
    'options': [
      'Warna grafik batang pada layar dashboard',
      'Koneksi jaringan Wi-Fi pada program ESP32',
      'Jumlah LED tambahan pada rangkaian sensor',
      'Ukuran huruf pada jendela Serial Monitor',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Kepanjangan dari protokol komunikasi HTTP yang sering digunakan pada layanan web IoT adalah ...',
    'options': [
      'High Telemetry Transfer Program',
      'Host Terminal Transport Protocol',
      'Hypertext Transmission Tool Path',
      'Hypertext Transfer Protocol',
    ],
    'correctAnswer': 3,
  },
  {
    'question':
        'Cara kerja protokol HTTP dalam mengirimkan data dari perangkat IoT ke layanan web menggunakan pola ...',
    'options': [
      'Permintaan dan respons antara klien dan layanan',
      'Publish dan subscribe melalui broker perantara',
      'Pembacaan pin analog secara berulang di setup()',
      'Penyimpanan data sementara pada kabel serial USB',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Dalam pengiriman data menggunakan HTTP, tujuan pengiriman data pada layanan web disebut ...',
    'options': [
      'Topic broker',
      'Endpoint layanan',
      'Serial port',
      'Pin digital',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Dasar utama dalam memilih protokol HTTP atau MQTT saat menghubungkan ESP32 ke cloud adalah ...',
    'options': [
      'Dukungan dan konfigurasi layanan cloud yang dipakai',
      'Warna kabel jumper yang terpasang pada breadboard',
      'Merek laptop yang digunakan untuk menulis program',
      'Bentuk fisik kemasan sensor suhu yang tersedia',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Agar layanan cloud dapat menerima data yang dikirim ESP32 dengan benar, data harus dikirim sesuai dengan ...',
    'options': [
      'Kecepatan kedipan lampu LED pada papan',
      'Format dan aturan yang ditentukan layanan',
      'Jumlah baris komentar di dalam program',
      'Jenis font yang dipilih pada Arduino IDE',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Kemampuan layanan cloud untuk menyimpan riwayat data suhu dari waktu ke waktu bergantung pada ...',
    'options': [
      'Panjang kabel USB yang terhubung ke komputer',
      'Suhu ruangan saat pertama kali alat dinyalakan',
      'Fitur penyimpanan dan konfigurasi layanan tersebut',
      'Jumlah sensor cahaya yang terpasang di rangkaian',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Jika koneksi jaringan ESP32 ke internet bermasalah, hal yang paling relevan untuk diperiksa adalah ...',
    'options': [
      'Konfigurasi jaringan dan status koneksi Wi-Fi',
      'Warna wadah pelindung sensor suhu ruangan',
      'Ukuran tombol simpan pada antarmuka dashboard',
      'Jumlah variabel teks yang tidak terpakai',
    ],
    'correctAnswer': 0,
  },
  {
    'question':
        'Dalam pemeriksaan pengiriman data ke cloud, tujuan memastikan autentikasi dan izin akses adalah ...',
    'options': [
      'Mempercepat pembacaan suhu oleh sensor DHT22',
      'Mengubah protokol HTTP menjadi sinyal ultrasonik',
      'Memastikan perangkat berhak mengirim ke layanan',
      'Menghapus kebutuhan koneksi internet pada ESP32',
    ],
    'correctAnswer': 2,
  },
  {
    'question':
        'Ketika data tidak muncul di cloud, memeriksa apakah sensor menghasilkan data yang benar bertujuan untuk ...',
    'options': [
      'Mengganti seluruh komponen tanpa mencari sumbernya',
      'Memastikan sumber data awal sudah berjalan baik',
      'Menonaktifkan layanan penyimpanan riwayat di server',
      'Menghilangkan peran mikrokontroler dalam sistem',
    ],
    'correctAnswer': 1,
  },
  {
    'question':
        'Mengapa gangguan pengiriman data ke cloud tidak selalu berarti sensor mengalami kerusakan?',
    'options': [
      'Karena sensor tidak berperan dalam membaca lingkungan',
      'Karena cloud hanya menerima data dari komputer pribadi',
      'Karena masalah dapat terjadi di jaringan atau konfigurasi',
      'Karena ESP32 selalu menghasilkan data tanpa bantuan sensor',
    ],
    'correctAnswer': 2,
  },
];