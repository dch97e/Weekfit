import 'package:fitai/features/plan/domain/entities/exercise.dart';
import 'package:fitai/features/plan/domain/entities/session.dart';
import 'package:fitai/features/plan/domain/entities/weekly_plan.dart';

abstract final class MockPlanData {
  static const String mockUserId = 'mock-user-1';
  static const String mockUserName = 'Carlos';
  static const String mockUserEmail = 'carlos@weekfit.app';

  static WeeklyPlan get activePlan => WeeklyPlan(
        id: 'plan-1',
        semanaNumero: 1,
        fechaInicio: DateTime(2025, 4, 28),
        fechaFin: DateTime(2025, 5, 4),
        sessions: [
          Session(
            id: 'session-1',
            nombre: 'Tren superior',
            diaNumero: 1,
            diaNombre: 'Lunes',
            duracionEstimadaMin: 45,
            estado: SessionEstado.completada,
            exercises: _upperBody('session-1'),
          ),
          Session(
            id: 'session-2',
            nombre: 'Piernas y glúteos',
            diaNumero: 3,
            diaNombre: 'Miércoles',
            duracionEstimadaMin: 45,
            exercises: _lowerBody('session-2'),
          ),
          Session(
            id: 'session-3',
            nombre: 'Core y cardio',
            diaNumero: 5,
            diaNombre: 'Viernes',
            duracionEstimadaMin: 30,
            exercises: _core('session-3'),
          ),
          Session(
            id: 'session-4',
            nombre: 'Full body',
            diaNumero: 6,
            diaNombre: 'Sábado',
            duracionEstimadaMin: 60,
            exercises: _fullBody('session-4'),
          ),
        ],
      );

  static List<Exercise> _upperBody(String sid) => [
        Exercise(
          id: 'e1',
          sessionId: sid,
          nombre: 'Press de banca con mancuernas',
          descripcion:
              'Tumbado boca arriba, baja las mancuernas al pecho y empuja '
              'hasta extender los brazos.',
          series: 4,
          repeticiones: 10,
          descansoSegundos: 60,
          orden: 1,
        ),
        Exercise(
          id: 'e2',
          sessionId: sid,
          nombre: 'Remo con mancuerna',
          descripcion:
              'Inclinado hacia delante con la espalda recta, tira de la '
              'mancuerna al costado apretando la escápula.',
          series: 3,
          repeticiones: 12,
          descansoSegundos: 60,
          orden: 2,
        ),
        Exercise(
          id: 'e3',
          sessionId: sid,
          nombre: 'Press militar de pie',
          descripcion:
              'De pie con el core firme, empuja las mancuernas por encima '
              'de la cabeza sin arquear la espalda.',
          series: 3,
          repeticiones: 10,
          descansoSegundos: 60,
          orden: 3,
        ),
        Exercise(
          id: 'e4',
          sessionId: sid,
          nombre: 'Curl de bíceps',
          descripcion:
              'Brazos pegados al cuerpo, sube las mancuernas flexionando '
              'solo los codos. Controla la bajada.',
          series: 3,
          repeticiones: 12,
          descansoSegundos: 45,
          orden: 4,
        ),
        Exercise(
          id: 'e5',
          sessionId: sid,
          nombre: 'Extensión de tríceps',
          descripcion:
              'Sostén una mancuerna sobre la cabeza y baja por detrás de '
              'la nuca flexionando los codos.',
          series: 3,
          repeticiones: 12,
          descansoSegundos: 45,
          orden: 5,
        ),
      ];

  static List<Exercise> _lowerBody(String sid) => [
        Exercise(
          id: 'e6',
          sessionId: sid,
          nombre: 'Sentadilla con mancuernas',
          descripcion:
              'Pies al ancho de hombros, baja como si te sentaras hasta '
              'que los muslos queden paralelos al suelo.',
          series: 4,
          repeticiones: 12,
          descansoSegundos: 90,
          orden: 1,
        ),
        Exercise(
          id: 'e7',
          sessionId: sid,
          nombre: 'Zancada alternada',
          descripcion:
              'Da un paso largo al frente y baja la rodilla trasera casi '
              'al suelo. Alterna pierna en cada repetición.',
          series: 3,
          repeticiones: 10,
          descansoSegundos: 60,
          orden: 2,
        ),
        Exercise(
          id: 'e8',
          sessionId: sid,
          nombre: 'Peso muerto rumano',
          descripcion:
              'Mancuernas pegadas a las piernas, baja la cadera hacia '
              'atrás manteniendo la espalda recta.',
          series: 3,
          repeticiones: 12,
          descansoSegundos: 90,
          orden: 3,
        ),
        Exercise(
          id: 'e9',
          sessionId: sid,
          nombre: 'Elevación de gemelos de pie',
          descripcion:
              'De pie, sube sobre las puntas de los pies todo lo que '
              'puedas y baja despacio.',
          series: 4,
          repeticiones: 15,
          descansoSegundos: 45,
          orden: 4,
        ),
        Exercise(
          id: 'e10',
          sessionId: sid,
          nombre: 'Puente de glúteos',
          descripcion:
              'Tumbado boca arriba con rodillas flexionadas, eleva la '
              'cadera apretando los glúteos en la parte alta.',
          series: 3,
          repeticiones: 15,
          descansoSegundos: 45,
          orden: 5,
        ),
      ];

  static List<Exercise> _core(String sid) => [
        Exercise(
          id: 'e11',
          sessionId: sid,
          nombre: 'Plancha frontal',
          descripcion:
              'Apoya antebrazos y puntas de los pies. Mantén el cuerpo '
              'recto sin que caiga la cadera. Cuenta segundos.',
          series: 3,
          repeticiones: 40,
          descansoSegundos: 30,
          orden: 1,
        ),
        Exercise(
          id: 'e12',
          sessionId: sid,
          nombre: 'Crunch abdominal',
          descripcion:
              'Tumbado con rodillas flexionadas, eleva los hombros del '
              'suelo contrayendo el abdomen.',
          series: 3,
          repeticiones: 20,
          descansoSegundos: 30,
          orden: 2,
        ),
        Exercise(
          id: 'e13',
          sessionId: sid,
          nombre: 'Mountain climbers',
          descripcion:
              'En posición de plancha alta, lleva las rodillas al pecho '
              'alternándolas a ritmo rápido.',
          series: 3,
          repeticiones: 30,
          descansoSegundos: 45,
          orden: 3,
        ),
        Exercise(
          id: 'e14',
          sessionId: sid,
          nombre: 'Plancha lateral',
          descripcion:
              'Apoya un antebrazo y el lateral del pie. Cuerpo recto en '
              'línea. Cuenta segundos por lado.',
          series: 3,
          repeticiones: 30,
          descansoSegundos: 30,
          orden: 4,
        ),
      ];

  static List<Exercise> _fullBody(String sid) => [
        Exercise(
          id: 'e15',
          sessionId: sid,
          nombre: 'Burpees',
          descripcion:
              'Sentadilla, salta a plancha, flexión, vuelve a sentadilla '
              'y termina con un salto vertical.',
          series: 3,
          repeticiones: 10,
          descansoSegundos: 60,
          orden: 1,
        ),
        Exercise(
          id: 'e16',
          sessionId: sid,
          nombre: 'Sentadilla con salto',
          descripcion:
              'Baja en sentadilla y sube saltando con explosividad. '
              'Aterriza con las rodillas flexionadas.',
          series: 3,
          repeticiones: 12,
          descansoSegundos: 60,
          orden: 2,
        ),
        Exercise(
          id: 'e17',
          sessionId: sid,
          nombre: 'Flexiones',
          descripcion:
              'Manos al ancho de hombros, baja el pecho casi al suelo y '
              'empuja para volver arriba.',
          series: 4,
          repeticiones: 12,
          descansoSegundos: 60,
          orden: 3,
        ),
        Exercise(
          id: 'e18',
          sessionId: sid,
          nombre: 'Remo invertido',
          descripcion:
              'Bajo una barra a la altura de la cadera, cuelga del agarre '
              'y tira del pecho hacia la barra.',
          series: 3,
          repeticiones: 10,
          descansoSegundos: 60,
          orden: 4,
        ),
        Exercise(
          id: 'e19',
          sessionId: sid,
          nombre: 'Sentadilla goblet',
          descripcion:
              'Sostén una mancuerna pegada al pecho y baja en sentadilla '
              'profunda con la espalda recta.',
          series: 3,
          repeticiones: 15,
          descansoSegundos: 60,
          orden: 5,
        ),
        Exercise(
          id: 'e20',
          sessionId: sid,
          nombre: 'Press de hombros',
          descripcion:
              'Sentado o de pie, empuja las mancuernas verticalmente '
              'desde los hombros hasta extender los brazos.',
          series: 3,
          repeticiones: 12,
          descansoSegundos: 60,
          orden: 6,
        ),
      ];
}
