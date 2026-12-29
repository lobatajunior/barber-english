import '../../../models/lesson.dart';

// MI ESTUDIO · Meine Routine 2 (A1 · alemán · rutina de la tarde)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Ich höre gute Musik                          [ ij JÖ-re GU-te mu-SIK ]
//   Ich gehe zum Salsakurs                       [ ij GE-e tsum SAL-sa-kurs ]
//   Ich trainiere intensiv Brust und Schultern   [ ij tre-NI-re in-ten-ZIF BRUST unt SHUL-tern ]
//   Ich komme nach Hause und trinke einen frischen Saft [ ij KO-me naj JAU-se unt TRIN-ke AI-nen FRI-shen ZAFT ]
//   Ich esse eine leckere Arepa                  [ ij E-se AI-ne LE-ke-re a-RE-pa ]
//   Danach ruhe ich mich aus                     [ da-NAJ RU-e ij mij AUS ]
//
// Repaso (EJ 01-03): R2-R5 de 'Meine Routine 1' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMeineRoutine2 = Lesson(
  id: 27,
  title: 'Meine Routine 2',
  voz: 'hombre',
  description: 'Cuenta en alemán qué haces al terminar el día',
  emoji: '🌙',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'de',
  descripcionEs:
      'Aprenderás a contar en alemán qué haces después: música, clase de '
      'salsa, entrenamiento, un jugo, una arepa y descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu tarde en alemán! 🌙',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ich beginne meinen Tag mit Dankbarkeit',
        'Ich gehe zur Bushaltestelle',
        'Ich genieße die frische Morgenluft',
        'Ich spreche mit meinen Kunden Englisch und Spanisch',
      ],
      'parejas_espanol': [
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
      ],
      'contexto_es': 'Toca cada expresión en alemán para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Camino hasta la parada del autobús"?',
      'traduccion_pregunta': 'Ich gehe zur Bushaltestelle = Camino hasta la parada del autobús',
      'respuesta_correcta': 'Ich gehe zur Bushaltestelle',
      'opciones': [
        'Ich gehe zur Bushaltestelle',
        'Ich genieße die frische Morgenluft',
        'Ich spreche mit meinen Kunden Englisch und Spanisch',
        'Ich beginne meinen Tag mit Dankbarkeit',
      ],
      'contexto_es': 'Ich gehe zur Bushaltestelle [ ij GE-e tsur BUS-hal-te-shte-le ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit meinen Kunden Englisch und Spanisch.',
      'respuesta_correcta': 'Ich spreche mit meinen Kunden Englisch und Spanisch.',
      'fonetica': '[ ij SHPRE-je mit MAI-nen KUN-den EN-glish unt SPA-nish ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich höre gute Musik.',
      'respuesta_correcta': 'Ich höre gute Musik.',
      'fonetica': '[ ij JÖ-re GU-te mu-SIK ]',
      'traduccion_pregunta': 'Escucho buena música.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Escucho buena música',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich höre gute Musik.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'Musik',
        'gute',
        'höre',
        'Ich',
      ],
      'respuesta_correcta': 'Ich höre gute Musik',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zum Salsakurs.',
      'respuesta_correcta': 'Ich gehe zum Salsakurs.',
      'fonetica': '[ ij GE-e tsum SAL-sa-kurs ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Voy a la clase de salsa',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zum Salsakurs.',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'palabras': [
        'Salsakurs',
        'zum',
        'gehe',
        'Ich',
      ],
      'respuesta_correcta': 'Ich gehe zum Salsakurs',
      'contexto_es': 'Voy a la clase de salsa',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich trainiere intensiv Brust und Schultern.',
      'respuesta_correcta': 'Ich trainiere intensiv Brust und Schultern.',
      'fonetica': '[ ij tre-NI-re in-ten-ZIF BRUST unt SHUL-tern ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich trainiere intensiv Brust und Schultern.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'Schultern',
        'und',
        'Brust',
        'intensiv',
        'trainiere',
        'Ich',
      ],
      'respuesta_correcta': 'Ich trainiere intensiv Brust und Schultern',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich komme nach Hause und trinke einen frischen Saft.',
      'respuesta_correcta': 'Ich komme nach Hause und trinke einen frischen Saft.',
      'fonetica': '[ ij KO-me naj JAU-se unt TRIN-ke AI-nen FRI-shen ZAFT ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich komme nach Hause und trinke einen frischen Saft.',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'palabras': [
        'Saft',
        'frischen',
        'einen',
        'trinke',
        'und',
        'Hause',
        'nach',
        'komme',
        'Ich',
      ],
      'respuesta_correcta': 'Ich komme nach Hause und trinke einen frischen Saft',
      'contexto_es': 'Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich esse eine leckere Arepa.',
      'respuesta_correcta': 'Ich esse eine leckere Arepa.',
      'fonetica': '[ ij E-se AI-ne LE-ke-re a-RE-pa ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Como una arepa sabrosa',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich esse eine leckere Arepa.',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'palabras': [
        'Arepa',
        'leckere',
        'eine',
        'esse',
        'Ich',
      ],
      'respuesta_correcta': 'Ich esse eine leckere Arepa',
      'contexto_es': 'Como una arepa sabrosa',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Danach ruhe ich mich aus.',
      'respuesta_correcta': 'Danach ruhe ich mich aus.',
      'fonetica': '[ da-NAJ RU-e ij mij AUS ]',
      'traduccion_pregunta': 'Después descanso.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Después descanso',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Danach ruhe ich mich aus.',
      'traduccion_pregunta': 'Después descanso.',
      'palabras': [
        'aus',
        'mich',
        'ich',
        'ruhe',
        'Danach',
      ],
      'respuesta_correcta': 'Danach ruhe ich mich aus',
      'contexto_es': 'Después descanso',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ich höre gute Musik',
        'Ich gehe zum Salsakurs',
        'Ich trainiere intensiv Brust und Schultern',
        'Ich komme nach Hause und trinke einen frischen Saft',
        'Ich esse eine leckere Arepa',
        'Danach ruhe ich mich aus',
      ],
      'parejas_espanol': [
        'Escucho buena música',
        'Voy a la clase de salsa',
        'Hago un entrenamiento intenso de pecho y hombros',
        'Llego a casa y tomo un jugo fresco',
        'Como una arepa sabrosa',
        'Después descanso',
      ],
      'contexto_es': 'Toca cada frase en alemán para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Llego a casa y tomo un jugo fresco"?',
      'traduccion_pregunta': 'Ich komme nach Hause und trinke einen frischen Saft = Llego a casa y tomo un jugo fresco',
      'respuesta_correcta': 'Ich komme nach Hause und trinke einen frischen Saft',
      'opciones': [
        'Ich komme nach Hause und trinke einen frischen Saft',
        'Ich gehe zum Salsakurs',
        'Ich höre gute Musik',
        'Danach ruhe ich mich aus',
      ],
      'contexto_es': 'Ich komme nach Hause und trinke einen frischen Saft [ ij KO-me naj JAU-se unt TRIN-ke AI-nen FRI-shen ZAFT ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich esse eine leckere Arepa.',
      'respuesta_correcta': 'Ich esse eine leckere Arepa.',
      'fonetica': '[ ij E-se AI-ne LE-ke-re a-RE-pa ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich trainiere intensiv Brust und Schultern.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'Brust',
        'Ich',
        'intensiv',
        'Schultern',
        'trainiere',
        'und',
      ],
      'respuesta_correcta': 'Ich trainiere intensiv Brust und Schultern',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zum Salsakurs.',
      'respuesta_correcta': 'Ich gehe zum Salsakurs.',
      'fonetica': '[ ij GE-e tsum SAL-sa-kurs ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Danach ruhe ich mich aus.',
      'respuesta_correcta': 'Danach ruhe ich mich aus.',
      'fonetica': '[ da-NAJ RU-e ij mij AUS ]',
      'traduccion_pregunta': 'Después descanso.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich höre gute Musik.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'gute',
        'höre',
        'Ich',
        'Musik',
      ],
      'respuesta_correcta': 'Ich höre gute Musik',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich trainiere intensiv Brust und Schultern.',
      'respuesta_correcta': 'Ich trainiere intensiv Brust und Schultern.',
      'fonetica': '[ ij tre-NI-re in-ten-ZIF BRUST unt SHUL-tern ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Voy a la clase de salsa"?',
      'traduccion_pregunta': 'Ich gehe zum Salsakurs = Voy a la clase de salsa',
      'respuesta_correcta': 'Ich gehe zum Salsakurs',
      'opciones': [
        'Ich gehe zum Salsakurs',
        'Ich höre gute Musik',
        'Danach ruhe ich mich aus',
        'Ich komme nach Hause und trinke einen frischen Saft',
      ],
      'contexto_es': 'Ich gehe zum Salsakurs [ ij GE-e tsum SAL-sa-kurs ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich komme nach Hause und trinke einen frischen Saft.',
      'respuesta_correcta': 'Ich komme nach Hause und trinke einen frischen Saft.',
      'fonetica': '[ ij KO-me naj JAU-se unt TRIN-ke AI-nen FRI-shen ZAFT ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich höre gute Musik. Ich gehe zum Salsakurs.',
      'respuesta_correcta': 'Ich höre gute Musik. Ich gehe zum Salsakurs.',
      'fonetica': '[ ij JÖ-re GU-te mu-SIK · ij GE-e tsum SAL-sa-kurs ]',
      'traduccion_pregunta': 'Escucho buena música. Voy a la clase de salsa.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich trainiere intensiv Brust und Schultern. Ich komme nach Hause und trinke einen frischen Saft.',
      'respuesta_correcta': 'Ich trainiere intensiv Brust und Schultern. Ich komme nach Hause und trinke einen frischen Saft.',
      'fonetica': '[ ij tre-NI-re in-ten-ZIF BRUST unt SHUL-tern · ij KO-me naj JAU-se unt TRIN-ke AI-nen FRI-shen ZAFT ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros. Llego a casa y tomo un jugo fresco.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich esse eine leckere Arepa. Danach ruhe ich mich aus.',
      'respuesta_correcta': 'Ich esse eine leckere Arepa. Danach ruhe ich mich aus.',
      'fonetica': '[ ij E-se AI-ne LE-ke-re a-RE-pa · da-NAJ RU-e ij mij AUS ]',
      'traduccion_pregunta': 'Como una arepa sabrosa. Después descanso.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
