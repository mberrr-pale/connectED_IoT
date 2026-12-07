const List<Map<String, dynamic>> meeting4PostTestQuestions = [
  {
    'id': 1,
    'question':
        'Dashboard monitoring menampilkan suhu saat ini sebesar 30 °C dan grafik perubahan suhu selama satu jam terakhir. Informasi yang dapat diperoleh dari grafik adalah ...',
    'options': [
      'Jenis mikrokontroler yang digunakan tanpa informasi tambahan',
      'Perubahan suhu sepanjang periode yang ditampilkan',
      'Kepastian bahwa sensor tidak pernah mengalami kesalahan',
      'Jumlah pin yang digunakan pada ESP32',
    ],
    'correctAnswer': 1,
    'explanation':
        'Grafik tersebut menunjukkan perubahan suhu sepanjang periode yang ditampilkan, sehingga pengguna dapat mengamati pola kenaikan dan penurunan suhu dari waktu ke waktu. Informasi ini membantu pengguna memahami kondisi ruangan, bukan hanya mengetahui suhu pada saat tertentu.',
  },
  {
    'id': 2,
    'question':
        'Data dari sensor telah diterima layanan cloud, tetapi dashboard tidak menampilkan nilai terbaru. Bagian yang paling tepat diperiksa berikutnya adalah ...',
    'options': [
      'Sambungan LED yang tidak digunakan dashboard',
      'Warna casing ESP32',
      'Proses pengambilan data dari layanan cloud, pemetaan data, dan pembaruan tampilan dashboard',
      'Jenis sensor lain yang tidak terpasang',
    ],
    'correctAnswer': 2,
    'explanation':
        'Pemeriksaan perlu difokuskan pada proses pengambilan data dari layanan cloud, pemetaan data, dan pembaruan tampilan dashboard. Data yang sudah diterima cloud masih perlu diambil dan diolah dengan benar agar nilai terbaru dapat ditampilkan kepada pengguna.',
  },
  {
    'id': 3,
    'question':
        'Pada dashboard, nilai suhu terus sama meskipun nilai sensor diubah dalam simulasi. Salah satu pemeriksaan yang paling relevan adalah ...',
    'options': [
      'Memastikan dashboard menerima dan memperbarui data terbaru, bukan hanya menggunakan nilai statis',
      'Mengganti judul dashboard',
      'Mengubah warna grafik tanpa memeriksa sumber data',
      'Menghapus label kelembapan',
    ],
    'correctAnswer': 0,
    'explanation':
        'Pemeriksaan perlu memastikan bahwa dashboard menerima dan memperbarui data terbaru, bukan hanya menampilkan nilai statis. Jika nilai tidak berubah meskipun sensor menunjukkan hasil berbeda, dashboard mungkin belum terhubung dengan sumber data terbaru atau belum melakukan pembaruan tampilan.',
  },
  {
    'id': 4,
    'question':
        'Sebuah dashboard menggunakan data contoh untuk menunjukkan bentuk grafik, sedangkan integrasi cloud belum tersedia. Pernyataan yang paling tepat adalah ...',
    'options': [
      'Dashboard sudah terbukti menerima data sensor secara real-time',
      'Seluruh sistem IoT sudah berhasil terhubung ke internet',
      'Data contoh dapat dianggap sebagai hasil pengukuran langsung',
      'Dashboard dapat digunakan untuk mempelajari visualisasi, tetapi belum membuktikan integrasi data secara langsung',
    ],
    'correctAnswer': 3,
    'explanation':
        'Dashboard tersebut dapat digunakan untuk mempelajari cara menyajikan data dalam bentuk grafik, tetapi belum membuktikan bahwa integrasi data berlangsung secara langsung. Data contoh hanya menggambarkan bentuk visualisasi, bukan hasil pengiriman data nyata dari sensor melalui layanan cloud.',
  },
  {
    'id': 5,
    'question':
        'Peserta didik ingin menunjukkan bahwa sistem monitoring bekerja sesuai rancangan. Bukti pengujian yang paling kuat adalah ...',
    'options': [
      'Tampilan halaman awal aplikasi saja',
      'Hasil simulasi sensor, data yang diterima layanan tujuan, dan dashboard yang sesuai dengan data tersebut',
      'Daftar komponen tanpa hasil pengujian',
      'Kode program tanpa menjalankan simulasi',
    ],
    'correctAnswer': 1,
    'explanation':
        'Bukti pengujian mencakup hasil simulasi sensor, data yang diterima layanan tujuan, dan dashboard yang sesuai dengan data tersebut. Bukti dari setiap tahap dapat menunjukkan bahwa proses pembacaan, pengiriman, penerimaan, dan penyajian data berjalan sesuai rancangan.',
  },
  {
    'id': 6,
    'question':
        'Jika nilai kelembapan pada sensor berubah, tetapi grafik dashboard hanya menampilkan suhu, perbaikan yang paling sesuai adalah ...',
    'options': [
      'Menghapus sensor kelembapan dari rangkaian',
      'Mengganti seluruh sistem dengan LED',
      'Memastikan data kelembapan dikirim, diterima, dan ditambahkan sebagai variabel atau seri pada dashboard',
      'Mengubah nama perangkat tanpa mengubah konfigurasi data',
    ],
    'correctAnswer': 2,
    'explanation':
        'Perbaikan yang paling sesuai adalah memastikan data kelembapan dikirim, diterima, dan ditambahkan sebagai variabel atau seri pada dashboard. Data kelembapan perlu melewati proses pengiriman dan pengolahan, kemudian ditampilkan pada dashboard agar perubahan nilainya dapat diamati.',
  },
  {
    'id': 7,
    'question':
        'Mengapa informasi waktu pengukuran berguna pada dashboard monitoring?',
    'options': [
      'Untuk membantu mengetahui kapan data dicatat dan menafsirkan perubahan dari waktu ke waktu',
      'Untuk menggantikan nilai suhu yang diukur',
      'Untuk menentukan pin sensor yang harus digunakan',
      'Untuk membuat koneksi cloud tidak diperlukan',
    ],
    'correctAnswer': 0,
    'explanation':
        'Informasi waktu pengukuran membantu pengguna mengetahui kapan data dicatat dan menghubungkannya dengan perubahan kondisi ruangan. Dengan mencocokkan nilai sensor dan waktu pencatatannya, pengguna dapat mengamati pola perubahan suhu maupun kelembapan selama periode tertentu.',
  },
  {
    'id': 8,
    'question':
        'Dalam pengujian sistem, angka pada dashboard berbeda dari nilai yang terlihat pada Serial Monitor. Langkah yang paling tepat adalah ...',
    'options': [
      'Langsung menyimpulkan bahwa dashboard tidak diperlukan',
      'Mengubah seluruh nilai sensor secara manual',
      'Menghapus grafik dan menghentikan pengujian',
      'Menelusuri kesesuaian data pada proses pengiriman, penerimaan, pemetaan, dan pembaruan dashboard',
    ],
    'correctAnswer': 3,
    'explanation':
        'Pemeriksaan perlu dilakukan dengan menelusuri kesesuaian data pada proses pengiriman, penerimaan, pemetaan, hingga pembaruan dashboard. Perbedaan nilai dapat terjadi ketika data yang dikirim tidak sesuai, data yang diterima belum diperbarui, atau dashboard menampilkan informasi yang berbeda dari hasil pembacaan sensor.',
  },
  {
    'id': 9,
    'question':
        'Manakah urutan alur sistem monitoring suhu dan kelembapan yang paling tepat?',
    'options': [
      'Dashboard → cloud → sensor → ESP32',
      'ESP32 → dashboard → sensor → cloud',
      'Sensor DHT22 → ESP32 → jaringan dan layanan data → dashboard',
      'Cloud → dashboard → sensor → ESP32',
    ],
    'correctAnswer': 2,
    'explanation':
        'Urutan alur sistem monitoring adalah sensor DHT22 → ESP32 → jaringan dan layanan data → dashboard. DHT22 membaca kondisi lingkungan, ESP32 memproses hasil pengukuran, jaringan meneruskan data ke layanan tujuan, lalu dashboard menyajikan informasi tersebut agar dapat dipantau pengguna.',
  },
  {
    'id': 10,
    'question':
        'Peserta didik telah membuat ESP32 membaca DHT22 dan mengirim data ke cloud. Agar proyek akhirnya lebih lengkap, tindakan berikut yang paling tepat adalah ...',
    'options': [
      'Menghentikan pengujian setelah data sensor berhasil dibaca',
      'Membuat dashboard, menguji kesesuaian data yang ditampilkan, dan menjelaskan alur kerja sistem secara keseluruhan',
      'Mengganti semua komponen meskipun sudah berfungsi',
      'Menampilkan gambar rangkaian tanpa data monitoring',
    ],
    'correctAnswer': 1,
    'explanation':
        'Tahap selanjutnya adalah membuat dashboard, menguji kesesuaian data yang ditampilkan, dan menjelaskan alur kerja sistem secara keseluruhan. Dengan demikian, proyek tidak hanya menghasilkan pembacaan dan pengiriman data, tetapi juga menyajikan informasi yang mudah dipahami serta menunjukkan hubungan antara sensor, mikrokontroler, layanan cloud, dan dashboard.',
  },
  {
    'id': 11,
    'question':
        'Pada dashboard monitoring, pengguna ingin langsung melihat nilai suhu terbaru saat ini (misalnya 28 °C) sekaligus mengamati kecenderungan perubahan suhu dari waktu ke waktu. Kombinasi bentuk penyajian data yang paling sesuai adalah ...',
    'options': [
      'Angka dan grafik garis',
      'Indikator saja tanpa nilai atau grafik',
      'Gambar rangkaian dan daftar pin ESP32',
      'Teks kode program setup() dan loop()',
    ],
    'correctAnswer': 0,
    'explanation':
        'Angka cocok digunakan untuk menampilkan nilai terbaru saat ini (misalnya suhu 28 °C), sedangkan grafik garis membantu pengguna memahami kecenderungan perubahan data dari waktu ke waktu.',
  },
  {
    'id': 12,
    'question':
        'Bentuk penyajian data pada dashboard yang paling tepat digunakan ketika pengguna ingin melihat daftar sejumlah data pengukuran beserta waktu pembacaannya secara rinci adalah ...',
    'options': [
      'Indikator warna',
      'Tabel',
      'Ikon sensor',
      'Judul halaman',
    ],
    'correctAnswer': 1,
    'explanation':
        'Tabel digunakan pada dashboard untuk menampilkan sejumlah data hasil pengukuran beserta waktu pembacaannya secara terstruktur.',
  },
  {
    'id': 13,
    'question':
        'Fungsi komponen indikator pada dashboard monitoring IoT adalah ...',
    'options': [
      'Mengukur suhu ruangan secara langsung tanpa sensor',
      'Menyimpan riwayat data ke dalam memori ESP32',
      'Memberikan gambaran kondisi berdasarkan batas yang telah ditentukan',
      'Menggantikan protokol komunikasi MQTT dan HTTP',
    ],
    'correctAnswer': 2,
    'explanation':
        'Indikator pada dashboard berfungsi memberikan gambaran kondisi (misalnya normal atau melebihi ambang batas) berdasarkan batas nilai yang telah ditentukan.',
  },
  {
    'id': 14,
    'question':
        'Grafik suhu pada dashboard menunjukkan peningkatan dari 26 °C menjadi 29 °C selama rentang waktu tertentu. Kesimpulan yang paling tepat berdasarkan data tersebut adalah ...',
    'options': [
      'Suhu pasti naik karena pendingin ruangan rusak',
      'Sensor DHT22 mengalami kerusakan permanen',
      'Kelembapan udara pasti ikut naik menjadi 100%',
      'Suhu ruangan meningkat pada rentang waktu tersebut, tetapi penyebab pastinya tidak dapat disimpulkan hanya dari grafik tanpa informasi tambahan',
    ],
    'correctAnswer': 3,
    'explanation':
        'Dari grafik yang naik dari 26 °C menjadi 29 °C, pengguna dapat menyimpulkan bahwa suhu meningkat pada rentang waktu yang ditampilkan. Namun, penyebab peningkatan suhu tidak dapat dipastikan hanya berdasarkan grafik tanpa informasi tambahan.',
  },
  {
    'id': 15,
    'question':
        'Dalam arsitektur sistem monitoring IoT, pernyataan yang paling tepat mengenai peran dashboard dibandingkan sensor dan mikrokontroler adalah ...',
    'options': [
      'Dashboard merupakan bagian penyajian informasi dari sistem monitoring, bukan alat pengukur atau mikrokontroler',
      'Dashboard bertugas membaca kondisi fisik ruangan menggantikan sensor DHT22',
      'Dashboard berfungsi mengendalikan pin input/output pada ESP32 secara fisik',
      'Dashboard menggantikan peran jaringan komunikasi dan cloud',
    ],
    'correctAnswer': 0,
    'explanation':
        'Sensor membaca kondisi fisik, ESP32 membaca dan memproses data, jaringan mengirimkannya, dan cloud mengelolanya, sedangkan dashboard merupakan bagian penyajian informasi agar data mudah diamati pengguna.',
  },
  {
    'id': 16,
    'question':
        'Bagaimana hubungan kerja antara layanan cloud dan dashboard dalam sistem monitoring IoT?',
    'options': [
      'Dashboard mengirimkan daya listrik ke layanan cloud melalui Wi-Fi',
      'Cloud atau layanan penerima mengelola data dari perangkat, lalu dashboard mengambil dan menampilkan data tersebut kepada pengguna',
      'Dashboard memproses sinyal analog sensor sebelum dikirim ke cloud',
      'Cloud hanya berfungsi setelah dashboard dimatikan',
    ],
    'correctAnswer': 1,
    'explanation':
        'Dalam alur sistem monitoring, layanan cloud menerima dan mengelola data yang dikirim ESP32, kemudian dashboard mengambil data dari layanan tersebut untuk disajikan kepada pengguna.',
  },
  {
    'id': 17,
    'question':
        'Dalam tahapan pemeriksaan sistem monitoring, sensor DHT22 sudah menghasilkan data, ESP32 berhasil membacanya, dan layanan cloud sudah menerima data yang benar. Namun dashboard tidak menampilkan data sama sekali. Hal yang paling tepat diperiksa selanjutnya adalah ...',
    'options': [
      'Apakah kabel sensor DHT22 terpasang pada pin yang benar',
      'Apakah ESP32 menggunakan pin Wi-Fi yang sesuai',
      'Apakah dashboard sudah menggunakan sumber data yang tepat',
      'Apakah lampu LED pada Wokwi berkedip setiap satu detik',
    ],
    'correctAnswer': 2,
    'explanation':
        'Karena pembacaan sensor, pengiriman, dan penerimaan di cloud sudah berjalan, pemeriksaan berikutnya pada tahapan sistem monitoring adalah memastikan apakah dashboard sudah terhubung ke sumber data yang tepat.',
  },
  {
    'id': 18,
    'question':
        'Ketika dashboard menampilkan nilai yang tidak sesuai dengan data terbaru yang sudah masuk di layanan cloud, langkah evaluasi yang paling tepat adalah ...',
    'options': [
      'Mengganti mikrokontroler ESP32 dengan ATmega328P',
      'Menghapus seluruh riwayat data di cloud',
      'Mengubah posisi sensor di dalam ruangan',
      'Memeriksa sumber data dashboard serta kesesuaian nilai yang ditampilkan dengan data yang diterima layanan',
    ],
    'correctAnswer': 3,
    'explanation':
        'Tahapan pemeriksaan sistem monitoring mencakup pemeriksaan sumber data yang digunakan dashboard dan pengamatan apakah nilai yang ditampilkan sudah sesuai dengan data yang diterima layanan.',
  },
  {
    'id': 19,
    'question':
        'Sebuah dashboard ruang kelas dilengkapi indikator batas suhu nyaman maksimal 28 °C. Saat data masuk menunjukkan suhu 31 °C, fungsi indikator tersebut adalah ...',
    'options': [
      'Menampilkan status bahwa kondisi suhu telah melewati batas yang ditentukan sehingga mudah dikenali pengguna',
      'Menurunkan suhu ruangan secara otomatis tanpa aktuator atau perangkat pendingin',
      'Menghentikan pengiriman data dari ESP32 ke cloud secara permanen',
      'Mengubah angka 31 °C menjadi 28 °C pada tabel riwayat',
    ],
    'correctAnswer': 0,
    'explanation':
        'Indikator berfungsi memberikan gambaran kondisi berdasarkan batas yang telah ditentukan, sehingga pengguna dapat dengan cepat mengenali saat nilai melampaui ambang batas yang ditetapkan.',
  },
  {
    'id': 20,
    'question':
        'Mengapa pemeriksaan sistem monitoring harus dilakukan secara berurutan mulai dari sensor hingga tampilan dashboard?',
    'options': [
      'Agar pengguna dapat langsung mengganti seluruh komponen tanpa mencari penyebab',
      'Untuk membedakan apakah masalah terjadi pada pembacaan sensor, pengiriman data, penyimpanan/penerimaan layanan, atau penyajian informasi di dashboard',
      'Karena dashboard hanya bisa dibuka jika kode program dihapus',
      'Agar data contoh dapat langsung dianggap sebagai data nyata dari sensor',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pemeriksaan berurutan membantu membedakan sumber masalah secara tepat di setiap tahap, apakah berada pada pembacaan sensor, pemrosesan ESP32, pengiriman data, penerimaan/penyimpanan di cloud, atau penyajian informasi pada dashboard.',
  },
  {
    'id': 21,
    'question':
        'Seorang guru mengamati grafik suhu ruang kelas naik dari 27 °C ke 31 °C pada pukul 13.00–14.00, lalu menyimpulkan bahwa AC ruangan pasti dimatikan pada jam tersebut. Evaluasi yang paling tepat terhadap kesimpulan tersebut adalah ...',
    'options': [
      'Kesimpulan sudah pasti benar karena grafik suhu hanya naik jika AC dimatikan',
      'Kesimpulan belum dapat dipastikan karena penyebab kenaikan butuh informasi tambahan',
      'Kesimpulan keliru karena grafik garis tidak dapat menunjukkan kenaikan suhu',
      'Kesimpulan benar selama dashboard juga menampilkan angka kelembapan udara',
    ],
    'correctAnswer': 1,
    'explanation':
        'Grafik hanya menunjukkan adanya perubahan nilai suhu pada rentang waktu tertentu. Penyebab kenaikan suhu (misalnya AC dimatikan, pintu terbuka, atau cuaca luar panas) tidak dapat dipastikan hanya dari grafik tanpa informasi tambahan.',
  },
  {
    'id': 22,
    'question':
        'Sebuah dashboard monitoring hanya menampilkan angka suhu terkini tanpa riwayat waktu dan grafik. Keterbatasan utama dari desain dashboard seperti ini adalah ...',
    'options': [
      'Pengguna kesulitan melihat kecenderungan perubahan suhu dari waktu ke waktu',
      'Sensor DHT22 tidak dapat mengirimkan nilai suhu terbaru ke ESP32',
      'Layanan cloud otomatis berhenti menerima data baru dari jaringan Wi-Fi',
      'Mikrokontroler ESP32 tidak bisa menjalankan instruksi pada fungsi loop()',
    ],
    'correctAnswer': 0,
    'explanation':
        'Penyajian angka cocok untuk melihat nilai saat ini, sedangkan grafik garis dan tabel dibutuhkan agar pengguna dapat melihat riwayat dan memahami kecenderungan perubahan data dari waktu ke waktu.',
  },
  {
    'id': 23,
    'question':
        'Dalam proyek akhir monitoring ruangan, sebuah tim ingin memastikan tampilan dashboard benar-benar mencerminkan kondisi fisik yang dibaca sensor. Pengujian yang paling tepat dilakukan adalah ...',
    'options': [
      'Mengisi dashboard dengan angka perkiraan lalu mencocokkan warnanya',
      'Mengubah kondisi suhu di sekitar sensor lalu mengamati perubahan di dashboard',
      'Memeriksa kode program tanpa menjalankan koneksi jaringan ke layanan cloud',
      'Mengganti grafik garis menjadi tabel statis agar angkanya tidak berubah',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pengujian sistem monitoring yang tepat dilakukan dengan mengubah kondisi pada sensor (atau nilai simulasi) lalu memverifikasi bahwa perubahan tersebut mengalir melalui ESP32, jaringan, dan cloud hingga tampil sesuai di dashboard.',
  },
  {
    'id': 24,
    'question':
        'Saat memeriksa sistem monitoring yang bermasalah, seorang siswa menemukan bahwa sensor DHT22 dan pembacaan ESP32 bekerja baik di Serial Monitor, tetapi layanan penerima cloud tidak mendapatkan data. Masalah pada sistem tersebut paling tepat dikategorikan sebagai masalah ...',
    'options': [
      'Penyajian informasi pada antarmuka dashboard',
      'Pembacaan kondisi fisik oleh komponen sensor',
      'Koneksi jaringan atau proses pengiriman data',
      'Pemilihan bentuk grafik garis pada tampilan web',
    ],
    'correctAnswer': 2,
    'explanation':
        'Karena sensor dan pembacaan ESP32 sudah berjalan baik tetapi data belum sampai ke layanan penerima cloud, gangguan berada pada tahap koneksi jaringan atau proses pengiriman data menggunakan protokol yang sesuai.',
  },
  {
    'id': 25,
    'question':
        'Mengapa penting membedakan peran dashboard dari peran mikrokontroler ESP32 dalam merancang sistem monitoring IoT?',
    'options': [
      'Agar dashboard hanya berfokus menyajikan data tanpa dibebani tugas membaca sensor',
      'Agar ESP32 dapat menampilkan grafik garis langsung tanpa memerlukan layanan cloud',
      'Agar sensor DHT22 dapat terhubung langsung ke dashboard tanpa mikrokontroler',
      'Agar sistem monitoring tidak memerlukan protokol komunikasi saat mengirim data',
    ],
    'correctAnswer': 0,
    'explanation':
        'Dalam arsitektur sistem IoT, setiap komponen memiliki peran spesifik: sensor membaca lingkungan, ESP32 memproses dan mengirim data, cloud mengelola data, dan dashboard bertugas menyajikan informasi agar mudah diamati pengguna.',
  },
];
