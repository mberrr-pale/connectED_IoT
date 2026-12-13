import '../../models/lesson_section.dart';

const String meeting2Title = 'Sensor dan Komunikasi IoT';
const String meeting2TitleEn = 'Sensors and IoT Communication';

const List<LessonSection> meeting2Sections = [
  LessonSection(
    title: 'Pengertian dan Fungsi Sensor',
    titleEn: 'Definition and Functions of Sensors',
    type: LessonSectionType.text,
    content:
        'Sensor merupakan komponen yang mendeteksi kondisi '
        'fisik lingkungan dan menghasilkan data yang dapat '
        'dibaca oleh perangkat elektronik.\n\n'
        'Dalam sistem IoT, sensor berfungsi sebagai sumber '
        'data. Data yang dihasilkan digunakan oleh '
        'mikrokontroler untuk memantau kondisi atau menentukan '
        'tindakan tertentu.',
    contentEn:
        'A sensor is a component that detects physical conditions '
        'in the environment and produces data that can be read '
        'by electronic devices.\n\n'
        'In an IoT system, sensors act as data sources. The data '
        'they generate is used by microcontrollers to monitor '
        'conditions or determine specific actions.',
  ),

  LessonSection(
    title: 'Jenis-jenis Sensor',
    titleEn: 'Types of Sensors',
    type: LessonSectionType.text,
    content:
        'Beberapa sensor yang umum digunakan dalam proyek IoT '
        'antara lain sensor suhu dan kelembapan, sensor cahaya, '
        'sensor jarak, dan sensor gerak. Setiap sensor memiliki '
        'fungsi dan cara kerja yang berbeda sesuai dengan '
        'kondisi yang ingin diketahui.',
    contentEn:
        'Some sensors commonly used in IoT projects include '
        'temperature and humidity sensors, light sensors, '
        'distance sensors, and motion sensors. Each sensor '
        'has a different function and operating principle '
        'depending on the condition being measured.',
  ),

  LessonSection(
    title: 'Sensor Suhu dan Kelembapan',
    titleEn: 'Temperature and Humidity Sensors',
    type: LessonSectionType.image,
    content:
        'Sensor suhu digunakan untuk mengukur tingkat panas '
        'atau dinginnya suatu lingkungan, sedangkan sensor '
        'kelembapan digunakan untuk mengukur kadar uap air '
        'di udara atau kandungan air pada media tertentu, '
        'bergantung pada jenis sensornya.\n\n'
        'Contoh sensor suhu dan kelembapan udara adalah DHT22. '
        'Sensor ini memberikan data suhu dan kelembapan kepada '
        'mikrokontroler untuk diproses lebih lanjut.',
    contentEn:
        'Temperature sensors are used to measure how hot or '
        'cold an environment is, while humidity sensors measure '
        'the amount of water vapor in the air or the water '
        'content in certain materials, depending on the sensor type.\n\n'
        'The DHT22 is an example of an air temperature and '
        'humidity sensor. It provides temperature and humidity '
        'data to a microcontroller for further processing.',
    imagePath: 'assets/images/materials/meeting_2/sensor_dht22.png',
    caption: 'Ilustrasi sensor DHT22 untuk membaca suhu dan kelembapan udara.',
    captionEn: 'An illustration of the DHT22 sensor used to measure air temperature and humidity.',
  ),

  LessonSection(
    title: 'Sensor Cahaya',
    titleEn: 'Light Sensors',
    type: LessonSectionType.image,
    content:
        'Sensor cahaya merupakan komponen yang mendeteksi '
        'tingkat cahaya yang diterima dari lingkungan '
        'sekitarnya. Salah satu contohnya adalah LDR '
        '(Light Dependent Resistor), yaitu komponen yang '
        'nilai resistansinya berubah sesuai dengan intensitas '
        'cahaya.\n\n'
        'Perubahan tersebut dapat dibaca oleh rangkaian '
        'elektronik atau mikrokontroler. Sensor cahaya sering '
        'digunakan pada lampu otomatis yang menyala ketika '
        'lingkungan mulai gelap.',
    contentEn:
        'A light sensor is a component that detects the amount '
        'of light received from its surroundings. One example '
        'is an LDR (Light Dependent Resistor), a component '
        'whose resistance changes according to light intensity.\n\n'
        'These changes can be read by electronic circuits or '
        'microcontrollers. Light sensors are often used in '
        'automatic lighting systems that turn on when the '
        'surrounding environment becomes dark.',
    imagePath: 'assets/images/materials/meeting_2/sensor_ldr.png',
    caption: 'Ilustrasi LDR sebagai sensor pendeteksi intensitas cahaya.',
    captionEn: 'An illustration of an LDR used to detect light intensity.',
  ),

  LessonSection(
    title: 'Sensor Jarak',
    titleEn: 'Distance Sensors',
    type: LessonSectionType.image,
    content:
        'Sensor jarak digunakan untuk mengukur jarak antara '
        'sensor dan suatu objek. Salah satu contohnya adalah '
        'HC-SR04, yang menggunakan gelombang ultrasonik untuk '
        'memperkirakan jarak objek berdasarkan waktu tempuh '
        'gelombang yang dipantulkan kembali.\n\n'
        'Hasil pengukuran dapat dibaca dan diproses oleh '
        'mikrokontroler. Sensor ini digunakan pada robot '
        'penghindar rintangan, alat ukur jarak, dan sistem parkir.',
    contentEn:
        'A distance sensor is used to measure the distance '
        'between the sensor and an object. One example is the '
        'HC-SR04, which uses ultrasonic waves to estimate an '
        'object’s distance based on the travel time of the '
        'reflected waves.\n\n'
        'The measurement results can be read and processed '
        'by a microcontroller. This sensor is used in obstacle-'
        'avoiding robots, distance measuring devices, and parking systems.',
    imagePath: 'assets/images/materials/meeting_2/sensor_hc_sr04.png',
    caption: 'Ilustrasi sensor ultrasonik HC-SR04.',
    captionEn: 'An illustration of the HC-SR04 ultrasonic sensor.',
  ),

  LessonSection(
    title: 'Sensor Gerak',
    titleEn: 'Motion Sensors',
    type: LessonSectionType.image,
    content:
        'Sensor gerak digunakan untuk mendeteksi adanya '
        'pergerakan di area tertentu. Salah satu contohnya '
        'adalah PIR (Passive Infrared), yang mendeteksi '
        'perubahan radiasi inframerah dari objek, seperti '
        'manusia, di sekitarnya.\n\n'
        'Sensor ini tidak mengukur jarak secara langsung, '
        'tetapi memberikan sinyal ketika mendeteksi perubahan '
        'yang sesuai dengan karakteristiknya.',
    contentEn:
        'A motion sensor is used to detect movement within '
        'a specific area. One example is a PIR (Passive '
        'Infrared) sensor, which detects changes in infrared '
        'radiation from nearby objects, such as humans.\n\n'
        'This sensor does not measure distance directly. '
        'Instead, it sends a signal when it detects changes '
        'that match its operating characteristics.',
    imagePath: 'assets/images/materials/meeting_2/sensor_pir.png',
    caption: 'Ilustrasi sensor PIR untuk mendeteksi pergerakan.',
    captionEn: 'An illustration of a PIR sensor used to detect movement.',
  ),

  LessonSection(
    title: 'Sensor yang Digunakan dalam Proyek',
    titleEn: 'Sensor Used in the Project',
    type: LessonSectionType.text,
    content:
        'Pada proyek pembelajaran connectEdIoT, sensor yang '
        'digunakan adalah DHT22 untuk membaca suhu dan '
        'kelembapan udara. Data tersebut akan diproses oleh '
        'ESP32 dan menjadi dasar sistem monitoring ruangan '
        'yang dikembangkan pada pertemuan berikutnya.',
    contentEn:
        'In the connectEdIoT learning project, the sensor used '
        'is the DHT22, which measures air temperature and '
        'humidity. The data will be processed by the ESP32 '
        'and serve as the foundation for the room monitoring '
        'system developed in the following meetings.',
  ),

  LessonSection(
    title: 'Cara Sensor Membaca Kondisi Lingkungan',
    titleEn: 'How Sensors Read Environmental Conditions',
    type: LessonSectionType.text,
    content:
        'Sensor membaca kondisi tertentu dan mengubahnya '
        'menjadi data yang dapat diproses oleh mikrokontroler. '
        'Jenis data dan cara pembacaannya bergantung pada '
        'sensor yang digunakan.\n\n'
        'Pada sensor DHT22, data suhu dan kelembapan dapat '
        'dibaca oleh ESP32 melalui koneksi pin dan program '
        'yang sesuai.',
    contentEn:
        'A sensor detects specific conditions and converts '
        'them into data that can be processed by a microcontroller. '
        'The type of data and the reading method depend on '
        'the sensor being used.\n\n'
        'With the DHT22 sensor, temperature and humidity data '
        'can be read by the ESP32 through the appropriate pin '
        'connections and program.',
  ),

  LessonSection(
    title: 'Alur Pembacaan Data Sensor',
    titleEn: 'Sensor Data Reading Workflow',
    type: LessonSectionType.image,
    content:
        'Alur sederhana pembacaan data pada proyek ini adalah '
        'sensor DHT22 membaca suhu dan kelembapan, ESP32 '
        'memproses hasil pembacaan, kemudian data ditampilkan '
        'melalui Serial Monitor.\n\n'
        'Alur pembacaan sensor: DHT22 → ESP32 → Serial Monitor.',
    contentEn:
        'The basic data reading process in this project begins '
        'with the DHT22 sensor measuring temperature and '
        'humidity. The ESP32 processes the readings, and the '
        'data is then displayed through the Serial Monitor.\n\n'
        'Sensor reading workflow: DHT22 → ESP32 → Serial Monitor.',
    imagePath: 'assets/images/materials/meeting_2/alur_sensor.png',
    caption: 'Contoh Ilustrasi Alur Pembacaan Suhu menggunakan Arduino.',
    captionEn:
        'An illustration of the temperature reading workflow using Arduino.',
  ),

  LessonSection(
    title: 'Mengenal Serial Monitor',
    titleEn: 'Getting to Know the Serial Monitor',
    type: LessonSectionType.text,
    content:
        'Serial Monitor merupakan fasilitas pada Arduino IDE '
        'yang digunakan untuk menampilkan pesan atau data '
        'dari program saat perangkat berjalan.\n\n'
        'Fasilitas ini membantu peserta didik memeriksa '
        'apakah sensor dan program bekerja dengan benar. '
        'Contohnya, nilai suhu dan kelembapan dari DHT22 '
        'dapat ditampilkan untuk memastikan proses pembacaan '
        'sensor berjalan sesuai harapan.',
    contentEn:
        'The Serial Monitor is a feature in the Arduino IDE '
        'used to display messages or data from a program while '
        'the device is running.\n\n'
        'This feature helps students check whether the sensor '
        'and program are working correctly. For example, '
        'temperature and humidity readings from the DHT22 can '
        'be displayed to verify that the sensor reading process '
        'is working as expected.',
  ),

  LessonSection(
    title: 'Pengertian Protokol Komunikasi IoT',
    titleEn: 'Understanding IoT Communication Protocols',
    type: LessonSectionType.text,
    content:
        'Protokol komunikasi adalah aturan yang digunakan '
        'perangkat untuk bertukar data. Protokol membantu '
        'menentukan bagaimana data dikirim, diterima, dan '
        'dipahami oleh perangkat yang berkomunikasi.\n\n'
        'Salah satu protokol yang banyak digunakan dalam IoT '
        'adalah MQTT (Message Queuing Telemetry Transport). '
        'MQTT dirancang untuk pertukaran pesan dengan '
        'mekanisme publish-subscribe.',
    contentEn:
        'A communication protocol is a set of rules used by '
        'devices to exchange data. It defines how data is '
        'sent, received, and understood by communicating devices.\n\n'
        'One protocol widely used in IoT is MQTT (Message '
        'Queuing Telemetry Transport). MQTT is designed for '
        'message exchange using the publish-subscribe mechanism.',
  ),

  LessonSection(
    title: 'Ilustrasi Komunikasi MQTT',
    titleEn: 'MQTT Communication Illustration',
    type: LessonSectionType.image,
    content:
        'MQTT menggunakan mekanisme publish-subscribe. '
        'Publisher mengirim pesan ke broker melalui topic '
        'tertentu. Broker kemudian meneruskan pesan tersebut '
        'kepada subscriber yang berlangganan pada topic '
        'yang sesuai.\n\n'
        'Sebagai contoh, ESP32 dapat mengirimkan data suhu '
        'ke topic ruangan/suhu. Aplikasi yang berlangganan '
        'pada topic tersebut dapat menerima pesan yang dikirimkan.',
    contentEn:
        'MQTT uses the publish-subscribe mechanism. A publisher '
        'sends a message to a broker through a specific topic. '
        'The broker then forwards the message to subscribers '
        'that have subscribed to the corresponding topic.\n\n'
        'For example, an ESP32 can send temperature data to '
        'the ruangan/suhu topic. An application subscribed to '
        'that topic can receive the transmitted message.',
    imagePath: 'assets/images/materials/meeting_2/ilustrasi_MQTT.png',
    caption: 'Ilustrasi komunikasi MQTT.',
    captionEn: 'An illustration of MQTT communication.',
  ),

  LessonSection(
    title: 'Komponen Utama pada Komunikasi MQTT',
    titleEn: 'Main Components of MQTT Communication',
    type: LessonSectionType.bulletList,
    bulletItems: [
      'Publisher: perangkat atau aplikasi yang mengirim pesan.',
      'Broker: pihak perantara yang menerima dan meneruskan pesan.',
      'Subscriber: perangkat atau aplikasi yang berlangganan untuk menerima pesan.',
      'Topic: nama atau jalur pesan yang digunakan untuk mengelompokkan informasi.',
    ],
    bulletItemsEn: [
      'Publisher: a device or application that sends messages.',
      'Broker: an intermediary that receives and forwards messages.',
      'Subscriber: a device or application that subscribes to receive messages.',
      'Topic: a message name or path used to group information.',
    ],
  ),

  LessonSection(
    title: 'Contoh Penggunaan MQTT pada Sistem Monitoring',
    titleEn: 'Example of MQTT Usage in a Monitoring System',
    type: LessonSectionType.text,
    content:
        'Pada sistem monitoring ruangan, ESP32 dapat '
        'mengirimkan data suhu ke topic ruangan/suhu melalui '
        'broker MQTT. Aplikasi yang berlangganan pada topic '
        'tersebut dapat menerima data untuk ditampilkan '
        'pada dashboard.\n\n'
        'Perlu dibedakan bahwa membaca sensor dan menampilkan '
        'data pada Serial Monitor belum berarti data sudah '
        'dikirim melalui MQTT. Pengiriman MQTT membutuhkan '
        'koneksi jaringan dan konfigurasi broker yang sesuai.',
    contentEn:
        'In a room monitoring system, the ESP32 can send '
        'temperature data to the ruangan/suhu topic through '
        'an MQTT broker. An application subscribed to that '
        'topic can receive the data and display it on a dashboard.\n\n'
        'It is important to understand that reading a sensor '
        'and displaying its data in the Serial Monitor does '
        'not mean the data has been transmitted through MQTT. '
        'MQTT transmission requires a network connection and '
        'the appropriate broker configuration.',
  ),
];
