import '../../../models/lesson.dart';
import 'lesson_lab_a_propos_de_moi_1.dart';
import 'lesson_lab_a_propos_de_moi_2.dart';
import 'lesson_lab_about_me_1.dart';
import 'lesson_lab_about_me_2.dart';
import 'lesson_lab_can_i_get_you.dart';
import 'lesson_lab_dance_night.dart';
import 'lesson_lab_la_mia_routine_1.dart';
import 'lesson_lab_la_mia_routine_2.dart';
import 'lesson_lab_ma_routine_1.dart';
import 'lesson_lab_ma_routine_2.dart';
import 'lesson_lab_meine_routine_1.dart';
import 'lesson_lab_meine_routine_2.dart';
import 'lesson_lab_minha_rotina_1.dart';
import 'lesson_lab_minha_rotina_2.dart';
import 'lesson_lab_my_routine_1.dart';
import 'lesson_lab_my_routine_2.dart';
import 'lesson_lab_running_late.dart';
import 'lesson_lab_sobre_mim_1.dart';
import 'lesson_lab_sobre_mim_2.dart';
import 'lesson_lab_su_di_me_1.dart';
import 'lesson_lab_su_di_me_2.dart';
import 'lesson_lab_take.dart';
import 'lesson_lab_take_a_little_off.dart';
import 'lesson_lab_uber_mich_1.dart';
import 'lesson_lab_uber_mich_2.dart';
import 'lesson_lab_up_for_it.dart';

/// Lecciones de 'Mi estudio'. Mismo formato que Barber Zone. Cada lección
/// lleva `idioma` ('en' por defecto) y `level` (su nivel); la navegación
/// Idiomas → Niveles → Lecciones se arma sola a partir de esta lista.
/// Los ids deben ser únicos en TODA la lista, también entre idiomas: el
/// progreso es un solo conjunto de ids en users/{uid}/progress/lab.
/// (El 1 fue 'Lab Test'.)
final labLessons = <Lesson>[
  labLessonAboutMe1,
  labLessonAboutMe2,
  labLessonMyRoutine1,
  labLessonMyRoutine2,
  labLessonDanceNight,
  labLessonRunningLate,
  labLessonCanIGetYou,
  labLessonUpForIt,
  labLessonTake,
  labLessonTakeALittleOff,
  // Italiano
  labLessonSuDiMe1,
  labLessonSuDiMe2,
  labLessonLaMiaRoutine1,
  labLessonLaMiaRoutine2,
  // Francés
  labLessonAProposDeMoi1,
  labLessonAProposDeMoi2,
  labLessonMaRoutine1,
  labLessonMaRoutine2,
  // Portugués (Brasil)
  labLessonSobreMim1,
  labLessonSobreMim2,
  labLessonMinhaRotina1,
  labLessonMinhaRotina2,
  // Alemán
  labLessonUberMich1,
  labLessonUberMich2,
  labLessonMeineRoutine1,
  labLessonMeineRoutine2,
];

/// Un idioma de 'Mi estudio'.
class LabIdioma {
  final String code;
  /// Nombre en la tarjeta de la pantalla de idiomas.
  final String nombre;
  /// Nombre en la cabecera de la pantalla de niveles.
  final String nombreCabecera;
  final String bandera;
  final List<Level> niveles;
  /// Tarjeta 'Canciones' (Lectura y pronunciación), todavía sin contenido.
  final bool canciones;

  const LabIdioma({
    required this.code,
    required this.nombre,
    required this.nombreCabecera,
    required this.bandera,
    required this.niveles,
    this.canciones = false,
  });
}

/// Idiomas en el orden de la cuadrícula. Añadir un idioma o un nivel es
/// cambiar esta lista; añadir una lección es sumarla a [labLessons].
const labIdiomas = <LabIdioma>[
  LabIdioma(
    code: 'en',
    nombre: 'Inglés',
    nombreCabecera: 'Inglés',
    bandera: '🇺🇸',
    niveles: [Level.A2, Level.B1],
    canciones: true,
  ),
  LabIdioma(
    code: 'pt',
    nombre: 'Portugués',
    nombreCabecera: 'Portugués (Brasil)',
    bandera: '🇧🇷',
    niveles: [Level.A1, Level.A2, Level.B1, Level.B2],
  ),
  LabIdioma(
    code: 'it',
    nombre: 'Italiano',
    nombreCabecera: 'Italiano',
    bandera: '🇮🇹',
    niveles: [Level.A1, Level.A2, Level.B1, Level.B2],
  ),
  LabIdioma(
    code: 'fr',
    nombre: 'Francés',
    nombreCabecera: 'Francés',
    bandera: '🇫🇷',
    niveles: [Level.A1, Level.A2, Level.B1, Level.B2],
  ),
  LabIdioma(
    code: 'de',
    nombre: 'Alemán',
    nombreCabecera: 'Alemán',
    bandera: '🇩🇪',
    niveles: [Level.A1, Level.A2, Level.B1, Level.B2],
  ),
];

/// Lecciones de [idioma], y de [nivel] si se indica, en el orden de [lessons].
List<Lesson> labLessonsFor(
  String idioma, {
  Level? nivel,
  List<Lesson>? lessons,
}) =>
    (lessons ?? labLessons)
        .where((l) => l.idioma == idioma && (nivel == null || l.level == nivel))
        .toList();

/// Contador de una tarjeta: lecciones completadas sobre el total.
({int hechas, int total}) labContador(
  List<Lesson> lessons,
  Set<int> completadas,
) =>
    (
      hechas: lessons.where((l) => completadas.contains(l.id)).length,
      total: lessons.length,
    );
