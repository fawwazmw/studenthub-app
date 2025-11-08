import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// AppLocalizations class untuk mengelola translations
class AppLocalizations {
  final Locale locale;
  late Map<String, dynamic> _localizedStrings;

  AppLocalizations(this.locale);

  /// Mendapatkan instance AppLocalizations dari context
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  /// Load file JSON translation berdasarkan locale
  Future<void> load() async {
    String jsonString = await rootBundle.loadString('lib/l10n/app_${locale.languageCode}.json');
    Map<String, dynamic> jsonMap = json.decode(jsonString);
    _localizedStrings = jsonMap;
  }

  /// Helper method untuk mengakses nested strings dengan dot notation
  /// Contoh: translate('auth.login') atau translate('common.ok')
  String translate(String key) {
    List<String> keys = key.split('.');
    dynamic value = _localizedStrings;

    for (String k in keys) {
      if (value is Map && value.containsKey(k)) {
        value = value[k];
      } else {
        return key; // Return key if not found
      }
    }

    return value.toString();
  }

  // App Name
  String get appName => _localizedStrings['appName'] ?? 'StudentHub';

  // ========== Common Strings ==========
  String get commonOk => translate('common.ok');
  String get commonCancel => translate('common.cancel');
  String get commonSave => translate('common.save');
  String get commonDelete => translate('common.delete');
  String get commonEdit => translate('common.edit');
  String get commonAdd => translate('common.add');
  String get commonDone => translate('common.done');
  String get commonBack => translate('common.back');
  String get commonNext => translate('common.next');
  String get commonSkip => translate('common.skip');
  String get commonLoading => translate('common.loading');
  String get commonError => translate('common.error');
  String get commonSuccess => translate('common.success');
  String get commonRetry => translate('common.retry');
  String get commonClose => translate('common.close');
  String get commonSearch => translate('common.search');
  String get commonFilter => translate('common.filter');
  String get commonSort => translate('common.sort');
  String get commonYes => translate('common.yes');
  String get commonNo => translate('common.no');

  // ========== Auth Strings ==========
  String get authLogin => translate('auth.login');
  String get authRegister => translate('auth.register');
  String get authLogout => translate('auth.logout');
  String get authEmail => translate('auth.email');
  String get authPassword => translate('auth.password');
  String get authName => translate('auth.name');
  String get authConfirmPassword => translate('auth.confirmPassword');
  String get authForgotPassword => translate('auth.forgotPassword');
  String get authDontHaveAccount => translate('auth.dontHaveAccount');
  String get authAlreadyHaveAccount => translate('auth.alreadyHaveAccount');
  String get authSignUp => translate('auth.signUp');
  String get authSignIn => translate('auth.signIn');
  String get authWelcomeBack => translate('auth.welcomeBack');
  String get authCreateAccount => translate('auth.createAccount');
  String get authEnterEmail => translate('auth.enterEmail');
  String get authEnterPassword => translate('auth.enterPassword');
  String get authEnterName => translate('auth.enterName');
  String get authLoginSuccess => translate('auth.loginSuccess');
  String get authRegisterSuccess => translate('auth.registerSuccess');
  String get authLogoutConfirm => translate('auth.logoutConfirm');
  String get authLogoutSuccess => translate('auth.logoutSuccess');

  // ========== Dashboard Strings ==========
  String get dashboardTitle => translate('dashboard.title');
  String get dashboardWelcomeMessage => translate('dashboard.welcomeMessage');
  String get dashboardQuickStats => translate('dashboard.quickStats');
  String get dashboardRecentActivity => translate('dashboard.recentActivity');
  String get dashboardTodayTasks => translate('dashboard.todayTasks');
  String get dashboardUpcomingDeadlines => translate('dashboard.upcomingDeadlines');
  String get dashboardMoodTracker => translate('dashboard.moodTracker');
  String get dashboardTotalNotes => translate('dashboard.totalNotes');
  String get dashboardCompletedTasks => translate('dashboard.completedTasks');
  String get dashboardCurrentStreak => translate('dashboard.currentStreak');
  String get dashboardTotalPoints => translate('dashboard.totalPoints');

  // ========== Notes Strings ==========
  String get notesTitle => translate('notes.title');
  String get notesCreateNote => translate('notes.createNote');
  String get notesEditNote => translate('notes.editNote');
  String get notesDeleteNote => translate('notes.deleteNote');
  String get notesNoNotes => translate('notes.noNotes');
  String get notesNoteTitle => translate('notes.noteTitle');
  String get notesNoteContent => translate('notes.noteContent');
  String get notesCreatedAt => translate('notes.createdAt');
  String get notesUpdatedAt => translate('notes.updatedAt');
  String get notesDeleteConfirm => translate('notes.deleteConfirm');
  String get notesNoteDeleted => translate('notes.noteDeleted');
  String get notesNoteSaved => translate('notes.noteSaved');

  // ========== Tasks Strings ==========
  String get tasksTitle => translate('tasks.title');
  String get tasksCreateTask => translate('tasks.createTask');
  String get tasksEditTask => translate('tasks.editTask');
  String get tasksDeleteTask => translate('tasks.deleteTask');
  String get tasksNoTasks => translate('tasks.noTasks');
  String get tasksTaskTitle => translate('tasks.taskTitle');
  String get tasksTaskDescription => translate('tasks.taskDescription');
  String get tasksDueDate => translate('tasks.dueDate');
  String get tasksPriority => translate('tasks.priority');
  String get tasksStatus => translate('tasks.status');
  String get tasksCompleted => translate('tasks.completed');
  String get tasksPending => translate('tasks.pending');
  String get tasksInProgress => translate('tasks.inProgress');
  String get tasksHigh => translate('tasks.high');
  String get tasksMedium => translate('tasks.medium');
  String get tasksLow => translate('tasks.low');
  String get tasksMarkComplete => translate('tasks.markComplete');
  String get tasksMarkIncomplete => translate('tasks.markIncomplete');
  String get tasksDeleteConfirm => translate('tasks.deleteConfirm');
  String get tasksTaskDeleted => translate('tasks.taskDeleted');
  String get tasksTaskSaved => translate('tasks.taskSaved');
  String get tasksTaskCompleted => translate('tasks.taskCompleted');

  // ========== Wellbeing Strings ==========
  String get wellbeingTitle => translate('wellbeing.title');
  String get wellbeingHowAreYouFeeling => translate('wellbeing.howAreYouFeeling');
  String get wellbeingLogMood => translate('wellbeing.logMood');
  String get wellbeingMoodHistory => translate('wellbeing.moodHistory');
  String get wellbeingSelectMood => translate('wellbeing.selectMood');
  String get wellbeingAddNote => translate('wellbeing.addNote');
  String get wellbeingMoodLogged => translate('wellbeing.moodLogged');
  String get wellbeingNoEntries => translate('wellbeing.noEntries');
  String get wellbeingCheckInStreak => translate('wellbeing.checkInStreak');
  String get wellbeingTotalCheckIns => translate('wellbeing.totalCheckIns');
  String get wellbeingMoodTrends => translate('wellbeing.moodTrends');
  String get wellbeingVeryHappy => translate('wellbeing.veryHappy');
  String get wellbeingHappy => translate('wellbeing.happy');
  String get wellbeingNeutral => translate('wellbeing.neutral');
  String get wellbeingSad => translate('wellbeing.sad');
  String get wellbeingVerySad => translate('wellbeing.verySad');

  // ========== Profile Strings ==========
  String get profileTitle => translate('profile.title');
  String get profileEditProfile => translate('profile.editProfile');
  String get profileUpdateProfile => translate('profile.updateProfile');
  String get profilePersonalInfo => translate('profile.personalInfo');
  String get profileAccountSettings => translate('profile.accountSettings');
  String get profileSettings => translate('profile.settings');
  String get profileAbout => translate('profile.about');
  String get profileFullName => translate('profile.fullName');
  String get profileEmail => translate('profile.email');
  String get profileAvatar => translate('profile.avatar');
  String get profileChangeAvatar => translate('profile.changeAvatar');
  String get profileChoosePhotoSource => translate('profile.choosePhotoSource');
  String get profileCamera => translate('profile.camera');
  String get profileGallery => translate('profile.gallery');
  String get profileTakeNewPhoto => translate('profile.takeNewPhoto');
  String get profileChooseFromGallery => translate('profile.chooseFromGallery');
  String get profileAvatarUpdated => translate('profile.avatarUpdated');
  String get profileProfileUpdated => translate('profile.profileUpdated');
  String get profileUpdatingProfile => translate('profile.updatingProfile');
  String get profileNotifications => translate('profile.notifications');
  String get profileNotificationSettings => translate('profile.notificationSettings');
  String get profileLanguage => translate('profile.language');
  String get profileLanguageSettings => translate('profile.languageSettings');
  String get profileTheme => translate('profile.theme');
  String get profileThemeSettings => translate('profile.themeSettings');
  String get profileChooseTheme => translate('profile.chooseTheme');
  String get profileFollowSystem => translate('profile.followSystem');
  String get profileFollowSystemDesc => translate('profile.followSystemDesc');
  String get profileDarkMode => translate('profile.darkMode');
  String get profileDarkModeDesc => translate('profile.darkModeDesc');
  String get profileLightMode => translate('profile.lightMode');
  String get profileLightModeDesc => translate('profile.lightModeDesc');
  String get profileThemeUpdated => translate('profile.themeUpdated');
  String get profileLanguageUpdated => translate('profile.languageUpdated');
  String get profileAppVersion => translate('profile.appVersion');
  String get profileHelpSupport => translate('profile.helpSupport');
  String get profileHelpSupportDesc => translate('profile.helpSupportDesc');
  String get profilePrivacyPolicy => translate('profile.privacyPolicy');
  String get profilePrivacyPolicyDesc => translate('profile.privacyPolicyDesc');
  String get profileMadeWithLove => translate('profile.madeWithLove');
  String get profileStudentEdition => translate('profile.studentEdition');
  String get profilePoints => translate('profile.points');
  String get profileStreak => translate('profile.streak');
  String get profileDays => translate('profile.days');
  String get profileCheckIns => translate('profile.checkIns');

  // ========== Error Strings ==========
  String get errorsGeneric => translate('errors.generic');
  String get errorsNetwork => translate('errors.network');
  String get errorsTimeout => translate('errors.timeout');
  String get errorsUnauthorized => translate('errors.unauthorized');
  String get errorsNotFound => translate('errors.notFound');
  String get errorsServerError => translate('errors.serverError');
  String get errorsValidation => translate('errors.validation');
  String get errorsEmailInvalid => translate('errors.emailInvalid');
  String get errorsPasswordTooShort => translate('errors.passwordTooShort');
  String get errorsPasswordMismatch => translate('errors.passwordMismatch');
  String get errorsNameRequired => translate('errors.nameRequired');
  String get errorsNameTooShort => translate('errors.nameTooShort');
  String get errorsEmailRequired => translate('errors.emailRequired');
  String get errorsPasswordRequired => translate('errors.passwordRequired');
  String get errorsFieldRequired => translate('errors.fieldRequired');
  String get errorsUploadFailed => translate('errors.uploadFailed');
  String get errorsPickingImageFailed => translate('errors.pickingImageFailed');

  // ========== Message Strings ==========
  String get messagesComingSoon => translate('messages.comingSoon');
  String get messagesNoData => translate('messages.noData');
  String get messagesEmptyList => translate('messages.emptyList');
  String get messagesPullToRefresh => translate('messages.pullToRefresh');
  String get messagesReleaseToRefresh => translate('messages.releaseToRefresh');
  String get messagesRefreshing => translate('messages.refreshing');
}

/// Delegate untuk AppLocalizations
class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    // Support English dan Indonesia
    return ['en', 'id'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    AppLocalizations localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
