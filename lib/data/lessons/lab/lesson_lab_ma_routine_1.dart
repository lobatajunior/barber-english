import '../../../models/lesson.dart';

// MI ESTUDIO · Ma routine 1 (A1 · francés · rutina de la mañana)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Je commence ma journée à huit heures et quart [ ye ko-MANS ma yur-NE a ui-TÖR e KAR ]
//   Je commence ma journée avec gratitude        [ ye ko-MANS ma yur-NE a-VEK gra-ti-TÜD ]
//   Je marche jusqu'à l'arrêt de bus             [ ye MARSH yüs-KA la-RE de BÜS ]
//   J'apprécie la brise du matin                 [ ya-pre-SI la BRIZ dü ma-TAN ]
//   Je parle avec mes clients en anglais et en espagnol [ ye PARL a-VEK me kli-AN an an-GLE e an es-pa-ÑOL ]
//   Pendant ma pause je médite et je prie        [ pan-DAN ma POZ ye me-DIT e ye PRI ]
//
// Repaso (EJ 01-03): P6-P9 de 'À propos de moi 2' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMaRoutine1 = Lesson(
  id: 22,
  title: 'Ma routine 1',
  voz: 'hombre',
  description: 'Cuenta en francés cómo empieza tu día',
  emoji: '⏰',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'fr',
  descripcionEs:
      'Aprenderás a contar en francés cómo empiezas el día: la hora, la '
      'gratitud, el camino al autobús, la brisa, tus clientes y tu descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu mañana en francés! ⏰',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "J'adore danser la salsa et la bachata",
        "J'aime rencontrer de nouvelles personnes",
        "Chaque jour j'entraîne mon corps et mon esprit",
        'Je parle à Dieu',
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Cada día entreno mi cuerpo y mi mente',
        'Hablo con Dios',
      ],
      'contexto_es': 'Toca cada expresión en francés para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': "J'aime rencontrer de nouvelles personnes = Me gusta conocer gente nueva",
      'respuesta_correcta': "J'aime rencontrer de nouvelles personnes",
      'opciones': [
        "J'aime rencontrer de nouvelles personnes",
        "Chaque jour j'entraîne mon corps et mon esprit",
        'Je parle à Dieu',
        "J'adore danser la salsa et la bachata",
      ],
      'contexto_es': "J'aime rencontrer de nouvelles personnes [ yem ran-kon-TRE de nu-VEL per-SON ]",
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle à Dieu.',
      'respuesta_correcta': 'Je parle à Dieu.',
      'fonetica': '[ ye parl a DIÖ ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je commence ma journée à huit heures et quart.',
      'respuesta_correcta': 'Je commence ma journée à huit heures et quart.',
      'fonetica': '[ ye ko-MANS ma yur-NE a ui-TÖR e KAR ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je commence ma journée à huit heures et quart.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'quart',
        'et',
        'heures',
        'huit',
        'à',
        'journée',
        'ma',
        'commence',
        'Je',
      ],
      'respuesta_correcta': 'Je commence ma journée à huit heures et quart',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je commence ma journée avec gratitude.',
      'respuesta_correcta': 'Je commence ma journée avec gratitude.',
      'fonetica': '[ ye ko-MANS ma yur-NE a-VEK gra-ti-TÜD ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo el día con gratitud',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je commence ma journée avec gratitude.',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'palabras': [
        'gratitude',
        'avec',
        'journée',
        'ma',
        'commence',
        'Je',
      ],
      'respuesta_correcta': 'Je commence ma journée avec gratitude',
      'contexto_es': 'Empiezo el día con gratitud',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Je marche jusqu'à l'arrêt de bus.",
      'respuesta_correcta': "Je marche jusqu'à l'arrêt de bus.",
      'fonetica': '[ ye MARSH yüs-KA la-RE de BÜS ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Camino hasta la parada del autobús',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Je marche jusqu'à l'arrêt de bus.",
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'bus',
        'de',
        "l'arrêt",
        "jusqu'à",
        'marche',
        'Je',
      ],
      'respuesta_correcta': "Je marche jusqu'à l'arrêt de bus",
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'apprécie la brise du matin.",
      'respuesta_correcta': "J'apprécie la brise du matin.",
      'fonetica': '[ ya-pre-SI la BRIZ dü ma-TAN ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Disfruto de la brisa de la mañana',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'apprécie la brise du matin.",
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'palabras': [
        'matin',
        'du',
        'brise',
        'la',
        "J'apprécie",
      ],
      'respuesta_correcta': "J'apprécie la brise du matin",
      'contexto_es': 'Disfruto de la brisa de la mañana',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle avec mes clients en anglais et en espagnol.',
      'respuesta_correcta': 'Je parle avec mes clients en anglais et en espagnol.',
      'fonetica': '[ ye PARL a-VEK me kli-AN an an-GLE e an es-pa-ÑOL ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle avec mes clients en anglais et en espagnol.',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'palabras': [
        'espagnol',
        'en',
        'et',
        'anglais',
        'en',
        'clients',
        'mes',
        'avec',
        'parle',
        'Je',
      ],
      'respuesta_correcta': 'Je parle avec mes clients en anglais et en espagnol',
      'contexto_es': 'Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Pendant ma pause je médite et je prie.',
      'respuesta_correcta': 'Pendant ma pause je médite et je prie.',
      'fonetica': '[ pan-DAN ma POZ ye me-DIT e ye PRI ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: En mi descanso medito y oro',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Pendant ma pause je médite et je prie.',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'palabras': [
        'prie',
        'je',
        'et',
        'médite',
        'je',
        'pause',
        'ma',
        'Pendant',
      ],
      'respuesta_correcta': 'Pendant ma pause je médite et je prie',
      'contexto_es': 'En mi descanso medito y oro',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Je commence ma journée à huit heures et quart',
        'Je commence ma journée avec gratitude',
        "Je marche jusqu'à l'arrêt de bus",
        "J'apprécie la brise du matin",
        'Je parle avec mes clients en anglais et en espagnol',
        'Pendant ma pause je médite et je prie',
      ],
      'parejas_espanol': [
        'Empiezo mi día a las ocho y cuarto',
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
        'En mi descanso medito y oro',
      ],
      'contexto_es': 'Toca cada frase en francés para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Disfruto de la brisa de la mañana"?',
      'traduccion_pregunta': "J'apprécie la brise du matin = Disfruto de la brisa de la mañana",
      'respuesta_correcta': "J'apprécie la brise du matin",
      'opciones': [
        "J'apprécie la brise du matin",
        'Je commence ma journée avec gratitude',
        'Je commence ma journée à huit heures et quart',
        'Pendant ma pause je médite et je prie',
      ],
      'contexto_es': "J'apprécie la brise du matin [ ya-pre-SI la BRIZ dü ma-TAN ]",
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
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

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Je marche jusqu'à l'arrêt de bus.",
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'bus',
        'de',
        'Je',
        "jusqu'à",
        "l'arrêt",
        'marche',
      ],
      'respuesta_correcta': "Je marche jusqu'à l'arrêt de bus",
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je commence ma journée avec gratitude.',
      'respuesta_correcta': 'Je commence ma journée avec gratitude.',
      'fonetica': '[ ye ko-MANS ma yur-NE a-VEK gra-ti-TÜD ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Pendant ma pause je médite et je prie.',
      'respuesta_correcta': 'Pendant ma pause je médite et je prie.',
      'fonetica': '[ pan-DAN ma POZ ye me-DIT e ye PRI ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je commence ma journée à huit heures et quart.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'à',
        'commence',
        'et',
        'heures',
        'huit',
        'Je',
        'journée',
        'ma',
        'quart',
      ],
      'respuesta_correcta': 'Je commence ma journée à huit heures et quart',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Je marche jusqu'à l'arrêt de bus.",
      'respuesta_correcta': "Je marche jusqu'à l'arrêt de bus.",
      'fonetica': '[ ye MARSH yüs-KA la-RE de BÜS ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Empiezo el día con gratitud"?',
      'traduccion_pregunta': 'Je commence ma journée avec gratitude = Empiezo el día con gratitud',
      'respuesta_correcta': 'Je commence ma journée avec gratitude',
      'opciones': [
        'Je commence ma journée avec gratitude',
        'Je commence ma journée à huit heures et quart',
        'Pendant ma pause je médite et je prie',
        "J'apprécie la brise du matin",
      ],
      'contexto_es': 'Je commence ma journée avec gratitude [ ye ko-MANS ma yur-NE a-VEK gra-ti-TÜD ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'apprécie la brise du matin.",
      'respuesta_correcta': "J'apprécie la brise du matin.",
      'fonetica': '[ ya-pre-SI la BRIZ dü ma-TAN ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Je commence ma journée à huit heures et quart. Je commence ma journée avec gratitude.',
      'respuesta_correcta': 'Je commence ma journée à huit heures et quart. Je commence ma journée avec gratitude.',
      'fonetica': '[ ye ko-MANS ma yur-NE a ui-TÖR e KAR · ye ko-MANS ma yur-NE a-VEK gra-ti-TÜD ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto. Empiezo el día con gratitud.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "Je marche jusqu'à l'arrêt de bus. J'apprécie la brise du matin.",
      'respuesta_correcta': "Je marche jusqu'à l'arrêt de bus. J'apprécie la brise du matin.",
      'fonetica': '[ ye MARSH yüs-KA la-RE de BÜS · ya-pre-SI la BRIZ dü ma-TAN ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús. Disfruto de la brisa de la mañana.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle avec mes clients en anglais et en espagnol. Pendant ma pause je médite et je prie.',
      'respuesta_correcta': 'Je parle avec mes clients en anglais et en espagnol. Pendant ma pause je médite et je prie.',
      'fonetica': '[ ye PARL a-VEK me kli-AN an an-GLE e an es-pa-ÑOL · pan-DAN ma POZ ye me-DIT e ye PRI ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español. En mi descanso medito y oro.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
