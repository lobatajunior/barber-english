import '../../../models/lesson.dart';

// MI ESTUDIO · My routine 2 (A2 · inglés · rutina de la tarde)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   I listen to good music                       [ ai LI-sen tu GUD MIU-sik ]
//   I go to salsa class                          [ ai GOU tu SAL-sa KLAS ]
//   I do an intense chest and shoulder workout   [ ai DU an in-TENS CHEST and SHOUL-der UERK-aut ]
//   I get home and drink a fresh juice           [ ai GET JOUM and DRINK a FRESH YUS ]
//   I eat a tasty arepa                          [ ai IT a TEIS-ti a-RE-pa ]
//   Then I rest                                  [ den ai REST ]
//
// Repaso (EJ 01-03): R2-R5 de 'My routine 1' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMyRoutine2 = Lesson(
  id: 19,
  title: 'My routine 2',
  voz: 'hombre',
  description: 'Cuenta en inglés qué haces al terminar el día',
  emoji: '🌙',
  level: Level.A2,
  escuchaPrevia: true,
  idioma: 'en',
  descripcionEs:
      'Aprenderás a contar en inglés qué haces después: música, clase de '
      'salsa, entrenamiento, un jugo, una arepa y descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu tarde en inglés! 🌙',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'I start my day with gratitude',
        'I walk to the bus stop',
        'I enjoy the morning breeze',
        'I talk with my clients in English and Spanish',
      ],
      'parejas_espanol': [
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Camino hasta la parada del autobús"?',
      'traduccion_pregunta': 'I walk to the bus stop = Camino hasta la parada del autobús',
      'respuesta_correcta': 'I walk to the bus stop',
      'opciones': [
        'I walk to the bus stop',
        'I enjoy the morning breeze',
        'I talk with my clients in English and Spanish',
        'I start my day with gratitude',
      ],
      'contexto_es': 'I walk to the bus stop [ ai UOK tu da BAS STAP ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I listen to good music.',
      'respuesta_correcta': 'I listen to good music.',
      'fonetica': '[ ai LI-sen tu GUD MIU-sik ]',
      'traduccion_pregunta': 'Escucho buena música.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Escucho buena música',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I listen to good music.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'music',
        'good',
        'to',
        'listen',
        'I',
      ],
      'respuesta_correcta': 'I listen to good music',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I go to salsa class.',
      'respuesta_correcta': 'I go to salsa class.',
      'fonetica': '[ ai GOU tu SAL-sa KLAS ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Voy a la clase de salsa',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I go to salsa class.',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'palabras': [
        'class',
        'salsa',
        'to',
        'go',
        'I',
      ],
      'respuesta_correcta': 'I go to salsa class',
      'contexto_es': 'Voy a la clase de salsa',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I do an intense chest and shoulder workout.',
      'respuesta_correcta': 'I do an intense chest and shoulder workout.',
      'fonetica': '[ ai DU an in-TENS CHEST and SHOUL-der UERK-aut ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I do an intense chest and shoulder workout.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'workout',
        'shoulder',
        'and',
        'chest',
        'intense',
        'an',
        'do',
        'I',
      ],
      'respuesta_correcta': 'I do an intense chest and shoulder workout',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I get home and drink a fresh juice.',
      'respuesta_correcta': 'I get home and drink a fresh juice.',
      'fonetica': '[ ai GET JOUM and DRINK a FRESH YUS ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I get home and drink a fresh juice.',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'palabras': [
        'juice',
        'fresh',
        'a',
        'drink',
        'and',
        'home',
        'get',
        'I',
      ],
      'respuesta_correcta': 'I get home and drink a fresh juice',
      'contexto_es': 'Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I eat a tasty arepa.',
      'respuesta_correcta': 'I eat a tasty arepa.',
      'fonetica': '[ ai IT a TEIS-ti a-RE-pa ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Como una arepa sabrosa',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I eat a tasty arepa.',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'palabras': [
        'arepa',
        'tasty',
        'a',
        'eat',
        'I',
      ],
      'respuesta_correcta': 'I eat a tasty arepa',
      'contexto_es': 'Como una arepa sabrosa',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Then I rest.',
      'respuesta_correcta': 'Then I rest.',
      'fonetica': '[ den ai REST ]',
      'traduccion_pregunta': 'Después descanso.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Después descanso',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Then I rest.',
      'traduccion_pregunta': 'Después descanso.',
      'palabras': [
        'rest',
        'I',
        'Then',
      ],
      'respuesta_correcta': 'Then I rest',
      'contexto_es': 'Después descanso',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'I listen to good music',
        'I go to salsa class',
        'I do an intense chest and shoulder workout',
        'I get home and drink a fresh juice',
        'I eat a tasty arepa',
        'Then I rest',
      ],
      'parejas_espanol': [
        'Escucho buena música',
        'Voy a la clase de salsa',
        'Hago un entrenamiento intenso de pecho y hombros',
        'Llego a casa y tomo un jugo fresco',
        'Como una arepa sabrosa',
        'Después descanso',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Llego a casa y tomo un jugo fresco"?',
      'traduccion_pregunta': 'I get home and drink a fresh juice = Llego a casa y tomo un jugo fresco',
      'respuesta_correcta': 'I get home and drink a fresh juice',
      'opciones': [
        'I get home and drink a fresh juice',
        'I go to salsa class',
        'I listen to good music',
        'Then I rest',
      ],
      'contexto_es': 'I get home and drink a fresh juice [ ai GET JOUM and DRINK a FRESH YUS ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I eat a tasty arepa.',
      'respuesta_correcta': 'I eat a tasty arepa.',
      'fonetica': '[ ai IT a TEIS-ti a-RE-pa ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I do an intense chest and shoulder workout.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'an',
        'and',
        'chest',
        'do',
        'I',
        'intense',
        'shoulder',
        'workout',
      ],
      'respuesta_correcta': 'I do an intense chest and shoulder workout',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I go to salsa class.',
      'respuesta_correcta': 'I go to salsa class.',
      'fonetica': '[ ai GOU tu SAL-sa KLAS ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Then I rest.',
      'respuesta_correcta': 'Then I rest.',
      'fonetica': '[ den ai REST ]',
      'traduccion_pregunta': 'Después descanso.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I listen to good music.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'good',
        'I',
        'listen',
        'music',
        'to',
      ],
      'respuesta_correcta': 'I listen to good music',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I do an intense chest and shoulder workout.',
      'respuesta_correcta': 'I do an intense chest and shoulder workout.',
      'fonetica': '[ ai DU an in-TENS CHEST and SHOUL-der UERK-aut ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Voy a la clase de salsa"?',
      'traduccion_pregunta': 'I go to salsa class = Voy a la clase de salsa',
      'respuesta_correcta': 'I go to salsa class',
      'opciones': [
        'I go to salsa class',
        'I listen to good music',
        'Then I rest',
        'I get home and drink a fresh juice',
      ],
      'contexto_es': 'I go to salsa class [ ai GOU tu SAL-sa KLAS ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I get home and drink a fresh juice.',
      'respuesta_correcta': 'I get home and drink a fresh juice.',
      'fonetica': '[ ai GET JOUM and DRINK a FRESH YUS ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I listen to good music. I go to salsa class.',
      'respuesta_correcta': 'I listen to good music. I go to salsa class.',
      'fonetica': '[ ai LI-sen tu GUD MIU-sik · ai GOU tu SAL-sa KLAS ]',
      'traduccion_pregunta': 'Escucho buena música. Voy a la clase de salsa.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I do an intense chest and shoulder workout. I get home and drink a fresh juice.',
      'respuesta_correcta': 'I do an intense chest and shoulder workout. I get home and drink a fresh juice.',
      'fonetica': '[ ai DU an in-TENS CHEST and SHOUL-der UERK-aut · ai GET JOUM and DRINK a FRESH YUS ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros. Llego a casa y tomo un jugo fresco.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I eat a tasty arepa. Then I rest.',
      'respuesta_correcta': 'I eat a tasty arepa. Then I rest.',
      'fonetica': '[ ai IT a TEIS-ti a-RE-pa · den ai REST ]',
      'traduccion_pregunta': 'Como una arepa sabrosa. Después descanso.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
