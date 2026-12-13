import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In id, this message translates to:
  /// **'ConnectED IoT'**
  String get appTitle;

  /// No description provided for @languageSettings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan Bahasa'**
  String get languageSettings;

  /// No description provided for @indonesian.
  ///
  /// In id, this message translates to:
  /// **'Bahasa Indonesia'**
  String get indonesian;

  /// No description provided for @english.
  ///
  /// In id, this message translates to:
  /// **'Bahasa Inggris'**
  String get english;

  /// No description provided for @language.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get language;

  /// No description provided for @selectLanguage.
  ///
  /// In id, this message translates to:
  /// **'Pilih bahasa aplikasi'**
  String get selectLanguage;

  /// No description provided for @currentLanguage.
  ///
  /// In id, this message translates to:
  /// **'Bahasa saat ini'**
  String get currentLanguage;

  /// No description provided for @home.
  ///
  /// In id, this message translates to:
  /// **'Beranda'**
  String get home;

  /// No description provided for @materials.
  ///
  /// In id, this message translates to:
  /// **'Materi'**
  String get materials;

  /// No description provided for @simulation.
  ///
  /// In id, this message translates to:
  /// **'Simulasi'**
  String get simulation;

  /// No description provided for @results.
  ///
  /// In id, this message translates to:
  /// **'Hasil'**
  String get results;

  /// No description provided for @profile.
  ///
  /// In id, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @navHome.
  ///
  /// In id, this message translates to:
  /// **'Beranda'**
  String get navHome;

  /// No description provided for @navMaterials.
  ///
  /// In id, this message translates to:
  /// **'Materi'**
  String get navMaterials;

  /// No description provided for @navSimulation.
  ///
  /// In id, this message translates to:
  /// **'Simulasi'**
  String get navSimulation;

  /// No description provided for @navResults.
  ///
  /// In id, this message translates to:
  /// **'Hasil'**
  String get navResults;

  /// No description provided for @navProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @navRecap.
  ///
  /// In id, this message translates to:
  /// **'Rekap'**
  String get navRecap;

  /// No description provided for @onboardingTitle1.
  ///
  /// In id, this message translates to:
  /// **'Kenali Dunia IoT'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDescription1.
  ///
  /// In id, this message translates to:
  /// **'Pelajari bagaimana perangkat dapat saling terhubung dan bertukar informasi.'**
  String get onboardingDescription1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In id, this message translates to:
  /// **'Belajar Sambil Mencoba'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDescription2.
  ///
  /// In id, this message translates to:
  /// **'Pahami sensor, komponen, dan cara kerja IoT melalui materi serta simulasi interaktif.'**
  String get onboardingDescription2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In id, this message translates to:
  /// **'Ikuti Perjalanan Belajarmu'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDescription3.
  ///
  /// In id, this message translates to:
  /// **'Pantau progres setiap pertemuan dan lanjutkan belajar sesuai tahapan yang tersedia.'**
  String get onboardingDescription3;

  /// No description provided for @onboardingSkip.
  ///
  /// In id, this message translates to:
  /// **'Lewati'**
  String get onboardingSkip;

  /// No description provided for @onboardingStart.
  ///
  /// In id, this message translates to:
  /// **'Mulai'**
  String get onboardingStart;

  /// No description provided for @onboardingContinue.
  ///
  /// In id, this message translates to:
  /// **'Lanjutkan'**
  String get onboardingContinue;

  /// No description provided for @student.
  ///
  /// In id, this message translates to:
  /// **'Siswa'**
  String get student;

  /// No description provided for @teacher.
  ///
  /// In id, this message translates to:
  /// **'Guru'**
  String get teacher;

  /// No description provided for @studentAccountInfo.
  ///
  /// In id, this message translates to:
  /// **'Informasi akun siswa'**
  String get studentAccountInfo;

  /// No description provided for @teacherAccountInfo.
  ///
  /// In id, this message translates to:
  /// **'Informasi akun guru'**
  String get teacherAccountInfo;

  /// No description provided for @fullName.
  ///
  /// In id, this message translates to:
  /// **'Nama lengkap'**
  String get fullName;

  /// No description provided for @studentNumber.
  ///
  /// In id, this message translates to:
  /// **'NIS'**
  String get studentNumber;

  /// No description provided for @teacherNumber.
  ///
  /// In id, this message translates to:
  /// **'NIP'**
  String get teacherNumber;

  /// No description provided for @studentClass.
  ///
  /// In id, this message translates to:
  /// **'Kelas'**
  String get studentClass;

  /// No description provided for @schoolName.
  ///
  /// In id, this message translates to:
  /// **'Nama sekolah'**
  String get schoolName;

  /// No description provided for @userRole.
  ///
  /// In id, this message translates to:
  /// **'PERAN PENGGUNA'**
  String get userRole;

  /// No description provided for @accountRoleDescription.
  ///
  /// In id, this message translates to:
  /// **'Peran akun dalam aplikasi'**
  String get accountRoleDescription;

  /// No description provided for @studentAccessDescription.
  ///
  /// In id, this message translates to:
  /// **'Mengakses materi dan aktivitas belajar'**
  String get studentAccessDescription;

  /// No description provided for @teacherAccessDescription.
  ///
  /// In id, this message translates to:
  /// **'Mengakses materi dan rekap nilai'**
  String get teacherAccessDescription;

  /// No description provided for @accountManagement.
  ///
  /// In id, this message translates to:
  /// **'PENGELOLAAN AKUN'**
  String get accountManagement;

  /// No description provided for @manageAccountDescription.
  ///
  /// In id, this message translates to:
  /// **'Kelola data akun pada perangkat ini'**
  String get manageAccountDescription;

  /// No description provided for @deleteAccount.
  ///
  /// In id, this message translates to:
  /// **'Hapus Akun'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirmation.
  ///
  /// In id, this message translates to:
  /// **'Hapus Akun?'**
  String get deleteAccountConfirmation;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @accountNotFound.
  ///
  /// In id, this message translates to:
  /// **'Data profil tidak ditemukan.'**
  String get accountNotFound;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal menghapus akun. Silakan coba lagi.'**
  String get deleteAccountFailed;

  /// No description provided for @studentProfile.
  ///
  /// In id, this message translates to:
  /// **'PROFIL SISWA'**
  String get studentProfile;

  /// No description provided for @studentIdentity.
  ///
  /// In id, this message translates to:
  /// **'IDENTITAS SISWA'**
  String get studentIdentity;

  /// No description provided for @registeredIdentityInfo.
  ///
  /// In id, this message translates to:
  /// **'Informasi identitas yang terdaftar'**
  String get registeredIdentityInfo;

  /// No description provided for @deleteStudentDescription.
  ///
  /// In id, this message translates to:
  /// **'Hapus identitas dan progres belajar'**
  String get deleteStudentDescription;

  /// No description provided for @deleteStudentWarning.
  ///
  /// In id, this message translates to:
  /// **'Identitas dan seluruh progres belajar Anda akan dihapus dari perangkat. Anda harus mendaftar kembali untuk menggunakan aplikasi.\n\nTindakan ini tidak dapat dibatalkan.'**
  String get deleteStudentWarning;

  /// No description provided for @teacherProfile.
  ///
  /// In id, this message translates to:
  /// **'PROFIL GURU'**
  String get teacherProfile;

  /// No description provided for @teacherIdentity.
  ///
  /// In id, this message translates to:
  /// **'IDENTITAS GURU'**
  String get teacherIdentity;

  /// No description provided for @deleteTeacherDescription.
  ///
  /// In id, this message translates to:
  /// **'Hapus identitas dan rekap nilai'**
  String get deleteTeacherDescription;

  /// No description provided for @deleteTeacherWarning.
  ///
  /// In id, this message translates to:
  /// **'Identitas dan seluruh rekap Anda akan dihapus dari perangkat. Anda harus mendaftar kembali untuk menggunakan aplikasi.\n\nTindakan ini tidak dapat dibatalkan.'**
  String get deleteTeacherWarning;

  /// No description provided for @homeSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan aktivitas belajar'**
  String get homeSubtitle;

  /// No description provided for @welcomeGreeting.
  ///
  /// In id, this message translates to:
  /// **'Selamat datang, {name}! 👋'**
  String welcomeGreeting(String name);

  /// No description provided for @studentIdentityUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Identitas siswa belum tersedia.'**
  String get studentIdentityUnavailable;

  /// No description provided for @welcomeMessage.
  ///
  /// In id, this message translates to:
  /// **'Semangat belajar IoT hari ini. Terus berkembang dan coba hal baru!'**
  String get welcomeMessage;

  /// No description provided for @learningProgress.
  ///
  /// In id, this message translates to:
  /// **'Progres Pembelajaran'**
  String get learningProgress;

  /// No description provided for @keepLearning.
  ///
  /// In id, this message translates to:
  /// **'Terus lanjutkan perjalananmu!'**
  String get keepLearning;

  /// No description provided for @completedLabel.
  ///
  /// In id, this message translates to:
  /// **'selesai'**
  String get completedLabel;

  /// No description provided for @learningStagesProgress.
  ///
  /// In id, this message translates to:
  /// **'Tahap pembelajaran'**
  String get learningStagesProgress;

  /// No description provided for @startLearning.
  ///
  /// In id, this message translates to:
  /// **'Mulai Belajar'**
  String get startLearning;

  /// No description provided for @continueLearning.
  ///
  /// In id, this message translates to:
  /// **'Lanjutkan Belajar'**
  String get continueLearning;

  /// No description provided for @viewLearningResults.
  ///
  /// In id, this message translates to:
  /// **'Lihat Hasil Belajar'**
  String get viewLearningResults;

  /// No description provided for @allLearningCompleted.
  ///
  /// In id, this message translates to:
  /// **'Semua pembelajaran selesai!'**
  String get allLearningCompleted;

  /// No description provided for @allMeetingsCompletedMessage.
  ///
  /// In id, this message translates to:
  /// **'Hebat! Kamu telah menyelesaikan semua pertemuan.'**
  String get allMeetingsCompletedMessage;

  /// No description provided for @nextStageLabel.
  ///
  /// In id, this message translates to:
  /// **'Tahap berikutnya: {stage}'**
  String nextStageLabel(String stage);

  /// No description provided for @learningProgressNeedsReview.
  ///
  /// In id, this message translates to:
  /// **'Progres belajar perlu diperiksa'**
  String get learningProgressNeedsReview;

  /// No description provided for @checkLearningProgress.
  ///
  /// In id, this message translates to:
  /// **'Periksa progres belajar sebelum melanjutkan.'**
  String get checkLearningProgress;

  /// No description provided for @checkProgressToContinue.
  ///
  /// In id, this message translates to:
  /// **'Periksa kembali progres belajar sebelum melanjutkan.'**
  String get checkProgressToContinue;

  /// No description provided for @learningJourneyMap.
  ///
  /// In id, this message translates to:
  /// **'Peta Perjalanan Belajar'**
  String get learningJourneyMap;

  /// No description provided for @fourMeetingsDescription.
  ///
  /// In id, this message translates to:
  /// **'Empat pertemuan untuk menguasai Internet of Things.'**
  String get fourMeetingsDescription;

  /// No description provided for @meetingLabel.
  ///
  /// In id, this message translates to:
  /// **'PERTEMUAN {number} · {title}'**
  String meetingLabel(int number, String title);

  /// No description provided for @meetingCompleted.
  ///
  /// In id, this message translates to:
  /// **'SELESAI'**
  String get meetingCompleted;

  /// No description provided for @meetingLocked.
  ///
  /// In id, this message translates to:
  /// **'TERKUNCI'**
  String get meetingLocked;

  /// No description provided for @meetingInProgress.
  ///
  /// In id, this message translates to:
  /// **'SEDANG DIPELAJARI'**
  String get meetingInProgress;

  /// No description provided for @meetingAvailable.
  ///
  /// In id, this message translates to:
  /// **'Tersedia'**
  String get meetingAvailable;

  /// No description provided for @stagesCompletedShort.
  ///
  /// In id, this message translates to:
  /// **'{completed} dari {total} tahap selesai'**
  String stagesCompletedShort(int completed, int total);

  /// No description provided for @passPreviousPostTest.
  ///
  /// In id, this message translates to:
  /// **'Lulus post-test pertemuan sebelumnya'**
  String get passPreviousPostTest;

  /// No description provided for @recentLearningActivity.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas Belajar Terakhir'**
  String get recentLearningActivity;

  /// No description provided for @viewLearningProgress.
  ///
  /// In id, this message translates to:
  /// **'Lihat perkembangan aktivitas belajarmu.'**
  String get viewLearningProgress;

  /// No description provided for @allMeetingsCompletedTitle.
  ///
  /// In id, this message translates to:
  /// **'Semua Pertemuan Selesai! 🎉'**
  String get allMeetingsCompletedTitle;

  /// No description provided for @viewAllResults.
  ///
  /// In id, this message translates to:
  /// **'Lihat Semua Hasil'**
  String get viewAllResults;

  /// No description provided for @meetingProgressDescription.
  ///
  /// In id, this message translates to:
  /// **'Progres belajar: {completed} dari {total} tahap selesai.'**
  String meetingProgressDescription(int completed, int total);

  /// No description provided for @letsStartLearning.
  ///
  /// In id, this message translates to:
  /// **'Yuk, Mulai Belajar!'**
  String get letsStartLearning;

  /// No description provided for @noLearningActivity.
  ///
  /// In id, this message translates to:
  /// **'Belum ada aktivitas belajar. Yuk, mulai perjalanan belajar pertamamu!'**
  String get noLearningActivity;

  /// No description provided for @previousMeetingCompleted.
  ///
  /// In id, this message translates to:
  /// **'Pertemuan sebelumnya sudah selesai. Sekarang lanjutkan ke Pertemuan {number}!'**
  String previousMeetingCompleted(int number);

  /// No description provided for @preTestScore.
  ///
  /// In id, this message translates to:
  /// **'Nilai Pre-test'**
  String get preTestScore;

  /// No description provided for @postTestScore.
  ///
  /// In id, this message translates to:
  /// **'Nilai Post-test'**
  String get postTestScore;

  /// No description provided for @viewResults.
  ///
  /// In id, this message translates to:
  /// **'Lihat Hasil'**
  String get viewResults;

  /// No description provided for @learningProgressCheckTitle.
  ///
  /// In id, this message translates to:
  /// **'Periksa Progres Belajar'**
  String get learningProgressCheckTitle;

  /// No description provided for @stagePreTest.
  ///
  /// In id, this message translates to:
  /// **'Pre-test'**
  String get stagePreTest;

  /// No description provided for @stageMaterial.
  ///
  /// In id, this message translates to:
  /// **'Materi'**
  String get stageMaterial;

  /// No description provided for @stageVideo.
  ///
  /// In id, this message translates to:
  /// **'Video'**
  String get stageVideo;

  /// No description provided for @stagePostTest.
  ///
  /// In id, this message translates to:
  /// **'Post-test'**
  String get stagePostTest;

  /// No description provided for @stageReflection.
  ///
  /// In id, this message translates to:
  /// **'Refleksi'**
  String get stageReflection;

  /// No description provided for @stagePreview.
  ///
  /// In id, this message translates to:
  /// **'Preview'**
  String get stagePreview;

  /// No description provided for @learningObjectives.
  ///
  /// In id, this message translates to:
  /// **'Tujuan Pembelajaran'**
  String get learningObjectives;

  /// No description provided for @learningObjectivesUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Tujuan pembelajaran untuk pertemuan ini belum tersedia.'**
  String get learningObjectivesUnavailable;

  /// No description provided for @stagesCompletedCount.
  ///
  /// In id, this message translates to:
  /// **'{completed} dari {total} langkah selesai'**
  String stagesCompletedCount(int completed, int total);

  /// No description provided for @learningStages.
  ///
  /// In id, this message translates to:
  /// **'Langkah Pembelajaran'**
  String get learningStages;

  /// No description provided for @stagePassedBestScore.
  ///
  /// In id, this message translates to:
  /// **'Lulus • Nilai terbaik: {score}'**
  String stagePassedBestScore(int score);

  /// No description provided for @reviewMaterialAndVideo.
  ///
  /// In id, this message translates to:
  /// **'Ulangi Materi dan Video terlebih dahulu'**
  String get reviewMaterialAndVideo;

  /// No description provided for @attemptCount.
  ///
  /// In id, this message translates to:
  /// **'Percobaan {attempt} dari {total}'**
  String attemptCount(int attempt, int total);

  /// No description provided for @bestScore.
  ///
  /// In id, this message translates to:
  /// **'Nilai terbaik: {score}'**
  String bestScore(int score);

  /// No description provided for @completed.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get completed;

  /// No description provided for @readyToLearn.
  ///
  /// In id, this message translates to:
  /// **'Siap dipelajari'**
  String get readyToLearn;

  /// No description provided for @completePreviousStage.
  ///
  /// In id, this message translates to:
  /// **'Selesaikan langkah sebelumnya'**
  String get completePreviousStage;

  /// No description provided for @completePreviousStageFirst.
  ///
  /// In id, this message translates to:
  /// **'Selesaikan langkah sebelumnya terlebih dahulu.'**
  String get completePreviousStageFirst;

  /// No description provided for @completePreviousPostTest.
  ///
  /// In id, this message translates to:
  /// **'Lulus post-test pertemuan sebelumnya untuk membuka pertemuan ini.'**
  String get completePreviousPostTest;

  /// No description provided for @completeMeetingOneForSimulation.
  ///
  /// In id, this message translates to:
  /// **'Selesaikan Pertemuan 1 untuk membuka Simulasi.'**
  String get completeMeetingOneForSimulation;

  /// No description provided for @meetingNumber.
  ///
  /// In id, this message translates to:
  /// **'Pertemuan {number}'**
  String meetingNumber(int number);

  /// No description provided for @postTestPassedTitle.
  ///
  /// In id, this message translates to:
  /// **'Post-test Lulus!'**
  String get postTestPassedTitle;

  /// No description provided for @postTestResultTitle.
  ///
  /// In id, this message translates to:
  /// **'Hasil Post-test'**
  String get postTestResultTitle;

  /// No description provided for @yourScore.
  ///
  /// In id, this message translates to:
  /// **'Nilai kamu: {score}'**
  String yourScore(int score);

  /// No description provided for @congratulationsPassedPostTest.
  ///
  /// In id, this message translates to:
  /// **'Selamat! Kamu memenuhi nilai minimum {score} dan dapat melanjutkan ke Refleksi.'**
  String congratulationsPassedPostTest(int score);

  /// No description provided for @postTestFailedReviewRequired.
  ///
  /// In id, this message translates to:
  /// **'Kamu belum mencapai nilai minimum {score}. Silakan pelajari kembali Materi dan tonton Video sebelum mencoba Post-test lagi.'**
  String postTestFailedReviewRequired(int score);

  /// No description provided for @postTestFailedRetryAvailable.
  ///
  /// In id, this message translates to:
  /// **'Nilai minimum kelulusan adalah {score}. Kamu masih memiliki satu kesempatan lagi.'**
  String postTestFailedRetryAvailable(int score, int total);

  /// No description provided for @attemptNumber.
  ///
  /// In id, this message translates to:
  /// **'Percobaan: {attempt} dari {total}'**
  String attemptNumber(int attempt, int total);

  /// No description provided for @later.
  ///
  /// In id, this message translates to:
  /// **'Nanti'**
  String get later;

  /// No description provided for @retryPostTest.
  ///
  /// In id, this message translates to:
  /// **'Ulangi Post-test'**
  String get retryPostTest;

  /// No description provided for @continueButton.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get continueButton;

  /// No description provided for @understood.
  ///
  /// In id, this message translates to:
  /// **'Mengerti'**
  String get understood;

  /// No description provided for @teacherHomeSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan aktivitas belajar'**
  String get teacherHomeSubtitle;

  /// No description provided for @teacherIdentityUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Identitas guru belum tersedia.'**
  String get teacherIdentityUnavailable;

  /// No description provided for @teacherWelcomeGreeting.
  ///
  /// In id, this message translates to:
  /// **'Selamat datang, {name}! 👋'**
  String teacherWelcomeGreeting(String name);

  /// No description provided for @teacherWelcomeMessage.
  ///
  /// In id, this message translates to:
  /// **'Dampingi proses belajar IoT siswa melalui materi terstruktur dan rekap hasil yang seragam.'**
  String get teacherWelcomeMessage;

  /// No description provided for @learningCatalog.
  ///
  /// In id, this message translates to:
  /// **'KATALOG PEMBELAJARAN'**
  String get learningCatalog;

  /// No description provided for @viewStudentMaterials.
  ///
  /// In id, this message translates to:
  /// **'Lihat materi siswa'**
  String get viewStudentMaterials;

  /// No description provided for @teacherMaterialsDescription.
  ///
  /// In id, this message translates to:
  /// **'Tinjau tujuan, video, dan simulasi pada empat pertemuan.'**
  String get teacherMaterialsDescription;

  /// No description provided for @learningResults.
  ///
  /// In id, this message translates to:
  /// **'HASIL BELAJAR'**
  String get learningResults;

  /// No description provided for @openStudentRecap.
  ///
  /// In id, this message translates to:
  /// **'Buka rekap siswa'**
  String get openStudentRecap;

  /// No description provided for @teacherRecapDescription.
  ///
  /// In id, this message translates to:
  /// **'Pindai QR Code hasil yang dibagikan siswa dan susun tabel rekap.'**
  String get teacherRecapDescription;

  /// No description provided for @teacherMaterialsSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Jelajahi materi pembelajaran IoT'**
  String get teacherMaterialsSubtitle;

  /// No description provided for @teacherReference.
  ///
  /// In id, this message translates to:
  /// **'REFERENSI PENGAJAR'**
  String get teacherReference;

  /// No description provided for @materialCatalog.
  ///
  /// In id, this message translates to:
  /// **'Katalog Materi'**
  String get materialCatalog;

  /// No description provided for @teacherMaterialsIntro.
  ///
  /// In id, this message translates to:
  /// **'Tinjau isi pembelajaran yang akan diakses siswa pada setiap pertemuan.'**
  String get teacherMaterialsIntro;

  /// No description provided for @meetingTopic.
  ///
  /// In id, this message translates to:
  /// **'Mengenal Internet of Things'**
  String get meetingTopic;

  /// No description provided for @meetingDescription.
  ///
  /// In id, this message translates to:
  /// **'Konsep, cara kerja, dan penerapan IoT.'**
  String get meetingDescription;

  /// No description provided for @meetingTopic1.
  ///
  /// In id, this message translates to:
  /// **'Mengenal Internet of Things'**
  String get meetingTopic1;

  /// No description provided for @meetingDescription1.
  ///
  /// In id, this message translates to:
  /// **'Konsep, cara kerja, dan penerapan IoT.'**
  String get meetingDescription1;

  /// No description provided for @meetingTopic2.
  ///
  /// In id, this message translates to:
  /// **'Mikrokontroler & Sensor'**
  String get meetingTopic2;

  /// No description provided for @meetingDescription2.
  ///
  /// In id, this message translates to:
  /// **'ESP32, aktuator, dan data lingkungan.'**
  String get meetingDescription2;

  /// No description provided for @meetingTopic3.
  ///
  /// In id, this message translates to:
  /// **'Protokol & Cloud IoT'**
  String get meetingTopic3;

  /// No description provided for @meetingDescription3.
  ///
  /// In id, this message translates to:
  /// **'MQTT, komunikasi, dan layanan cloud.'**
  String get meetingDescription3;

  /// No description provided for @meetingTopic4.
  ///
  /// In id, this message translates to:
  /// **'Integrasi dan Proyek IoT'**
  String get meetingTopic4;

  /// No description provided for @meetingDescription4.
  ///
  /// In id, this message translates to:
  /// **'Mengintegrasikan komponen menjadi sistem IoT.'**
  String get meetingDescription4;

  /// No description provided for @simulationCaseStudy.
  ///
  /// In id, this message translates to:
  /// **'Studi Kasus Simulasi'**
  String get simulationCaseStudy;

  /// No description provided for @simulationCaseDescription.
  ///
  /// In id, this message translates to:
  /// **'Pelajari skenario dan analisis penerapan IoT.'**
  String get simulationCaseDescription;

  /// No description provided for @selectSimulationCase.
  ///
  /// In id, this message translates to:
  /// **'Pilih Studi Kasus'**
  String get selectSimulationCase;

  /// No description provided for @recapEyebrow.
  ///
  /// In id, this message translates to:
  /// **'REKAP HASIL SISWA'**
  String get recapEyebrow;

  /// No description provided for @recapTitle.
  ///
  /// In id, this message translates to:
  /// **'Rekap Hasil Belajar Siswa'**
  String get recapTitle;

  /// No description provided for @recapDescription.
  ///
  /// In id, this message translates to:
  /// **'Pindai QR Code siswa untuk menyimpan hasil belajar secara otomatis ke database lokal.'**
  String get recapDescription;

  /// No description provided for @scannerTitle.
  ///
  /// In id, this message translates to:
  /// **'Pemindai QR Code'**
  String get scannerTitle;

  /// No description provided for @cameraNotActivated.
  ///
  /// In id, this message translates to:
  /// **'Kamera belum diaktifkan'**
  String get cameraNotActivated;

  /// No description provided for @cameraUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Kamera tidak tersedia'**
  String get cameraUnavailable;

  /// No description provided for @cameraInstruction.
  ///
  /// In id, this message translates to:
  /// **'Arahkan kamera ke QR Code hasil siswa.'**
  String get cameraInstruction;

  /// No description provided for @scanQr.
  ///
  /// In id, this message translates to:
  /// **'Mulai Scan QR'**
  String get scanQr;

  /// No description provided for @stopCamera.
  ///
  /// In id, this message translates to:
  /// **'Hentikan kamera'**
  String get stopCamera;

  /// No description provided for @cameraFrameInstruction.
  ///
  /// In id, this message translates to:
  /// **'Pastikan seluruh QR terlihat di dalam bingkai.'**
  String get cameraFrameInstruction;

  /// No description provided for @cameraPermissionTitle.
  ///
  /// In id, this message translates to:
  /// **'Izin Kamera Diperlukan'**
  String get cameraPermissionTitle;

  /// No description provided for @cameraPermissionDescription.
  ///
  /// In id, this message translates to:
  /// **'Aplikasi memerlukan izin kamera untuk memindai QR Code siswa. Silakan aktifkan izin kamera melalui pengaturan aplikasi.'**
  String get cameraPermissionDescription;

  /// No description provided for @openSettings.
  ///
  /// In id, this message translates to:
  /// **'Buka Pengaturan'**
  String get openSettings;

  /// No description provided for @flashTooltip.
  ///
  /// In id, this message translates to:
  /// **'Lampu flash'**
  String get flashTooltip;

  /// No description provided for @totalSavedRecaps.
  ///
  /// In id, this message translates to:
  /// **'Total rekap tersimpan'**
  String get totalSavedRecaps;

  /// No description provided for @loading.
  ///
  /// In id, this message translates to:
  /// **'Memuat...'**
  String get loading;

  /// No description provided for @dataCount.
  ///
  /// In id, this message translates to:
  /// **'{count} data'**
  String dataCount(int count);

  /// No description provided for @exportCsv.
  ///
  /// In id, this message translates to:
  /// **'Ekspor CSV'**
  String get exportCsv;

  /// No description provided for @exportExcel.
  ///
  /// In id, this message translates to:
  /// **'Ekspor Excel'**
  String get exportExcel;

  /// No description provided for @studentResultsHistory.
  ///
  /// In id, this message translates to:
  /// **'Riwayat hasil siswa'**
  String get studentResultsHistory;

  /// No description provided for @deleteAllRecaps.
  ///
  /// In id, this message translates to:
  /// **'Hapus semua rekap'**
  String get deleteAllRecaps;

  /// No description provided for @deleteStudentRecapTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus rekap siswa?'**
  String get deleteStudentRecapTitle;

  /// No description provided for @deleteStudentRecapConfirmation.
  ///
  /// In id, this message translates to:
  /// **'Apakah kamu yakin ingin menghapus data {name} untuk pertemuan {meeting}?'**
  String deleteStudentRecapConfirmation(String name, String meeting);

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @deleteAll.
  ///
  /// In id, this message translates to:
  /// **'Hapus semua'**
  String get deleteAll;

  /// No description provided for @noRecapData.
  ///
  /// In id, this message translates to:
  /// **'Belum ada data rekap'**
  String get noRecapData;

  /// No description provided for @noRecapDataDescription.
  ///
  /// In id, this message translates to:
  /// **'Mulai scan QR Code siswa untuk menyimpan hasil belajar ke database.'**
  String get noRecapDataDescription;

  /// No description provided for @studentName.
  ///
  /// In id, this message translates to:
  /// **'Nama'**
  String get studentName;

  /// No description provided for @school.
  ///
  /// In id, this message translates to:
  /// **'Sekolah'**
  String get school;

  /// No description provided for @meeting.
  ///
  /// In id, this message translates to:
  /// **'Pertemuan'**
  String get meeting;

  /// No description provided for @preTest.
  ///
  /// In id, this message translates to:
  /// **'Pre-test'**
  String get preTest;

  /// No description provided for @postTest.
  ///
  /// In id, this message translates to:
  /// **'Post-test'**
  String get postTest;

  /// No description provided for @nGain.
  ///
  /// In id, this message translates to:
  /// **'N-Gain'**
  String get nGain;

  /// No description provided for @category.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get category;

  /// No description provided for @action.
  ///
  /// In id, this message translates to:
  /// **'Aksi'**
  String get action;

  /// No description provided for @deleteDataTooltip.
  ///
  /// In id, this message translates to:
  /// **'Hapus data'**
  String get deleteDataTooltip;

  /// No description provided for @recapCsvShareTitle.
  ///
  /// In id, this message translates to:
  /// **'Ekspor Rekap Siswa CSV'**
  String get recapCsvShareTitle;

  /// No description provided for @recapExcelShareTitle.
  ///
  /// In id, this message translates to:
  /// **'Ekspor Rekap Siswa Excel'**
  String get recapExcelShareTitle;

  /// No description provided for @recapShareDescription.
  ///
  /// In id, this message translates to:
  /// **'Rekap hasil belajar siswa'**
  String get recapShareDescription;

  /// No description provided for @recapExcelShareDescription.
  ///
  /// In id, this message translates to:
  /// **'Rekap hasil belajar siswa dalam format Excel'**
  String get recapExcelShareDescription;

  /// No description provided for @emptyRecapExport.
  ///
  /// In id, this message translates to:
  /// **'Belum ada data rekap untuk diekspor.'**
  String get emptyRecapExport;

  /// No description provided for @recapLoadFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal memuat rekap: {error}'**
  String recapLoadFailed(String error);

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In id, this message translates to:
  /// **'Izin kamera belum diberikan. Izinkan akses kamera untuk memindai QR Code.'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraStartFailed.
  ///
  /// In id, this message translates to:
  /// **'Kamera belum berhasil dijalankan.'**
  String get cameraStartFailed;

  /// No description provided for @cameraOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'Kamera gagal dibuka: {error}'**
  String cameraOpenFailed(String error);

  /// No description provided for @cameraStopFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal menghentikan kamera: {error}'**
  String cameraStopFailed(String error);

  /// No description provided for @invalidQr.
  ///
  /// In id, this message translates to:
  /// **'QR tidak valid: {error}'**
  String invalidQr(String error);

  /// No description provided for @recapSaveFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal menyimpan data: {error}'**
  String recapSaveFailed(String error);

  /// No description provided for @scanResumeFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal melanjutkan pemindaian: {error}'**
  String scanResumeFailed(String error);

  /// No description provided for @recapAlreadyExists.
  ///
  /// In id, this message translates to:
  /// **'Data {name} untuk pertemuan {meeting} sudah ada.'**
  String recapAlreadyExists(String name, String meeting);

  /// No description provided for @recapSaved.
  ///
  /// In id, this message translates to:
  /// **'Data {name} berhasil disimpan.'**
  String recapSaved(String name);

  /// No description provided for @recapDeleted.
  ///
  /// In id, this message translates to:
  /// **'Data {name} berhasil dihapus.'**
  String recapDeleted(String name);

  /// No description provided for @recapDeleteFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal menghapus data: {error}'**
  String recapDeleteFailed(String error);

  /// No description provided for @recapIdNotFound.
  ///
  /// In id, this message translates to:
  /// **'ID data tidak ditemukan.'**
  String get recapIdNotFound;

  /// No description provided for @allRecapsDeleted.
  ///
  /// In id, this message translates to:
  /// **'Semua rekap berhasil dihapus.'**
  String get allRecapsDeleted;

  /// No description provided for @allRecapsDeleteFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal menghapus rekap: {error}'**
  String allRecapsDeleteFailed(String error);

  /// No description provided for @csvExportFailed.
  ///
  /// In id, this message translates to:
  /// **'Ekspor CSV gagal: {error}'**
  String csvExportFailed(String error);

  /// No description provided for @excelExportFailed.
  ///
  /// In id, this message translates to:
  /// **'Ekspor Excel gagal: {error}'**
  String excelExportFailed(String error);

  /// No description provided for @excelCreationFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal membuat file Excel.'**
  String get excelCreationFailed;

  /// No description provided for @deleteAllRecapsTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus semua rekap?'**
  String get deleteAllRecapsTitle;

  /// No description provided for @deleteAllRecapsConfirmation.
  ///
  /// In id, this message translates to:
  /// **'Semua data rekap di database lokal akan dihapus permanen.'**
  String get deleteAllRecapsConfirmation;

  /// No description provided for @recapTableId.
  ///
  /// In id, this message translates to:
  /// **'ID'**
  String get recapTableId;

  /// No description provided for @recapTableName.
  ///
  /// In id, this message translates to:
  /// **'Nama'**
  String get recapTableName;

  /// No description provided for @recapTableNis.
  ///
  /// In id, this message translates to:
  /// **'NIS'**
  String get recapTableNis;

  /// No description provided for @recapTableClass.
  ///
  /// In id, this message translates to:
  /// **'Kelas'**
  String get recapTableClass;

  /// No description provided for @recapTableSchool.
  ///
  /// In id, this message translates to:
  /// **'Sekolah'**
  String get recapTableSchool;

  /// No description provided for @recapTableMeeting.
  ///
  /// In id, this message translates to:
  /// **'Pertemuan'**
  String get recapTableMeeting;

  /// No description provided for @recapTablePreTest.
  ///
  /// In id, this message translates to:
  /// **'Pre-test'**
  String get recapTablePreTest;

  /// No description provided for @recapTablePostTest.
  ///
  /// In id, this message translates to:
  /// **'Post-test'**
  String get recapTablePostTest;

  /// No description provided for @recapTableBestPostTest.
  ///
  /// In id, this message translates to:
  /// **'Post-test Terbaik'**
  String get recapTableBestPostTest;

  /// No description provided for @recapTableNGain.
  ///
  /// In id, this message translates to:
  /// **'N-Gain'**
  String get recapTableNGain;

  /// No description provided for @recapTableNGainCategory.
  ///
  /// In id, this message translates to:
  /// **'Kategori N-Gain'**
  String get recapTableNGainCategory;

  /// No description provided for @recapTableScannedAt.
  ///
  /// In id, this message translates to:
  /// **'Waktu Scan'**
  String get recapTableScannedAt;

  /// No description provided for @flashToggleFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal mengaktifkan flash: {error}'**
  String flashToggleFailed(String error);

  /// No description provided for @refreshData.
  ///
  /// In id, this message translates to:
  /// **'Muat ulang data'**
  String get refreshData;

  /// No description provided for @roleSelectionTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih Peran'**
  String get roleSelectionTitle;

  /// No description provided for @roleSelectionSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Masuk sebagai Guru atau Siswa'**
  String get roleSelectionSubtitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In id, this message translates to:
  /// **'Selamat datang!'**
  String get welcomeTitle;

  /// No description provided for @roleSelectionDescription.
  ///
  /// In id, this message translates to:
  /// **'Pilih peranmu untuk melanjutkan ke ConnectED IoT.'**
  String get roleSelectionDescription;

  /// No description provided for @studentRole.
  ///
  /// In id, this message translates to:
  /// **'Siswa'**
  String get studentRole;

  /// No description provided for @studentRoleDescription.
  ///
  /// In id, this message translates to:
  /// **'Pelajari materi, kerjakan tes, dan pantau progres belajarmu.'**
  String get studentRoleDescription;

  /// No description provided for @teacherRole.
  ///
  /// In id, this message translates to:
  /// **'Guru'**
  String get teacherRole;

  /// No description provided for @teacherRoleDescription.
  ///
  /// In id, this message translates to:
  /// **'Akses materi pembelajaran dan informasi rekap hasil siswa.'**
  String get teacherRoleDescription;

  /// No description provided for @studentIdentityTitle.
  ///
  /// In id, this message translates to:
  /// **'Identitas Siswa'**
  String get studentIdentityTitle;

  /// No description provided for @teacherIdentityTitle.
  ///
  /// In id, this message translates to:
  /// **'Identitas Guru'**
  String get teacherIdentityTitle;

  /// No description provided for @getToKnowYou.
  ///
  /// In id, this message translates to:
  /// **'Kenalan dulu, yuk!'**
  String get getToKnowYou;

  /// No description provided for @completeYourProfile.
  ///
  /// In id, this message translates to:
  /// **'Lengkapi profilmu'**
  String get completeYourProfile;

  /// No description provided for @studentIdentityDescription.
  ///
  /// In id, this message translates to:
  /// **'Isi identitasmu untuk menyimpan progres belajar di perangkat ini.'**
  String get studentIdentityDescription;

  /// No description provided for @teacherIdentityDescription.
  ///
  /// In id, this message translates to:
  /// **'Isi identitasmu untuk menyimpan progress di perangkat ini.'**
  String get teacherIdentityDescription;

  /// No description provided for @enterFullName.
  ///
  /// In id, this message translates to:
  /// **'Masukkan nama lengkap'**
  String get enterFullName;

  /// No description provided for @nis.
  ///
  /// In id, this message translates to:
  /// **'NIS'**
  String get nis;

  /// No description provided for @enterNis.
  ///
  /// In id, this message translates to:
  /// **'Masukkan NIS'**
  String get enterNis;

  /// No description provided for @classLabel.
  ///
  /// In id, this message translates to:
  /// **'Kelas'**
  String get classLabel;

  /// No description provided for @classExample.
  ///
  /// In id, this message translates to:
  /// **'Contoh: XI RPL 1'**
  String get classExample;

  /// No description provided for @enterSchoolName.
  ///
  /// In id, this message translates to:
  /// **'Masukkan nama sekolah'**
  String get enterSchoolName;

  /// No description provided for @nipIdentity.
  ///
  /// In id, this message translates to:
  /// **'NIP / nomor identitas'**
  String get nipIdentity;

  /// No description provided for @enterNip.
  ///
  /// In id, this message translates to:
  /// **'Masukkan NIP'**
  String get enterNip;

  /// No description provided for @fieldRequired.
  ///
  /// In id, this message translates to:
  /// **'{field} wajib diisi'**
  String fieldRequired(String field);

  /// No description provided for @profileSaveContinue.
  ///
  /// In id, this message translates to:
  /// **'Simpan dan lanjutkan'**
  String get profileSaveContinue;

  /// No description provided for @profileSaveFailed.
  ///
  /// In id, this message translates to:
  /// **'Profil belum berhasil disimpan. Silakan coba lagi.'**
  String get profileSaveFailed;

  /// No description provided for @resultsTitle.
  ///
  /// In id, this message translates to:
  /// **'Hasil'**
  String get resultsTitle;

  /// No description provided for @resultsSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Rekap dan pencapaian belajar'**
  String get resultsSubtitle;

  /// No description provided for @scoreComparison.
  ///
  /// In id, this message translates to:
  /// **'Perbandingan Nilai'**
  String get scoreComparison;

  /// No description provided for @scoreComparisonDescription.
  ///
  /// In id, this message translates to:
  /// **'Perbandingan nilai Pre-test dan Post-test pertama pada setiap pertemuan.'**
  String get scoreComparisonDescription;

  /// No description provided for @progressLabel.
  ///
  /// In id, this message translates to:
  /// **'Progres'**
  String get progressLabel;

  /// No description provided for @completedStages.
  ///
  /// In id, this message translates to:
  /// **'{completed} dari {total} tahap selesai'**
  String completedStages(int completed, int total);

  /// No description provided for @shareResult.
  ///
  /// In id, this message translates to:
  /// **'Bagikan Hasil'**
  String get shareResult;

  /// No description provided for @firstPostTest.
  ///
  /// In id, this message translates to:
  /// **'Post-test pertama'**
  String get firstPostTest;

  /// No description provided for @bestPostTest.
  ///
  /// In id, this message translates to:
  /// **'Post-test terbaik'**
  String get bestPostTest;

  /// No description provided for @notAvailable.
  ///
  /// In id, this message translates to:
  /// **'Belum ada'**
  String get notAvailable;

  /// No description provided for @passStatus.
  ///
  /// In id, this message translates to:
  /// **'Status kelulusan'**
  String get passStatus;

  /// No description provided for @passed.
  ///
  /// In id, this message translates to:
  /// **'Lulus'**
  String get passed;

  /// No description provided for @notPassed.
  ///
  /// In id, this message translates to:
  /// **'Belum lulus'**
  String get notPassed;

  /// No description provided for @nGainUnavailableIncomplete.
  ///
  /// In id, this message translates to:
  /// **'N-Gain belum tersedia karena nilai tes belum lengkap'**
  String get nGainUnavailableIncomplete;

  /// No description provided for @invalidTestScore.
  ///
  /// In id, this message translates to:
  /// **'Nilai tes tidak valid.'**
  String get invalidTestScore;

  /// No description provided for @maximumScoreAchieved.
  ///
  /// In id, this message translates to:
  /// **'Skor Anda pada pertemuan ini mencapai maksimum.'**
  String get maximumScoreAchieved;

  /// No description provided for @scoreDecreased.
  ///
  /// In id, this message translates to:
  /// **'Anda mengalami penurunan nilai dibandingkan Pre-test.'**
  String get scoreDecreased;

  /// No description provided for @preTestMaximum.
  ///
  /// In id, this message translates to:
  /// **'Pre-test Anda telah mencapai skor maksimum.'**
  String get preTestMaximum;

  /// No description provided for @scoreNotImproved.
  ///
  /// In id, this message translates to:
  /// **'Skor Anda belum mengalami peningkatan.'**
  String get scoreNotImproved;

  /// No description provided for @nGainUnavailable.
  ///
  /// In id, this message translates to:
  /// **'N-Gain belum tersedia.'**
  String get nGainUnavailable;

  /// No description provided for @nGainHigh.
  ///
  /// In id, this message translates to:
  /// **'Kategori peningkatan: Tinggi'**
  String get nGainHigh;

  /// No description provided for @nGainMedium.
  ///
  /// In id, this message translates to:
  /// **'Kategori peningkatan: Sedang'**
  String get nGainMedium;

  /// No description provided for @nGainLow.
  ///
  /// In id, this message translates to:
  /// **'Kategori peningkatan: Rendah'**
  String get nGainLow;

  /// No description provided for @completeStagesBeforeSharing.
  ///
  /// In id, this message translates to:
  /// **'Selesaikan semua tahap pembelajaran sebelum membagikan hasil.'**
  String get completeStagesBeforeSharing;

  /// No description provided for @studentProfileUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Data profil siswa belum tersedia. Silakan lengkapi profil.'**
  String get studentProfileUnavailable;

  /// No description provided for @meetingQrTitle.
  ///
  /// In id, this message translates to:
  /// **'QR Code Pertemuan {number}'**
  String meetingQrTitle(int number);

  /// No description provided for @showQrToTeacher.
  ///
  /// In id, this message translates to:
  /// **'Tunjukkan QR Code ke pengajar'**
  String get showQrToTeacher;

  /// No description provided for @closeButton.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get closeButton;

  /// No description provided for @postTestPassedSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Lulus • Nilai terbaik: {score}'**
  String postTestPassedSubtitle(int score);

  /// No description provided for @postTestRequiresReview.
  ///
  /// In id, this message translates to:
  /// **'Ulangi Materi dan Video terlebih dahulu'**
  String get postTestRequiresReview;

  /// No description provided for @postTestAttemptSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Percobaan {attempt} dari {total} • Nilai terbaik: {score}'**
  String postTestAttemptSubtitle(int attempt, int total, int score);

  /// No description provided for @stageCompleted.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get stageCompleted;

  /// No description provided for @stageReady.
  ///
  /// In id, this message translates to:
  /// **'Siap dipelajari'**
  String get stageReady;

  /// No description provided for @postTestPassedMessage.
  ///
  /// In id, this message translates to:
  /// **'Selamat! Kamu memenuhi nilai minimum {score} dan dapat melanjutkan ke Refleksi.'**
  String postTestPassedMessage(int score);

  /// No description provided for @postTestReviewMessage.
  ///
  /// In id, this message translates to:
  /// **'Kamu belum mencapai nilai minimum {score}. Silakan pelajari kembali Materi dan tonton Video sebelum mencoba Post-test lagi.'**
  String postTestReviewMessage(int score);

  /// No description provided for @postTestRetryMessage.
  ///
  /// In id, this message translates to:
  /// **'Nilai minimum kelulusan adalah {score}. Kamu masih memiliki satu kesempatan lagi.'**
  String postTestRetryMessage(int score);

  /// No description provided for @postTestAttemptNumber.
  ///
  /// In id, this message translates to:
  /// **'Percobaan: {attempt} dari {total}'**
  String postTestAttemptNumber(int attempt, int total);

  /// No description provided for @laterButton.
  ///
  /// In id, this message translates to:
  /// **'Nanti'**
  String get laterButton;

  /// No description provided for @understoodButton.
  ///
  /// In id, this message translates to:
  /// **'Saya Sudah Memahami'**
  String get understoodButton;

  /// No description provided for @meetingTitle1.
  ///
  /// In id, this message translates to:
  /// **'Pengenalan IoT'**
  String get meetingTitle1;

  /// No description provided for @meetingTitle2.
  ///
  /// In id, this message translates to:
  /// **'Komponen dan Sensor'**
  String get meetingTitle2;

  /// No description provided for @meetingTitle3.
  ///
  /// In id, this message translates to:
  /// **'Koneksi dan Komunikasi'**
  String get meetingTitle3;

  /// No description provided for @meetingTitle4.
  ///
  /// In id, this message translates to:
  /// **'Proyek Akhir IoT'**
  String get meetingTitle4;

  /// No description provided for @simulationTitle.
  ///
  /// In id, this message translates to:
  /// **'Simulasi'**
  String get simulationTitle;

  /// No description provided for @simulationSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Praktik dan eksplorasi IoT'**
  String get simulationSubtitle;

  /// No description provided for @simulationLockedTitle.
  ///
  /// In id, this message translates to:
  /// **'Simulasi Belum Terbuka'**
  String get simulationLockedTitle;

  /// No description provided for @simulationLockedDescription.
  ///
  /// In id, this message translates to:
  /// **'Selesaikan seluruh 6 tahap pembelajaran Pertemuan 1 untuk membuka katalog simulasi IoT.'**
  String get simulationLockedDescription;

  /// No description provided for @stagesCompleted.
  ///
  /// In id, this message translates to:
  /// **'{completed} dari {total} tahap selesai'**
  String stagesCompleted(int completed, int total);

  /// No description provided for @stagesToComplete.
  ///
  /// In id, this message translates to:
  /// **'Tahap yang perlu diselesaikan:'**
  String get stagesToComplete;

  /// No description provided for @simulationPracticeLabel.
  ///
  /// In id, this message translates to:
  /// **'PRAKTIK IoT'**
  String get simulationPracticeLabel;

  /// No description provided for @simulationCatalogTitle.
  ///
  /// In id, this message translates to:
  /// **'Katalog Studi Kasus'**
  String get simulationCatalogTitle;

  /// No description provided for @simulationCatalogDescription.
  ///
  /// In id, this message translates to:
  /// **'Pilih studi kasus dari pertemuan mana pun yang tersedia, pelajari petunjuknya, lalu praktikkan di Wokwi.'**
  String get simulationCatalogDescription;

  /// No description provided for @simulationEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada studi kasus yang tersedia.'**
  String get simulationEmpty;

  /// No description provided for @simulationPracticePlatform.
  ///
  /// In id, this message translates to:
  /// **'Praktik ESP32 · Wokwi'**
  String get simulationPracticePlatform;

  /// No description provided for @openCaseButton.
  ///
  /// In id, this message translates to:
  /// **'Buka Studi Kasus'**
  String get openCaseButton;

  /// No description provided for @caseDetailTitle.
  ///
  /// In id, this message translates to:
  /// **'Studi Kasus • Pertemuan {number}'**
  String caseDetailTitle(int number);

  /// No description provided for @caseAndTarget.
  ///
  /// In id, this message translates to:
  /// **'Studi kasus dan target'**
  String get caseAndTarget;

  /// No description provided for @caseSituation.
  ///
  /// In id, this message translates to:
  /// **'Situasi'**
  String get caseSituation;

  /// No description provided for @yourTask.
  ///
  /// In id, this message translates to:
  /// **'Tugas kamu'**
  String get yourTask;

  /// No description provided for @targetResult.
  ///
  /// In id, this message translates to:
  /// **'Target hasil'**
  String get targetResult;

  /// No description provided for @solutionGuide.
  ///
  /// In id, this message translates to:
  /// **'Petunjuk penyelesaian'**
  String get solutionGuide;

  /// No description provided for @guideUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Petunjuk belum tersedia.'**
  String get guideUnavailable;

  /// No description provided for @codeReference.
  ///
  /// In id, this message translates to:
  /// **'Referensi kode program'**
  String get codeReference;

  /// No description provided for @codeReferenceDescription.
  ///
  /// In id, this message translates to:
  /// **'Coba tulis program sendiri terlebih dahulu, kemudian gunakan kode berikut sebagai referensi.'**
  String get codeReferenceDescription;

  /// No description provided for @wokwiPractice.
  ///
  /// In id, this message translates to:
  /// **'Praktik di Wokwi'**
  String get wokwiPractice;

  /// No description provided for @wokwiDescription.
  ///
  /// In id, this message translates to:
  /// **'Buka proyek ESP32 di Wokwi, terapkan petunjuk, dan jalankan simulasi untuk menguji hasilnya.'**
  String get wokwiDescription;

  /// No description provided for @openWokwiButton.
  ///
  /// In id, this message translates to:
  /// **'Buka Wokwi ESP32'**
  String get openWokwiButton;

  /// No description provided for @simulationTargetReminder.
  ///
  /// In id, this message translates to:
  /// **'Pastikan hasil simulasi sesuai dengan target studi kasus.'**
  String get simulationTargetReminder;

  /// No description provided for @invalidWokwiLink.
  ///
  /// In id, this message translates to:
  /// **'Tautan Wokwi tidak valid.'**
  String get invalidWokwiLink;

  /// No description provided for @wokwiUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Wokwi tidak dapat dibuka.'**
  String get wokwiUnavailable;

  /// No description provided for @wokwiOpenError.
  ///
  /// In id, this message translates to:
  /// **'Terjadi kesalahan saat membuka Wokwi.'**
  String get wokwiOpenError;

  /// No description provided for @materialsTitle.
  ///
  /// In id, this message translates to:
  /// **'Materi'**
  String get materialsTitle;

  /// No description provided for @materialsSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Jelajahi materi pembelajaran IoT'**
  String get materialsSubtitle;

  /// No description provided for @learningCatalogLabel.
  ///
  /// In id, this message translates to:
  /// **'KATALOG PEMBELAJARAN'**
  String get learningCatalogLabel;

  /// No description provided for @iotMaterialsTitle.
  ///
  /// In id, this message translates to:
  /// **'Materi IoT'**
  String get iotMaterialsTitle;

  /// No description provided for @materialsDescription.
  ///
  /// In id, this message translates to:
  /// **'Pelajari empat pertemuan secara berurutan. Pertemuan berikutnya terbuka setelah kamu lulus post-test.'**
  String get materialsDescription;

  /// No description provided for @meetingCount.
  ///
  /// In id, this message translates to:
  /// **'4 pertemuan'**
  String get meetingCount;

  /// No description provided for @learningStepCount.
  ///
  /// In id, this message translates to:
  /// **'24 langkah belajar'**
  String get learningStepCount;

  /// No description provided for @meetingUnlocked.
  ///
  /// In id, this message translates to:
  /// **'TERBUKA'**
  String get meetingUnlocked;

  /// No description provided for @learningStepsProgress.
  ///
  /// In id, this message translates to:
  /// **'{completed}/{total} langkah'**
  String learningStepsProgress(int completed, int total);

  /// No description provided for @previousPostTestRequired.
  ///
  /// In id, this message translates to:
  /// **'Lulus post-test pertemuan sebelumnya untuk membuka materi ini.'**
  String get previousPostTestRequired;

  /// No description provided for @materialsMeeting1Title.
  ///
  /// In id, this message translates to:
  /// **'Mengenal Internet of Things'**
  String get materialsMeeting1Title;

  /// No description provided for @materialsMeeting1Description.
  ///
  /// In id, this message translates to:
  /// **'Konsep, cara kerja, dan penerapan IoT.'**
  String get materialsMeeting1Description;

  /// No description provided for @materialsMeeting2Title.
  ///
  /// In id, this message translates to:
  /// **'Mikrokontroler & Sensor'**
  String get materialsMeeting2Title;

  /// No description provided for @materialsMeeting2Description.
  ///
  /// In id, this message translates to:
  /// **'ESP32, aktuator, dan data lingkungan.'**
  String get materialsMeeting2Description;

  /// No description provided for @materialsMeeting3Title.
  ///
  /// In id, this message translates to:
  /// **'Protokol & Cloud IoT'**
  String get materialsMeeting3Title;

  /// No description provided for @materialsMeeting3Description.
  ///
  /// In id, this message translates to:
  /// **'MQTT, komunikasi, dan layanan cloud.'**
  String get materialsMeeting3Description;

  /// No description provided for @materialsMeeting4Title.
  ///
  /// In id, this message translates to:
  /// **'Integrasi dan Proyek IoT'**
  String get materialsMeeting4Title;

  /// No description provided for @materialsMeeting4Description.
  ///
  /// In id, this message translates to:
  /// **'Mengintegrasikan komponen menjadi sistem IoT.'**
  String get materialsMeeting4Description;

  /// No description provided for @learningVideoMeetingTitle.
  ///
  /// In id, this message translates to:
  /// **'Video Pertemuan {number}'**
  String learningVideoMeetingTitle(int number);

  /// No description provided for @learningVideoSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Video Pembelajaran Pertemuan {number}'**
  String learningVideoSubtitle(int number);

  /// No description provided for @learningVideoUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Video belum tersedia'**
  String get learningVideoUnavailable;

  /// No description provided for @learningVideoFinished.
  ///
  /// In id, this message translates to:
  /// **'Video selesai diputar.'**
  String get learningVideoFinished;

  /// No description provided for @learningVideoWatchReminder.
  ///
  /// In id, this message translates to:
  /// **'Tonton video hingga selesai untuk membuka tahap berikutnya.'**
  String get learningVideoWatchReminder;

  /// No description provided for @continueToPostTest.
  ///
  /// In id, this message translates to:
  /// **'Lanjut ke Post-test'**
  String get continueToPostTest;

  /// No description provided for @postTestTitle.
  ///
  /// In id, this message translates to:
  /// **'Post-test'**
  String get postTestTitle;

  /// No description provided for @postTestMeetingTitle.
  ///
  /// In id, this message translates to:
  /// **'Post-test Pertemuan {number}'**
  String postTestMeetingTitle(int number);

  /// No description provided for @postTestUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Soal Post-test belum tersedia.'**
  String get postTestUnavailable;

  /// No description provided for @selectAnswerFirst.
  ///
  /// In id, this message translates to:
  /// **'Pilih jawaban terlebih dahulu.'**
  String get selectAnswerFirst;

  /// No description provided for @questionProgress.
  ///
  /// In id, this message translates to:
  /// **'Soal {current} dari {total}'**
  String questionProgress(int current, int total);

  /// No description provided for @finishButton.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get finishButton;

  /// No description provided for @nextQuestionButton.
  ///
  /// In id, this message translates to:
  /// **'Soal Berikutnya'**
  String get nextQuestionButton;

  /// No description provided for @preTestTitle.
  ///
  /// In id, this message translates to:
  /// **'Pre-test'**
  String get preTestTitle;

  /// No description provided for @preTestMeetingTitle.
  ///
  /// In id, this message translates to:
  /// **'Pre-test - Pertemuan {number}'**
  String preTestMeetingTitle(int number);

  /// No description provided for @preTestUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Soal Pre-test belum tersedia.'**
  String get preTestUnavailable;

  /// No description provided for @preTestProgress.
  ///
  /// In id, this message translates to:
  /// **'Pre-test'**
  String get preTestProgress;

  /// No description provided for @preTestFinishButton.
  ///
  /// In id, this message translates to:
  /// **'Selesai  →'**
  String get preTestFinishButton;

  /// No description provided for @preTestNextButton.
  ///
  /// In id, this message translates to:
  /// **'Soal berikutnya  →'**
  String get preTestNextButton;

  /// No description provided for @previewPageTitle.
  ///
  /// In id, this message translates to:
  /// **'Preview Pembelajaran'**
  String get previewPageTitle;

  /// No description provided for @previewUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Preview pembelajaran belum tersedia.'**
  String get previewUnavailable;

  /// No description provided for @previewNextMaterial.
  ///
  /// In id, this message translates to:
  /// **'Materi Selanjutnya'**
  String get previewNextMaterial;

  /// No description provided for @previewCaseStudy.
  ///
  /// In id, this message translates to:
  /// **'Studi Kasus'**
  String get previewCaseStudy;

  /// No description provided for @previewLearningObjectives.
  ///
  /// In id, this message translates to:
  /// **'Tujuan Pembelajaran'**
  String get previewLearningObjectives;

  /// No description provided for @previewExpectedResult.
  ///
  /// In id, this message translates to:
  /// **'Hasil yang Diharapkan'**
  String get previewExpectedResult;

  /// No description provided for @previewReadyToPractice.
  ///
  /// In id, this message translates to:
  /// **'Siap untuk praktik?'**
  String get previewReadyToPractice;

  /// No description provided for @previewOpenSimulation.
  ///
  /// In id, this message translates to:
  /// **'Buka Simulasi Pertemuan {number}'**
  String previewOpenSimulation(int number);

  /// No description provided for @finalProjectTitle.
  ///
  /// In id, this message translates to:
  /// **'Tugas Akhir'**
  String get finalProjectTitle;

  /// No description provided for @finalProjectDescription.
  ///
  /// In id, this message translates to:
  /// **'Deskripsi Tugas'**
  String get finalProjectDescription;

  /// No description provided for @finalProjectDescriptionBody.
  ///
  /// In id, this message translates to:
  /// **'Buat simulasi sistem monitoring suhu dan kelembapan menggunakan ESP32 dan sensor DHT22 di Wokwi. Kirim data ke ThingSpeak, lalu periksa hasilnya melalui dashboard dan grafik.'**
  String get finalProjectDescriptionBody;

  /// No description provided for @finalProjectInstructions.
  ///
  /// In id, this message translates to:
  /// **'Petunjuk'**
  String get finalProjectInstructions;

  /// No description provided for @finalProjectInstructionsBody.
  ///
  /// In id, this message translates to:
  /// **'Centang kriteria setelah kamu memeriksa bahwa kriteria tersebut sudah terpenuhi. Checklist ini merupakan pemeriksaan mandiri, bukan penilaian otomatis.'**
  String get finalProjectInstructionsBody;

  /// No description provided for @finalProjectChecklist.
  ///
  /// In id, this message translates to:
  /// **'Checklist Tugas Akhir'**
  String get finalProjectChecklist;

  /// No description provided for @finalProjectProgress.
  ///
  /// In id, this message translates to:
  /// **'Progres pengerjaan'**
  String get finalProjectProgress;

  /// No description provided for @finalProjectProgressCount.
  ///
  /// In id, this message translates to:
  /// **'{completed} dari {total}'**
  String finalProjectProgressCount(int completed, int total);

  /// No description provided for @finalProjectLoadError.
  ///
  /// In id, this message translates to:
  /// **'Checklist tugas akhir gagal dimuat.'**
  String get finalProjectLoadError;

  /// No description provided for @finalProjectSaveError.
  ///
  /// In id, this message translates to:
  /// **'Checklist gagal disimpan. Coba lagi.'**
  String get finalProjectSaveError;

  /// No description provided for @finalProjectReadyToTest.
  ///
  /// In id, this message translates to:
  /// **'Siap menguji proyek?'**
  String get finalProjectReadyToTest;

  /// No description provided for @finalProjectSimulationDescription.
  ///
  /// In id, this message translates to:
  /// **'Buka simulasi Pertemuan 4 untuk mengerjakan proyek akhir dan menguji sistem monitoring.'**
  String get finalProjectSimulationDescription;

  /// No description provided for @reflectionTitle.
  ///
  /// In id, this message translates to:
  /// **'Refleksi Pembelajaran'**
  String get reflectionTitle;

  /// No description provided for @postTestDiscussion.
  ///
  /// In id, this message translates to:
  /// **'Pembahasan Post-test'**
  String get postTestDiscussion;

  /// No description provided for @reflectionInstruction.
  ///
  /// In id, this message translates to:
  /// **'Pelajari jawaban dan penjelasan berikut untuk memperkuat pemahamanmu.'**
  String get reflectionInstruction;

  /// No description provided for @yourAnswerResult.
  ///
  /// In id, this message translates to:
  /// **'Hasil jawabanmu'**
  String get yourAnswerResult;

  /// No description provided for @correctAnswerCount.
  ///
  /// In id, this message translates to:
  /// **'{correct} dari {total} soal benar'**
  String correctAnswerCount(int correct, int total);

  /// No description provided for @unanswered.
  ///
  /// In id, this message translates to:
  /// **'Jawabanmu: Belum dijawab'**
  String get unanswered;

  /// No description provided for @yourAnswer.
  ///
  /// In id, this message translates to:
  /// **'Jawabanmu: {answer}'**
  String yourAnswer(Object answer);

  /// No description provided for @correct.
  ///
  /// In id, this message translates to:
  /// **'Benar'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In id, this message translates to:
  /// **'Salah'**
  String get incorrect;

  /// No description provided for @answerExplanation.
  ///
  /// In id, this message translates to:
  /// **'Pembahasan jawaban'**
  String get answerExplanation;

  /// No description provided for @explanationUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Pembahasan untuk soal ini belum tersedia.'**
  String get explanationUnavailable;

  /// No description provided for @reflectionSummary.
  ///
  /// In id, this message translates to:
  /// **'Rangkuman Pembelajaran'**
  String get reflectionSummary;

  /// No description provided for @materialMeetingTitle.
  ///
  /// In id, this message translates to:
  /// **'Materi Pertemuan {number}'**
  String materialMeetingTitle(int number);

  /// No description provided for @materialStepProgress.
  ///
  /// In id, this message translates to:
  /// **'Langkah {current} dari {total}'**
  String materialStepProgress(int current, int total);

  /// No description provided for @exitButton.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get exitButton;

  /// No description provided for @previousButton.
  ///
  /// In id, this message translates to:
  /// **'Sebelumnya'**
  String get previousButton;

  /// No description provided for @nextButton.
  ///
  /// In id, this message translates to:
  /// **'Berikutnya'**
  String get nextButton;

  /// No description provided for @completeMaterialButton.
  ///
  /// In id, this message translates to:
  /// **'Selesaikan Materi'**
  String get completeMaterialButton;

  /// No description provided for @checkAnswerButton.
  ///
  /// In id, this message translates to:
  /// **'Periksa Jawaban'**
  String get checkAnswerButton;

  /// No description provided for @answerCorrect.
  ///
  /// In id, this message translates to:
  /// **'Jawaban benar.'**
  String get answerCorrect;

  /// No description provided for @answerNotQuite.
  ///
  /// In id, this message translates to:
  /// **'Belum tepat.'**
  String get answerNotQuite;

  /// No description provided for @reviewExplanationReminder.
  ///
  /// In id, this message translates to:
  /// **'Pelajari kembali penjelasannya sebelum melanjutkan.'**
  String get reviewExplanationReminder;

  /// No description provided for @materialUnavailableTitle.
  ///
  /// In id, this message translates to:
  /// **'Materi belum tersedia'**
  String get materialUnavailableTitle;

  /// No description provided for @materialUnavailableDescription.
  ///
  /// In id, this message translates to:
  /// **'Materi Pertemuan {number} sedang disiapkan. Materi Pertemuan 1 sudah dapat dipelajari melalui halaman ini.'**
  String materialUnavailableDescription(int number);

  /// No description provided for @imageUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Gambar belum ditemukan. Periksa assets dan pubspec.yaml.'**
  String get imageUnavailable;

  /// No description provided for @reflectionUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Rangkuman untuk pertemuan ini belum tersedia.'**
  String get reflectionUnavailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
