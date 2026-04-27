// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class SEs extends S {
  SEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'WeekFit';

  @override
  String get welcomeTitle => 'Tu semana empieza aquí';

  @override
  String get welcomeSubtitle =>
      'Planes de entrenamiento personalizados con IA. Sin complicaciones.';

  @override
  String get welcomeGetStarted => 'Empezar';

  @override
  String get welcomeAlreadyHaveAccount => 'Ya tengo cuenta';

  @override
  String get registerTitle => 'Crear cuenta';

  @override
  String get registerName => 'Nombre';

  @override
  String get registerEmail => 'Email';

  @override
  String get registerPassword => 'Contraseña';

  @override
  String get registerButton => 'Registrarme';

  @override
  String get registerHaveAccount => '¿Ya tienes cuenta?';

  @override
  String get registerLogin => 'Inicia sesión';

  @override
  String get loginTitle => 'Iniciar sesión';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginButton => 'Entrar';

  @override
  String get loginNoAccount => '¿No tienes cuenta?';

  @override
  String get loginRegister => 'Regístrate';

  @override
  String get loginForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String onboardingStepOf(int current, int total) {
    return '$current de $total';
  }

  @override
  String get onboardingGoalTitle => '¿Cuál es tu objetivo?';

  @override
  String get onboardingGoalSub => 'Esto nos ayuda a ajustar el plan.';

  @override
  String get onboardingGoalFit => 'Ponerme en forma';

  @override
  String get onboardingGoalStrength => 'Ganar fuerza';

  @override
  String get onboardingGoalWeight => 'Perder peso';

  @override
  String get onboardingGoalEnergy => 'Sentirme con más energía';

  @override
  String get onboardingDaysTitle => '¿Cuántos días por semana?';

  @override
  String get onboardingDaysSub => 'Sé realista. Mejor pocos y constantes.';

  @override
  String get onboardingLevelTitle => '¿Cuál es tu nivel?';

  @override
  String get onboardingLevelSub => 'Sin juicio. Empezamos donde estás.';

  @override
  String get onboardingLevelBeginner => 'Estoy empezando';

  @override
  String get onboardingLevelIntermediate => 'He entrenado antes';

  @override
  String get onboardingLevelAdvanced => 'Entreno regularmente';

  @override
  String get onboardingEquipmentTitle => '¿Qué tienes a mano?';

  @override
  String get onboardingEquipmentSub => 'Adaptamos los entrenos a tu equipo.';

  @override
  String get onboardingEquipmentBodyweight => 'Solo mi cuerpo';

  @override
  String get onboardingEquipmentDumbbells => 'Mancuernas o bandas';

  @override
  String get onboardingEquipmentGym => 'Gimnasio completo';

  @override
  String get onboardingTimeTitle => '¿Cuánto tiempo por sesión?';

  @override
  String get onboardingTimeSub => 'Puedes cambiarlo más adelante.';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingCreatePlan => 'Crear mi plan';

  @override
  String get loadingTitle => 'Preparando tu semana…';

  @override
  String get loadingMsg1 => 'Pequeños pasos, grandes cambios';

  @override
  String get loadingMsg2 => 'Lo importante es empezar';

  @override
  String get loadingMsg3 => 'Tu mejor versión, semana a semana';

  @override
  String get loadingMsg4 => 'Sin prisa, sin pausa';

  @override
  String get loadingMsg5 => 'Un día a la vez';

  @override
  String get homeTitle => 'Tu semana';

  @override
  String homeWeekLabel(int number) {
    return 'Semana $number';
  }

  @override
  String homeProgressLabel(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String get homeSessions => 'Sesiones';

  @override
  String get homeAiNote =>
      'La IA ajustará tu próxima semana según cómo te sientas.';

  @override
  String get tabPlan => 'Plan';

  @override
  String get tabToday => 'Hoy';

  @override
  String get tabProgress => 'Progreso';

  @override
  String get tabYou => 'Tú';

  @override
  String get sessionStart => 'Empezar sesión';

  @override
  String get sessionExercises => 'Ejercicios';

  @override
  String sessionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String sessionRest(String time) {
    return 'descanso $time';
  }

  @override
  String sessionMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sessionInProgressTitle => 'En curso';

  @override
  String get sessionInProgressNext => 'Siguiente';

  @override
  String get sessionInProgressFinish => 'Terminar sesión';

  @override
  String get sessionInProgressRest => 'Descanso';

  @override
  String sessionInProgressExOf(int current, int total) {
    return 'Ejercicio $current de $total';
  }

  @override
  String get feedbackDone => '¡Hecho!';

  @override
  String feedbackDuration(int minutes) {
    return '$minutes min · Buen trabajo';
  }

  @override
  String get feedbackTitle => '¿Cómo te fue?';

  @override
  String get feedbackSub => 'La IA usa esto para ajustar tu próxima semana.';

  @override
  String get feedbackEasy => 'Fácil';

  @override
  String get feedbackEasySub => 'Demasiado suave';

  @override
  String get feedbackRight => 'En su punto';

  @override
  String get feedbackRightSub => 'Perfecto';

  @override
  String get feedbackHard => 'Demasiado';

  @override
  String get feedbackHardSub => 'Subiste mucho';

  @override
  String get feedbackSubmit => 'Guardar feedback';

  @override
  String get dayMon => 'L';

  @override
  String get dayTue => 'M';

  @override
  String get dayWed => 'X';

  @override
  String get dayThu => 'J';

  @override
  String get dayFri => 'V';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'D';

  @override
  String get chipToday => 'Hoy';

  @override
  String get todayTitle => 'Hoy';

  @override
  String get todayReadyTitle => 'Tu sesión de hoy';

  @override
  String get todayReadySubtitle => '¿Lista para empezar?';

  @override
  String get todayRestTitle => 'Día de descanso';

  @override
  String get todayRestSubtitle => 'Tu cuerpo se recupera. Mañana volvemos.';

  @override
  String get todayAllDoneTitle => '¡Todo hecho!';

  @override
  String get todayAllDoneSubtitle =>
      'Has completado todas las sesiones de esta semana.';

  @override
  String get progressTitle => 'Progreso';

  @override
  String get progressWeeklySummary => 'Resumen semanal';

  @override
  String progressCompleted(int count) {
    return '$count sesiones completadas';
  }

  @override
  String progressRemaining(int count) {
    return '$count sesiones pendientes';
  }

  @override
  String progressCalories(int count) {
    return '$count kcal estimadas';
  }

  @override
  String progressMinutes(int count) {
    return '$count min entrenados';
  }

  @override
  String get progressKeepGoing => 'Sigue así, cada sesión cuenta.';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileSpanish => 'Español';

  @override
  String get profileEnglish => 'English';

  @override
  String get profileLogout => 'Cerrar sesión';

  @override
  String get profileVersion => 'WeekFit v1.0';

  @override
  String get errorGeneric => 'Algo no fue bien. Inténtalo otra vez.';

  @override
  String get validationRequired => 'Campo obligatorio';

  @override
  String get validationEmail => 'Email no válido';

  @override
  String get validationPasswordShort => 'Mínimo 6 caracteres';
}
