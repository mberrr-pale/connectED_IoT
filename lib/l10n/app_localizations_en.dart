// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ConnectED IoT';

  @override
  String get languageSettings => 'Language Settings';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get english => 'English';

  @override
  String get language => 'Language';

  @override
  String get selectLanguage => 'Choose app language';

  @override
  String get currentLanguage => 'Current language';

  @override
  String get home => 'Home';

  @override
  String get materials => 'Materials';

  @override
  String get simulation => 'Simulation';

  @override
  String get results => 'Results';

  @override
  String get profile => 'Profile';

  @override
  String get navHome => 'Home';

  @override
  String get navMaterials => 'Materials';

  @override
  String get navSimulation => 'Simulation';

  @override
  String get navResults => 'Results';

  @override
  String get navProfile => 'Profile';

  @override
  String get navRecap => 'Recap';

  @override
  String get onboardingTitle1 => 'Discover the World of IoT';

  @override
  String get onboardingDescription1 =>
      'Learn how devices can connect and exchange information.';

  @override
  String get onboardingTitle2 => 'Learn by Exploring';

  @override
  String get onboardingDescription2 =>
      'Understand sensors, components, and how IoT works through interactive materials and simulations.';

  @override
  String get onboardingTitle3 => 'Follow Your Learning Journey';

  @override
  String get onboardingDescription3 =>
      'Track your progress in each meeting and continue learning through the available stages.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingStart => 'Get Started';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get student => 'Student';

  @override
  String get teacher => 'Teacher';

  @override
  String get studentAccountInfo => 'Student account information';

  @override
  String get teacherAccountInfo => 'Teacher account information';

  @override
  String get fullName => 'Full Name';

  @override
  String get studentNumber => 'Student ID';

  @override
  String get teacherNumber => 'Teacher ID';

  @override
  String get studentClass => 'Class';

  @override
  String get schoolName => 'School Name';

  @override
  String get userRole => 'USER ROLE';

  @override
  String get accountRoleDescription => 'Account role in the application';

  @override
  String get studentAccessDescription =>
      'Access learning materials and activities';

  @override
  String get teacherAccessDescription =>
      'Access learning materials and grade recap';

  @override
  String get accountManagement => 'ACCOUNT MANAGEMENT';

  @override
  String get manageAccountDescription => 'Manage account data on this device';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountConfirmation => 'Delete Account?';

  @override
  String get cancel => 'Cancel';

  @override
  String get accountNotFound => 'Profile data not found.';

  @override
  String get deleteAccountFailed =>
      'Failed to delete account. Please try again.';

  @override
  String get studentProfile => 'STUDENT PROFILE';

  @override
  String get studentIdentity => 'STUDENT IDENTITY';

  @override
  String get registeredIdentityInfo => 'Registered identity information';

  @override
  String get deleteStudentDescription =>
      'Delete identity and learning progress';

  @override
  String get deleteStudentWarning =>
      'Your identity and all learning progress will be deleted from this device. You will need to register again to use the application.\n\nThis action cannot be undone.';

  @override
  String get teacherProfile => 'TEACHER PROFILE';

  @override
  String get teacherIdentity => 'TEACHER IDENTITY';

  @override
  String get deleteTeacherDescription => 'Delete identity and grade recap';

  @override
  String get deleteTeacherWarning =>
      'Your identity and all grade recaps will be deleted from this device. You will need to register again to use the application.\n\nThis action cannot be undone.';

  @override
  String get homeSubtitle => 'Learning activity overview';

  @override
  String welcomeGreeting(String name) {
    return 'Welcome, $name! 👋';
  }

  @override
  String get studentIdentityUnavailable => 'Student identity is not available.';

  @override
  String get welcomeMessage =>
      'Keep learning IoT today. Keep growing and trying new things!';

  @override
  String get learningProgress => 'Learning Progress';

  @override
  String get keepLearning => 'Keep your learning journey going!';

  @override
  String get completedLabel => 'completed';

  @override
  String get learningStagesProgress => 'Learning stages';

  @override
  String get startLearning => 'Start Learning';

  @override
  String get continueLearning => 'Continue Learning';

  @override
  String get viewLearningResults => 'View Learning Results';

  @override
  String get allLearningCompleted => 'All learning completed!';

  @override
  String get allMeetingsCompletedMessage =>
      'Great! You have completed all meetings.';

  @override
  String nextStageLabel(String stage) {
    return 'Next stage: $stage';
  }

  @override
  String get learningProgressNeedsReview =>
      'Learning progress needs to be checked';

  @override
  String get checkLearningProgress =>
      'Please check your learning progress before continuing.';

  @override
  String get checkProgressToContinue =>
      'Review your learning progress before continuing.';

  @override
  String get learningJourneyMap => 'Learning Journey Map';

  @override
  String get fourMeetingsDescription =>
      'Four meetings to master the Internet of Things.';

  @override
  String meetingLabel(int number, String title) {
    return 'MEETING $number · $title';
  }

  @override
  String get meetingCompleted => 'COMPLETED';

  @override
  String get meetingLocked => 'LOCKED';

  @override
  String get meetingInProgress => 'IN PROGRESS';

  @override
  String get meetingAvailable => 'Available';

  @override
  String stagesCompletedShort(int completed, int total) {
    return '$completed of $total stages completed';
  }

  @override
  String get passPreviousPostTest => 'Pass the previous meeting\'s post-test';

  @override
  String get recentLearningActivity => 'Recent Learning Activity';

  @override
  String get viewLearningProgress => 'View your learning progress.';

  @override
  String get allMeetingsCompletedTitle => 'All Meetings Completed! 🎉';

  @override
  String get viewAllResults => 'View All Results';

  @override
  String meetingProgressDescription(int completed, int total) {
    return 'Learning progress: $completed of $total stages completed.';
  }

  @override
  String get letsStartLearning => 'Let\'s Start Learning!';

  @override
  String get noLearningActivity =>
      'No learning activity yet. Start your first learning journey!';

  @override
  String previousMeetingCompleted(int number) {
    return 'The previous meeting is complete. Continue to Meeting $number!';
  }

  @override
  String get preTestScore => 'Pre-test Score';

  @override
  String get postTestScore => 'Post-test Score';

  @override
  String get viewResults => 'View Results';

  @override
  String get learningProgressCheckTitle => 'Check Learning Progress';

  @override
  String get stagePreTest => 'Pre-test';

  @override
  String get stageMaterial => 'Materials';

  @override
  String get stageVideo => 'Video';

  @override
  String get stagePostTest => 'Post-test';

  @override
  String get stageReflection => 'Reflection';

  @override
  String get stagePreview => 'Preview';

  @override
  String get learningObjectives => 'Learning Objectives';

  @override
  String get learningObjectivesUnavailable =>
      'Learning objectives for this meeting are not available yet.';

  @override
  String stagesCompletedCount(int completed, int total) {
    return '$completed of $total stages completed';
  }

  @override
  String get learningStages => 'Learning Stages';

  @override
  String stagePassedBestScore(int score) {
    return 'Passed • Best score: $score';
  }

  @override
  String get reviewMaterialAndVideo => 'Review the Materials and Video first';

  @override
  String attemptCount(int attempt, int total) {
    return 'Attempt $attempt of $total';
  }

  @override
  String bestScore(int score) {
    return 'Best score: $score';
  }

  @override
  String get completed => 'Completed';

  @override
  String get readyToLearn => 'Ready to learn';

  @override
  String get completePreviousStage => 'Complete the previous stage';

  @override
  String get completePreviousStageFirst =>
      'Please complete the previous stage first.';

  @override
  String get completePreviousPostTest =>
      'Pass the previous meeting\'s post-test to unlock this meeting.';

  @override
  String get completeMeetingOneForSimulation =>
      'Complete Meeting 1 to unlock Simulation.';

  @override
  String meetingNumber(int number) {
    return 'Meeting $number';
  }

  @override
  String get postTestPassedTitle => 'Post-test Passed!';

  @override
  String get postTestResultTitle => 'Post-test Result';

  @override
  String yourScore(int score) {
    return 'Your score: $score';
  }

  @override
  String congratulationsPassedPostTest(int score) {
    return 'Congratulations! You met the minimum passing score of $score and can continue to Reflection.';
  }

  @override
  String postTestFailedReviewRequired(int score) {
    return 'You did not reach the minimum passing score of $score. Please review the Materials and watch the Video before trying the Post-test again.';
  }

  @override
  String postTestFailedRetryAvailable(int score, int total) {
    return 'The minimum passing score is $score. You have one attempt remaining.';
  }

  @override
  String attemptNumber(int attempt, int total) {
    return 'Attempt: $attempt of $total';
  }

  @override
  String get later => 'Later';

  @override
  String get retryPostTest => 'Retry Post-test';

  @override
  String get continueButton => 'Continue';

  @override
  String get understood => 'Got it';

  @override
  String get teacherHomeSubtitle => 'Learning activity overview';

  @override
  String get teacherIdentityUnavailable => 'Teacher identity is not available.';

  @override
  String teacherWelcomeGreeting(String name) {
    return 'Welcome, $name! 👋';
  }

  @override
  String get teacherWelcomeMessage =>
      'Support students\' IoT learning through structured materials and consistent learning results.';

  @override
  String get learningCatalog => 'LEARNING CATALOG';

  @override
  String get viewStudentMaterials => 'View student materials';

  @override
  String get teacherMaterialsDescription =>
      'Review the objectives, videos, and simulations across four meetings.';

  @override
  String get learningResults => 'LEARNING RESULTS';

  @override
  String get openStudentRecap => 'Open student recap';

  @override
  String get teacherRecapDescription =>
      'Scan QR codes shared by students and organize their results in a recap table.';

  @override
  String get teacherMaterialsSubtitle => 'Explore IoT learning materials';

  @override
  String get teacherReference => 'TEACHER REFERENCE';

  @override
  String get materialCatalog => 'Learning Materials Catalog';

  @override
  String get teacherMaterialsIntro =>
      'Review the learning content students will access in each meeting.';

  @override
  String get meetingTopic => 'Introduction to the Internet of Things';

  @override
  String get meetingDescription =>
      'IoT concepts, how it works, and its applications.';

  @override
  String get meetingTopic1 => 'Introduction to the Internet of Things';

  @override
  String get meetingDescription1 =>
      'IoT concepts, how it works, and its applications.';

  @override
  String get meetingTopic2 => 'Microcontrollers & Sensors';

  @override
  String get meetingDescription2 => 'ESP32, actuators, and environmental data.';

  @override
  String get meetingTopic3 => 'IoT Protocols & Cloud';

  @override
  String get meetingDescription3 => 'MQTT, communication, and cloud services.';

  @override
  String get meetingTopic4 => 'IoT Integration and Projects';

  @override
  String get meetingDescription4 =>
      'Integrating components into an IoT system.';

  @override
  String get simulationCaseStudy => 'Simulation Case Studies';

  @override
  String get simulationCaseDescription =>
      'Explore scenarios and analyze IoT applications.';

  @override
  String get selectSimulationCase => 'Select a Case Study';

  @override
  String get recapEyebrow => 'STUDENT RESULTS RECAP';

  @override
  String get recapTitle => 'Student Learning Results';

  @override
  String get recapDescription =>
      'Scan student QR codes to automatically save learning results to the local database.';

  @override
  String get scannerTitle => 'QR Code Scanner';

  @override
  String get cameraNotActivated => 'Camera is not activated';

  @override
  String get cameraUnavailable => 'Camera unavailable';

  @override
  String get cameraInstruction =>
      'Point the camera at the student\'s results QR code.';

  @override
  String get scanQr => 'Start QR Scan';

  @override
  String get stopCamera => 'Stop Camera';

  @override
  String get cameraFrameInstruction =>
      'Make sure the entire QR code is visible inside the frame.';

  @override
  String get cameraPermissionTitle => 'Camera Permission Required';

  @override
  String get cameraPermissionDescription =>
      'The app needs camera permission to scan student QR codes. Please enable camera access through the app settings.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get flashTooltip => 'Flashlight';

  @override
  String get totalSavedRecaps => 'Total saved records';

  @override
  String get loading => 'Loading...';

  @override
  String dataCount(int count) {
    return '$count records';
  }

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get exportExcel => 'Export Excel';

  @override
  String get studentResultsHistory => 'Student results history';

  @override
  String get deleteAllRecaps => 'Delete all records';

  @override
  String get deleteStudentRecapTitle => 'Delete student record?';

  @override
  String deleteStudentRecapConfirmation(String name, String meeting) {
    return 'Are you sure you want to delete $name\'s data for meeting $meeting?';
  }

  @override
  String get delete => 'Delete';

  @override
  String get deleteAll => 'Delete all';

  @override
  String get noRecapData => 'No recap data yet';

  @override
  String get noRecapDataDescription =>
      'Start scanning student QR codes to save learning results to the database.';

  @override
  String get studentName => 'Name';

  @override
  String get school => 'School';

  @override
  String get meeting => 'Meeting';

  @override
  String get preTest => 'Pre-test';

  @override
  String get postTest => 'Post-test';

  @override
  String get nGain => 'N-Gain';

  @override
  String get category => 'Category';

  @override
  String get action => 'Action';

  @override
  String get deleteDataTooltip => 'Delete data';

  @override
  String get recapCsvShareTitle => 'Export Student Recap CSV';

  @override
  String get recapExcelShareTitle => 'Export Student Recap Excel';

  @override
  String get recapShareDescription => 'Student learning results';

  @override
  String get recapExcelShareDescription =>
      'Student learning results in Excel format';

  @override
  String get emptyRecapExport => 'There is no recap data to export yet.';

  @override
  String recapLoadFailed(String error) {
    return 'Failed to load recap: $error';
  }

  @override
  String get cameraPermissionDenied =>
      'Camera permission has not been granted. Allow camera access to scan QR codes.';

  @override
  String get cameraStartFailed => 'The camera could not be started.';

  @override
  String cameraOpenFailed(String error) {
    return 'Failed to open camera: $error';
  }

  @override
  String cameraStopFailed(String error) {
    return 'Failed to stop camera: $error';
  }

  @override
  String invalidQr(String error) {
    return 'Invalid QR code: $error';
  }

  @override
  String recapSaveFailed(String error) {
    return 'Failed to save data: $error';
  }

  @override
  String scanResumeFailed(String error) {
    return 'Failed to resume scanning: $error';
  }

  @override
  String recapAlreadyExists(String name, String meeting) {
    return 'Data for $name in $meeting already exists.';
  }

  @override
  String recapSaved(String name) {
    return 'Data for $name was saved successfully.';
  }

  @override
  String recapDeleted(String name) {
    return 'Data for $name was deleted successfully.';
  }

  @override
  String recapDeleteFailed(String error) {
    return 'Failed to delete data: $error';
  }

  @override
  String get recapIdNotFound => 'Record ID was not found.';

  @override
  String get allRecapsDeleted => 'All recap records were deleted successfully.';

  @override
  String allRecapsDeleteFailed(String error) {
    return 'Failed to delete recap records: $error';
  }

  @override
  String csvExportFailed(String error) {
    return 'CSV export failed: $error';
  }

  @override
  String excelExportFailed(String error) {
    return 'Excel export failed: $error';
  }

  @override
  String get excelCreationFailed => 'Failed to create the Excel file.';

  @override
  String get deleteAllRecapsTitle => 'Delete all recap records?';

  @override
  String get deleteAllRecapsConfirmation =>
      'All recap data in the local database will be permanently deleted.';

  @override
  String get recapTableId => 'ID';

  @override
  String get recapTableName => 'Name';

  @override
  String get recapTableNis => 'Student ID';

  @override
  String get recapTableClass => 'Class';

  @override
  String get recapTableSchool => 'School';

  @override
  String get recapTableMeeting => 'Meeting';

  @override
  String get recapTablePreTest => 'Pre-test';

  @override
  String get recapTablePostTest => 'Post-test';

  @override
  String get recapTableBestPostTest => 'Best Post-test';

  @override
  String get recapTableNGain => 'N-Gain';

  @override
  String get recapTableNGainCategory => 'N-Gain Category';

  @override
  String get recapTableScannedAt => 'Scan Time';

  @override
  String flashToggleFailed(String error) {
    return 'Failed to activate flashlight: $error';
  }

  @override
  String get refreshData => 'Refresh data';

  @override
  String get roleSelectionTitle => 'Select Role';

  @override
  String get roleSelectionSubtitle => 'Continue as Teacher or Student';

  @override
  String get welcomeTitle => 'Welcome!';

  @override
  String get roleSelectionDescription =>
      'Choose your role to continue to ConnectED IoT.';

  @override
  String get studentRole => 'Student';

  @override
  String get studentRoleDescription =>
      'Learn materials, take tests, and track your learning progress.';

  @override
  String get teacherRole => 'Teacher';

  @override
  String get teacherRoleDescription =>
      'Access learning materials and student performance recaps.';

  @override
  String get studentIdentityTitle => 'Student Identity';

  @override
  String get teacherIdentityTitle => 'Teacher Identity';

  @override
  String get getToKnowYou => 'Let\'s get to know you!';

  @override
  String get completeYourProfile => 'Complete your profile';

  @override
  String get studentIdentityDescription =>
      'Fill in your identity to save your learning progress on this device.';

  @override
  String get teacherIdentityDescription =>
      'Fill in your identity to save your progress on this device.';

  @override
  String get enterFullName => 'Enter your full name';

  @override
  String get nis => 'Student ID';

  @override
  String get enterNis => 'Enter your student ID';

  @override
  String get classLabel => 'Class';

  @override
  String get classExample => 'Example: XI RPL 1';

  @override
  String get enterSchoolName => 'Enter your school name';

  @override
  String get nipIdentity => 'Teacher ID';

  @override
  String get enterNip => 'Enter your teacher ID';

  @override
  String fieldRequired(String field) {
    return '$field is required';
  }

  @override
  String get profileSaveContinue => 'Save and Continue';

  @override
  String get profileSaveFailed => 'Failed to save profile. Please try again.';

  @override
  String get resultsTitle => 'Results';

  @override
  String get resultsSubtitle => 'Learning summary and achievements';

  @override
  String get scoreComparison => 'Score Comparison';

  @override
  String get scoreComparisonDescription =>
      'Comparison of the first Pre-test and Post-test scores in each meeting.';

  @override
  String get progressLabel => 'Progress';

  @override
  String completedStages(int completed, int total) {
    return '$completed of $total stages completed';
  }

  @override
  String get shareResult => 'Share Results';

  @override
  String get firstPostTest => 'First Post-test';

  @override
  String get bestPostTest => 'Best Post-test';

  @override
  String get notAvailable => 'Not available';

  @override
  String get passStatus => 'Passing Status';

  @override
  String get passed => 'Passed';

  @override
  String get notPassed => 'Not passed';

  @override
  String get nGainUnavailableIncomplete =>
      'N-Gain is unavailable because the test scores are incomplete.';

  @override
  String get invalidTestScore => 'Invalid test score.';

  @override
  String get maximumScoreAchieved =>
      'You achieved the maximum score in this meeting.';

  @override
  String get scoreDecreased => 'Your score decreased compared to the Pre-test.';

  @override
  String get preTestMaximum =>
      'Your Pre-test has already reached the maximum score.';

  @override
  String get scoreNotImproved => 'Your score has not improved.';

  @override
  String get nGainUnavailable => 'N-Gain is unavailable.';

  @override
  String get nGainHigh => 'Improvement category: High';

  @override
  String get nGainMedium => 'Improvement category: Moderate';

  @override
  String get nGainLow => 'Improvement category: Low';

  @override
  String get completeStagesBeforeSharing =>
      'Complete all learning stages before sharing your results.';

  @override
  String get studentProfileUnavailable =>
      'Student profile data is unavailable. Please complete your profile.';

  @override
  String meetingQrTitle(int number) {
    return 'Meeting $number QR Code';
  }

  @override
  String get showQrToTeacher => 'Show this QR Code to your teacher';

  @override
  String get closeButton => 'Close';

  @override
  String postTestPassedSubtitle(int score) {
    return 'Passed • Best score: $score';
  }

  @override
  String get postTestRequiresReview => 'Review the Materials and Video first';

  @override
  String postTestAttemptSubtitle(int attempt, int total, int score) {
    return 'Attempt $attempt of $total • Best score: $score';
  }

  @override
  String get stageCompleted => 'Completed';

  @override
  String get stageReady => 'Ready to learn';

  @override
  String postTestPassedMessage(int score) {
    return 'Congratulations! You have met the minimum score of $score and can continue to Reflection.';
  }

  @override
  String postTestReviewMessage(int score) {
    return 'You have not reached the minimum score of $score. Please review the Materials and watch the Video before trying the Post-test again.';
  }

  @override
  String postTestRetryMessage(int score) {
    return 'The minimum passing score is $score. You still have one attempt remaining.';
  }

  @override
  String postTestAttemptNumber(int attempt, int total) {
    return 'Attempt: $attempt of $total';
  }

  @override
  String get laterButton => 'Later';

  @override
  String get understoodButton => 'I Understand';

  @override
  String get meetingTitle1 => 'Introduction to IoT';

  @override
  String get meetingTitle2 => 'Components and Sensors';

  @override
  String get meetingTitle3 => 'Connectivity and Communication';

  @override
  String get meetingTitle4 => 'IoT Final Project';

  @override
  String get simulationTitle => 'Simulation';

  @override
  String get simulationSubtitle => 'IoT Practice and Exploration';

  @override
  String get simulationLockedTitle => 'Simulation Locked';

  @override
  String get simulationLockedDescription =>
      'Complete all 6 learning stages in Meeting 1 to unlock the IoT simulation catalog.';

  @override
  String stagesCompleted(int completed, int total) {
    return '$completed of $total stages completed';
  }

  @override
  String get stagesToComplete => 'Stages to complete:';

  @override
  String get simulationPracticeLabel => 'IoT PRACTICE';

  @override
  String get simulationCatalogTitle => 'Case Study Catalog';

  @override
  String get simulationCatalogDescription =>
      'Choose an available case study from any meeting, read the instructions, and then practice in Wokwi.';

  @override
  String get simulationEmpty => 'No case studies are available yet.';

  @override
  String get simulationPracticePlatform => 'ESP32 Practice · Wokwi';

  @override
  String get openCaseButton => 'Open Case Study';

  @override
  String caseDetailTitle(int number) {
    return 'Case Study • Meeting $number';
  }

  @override
  String get caseAndTarget => 'Case Study and Objectives';

  @override
  String get caseSituation => 'Situation';

  @override
  String get yourTask => 'Your Tasks';

  @override
  String get targetResult => 'Expected Result';

  @override
  String get solutionGuide => 'Solution Guide';

  @override
  String get guideUnavailable => 'Instructions are not available yet.';

  @override
  String get codeReference => 'Code Reference';

  @override
  String get codeReferenceDescription =>
      'Try writing the program yourself first, then use the following code as a reference.';

  @override
  String get wokwiPractice => 'Practice in Wokwi';

  @override
  String get wokwiDescription =>
      'Open the ESP32 project in Wokwi, follow the instructions, and run the simulation to test the result.';

  @override
  String get openWokwiButton => 'Open Wokwi ESP32';

  @override
  String get simulationTargetReminder =>
      'Make sure the simulation result matches the case study objectives.';

  @override
  String get invalidWokwiLink => 'The Wokwi link is invalid.';

  @override
  String get wokwiUnavailable => 'Wokwi could not be opened.';

  @override
  String get wokwiOpenError => 'An error occurred while opening Wokwi.';

  @override
  String get materialsTitle => 'Materials';

  @override
  String get materialsSubtitle => 'Explore IoT learning materials';

  @override
  String get learningCatalogLabel => 'LEARNING CATALOG';

  @override
  String get iotMaterialsTitle => 'IoT Materials';

  @override
  String get materialsDescription =>
      'Study the four meetings in sequence. The next meeting unlocks after you pass the post-test.';

  @override
  String get meetingCount => '4 meetings';

  @override
  String get learningStepCount => '24 learning steps';

  @override
  String get meetingUnlocked => 'UNLOCKED';

  @override
  String learningStepsProgress(int completed, int total) {
    return '$completed/$total steps';
  }

  @override
  String get previousPostTestRequired =>
      'Pass the previous meeting\'s post-test to unlock these materials.';

  @override
  String get materialsMeeting1Title => 'Introduction to the Internet of Things';

  @override
  String get materialsMeeting1Description =>
      'IoT concepts, how it works, and its applications.';

  @override
  String get materialsMeeting2Title => 'Microcontrollers & Sensors';

  @override
  String get materialsMeeting2Description =>
      'ESP32, actuators, and environmental data.';

  @override
  String get materialsMeeting3Title => 'IoT Protocols & Cloud';

  @override
  String get materialsMeeting3Description =>
      'MQTT, communication, and cloud services.';

  @override
  String get materialsMeeting4Title => 'IoT Integration and Project';

  @override
  String get materialsMeeting4Description =>
      'Integrating components into an IoT system.';

  @override
  String learningVideoMeetingTitle(int number) {
    return 'Meeting $number Video';
  }

  @override
  String learningVideoSubtitle(int number) {
    return 'Meeting $number Learning Video';
  }

  @override
  String get learningVideoUnavailable => 'Video is not available yet';

  @override
  String get learningVideoFinished => 'Video playback completed.';

  @override
  String get learningVideoWatchReminder =>
      'Watch the video until the end to unlock the next stage.';

  @override
  String get continueToPostTest => 'Continue to Post-test';

  @override
  String get postTestTitle => 'Post-test';

  @override
  String postTestMeetingTitle(int number) {
    return 'Meeting $number Post-test';
  }

  @override
  String get postTestUnavailable =>
      'Post-test questions are not available yet.';

  @override
  String get selectAnswerFirst => 'Please select an answer first.';

  @override
  String questionProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get finishButton => 'Finish';

  @override
  String get nextQuestionButton => 'Next Question';

  @override
  String get preTestTitle => 'Pre-test';

  @override
  String preTestMeetingTitle(int number) {
    return 'Pre-test - Meeting $number';
  }

  @override
  String get preTestUnavailable => 'Pre-test questions are not available yet.';

  @override
  String get preTestProgress => 'Pre-test';

  @override
  String get preTestFinishButton => 'Finish  →';

  @override
  String get preTestNextButton => 'Next question  →';

  @override
  String get previewPageTitle => 'Learning Preview';

  @override
  String get previewUnavailable => 'Learning preview is not available yet.';

  @override
  String get previewNextMaterial => 'Next Learning Material';

  @override
  String get previewCaseStudy => 'Case Study';

  @override
  String get previewLearningObjectives => 'Learning Objectives';

  @override
  String get previewExpectedResult => 'Expected Results';

  @override
  String get previewReadyToPractice => 'Ready to practice?';

  @override
  String previewOpenSimulation(int number) {
    return 'Open Meeting $number Simulation';
  }

  @override
  String get finalProjectTitle => 'Final Project';

  @override
  String get finalProjectDescription => 'Project Description';

  @override
  String get finalProjectDescriptionBody =>
      'Create a temperature and humidity monitoring system simulation using an ESP32 and DHT22 sensor in Wokwi. Send the data to ThingSpeak, then review the results through the dashboard and charts.';

  @override
  String get finalProjectInstructions => 'Instructions';

  @override
  String get finalProjectInstructionsBody =>
      'Check each criterion after verifying that it has been fulfilled. This checklist is a self-assessment, not an automatic evaluation.';

  @override
  String get finalProjectChecklist => 'Final Project Checklist';

  @override
  String get finalProjectProgress => 'Project Progress';

  @override
  String finalProjectProgressCount(int completed, int total) {
    return '$completed of $total';
  }

  @override
  String get finalProjectLoadError =>
      'Failed to load the final project checklist.';

  @override
  String get finalProjectSaveError =>
      'Failed to save the checklist. Please try again.';

  @override
  String get finalProjectReadyToTest => 'Ready to test your project?';

  @override
  String get finalProjectSimulationDescription =>
      'Open the Meeting 4 simulation to work on your final project and test the monitoring system.';

  @override
  String get reflectionTitle => 'Learning Reflection';

  @override
  String get postTestDiscussion => 'Post-test Discussion';

  @override
  String get reflectionInstruction =>
      'Review the answers and explanations below to strengthen your understanding.';

  @override
  String get yourAnswerResult => 'Your Results';

  @override
  String correctAnswerCount(int correct, int total) {
    return '$correct of $total questions correct';
  }

  @override
  String get unanswered => 'Your answer: Not answered';

  @override
  String yourAnswer(Object answer) {
    return 'Your answer: $answer';
  }

  @override
  String get correct => 'Correct';

  @override
  String get incorrect => 'Incorrect';

  @override
  String get answerExplanation => 'Answer Explanation';

  @override
  String get explanationUnavailable =>
      'The explanation for this question is not available yet.';

  @override
  String get reflectionSummary => 'Learning Summary';

  @override
  String materialMeetingTitle(int number) {
    return 'Meeting $number Materials';
  }

  @override
  String materialStepProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get exitButton => 'Exit';

  @override
  String get previousButton => 'Previous';

  @override
  String get nextButton => 'Next';

  @override
  String get completeMaterialButton => 'Complete Materials';

  @override
  String get checkAnswerButton => 'Check Answer';

  @override
  String get answerCorrect => 'Correct answer.';

  @override
  String get answerNotQuite => 'Not quite right.';

  @override
  String get reviewExplanationReminder =>
      'Review the explanation before continuing.';

  @override
  String get materialUnavailableTitle => 'Materials not available yet';

  @override
  String materialUnavailableDescription(int number) {
    return 'Meeting $number materials are being prepared. Meeting 1 materials are already available on this page.';
  }

  @override
  String get imageUnavailable =>
      'Image not found. Check the assets folder and pubspec.yaml.';

  @override
  String get reflectionUnavailable =>
      'The summary for this meeting is not available yet.';
}
