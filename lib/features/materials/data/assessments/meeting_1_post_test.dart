const List<Map<String, dynamic>> meeting1PostTestQuestions = [
  {
    'id': 1,
    'question':
        'Sebuah sekolah ingin mengetahui suhu laboratorium tanpa harus selalu datang ke ruangan. Rancangan yang paling sesuai dengan konsep IoT adalah ...',
    'options': [
      'Menggunakan termometer biasa dan mencatat hasilnya setiap hari',
      'Memasang sensor suhu yang terhubung ke mikrokontroler dan mengirimkan data melalui jaringan',
      'Menggunakan komputer untuk mengetik suhu yang diperkirakan',
      'Menyimpan foto termometer di komputer tanpa mengolah datanya',
    ],
    'correctAnswer': 1,
    'explanation':
        'Rancangan yang sesuai yaitu memasang sensor suhu yang terhubung ke mikrokontroler dan mengirimkan data melalui jaringan, karena sistem IoT memungkinkan kondisi ruangan dipantau dari jarak jauh tanpa harus melakukan pemeriksaan secara langsung.',
  },
  {
    'id': 2,
    'question':
        'Pada sistem monitoring ruangan, sensor DHT22 membaca suhu, ESP32 mengolah data, dan data ditampilkan pada aplikasi. Peran ESP32 dalam alur tersebut adalah ...',
    'options': [
      'Membaca kondisi fisik tanpa bantuan sensor',
      'Menyimpan tampilan dashboard sebagai gambar',
      'Menggantikan fungsi jaringan internet',
      'Memproses data sensor dan menjalankan instruksi pengiriman data',
    ],
    'correctAnswer': 3,
    'explanation':
        'Peran ESP32 yaitu memproses data sensor dan menjalankan instruksi pengiriman data. DHT22 bertugas membaca suhu, sedangkan ESP32 mengolah hasil bacaan dan menjalankan program untuk meneruskannya ke layanan lain.',
  },
  {
    'id': 3,
    'question':
        'Sebuah perangkat dapat membaca suhu melalui sensor, tetapi hasilnya tidak dapat dilihat dari perangkat lain. Komponen yang perlu diperiksa agar data dapat dikirim melalui jaringan adalah ...',
    'options': [
      'Konektivitas jaringan dan konfigurasi komunikasi perangkat',
      'Warna dan bentuk sensor suhu',
      'Ukuran tampilan LED',
      'Nama variabel yang tidak digunakan program',
    ],
    'correctAnswer': 0,
    'explanation':
        'Komponen yang perlu diperiksa yaitu konektivitas jaringan dan konfigurasi komunikasi perangkat. Data yang berhasil dibaca sensor belum tentu dapat diterima perangkat lain jika koneksi atau pengaturan komunikasinya belum sesuai.',
  },
  {
    'id': 4,
    'question':
        'Apa urutan alur kerja yang paling tepat pada sistem monitoring IoT sederhana?',
    'options': [
      'Dashboard → sensor → ESP32 → jaringan',
      'ESP32 → dashboard → sensor → cloud',
      'Sensor → ESP32 → jaringan/cloud → dashboard',
      'Cloud → sensor → dashboard → ESP32',
    ],
    'correctAnswer': 2,
    'explanation':
        'Urutan yang paling tepat yaitu sensor → ESP32 → jaringan/cloud → dashboard. Sensor membaca kondisi lingkungan, ESP32 memproses data, jaringan meneruskannya ke layanan tujuan, dan dashboard menampilkan informasi kepada pengguna.',
  },
  {
    'id': 5,
    'question':
        'Dalam simulasi Wokwi, LED harus menyala selama satu detik lalu mati selama satu detik secara berulang. Pendekatan program yang paling sesuai adalah ...',
    'options': [
      'Menyalakan LED sekali di setup() tanpa instruksi lanjutan',
      'Mengatur keluaran LED dan mengulang instruksi nyala, jeda, mati, dan jeda dalam loop()',
      'Mengatur LED sebagai masukan dan menghapus seluruh jeda',
      'Menjalankan instruksi mati saja di dalam loop()',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pendekatan yang sesuai yaitu mengatur keluaran LED, lalu mengulang instruksi nyala, jeda, mati, dan jeda di dalam loop(). Fungsi loop() menjalankan instruksi secara berulang selama program berjalan, sedangkan pengaturan pin LED sebagai keluaran cukup dilakukan sekali di setup().',
  },
  {
    'id': 6,
    'question':
        'Program LED hanya menjalankan rangkaian instruksi berkedip satu kali setelah ESP32 dinyalakan, lalu tidak mengulangnya. Bagian program yang paling mungkin perlu diperiksa adalah ...',
    'options': [
      'Nama proyek Wokwi',
      'Jenis browser yang digunakan',
      'Warna LED pada diagram rangkaian',
      'Penempatan instruksi berkedip antara setup() dan loop()',
    ],
    'correctAnswer': 3,
    'explanation':
        'Bagian yang perlu diperiksa yaitu penempatan instruksi berkedip, apakah berada di setup() atau loop(). Fungsi setup() hanya dijalankan sekali saat program dimulai, sedangkan loop() digunakan untuk menjalankan instruksi berulang kali.',
  },
  {
    'id': 7,
    'question':
        'Ketika LED tidak menyala meskipun simulasi sudah dijalankan, langkah pemeriksaan awal yang paling tepat adalah ...',
    'options': [
      'Memeriksa sambungan pin, konfigurasi pin program, dan instruksi pengendalian LED',
      'Langsung mengganti ESP32 dengan sensor suhu',
      'Membuat dashboard sebelum memeriksa rangkaian',
      'Menghapus semua kode tanpa memeriksa penyebabnya',
    ],
    'correctAnswer': 0,
    'explanation':
        'Langkah awal yang tepat yaitu memeriksa sambungan pin, konfigurasi pin pada program, dan instruksi pengendalian LED. LED yang tidak menyala dapat disebabkan oleh kesalahan rangkaian maupun program, sehingga pemeriksaan perlu dilakukan secara berurutan.',
  },
  {
    'id': 8,
    'question':
        'Mengapa pengujian LED sederhana dilakukan sebelum menambahkan sensor ke proyek monitoring?',
    'options': [
      'Agar perangkat tidak membutuhkan program lagi',
      'Agar cloud dapat menyimpan data tanpa jaringan',
      'Untuk memastikan peserta didik memahami dasar pengendalian output oleh ESP32',
      'Untuk membuktikan bahwa LED dapat mengukur suhu',
    ],
    'correctAnswer': 2,
    'explanation':
        'Pengujian LED dilakukan lebih dulu untuk memastikan pemahaman dasar pengendalian output oleh ESP32. Pengujian ini membantu peserta didik memahami hubungan antara instruksi program dan respons perangkat sebelum menambahkan komponen lain.',
  },
  {
    'id': 9,
    'question':
        'Sebuah perangkat memiliki sensor dan mikrokontroler, tetapi belum mempunyai koneksi jaringan. Pernyataan yang paling tepat adalah ...',
    'options': [
      'Perangkat tersebut pasti sudah dapat dipantau dari mana saja',
      'Perangkat dapat membaca dan memproses data lokal, tetapi pemantauan melalui jaringan memerlukan konektivitas yang sesuai',
      'Sensor akan otomatis mengirimkan data ke semua dashboard',
      'Mikrokontroler tidak dapat menjalankan program tanpa cloud',
    ],
    'correctAnswer': 1,
    'explanation':
        'Perangkat dapat membaca dan memproses data secara lokal tanpa internet. Namun, pengiriman data ke perangkat lain untuk pemantauan jarak jauh membutuhkan konektivitas jaringan yang sesuai.',
  },
  {
    'id': 10,
    'question':
        'Pada proyek akhir, peserta didik ingin mengembangkan simulasi LED menjadi sistem monitoring suhu dan kelembapan. Langkah pengembangan yang paling logis adalah ...',
    'options': [
      'Mengganti LED dengan dashboard dan menghapus ESP32',
      'Membuat grafik terlebih dahulu tanpa sumber data',
      'Menghubungkan sensor langsung ke dashboard tanpa pengendali',
      'Mempertahankan dasar proyek ESP32, menambahkan sensor, lalu mengembangkan komunikasi data dan dashboard',
    ],
    'correctAnswer': 3,
    'explanation':
        'Langkah yang paling logis yaitu mempertahankan dasar proyek ESP32, menambahkan sensor, lalu mengembangkan komunikasi data dan dashboard. Sistem IoT dibangun secara bertahap, mulai dari pengendalian perangkat, pembacaan sensor, pengiriman data, hingga penyajian informasi.',
  },
  {
    'id': 11,
    'question':
        'Sebuah sistem penyiraman tanaman otomatis membaca kondisi kelembapan tanah melalui sensor lalu menyalakan pompa air sesuai data yang diperoleh dan melaporkannya ke aplikasi. Penerapan ini mencerminkan karakteristik IoT berupa ...',
    'options': [
      'Perangkat fisik, pengumpulan data, konektivitas, dan pemanfaatan data',
      'Penyimpanan foto tanaman secara manual di komputer',
      'Penggunaan kabel listrik tanpa mikrokontroler atau program',
      'Pengolahan dokumen teks untuk mencatat jadwal siram',
    ],
    'correctAnswer': 0,
    'explanation':
        'Sistem tersebut mencerminkan keempat karakteristik utama IoT: memiliki perangkat fisik (sensor dan pompa), mengumpulkan data kondisi tanah, terhubung melalui konektivitas jaringan, serta memanfaatkan data untuk pengendalian dan pemantauan.',
  },
  {
    'id': 12,
    'question':
        'Apa perbedaan utama antara mikrokontroler dan komputer pribadi (PC)?',
    'options': [
      'Mikrokontroler selalu berukuran lebih besar daripada komputer pribadi',
      'Komputer pribadi tidak memiliki unit pemroses atau memori',
      'Mikrokontroler dirancang untuk menjalankan fungsi pengendalian tertentu pada sistem elektronik, sedangkan komputer pribadi untuk beragam kebutuhan',
      'Mikrokontroler hanya digunakan untuk mengetik dan memutar video',
    ],
    'correctAnswer': 2,
    'explanation':
        'Berbeda dengan komputer pribadi yang dirancang untuk beragam kebutuhan umum, mikrokontroler merupakan sirkuit terpadu berukuran kecil yang umumnya diprogram untuk menjalankan tugas pengendalian tertentu pada sistem elektronik.',
  },
  {
    'id': 13,
    'question':
        'Di dalam satu chip mikrokontroler terdapat tiga bagian utama yang saling bekerja sama, yaitu CPU, memori, dan port input/output. Fungsi memori pada struktur internal mikrokontroler adalah ...',
    'options': [
      'Mengubah suhu ruangan menjadi sinyal listrik',
      'Menyimpan program dan data yang dibutuhkan sistem',
      'Menyediakan koneksi Wi-Fi secara otomatis tanpa antena',
      'Menampilkan grafik monitoring pada layar pengguna',
    ],
    'correctAnswer': 1,
    'explanation':
        'Dalam struktur internal mikrokontroler, CPU bertugas menjalankan instruksi, memori digunakan untuk menyimpan program dan data, sedangkan port input/output digunakan untuk berkomunikasi dengan komponen luar.',
  },
  {
    'id': 14,
    'question':
        'Pada fungsi pendukung mikrokontroler, komponen yang bertugas mengubah sinyal analog menjadi nilai digital agar dapat diproses oleh sistem adalah ...',
    'options': [
      'Flip-flop',
      'Counter',
      'Timer',
      'ADC (Analog-to-Digital Converter)',
    ],
    'correctAnswer': 3,
    'explanation':
        'ADC (Analog-to-Digital Converter) berfungsi mengubah sinyal analog menjadi nilai digital. Fitur ini penting ketika mikrokontroler membaca masukan dari komponen atau sensor yang menghasilkan sinyal analog.',
  },
  {
    'id': 15,
    'question':
        'Fungsi pendukung mikrokontroler yang digunakan untuk mengatur interval waktu atau durasi suatu proses serta sumber clock kerja sistem secara berurutan adalah ...',
    'options': [
      'Timer dan pembangkit osilasi',
      'Encoder dan dashboard',
      'Cloud dan sensor DHT22',
      'Port output dan kabel USB',
    ],
    'correctAnswer': 0,
    'explanation':
        'Timer berfungsi mengatur interval waktu atau durasi suatu proses, sedangkan pembangkit osilasi menyediakan sumber clock untuk pengaturan waktu kerja sistem mikrokontroler.',
  },
  {
    'id': 16,
    'question':
        'Dalam rangkaian digital pada mikrokontroler, fungsi pendukung yang berperan menghitung kejadian atau pulsa yang diterima adalah ..., sedangkan yang menyimpan satu bit informasi adalah ...',
    'options': [
      'ADC; Timer',
      'Counter; Flip-flop',
      'Decoder; Pembangkit osilasi',
      'Encoder; CPU',
    ],
    'correctAnswer': 1,
    'explanation':
        'Counter berfungsi menghitung kejadian atau pulsa yang diterima, sedangkan flip-flop berfungsi menyimpan satu bit informasi dalam rangkaian digital.',
  },
  {
    'id': 17,
    'question':
        'Seorang siswa ingin membuat proyek elektronik dasar untuk menyalakan LED dan buzzer tanpa memerlukan konektivitas jaringan bawaan. Mikrokontroler 8-bit yang digunakan pada Arduino Uno R3 dan sesuai dengan kebutuhan tersebut adalah ...',
    'options': [
      'Cloud Server',
      'Sensor DHT22',
      'ATmega328P',
      'Dashboard Web',
    ],
    'correctAnswer': 2,
    'explanation':
        'ATmega328P adalah mikrokontroler 8-bit yang digunakan pada Arduino Uno R3 versi klasik dan cocok untuk proyek elektronik dasar (seperti mengendalikan LED, buzzer, dan motor) yang tidak membutuhkan konektivitas jaringan bawaan.',
  },
  {
    'id': 18,
    'question':
        'STM32 merupakan keluarga mikrokontroler 32-bit berbasis ARM Cortex-M yang dikembangkan oleh STMicroelectronics. Mikrokontroler ini banyak dimanfaatkan pada bidang ...',
    'options': [
      'Sistem kendali, pembacaan sensor, robotika, dan otomasi',
      'Pengganti kabel jaringan pada router internet',
      'Penyimpanan gambar dashboard di cloud',
      'Pembuatan presentasi tanpa perangkat keras',
    ],
    'correctAnswer': 0,
    'explanation':
        'STM32 banyak digunakan pada sistem kendali, pembacaan sensor, robotika, dan otomasi yang membutuhkan beragam kemampuan pemrosesan seperti timer, komunikasi serial, dan ADC.',
  },
  {
    'id': 19,
    'question':
        'Dalam komponen utama sistem IoT, perbedaan peran antara cloud dan dashboard adalah ...',
    'options': [
      'Cloud membaca kondisi suhu ruangan, sedangkan dashboard mengendalikan pin ESP32',
      'Cloud dan dashboard memiliki fungsi yang sama persis untuk menggantikan mikrokontroler',
      'Dashboard menyimpan data dari sensor secara permanen, sedangkan cloud hanya menampilkan angka',
      'Cloud menerima dan menyimpan data dari perangkat IoT, sedangkan dashboard menyajikan data agar mudah dipantau pengguna',
    ],
    'correctAnswer': 3,
    'explanation':
        'Cloud merupakan layanan yang menerima dan menyimpan data dari perangkat IoT, sedangkan dashboard adalah tampilan yang menyajikan data tersebut dalam bentuk angka, tabel, atau grafik agar pengguna lebih mudah memantau kondisi.',
  },
  {
    'id': 20,
    'question':
        'Selain mengatur mode pin sebagai output, perintah apa yang umumnya diletakkan di dalam fungsi setup() pada program ESP32 agar hanya berjalan satu kali saat perangkat mulai aktif?',
    'options': [
      'Perintah pengulangan kedipan LED tanpa henti',
      'Inisialisasi komunikasi serial',
      'Pembacaan suhu ruangan secara terus-menerus',
      'Pengiriman data berulang setiap satu detik',
    ],
    'correctAnswer': 1,
    'explanation':
        'Fungsi setup() dijalankan satu kali ketika program mulai berjalan dan biasanya digunakan untuk menyiapkan konfigurasi awal seperti pengaturan pin dan inisialisasi komunikasi serial, sedangkan instruksi yang perlu diulang diletakkan di loop().',
  },
  {
    'id': 21,
    'question':
        'Sebuah sistem pemantauan mesin industri membaca getaran dan suhu melalui sensor lalu mengirimkannya ke komputer pengawas melalui jaringan. Karakteristik IoT yang paling menonjol pada pengumpulan dan pengiriman tersebut adalah ...',
    'options': [
      'Penggunaan komponen berukuran kecil agar hemat tempat',
      'Pengumpulan data lingkungan dan konektivitas antarperangkat',
      'Penggantian seluruh fungsi manusia dengan kecerdasan buatan',
      'Penyimpanan data secara lokal tanpa memerlukan jaringan',
    ],
    'correctAnswer': 1,
    'explanation':
        'Sistem tersebut menunjukkan karakteristik IoT berupa pengumpulan data melalui sensor dan konektivitas untuk mengirimkan data melalui jaringan agar dapat dimanfaatkan untuk pemantauan mesin.',
  },
  {
    'id': 22,
    'question':
        'Dalam struktur internal mikrokontroler, komponen yang berfungsi sebagai jalur penghubung antara CPU dengan sensor atau LED di luar chip adalah ...',
    'options': [
      'Pembangkit osilasi clock',
      'Memori penyimpanan program',
      'Port input/output (I/O)',
      'Rangkaian flip-flop internal',
    ],
    'correctAnswer': 2,
    'explanation':
        'Port input/output (I/O) pada mikrokontroler berfungsi sebagai antarmuka untuk menerima sinyal masukan dari komponen luar seperti sensor dan mengirimkan sinyal keluaran ke komponen seperti LED.',
  },
  {
    'id': 23,
    'question':
        'Seorang siswa membandingkan ESP32 dengan ATmega328P untuk proyek monitoring suhu jarak jauh berbasis Wi-Fi. Alasan utama ESP32 lebih tepat dipilih adalah ...',
    'options': [
      'ESP32 sudah memiliki dukungan konektivitas nirkabel bawaan',
      'ATmega328P hanya mampu menjalankan program satu kali saja',
      'ESP32 tidak memerlukan kode setup() dan loop() saat diprogram',
      'ATmega328P tidak memiliki pin input/output untuk komponen luar',
    ],
    'correctAnswer': 0,
    'explanation':
        'Banyak varian ESP32 sudah dilengkapi Wi-Fi dan Bluetooth bawaan sehingga cocok untuk proyek IoT jarak jauh, sedangkan ATmega328P lebih cocok untuk proyek elektronik dasar tanpa konektivitas jaringan bawaan.',
  },
  {
    'id': 24,
    'question':
        'Pada fungsi pendukung mikrokontroler, peran pembangkit osilasi dalam sistem elektronik adalah ...',
    'options': [
      'Mengubah sinyal analog sensor menjadi angka digital',
      'Menyediakan sumber clock untuk mengatur waktu kerja sistem',
      'Menyimpan satu bit informasi pada rangkaian logika digital',
      'Mengubah representasi data dari format biner ke desimal',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pembangkit osilasi berfungsi menyediakan sumber clock yang digunakan untuk mengatur sinkronisasi dan waktu kerja sistem mikrokontroler.',
  },
  {
    'id': 25,
    'question':
        'Dalam proyek absensi RFID berbasis ESP32, urutan kerja yang paling sesuai dengan peran ESP32 sebagai pusat kendali adalah ...',
    'options': [
      'ESP32 langsung menampilkan data tanpa membaca kartu terlebih dahulu',
      'Pembaca RFID menyimpan seluruh riwayat absensi tanpa bantuan jaringan',
      'Kartu RFID mengirim data langsung ke dashboard tanpa melewati ESP32',
      'Pembaca RFID membaca kartu, lalu ESP32 memproses dan meneruskan data',
    ],
    'correctAnswer': 3,
    'explanation':
        'Sebagai pusat kendali, ESP32 menerima data masukan dari pembaca RFID, memproses data kartu sesuai program yang dibuat, lalu menjalankan tindakan atau meneruskannya sesuai kebutuhan sistem.',
  },
];
