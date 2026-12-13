class PreviewContent {
  final String title;
  final String titleEn;

  final String nextMaterialOverview;
  final String nextMaterialOverviewEn;

  final String caseStudyTitle;
  final String caseStudyTitleEn;

  final String caseStudyDescription;
  final String caseStudyDescriptionEn;

  final List<String> learningPoints;
  final List<String> learningPointsEn;

  final String expectedResult;
  final String expectedResultEn;

  final String simulationInstruction;
  final String simulationInstructionEn;

  const PreviewContent({
    required this.title,
    required this.titleEn,
    required this.nextMaterialOverview,
    required this.nextMaterialOverviewEn,
    required this.caseStudyTitle,
    required this.caseStudyTitleEn,
    required this.caseStudyDescription,
    required this.caseStudyDescriptionEn,
    required this.learningPoints,
    required this.learningPointsEn,
    required this.expectedResult,
    required this.expectedResultEn,
    required this.simulationInstruction,
    required this.simulationInstructionEn,
  });
}

const Map<int, PreviewContent> meetingPreviewData = {
  1: PreviewContent(
    title: 'Preview Pertemuan 2',
    titleEn: 'Meeting 2 Preview',

    nextMaterialOverview:
        'Pada pertemuan berikutnya, kamu akan mempelajari bagaimana '
        'ESP32 membaca kondisi lingkungan menggunakan sensor DHT22. '
        'Kamu juga akan mengenal cara menampilkan data suhu dan '
        'kelembapan melalui Serial Monitor serta memahami dasar '
        'komunikasi IoT menggunakan protokol MQTT untuk pertukaran '
        'data antarperangkat.',
    nextMaterialOverviewEn:
        'In the next meeting, you will learn how the ESP32 reads '
        'environmental conditions using a DHT22 sensor. You will '
        'also learn how to display temperature and humidity data '
        'through the Serial Monitor and understand the basics of '
        'IoT communication using the MQTT protocol for data '
        'exchange between devices.',

    caseStudyTitle: 'Membuat LED Berkedip dengan ESP32',
    caseStudyTitleEn: 'Making an LED Blink with ESP32',

    caseStudyDescription:
        'Sebuah ruangan akan dilengkapi dengan sistem monitoring suhu. '
        'Sebelum menggunakan sensor untuk membaca suhu ruangan, kamu '
        'akan mengenal ESP32 sebagai perangkat pengendali melalui '
        'proyek sederhana menggunakan LED.\n\n'
        'Pada proyek ini, kamu akan membuat LED menyala dan mati '
        'secara bergantian melalui program yang dijalankan pada ESP32. '
        'Proyek ini menjadi langkah awal sebelum kamu menambahkan '
        'sensor pada pertemuan berikutnya.',
    caseStudyDescriptionEn:
        'A room will be equipped with a temperature monitoring system. '
        'Before using a sensor to measure the room temperature, you '
        'will get to know the ESP32 as a control device through a '
        'simple project using an LED.\n\n'
        'In this project, you will make an LED turn on and off '
        'alternately through a program running on the ESP32. This '
        'project serves as the first step before adding a sensor '
        'in the next meeting.',

    learningPoints: [
      'Mengenali ESP32, LED, dan hubungan pin yang digunakan.',
      'Membuat program untuk menyalakan dan mematikan LED secara berulang.',
      'Menjalankan simulasi dan mengamati perubahan kondisi LED.',
    ],
    learningPointsEn: [
      'Identify the ESP32, LED, and the pin connections used.',
      'Create a program to repeatedly turn the LED on and off.',
      'Run the simulation and observe changes in the LED state.',
    ],

    expectedResult:
        'LED menyala selama satu detik dan mati selama satu detik '
        'secara berulang. Kamu juga dapat menjelaskan fungsi ESP32 '
        'dan hubungan antara program dengan kondisi LED.',
    expectedResultEn:
        'The LED turns on for one second and off for one second '
        'repeatedly. You can also explain the function of the ESP32 '
        'and the relationship between the program and the LED state.',

    simulationInstruction:
        'Buka menu Simulasi, kemudian pilih Pertemuan 1 untuk mengikuti '
        'petunjuk merangkai komponen, menulis program, dan menjalankan '
        'simulasi di Wokwi.',
    simulationInstructionEn:
        'Open the Simulation menu, then select Meeting 1 to follow '
        'the instructions for assembling components, writing the '
        'program, and running the simulation in Wokwi.',
  ),

  2: PreviewContent(
    title: 'Preview Pertemuan 3',
    titleEn: 'Meeting 3 Preview',

    nextMaterialOverview:
        'Pada pertemuan berikutnya, kamu akan mempelajari cara '
        'mengirimkan data suhu dan kelembapan dari ESP32 ke layanan '
        'cloud melalui jaringan. Kamu juga akan mengenal proses '
        'komunikasi antarperangkat menggunakan protokol IoT serta '
        'memahami bagaimana data sensor dapat diterima dan disimpan '
        'oleh layanan cloud untuk dipantau lebih lanjut.',
    nextMaterialOverviewEn:
        'In the next meeting, you will learn how to send temperature '
        'and humidity data from the ESP32 to a cloud service through '
        'a network. You will also explore communication between '
        'devices using IoT protocols and understand how sensor data '
        'can be received and stored by cloud services for further '
        'monitoring.',

    caseStudyTitle: 'Membaca Suhu dan Kelembapan dengan DHT22',
    caseStudyTitleEn: 'Reading Temperature and Humidity with DHT22',

    caseStudyDescription:
        'Pada pertemuan sebelumnya, kamu telah menggunakan ESP32 '
        'untuk mengendalikan LED. Sekarang, proyek tersebut akan '
        'dikembangkan dengan menambahkan sensor DHT22 agar ESP32 '
        'dapat membaca suhu dan kelembapan ruangan.\n\n'
        'Kamu akan mempelajari cara menghubungkan sensor ke ESP32, '
        'membaca data yang dihasilkan, dan menampilkannya melalui '
        'Serial Monitor.',
    caseStudyDescriptionEn:
        'In the previous meeting, you used the ESP32 to control an '
        'LED. Now, the project will be developed further by adding '
        'a DHT22 sensor so that the ESP32 can read room temperature '
        'and humidity.\n\n'
        'You will learn how to connect the sensor to the ESP32, '
        'read the generated data, and display it through the '
        'Serial Monitor.',

    learningPoints: [
      'Mengenali fungsi sensor DHT22 untuk membaca suhu dan kelembapan.',
      'Menambahkan DHT22 ke rangkaian ESP32 yang sudah dibuat.',
      'Menampilkan data suhu dan kelembapan melalui Serial Monitor.',
      'Mengamati perubahan data ketika kondisi sensor diubah.',
      'Memahami alur data dari sensor hingga ditampilkan oleh ESP32.',
    ],
    learningPointsEn: [
      'Identify the function of the DHT22 sensor in measuring temperature and humidity.',
      'Add the DHT22 to the existing ESP32 circuit.',
      'Display temperature and humidity data through the Serial Monitor.',
      'Observe data changes when the sensor conditions are modified.',
      'Understand the data flow from the sensor until it is displayed by the ESP32.',
    ],

    expectedResult:
        'ESP32 dapat membaca suhu dan kelembapan dari DHT22, '
        'kemudian menampilkan hasil pembacaannya melalui Serial Monitor.',
    expectedResultEn:
        'The ESP32 can read temperature and humidity from the DHT22, '
        'then display the readings through the Serial Monitor.',

    simulationInstruction:
        'Buka menu Simulasi Pertemuan 2 untuk mengikuti langkah '
        'penambahan sensor DHT22, menyesuaikan program, dan menguji '
        'pembacaan data di Wokwi.',
    simulationInstructionEn:
        'Open the Meeting 2 Simulation menu to follow the steps '
        'for adding the DHT22 sensor, adjusting the program, and '
        'testing data readings in Wokwi.',
  ),

  3: PreviewContent(
    title: 'Preview Pertemuan 4',
    titleEn: 'Meeting 4 Preview',

    nextMaterialOverview:
        'Pada pertemuan berikutnya, kamu akan mempelajari cara '
        'menyajikan data suhu dan kelembapan yang telah dikirim ke '
        'cloud melalui dashboard monitoring. Kamu akan mengenal cara '
        'menampilkan data dalam bentuk angka, tabel, atau grafik serta '
        'memahami bagaimana dashboard membantu pengguna memantau '
        'kondisi ruangan dengan lebih mudah.',
    nextMaterialOverviewEn:
        'In the next meeting, you will learn how to present '
        'temperature and humidity data sent to the cloud through '
        'a monitoring dashboard. You will explore how to display '
        'data in the form of numbers, tables, or charts and '
        'understand how dashboards help users monitor room '
        'conditions more easily.',

    caseStudyTitle: 'Mengirim Data Sensor ke Cloud',
    caseStudyTitleEn: 'Sending Sensor Data to the Cloud',

    caseStudyDescription:
        'Pada pertemuan sebelumnya, kamu telah berhasil membaca '
        'suhu dan kelembapan menggunakan ESP32 dan DHT22. Namun, '
        'data tersebut masih ditampilkan melalui Serial Monitor. '
        'Pada proyek ini, kamu akan mempelajari cara mengirimkan '
        'data sensor melalui jaringan ke layanan cloud agar data '
        'dapat diterima dan dipantau melalui layanan tersebut.',
    caseStudyDescriptionEn:
        'In the previous meeting, you successfully read '
        'temperature and humidity using the ESP32 and DHT22. '
        'However, the data was still displayed through the '
        'Serial Monitor. In this project, you will learn how '
        'to send sensor data over a network to a cloud service '
        'so that the data can be received and monitored through '
        'that service.',

    learningPoints: [
      'Memahami alur pengiriman data dari sensor, ESP32, jaringan, hingga cloud.',
      'Mengenal konfigurasi koneksi dan protokol komunikasi yang digunakan.',
      'Menyesuaikan program agar data sensor dapat dikirim ke layanan cloud.',
      'Memeriksa apakah data berhasil diterima oleh layanan tujuan.',
      'Mengidentifikasi kemungkinan penyebab kegagalan pengiriman data.',
    ],
    learningPointsEn: [
      'Understand the data transmission flow from the sensor and ESP32 through the network to the cloud.',
      'Identify the connection configuration and communication protocols used.',
      'Adjust the program so that sensor data can be sent to a cloud service.',
      'Check whether the data has been successfully received by the destination service.',
      'Identify possible causes of data transmission failures.',
    ],

    expectedResult:
        'Proyek monitoring suhu dan kelembapan yang dapat membaca '
        'data dari sensor DHT22 dan mengirimkannya ke layanan cloud '
        'untuk diterima dan dipantau.',
    expectedResultEn:
        'A temperature and humidity monitoring project that can '
        'read data from the DHT22 sensor and send it to a cloud '
        'service for receiving and monitoring.',

    simulationInstruction:
        'Buka menu Simulasi Pertemuan 3 untuk mempelajari konfigurasi '
        'koneksi, mencoba pengiriman data, dan memeriksa hasilnya '
        'sesuai fasilitas simulasi yang disediakan.',
    simulationInstructionEn:
        'Open the Meeting 3 Simulation menu to learn about '
        'connection configuration, try sending data, and check '
        'the results using the available simulation features.',
  ),

  4: PreviewContent(
    title: 'Tugas Akhir Pertemuan 4',
    titleEn: 'Meeting 4 Final Project',

    nextMaterialOverview:
        'Pada tugas akhir ini, kamu akan menggabungkan materi '
        'dari Pertemuan 1 hingga Pertemuan 4 untuk mengembangkan '
        'sistem monitoring suhu dan kelembapan ruangan berbasis IoT. '
        'Proyek mencakup penggunaan ESP32 dan DHT22, pengiriman data '
        'ke layanan cloud, serta penyajian hasil pemantauan melalui '
        'dashboard monitoring.',
    nextMaterialOverviewEn:
        'In this final project, you will combine the material '
        'from Meetings 1 to 4 to develop an IoT-based room '
        'temperature and humidity monitoring system. The project '
        'includes using the ESP32 and DHT22, sending data to a '
        'cloud service, and presenting monitoring results through '
        'a monitoring dashboard.',

    caseStudyTitle:
        'Sistem Monitoring Suhu dan Kelembapan Ruangan Berbasis IoT',
    caseStudyTitleEn:
        'IoT-Based Room Temperature and Humidity Monitoring System',

    caseStudyDescription:
        'Sebuah ruangan membutuhkan sistem pemantauan suhu dan '
        'kelembapan agar kondisinya dapat diamati dengan lebih mudah. '
        'Untuk memenuhi kebutuhan tersebut, kamu akan mengembangkan '
        'sistem monitoring berbasis IoT menggunakan ESP32 dan sensor DHT22.\n\n'
        'Proyek ini merupakan kelanjutan dari kegiatan pada empat '
        'pertemuan sebelumnya. Kamu akan menggabungkan pengendalian '
        'LED, pembacaan data sensor, pengiriman data ke layanan cloud, '
        'dan penyajian informasi melalui dashboard monitoring menjadi '
        'satu sistem yang saling terhubung.',
    caseStudyDescriptionEn:
        'A room needs a temperature and humidity monitoring system '
        'so that its conditions can be observed more easily. To meet '
        'this need, you will develop an IoT-based monitoring system '
        'using the ESP32 and a DHT22 sensor.\n\n'
        'This project continues the activities from the previous '
        'four meetings. You will combine LED control, sensor data '
        'reading, data transmission to a cloud service, and '
        'information presentation through a monitoring dashboard '
        'into one interconnected system.',

    learningPoints: [
      'Menggabungkan rangkaian ESP32 dan DHT22 untuk membaca suhu dan kelembapan.',
      'Mengintegrasikan pengendalian LED sesuai program yang dibuat.',
      'Menerapkan alur pengiriman data sensor ke layanan cloud.',
      'Menyajikan data pemantauan melalui dashboard.',
      'Menguji kesesuaian pembacaan sensor dan tampilan data.',
      'Menjelaskan alur kerja sistem monitoring yang dikembangkan.',
    ],
    learningPointsEn: [
      'Combine the ESP32 and DHT22 circuit to read temperature and humidity.',
      'Integrate LED control according to the program created.',
      'Implement the process of sending sensor data to a cloud service.',
      'Present monitoring data through a dashboard.',
      'Test the consistency between sensor readings and displayed data.',
      'Explain the workflow of the developed monitoring system.',
    ],

    expectedResult:
        'Satu proyek sistem monitoring suhu dan kelembapan ruangan '
        'berbasis IoT yang dikembangkan secara bertahap dari '
        'Pertemuan 1 hingga Pertemuan 4, dilengkapi rangkaian ESP32 '
        'dan DHT22, alur pengiriman data, dashboard monitoring, '
        'serta hasil pengujian sistem.',
    expectedResultEn:
        'An IoT-based room temperature and humidity monitoring '
        'system project developed step by step from Meeting 1 '
        'to Meeting 4, complete with an ESP32 and DHT22 circuit, '
        'data transmission flow, monitoring dashboard, and '
        'system testing results.',

    simulationInstruction:
        'Buka menu Simulasi Pertemuan 4 untuk mengembangkan dan '
        'menguji proyek akhir berdasarkan materi yang telah dipelajari. '
        'Periksa pembacaan sensor, alur pengiriman data, tampilan '
        'dashboard, dan kesesuaian hasil pengujian.',
    simulationInstructionEn:
        'Open the Meeting 4 Simulation menu to develop and test '
        'the final project based on the material you have learned. '
        'Check the sensor readings, data transmission flow, '
        'dashboard display, and consistency of the test results.',
  ),
};
