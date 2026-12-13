// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'ConnectED IoT';

  @override
  String get languageSettings => 'Pengaturan Bahasa';

  @override
  String get indonesian => 'Bahasa Indonesia';

  @override
  String get english => 'Bahasa Inggris';

  @override
  String get language => 'Bahasa';

  @override
  String get selectLanguage => 'Pilih bahasa aplikasi';

  @override
  String get currentLanguage => 'Bahasa saat ini';

  @override
  String get home => 'Beranda';

  @override
  String get materials => 'Materi';

  @override
  String get simulation => 'Simulasi';

  @override
  String get results => 'Hasil';

  @override
  String get profile => 'Profil';

  @override
  String get navHome => 'Beranda';

  @override
  String get navMaterials => 'Materi';

  @override
  String get navSimulation => 'Simulasi';

  @override
  String get navResults => 'Hasil';

  @override
  String get navProfile => 'Profil';

  @override
  String get navRecap => 'Rekap';

  @override
  String get onboardingTitle1 => 'Kenali Dunia IoT';

  @override
  String get onboardingDescription1 =>
      'Pelajari bagaimana perangkat dapat saling terhubung dan bertukar informasi.';

  @override
  String get onboardingTitle2 => 'Belajar Sambil Mencoba';

  @override
  String get onboardingDescription2 =>
      'Pahami sensor, komponen, dan cara kerja IoT melalui materi serta simulasi interaktif.';

  @override
  String get onboardingTitle3 => 'Ikuti Perjalanan Belajarmu';

  @override
  String get onboardingDescription3 =>
      'Pantau progres setiap pertemuan dan lanjutkan belajar sesuai tahapan yang tersedia.';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingStart => 'Mulai';

  @override
  String get onboardingContinue => 'Lanjutkan';

  @override
  String get student => 'Siswa';

  @override
  String get teacher => 'Guru';

  @override
  String get studentAccountInfo => 'Informasi akun siswa';

  @override
  String get teacherAccountInfo => 'Informasi akun guru';

  @override
  String get fullName => 'Nama lengkap';

  @override
  String get studentNumber => 'NIS';

  @override
  String get teacherNumber => 'NIP';

  @override
  String get studentClass => 'Kelas';

  @override
  String get schoolName => 'Nama sekolah';

  @override
  String get userRole => 'PERAN PENGGUNA';

  @override
  String get accountRoleDescription => 'Peran akun dalam aplikasi';

  @override
  String get studentAccessDescription =>
      'Mengakses materi dan aktivitas belajar';

  @override
  String get teacherAccessDescription => 'Mengakses materi dan rekap nilai';

  @override
  String get accountManagement => 'PENGELOLAAN AKUN';

  @override
  String get manageAccountDescription => 'Kelola data akun pada perangkat ini';

  @override
  String get deleteAccount => 'Hapus Akun';

  @override
  String get deleteAccountConfirmation => 'Hapus Akun?';

  @override
  String get cancel => 'Batal';

  @override
  String get accountNotFound => 'Data profil tidak ditemukan.';

  @override
  String get deleteAccountFailed => 'Gagal menghapus akun. Silakan coba lagi.';

  @override
  String get studentProfile => 'PROFIL SISWA';

  @override
  String get studentIdentity => 'IDENTITAS SISWA';

  @override
  String get registeredIdentityInfo => 'Informasi identitas yang terdaftar';

  @override
  String get deleteStudentDescription => 'Hapus identitas dan progres belajar';

  @override
  String get deleteStudentWarning =>
      'Identitas dan seluruh progres belajar Anda akan dihapus dari perangkat. Anda harus mendaftar kembali untuk menggunakan aplikasi.\n\nTindakan ini tidak dapat dibatalkan.';

  @override
  String get teacherProfile => 'PROFIL GURU';

  @override
  String get teacherIdentity => 'IDENTITAS GURU';

  @override
  String get deleteTeacherDescription => 'Hapus identitas dan rekap nilai';

  @override
  String get deleteTeacherWarning =>
      'Identitas dan seluruh rekap Anda akan dihapus dari perangkat. Anda harus mendaftar kembali untuk menggunakan aplikasi.\n\nTindakan ini tidak dapat dibatalkan.';

  @override
  String get homeSubtitle => 'Ringkasan aktivitas belajar';

  @override
  String welcomeGreeting(String name) {
    return 'Selamat datang, $name! 👋';
  }

  @override
  String get studentIdentityUnavailable => 'Identitas siswa belum tersedia.';

  @override
  String get welcomeMessage =>
      'Semangat belajar IoT hari ini. Terus berkembang dan coba hal baru!';

  @override
  String get learningProgress => 'Progres Pembelajaran';

  @override
  String get keepLearning => 'Terus lanjutkan perjalananmu!';

  @override
  String get completedLabel => 'selesai';

  @override
  String get learningStagesProgress => 'Tahap pembelajaran';

  @override
  String get startLearning => 'Mulai Belajar';

  @override
  String get continueLearning => 'Lanjutkan Belajar';

  @override
  String get viewLearningResults => 'Lihat Hasil Belajar';

  @override
  String get allLearningCompleted => 'Semua pembelajaran selesai!';

  @override
  String get allMeetingsCompletedMessage =>
      'Hebat! Kamu telah menyelesaikan semua pertemuan.';

  @override
  String nextStageLabel(String stage) {
    return 'Tahap berikutnya: $stage';
  }

  @override
  String get learningProgressNeedsReview => 'Progres belajar perlu diperiksa';

  @override
  String get checkLearningProgress =>
      'Periksa progres belajar sebelum melanjutkan.';

  @override
  String get checkProgressToContinue =>
      'Periksa kembali progres belajar sebelum melanjutkan.';

  @override
  String get learningJourneyMap => 'Peta Perjalanan Belajar';

  @override
  String get fourMeetingsDescription =>
      'Empat pertemuan untuk menguasai Internet of Things.';

  @override
  String meetingLabel(int number, String title) {
    return 'PERTEMUAN $number · $title';
  }

  @override
  String get meetingCompleted => 'SELESAI';

  @override
  String get meetingLocked => 'TERKUNCI';

  @override
  String get meetingInProgress => 'SEDANG DIPELAJARI';

  @override
  String get meetingAvailable => 'Tersedia';

  @override
  String stagesCompletedShort(int completed, int total) {
    return '$completed dari $total tahap selesai';
  }

  @override
  String get passPreviousPostTest => 'Lulus post-test pertemuan sebelumnya';

  @override
  String get recentLearningActivity => 'Aktivitas Belajar Terakhir';

  @override
  String get viewLearningProgress => 'Lihat perkembangan aktivitas belajarmu.';

  @override
  String get allMeetingsCompletedTitle => 'Semua Pertemuan Selesai! 🎉';

  @override
  String get viewAllResults => 'Lihat Semua Hasil';

  @override
  String meetingProgressDescription(int completed, int total) {
    return 'Progres belajar: $completed dari $total tahap selesai.';
  }

  @override
  String get letsStartLearning => 'Yuk, Mulai Belajar!';

  @override
  String get noLearningActivity =>
      'Belum ada aktivitas belajar. Yuk, mulai perjalanan belajar pertamamu!';

  @override
  String previousMeetingCompleted(int number) {
    return 'Pertemuan sebelumnya sudah selesai. Sekarang lanjutkan ke Pertemuan $number!';
  }

  @override
  String get preTestScore => 'Nilai Pre-test';

  @override
  String get postTestScore => 'Nilai Post-test';

  @override
  String get viewResults => 'Lihat Hasil';

  @override
  String get learningProgressCheckTitle => 'Periksa Progres Belajar';

  @override
  String get stagePreTest => 'Pre-test';

  @override
  String get stageMaterial => 'Materi';

  @override
  String get stageVideo => 'Video';

  @override
  String get stagePostTest => 'Post-test';

  @override
  String get stageReflection => 'Refleksi';

  @override
  String get stagePreview => 'Preview';

  @override
  String get learningObjectives => 'Tujuan Pembelajaran';

  @override
  String get learningObjectivesUnavailable =>
      'Tujuan pembelajaran untuk pertemuan ini belum tersedia.';

  @override
  String stagesCompletedCount(int completed, int total) {
    return '$completed dari $total langkah selesai';
  }

  @override
  String get learningStages => 'Langkah Pembelajaran';

  @override
  String stagePassedBestScore(int score) {
    return 'Lulus • Nilai terbaik: $score';
  }

  @override
  String get reviewMaterialAndVideo =>
      'Ulangi Materi dan Video terlebih dahulu';

  @override
  String attemptCount(int attempt, int total) {
    return 'Percobaan $attempt dari $total';
  }

  @override
  String bestScore(int score) {
    return 'Nilai terbaik: $score';
  }

  @override
  String get completed => 'Selesai';

  @override
  String get readyToLearn => 'Siap dipelajari';

  @override
  String get completePreviousStage => 'Selesaikan langkah sebelumnya';

  @override
  String get completePreviousStageFirst =>
      'Selesaikan langkah sebelumnya terlebih dahulu.';

  @override
  String get completePreviousPostTest =>
      'Lulus post-test pertemuan sebelumnya untuk membuka pertemuan ini.';

  @override
  String get completeMeetingOneForSimulation =>
      'Selesaikan Pertemuan 1 untuk membuka Simulasi.';

  @override
  String meetingNumber(int number) {
    return 'Pertemuan $number';
  }

  @override
  String get postTestPassedTitle => 'Post-test Lulus!';

  @override
  String get postTestResultTitle => 'Hasil Post-test';

  @override
  String yourScore(int score) {
    return 'Nilai kamu: $score';
  }

  @override
  String congratulationsPassedPostTest(int score) {
    return 'Selamat! Kamu memenuhi nilai minimum $score dan dapat melanjutkan ke Refleksi.';
  }

  @override
  String postTestFailedReviewRequired(int score) {
    return 'Kamu belum mencapai nilai minimum $score. Silakan pelajari kembali Materi dan tonton Video sebelum mencoba Post-test lagi.';
  }

  @override
  String postTestFailedRetryAvailable(int score, int total) {
    return 'Nilai minimum kelulusan adalah $score. Kamu masih memiliki satu kesempatan lagi.';
  }

  @override
  String attemptNumber(int attempt, int total) {
    return 'Percobaan: $attempt dari $total';
  }

  @override
  String get later => 'Nanti';

  @override
  String get retryPostTest => 'Ulangi Post-test';

  @override
  String get continueButton => 'Lanjut';

  @override
  String get understood => 'Mengerti';

  @override
  String get teacherHomeSubtitle => 'Ringkasan aktivitas belajar';

  @override
  String get teacherIdentityUnavailable => 'Identitas guru belum tersedia.';

  @override
  String teacherWelcomeGreeting(String name) {
    return 'Selamat datang, $name! 👋';
  }

  @override
  String get teacherWelcomeMessage =>
      'Dampingi proses belajar IoT siswa melalui materi terstruktur dan rekap hasil yang seragam.';

  @override
  String get learningCatalog => 'KATALOG PEMBELAJARAN';

  @override
  String get viewStudentMaterials => 'Lihat materi siswa';

  @override
  String get teacherMaterialsDescription =>
      'Tinjau tujuan, video, dan simulasi pada empat pertemuan.';

  @override
  String get learningResults => 'HASIL BELAJAR';

  @override
  String get openStudentRecap => 'Buka rekap siswa';

  @override
  String get teacherRecapDescription =>
      'Pindai QR Code hasil yang dibagikan siswa dan susun tabel rekap.';

  @override
  String get teacherMaterialsSubtitle => 'Jelajahi materi pembelajaran IoT';

  @override
  String get teacherReference => 'REFERENSI PENGAJAR';

  @override
  String get materialCatalog => 'Katalog Materi';

  @override
  String get teacherMaterialsIntro =>
      'Tinjau isi pembelajaran yang akan diakses siswa pada setiap pertemuan.';

  @override
  String get meetingTopic => 'Mengenal Internet of Things';

  @override
  String get meetingDescription => 'Konsep, cara kerja, dan penerapan IoT.';

  @override
  String get meetingTopic1 => 'Mengenal Internet of Things';

  @override
  String get meetingDescription1 => 'Konsep, cara kerja, dan penerapan IoT.';

  @override
  String get meetingTopic2 => 'Mikrokontroler & Sensor';

  @override
  String get meetingDescription2 => 'ESP32, aktuator, dan data lingkungan.';

  @override
  String get meetingTopic3 => 'Protokol & Cloud IoT';

  @override
  String get meetingDescription3 => 'MQTT, komunikasi, dan layanan cloud.';

  @override
  String get meetingTopic4 => 'Integrasi dan Proyek IoT';

  @override
  String get meetingDescription4 =>
      'Mengintegrasikan komponen menjadi sistem IoT.';

  @override
  String get simulationCaseStudy => 'Studi Kasus Simulasi';

  @override
  String get simulationCaseDescription =>
      'Pelajari skenario dan analisis penerapan IoT.';

  @override
  String get selectSimulationCase => 'Pilih Studi Kasus';

  @override
  String get recapEyebrow => 'REKAP HASIL SISWA';

  @override
  String get recapTitle => 'Rekap Hasil Belajar Siswa';

  @override
  String get recapDescription =>
      'Pindai QR Code siswa untuk menyimpan hasil belajar secara otomatis ke database lokal.';

  @override
  String get scannerTitle => 'Pemindai QR Code';

  @override
  String get cameraNotActivated => 'Kamera belum diaktifkan';

  @override
  String get cameraUnavailable => 'Kamera tidak tersedia';

  @override
  String get cameraInstruction => 'Arahkan kamera ke QR Code hasil siswa.';

  @override
  String get scanQr => 'Mulai Scan QR';

  @override
  String get stopCamera => 'Hentikan kamera';

  @override
  String get cameraFrameInstruction =>
      'Pastikan seluruh QR terlihat di dalam bingkai.';

  @override
  String get cameraPermissionTitle => 'Izin Kamera Diperlukan';

  @override
  String get cameraPermissionDescription =>
      'Aplikasi memerlukan izin kamera untuk memindai QR Code siswa. Silakan aktifkan izin kamera melalui pengaturan aplikasi.';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get flashTooltip => 'Lampu flash';

  @override
  String get totalSavedRecaps => 'Total rekap tersimpan';

  @override
  String get loading => 'Memuat...';

  @override
  String dataCount(int count) {
    return '$count data';
  }

  @override
  String get exportCsv => 'Ekspor CSV';

  @override
  String get exportExcel => 'Ekspor Excel';

  @override
  String get studentResultsHistory => 'Riwayat hasil siswa';

  @override
  String get deleteAllRecaps => 'Hapus semua rekap';

  @override
  String get deleteStudentRecapTitle => 'Hapus rekap siswa?';

  @override
  String deleteStudentRecapConfirmation(String name, String meeting) {
    return 'Apakah kamu yakin ingin menghapus data $name untuk pertemuan $meeting?';
  }

  @override
  String get delete => 'Hapus';

  @override
  String get deleteAll => 'Hapus semua';

  @override
  String get noRecapData => 'Belum ada data rekap';

  @override
  String get noRecapDataDescription =>
      'Mulai scan QR Code siswa untuk menyimpan hasil belajar ke database.';

  @override
  String get studentName => 'Nama';

  @override
  String get school => 'Sekolah';

  @override
  String get meeting => 'Pertemuan';

  @override
  String get preTest => 'Pre-test';

  @override
  String get postTest => 'Post-test';

  @override
  String get nGain => 'N-Gain';

  @override
  String get category => 'Kategori';

  @override
  String get action => 'Aksi';

  @override
  String get deleteDataTooltip => 'Hapus data';

  @override
  String get recapCsvShareTitle => 'Ekspor Rekap Siswa CSV';

  @override
  String get recapExcelShareTitle => 'Ekspor Rekap Siswa Excel';

  @override
  String get recapShareDescription => 'Rekap hasil belajar siswa';

  @override
  String get recapExcelShareDescription =>
      'Rekap hasil belajar siswa dalam format Excel';

  @override
  String get emptyRecapExport => 'Belum ada data rekap untuk diekspor.';

  @override
  String recapLoadFailed(String error) {
    return 'Gagal memuat rekap: $error';
  }

  @override
  String get cameraPermissionDenied =>
      'Izin kamera belum diberikan. Izinkan akses kamera untuk memindai QR Code.';

  @override
  String get cameraStartFailed => 'Kamera belum berhasil dijalankan.';

  @override
  String cameraOpenFailed(String error) {
    return 'Kamera gagal dibuka: $error';
  }

  @override
  String cameraStopFailed(String error) {
    return 'Gagal menghentikan kamera: $error';
  }

  @override
  String invalidQr(String error) {
    return 'QR tidak valid: $error';
  }

  @override
  String recapSaveFailed(String error) {
    return 'Gagal menyimpan data: $error';
  }

  @override
  String scanResumeFailed(String error) {
    return 'Gagal melanjutkan pemindaian: $error';
  }

  @override
  String recapAlreadyExists(String name, String meeting) {
    return 'Data $name untuk pertemuan $meeting sudah ada.';
  }

  @override
  String recapSaved(String name) {
    return 'Data $name berhasil disimpan.';
  }

  @override
  String recapDeleted(String name) {
    return 'Data $name berhasil dihapus.';
  }

  @override
  String recapDeleteFailed(String error) {
    return 'Gagal menghapus data: $error';
  }

  @override
  String get recapIdNotFound => 'ID data tidak ditemukan.';

  @override
  String get allRecapsDeleted => 'Semua rekap berhasil dihapus.';

  @override
  String allRecapsDeleteFailed(String error) {
    return 'Gagal menghapus rekap: $error';
  }

  @override
  String csvExportFailed(String error) {
    return 'Ekspor CSV gagal: $error';
  }

  @override
  String excelExportFailed(String error) {
    return 'Ekspor Excel gagal: $error';
  }

  @override
  String get excelCreationFailed => 'Gagal membuat file Excel.';

  @override
  String get deleteAllRecapsTitle => 'Hapus semua rekap?';

  @override
  String get deleteAllRecapsConfirmation =>
      'Semua data rekap di database lokal akan dihapus permanen.';

  @override
  String get recapTableId => 'ID';

  @override
  String get recapTableName => 'Nama';

  @override
  String get recapTableNis => 'NIS';

  @override
  String get recapTableClass => 'Kelas';

  @override
  String get recapTableSchool => 'Sekolah';

  @override
  String get recapTableMeeting => 'Pertemuan';

  @override
  String get recapTablePreTest => 'Pre-test';

  @override
  String get recapTablePostTest => 'Post-test';

  @override
  String get recapTableBestPostTest => 'Post-test Terbaik';

  @override
  String get recapTableNGain => 'N-Gain';

  @override
  String get recapTableNGainCategory => 'Kategori N-Gain';

  @override
  String get recapTableScannedAt => 'Waktu Scan';

  @override
  String flashToggleFailed(String error) {
    return 'Gagal mengaktifkan flash: $error';
  }

  @override
  String get refreshData => 'Muat ulang data';

  @override
  String get roleSelectionTitle => 'Pilih Peran';

  @override
  String get roleSelectionSubtitle => 'Masuk sebagai Guru atau Siswa';

  @override
  String get welcomeTitle => 'Selamat datang!';

  @override
  String get roleSelectionDescription =>
      'Pilih peranmu untuk melanjutkan ke ConnectED IoT.';

  @override
  String get studentRole => 'Siswa';

  @override
  String get studentRoleDescription =>
      'Pelajari materi, kerjakan tes, dan pantau progres belajarmu.';

  @override
  String get teacherRole => 'Guru';

  @override
  String get teacherRoleDescription =>
      'Akses materi pembelajaran dan informasi rekap hasil siswa.';

  @override
  String get studentIdentityTitle => 'Identitas Siswa';

  @override
  String get teacherIdentityTitle => 'Identitas Guru';

  @override
  String get getToKnowYou => 'Kenalan dulu, yuk!';

  @override
  String get completeYourProfile => 'Lengkapi profilmu';

  @override
  String get studentIdentityDescription =>
      'Isi identitasmu untuk menyimpan progres belajar di perangkat ini.';

  @override
  String get teacherIdentityDescription =>
      'Isi identitasmu untuk menyimpan progress di perangkat ini.';

  @override
  String get enterFullName => 'Masukkan nama lengkap';

  @override
  String get nis => 'NIS';

  @override
  String get enterNis => 'Masukkan NIS';

  @override
  String get classLabel => 'Kelas';

  @override
  String get classExample => 'Contoh: XI RPL 1';

  @override
  String get enterSchoolName => 'Masukkan nama sekolah';

  @override
  String get nipIdentity => 'NIP / nomor identitas';

  @override
  String get enterNip => 'Masukkan NIP';

  @override
  String fieldRequired(String field) {
    return '$field wajib diisi';
  }

  @override
  String get profileSaveContinue => 'Simpan dan lanjutkan';

  @override
  String get profileSaveFailed =>
      'Profil belum berhasil disimpan. Silakan coba lagi.';

  @override
  String get resultsTitle => 'Hasil';

  @override
  String get resultsSubtitle => 'Rekap dan pencapaian belajar';

  @override
  String get scoreComparison => 'Perbandingan Nilai';

  @override
  String get scoreComparisonDescription =>
      'Perbandingan nilai Pre-test dan Post-test pertama pada setiap pertemuan.';

  @override
  String get progressLabel => 'Progres';

  @override
  String completedStages(int completed, int total) {
    return '$completed dari $total tahap selesai';
  }

  @override
  String get shareResult => 'Bagikan Hasil';

  @override
  String get firstPostTest => 'Post-test pertama';

  @override
  String get bestPostTest => 'Post-test terbaik';

  @override
  String get notAvailable => 'Belum ada';

  @override
  String get passStatus => 'Status kelulusan';

  @override
  String get passed => 'Lulus';

  @override
  String get notPassed => 'Belum lulus';

  @override
  String get nGainUnavailableIncomplete =>
      'N-Gain belum tersedia karena nilai tes belum lengkap';

  @override
  String get invalidTestScore => 'Nilai tes tidak valid.';

  @override
  String get maximumScoreAchieved =>
      'Skor Anda pada pertemuan ini mencapai maksimum.';

  @override
  String get scoreDecreased =>
      'Anda mengalami penurunan nilai dibandingkan Pre-test.';

  @override
  String get preTestMaximum => 'Pre-test Anda telah mencapai skor maksimum.';

  @override
  String get scoreNotImproved => 'Skor Anda belum mengalami peningkatan.';

  @override
  String get nGainUnavailable => 'N-Gain belum tersedia.';

  @override
  String get nGainHigh => 'Kategori peningkatan: Tinggi';

  @override
  String get nGainMedium => 'Kategori peningkatan: Sedang';

  @override
  String get nGainLow => 'Kategori peningkatan: Rendah';

  @override
  String get completeStagesBeforeSharing =>
      'Selesaikan semua tahap pembelajaran sebelum membagikan hasil.';

  @override
  String get studentProfileUnavailable =>
      'Data profil siswa belum tersedia. Silakan lengkapi profil.';

  @override
  String meetingQrTitle(int number) {
    return 'QR Code Pertemuan $number';
  }

  @override
  String get showQrToTeacher => 'Tunjukkan QR Code ke pengajar';

  @override
  String get closeButton => 'Tutup';

  @override
  String postTestPassedSubtitle(int score) {
    return 'Lulus • Nilai terbaik: $score';
  }

  @override
  String get postTestRequiresReview =>
      'Ulangi Materi dan Video terlebih dahulu';

  @override
  String postTestAttemptSubtitle(int attempt, int total, int score) {
    return 'Percobaan $attempt dari $total • Nilai terbaik: $score';
  }

  @override
  String get stageCompleted => 'Selesai';

  @override
  String get stageReady => 'Siap dipelajari';

  @override
  String postTestPassedMessage(int score) {
    return 'Selamat! Kamu memenuhi nilai minimum $score dan dapat melanjutkan ke Refleksi.';
  }

  @override
  String postTestReviewMessage(int score) {
    return 'Kamu belum mencapai nilai minimum $score. Silakan pelajari kembali Materi dan tonton Video sebelum mencoba Post-test lagi.';
  }

  @override
  String postTestRetryMessage(int score) {
    return 'Nilai minimum kelulusan adalah $score. Kamu masih memiliki satu kesempatan lagi.';
  }

  @override
  String postTestAttemptNumber(int attempt, int total) {
    return 'Percobaan: $attempt dari $total';
  }

  @override
  String get laterButton => 'Nanti';

  @override
  String get understoodButton => 'Saya Sudah Memahami';

  @override
  String get meetingTitle1 => 'Pengenalan IoT';

  @override
  String get meetingTitle2 => 'Komponen dan Sensor';

  @override
  String get meetingTitle3 => 'Koneksi dan Komunikasi';

  @override
  String get meetingTitle4 => 'Proyek Akhir IoT';

  @override
  String get simulationTitle => 'Simulasi';

  @override
  String get simulationSubtitle => 'Praktik dan eksplorasi IoT';

  @override
  String get simulationLockedTitle => 'Simulasi Belum Terbuka';

  @override
  String get simulationLockedDescription =>
      'Selesaikan seluruh 6 tahap pembelajaran Pertemuan 1 untuk membuka katalog simulasi IoT.';

  @override
  String stagesCompleted(int completed, int total) {
    return '$completed dari $total tahap selesai';
  }

  @override
  String get stagesToComplete => 'Tahap yang perlu diselesaikan:';

  @override
  String get simulationPracticeLabel => 'PRAKTIK IoT';

  @override
  String get simulationCatalogTitle => 'Katalog Studi Kasus';

  @override
  String get simulationCatalogDescription =>
      'Pilih studi kasus dari pertemuan mana pun yang tersedia, pelajari petunjuknya, lalu praktikkan di Wokwi.';

  @override
  String get simulationEmpty => 'Belum ada studi kasus yang tersedia.';

  @override
  String get simulationPracticePlatform => 'Praktik ESP32 · Wokwi';

  @override
  String get openCaseButton => 'Buka Studi Kasus';

  @override
  String caseDetailTitle(int number) {
    return 'Studi Kasus • Pertemuan $number';
  }

  @override
  String get caseAndTarget => 'Studi kasus dan target';

  @override
  String get caseSituation => 'Situasi';

  @override
  String get yourTask => 'Tugas kamu';

  @override
  String get targetResult => 'Target hasil';

  @override
  String get solutionGuide => 'Petunjuk penyelesaian';

  @override
  String get guideUnavailable => 'Petunjuk belum tersedia.';

  @override
  String get codeReference => 'Referensi kode program';

  @override
  String get codeReferenceDescription =>
      'Coba tulis program sendiri terlebih dahulu, kemudian gunakan kode berikut sebagai referensi.';

  @override
  String get wokwiPractice => 'Praktik di Wokwi';

  @override
  String get wokwiDescription =>
      'Buka proyek ESP32 di Wokwi, terapkan petunjuk, dan jalankan simulasi untuk menguji hasilnya.';

  @override
  String get openWokwiButton => 'Buka Wokwi ESP32';

  @override
  String get simulationTargetReminder =>
      'Pastikan hasil simulasi sesuai dengan target studi kasus.';

  @override
  String get invalidWokwiLink => 'Tautan Wokwi tidak valid.';

  @override
  String get wokwiUnavailable => 'Wokwi tidak dapat dibuka.';

  @override
  String get wokwiOpenError => 'Terjadi kesalahan saat membuka Wokwi.';

  @override
  String get materialsTitle => 'Materi';

  @override
  String get materialsSubtitle => 'Jelajahi materi pembelajaran IoT';

  @override
  String get learningCatalogLabel => 'KATALOG PEMBELAJARAN';

  @override
  String get iotMaterialsTitle => 'Materi IoT';

  @override
  String get materialsDescription =>
      'Pelajari empat pertemuan secara berurutan. Pertemuan berikutnya terbuka setelah kamu lulus post-test.';

  @override
  String get meetingCount => '4 pertemuan';

  @override
  String get learningStepCount => '24 langkah belajar';

  @override
  String get meetingUnlocked => 'TERBUKA';

  @override
  String learningStepsProgress(int completed, int total) {
    return '$completed/$total langkah';
  }

  @override
  String get previousPostTestRequired =>
      'Lulus post-test pertemuan sebelumnya untuk membuka materi ini.';

  @override
  String get materialsMeeting1Title => 'Mengenal Internet of Things';

  @override
  String get materialsMeeting1Description =>
      'Konsep, cara kerja, dan penerapan IoT.';

  @override
  String get materialsMeeting2Title => 'Mikrokontroler & Sensor';

  @override
  String get materialsMeeting2Description =>
      'ESP32, aktuator, dan data lingkungan.';

  @override
  String get materialsMeeting3Title => 'Protokol & Cloud IoT';

  @override
  String get materialsMeeting3Description =>
      'MQTT, komunikasi, dan layanan cloud.';

  @override
  String get materialsMeeting4Title => 'Integrasi dan Proyek IoT';

  @override
  String get materialsMeeting4Description =>
      'Mengintegrasikan komponen menjadi sistem IoT.';

  @override
  String learningVideoMeetingTitle(int number) {
    return 'Video Pertemuan $number';
  }

  @override
  String learningVideoSubtitle(int number) {
    return 'Video Pembelajaran Pertemuan $number';
  }

  @override
  String get learningVideoUnavailable => 'Video belum tersedia';

  @override
  String get learningVideoFinished => 'Video selesai diputar.';

  @override
  String get learningVideoWatchReminder =>
      'Tonton video hingga selesai untuk membuka tahap berikutnya.';

  @override
  String get continueToPostTest => 'Lanjut ke Post-test';

  @override
  String get postTestTitle => 'Post-test';

  @override
  String postTestMeetingTitle(int number) {
    return 'Post-test Pertemuan $number';
  }

  @override
  String get postTestUnavailable => 'Soal Post-test belum tersedia.';

  @override
  String get selectAnswerFirst => 'Pilih jawaban terlebih dahulu.';

  @override
  String questionProgress(int current, int total) {
    return 'Soal $current dari $total';
  }

  @override
  String get finishButton => 'Selesai';

  @override
  String get nextQuestionButton => 'Soal Berikutnya';

  @override
  String get preTestTitle => 'Pre-test';

  @override
  String preTestMeetingTitle(int number) {
    return 'Pre-test - Pertemuan $number';
  }

  @override
  String get preTestUnavailable => 'Soal Pre-test belum tersedia.';

  @override
  String get preTestProgress => 'Pre-test';

  @override
  String get preTestFinishButton => 'Selesai  →';

  @override
  String get preTestNextButton => 'Soal berikutnya  →';

  @override
  String get previewPageTitle => 'Preview Pembelajaran';

  @override
  String get previewUnavailable => 'Preview pembelajaran belum tersedia.';

  @override
  String get previewNextMaterial => 'Materi Selanjutnya';

  @override
  String get previewCaseStudy => 'Studi Kasus';

  @override
  String get previewLearningObjectives => 'Tujuan Pembelajaran';

  @override
  String get previewExpectedResult => 'Hasil yang Diharapkan';

  @override
  String get previewReadyToPractice => 'Siap untuk praktik?';

  @override
  String previewOpenSimulation(int number) {
    return 'Buka Simulasi Pertemuan $number';
  }

  @override
  String get finalProjectTitle => 'Tugas Akhir';

  @override
  String get finalProjectDescription => 'Deskripsi Tugas';

  @override
  String get finalProjectDescriptionBody =>
      'Buat simulasi sistem monitoring suhu dan kelembapan menggunakan ESP32 dan sensor DHT22 di Wokwi. Kirim data ke ThingSpeak, lalu periksa hasilnya melalui dashboard dan grafik.';

  @override
  String get finalProjectInstructions => 'Petunjuk';

  @override
  String get finalProjectInstructionsBody =>
      'Centang kriteria setelah kamu memeriksa bahwa kriteria tersebut sudah terpenuhi. Checklist ini merupakan pemeriksaan mandiri, bukan penilaian otomatis.';

  @override
  String get finalProjectChecklist => 'Checklist Tugas Akhir';

  @override
  String get finalProjectProgress => 'Progres pengerjaan';

  @override
  String finalProjectProgressCount(int completed, int total) {
    return '$completed dari $total';
  }

  @override
  String get finalProjectLoadError => 'Checklist tugas akhir gagal dimuat.';

  @override
  String get finalProjectSaveError => 'Checklist gagal disimpan. Coba lagi.';

  @override
  String get finalProjectReadyToTest => 'Siap menguji proyek?';

  @override
  String get finalProjectSimulationDescription =>
      'Buka simulasi Pertemuan 4 untuk mengerjakan proyek akhir dan menguji sistem monitoring.';

  @override
  String get reflectionTitle => 'Refleksi Pembelajaran';

  @override
  String get postTestDiscussion => 'Pembahasan Post-test';

  @override
  String get reflectionInstruction =>
      'Pelajari jawaban dan penjelasan berikut untuk memperkuat pemahamanmu.';

  @override
  String get yourAnswerResult => 'Hasil jawabanmu';

  @override
  String correctAnswerCount(int correct, int total) {
    return '$correct dari $total soal benar';
  }

  @override
  String get unanswered => 'Jawabanmu: Belum dijawab';

  @override
  String yourAnswer(Object answer) {
    return 'Jawabanmu: $answer';
  }

  @override
  String get correct => 'Benar';

  @override
  String get incorrect => 'Salah';

  @override
  String get answerExplanation => 'Pembahasan jawaban';

  @override
  String get explanationUnavailable =>
      'Pembahasan untuk soal ini belum tersedia.';

  @override
  String get reflectionSummary => 'Rangkuman Pembelajaran';

  @override
  String materialMeetingTitle(int number) {
    return 'Materi Pertemuan $number';
  }

  @override
  String materialStepProgress(int current, int total) {
    return 'Langkah $current dari $total';
  }

  @override
  String get exitButton => 'Keluar';

  @override
  String get previousButton => 'Sebelumnya';

  @override
  String get nextButton => 'Berikutnya';

  @override
  String get completeMaterialButton => 'Selesaikan Materi';

  @override
  String get checkAnswerButton => 'Periksa Jawaban';

  @override
  String get answerCorrect => 'Jawaban benar.';

  @override
  String get answerNotQuite => 'Belum tepat.';

  @override
  String get reviewExplanationReminder =>
      'Pelajari kembali penjelasannya sebelum melanjutkan.';

  @override
  String get materialUnavailableTitle => 'Materi belum tersedia';

  @override
  String materialUnavailableDescription(int number) {
    return 'Materi Pertemuan $number sedang disiapkan. Materi Pertemuan 1 sudah dapat dipelajari melalui halaman ini.';
  }

  @override
  String get imageUnavailable =>
      'Gambar belum ditemukan. Periksa assets dan pubspec.yaml.';

  @override
  String get reflectionUnavailable =>
      'Rangkuman untuk pertemuan ini belum tersedia.';
}
