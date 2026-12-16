import '../../../models/lesson.dart';

// MI ESTUDIO · Lab Test (temporal) — nivel A2.
// Solo sirve para comprobar que la sección privada abre los ejercicios y
// guarda el progreso. Bórrala cuando haya lecciones reales en lab/.

const labLessonTest = Lesson(
  id: 1,
  title: 'Lab Test',
  description: 'Lección de prueba de Mi estudio',
  emoji: '🧪',
  level: Level.A2,
  exercises: [
    {
      'tipo': 'escuchar',
      'instruccion': 'Escucha la frase',
      'quien_habla': 'Escucha',
      'frase': 'Hello, welcome',
      'fonetica': '[ je-LOU · WEL-kom ]',
      'traduccion_pregunta': 'Hola, bienvenido',
      'es_palabra_nueva': true,
    },
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Escucha y repite',
      'quien_habla': 'Tú dices',
      'frase': 'Hello, welcome',
      'respuesta_correcta': 'Hello, welcome',
      'fonetica': '[ je-LOU · WEL-kom ]',
      'traduccion_pregunta': 'Hola, bienvenido',
    },
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Bienvenido"?',
      'traduccion_pregunta': 'Bienvenido',
      'respuesta_correcta': 'Welcome',
      'opciones': ['Welcome', 'Hello', 'Thank you'],
    },
  ],
);
