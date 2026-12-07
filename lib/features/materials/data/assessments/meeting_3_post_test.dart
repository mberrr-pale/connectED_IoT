const List<Map<String, dynamic>> meeting3PostTestQuestions = [
  {
    'id': 1,
    'question':
        'ESP32 berhasil membaca suhu 29 °C dan kelembapan 70% pada Serial Monitor, tetapi data tidak ditemukan pada cloud. Kesimpulan awal yang paling tepat adalah ...',
    'options': [
      'Sensor pasti rusak karena cloud tidak menerima data',
      'Pembacaan lokal berhasil, sehingga pemeriksaan dilanjutkan ke proses koneksi dan pengiriman data',
      'Dashboard harus dibuat ulang sebelum memeriksa koneksi',
      'Nilai suhu terlalu tinggi untuk dikirim ke cloud',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pembacaan sensor secara lokal telah berhasil, sehingga pemeriksaan selanjutnya perlu difokuskan pada koneksi dan proses pengiriman data. Nilai yang tampil pada Serial Monitor menunjukkan bahwa ESP32 sudah memperoleh data dari sensor, tetapi belum membuktikan bahwa data tersebut berhasil dikirim dan diterima oleh layanan cloud.',
  },
  {
    'id': 2,
    'question':
        'Dalam alur integrasi cloud, mengapa koneksi jaringan harus diperiksa sebelum menyimpulkan bahwa layanan cloud bermasalah?',
    'options': [
      'Karena sensor hanya bekerja ketika dashboard dibuka',
      'Karena cloud selalu memerlukan koneksi USB',
      'Karena gangguan jaringan dapat menghalangi data mencapai layanan tujuan',
      'Karena koneksi jaringan menentukan nilai suhu yang dibaca sensor',
    ],
    'correctAnswer': 2,
    'explanation':
        'Koneksi jaringan perlu diperiksa karena gangguan pada jaringan dapat menghalangi ESP32 mengirimkan data ke layanan tujuan. Meskipun konfigurasi cloud sudah benar, data tetap tidak akan sampai apabila perangkat tidak terhubung ke jaringan dengan baik.',
  },
  {
    'id': 3,
    'question':
        'ESP32 terhubung ke broker MQTT, tetapi data tidak diterima oleh aplikasi yang berlangganan. Pemeriksaan yang paling relevan adalah ...',
    'options': [
      'Kesesuaian topik publish dan subscribe serta konfigurasi broker',
      'Warna kabel USB',
      'Nama file gambar dashboard',
      'Ukuran huruf pada Serial Monitor',
    ],
    'correctAnswer': 0,
    'explanation':
        'Pemeriksaan perlu difokuskan pada kesesuaian topik publish dan subscribe serta konfigurasi broker MQTT. Koneksi ke broker saja belum menjamin pesan diterima oleh aplikasi karena pesan harus dikirim melalui topik yang sesuai dan diteruskan kepada subscriber yang tepat.',
  },
  {
    'id': 4,
    'question':
        'Sebuah layanan cloud menolak koneksi dari ESP32. Informasi yang paling relevan untuk diperiksa adalah ...',
    'options': [
      'Jenis grafik yang akan digunakan',
      'Warna LED pada simulasi',
      'Nama variabel yang hanya digunakan untuk komentar',
      'Alamat dan port layanan, status koneksi, serta autentikasi yang disyaratkan',
    ],
    'correctAnswer': 3,
    'explanation':
        'Informasi yang perlu diperiksa meliputi alamat dan port layanan, status koneksi, serta autentikasi yang disyaratkan. Layanan cloud memiliki pengaturan koneksi tertentu yang harus dipenuhi agar ESP32 dapat terhubung dan mengirimkan data.',
  },
  {
    'id': 5,
    'question':
        'Mengapa pengujian integrasi sebaiknya dilakukan dari sensor hingga layanan cloud secara bertahap?',
    'options': [
      'Agar semua bagian dapat dilewati jika satu bagian berhasil',
      'Agar lokasi kegagalan dapat diidentifikasi dengan lebih tepat',
      'Agar data sensor tidak perlu divalidasi',
      'Agar dashboard dapat bekerja tanpa sumber data',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pengujian bertahap membantu menemukan lokasi kegagalan dengan lebih tepat karena setiap bagian memiliki fungsi yang berbeda. Pemeriksaan dapat dimulai dari pembacaan sensor, dilanjutkan ke koneksi jaringan dan pengiriman data, kemudian memastikan data benar-benar diterima oleh layanan cloud.',
  },
  {
    'id': 6,
    'question':
        'Data telah dipublikasikan oleh ESP32, tetapi dashboard tetap kosong. Langkah analisis berikutnya yang paling tepat adalah ...',
    'options': [
      'Mengubah nilai sensor berulang kali tanpa memeriksa layanan penerima',
      'Menghapus program ESP32 yang sudah bekerja',
      'Memastikan cloud atau layanan penerima benar-benar menerima dan menyediakan data yang dibutuhkan dashboard',
      'Mengganti semua pin sensor',
    ],
    'correctAnswer': 2,
    'explanation':
        'Pemeriksaan perlu dilanjutkan dengan memastikan bahwa layanan penerima benar-benar menerima dan menyediakan data yang dibutuhkan dashboard. Status pengiriman dari ESP32 belum menjamin data sudah tersedia untuk ditampilkan, sehingga alur penerimaan data dan penghubung antara layanan cloud dengan dashboard juga perlu diperiksa.',
  },
  {
    'id': 7,
    'question':
        'Dalam pengujian pengiriman data, mengapa format dan struktur data perlu diperiksa?',
    'options': [
      'Karena layanan penerima mungkin mengharapkan format atau nama field tertentu',
      'Karena format data menentukan apakah ESP32 memiliki pin Wi-Fi',
      'Karena data yang benar selalu ditolak jika berbentuk angka',
      'Karena struktur data menggantikan koneksi jaringan',
    ],
    'correctAnswer': 0,
    'explanation':
        'Layanan penerima mungkin mengharapkan format atau nama field tertentu, karena data yang dikirim harus sesuai dengan struktur yang dapat dibaca oleh layanan tujuan. Format yang tidak sesuai dapat menyebabkan data gagal diproses atau ditampilkan.',
  },
  {
    'id': 8,
    'question':
        'Jika layanan cloud memerlukan kunci API atau kredensial, tindakan yang paling tepat adalah ...',
    'options': [
      'Menampilkan kredensial di dashboard publik agar mudah diperiksa',
      'Mengirim kredensial melalui nama topik tanpa pengamanan',
      'Menghapus autentikasi meskipun diwajibkan layanan',
      'Menggunakan konfigurasi yang benar dan menjaga kredensial agar tidak dibagikan secara terbuka',
    ],
    'correctAnswer': 3,
    'explanation':
        'Kunci API atau kredensial perlu dikonfigurasi sesuai ketentuan layanan dan dijaga agar tidak dibagikan secara terbuka. Informasi tersebut digunakan untuk autentikasi, sehingga pengelolaannya perlu diperhatikan agar akses ke layanan tidak disalahgunakan oleh pihak lain.',
  },
  {
    'id': 9,
    'question':
        'Integrasi cloud langsung belum tersedia pada simulasi Wokwi yang digunakan. Cara pembelajaran yang tetap mengukur pemahaman secara tepat adalah ...',
    'options': [
      'Menganggap data telah terkirim tanpa bukti',
      'Meminta peserta didik menganalisis skenario kegagalan dan menyusun alur pengiriman data atau menggunakan data contoh yang ditandai dengan jelas',
      'Menilai peserta didik hanya dari warna rangkaian',
      'Melewati pembahasan jaringan dan cloud',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pemahaman integrasi cloud tetap dapat dinilai melalui analisis skenario kegagalan, penyusunan alur pengiriman data, atau penggunaan data contoh yang diberi label dengan jelas. Pendekatan ini membantu peserta didik memahami proses komunikasi dan pemecahan masalah tanpa menganggap bahwa pengiriman data sungguhan telah berhasil dilakukan.',
  },
  {
    'id': 10,
    'question':
        'Urutan diagnosis yang paling sistematis ketika data tidak sampai ke cloud adalah ...',
    'options': [
      'Mendesain dashboard, mengganti sensor, lalu menghapus program',
      'Mengganti ESP32, mengubah tampilan, lalu memeriksa Serial Monitor',
      'Memastikan pembacaan sensor, memeriksa koneksi dan konfigurasi pengiriman, lalu memverifikasi data pada layanan penerima',
      'Mengubah grafik, mengganti topik, lalu mengabaikan status jaringan',
    ],
    'correctAnswer': 2,
    'explanation':
        'Diagnosis sebaiknya dimulai dengan memastikan pembacaan sensor berhasil, kemudian memeriksa koneksi jaringan dan konfigurasi pengiriman, lalu memverifikasi penerimaan data pada layanan cloud. Urutan ini membantu menemukan sumber masalah secara bertahap dari perangkat hingga layanan tujuan tanpa melewatkan bagian penting dalam proses integrasi.',
  },
  {
    'id': 11,
    'question':
        'Selain menerima dan menyediakan data bagi aplikasi lain, manfaat utama layanan cloud dalam sistem monitoring suhu ruangan adalah ...',
    'options': [
      'Menyimpan riwayat pembacaan sehingga pengguna dapat melihat perubahan suhu dari waktu ke waktu',
      'Menggantikan sensor DHT22 dalam mengukur suhu udara',
      'Mengubah pin input/output pada mikrokontroler secara fisik',
      'Menyalakan LED pada papan ESP32 tanpa program',
    ],
    'correctAnswer': 0,
    'explanation':
        'Layanan cloud dapat menyimpan riwayat pembacaan data yang dikirim secara berkala oleh ESP32, sehingga pengguna dapat mengamati perubahan suhu ruangan dari waktu ke waktu.',
  },
  {
    'id': 12,
    'question':
        'Manakah urutan alur data dari perangkat ke layanan cloud yang paling tepat pada proyek monitoring?',
    'options': [
      'Cloud → Wi-Fi → ESP32 → DHT22',
      'ESP32 → Protokol Komunikasi → DHT22 → Cloud',
      'DHT22 → ESP32 → Wi-Fi → Protokol Komunikasi → Cloud',
      'DHT22 → Cloud → Wi-Fi → ESP32',
    ],
    'correctAnswer': 2,
    'explanation':
        'Alur pengiriman data ke cloud berlangsung bertahap: DHT22 membaca suhu dan kelembapan, ESP32 mengambil dan mengolah data, perangkat terhubung melalui Wi-Fi, data dikirim memakai protokol komunikasi yang sesuai, lalu diterima oleh layanan cloud.',
  },
  {
    'id': 13,
    'question':
        'Agar ESP32 dapat mengirimkan data sensor ke layanan cloud melalui Wi-Fi, hal yang harus diatur di dalam program adalah ...',
    'options': [
      'Warna tampilan grafik pada dashboard',
      'Koneksi ke jaringan Wi-Fi yang sesuai, alamat layanan tujuan, dan pengaturan komunikasi',
      'Ukuran layar komputer yang membuka aplikasi',
      'Jumlah LED cadangan yang tidak terpasang',
    ],
    'correctAnswer': 1,
    'explanation':
        'Program pada ESP32 harus mengatur koneksi ke jaringan Wi-Fi yang sesuai serta mengonfigurasi alamat layanan tujuan dan pengaturan komunikasi agar data dapat dikirimkan ke cloud.',
  },
  {
    'id': 14,
    'question':
        'Bagaimana cara kerja protokol HTTP (Hypertext Transfer Protocol) saat digunakan untuk mengirim data IoT ke layanan cloud?',
    'options': [
      'Menggunakan pola publish-subscribe melalui broker tanpa alamat layanan web',
      'Mengirimkan sinyal analog langsung dari sensor ke browser',
      'Menyimpan data hanya di memori internal sensor tanpa jaringan',
      'Menggunakan pola permintaan dan respons antara klien dan layanan web ke endpoint tertentu',
    ],
    'correctAnswer': 3,
    'explanation':
        'HTTP digunakan untuk komunikasi antara klien dan layanan web dengan pola permintaan (request) dan respons, di mana ESP32 mengirimkan data ke endpoint layanan web sesuai aturan layanan.',
  },
  {
    'id': 15,
    'question':
        'Pernyataan yang paling tepat menggambarkan perbedaan antara HTTP dan MQTT dalam integrasi cloud adalah ...',
    'options': [
      'HTTP menggunakan pola permintaan-respons ke endpoint layanan web, sedangkan MQTT menggunakan mekanisme publish-subscribe melalui broker dan topic',
      'HTTP hanya dapat digunakan untuk teks, sedangkan MQTT tidak membutuhkan jaringan',
      'MQTT mengirim data ke endpoint web tanpa broker, sedangkan HTTP menggunakan topic',
      'HTTP dan MQTT tidak memerlukan konfigurasi layanan penerima sama sekali',
    ],
    'correctAnswer': 0,
    'explanation':
        'HTTP bekerja dengan pola permintaan dan respons ke endpoint layanan web, sedangkan MQTT bekerja dengan mekanisme publish-subscribe di mana pesan diterbitkan ke topic melalui broker dan diterima oleh subscriber yang sesuai.',
  },
  {
    'id': 16,
    'question':
        'Seorang pengembang ingin memilih protokol komunikasi antara HTTP dan MQTT untuk mengirimkan data sensor ke layanan cloud tertentu. Dasar pemilihan yang paling tepat adalah ...',
    'options': [
      'Memilih protokol berdasarkan warna kabel USB yang dipakai',
      'Menyesuaikan protokol dengan dukungan dan konfigurasi layanan cloud yang digunakan',
      'Selalu menggunakan HTTP meskipun layanan cloud hanya mendukung MQTT',
      'Menghapus protokol agar data terkirim lebih cepat',
    ],
    'correctAnswer': 1,
    'explanation':
        'Pemilihan protokol komunikasi dalam integrasi IoT harus disesuaikan dengan dukungan dan konfigurasi layanan cloud penerima agar data dapat diterima dan diproses dengan benar.',
  },
  {
    'id': 17,
    'question':
        'Dalam langkah pemeriksaan pengiriman data ke cloud, mengapa aspek autentikasi dan izin akses perlu dipastikan?',
    'options': [
      'Agar sensor DHT22 dapat mengukur cahaya',
      'Agar ESP32 tidak membutuhkan koneksi Wi-Fi',
      'Agar layanan cloud mengizinkan perangkat mengirim dan menyimpan data ke akun atau endpoint yang dituju',
      'Agar data otomatis berubah menjadi grafik garis di Serial Monitor',
    ],
    'correctAnswer': 2,
    'explanation':
        'Autentikasi dan izin akses memastikan bahwa perangkat memiliki hak yang sah untuk terhubung dan mengirimkan data ke layanan cloud sehingga pengiriman tidak ditolak oleh server.',
  },
  {
    'id': 18,
    'question':
        'Data suhu sudah dikirim secara berkala oleh ESP32, tetapi layanan cloud tidak menyimpan riwayat pembacaan dari waktu ke waktu. Kemungkinan penyebab yang paling sesuai adalah ...',
    'options': [
      'Sensor DHT22 tidak mendukung pembacaan angka desimal',
      'Layanan cloud yang digunakan belum mendukung atau belum dikonfigurasi untuk fitur penyimpanan riwayat',
      'ESP32 hanya bisa mengirim data satu kali seumur hidup',
      'Kabel USB dilepas setelah Wi-Fi terhubung',
    ],
    'correctAnswer': 1,
    'explanation':
        'Fitur penyimpanan riwayat pada cloud bergantung pada kemampuan dan konfigurasi layanan yang digunakan. Jika layanan belum mendukung atau fitur penyimpanannya belum diaktifkan, riwayat pembacaan tidak akan tersimpan.',
  },
  {
    'id': 19,
    'question':
        'Sensor DHT22 terbaca dengan baik oleh ESP32 dan Wi-Fi sudah berstatus terhubung, namun data tetap gagal masuk ke layanan cloud. Langkah pemeriksaan berikutnya yang paling tepat adalah ...',
    'options': [
      'Mengganti sensor DHT22 dengan LED',
      'Memeriksa alamat layanan atau endpoint, protokol dan format data, serta autentikasi/izin akses',
      'Memutuskan koneksi Wi-Fi agar pengiriman berjalan lokal',
      'Mengubah nama variabel lokal pada kode tanpa memeriksa pengiriman',
    ],
    'correctAnswer': 1,
    'explanation':
        'Jika tahap sensor, ESP32, dan koneksi jaringan sudah aman, langkah pemeriksaan bertahap berikutnya adalah memastikan alamat layanan/endpoint, kesesuaian protokol dan format data, serta kebenaran autentikasi dan izin akses.',
  },
  {
    'id': 20,
    'question':
        'Mengapa data yang tidak muncul di cloud tidak boleh langsung disimpulkan sebagai kerusakan pada sensor?',
    'options': [
      'Karena sensor tidak berperan dalam menghasilkan data',
      'Karena cloud selalu menyimpan data meskipun sensor tidak terpasang',
      'Karena gangguan bisa terjadi pada tahap koneksi jaringan, pengiriman protokol, maupun penerimaan oleh layanan cloud',
      'Karena Serial Monitor selalu menampilkan data yang salah',
    ],
    'correctAnswer': 2,
    'explanation':
        'Data yang tidak muncul di cloud belum tentu disebabkan oleh sensor yang rusak. Masalah dapat terjadi pada pembacaan ESP32, koneksi jaringan, pengiriman protokol/format data, atau penerimaan oleh layanan cloud, sehingga pemeriksaan harus dilakukan secara bertahap.',
  },
  {
    'id': 21,
    'question':
        'Dalam proses pengiriman data dari ESP32 ke cloud melalui Wi-Fi, koneksi jaringan sudah berhasil tersambung, tetapi layanan cloud menolak data yang dikirim. Aspek yang paling tepat diperiksa pada tahap ini adalah ...',
    'options': [
      'Format data, alamat endpoint, serta autentikasi akses',
      'Jenis kabel USB yang digunakan saat mengunggah kode',
      'Posisi fisik sensor DHT22 terhadap arah angin ruangan',
      'Pengaturan pin LED berkedip pada fungsi setup()',
    ],
    'correctAnswer': 0,
    'explanation':
        'Jika pembacaan sensor dan koneksi Wi-Fi sudah berhasil namun cloud menolak data, pemeriksaan perlu difokuskan pada kesesuaian alamat layanan/endpoint, format data yang dikirim, serta kredensial autentikasi dan izin akses.',
  },
  {
    'id': 22,
    'question':
        'Seorang peserta didik membandingkan pengiriman data menggunakan HTTP dan MQTT ke layanan cloud. Pernyataan yang tepat mengenai perbedaan keduanya adalah ...',
    'options': [
      'HTTP tidak membutuhkan jaringan internet, sedangkan MQTT wajib memakai Wi-Fi',
      'HTTP memakai pola permintaan-respons ke endpoint, sedangkan MQTT memakai broker dan topic',
      'HTTP hanya dapat mengirim angka bulat, sedangkan MQTT hanya mengirim teks panjang',
      'HTTP bekerja dengan mekanisme publish-subscribe, sedangkan MQTT memakai endpoint web',
    ],
    'correctAnswer': 1,
    'explanation':
        'HTTP menggunakan pola permintaan dan respons antara klien dan endpoint layanan web, sedangkan MQTT menggunakan mekanisme publish-subscribe melalui broker dengan pengelompokan topic.',
  },
  {
    'id': 23,
    'question':
        'Pada sistem monitoring suhu ruangan, mengapa pengiriman data secara berkala ke cloud bermanfaat untuk analisis kondisi ruangan?',
    'options': [
      'Karena sensor tidak perlu lagi membaca suhu setelah pengiriman pertama',
      'Karena cloud otomatis mengubah suhu ruangan menjadi lebih sejuk',
      'Karena riwayat data yang tersimpan memungkinkan pengamatan perubahan sepanjang waktu',
      'Karena ESP32 menjadi tidak memerlukan program loop() saat berjalan',
    ],
    'correctAnswer': 2,
    'explanation':
        'Dengan pengiriman data secara berkala dan penyimpanan riwayat pada layanan cloud (jika didukung), pengguna dapat mengamati tren dan perubahan suhu ruangan dari waktu ke waktu, bukan hanya nilai sesaat.',
  },
  {
    'id': 24,
    'question':
        'Saat menguji integrasi cloud, ESP32 gagal terhubung ke jaringan Wi-Fi sehingga data tidak terkirim. Pemeriksaan awal yang paling sesuai dengan materi koneksi jaringan adalah ...',
    'options': [
      'Mengganti sensor DHT22 dengan sensor jarak HC-SR04',
      'Menghapus seluruh kode pembacaan sensor pada program',
      'Membuat tampilan grafik baru pada dashboard sebelum diuji',
      'Memeriksa konfigurasi jaringan dan status koneksi Wi-Fi',
    ],
    'correctAnswer': 3,
    'explanation':
        'Ketika koneksi ke jaringan bermasalah, hal yang perlu diperiksa meliputi konfigurasi jaringan (seperti SSID dan kata sandi) serta status koneksi sebelum memeriksa alamat layanan tujuan dan pengaturan komunikasi.',
  },
  {
    'id': 25,
    'question':
        'Dalam urutan langkah pemeriksaan pengiriman data ke cloud, apa tujuan memeriksa apakah layanan cloud menerima data setelah format dan autentikasi dipastikan benar?',
    'options': [
      'Memverifikasi bahwa sisi penerima benar-benar mencatat data yang masuk',
      'Menguji apakah sensor DHT22 masih terhubung ke pin daya ESP32',
      'Mengubah protokol komunikasi dari MQTT menjadi komunikasi serial',
      'Menghapus data lama agar memori internal ESP32 tidak penuh',
    ],
    'correctAnswer': 0,
    'explanation':
        'Langkah terakhir dalam pemeriksaan bertahap adalah memastikan layanan cloud benar-benar menerima data yang dikirim, sehingga dapat dipastikan seluruh alur dari sensor hingga cloud berjalan utuh.',
  },
];
