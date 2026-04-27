import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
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
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S? of(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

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
    Locale('es'),
  ];

  /// No description provided for @appName.
  ///
  /// In es, this message translates to:
  /// **'WeekFit'**
  String get appName;

  /// No description provided for @welcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu semana empieza aquí'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Planes de entrenamiento personalizados con IA. Sin complicaciones.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeGetStarted.
  ///
  /// In es, this message translates to:
  /// **'Empezar'**
  String get welcomeGetStarted;

  /// No description provided for @welcomeAlreadyHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'Ya tengo cuenta'**
  String get welcomeAlreadyHaveAccount;

  /// No description provided for @registerTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get registerTitle;

  /// No description provided for @registerName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get registerName;

  /// No description provided for @registerEmail.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get registerEmail;

  /// No description provided for @registerPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get registerPassword;

  /// No description provided for @registerButton.
  ///
  /// In es, this message translates to:
  /// **'Registrarme'**
  String get registerButton;

  /// No description provided for @registerHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta?'**
  String get registerHaveAccount;

  /// No description provided for @registerLogin.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión'**
  String get registerLogin;

  /// No description provided for @loginTitle.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get loginTitle;

  /// No description provided for @loginEmail.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get loginEmail;

  /// No description provided for @loginPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get loginPassword;

  /// No description provided for @loginButton.
  ///
  /// In es, this message translates to:
  /// **'Entrar'**
  String get loginButton;

  /// No description provided for @loginNoAccount.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta?'**
  String get loginNoAccount;

  /// No description provided for @loginRegister.
  ///
  /// In es, this message translates to:
  /// **'Regístrate'**
  String get loginRegister;

  /// No description provided for @loginForgotPassword.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get loginForgotPassword;

  /// No description provided for @onboardingStepOf.
  ///
  /// In es, this message translates to:
  /// **'{current} de {total}'**
  String onboardingStepOf(int current, int total);

  /// No description provided for @onboardingGoalTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuál es tu objetivo?'**
  String get onboardingGoalTitle;

  /// No description provided for @onboardingGoalSub.
  ///
  /// In es, this message translates to:
  /// **'Esto nos ayuda a ajustar el plan.'**
  String get onboardingGoalSub;

  /// No description provided for @onboardingGoalFit.
  ///
  /// In es, this message translates to:
  /// **'Ponerme en forma'**
  String get onboardingGoalFit;

  /// No description provided for @onboardingGoalStrength.
  ///
  /// In es, this message translates to:
  /// **'Ganar fuerza'**
  String get onboardingGoalStrength;

  /// No description provided for @onboardingGoalWeight.
  ///
  /// In es, this message translates to:
  /// **'Perder peso'**
  String get onboardingGoalWeight;

  /// No description provided for @onboardingGoalEnergy.
  ///
  /// In es, this message translates to:
  /// **'Sentirme con más energía'**
  String get onboardingGoalEnergy;

  /// No description provided for @onboardingDaysTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuántos días por semana?'**
  String get onboardingDaysTitle;

  /// No description provided for @onboardingDaysSub.
  ///
  /// In es, this message translates to:
  /// **'Sé realista. Mejor pocos y constantes.'**
  String get onboardingDaysSub;

  /// No description provided for @onboardingLevelTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuál es tu nivel?'**
  String get onboardingLevelTitle;

  /// No description provided for @onboardingLevelSub.
  ///
  /// In es, this message translates to:
  /// **'Sin juicio. Empezamos donde estás.'**
  String get onboardingLevelSub;

  /// No description provided for @onboardingLevelBeginner.
  ///
  /// In es, this message translates to:
  /// **'Estoy empezando'**
  String get onboardingLevelBeginner;

  /// No description provided for @onboardingLevelIntermediate.
  ///
  /// In es, this message translates to:
  /// **'He entrenado antes'**
  String get onboardingLevelIntermediate;

  /// No description provided for @onboardingLevelAdvanced.
  ///
  /// In es, this message translates to:
  /// **'Entreno regularmente'**
  String get onboardingLevelAdvanced;

  /// No description provided for @onboardingEquipmentTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué tienes a mano?'**
  String get onboardingEquipmentTitle;

  /// No description provided for @onboardingEquipmentSub.
  ///
  /// In es, this message translates to:
  /// **'Adaptamos los entrenos a tu equipo.'**
  String get onboardingEquipmentSub;

  /// No description provided for @onboardingEquipmentBodyweight.
  ///
  /// In es, this message translates to:
  /// **'Solo mi cuerpo'**
  String get onboardingEquipmentBodyweight;

  /// No description provided for @onboardingEquipmentDumbbells.
  ///
  /// In es, this message translates to:
  /// **'Mancuernas o bandas'**
  String get onboardingEquipmentDumbbells;

  /// No description provided for @onboardingEquipmentGym.
  ///
  /// In es, this message translates to:
  /// **'Gimnasio completo'**
  String get onboardingEquipmentGym;

  /// No description provided for @onboardingTimeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto tiempo por sesión?'**
  String get onboardingTimeTitle;

  /// No description provided for @onboardingTimeSub.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiarlo más adelante.'**
  String get onboardingTimeSub;

  /// No description provided for @onboardingContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get onboardingContinue;

  /// No description provided for @onboardingCreatePlan.
  ///
  /// In es, this message translates to:
  /// **'Crear mi plan'**
  String get onboardingCreatePlan;

  /// No description provided for @loadingTitle.
  ///
  /// In es, this message translates to:
  /// **'Preparando tu semana…'**
  String get loadingTitle;

  /// No description provided for @loadingMsg1.
  ///
  /// In es, this message translates to:
  /// **'Pequeños pasos, grandes cambios'**
  String get loadingMsg1;

  /// No description provided for @loadingMsg2.
  ///
  /// In es, this message translates to:
  /// **'Lo importante es empezar'**
  String get loadingMsg2;

  /// No description provided for @loadingMsg3.
  ///
  /// In es, this message translates to:
  /// **'Tu mejor versión, semana a semana'**
  String get loadingMsg3;

  /// No description provided for @loadingMsg4.
  ///
  /// In es, this message translates to:
  /// **'Sin prisa, sin pausa'**
  String get loadingMsg4;

  /// No description provided for @loadingMsg5.
  ///
  /// In es, this message translates to:
  /// **'Un día a la vez'**
  String get loadingMsg5;

  /// No description provided for @homeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu semana'**
  String get homeTitle;

  /// No description provided for @homeWeekLabel.
  ///
  /// In es, this message translates to:
  /// **'Semana {number}'**
  String homeWeekLabel(int number);

  /// No description provided for @homeProgressLabel.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} hechas'**
  String homeProgressLabel(int done, int total);

  /// No description provided for @homeSessions.
  ///
  /// In es, this message translates to:
  /// **'Sesiones'**
  String get homeSessions;

  /// No description provided for @homeAiNote.
  ///
  /// In es, this message translates to:
  /// **'La IA ajustará tu próxima semana según cómo te sientas.'**
  String get homeAiNote;

  /// No description provided for @tabPlan.
  ///
  /// In es, this message translates to:
  /// **'Plan'**
  String get tabPlan;

  /// No description provided for @tabToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get tabToday;

  /// No description provided for @tabProgress.
  ///
  /// In es, this message translates to:
  /// **'Progreso'**
  String get tabProgress;

  /// No description provided for @tabYou.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get tabYou;

  /// No description provided for @sessionStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar sesión'**
  String get sessionStart;

  /// No description provided for @sessionExercises.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios'**
  String get sessionExercises;

  /// No description provided for @sessionSets.
  ///
  /// In es, this message translates to:
  /// **'{sets} × {reps}'**
  String sessionSets(String sets, String reps);

  /// No description provided for @sessionRest.
  ///
  /// In es, this message translates to:
  /// **'descanso {time}'**
  String sessionRest(String time);

  /// No description provided for @sessionMinutes.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min'**
  String sessionMinutes(int minutes);

  /// No description provided for @sessionInProgressTitle.
  ///
  /// In es, this message translates to:
  /// **'En curso'**
  String get sessionInProgressTitle;

  /// No description provided for @sessionInProgressNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get sessionInProgressNext;

  /// No description provided for @sessionInProgressFinish.
  ///
  /// In es, this message translates to:
  /// **'Terminar sesión'**
  String get sessionInProgressFinish;

  /// No description provided for @sessionInProgressRest.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get sessionInProgressRest;

  /// No description provided for @sessionInProgressExOf.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio {current} de {total}'**
  String sessionInProgressExOf(int current, int total);

  /// No description provided for @feedbackDone.
  ///
  /// In es, this message translates to:
  /// **'¡Hecho!'**
  String get feedbackDone;

  /// No description provided for @feedbackDuration.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min · Buen trabajo'**
  String feedbackDuration(int minutes);

  /// No description provided for @feedbackTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo te fue?'**
  String get feedbackTitle;

  /// No description provided for @feedbackSub.
  ///
  /// In es, this message translates to:
  /// **'La IA usa esto para ajustar tu próxima semana.'**
  String get feedbackSub;

  /// No description provided for @feedbackEasy.
  ///
  /// In es, this message translates to:
  /// **'Fácil'**
  String get feedbackEasy;

  /// No description provided for @feedbackEasySub.
  ///
  /// In es, this message translates to:
  /// **'Demasiado suave'**
  String get feedbackEasySub;

  /// No description provided for @feedbackRight.
  ///
  /// In es, this message translates to:
  /// **'En su punto'**
  String get feedbackRight;

  /// No description provided for @feedbackRightSub.
  ///
  /// In es, this message translates to:
  /// **'Perfecto'**
  String get feedbackRightSub;

  /// No description provided for @feedbackHard.
  ///
  /// In es, this message translates to:
  /// **'Demasiado'**
  String get feedbackHard;

  /// No description provided for @feedbackHardSub.
  ///
  /// In es, this message translates to:
  /// **'Subiste mucho'**
  String get feedbackHardSub;

  /// No description provided for @feedbackSubmit.
  ///
  /// In es, this message translates to:
  /// **'Guardar feedback'**
  String get feedbackSubmit;

  /// No description provided for @dayMon.
  ///
  /// In es, this message translates to:
  /// **'L'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In es, this message translates to:
  /// **'M'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In es, this message translates to:
  /// **'X'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In es, this message translates to:
  /// **'J'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In es, this message translates to:
  /// **'V'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In es, this message translates to:
  /// **'S'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In es, this message translates to:
  /// **'D'**
  String get daySun;

  /// No description provided for @chipToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get chipToday;

  /// No description provided for @todayTitle.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get todayTitle;

  /// No description provided for @todayReadyTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu sesión de hoy'**
  String get todayReadyTitle;

  /// No description provided for @todayReadySubtitle.
  ///
  /// In es, this message translates to:
  /// **'¿Lista para empezar?'**
  String get todayReadySubtitle;

  /// No description provided for @todayRestTitle.
  ///
  /// In es, this message translates to:
  /// **'Día de descanso'**
  String get todayRestTitle;

  /// No description provided for @todayRestSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu cuerpo se recupera. Mañana volvemos.'**
  String get todayRestSubtitle;

  /// No description provided for @todayAllDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Todo hecho!'**
  String get todayAllDoneTitle;

  /// No description provided for @todayAllDoneSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Has completado todas las sesiones de esta semana.'**
  String get todayAllDoneSubtitle;

  /// No description provided for @progressTitle.
  ///
  /// In es, this message translates to:
  /// **'Progreso'**
  String get progressTitle;

  /// No description provided for @progressWeeklySummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen semanal'**
  String get progressWeeklySummary;

  /// No description provided for @progressCompleted.
  ///
  /// In es, this message translates to:
  /// **'{count} sesiones completadas'**
  String progressCompleted(int count);

  /// No description provided for @progressRemaining.
  ///
  /// In es, this message translates to:
  /// **'{count} sesiones pendientes'**
  String progressRemaining(int count);

  /// No description provided for @progressCalories.
  ///
  /// In es, this message translates to:
  /// **'{count} kcal estimadas'**
  String progressCalories(int count);

  /// No description provided for @progressMinutes.
  ///
  /// In es, this message translates to:
  /// **'{count} min entrenados'**
  String progressMinutes(int count);

  /// No description provided for @progressKeepGoing.
  ///
  /// In es, this message translates to:
  /// **'Sigue así, cada sesión cuenta.'**
  String get progressKeepGoing;

  /// No description provided for @profileTitle.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profileTitle;

  /// No description provided for @profileLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get profileLanguage;

  /// No description provided for @profileSpanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get profileSpanish;

  /// No description provided for @profileEnglish.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get profileEnglish;

  /// No description provided for @profileLogout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get profileLogout;

  /// No description provided for @profileVersion.
  ///
  /// In es, this message translates to:
  /// **'WeekFit v1.0'**
  String get profileVersion;

  /// No description provided for @errorGeneric.
  ///
  /// In es, this message translates to:
  /// **'Algo no fue bien. Inténtalo otra vez.'**
  String get errorGeneric;

  /// No description provided for @validationRequired.
  ///
  /// In es, this message translates to:
  /// **'Campo obligatorio'**
  String get validationRequired;

  /// No description provided for @validationEmail.
  ///
  /// In es, this message translates to:
  /// **'Email no válido'**
  String get validationEmail;

  /// No description provided for @validationPasswordShort.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get validationPasswordShort;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return SEn();
    case 'es':
      return SEs();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
