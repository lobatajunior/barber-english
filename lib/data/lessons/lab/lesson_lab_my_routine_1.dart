import '../../../models/lesson.dart';

// MI ESTUDIO · My routine 1 (A2 · inglés · rutina de la mañana)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   I start my day at eight fifteen              [ ai START mai DEI at EIT fif-TIN ]
//   I start my day with gratitude                [ ai START mai DEI uid GRA-ti-tiud ]
//   I walk to the bus stop                       [ ai UOK tu da BAS STAP ]
//   I enjoy the morning breeze                   [ ai en-YOI da MOR-ning BRIS ]
//   I talk with my clients in English and Spanish [ ai TOK uid mai KLAI-ents in IN-glish and SPA-nish ]
//   On my break I meditate and pray              [ on mai BREIK ai ME-di-teit and PREI ]
//
// Repaso (EJ 01-03): P6-P9 de 'About me 2' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMyRoutine1 = Lesson(
  id: 18,
  title: 'My routine 1',
  voz: 'hombre',
  description: 'Cuenta en inglés cómo empieza tu día',
  emoji: '⏰',
  level: Level.A2,
  escuchaPrevia: true,
  idioma: 'en',
  descripcionEs:
      'Aprenderás a contar en inglés cómo empiezas el día: la hora, la '
      'gratitud, el camino al autobús, la brisa, tus clientes y tu descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu mañana en inglés! ⏰',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'I love dancing salsa and bachata',
        'I enjoy meeting new people',
        'Every day I train my body and mind',
        'I talk to God',
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Disfruto conocer gente nueva',
        'Cada día entreno cuerpo y mente',
        'Hablo con Dios',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Disfruto conocer gente nueva"?',
      'traduccion_pregunta': 'I enjoy meeting new people = Disfruto conocer gente nueva',
      'respuesta_correcta': 'I enjoy meeting new people',
      'opciones': [
        'I enjoy meeting new people',
        'Every day I train my body and mind',
        'I talk to God',
        'I love dancing salsa and bachata',
      ],
      'contexto_es': 'I enjoy meeting new people [ ai en-YOI MI-tin niu PI-pol ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I talk to God.',
      'respuesta_correcta': 'I talk to God.',
      'fonetica': '[ ai TOK tu GAD ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I start my day at eight fifteen.',
      'respuesta_correcta': 'I start my day at eight fifteen.',
      'fonetica': '[ ai START mai DEI at EIT fif-TIN ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I start my day at eight fifteen.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'fifteen',
        'eight',
        'at',
        'day',
        'my',
        'start',
        'I',
      ],
      'respuesta_correcta': 'I start my day at eight fifteen',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I start my day with gratitude.',
      'respuesta_correcta': 'I start my day with gratitude.',
      'fonetica': '[ ai START mai DEI uid GRA-ti-tiud ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo el día con gratitud',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I start my day with gratitude.',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'palabras': [
        'gratitude',
        'with',
        'day',
        'my',
        'start',
        'I',
      ],
      'respuesta_correcta': 'I start my day with gratitude',
      'contexto_es': 'Empiezo el día con gratitud',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I walk to the bus stop.',
      'respuesta_correcta': 'I walk to the bus stop.',
      'fonetica': '[ ai UOK tu da BAS STAP ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Camino hasta la parada del autobús',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I walk to the bus stop.',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'stop',
        'bus',
        'the',
        'to',
        'walk',
        'I',
      ],
      'respuesta_correcta': 'I walk to the bus stop',
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I enjoy the morning breeze.',
      'respuesta_correcta': 'I enjoy the morning breeze.',
      'fonetica': '[ ai en-YOI da MOR-ning BRIS ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Disfruto de la brisa de la mañana',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I enjoy the morning breeze.',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'palabras': [
        'breeze',
        'morning',
        'the',
        'enjoy',
        'I',
      ],
      'respuesta_correcta': 'I enjoy the morning breeze',
      'contexto_es': 'Disfruto de la brisa de la mañana',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I talk with my clients in English and Spanish.',
      'respuesta_correcta': 'I talk with my clients in English and Spanish.',
      'fonetica': '[ ai TOK uid mai KLAI-ents in IN-glish and SPA-nish ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I talk with my clients in English and Spanish.',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'palabras': [
        'Spanish',
        'and',
        'English',
        'in',
        'clients',
        'my',
        'with',
        'talk',
        'I',
      ],
      'respuesta_correcta': 'I talk with my clients in English and Spanish',
      'contexto_es': 'Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'On my break I meditate and pray.',
      'respuesta_correcta': 'On my break I meditate and pray.',
      'fonetica': '[ on mai BREIK ai ME-di-teit and PREI ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: En mi descanso medito y oro',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'On my break I meditate and pray.',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'palabras': [
        'pray',
        'and',
        'meditate',
        'I',
        'break',
        'my',
        'On',
      ],
      'respuesta_correcta': 'On my break I meditate and pray',
      'contexto_es': 'En mi descanso medito y oro',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'I start my day at eight fifteen',
        'I start my day with gratitude',
        'I walk to the bus stop',
        'I enjoy the morning breeze',
        'I talk with my clients in English and Spanish',
        'On my break I meditate and pray',
      ],
      'parejas_espanol': [
        'Empiezo mi día a las ocho y cuarto',
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
        'En mi descanso medito y oro',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Disfruto de la brisa de la mañana"?',
      'traduccion_pregunta': 'I enjoy the morning breeze = Disfruto de la brisa de la mañana',
      'respuesta_correcta': 'I enjoy the morning breeze',
      'opciones': [
        'I enjoy the morning breeze',
        'I start my day with gratitude',
        'I start my day at eight fifteen',
        'On my break I meditate and pray',
      ],
      'contexto_es': 'I enjoy the morning breeze [ ai en-YOI da MOR-ning BRIS ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I talk with my clients in English and Spanish.',
      'respuesta_correcta': 'I talk with my clients in English and Spanish.',
      'fonetica': '[ ai TOK uid mai KLAI-ents in IN-glish and SPA-nish ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I walk to the bus stop.',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'bus',
        'I',
        'stop',
        'the',
        'to',
        'walk',
      ],
      'respuesta_correcta': 'I walk to the bus stop',
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I start my day with gratitude.',
      'respuesta_correcta': 'I start my day with gratitude.',
      'fonetica': '[ ai START mai DEI uid GRA-ti-tiud ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'On my break I meditate and pray.',
      'respuesta_correcta': 'On my break I meditate and pray.',
      'fonetica': '[ on mai BREIK ai ME-di-teit and PREI ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I start my day at eight fifteen.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'at',
        'day',
        'eight',
        'fifteen',
        'I',
        'my',
        'start',
      ],
      'respuesta_correcta': 'I start my day at eight fifteen',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I walk to the bus stop.',
      'respuesta_correcta': 'I walk to the bus stop.',
      'fonetica': '[ ai UOK tu da BAS STAP ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Empiezo el día con gratitud"?',
      'traduccion_pregunta': 'I start my day with gratitude = Empiezo el día con gratitud',
      'respuesta_correcta': 'I start my day with gratitude',
      'opciones': [
        'I start my day with gratitude',
        'I start my day at eight fifteen',
        'On my break I meditate and pray',
        'I enjoy the morning breeze',
      ],
      'contexto_es': 'I start my day with gratitude [ ai START mai DEI uid GRA-ti-tiud ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I enjoy the morning breeze.',
      'respuesta_correcta': 'I enjoy the morning breeze.',
      'fonetica': '[ ai en-YOI da MOR-ning BRIS ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I start my day at eight fifteen. I start my day with gratitude.',
      'respuesta_correcta': 'I start my day at eight fifteen. I start my day with gratitude.',
      'fonetica': '[ ai START mai DEI at EIT fif-TIN · ai START mai DEI uid GRA-ti-tiud ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto. Empiezo el día con gratitud.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I walk to the bus stop. I enjoy the morning breeze.',
      'respuesta_correcta': 'I walk to the bus stop. I enjoy the morning breeze.',
      'fonetica': '[ ai UOK tu da BAS STAP · ai en-YOI da MOR-ning BRIS ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús. Disfruto de la brisa de la mañana.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I talk with my clients in English and Spanish. On my break I meditate and pray.',
      'respuesta_correcta': 'I talk with my clients in English and Spanish. On my break I meditate and pray.',
      'fonetica': '[ ai TOK uid mai KLAI-ents in IN-glish and SPA-nish · on mai BREIK ai ME-di-teit and PREI ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español. En mi descanso medito y oro.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
