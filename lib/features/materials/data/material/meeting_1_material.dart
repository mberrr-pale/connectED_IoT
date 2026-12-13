import '../../models/lesson_section.dart';

const String meeting1Title = 'Konsep IoT dan Mikrokontroler';
const String meeting1TitleEn = 'IoT and Microcontroller Concepts';

const List<LessonSection> meeting1Sections = [
  LessonSection(
    title: 'Pengertian Internet of Things (IoT)',
    titleEn: 'Understanding the Internet of Things (IoT)',
    type: LessonSectionType.text,
    content:
        'Internet of Things (IoT) adalah konsep menghubungkan '
        'perangkat fisik ke jaringan agar perangkat dapat '
        'mengumpulkan, bertukar, atau mengirimkan data. Data '
        'tersebut dapat digunakan untuk memantau kondisi atau '
        'menjalankan tindakan tertentu.\n\n'
        'Contohnya, sistem monitoring suhu ruangan dapat '
        'membaca suhu melalui sensor, memproses data menggunakan '
        'ESP32, lalu mengirimkannya ke aplikasi untuk dipantau.',
    contentEn:
        'The Internet of Things (IoT) is a concept that connects '
        'physical devices to a network so they can collect, '
        'exchange, or transmit data. This data can be used to '
        'monitor conditions or perform specific actions.\n\n'
        'For example, a room temperature monitoring system can '
        'read the temperature through a sensor, process the data '
        'using an ESP32, and then send it to an application for monitoring.',
  ),

  LessonSection(
    title: 'Karakteristik dan Contoh Penerapan IoT',
    titleEn: 'IoT Characteristics and Application Examples',
    type: LessonSectionType.bulletList,
    bulletItems: [
      'Perangkat fisik: memiliki komponen yang dapat membaca kondisi atau melakukan tindakan.',
      'Pengumpulan data: perangkat dapat memperoleh data dari lingkungan melalui sensor.',
      'Konektivitas: perangkat dapat berkomunikasi melalui jaringan.',
      'Pemanfaatan data: data digunakan untuk pemantauan, analisis, atau pengendalian.',
      'Lampu pintar: lampu dapat dikendalikan melalui aplikasi.',
      'Monitoring suhu ruangan: suhu dan kelembapan dapat dipantau melalui perangkat digital.',
      'Penyiraman tanaman otomatis: sistem mengatur penyiraman berdasarkan kondisi tanah.',
      'Monitoring mesin industri: sensor membantu memantau kondisi mesin.',
    ],
    bulletItemsEn: [
      'Physical devices: contain components that can detect conditions or perform actions.',
      'Data collection: devices can obtain environmental data through sensors.',
      'Connectivity: devices can communicate through a network.',
      'Data utilization: data is used for monitoring, analysis, or control.',
      'Smart lighting: lights can be controlled through an application.',
      'Room temperature monitoring: temperature and humidity can be monitored through digital devices.',
      'Automatic plant watering: the system controls watering based on soil conditions.',
      'Industrial machine monitoring: sensors help monitor machine conditions.',
    ],
  ),

  LessonSection(
    title: 'Komponen Utama Sistem IoT',
    titleEn: 'Main Components of an IoT System',
    type: LessonSectionType.text,
    content:
        'Sistem IoT terdiri dari beberapa komponen yang saling '
        'terhubung dan bekerja sama untuk mengumpulkan, memproses, '
        'mengirimkan, serta menyajikan data. Komponen utama yang '
        'dibahas meliputi mikrokontroler, sensor, jaringan '
        'komunikasi, cloud, dan dashboard.',
    contentEn:
        'An IoT system consists of several interconnected components '
        'that work together to collect, process, transmit, and present '
        'data. The main components discussed include microcontrollers, '
        'sensors, communication networks, cloud services, and dashboards.',
  ),

  LessonSection(
    title: 'Mikrokontroler dalam Sistem IoT',
    titleEn: 'Microcontrollers in IoT Systems',
    type: LessonSectionType.image,
    content:
        'Mikrokontroler berfungsi sebagai pusat kendali yang '
        'menjalankan program untuk menerima masukan, memproses '
        'data, dan mengendalikan komponen lain. ESP32 memiliki '
        'konektivitas Wi-Fi dan Bluetooth pada banyak variannya '
        'sehingga cocok untuk proyek IoT.',
    contentEn:
        'A microcontroller acts as a control center that runs '
        'programs to receive input, process data, and control '
        'other components. Many ESP32 variants support Wi-Fi '
        'and Bluetooth connectivity, making them suitable for IoT projects.',
    imagePath: 'assets/images/materials/meeting_1/mikrokontroler.png',
    caption: 'Ilustrasi mikrokontroler sebagai pusat kendali sistem IoT.',
    captionEn: 'An illustration of a microcontroller as the control center of an IoT system.',
  ),

  LessonSection(
    title: 'Sensor',
    titleEn: 'Sensors',
    type: LessonSectionType.image,
    content:
        'Sensor adalah komponen yang berfungsi mendeteksi atau '
        'mengukur kondisi fisik di lingkungan, kemudian mengubah '
        'hasil pengukuran menjadi sinyal yang dapat dibaca oleh '
        'sistem. Jenis sensor bergantung pada kondisi yang ingin '
        'diketahui, seperti suhu, kelembapan, cahaya, atau gerakan.\n\n'
        'Dalam proyek connectEdIoT, sensor DHT22 digunakan untuk '
        'membaca suhu dan kelembapan ruangan.',
    contentEn:
        'A sensor is a component that detects or measures physical '
        'conditions in the environment and converts the measurement '
        'results into signals that can be read by a system. The type '
        'of sensor depends on the condition being measured, such as '
        'temperature, humidity, light, or motion.\n\n'
        'In the connectEdIoT project, the DHT22 sensor is used to '
        'measure room temperature and humidity.',
    imagePath: 'assets/images/materials/meeting_1/sensor.png',
    caption: 'Ilustrasi sensor untuk membaca kondisi lingkungan.',
    captionEn:
        'An illustration of a sensor used to detect environmental conditions.',
  ),

  LessonSection(
    title: 'Jaringan Komunikasi',
    titleEn: 'Communication Networks',
    type: LessonSectionType.image,
    content:
        'Jaringan komunikasi menjadi jalur untuk mengirimkan '
        'data dari perangkat ke perangkat atau layanan lain. '
        'Salah satu jaringan yang sering digunakan dalam IoT '
        'adalah Wi-Fi.\n\n'
        'Sebagai contoh, ESP32 menggunakan Wi-Fi untuk mengirimkan '
        'data suhu dan kelembapan ke layanan cloud. Pengiriman '
        'data mengikuti protokol komunikasi yang digunakan.',
    contentEn:
        'A communication network provides a pathway for transmitting '
        'data between devices or to other services. One of the '
        'networks commonly used in IoT is Wi-Fi.\n\n'
        'For example, an ESP32 uses Wi-Fi to send temperature and '
        'humidity data to a cloud service. Data transmission follows '
        'the communication protocol being used.',
    imagePath: 'assets/images/materials/meeting_1/jaringan.png',
    caption: 'Ilustrasi jaringan komunikasi pada sistem IoT.',
    captionEn: 'An illustration of communication networks in an IoT system.',
  ),

  LessonSection(
    title: 'Cloud dan Dashboard',
    titleEn: 'Cloud and Dashboard',
    type: LessonSectionType.image,
    content:
        'Cloud merupakan layanan yang dapat menerima dan menyimpan '
        'data dari perangkat IoT. Dashboard adalah tampilan yang '
        'menyajikan data agar pengguna lebih mudah membaca dan '
        'memantau kondisi perangkat atau lingkungan.\n\n'
        'Data dapat disajikan dalam bentuk angka, tabel, maupun '
        'grafik sehingga perubahan kondisi lebih mudah dipahami.',
    contentEn:
        'Cloud services can receive and store data from IoT devices. '
        'A dashboard is an interface that presents data so users can '
        'easily read and monitor device or environmental conditions.\n\n'
        'Data can be presented as numbers, tables, or charts, making '
        'changes in conditions easier to understand.',
    imagePath: 'assets/images/materials/meeting_1/cloud_dashboard.png',
    caption: 'Ilustrasi cloud dan dashboard monitoring IoT.',
    captionEn:
        'An illustration of cloud services and an IoT monitoring dashboard.',
  ),

  LessonSection(
    title: 'Pengertian dan Fungsi Mikrokontroler',
    titleEn: 'Definition and Functions of a Microcontroller',
    type: LessonSectionType.text,
    content:
        'Mikrokontroler adalah sirkuit terpadu berukuran kecil '
        'yang dirancang untuk menjalankan fungsi pengendalian '
        'tertentu. Di dalamnya terdapat unit pemroses, memori, '
        'serta antarmuka input/output yang digunakan untuk '
        'menerima masukan dan mengendalikan komponen lain.\n\n'
        'Berbeda dengan komputer pribadi yang dirancang untuk '
        'beragam kebutuhan, mikrokontroler umumnya diprogram '
        'untuk menjalankan tugas tertentu pada sistem elektronik.',
    contentEn:
        'A microcontroller is a small integrated circuit designed '
        'to perform specific control functions. It contains a '
        'processing unit, memory, and input/output interfaces '
        'used to receive input and control other components.\n\n'
        'Unlike personal computers, which are designed for various '
        'purposes, microcontrollers are generally programmed to '
        'perform specific tasks in electronic systems.',
  ),

  LessonSection(
    title: 'Struktur Internal Mikrokontroler',
    titleEn: 'Internal Structure of a Microcontroller',
    type: LessonSectionType.image,
    content:
        'Mikrokontroler mengintegrasikan beberapa bagian penting '
        'dalam satu chip, seperti CPU untuk menjalankan instruksi, '
        'memori untuk menyimpan program dan data, serta port '
        'input/output untuk berkomunikasi dengan komponen luar.\n\n'
        'Mikrokontroler tertentu juga memiliki timer, counter, '
        'ADC, dan antarmuka komunikasi. Ketersediaan fitur '
        'bergantung pada jenis mikrokontrolernya.',
    contentEn:
        'A microcontroller integrates several important components '
        'into a single chip, such as a CPU for executing instructions, '
        'memory for storing programs and data, and input/output ports '
        'for communicating with external components.\n\n'
        'Some microcontrollers also include timers, counters, ADCs, '
        'and communication interfaces. The available features depend '
        'on the type of microcontroller.',
    imagePath: 'assets/images/materials/meeting_1/struktur_mikrokontroler.png',
    caption: 'Ilustrasi struktur internal mikrokontroler.',
    captionEn: 'An illustration of a microcontroller’s internal structure.',
  ),

  LessonSection(
    title: 'Fungsi Pendukung Mikrokontroler',
    titleEn: 'Supporting Functions of a Microcontroller',
    type: LessonSectionType.bulletList,
    bulletItems: [
      'Timer: mengatur interval waktu atau durasi suatu proses.',
      'Counter: menghitung kejadian atau pulsa yang diterima.',
      'Pembangkit osilasi: menyediakan sumber clock untuk pengaturan waktu kerja sistem.',
      'Decoder dan encoder: mengubah representasi informasi sesuai kebutuhan sistem.',
      'Flip-flop: menyimpan satu bit informasi dalam rangkaian digital.',
      'ADC (Analog-to-Digital Converter): mengubah sinyal analog menjadi nilai digital.',
    ],
    bulletItemsEn: [
      'Timer: controls time intervals or the duration of a process.',
      'Counter: counts events or received pulses.',
      'Oscillator: provides a clock source for the system’s timing operations.',
      'Decoder and encoder: convert information representations according to system requirements.',
      'Flip-flop: stores one bit of information in a digital circuit.',
      'ADC (Analog-to-Digital Converter): converts analog signals into digital values.',
    ],
  ),

  LessonSection(
    title: 'ESP32',
    titleEn: 'ESP32',
    type: LessonSectionType.image,
    content:
        'ESP32 adalah keluarga mikrokontroler yang dapat '
        'diprogram untuk mengendalikan perangkat elektronik. '
        'Banyak variannya memiliki Wi-Fi dan Bluetooth sehingga '
        'cocok digunakan untuk proyek IoT yang membutuhkan '
        'koneksi nirkabel.\n\n'
        'Pada connectEdIoT, ESP32 digunakan untuk membaca data '
        'sensor, menjalankan instruksi, dan mengirimkan data '
        'ke layanan lain melalui jaringan.',
    contentEn:
        'ESP32 is a family of microcontrollers that can be '
        'programmed to control electronic devices. Many variants '
        'support Wi-Fi and Bluetooth, making them suitable for IoT '
        'projects that require wireless connectivity.\n\n'
        'In connectEdIoT, the ESP32 is used to read sensor data, '
        'execute instructions, and transmit data to other services '
        'through a network.',
    imagePath: 'assets/images/materials/meeting_1/esp32.png',
    caption: 'Contoh papan pengembangan ESP32.',
    captionEn: 'An example of an ESP32 development board.',
  ),

  LessonSection(
    title: 'ATmega328P',
    titleEn: 'ATmega328P',
    type: LessonSectionType.image,
    content:
        'ATmega328P merupakan mikrokontroler 8-bit yang digunakan '
        'pada Arduino Uno R3 versi klasik. Mikrokontroler ini '
        'memiliki pin input/output untuk membaca masukan dan '
        'mengendalikan komponen seperti LED, buzzer, dan motor.\n\n'
        'ATmega328P cocok untuk proyek elektronik dasar yang '
        'tidak membutuhkan konektivitas jaringan bawaan.',
    contentEn:
        'The ATmega328P is an 8-bit microcontroller used in the '
        'classic version of the Arduino Uno R3. It has input/output '
        'pins for reading input and controlling components such '
        'as LEDs, buzzers, and motors.\n\n'
        'The ATmega328P is suitable for basic electronics projects '
        'that do not require built-in network connectivity.',
    imagePath: 'assets/images/materials/meeting_1/atmega328p.png',
    caption: 'Contoh mikrokontroler ATmega328P.',
    captionEn: 'An example of an ATmega328P microcontroller.',
  ),

  LessonSection(
    title: 'STM32',
    titleEn: 'STM32',
    type: LessonSectionType.image,
    content:
        'STM32 adalah keluarga mikrokontroler 32-bit berbasis '
        'ARM Cortex-M yang dikembangkan oleh STMicroelectronics. '
        'Fitur yang tersedia berbeda menurut tipenya dan dapat '
        'mencakup timer, komunikasi serial, serta ADC.\n\n'
        'STM32 banyak digunakan pada sistem kendali, pembacaan '
        'sensor, robotika, dan otomasi yang membutuhkan beragam '
        'kemampuan pemrosesan.',
    contentEn:
        'STM32 is a family of 32-bit microcontrollers based on '
        'ARM Cortex-M and developed by STMicroelectronics. '
        'Available features vary by model and may include timers, '
        'serial communication, and ADCs.\n\n'
        'STM32 microcontrollers are widely used in control systems, '
        'sensor data acquisition, robotics, and automation that '
        'require various processing capabilities.',
    imagePath: 'assets/images/materials/meeting_1/stm32.png',
    caption: 'Contoh papan pengembangan STM32.',
    captionEn: 'An example of an STM32 development board.',
  ),

  LessonSection(
    title: 'Mengenal ESP32 sebagai Perangkat Pengendali',
    titleEn: 'Understanding ESP32 as a Control Device',
    type: LessonSectionType.text,
    content:
        'ESP32 dapat dipahami sebagai pusat kendali dalam '
        'sebuah sistem elektronik. Perangkat ini menerima input '
        'dari sensor, memproses data sesuai program, lalu '
        'memberikan perintah kepada komponen lain.\n\n'
        'Sebagai contoh, sensor suhu membaca kondisi ruangan. '
        'ESP32 memproses data tersebut, kemudian mengirimkannya '
        'ke aplikasi atau website melalui Wi-Fi.',
    contentEn:
        'The ESP32 can be understood as the control center of '
        'an electronic system. It receives input from sensors, '
        'processes data according to its program, and then sends '
        'commands to other components.\n\n'
        'For example, a temperature sensor reads the room conditions. '
        'The ESP32 processes the data and then sends it to an '
        'application or website through Wi-Fi.',
  ),

  LessonSection(
    title: 'Fungsi dan Penerapan ESP32',
    titleEn: 'Functions and Applications of ESP32',
    type: LessonSectionType.bulletList,
    bulletItems: [
      'Kontrol lampu otomatis: mengendalikan lampu berdasarkan program atau kondisi tertentu.',
      'Pembacaan sensor: menerima data dari sensor suhu, kelembapan, cahaya, dan sensor lainnya.',
      'Absensi RFID: memproses data kartu dari pembaca RFID untuk sistem absensi.',
      'Robotika sederhana: mengatur gerakan atau fungsi robot melalui program.',
      'Monitoring jarak jauh: mengirim data sensor ke layanan digital melalui jaringan.',
      'Otomatisasi: menjalankan tindakan berdasarkan data atau aturan yang telah ditentukan.',
    ],
    bulletItemsEn: [
      'Automatic lighting control: controls lights based on a program or specific conditions.',
      'Sensor reading: receives data from temperature, humidity, light, and other sensors.',
      'RFID attendance: processes card data from an RFID reader for an attendance system.',
      'Basic robotics: controls robot movements or functions through a program.',
      'Remote monitoring: sends sensor data to digital services through a network.',
      'Automation: performs actions based on predefined data or rules.',
    ],
  ),

  LessonSection(
    title: 'Alur Kerja ESP32 dalam Sistem Monitoring',
    titleEn: 'ESP32 Workflow in a Monitoring System',
    type: LessonSectionType.text,
    content:
        'Pada sistem monitoring ruangan, sensor DHT22 membaca '
        'suhu dan kelembapan. ESP32 menerima data tersebut, '
        'kemudian mengirimkannya melalui Wi-Fi ke layanan cloud. '
        'Dashboard menyajikan data agar pengguna dapat memantau '
        'kondisi ruangan.\n\n'
        'Alur ini menjadi dasar proyek yang akan dikembangkan '
        'secara bertahap pada pertemuan berikutnya.',
    contentEn:
        'In a room monitoring system, the DHT22 sensor reads '
        'temperature and humidity. The ESP32 receives this data '
        'and then sends it through Wi-Fi to a cloud service. '
        'The dashboard presents the data so users can monitor '
        'room conditions.\n\n'
        'This workflow forms the foundation of the project that '
        'will be developed gradually in the following meetings.',
  ),

  LessonSection(
    title: 'Dasar Program: setup(), loop(), dan Output',
    titleEn: 'Programming Basics: setup(), loop(), and Output',
    type: LessonSectionType.text,
    content:
        'Dalam pemrograman ESP32 menggunakan Arduino framework, '
        'terdapat dua fungsi utama yang perlu dipahami.\n\n'
        'setup() dijalankan satu kali ketika program mulai '
        'berjalan. Fungsi ini biasanya digunakan untuk menyiapkan '
        'pin dan komunikasi serial.\n\n'
        'loop() dijalankan berulang kali selama perangkat aktif. '
        'Fungsi ini digunakan untuk menjalankan instruksi yang '
        'perlu diulang.\n\n'
        'Output merupakan hasil tindakan dari program, misalnya '
        'LED menyala atau mati. ESP32 dapat mengendalikan output '
        'sesuai instruksi yang ditulis pada program.',
    contentEn:
        'When programming an ESP32 using the Arduino framework, '
        'there are two main functions to understand.\n\n'
        'setup() runs once when the program starts. This function '
        'is usually used to configure pins and serial communication.\n\n'
        'loop() runs repeatedly while the device is active. This '
        'function is used to execute instructions that need to be repeated.\n\n'
        'Output refers to the result of a program’s actions, such '
        'as turning an LED on or off. The ESP32 can control outputs '
        'according to the instructions written in the program.',
  ),

  LessonSection(
    title: 'Contoh Output: LED Berkedip',
    titleEn: 'Output Example: Blinking LED',
    type: LessonSectionType.text,
    content:
        'LED berkedip merupakan contoh sederhana untuk memahami '
        'cara kerja program pada ESP32. Program mengatur pin LED '
        'sebagai output, menyalakan LED selama satu detik, lalu '
        'mematikannya selama satu detik. Proses ini terus '
        'berulang selama perangkat aktif.\n\n'
        'Pada contoh ini, setup() digunakan untuk mengatur pin '
        'LED, sedangkan loop() menjalankan perintah menyalakan '
        'dan mematikan LED secara berulang.',
    contentEn:
        'A blinking LED is a simple example for understanding '
        'how a program works on the ESP32. The program configures '
        'the LED pin as an output, turns the LED on for one second, '
        'and then turns it off for one second. This process '
        'continues to repeat while the device is active.\n\n'
        'In this example, setup() is used to configure the LED pin, '
        'while loop() repeatedly executes the commands to turn '
        'the LED on and off.',
  ),
];
