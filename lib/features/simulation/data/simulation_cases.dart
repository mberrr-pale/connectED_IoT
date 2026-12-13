import '../models/simulation_case.dart';

const List<SimulationCase> simulationCases = [
  // ============================================================
  // MEETING 1
  // ============================================================
  SimulationCase(
    id: 'meeting1_led_blink',
    meetingNumber: 1,
    title: 'Indikator Aktivitas Sistem Monitoring Ruangan',
    titleEn: 'Room Monitoring System Activity Indicator',
    description:
        'Membuat LED berkedip menggunakan ESP32 sebagai '
        'pengenalan output pada sistem IoT.',
    descriptionEn:
        'Create a blinking LED using ESP32 as an introduction '
        'to outputs in an IoT system.',
    scenario:
        'Sebuah ruangan akan dilengkapi sistem monitoring suhu. '
        'Sebelum menambahkan sensor, kamu diminta mengenal ESP32 '
        'sebagai perangkat pengendali dengan membuat indikator '
        'aktivitas menggunakan LED.',
    scenarioEn:
        'A room will be equipped with a temperature monitoring '
        'system. Before adding sensors, you are asked to become '
        'familiar with ESP32 as a controller by creating an '
        'activity indicator using an LED.',
    tasks: [
      'Buka proyek baru ESP32 di Wokwi.',
      'Identifikasi ESP32, LED, dan hubungan pin yang digunakan.',
      'Buat program agar LED menyala selama satu detik dan mati '
          'selama satu detik secara berulang.',
      'Jalankan simulasi dan amati perubahan kondisi LED.',
      'Jelaskan fungsi ESP32 serta hubungan program dengan output LED.',
    ],
    tasksEn: [
      'Open a new ESP32 project in Wokwi.',
      'Identify the ESP32, LED, and the pin connections being used.',
      'Create a program that turns the LED on for one second and '
          'off for one second repeatedly.',
      'Run the simulation and observe the changes in the LED state.',
      'Explain the function of ESP32 and how the program controls '
          'the LED output.',
    ],
    targetResult:
        'Simulasi LED berkedip berhasil dijalankan. Kamu memahami '
        'cara ESP32 mengendalikan output melalui program.',
    targetResultEn:
        'The blinking LED simulation runs successfully. You understand '
        'how ESP32 controls an output through a program.',
    steps: [
      SimulationStep(
        title: '1. Membuat proyek ESP32',
        titleEn: '1. Creating an ESP32 Project',
        description:
            'Buka Wokwi melalui tautan yang tersedia, pilih proyek '
            'baru ESP32, lalu kenali area rangkaian dan editor kode. '
            'Pastikan board ESP32 sudah tersedia sebelum melanjutkan.',
        descriptionEn:
            'Open Wokwi using the provided link and select a new '
            'ESP32 project. Familiarize yourself with the circuit '
            'workspace and code editor. Make sure the ESP32 board '
            'is available before continuing.',
      ),
      SimulationStep(
        title: '2. Menambahkan dan menghubungkan LED',
        titleEn: '2. Adding and Connecting the LED',
        description:
            'Tambahkan LED dan resistor ke rangkaian. Hubungkan '
            'anoda LED melalui resistor ke GPIO 13 dan katodanya '
            'ke GND. Periksa kembali jalur koneksi sebelum menjalankan '
            'simulasi.',
        descriptionEn:
            'Add an LED and a resistor to the circuit. Connect the '
            'LED anode through the resistor to GPIO 13 and its '
            'cathode to GND. Check the connections before running '
            'the simulation.',
      ),
      SimulationStep(
        title: '3. Memahami dan menulis program',
        titleEn: '3. Understanding and Writing the Program',
        description:
            'Buat konstanta ledPin dengan nilai 13. Pada setup(), '
            'atur pin tersebut sebagai OUTPUT. Pada loop(), gunakan '
            'digitalWrite(HIGH) untuk menyalakan LED, delay(1000) '
            'untuk menunggu satu detik, kemudian digitalWrite(LOW) '
            'dan delay(1000) untuk mematikannya selama satu detik.',
        descriptionEn:
            'Create a ledPin constant with a value of 13. In '
            'setup(), configure the pin as OUTPUT. In loop(), use '
            'digitalWrite(HIGH) to turn on the LED, delay(1000) to '
            'wait one second, then digitalWrite(LOW) and delay(1000) '
            'to turn it off for one second.',
      ),
      SimulationStep(
        title: '4. Menjalankan simulasi',
        titleEn: '4. Running the Simulation',
        description:
            'Tekan Start Simulation. Amati LED selama beberapa '
            'siklus. LED seharusnya menyala selama satu detik dan '
            'mati selama satu detik secara berulang.',
        descriptionEn:
            'Click Start Simulation. Observe the LED for several '
            'cycles. The LED should turn on for one second and '
            'turn off for one second repeatedly.',
      ),
      SimulationStep(
        title: '5. Memeriksa hasil dan memperbaiki kesalahan',
        titleEn: '5. Checking the Results and Fixing Errors',
        description:
            'Jika LED tidak berkedip, periksa apakah GPIO pada '
            'program sesuai dengan pin rangkaian, apakah LED dan '
            'resistor terhubung dengan benar, serta apakah program '
            'berhasil dijalankan tanpa kesalahan.',
        descriptionEn:
            'If the LED does not blink, check whether the GPIO in '
            'the program matches the circuit pin, whether the LED '
            'and resistor are connected correctly, and whether '
            'the program runs without errors.',
      ),
      SimulationStep(
        title: '6. Menyimpulkan hasil',
        titleEn: '6. Drawing a Conclusion',
        description:
            'Jelaskan bahwa ESP32 menjalankan instruksi program '
            'untuk mengatur output. LED menjadi indikator visual '
            'bahwa perintah pada program sedang dijalankan.',
        descriptionEn:
            'Explain that ESP32 executes program instructions to '
            'control an output. The LED serves as a visual indicator '
            'that the program commands are being executed.',
      ),
    ],
    code: '''
const int ledPin = 13;

void setup() {
  pinMode(ledPin, OUTPUT);
}

void loop() {
  digitalWrite(ledPin, HIGH);
  delay(1000);

  digitalWrite(ledPin, LOW);
  delay(1000);
}
''',
    wokwiUrl: 'https://wokwi.com/projects/new/esp32',
  ),

  // ============================================================
  // MEETING 2
  // ============================================================
  SimulationCase(
    id: 'meeting2_dht22_monitoring',
    meetingNumber: 2,
    title: 'Menambahkan Sensor Suhu dan Kelembapan',
    titleEn: 'Adding a Temperature and Humidity Sensor',
    description:
        'Mengembangkan proyek ESP32 sebelumnya dengan sensor '
        'DHT22 untuk membaca suhu dan kelembapan ruangan.',
    descriptionEn:
        'Expand the previous ESP32 project by adding a DHT22 sensor '
        'to read room temperature and humidity.',
    scenario:
        'Pada pertemuan sebelumnya, kamu telah menggunakan ESP32 '
        'untuk mengendalikan LED. Selanjutnya, sistem dikembangkan '
        'dengan menambahkan sensor DHT22 agar perangkat dapat '
        'membaca kondisi suhu dan kelembapan ruangan.',
    scenarioEn:
        'In the previous meeting, you used ESP32 to control an LED. '
        'Next, the system will be expanded by adding a DHT22 sensor '
        'so the device can read room temperature and humidity.',
    tasks: [
      'Buka kembali proyek ESP32 dari pertemuan pertama.',
      'Tambahkan sensor DHT22 pada rangkaian.',
      'Sesuaikan hubungan pin dan program agar ESP32 dapat '
          'membaca data sensor.',
      'Jalankan simulasi dan tampilkan nilai suhu serta '
          'kelembapan pada Serial Monitor.',
      'Ubah kondisi suhu atau kelembapan pada simulasi, '
          'kemudian amati perubahan data.',
      'Jelaskan alur pembacaan data dari sensor DHT22 '
          'hingga ditampilkan oleh ESP32.',
    ],
    tasksEn: [
      'Reopen the ESP32 project from Meeting 1.',
      'Add a DHT22 sensor to the circuit.',
      'Adjust the pin connections and program so ESP32 can '
          'read sensor data.',
      'Run the simulation and display the temperature and '
          'humidity values in the Serial Monitor.',
      'Change the temperature or humidity conditions in the '
          'simulation, then observe the data changes.',
      'Explain the data reading process from the DHT22 sensor '
          'until the values are displayed by ESP32.',
    ],
    targetResult:
        'Kamu berhasil mengembangkan proyek sebelumnya dengan '
        'menambahkan sensor DHT22 dan menampilkan data suhu serta '
        'kelembapan melalui Serial Monitor.',
    targetResultEn:
        'You successfully expand the previous project by adding '
        'a DHT22 sensor and displaying temperature and humidity '
        'data through the Serial Monitor.',
    steps: [
      SimulationStep(
        title: '1. Membuka proyek sebelumnya',
        titleEn: '1. Opening the Previous Project',
        description:
            'Buka proyek ESP32 dari Pertemuan 1 di Wokwi. '
            'Pertahankan rangkaian LED dan program yang sudah dibuat. '
            'Jika proyek belum tersimpan, buat kembali rangkaian '
            'ESP32 dan LED seperti pada pertemuan sebelumnya.',
        descriptionEn:
            'Open the ESP32 project from Meeting 1 in Wokwi. '
            'Keep the existing LED circuit and program. If the '
            'project has not been saved, recreate the ESP32 and '
            'LED circuit as in the previous meeting.',
      ),
      SimulationStep(
        title: '2. Menambahkan sensor DHT22',
        titleEn: '2. Adding the DHT22 Sensor',
        description:
            'Tambahkan komponen DHT22 melalui menu pemilihan '
            'komponen Wokwi. Sensor ini memiliki pin VCC, GND, '
            'dan DATA. Kenali fungsi setiap pin sebelum '
            'menghubungkannya ke ESP32.',
        descriptionEn:
            'Add the DHT22 component through the Wokwi component '
            'selection menu. This sensor has VCC, GND, and DATA '
            'pins. Identify the function of each pin before '
            'connecting it to ESP32.',
      ),
      SimulationStep(
        title: '3. Menghubungkan sensor ke ESP32',
        titleEn: '3. Connecting the Sensor to ESP32',
        description:
            'Hubungkan VCC DHT22 ke sumber tegangan yang sesuai, '
            'GND ke GND ESP32, dan DATA ke GPIO 15. Pastikan '
            'nomor GPIO pada rangkaian sama dengan pin yang '
            'digunakan dalam program.',
        descriptionEn:
            'Connect the DHT22 VCC to a suitable power source, '
            'GND to ESP32 GND, and DATA to GPIO 15. Make sure '
            'the GPIO number in the circuit matches the pin '
            'used in the program.',
      ),
      SimulationStep(
        title: '4. Menyiapkan program pembacaan sensor',
        titleEn: '4. Preparing the Sensor Reading Program',
        description:
            'Tambahkan pustaka DHT dan buat objek sensor dengan '
            'tipe DHT22. Pada setup(), jalankan Serial.begin(115200) '
            'dan dht.begin(). Pada loop(), gunakan '
            'readTemperature() untuk membaca suhu dan readHumidity() '
            'untuk membaca kelembapan.',
        descriptionEn:
            'Add the DHT library and create a sensor object using '
            'the DHT22 type. In setup(), run Serial.begin(115200) '
            'and dht.begin(). In loop(), use readTemperature() '
            'to read temperature and readHumidity() to read humidity.',
      ),
      SimulationStep(
        title: '5. Menampilkan data di Serial Monitor',
        titleEn: '5. Displaying Data in the Serial Monitor',
        description:
            'Gunakan Serial.print() dan Serial.println() untuk '
            'menampilkan nilai suhu dalam derajat Celsius dan '
            'kelembapan dalam persen. Buka Serial Monitor dengan '
            'baud rate 115200 agar sesuai dengan program.',
        descriptionEn:
            'Use Serial.print() and Serial.println() to display '
            'temperature values in degrees Celsius and humidity '
            'values in percent. Open the Serial Monitor with a '
            'baud rate of 115200 to match the program.',
      ),
      SimulationStep(
        title: '6. Menjalankan dan menguji simulasi',
        titleEn: '6. Running and Testing the Simulation',
        description:
            'Jalankan simulasi, kemudian amati nilai suhu dan '
            'kelembapan yang muncul. Ubah kondisi sensor melalui '
            'kontrol komponen DHT22 jika tersedia. Periksa apakah '
            'nilai pada Serial Monitor ikut berubah.',
        descriptionEn:
            'Run the simulation and observe the displayed '
            'temperature and humidity values. Change the sensor '
            'conditions using the DHT22 component controls if '
            'available. Check whether the values in the Serial '
            'Monitor also change.',
      ),
      SimulationStep(
        title: '7. Memeriksa kesalahan',
        titleEn: '7. Checking for Errors',
        description:
            'Jika data tidak muncul atau terbaca tidak valid, '
            'periksa koneksi VCC, GND, dan DATA, nomor GPIO, '
            'pustaka DHT, tipe sensor, serta baud rate Serial Monitor. '
            'Pastikan pembacaan sensor diperiksa sebelum nilainya '
            'ditampilkan.',
        descriptionEn:
            'If the data does not appear or is invalid, check the '
            'VCC, GND, and DATA connections, GPIO number, DHT '
            'library, sensor type, and Serial Monitor baud rate. '
            'Make sure the sensor reading is validated before '
            'displaying its values.',
      ),
      SimulationStep(
        title: '8. Menyimpulkan hasil',
        titleEn: '8. Drawing a Conclusion',
        description:
            'Jelaskan alur data: DHT22 mengukur kondisi lingkungan, '
            'ESP32 membaca data melalui pin DATA, kemudian program '
            'menampilkan hasilnya pada Serial Monitor. Simpan '
            'proyek ini untuk dikembangkan pada Pertemuan 3.',
        descriptionEn:
            'Explain the data flow: DHT22 measures environmental '
            'conditions, ESP32 reads the data through the DATA pin, '
            'and the program displays the results in the Serial '
            'Monitor. Save this project for further development '
            'in Meeting 3.',
      ),
    ],
    code: '''
  #include <DHT.h>

  const int ledPin = 13;
  const int dhtPin = 15;

  #define DHTTYPE DHT22

  DHT dht(dhtPin, DHTTYPE);

  void setup() {
    Serial.begin(115200);

    pinMode(ledPin, OUTPUT);
    dht.begin();
  }

  void loop() {
    float suhu = dht.readTemperature();
    float kelembapan = dht.readHumidity();

    if (isnan(suhu) || isnan(kelembapan)) {
      Serial.println("Gagal membaca sensor DHT22");
      delay(2000);
      return;
    }

    Serial.print("Suhu: ");
    Serial.print(suhu);
    Serial.println(" C");

    Serial.print("Kelembapan: ");
    Serial.print(kelembapan);
    Serial.println(" %");

    delay(2000);
  }
  ''',
    wokwiUrl: 'https://wokwi.com/projects/new/esp32',
  ),

  // ============================================================
  // MEETING 3
  // ============================================================
  SimulationCase(
    id: 'meeting3_cloud_integration',
    meetingNumber: 3,
    title: 'Mengintegrasikan Sistem Monitoring dengan Cloud',
    titleEn: 'Integrating the Monitoring System with the Cloud',
    description:
        'Mengembangkan sistem monitoring agar data sensor '
        'dapat dikirim melalui jaringan ke layanan cloud.',
    descriptionEn:
        'Expand the monitoring system so sensor data can be '
        'transmitted over a network to a cloud service.',
    scenario:
        'Sistem monitoring pada pertemuan kedua telah mampu '
        'membaca suhu dan kelembapan. Namun, data masih ditampilkan '
        'melalui Serial Monitor sehingga belum dapat dipantau '
        'melalui layanan cloud. Kamu diminta mengembangkan sistem '
        'agar data dapat dikirim ke layanan penerima melalui jaringan.',
    scenarioEn:
        'The monitoring system from Meeting 2 can already read '
        'temperature and humidity. However, the data is still '
        'displayed through the Serial Monitor and cannot yet be '
        'monitored through a cloud service. You are asked to '
        'expand the system so data can be transmitted over a '
        'network to a receiving service.',
    tasks: [
      'Buka kembali proyek ESP32 dan DHT22 dari pertemuan kedua.',
      'Pelajari alur pengiriman data dari sensor, ESP32, jaringan, '
          'hingga layanan cloud.',
      'Sesuaikan program dan konfigurasi koneksi agar data sensor '
          'dapat dikirim ke layanan yang telah disediakan.',
      'Jalankan simulasi dan periksa apakah data berhasil diterima '
          'oleh layanan cloud.',
      'Jika data tidak diterima, identifikasi kemungkinan '
          'penyebabnya, seperti koneksi jaringan, konfigurasi layanan, '
          'protokol, atau format data.',
      'Catat hasil pengujian dan buat diagram alur pengiriman '
          'data dari perangkat ke cloud.',
    ],
    tasksEn: [
      'Reopen the ESP32 and DHT22 project from Meeting 2.',
      'Study the data transmission flow from the sensor and ESP32 '
          'through the network to the cloud service.',
      'Adjust the program and connection configuration so sensor '
          'data can be sent to the provided service.',
      'Run the simulation and check whether the data is successfully '
          'received by the cloud service.',
      'If the data is not received, identify possible causes such '
          'as network connectivity, service configuration, protocol, '
          'or data format.',
      'Record the test results and create a data transmission '
          'flow diagram from the device to the cloud.',
    ],
    targetResult:
        'Kamu dapat menjelaskan alur pengiriman data dan melakukan '
        'pengujian koneksi ke layanan cloud. Jika integrasi telah '
        'disiapkan, data sensor juga berhasil dikirim ke layanan '
        'tersebut.',
    targetResultEn:
        'You can explain the data transmission flow and test the '
        'connection to a cloud service. If the integration has '
        'been configured, the sensor data can also be successfully '
        'sent to that service.',
    steps: [
      SimulationStep(
        title: '1. Membuka proyek monitoring',
        titleEn: '1. Opening the Monitoring Project',
        description:
            'Buka kembali proyek ESP32 dan DHT22 dari Pertemuan 2. '
            'Jalankan proyek dan pastikan nilai suhu serta kelembapan '
            'masih muncul pada Serial Monitor sebelum menambahkan '
            'fitur komunikasi jaringan.',
        descriptionEn:
            'Reopen the ESP32 and DHT22 project from Meeting 2. '
            'Run the project and make sure temperature and humidity '
            'values still appear in the Serial Monitor before '
            'adding network communication features.',
      ),
      SimulationStep(
        title: '2. Memahami alur data',
        titleEn: '2. Understanding the Data Flow',
        description:
            'Pelajari urutan pengiriman data: DHT22 membaca kondisi '
            'ruangan, ESP32 mengolah data, jaringan mengirimkan '
            'data, kemudian layanan cloud menerima dan menyimpannya. '
            'Catat fungsi setiap bagian dalam diagram sederhana.',
        descriptionEn:
            'Study the data transmission sequence: DHT22 reads the '
            'room conditions, ESP32 processes the data, the network '
            'transmits it, and the cloud service receives and stores '
            'it. Record the function of each part in a simple diagram.',
      ),
      SimulationStep(
        title: '3. Menentukan layanan cloud dan protokol',
        titleEn: '3. Choosing a Cloud Service and Protocol',
        description:
            'Gunakan layanan cloud dan protokol yang disediakan '
            'dalam pembelajaran, misalnya broker MQTT. Siapkan '
            'alamat server, port, nama topik, dan kredensial '
            'jika diperlukan. Jangan mengarang alamat atau '
            'kredensial karena nilainya harus sesuai layanan yang '
            'benar-benar digunakan.',
        descriptionEn:
            'Use the cloud service and protocol provided in the '
            'learning materials, such as an MQTT broker. Prepare '
            'the server address, port, topic name, and credentials '
            'if required. Do not invent addresses or credentials; '
            'they must match the service actually being used.',
      ),
      SimulationStep(
        title: '4. Menyiapkan koneksi jaringan',
        titleEn: '4. Preparing the Network Connection',
        description:
            'Tambahkan konfigurasi Wi-Fi dan pustaka komunikasi '
            'yang diperlukan. Pada Wokwi, gunakan jaringan simulasi '
            'yang sesuai, seperti jaringan Wi-Fi virtual yang '
            'disediakan untuk proyek tersebut. Periksa status '
            'koneksi sebelum mencoba mengirimkan data.',
        descriptionEn:
            'Add the required Wi-Fi configuration and communication '
            'libraries. In Wokwi, use a suitable simulated network, '
            'such as the virtual Wi-Fi network provided for the '
            'project. Check the connection status before attempting '
            'to transmit data.',
      ),
      SimulationStep(
        title: '5. Menyiapkan pengiriman data',
        titleEn: '5. Preparing Data Transmission',
        description:
            'Pertahankan pembacaan DHT22 yang sudah berfungsi. '
            'Setelah data suhu dan kelembapan diperoleh, susun '
            'data sesuai format yang diterima layanan, kemudian '
            'kirim melalui protokol yang telah ditentukan. '
            'Untuk MQTT, pastikan topik dan format pesan sesuai '
            'dengan konfigurasi penerima.',
        descriptionEn:
            'Keep the working DHT22 reading process. After '
            'obtaining temperature and humidity data, arrange '
            'the data in the format accepted by the service, then '
            'send it using the selected protocol. For MQTT, make '
            'sure the topic and message format match the receiver '
            'configuration.',
      ),
      SimulationStep(
        title: '6. Menguji penerimaan data',
        titleEn: '6. Testing Data Reception',
        description:
            'Jalankan simulasi dan periksa status koneksi serta '
            'pesan yang dikirim. Buka layanan cloud atau klien '
            'penerima yang digunakan untuk memastikan data benar-benar '
            'diterima. Pesan pada Serial Monitor yang menyatakan '
            'pengiriman berhasil saja belum membuktikan bahwa '
            'layanan cloud menerima data.',
        descriptionEn:
            'Run the simulation and check the connection status '
            'and transmitted messages. Open the cloud service or '
            'receiving client to verify that the data is actually '
            'received. A success message in the Serial Monitor '
            'alone does not prove that the cloud service has '
            'received the data.',
      ),
      SimulationStep(
        title: '7. Menangani kendala',
        titleEn: '7. Troubleshooting',
        description:
            'Jika data tidak diterima, periksa koneksi Wi-Fi, '
            'alamat server, port, autentikasi, nama topik, '
            'protokol, dan format pesan. Uji setiap bagian secara '
            'bertahap agar sumber masalah lebih mudah ditemukan.',
        descriptionEn:
            'If the data is not received, check the Wi-Fi '
            'connection, server address, port, authentication, '
            'topic name, protocol, and message format. Test each '
            'part step by step to make it easier to identify '
            'the source of the problem.',
      ),
      SimulationStep(
        title: '8. Mendokumentasikan pengujian',
        titleEn: '8. Documenting the Test Results',
        description:
            'Catat data yang dikirim, status koneksi, hasil '
            'penerimaan, dan kendala yang ditemukan. Buat diagram '
            'alur DHT22 → ESP32 → jaringan → layanan cloud. '
            'Simpan konfigurasi proyek untuk digunakan pada '
            'Pertemuan 4.',
        descriptionEn:
            'Record the transmitted data, connection status, '
            'reception results, and any issues found. Create a '
            'DHT22 → ESP32 → network → cloud service flow diagram. '
            'Save the project configuration for use in Meeting 4.',
      ),
    ],
    code: '''
  // Kerangka pembelajaran integrasi cloud.
  // Kode ini belum mengirim data ke cloud.
  // Lengkapi berdasarkan layanan dan protokol
  // yang benar-benar digunakan.

  #include <WiFi.h>
  #include <DHT.h>

  const int dhtPin = 15;
  #define DHTTYPE DHT22

  DHT dht(dhtPin, DHTTYPE);

  void setup() {
    Serial.begin(115200);
    dht.begin();

    // Tambahkan konfigurasi Wi-Fi.
    // Inisialisasi klien cloud atau MQTT.
  }

  void loop() {
    float suhu = dht.readTemperature();
    float kelembapan = dht.readHumidity();

    if (isnan(suhu) || isnan(kelembapan)) {
      Serial.println("Gagal membaca sensor DHT22");
      delay(2000);
      return;
    }

    Serial.print("Suhu: ");
    Serial.print(suhu);
    Serial.print(" C | Kelembapan: ");
    Serial.print(kelembapan);
    Serial.println(" %");

    // Tambahkan proses pengiriman data ke cloud.
    // Periksa hasil pengiriman dan status koneksi.

    delay(5000);
  }
  ''',
    wokwiUrl: 'https://wokwi.com/projects/new/esp32',
  ),

  // ============================================================
  // MEETING 4
  // ============================================================
  SimulationCase(
    id: 'meeting4_final_monitoring',
    meetingNumber: 4,
    title: 'Menyelesaikan Sistem Monitoring melalui Dashboard',
    titleEn: 'Completing the Monitoring System with a Dashboard',
    description:
        'Menggabungkan pembacaan sensor, pengiriman data, '
        'dan visualisasi dashboard dalam satu proyek IoT.',
    descriptionEn:
        'Combine sensor readings, data transmission, and dashboard '
        'visualization into a single IoT project.',
    scenario:
        'Pada pertemuan sebelumnya, kamu telah mengembangkan '
        'sistem yang dapat membaca suhu dan kelembapan serta '
        'mempelajari proses pengiriman datanya ke cloud. '
        'Tahap berikutnya adalah menyelesaikan sistem monitoring '
        'dengan menyajikan data melalui dashboard agar kondisi '
        'ruangan lebih mudah dipantau.',
    scenarioEn:
        'In the previous meeting, you developed a system that '
        'could read temperature and humidity and learned how to '
        'transmit the data to the cloud. The next step is to '
        'complete the monitoring system by presenting the data '
        'through a dashboard, making room conditions easier to monitor.',
    tasks: [
      'Buka kembali proyek monitoring ESP32 dan DHT22 dari '
          'pertemuan ketiga.',
      'Pastikan data suhu dan kelembapan dapat dibaca oleh ESP32 '
          'dan periksa status pengiriman data ke layanan cloud.',
      'Hubungkan data yang diterima layanan cloud dengan dashboard '
          'monitoring menggunakan platform yang telah disediakan.',
      'Buat tampilan dashboard yang menyajikan nilai suhu dan '
          'kelembapan dalam bentuk angka, tabel, atau grafik.',
      'Jalankan simulasi dan amati perubahan data sensor serta '
          'tampilannya pada dashboard. Jika integrasi langsung belum '
          'tersedia, gunakan data contoh yang disediakan.',
      'Uji sistem dengan mengubah nilai sensor, kemudian periksa '
          'apakah data dan visualisasi menunjukkan perubahan yang sesuai.',
      'Susun diagram keseluruhan sistem dan jelaskan hubungan '
          'antara sensor, ESP32, jaringan, cloud, dan dashboard.',
    ],
    tasksEn: [
      'Reopen the ESP32 and DHT22 monitoring project from Meeting 3.',
      'Make sure ESP32 can read temperature and humidity data, '
          'then check the data transmission status to the cloud service.',
      'Connect the data received by the cloud service to the '
          'monitoring dashboard using the provided platform.',
      'Create a dashboard that displays temperature and humidity '
          'values as numbers, tables, or graphs.',
      'Run the simulation and observe changes in sensor data and '
          'the dashboard display. If direct integration is not yet '
          'available, use the provided sample data.',
      'Test the system by changing sensor values, then check '
          'whether the data and visualization show the expected changes.',
      'Create an overall system diagram and explain the relationship '
          'between the sensor, ESP32, network, cloud, and dashboard.',
    ],
    targetResult:
        'Kamu menyelesaikan proyek sistem monitoring suhu dan '
        'kelembapan ruangan berbasis IoT yang terdiri atas rangkaian '
        'ESP32 dan DHT22, pembacaan data sensor, alur pengiriman data, '
        'serta dashboard untuk menyajikan hasil monitoring.',
    targetResultEn:
        'You complete an IoT-based room temperature and humidity '
        'monitoring project consisting of an ESP32 and DHT22 circuit, '
        'sensor data readings, a data transmission flow, and a '
        'dashboard for presenting monitoring results.',
    steps: [
      SimulationStep(
        title: '1. Membuka proyek dari Pertemuan 3',
        titleEn: '1. Opening the Project from Meeting 3',
        description:
            'Buka kembali proyek ESP32 dan DHT22 beserta konfigurasi '
            'cloud yang sudah dibuat. Jalankan proyek dan pastikan '
            'pembacaan sensor masih berjalan sebelum melanjutkan '
            'ke pembuatan dashboard.',
        descriptionEn:
            'Reopen the ESP32 and DHT22 project along with the '
            'cloud configuration created earlier. Run the project '
            'and make sure the sensor readings still work before '
            'proceeding to dashboard creation.',
      ),
      SimulationStep(
        title: '2. Memeriksa sumber data',
        titleEn: '2. Checking the Data Source',
        description:
            'Periksa nilai suhu dan kelembapan pada Serial Monitor. '
            'Jika menggunakan integrasi cloud langsung, periksa '
            'juga apakah layanan menerima data terbaru. Jika cloud '
            'belum terhubung, gunakan data contoh yang disediakan '
            'dan beri label bahwa data tersebut merupakan data contoh.',
        descriptionEn:
            'Check the temperature and humidity values in the '
            'Serial Monitor. If using direct cloud integration, '
            'also check whether the service receives the latest '
            'data. If the cloud is not connected yet, use the '
            'provided sample data and label it clearly as sample data.',
      ),
      SimulationStep(
        title: '3. Menyiapkan dashboard',
        titleEn: '3. Preparing the Dashboard',
        description:
            'Buka platform dashboard (Thinkspeak). Buat '
            'halaman monitoring baru dan tentukan komponen yang '
            'dibutuhkan, misalnya kartu nilai suhu, kartu kelembapan, '
            'tabel riwayat, atau grafik perubahan data.',
        descriptionEn:
            'Open the dashboard platform (Thinkspeak). Create a '
            'new monitoring page and determine the required '
            'components, such as temperature value cards, humidity '
            'cards, a history table, or a data change graph.',
      ),
      SimulationStep(
        title: '4. Menghubungkan dashboard dengan sumber data',
        titleEn: '4. Connecting the Dashboard to the Data Source',
        description:
            'Konfigurasikan dashboard agar membaca data dari layanan '
            'cloud menggunakan konektor atau mekanisme yang didukung '
            'platform. Pastikan nama variabel atau field suhu, '
            'kelembapan, dan waktu pengukuran sesuai dengan data '
            'yang diterima.',
        descriptionEn:
            'Configure the dashboard to read data from the cloud '
            'service using a connector or mechanism supported by '
            'the platform. Make sure the temperature, humidity, '
            'and measurement time variable or field names match '
            'the received data.',
      ),
      SimulationStep(
        title: '5. Menyusun visualisasi',
        titleEn: '5. Creating the Visualization',
        description:
            'Tampilkan suhu dalam derajat Celsius dan kelembapan '
            'dalam persen. Tambahkan grafik atau tabel jika tersedia '
            'agar perubahan nilai dari waktu ke waktu lebih mudah '
            'diamati. Berikan label yang jelas pada setiap komponen.',
        descriptionEn:
            'Display temperature in degrees Celsius and humidity '
            'in percent. Add graphs or tables if available so '
            'changes in values over time are easier to observe. '
            'Provide clear labels for each component.',
      ),
      SimulationStep(
        title: '6. Menguji perubahan data',
        titleEn: '6. Testing Data Changes',
        description:
            'Ubah nilai sensor pada simulasi atau gunakan data uji '
            'yang telah disediakan. Amati apakah nilai pada sumber '
            'data berubah dan apakah dashboard menampilkan perubahan '
            'yang sesuai. Catat jika terdapat keterlambatan atau '
            'nilai yang tidak cocok.',
        descriptionEn:
            'Change the sensor values in the simulation or use '
            'the provided test data. Observe whether the values '
            'in the data source change and whether the dashboard '
            'displays the corresponding changes. Record any delays '
            'or mismatched values.',
      ),
      SimulationStep(
        title: '7. Memeriksa keseluruhan sistem',
        titleEn: '7. Checking the Entire System',
        description:
            'Bandingkan pembacaan sensor, data yang diterima cloud, '
            'dan nilai yang ditampilkan dashboard. Pastikan kamu '
            'dapat membedakan data sensor langsung dengan data contoh '
            'yang digunakan untuk merancang tampilan.',
        descriptionEn:
            'Compare the sensor readings, data received by the '
            'cloud, and values displayed on the dashboard. Make '
            'sure you can distinguish actual sensor data from '
            'sample data used to design the interface.',
      ),
      SimulationStep(
        title: '8. Membuat diagram sistem',
        titleEn: '8. Creating the System Diagram',
        description:
            'Gambarkan alur keseluruhan: sensor DHT22 → ESP32 → '
            'jaringan → layanan cloud → dashboard. Jelaskan fungsi '
            'setiap bagian dan bagaimana data berpindah dari sensor '
            'hingga dapat dilihat pengguna.',
        descriptionEn:
            'Draw the overall flow: DHT22 sensor → ESP32 → '
            'network → cloud service → dashboard. Explain the '
            'function of each part and how data moves from the '
            'sensor until it can be viewed by the user.',
      ),
      SimulationStep(
        title: '9. Menyelesaikan proyek akhir',
        titleEn: '9. Completing the Final Project',
        description:
            'Simpan proyek, dokumentasikan rangkaian dan dashboard, '
            'serta catat hasil pengujian. Hasil akhirnya adalah satu '
            'proyek monitoring yang dikembangkan secara bertahap '
            'dari Pertemuan 1 hingga Pertemuan 4, bukan empat proyek '
            'yang terpisah.',
        descriptionEn:
            'Save the project, document the circuit and dashboard, '
            'and record the test results. The final outcome is one '
            'monitoring project developed gradually from Meeting 1 '
            'to Meeting 4, rather than four separate projects.',
      ),
    ],
    code: '''
  // Data contoh untuk menguji konsep visualisasi.
  // Kode ini hanya mencetak data contoh pada Serial Monitor.
  // Kode ini belum menghubungkan ESP32 ke dashboard.

  float suhuContoh = 28.5;
  float kelembapanContoh = 65.0;

  void setup() {
    Serial.begin(115200);
    Serial.println("Sistem Monitoring Ruangan");
    Serial.println("Status: Data Contoh");
  }

  void loop() {
    Serial.print("Suhu: ");
    Serial.print(suhuContoh);
    Serial.println(" C");

    Serial.print("Kelembapan: ");
    Serial.print(kelembapanContoh);
    Serial.println(" %");

    delay(5000);
  }
  ''',
    wokwiUrl: 'https://wokwi.com/projects/new/esp32',
  ),
];
