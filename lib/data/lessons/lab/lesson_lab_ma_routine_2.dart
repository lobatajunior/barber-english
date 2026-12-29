import '../../../models/lesson.dart';

// MI ESTUDIO · Ma routine 2 (A1 · francés · rutina de la tarde)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   J'écoute de la bonne musique                 [ ye-KUT de la BON mü-ZIK ]
//   Je vais au cours de salsa                    [ ye VE o KUR de SAL-sa ]
//   Je fais un entraînement intense pour la poitrine et les épaules [ ye FE an an-tren-MAN an-TANS pur la pua-TRIN e le-ze-POL ]
//   Je rentre à la maison et je bois un jus frais [ ye RANTR a la me-ZON e ye BUA an YÜ FRE ]
//   Je mange une arepa délicieuse                [ ye MANY ün a-RE-pa de-li-SIÖZ ]
//   Ensuite je me repose                         [ an-SUIT ye me re-POZ ]
//
// Repaso (EJ 01-03): R2-R5 de 'Ma routine 1' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMaRoutine2 = Lesson(
  id: 23,
  title: 'Ma routine 2',
  voz: 'hombre',
  description: 'Cuenta en francés qué haces al terminar el día',
  emoji: '🌙',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'fr',
  descripcionEs:
      'Aprenderás a contar en francés qué haces después: música, clase de '
      'salsa, entrenamiento, un jugo, una arepa y descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu tarde en francés! 🌙',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Je commence ma journée avec gratitude',
        "Je marche jusqu'à l'arrêt de bus",
        "J'apprécie la brise du matin",
        'Je parle avec mes clients en anglais et en espagnol',
      ],
      'parejas_espanol': [
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
      ],
      'contexto_es': 'Toca cada expresión en francés para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Camino hasta la parada del autobús"?',
      'traduccion_pregunta': "Je marche jusqu'à l'arrêt de bus = Camino hasta la parada del autobús",
      'respuesta_correcta': "Je marche jusqu'à l'arrêt de bus",
      'opciones': [
        "Je marche jusqu'à l'arrêt de bus",
        "J'apprécie la brise du matin",
        'Je parle avec mes clients en anglais et en espagnol',
        'Je commence ma journée avec gratitude',
      ],
      'contexto_es': "Je marche jusqu'à l'arrêt de bus [ ye MARSH yüs-KA la-RE de BÜS ]",
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle avec mes clients en anglais et en espagnol.',
      'respuesta_correcta': 'Je parle avec mes clients en anglais et en espagnol.',
      'fonetica': '[ ye PARL a-VEK me kli-AN an an-GLE e an es-pa-ÑOL ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'écoute de la bonne musique.",
      'respuesta_correcta': "J'écoute de la bonne musique.",
      'fonetica': '[ ye-KUT de la BON mü-ZIK ]',
      'traduccion_pregunta': 'Escucho buena música.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Escucho buena música',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'écoute de la bonne musique.",
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'musique',
        'bonne',
        'la',
        'de',
        "J'écoute",
      ],
      'respuesta_correcta': "J'écoute de la bonne musique",
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je vais au cours de salsa.',
      'respuesta_correcta': 'Je vais au cours de salsa.',
      'fonetica': '[ ye VE o KUR de SAL-sa ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Voy a la clase de salsa',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je vais au cours de salsa.',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'palabras': [
        'salsa',
        'de',
        'cours',
        'au',
        'vais',
        'Je',
      ],
      'respuesta_correcta': 'Je vais au cours de salsa',
      'contexto_es': 'Voy a la clase de salsa',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je fais un entraînement intense pour la poitrine et les épaules.',
      'respuesta_correcta': 'Je fais un entraînement intense pour la poitrine et les épaules.',
      'fonetica': '[ ye FE an an-tren-MAN an-TANS pur la pua-TRIN e le-ze-POL ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je fais un entraînement intense pour la poitrine et les épaules.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'épaules',
        'les',
        'et',
        'poitrine',
        'la',
        'pour',
        'intense',
        'entraînement',
        'un',
        'fais',
        'Je',
      ],
      'respuesta_correcta': 'Je fais un entraînement intense pour la poitrine et les épaules',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je rentre à la maison et je bois un jus frais.',
      'respuesta_correcta': 'Je rentre à la maison et je bois un jus frais.',
      'fonetica': '[ ye RANTR a la me-ZON e ye BUA an YÜ FRE ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je rentre à la maison et je bois un jus frais.',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'palabras': [
        'frais',
        'jus',
        'un',
        'bois',
        'je',
        'et',
        'maison',
        'la',
        'à',
        'rentre',
        'Je',
      ],
      'respuesta_correcta': 'Je rentre à la maison et je bois un jus frais',
      'contexto_es': 'Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je mange une arepa délicieuse.',
      'respuesta_correcta': 'Je mange une arepa délicieuse.',
      'fonetica': '[ ye MANY ün a-RE-pa de-li-SIÖZ ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Como una arepa sabrosa',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je mange une arepa délicieuse.',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'palabras': [
        'délicieuse',
        'arepa',
        'une',
        'mange',
        'Je',
      ],
      'respuesta_correcta': 'Je mange une arepa délicieuse',
      'contexto_es': 'Como una arepa sabrosa',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ensuite je me repose.',
      'respuesta_correcta': 'Ensuite je me repose.',
      'fonetica': '[ an-SUIT ye me re-POZ ]',
      'traduccion_pregunta': 'Después descanso.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Después descanso',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ensuite je me repose.',
      'traduccion_pregunta': 'Después descanso.',
      'palabras': [
        'repose',
        'me',
        'je',
        'Ensuite',
      ],
      'respuesta_correcta': 'Ensuite je me repose',
      'contexto_es': 'Después descanso',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "J'écoute de la bonne musique",
        'Je vais au cours de salsa',
        'Je fais un entraînement intense pour la poitrine et les épaules',
        'Je rentre à la maison et je bois un jus frais',
        'Je mange une arepa délicieuse',
        'Ensuite je me repose',
      ],
      'parejas_espanol': [
        'Escucho buena música',
        'Voy a la clase de salsa',
        'Hago un entrenamiento intenso de pecho y hombros',
        'Llego a casa y tomo un jugo fresco',
        'Como una arepa sabrosa',
        'Después descanso',
      ],
      'contexto_es': 'Toca cada frase en francés para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Llego a casa y tomo un jugo fresco"?',
      'traduccion_pregunta': 'Je rentre à la maison et je bois un jus frais = Llego a casa y tomo un jugo fresco',
      'respuesta_correcta': 'Je rentre à la maison et je bois un jus frais',
      'opciones': [
        'Je rentre à la maison et je bois un jus frais',
        'Je vais au cours de salsa',
        "J'écoute de la bonne musique",
        'Ensuite je me repose',
      ],
      'contexto_es': 'Je rentre à la maison et je bois un jus frais [ ye RANTR a la me-ZON e ye BUA an YÜ FRE ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je mange une arepa délicieuse.',
      'respuesta_correcta': 'Je mange une arepa délicieuse.',
      'fonetica': '[ ye MANY ün a-RE-pa de-li-SIÖZ ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je fais un entraînement intense pour la poitrine et les épaules.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'entraînement',
        'épaules',
        'et',
        'fais',
        'intense',
        'Je',
        'la',
        'les',
        'poitrine',
        'pour',
        'un',
      ],
      'respuesta_correcta': 'Je fais un entraînement intense pour la poitrine et les épaules',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je vais au cours de salsa.',
      'respuesta_correcta': 'Je vais au cours de salsa.',
      'fonetica': '[ ye VE o KUR de SAL-sa ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ensuite je me repose.',
      'respuesta_correcta': 'Ensuite je me repose.',
      'fonetica': '[ an-SUIT ye me re-POZ ]',
      'traduccion_pregunta': 'Después descanso.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'écoute de la bonne musique.",
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'bonne',
        'de',
        "J'écoute",
        'la',
        'musique',
      ],
      'respuesta_correcta': "J'écoute de la bonne musique",
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je fais un entraînement intense pour la poitrine et les épaules.',
      'respuesta_correcta': 'Je fais un entraînement intense pour la poitrine et les épaules.',
      'fonetica': '[ ye FE an an-tren-MAN an-TANS pur la pua-TRIN e le-ze-POL ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Voy a la clase de salsa"?',
      'traduccion_pregunta': 'Je vais au cours de salsa = Voy a la clase de salsa',
      'respuesta_correcta': 'Je vais au cours de salsa',
      'opciones': [
        'Je vais au cours de salsa',
        "J'écoute de la bonne musique",
        'Ensuite je me repose',
        'Je rentre à la maison et je bois un jus frais',
      ],
      'contexto_es': 'Je vais au cours de salsa [ ye VE o KUR de SAL-sa ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je rentre à la maison et je bois un jus frais.',
      'respuesta_correcta': 'Je rentre à la maison et je bois un jus frais.',
      'fonetica': '[ ye RANTR a la me-ZON e ye BUA an YÜ FRE ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "J'écoute de la bonne musique. Je vais au cours de salsa.",
      'respuesta_correcta': "J'écoute de la bonne musique. Je vais au cours de salsa.",
      'fonetica': '[ ye-KUT de la BON mü-ZIK · ye VE o KUR de SAL-sa ]',
      'traduccion_pregunta': 'Escucho buena música. Voy a la clase de salsa.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Je fais un entraînement intense pour la poitrine et les épaules. Je rentre à la maison et je bois un jus frais.',
      'respuesta_correcta': 'Je fais un entraînement intense pour la poitrine et les épaules. Je rentre à la maison et je bois un jus frais.',
      'fonetica': '[ ye FE an an-tren-MAN an-TANS pur la pua-TRIN e le-ze-POL · ye RANTR a la me-ZON e ye BUA an YÜ FRE ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros. Llego a casa y tomo un jugo fresco.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Je mange une arepa délicieuse. Ensuite je me repose.',
      'respuesta_correcta': 'Je mange une arepa délicieuse. Ensuite je me repose.',
      'fonetica': '[ ye MANY ün a-RE-pa de-li-SIÖZ · an-SUIT ye me re-POZ ]',
      'traduccion_pregunta': 'Como una arepa sabrosa. Después descanso.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
