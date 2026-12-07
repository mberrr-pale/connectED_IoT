const List<Map<String, dynamic>> meeting2PostTestQuestions = [
  {
    'id': 1,
    'question':
        'Dalam sistem monitoring ruangan, DHT22 menunjukkan nilai suhu dan kelembapan. Data tersebut merupakan ...',
    'options': [
      'Perintah untuk menyalakan sensor',
      'Data hasil pengukuran kondisi fisik',
      'Alamat IP ESP32',
      'Informasi autentikasi cloud',
    ],
    'correctAnswer': 1,
    'explanation':
        'Data tersebut merupakan hasil pengukuran kondisi fisik lingkungan, karena DHT22 membaca suhu dan kelembapan udara lalu menghasilkan nilai yang dapat dibaca dan diproses oleh ESP32.',
  },
  {
    'id': 2,
    'question':
        'ESP32 berjalan, tetapi Serial Monitor tidak menampilkan nilai dari DHT22. Pemeriksaan yang paling relevan adalah ...',
    'options': [
      'Warna latar belakang dashboard',
      'Nama pengguna pada cloud',
      'Kesesuaian pin sensor, konfigurasi program, dan inisialisasi sensor',
      'Ukuran layar komputer',
    ],
    'correctAnswer': 2,
    'explanation':
        'Pemeriksaan perlu difokuskan pada kesesuaian pin sensor, konfigurasi program, dan inisialisasi DHT22, karena kesalahan pada rangkaian atau pengaturan program dapat menyebabkan ESP32 gagal membaca data dari sensor.',
  },
  {
    'id': 3,
    'question':
        'Apa yang paling tepat menjelaskan hubungan antara sensor dan ESP32?',
    'options': [
      'Sensor mengukur kondisi fisik, kemudian ESP32 membaca dan memproses hasilnya sesuai program',
      'ESP32 mengukur suhu secara langsung tanpa sensor',
      'Sensor menyimpan program yang dijalankan ESP32',
      'ESP32 hanya berfungsi untuk menampilkan grafik',
    ],
    'correctAnswer': 0,
    'explanation':
        'Sensor bertugas mengukur kondisi fisik lingkungan, sedangkan ESP32 membaca dan memproses hasil pengukuran sesuai instruksi program. Data dari sensor menjadi masukan bagi ESP32 untuk diolah lebih lanjut.',
  },
  {
    'id': 4,
    'question':
        'Mengapa nilai sensor perlu diperiksa terlebih dahulu melalui Serial Monitor sebelum dikirim ke cloud?',
    'options': [
      'Agar perangkat tidak perlu menggunakan jaringan',
      'Agar data otomatis tersimpan di dashboard',
      'Agar MQTT dapat dihapus dari program',
      'Untuk memastikan proses pembacaan sensor bekerja sebelum menelusuri masalah komunikasi jaringan',
    ],
    'correctAnswer': 3,
    'explanation':
        'Nilai sensor perlu diperiksa melalui Serial Monitor untuk memastikan proses pembacaan data berjalan dengan baik sebelum menguji komunikasi jaringan. Dengan begitu, jika data tidak sampai ke cloud, pemeriksaan dapat difokuskan pada proses pengiriman tanpa mengabaikan kemungkinan masalah pada pembacaan sensor.',
  },
  {
    'id': 5,
    'question':
        'Dalam MQTT, perangkat yang menerbitkan data suhu ke topik tertentu disebut ...',
    'options': [
      'Subscriber',
      'Publisher',
      'Dashboard designer',
      'Database administrator',
    ],
    'correctAnswer': 1,
    'explanation':
        'Perangkat tersebut disebut publisher, karena publisher merupakan pihak yang mengirimkan pesan, misalnya data suhu dari ESP32 ke broker MQTT melalui topik yang ditentukan.',
  },
  {
    'id': 6,
    'question': 'Pada arsitektur MQTT, fungsi broker adalah ...',
    'options': [
      'Mengukur suhu dan kelembapan secara langsung',
      'Mengubah rangkaian ESP32 menjadi sensor',
      'Menerima pesan dari publisher dan meneruskannya kepada subscriber yang sesuai',
      'Menggantikan semua program pada mikrokontroler',
    ],
    'correctAnswer': 2,
    'explanation':
        'Broker berfungsi menerima pesan dari publisher dan meneruskannya kepada subscriber yang sesuai. Broker menjadi perantara komunikasi sehingga perangkat penerima tidak harus berkomunikasi secara langsung dengan perangkat pengirim.',
  },
  {
    'id': 7,
    'question':
        'Sebuah aplikasi berlangganan pada topik ruangan/suhu. Data suhu dapat diterima jika ...',
    'options': [
      'Publisher mengirim pesan pada topik yang sesuai dan broker meneruskannya kepada subscriber',
      'Sensor terhubung ke LED tanpa ESP32',
      'Dashboard hanya membuka gambar statis',
      'Publisher dan subscriber menggunakan nama topik yang berbeda',
    ],
    'correctAnswer': 0,
    'explanation':
        'Data suhu dapat diterima ketika publisher mengirimkan pesan melalui topik ruangan/suhu dan broker meneruskannya kepada aplikasi yang berlangganan pada topik tersebut. Kesamaan topik penting agar pesan dapat disalurkan kepada penerima yang tepat.',
  },
  {
    'id': 8,
    'question':
        'ESP32 berhasil membaca data DHT22, tetapi aplikasi MQTT tidak menerima data. Penyebab yang paling masuk akal adalah ...',
    'options': [
      'Suhu ruangan terlalu rendah untuk dibaca sensor',
      'LED tidak berkedip satu detik sekali',
      'Nama variabel suhu terlalu pendek',
      'Konfigurasi broker, koneksi jaringan, topik, atau proses publish bermasalah',
    ],
    'correctAnswer': 3,
    'explanation':
        'Masalah kemungkinan terdapat pada konfigurasi broker, koneksi jaringan, topik, atau proses publish, karena keberhasilan membaca sensor belum menjamin data berhasil dikirim. Komunikasi MQTT juga bergantung pada koneksi dan konfigurasi pengiriman pesan yang tepat.',
  },
  {
    'id': 9,
    'question':
        'Mengapa nama topik MQTT perlu diperhatikan ketika mengirim dan menerima data?',
    'options': [
      'Topik menentukan warna grafik yang digunakan',
      'Topik membantu mengelompokkan pesan agar publisher dan subscriber menggunakan kanal pesan yang sesuai',
      'Topik menggantikan alamat jaringan dan koneksi broker',
      'Topik menentukan pin fisik sensor pada ESP32',
    ],
    'correctAnswer': 1,
    'explanation':
        'Topik membantu mengelompokkan pesan agar publisher dan subscriber menggunakan kanal pesan yang sesuai. Topik menjadi acuan bagi broker untuk meneruskan pesan kepada subscriber yang berlangganan pada topik tersebut.',
  },
  {
    'id': 10,
    'question':
        'Dalam simulasi monitoring, nilai suhu berubah di Serial Monitor tetapi tidak muncul pada layanan penerima MQTT. Urutan pemeriksaan yang paling tepat adalah ...',
    'options': [
      'Membuat dashboard baru tanpa memeriksa komunikasi',
      'Mengganti DHT22 meskipun pembacaannya benar',
      'Memeriksa koneksi jaringan, alamat dan port broker, autentikasi jika diperlukan, serta nama topik',
      'Menghapus semua data sensor dan menghentikan simulasi',
    ],
    'correctAnswer': 2,
    'explanation':
        'Pemeriksaan sebaiknya dimulai dari koneksi jaringan, dilanjutkan dengan alamat dan port broker, autentikasi jika diperlukan, serta kesesuaian nama topik dan proses publish. Karena perubahan nilai suhu sudah terlihat di Serial Monitor, pembacaan sensor telah menghasilkan data sehingga pemeriksaan selanjutnya perlu difokuskan pada jalur komunikasi MQTT.',
  },
  {
    'id': 11,
    'question':
        'Sebuah lampu taman otomatis dirancang agar menyala saat kondisi lingkungan mulai gelap. Sensor yang paling sesuai untuk mendeteksi intensitas cahaya tersebut adalah ...',
    'options': [
      'LDR (Light Dependent Resistor)',
      'HC-SR04',
      'DHT22',
      'PIR (Passive Infrared)',
    ],
    'correctAnswer': 0,
    'explanation':
        'LDR (Light Dependent Resistor) adalah sensor cahaya yang nilai resistansinya berubah sesuai dengan intensitas cahaya di lingkungan sekitar, sehingga sering digunakan pada sistem lampu otomatis.',
  },
  {
    'id': 12,
    'question':
        'Sensor jarak HC-SR04 banyak digunakan pada sistem parkir dan robot penghindar rintangan. Cara kerja sensor ini dalam memperkirakan jarak objek adalah ...',
    'options': [
      'Mengukur perubahan resistansi akibat intensitas cahaya',
      'Mendeteksi kadar uap air di udara',
      'Menggunakan gelombang ultrasonik berdasarkan waktu tempuh gelombang yang dipantulkan kembali',
      'Mengukur radiasi inframerah dari tubuh manusia',
    ],
    'correctAnswer': 2,
    'explanation':
        'HC-SR04 menggunakan gelombang ultrasonik untuk memperkirakan jarak antara sensor dan objek berdasarkan waktu tempuh gelombang yang dipantulkan kembali ke sensor.',
  },
  {
    'id': 13,
    'question':
        'Pernyataan yang paling tepat mengenai cara kerja sensor gerak PIR (Passive Infrared) adalah ...',
    'options': [
      'Mengukur jarak objek secara pasti dalam satuan sentimeter',
      'Mendeteksi perubahan radiasi inframerah dari objek, seperti manusia, di area tertentu',
      'Mengukur suhu dan kelembapan udara secara bersamaan',
      'Menghitung tingkat kecerahan cahaya matahari',
    ],
    'correctAnswer': 1,
    'explanation':
        'Sensor PIR tidak mengukur jarak secara langsung, melainkan mendeteksi adanya pergerakan di area tertentu melalui perubahan radiasi inframerah dari objek seperti manusia.',
  },
  {
    'id': 14,
    'question':
        'Jika sebuah proyek bertujuan mengukur jarak kendaraan di area parkir sekaligus memantau suhu ruangan, kombinasi sensor yang paling tepat adalah ...',
    'options': [
      'LDR dan PIR',
      'PIR dan DHT22',
      'LDR dan DHT22',
      'HC-SR04 dan DHT22',
    ],
    'correctAnswer': 3,
    'explanation':
        'HC-SR04 digunakan untuk mengukur jarak objek (seperti pada sistem parkir), sedangkan DHT22 digunakan untuk mengukur suhu dan kelembapan udara ruangan.',
  },
  {
    'id': 15,
    'question':
        'Apa fungsi utama fasilitas Serial Monitor pada Arduino IDE saat mengembangkan proyek sensor dengan ESP32?',
    'options': [
      'Menampilkan pesan atau data dari program saat perangkat berjalan untuk memeriksa kinerja sensor dan program',
      'Mengirimkan data langsung ke dashboard web tanpa koneksi internet',
      'Menggantikan peran mikrokontroler dalam mengolah sinyal sensor',
      'Menyimpan riwayat data sensor ke layanan cloud secara permanen',
    ],
    'correctAnswer': 0,
    'explanation':
        'Serial Monitor merupakan fasilitas pada Arduino IDE yang menampilkan pesan atau data dari program saat perangkat berjalan, sehingga membantu memastikan pembacaan sensor dan program bekerja sesuai harapan.',
  },
  {
    'id': 16,
    'question':
        'Urutan alur pembacaan data sensor lokal pada proyek monitoring sebelum dikirim ke jaringan adalah ...',
    'options': [
      'Serial Monitor → ESP32 → DHT22',
      'ESP32 → Serial Monitor → DHT22',
      'DHT22 → ESP32 → Serial Monitor',
      'DHT22 → Serial Monitor → ESP32',
    ],
    'correctAnswer': 2,
    'explanation':
        'Alur pembacaan data lokal yaitu sensor DHT22 membaca suhu dan kelembapan, ESP32 memproses hasil pembacaan tersebut, lalu data ditampilkan melalui Serial Monitor.',
  },
  {
    'id': 17,
    'question':
        'Dalam komunikasi IoT, apa yang dimaksud dengan protokol komunikasi?',
    'options': [
      'Kabel fisik yang menghubungkan pin sensor dengan ESP32',
      'Aturan yang digunakan perangkat untuk bertukar data agar pengiriman dan penerimaan dapat dipahami bersama',
      'Komponen perangkat keras yang mengubah kondisi fisik menjadi sinyal listrik',
      'Tampilan grafik untuk mengamati perubahan suhu ruangan',
    ],
    'correctAnswer': 1,
    'explanation':
        'Protokol komunikasi adalah aturan yang digunakan perangkat untuk bertukar data, sehingga menentukan bagaimana data dikirim, diterima, dan dipahami oleh perangkat yang saling berkomunikasi.',
  },
  {
    'id': 18,
    'question':
        'Pada mekanisme publish-subscribe dalam MQTT, pihak yang berlangganan pada suatu topic untuk menerima pesan dari broker disebut ...',
    'options': [
      'Publisher',
      'Sensor',
      'Broker',
      'Subscriber',
    ],
    'correctAnswer': 3,
    'explanation':
        'Subscriber adalah perangkat atau aplikasi yang berlangganan pada suatu topic untuk menerima pesan yang diteruskan oleh broker MQTT.',
  },
  {
    'id': 19,
    'question':
        'Data suhu dari DHT22 sudah berhasil tampil pada Serial Monitor. Kesimpulan yang paling tepat mengenai pengiriman data melalui MQTT adalah ...',
    'options': [
      'Membaca sensor dan menampilkannya di Serial Monitor belum berarti data sudah terkirim melalui MQTT karena MQTT tetap membutuhkan koneksi jaringan dan konfigurasi broker',
      'Data pasti sudah otomatis tersimpan di broker MQTT karena Serial Monitor aktif',
      'ESP32 tidak lagi memerlukan koneksi Wi-Fi untuk mengirim pesan MQTT',
      'Topik MQTT akan dibuat secara otomatis oleh sensor DHT22',
    ],
    'correctAnswer': 0,
    'explanation':
        'Menampilkan data pada Serial Monitor hanya membuktikan pembacaan sensor berjalan secara lokal, belum berarti data dikirim melalui MQTT. Pengiriman MQTT membutuhkan koneksi jaringan dan konfigurasi broker yang sesuai.',
  },
  {
    'id': 20,
    'question':
        'Mengapa mekanisme publish-subscribe dengan broker pada MQTT memudahkan komunikasi antarperangkat IoT?',
    'options': [
      'Karena sensor dapat mengirimkan data tanpa menggunakan mikrokontroler',
      'Karena broker menghapus kebutuhan akan nama topic pada setiap pesan',
      'Karena publisher dan subscriber tidak perlu berkomunikasi langsung, cukup terhubung ke broker melalui topic yang sesuai',
      'Karena MQTT hanya bekerja melalui kabel serial tanpa jaringan',
    ],
    'correctAnswer': 2,
    'explanation':
        'Dengan adanya broker, publisher mengirim pesan ke topic tertentu dan broker meneruskannya kepada subscriber yang berlangganan pada topic tersebut, sehingga pengirim dan penerima tidak harus berkomunikasi secara langsung.',
  },
  {
    'id': 21,
    'question':
        'Sebuah robot dirancang agar mampu berhenti secara otomatis ketika ada dinding di depannya, sedangkan lampu teras dirancang menyala saat malam tiba. Pasangan sensor yang paling tepat untuk kedua kebutuhan tersebut secara berurutan adalah ...',
    'options': [
      'PIR untuk robot dan DHT22 untuk lampu teras',
      'HC-SR04 untuk robot dan LDR untuk lampu teras',
      'LDR untuk robot dan HC-SR04 untuk lampu teras',
      'DHT22 untuk robot dan PIR untuk lampu teras',
    ],
    'correctAnswer': 1,
    'explanation':
        'Sensor jarak ultrasonik HC-SR04 cocok untuk mendeteksi jarak halangan pada robot, sedangkan sensor cahaya LDR cocok untuk mendeteksi tingkat kegelapan pada lampu otomatis.',
  },
  {
    'id': 22,
    'question':
        'Perbedaan mendasar antara cara kerja sensor HC-SR04 dan sensor PIR saat mendeteksi objek di sekitarnya adalah ...',
    'options': [
      'HC-SR04 mengukur jarak lewat pantulan ultrasonik, sedangkan PIR mendeteksi perubahan radiasi inframerah',
      'HC-SR04 mengukur intensitas cahaya ruangan, sedangkan PIR mengukur kadar uap air di udara terbuka',
      'HC-SR04 mendeteksi suhu tubuh manusia, sedangkan PIR menghitung waktu tempuh gelombang suara',
      'HC-SR04 hanya bekerja di ruangan gelap, sedangkan PIR hanya bekerja jika menyentuh objek langsung',
    ],
    'correctAnswer': 0,
    'explanation':
        'HC-SR04 menggunakan gelombang ultrasonik untuk memperkirakan jarak objek berdasarkan waktu pantulan, sedangkan PIR mendeteksi perubahan radiasi inframerah dari objek seperti manusia tanpa mengukur jarak secara langsung.',
  },
  {
    'id': 23,
    'question':
        'Seorang siswa ingin membuat sistem keamanan yang memberi sinyal ketika ada seseorang berjalan melewati lorong pada malam hari. Sensor yang paling sesuai digunakan adalah ...',
    'options': [
      'Sensor DHT22 karena dapat membaca perubahan suhu ruangan',
      'Sensor LDR karena mampu membedakan terang dan gelap',
      'Sensor PIR karena mendeteksi pergerakan berbasis inframerah',
      'Sensor kelembapan tanah karena mendeteksi pijakan kaki',
    ],
    'correctAnswer': 2,
    'explanation':
        'Sensor PIR (Passive Infrared) dirancang untuk mendeteksi adanya pergerakan objek yang memancarkan radiasi inframerah, seperti manusia yang melintas di area tertentu.',
  },
  {
    'id': 24,
    'question':
        'Pada sistem monitoring ruangan berbasis MQTT, ESP32 mengirimkan data ke topic "ruangan/kelembapan", namun aplikasi penerima berlangganan pada topic "ruangan/suhu". Dampak dari kondisi ini adalah ...',
    'options': [
      'Broker mengubah nama topic pengiriman secara otomatis',
      'Aplikasi menerima data kelembapan sebagai nilai suhu',
      'ESP32 berhenti membaca sensor DHT22 secara permanen',
      'Aplikasi tidak akan menerima pesan kelembapan tersebut',
    ],
    'correctAnswer': 3,
    'explanation':
        'Pada mekanisme publish-subscribe MQTT, broker hanya meneruskan pesan ke subscriber yang berlangganan pada topic yang sama. Jika topic berbeda, pesan tidak akan diterima oleh subscriber tersebut.',
  },
  {
    'id': 25,
    'question':
        'Dalam proyek connectEdIoT, mengapa sensor DHT22 dipilih untuk sistem monitoring ruangan dibandingkan sensor PIR atau LDR?',
    'options': [
      'Karena DHT22 menghasilkan data suhu dan kelembapan udara',
      'Karena DHT22 tidak membutuhkan koneksi ke pin mikrokontroler',
      'Karena DHT22 sudah memiliki broker MQTT terpasang di dalamnya',
      'Karena DHT22 dapat mengukur jarak dan intensitas cahaya sekaligus',
    ],
    'correctAnswer': 0,
    'explanation':
        'Pada proyek connectEdIoT, sistem berfokus pada pemantauan kondisi suhu dan kelembapan ruangan sehingga sensor DHT22 digunakan sebagai sumber kedua data tersebut.',
  },
];
