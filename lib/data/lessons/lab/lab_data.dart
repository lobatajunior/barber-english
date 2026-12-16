import '../../../models/lesson.dart';
import 'lesson_lab_dance_night.dart';
import 'lesson_lab_test.dart';

/// Lecciones de 'Mi estudio'. Mismo formato que Barber Zone; el campo de
/// nivel es `level` (Level.A2 o Level.B1) y la pantalla agrupa por él.
/// Los ids deben ser únicos dentro de esta lista.
final labLessons = <Lesson>[
  labLessonTest,
  labLessonDanceNight,
];
