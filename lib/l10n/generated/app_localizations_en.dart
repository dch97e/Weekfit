// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'WeekFit';

  @override
  String get welcomeTitle => 'Your week starts here';

  @override
  String get welcomeSubtitle =>
      'AI-powered personalized workout plans. No fuss.';

  @override
  String get welcomeGetStarted => 'Get started';

  @override
  String get welcomeAlreadyHaveAccount => 'I already have an account';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerName => 'Name';

  @override
  String get registerEmail => 'Email';

  @override
  String get registerPassword => 'Password';

  @override
  String get registerButton => 'Sign up';

  @override
  String get registerHaveAccount => 'Already have an account?';

  @override
  String get registerLogin => 'Log in';

  @override
  String get loginTitle => 'Log in';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginButton => 'Log in';

  @override
  String get loginNoAccount => 'Don\'t have an account?';

  @override
  String get loginRegister => 'Sign up';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String onboardingStepOf(int current, int total) {
    return '$current of $total';
  }

  @override
  String get onboardingGoalTitle => 'What\'s your goal?';

  @override
  String get onboardingGoalSub => 'This helps us tailor your plan.';

  @override
  String get onboardingGoalFit => 'Get in shape';

  @override
  String get onboardingGoalStrength => 'Build strength';

  @override
  String get onboardingGoalWeight => 'Lose weight';

  @override
  String get onboardingGoalEnergy => 'Feel more energized';

  @override
  String get onboardingDaysTitle => 'How many days per week?';

  @override
  String get onboardingDaysSub =>
      'Be realistic. Fewer but consistent is better.';

  @override
  String get onboardingLevelTitle => 'What\'s your level?';

  @override
  String get onboardingLevelSub => 'No judgment. We start where you are.';

  @override
  String get onboardingLevelBeginner => 'Just starting';

  @override
  String get onboardingLevelIntermediate => 'I\'ve trained before';

  @override
  String get onboardingLevelAdvanced => 'I train regularly';

  @override
  String get onboardingEquipmentTitle => 'What do you have available?';

  @override
  String get onboardingEquipmentSub => 'We\'ll adapt workouts to your gear.';

  @override
  String get onboardingEquipmentBodyweight => 'Just my body';

  @override
  String get onboardingEquipmentDumbbells => 'Dumbbells or bands';

  @override
  String get onboardingEquipmentGym => 'Full gym';

  @override
  String get onboardingTimeTitle => 'How long per session?';

  @override
  String get onboardingTimeSub => 'You can change this later.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingCreatePlan => 'Create my plan';

  @override
  String get loadingTitle => 'Preparing your week…';

  @override
  String get loadingMsg1 => 'Small steps, big changes';

  @override
  String get loadingMsg2 => 'The important thing is to start';

  @override
  String get loadingMsg3 => 'Your best self, week by week';

  @override
  String get loadingMsg4 => 'No rush, no stop';

  @override
  String get loadingMsg5 => 'One day at a time';

  @override
  String get homeTitle => 'Your week';

  @override
  String homeWeekLabel(int number) {
    return 'Week $number';
  }

  @override
  String homeProgressLabel(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get homeSessions => 'Sessions';

  @override
  String get homeAiNote => 'AI will adjust next week based on how you feel.';

  @override
  String get tabPlan => 'Plan';

  @override
  String get tabToday => 'Today';

  @override
  String get tabProgress => 'Progress';

  @override
  String get tabYou => 'You';

  @override
  String get sessionStart => 'Start session';

  @override
  String get sessionExercises => 'Exercises';

  @override
  String sessionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String sessionRest(String time) {
    return 'rest $time';
  }

  @override
  String sessionMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sessionInProgressTitle => 'In progress';

  @override
  String get sessionInProgressNext => 'Next';

  @override
  String get sessionInProgressFinish => 'Finish session';

  @override
  String get sessionInProgressRest => 'Rest';

  @override
  String sessionInProgressExOf(int current, int total) {
    return 'Exercise $current of $total';
  }

  @override
  String get feedbackDone => 'Done!';

  @override
  String feedbackDuration(int minutes) {
    return '$minutes min · Good job';
  }

  @override
  String get feedbackTitle => 'How did it go?';

  @override
  String get feedbackSub => 'AI uses this to adjust your next week.';

  @override
  String get feedbackEasy => 'Easy';

  @override
  String get feedbackEasySub => 'Too light';

  @override
  String get feedbackRight => 'Just right';

  @override
  String get feedbackRightSub => 'Perfect';

  @override
  String get feedbackHard => 'Too much';

  @override
  String get feedbackHardSub => 'Too intense';

  @override
  String get feedbackSubmit => 'Save feedback';

  @override
  String get dayMon => 'M';

  @override
  String get dayTue => 'T';

  @override
  String get dayWed => 'W';

  @override
  String get dayThu => 'T';

  @override
  String get dayFri => 'F';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'S';

  @override
  String get chipToday => 'Today';

  @override
  String get todayTitle => 'Today';

  @override
  String get todayReadyTitle => 'Today\'s session';

  @override
  String get todayReadySubtitle => 'Ready to start?';

  @override
  String get todayRestTitle => 'Rest day';

  @override
  String get todayRestSubtitle => 'Your body recovers. We\'re back tomorrow.';

  @override
  String get todayAllDoneTitle => 'All done!';

  @override
  String get todayAllDoneSubtitle =>
      'You\'ve completed all sessions this week.';

  @override
  String get progressTitle => 'Progress';

  @override
  String get progressWeeklySummary => 'Weekly summary';

  @override
  String progressCompleted(int count) {
    return '$count sessions completed';
  }

  @override
  String progressRemaining(int count) {
    return '$count sessions remaining';
  }

  @override
  String progressCalories(int count) {
    return '$count kcal estimated';
  }

  @override
  String progressMinutes(int count) {
    return '$count min trained';
  }

  @override
  String get progressKeepGoing => 'Keep going, every session counts.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileSpanish => 'Español';

  @override
  String get profileEnglish => 'English';

  @override
  String get profileLogout => 'Log out';

  @override
  String get profileVersion => 'WeekFit v1.0';

  @override
  String get errorGeneric => 'Something went wrong. Try again.';

  @override
  String get validationRequired => 'Required field';

  @override
  String get validationEmail => 'Invalid email';

  @override
  String get validationPasswordShort => 'Minimum 6 characters';
}
