import '../models/lesson.dart';
import 'barber_zone_data.dart';
import 'street_english_data.dart';
import 'street_english_vocab_lessons.dart';

/// Todas las lecciones de Barber Zone y Street English (gramática y vocab),
/// para el inventario de audios grabados (tools/audio/).
final leccionesCurso = <Lesson>[
  ...barberZoneLessons,
  ...streetEnglishLessons,
  ...streetEnglishVocabLessons,
];
