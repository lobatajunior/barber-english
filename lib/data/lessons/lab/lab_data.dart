import '../../../models/lesson.dart';
import 'lesson_lab_can_i_get_you.dart';
import 'lesson_lab_dance_night.dart';
import 'lesson_lab_running_late.dart';

/// Lecciones de 'Mi estudio'. Mismo formato que Barber Zone; el campo de
/// nivel es `level` (Level.A2 o Level.B1) y la pantalla agrupa por él.
/// Los ids deben ser únicos dentro de esta lista (el 1 fue 'Lab Test').
final labLessons = <Lesson>[
  labLessonDanceNight,
  labLessonRunningLate,
  labLessonCanIGetYou,
];
