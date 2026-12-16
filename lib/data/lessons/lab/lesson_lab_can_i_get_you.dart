import '../../../models/lesson.dart';

// MI ESTUDIO · Can I get you...? (A2 · barbería · cliente: Santiago)
// Orden y contenido fijados por Junior. Formato de datos copiado de
// BARBER ZONE A1 · L13 (pronunciacion, ordenar, parejas, opciones, dialogo).
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   1. Can I get you a coffee?        [ kan ai GET iu a KO-fi ]
//   2. Would you like some water?     [ wud iu LAIK sam UO-ter ]
//   3. That would be great            [ dat wud bi GREIT ]
//   4. I'm good, thanks               [ aim GUD zanks ]
//   5. Can I get you anything else?   [ kan ai GET iu EN-i-zing ELS ]
//
// Repaso (fonéticas de las lecciones A1): Please wait [ plis UEIT ] ·
// Welcome [ WEL-kom ] · No problem [ nou PROB-lem ] · Of course [ of KORS ]
// · Good morning [ gud MOR-ning ].
//
// Diálogo de la escena (EJ 20 practica el intercambio 1, formato A1):
//   You: Good morning! Welcome. Can I get you a coffee?
//        — ¡Buenos días! Bienvenido. ¿Te traigo un café?
//   Santiago: I'm good, thanks.            — Estoy bien, gracias.
//   You: Would you like some water?        — ¿Quieres un poco de agua?
//   Santiago: That would be great.         — Sería genial.
//   You: Can I get you anything else?      — ¿Te traigo algo más?
//   Santiago: I'm good, thanks.            — Estoy bien, gracias.

const labLessonCanIGetYou = Lesson(
  id: 4,
  title: 'Can I get you...?',
  description: 'Ofrece café o agua a tu cliente mientras espera',
  emoji: '☕',
  level: Level.A2,
  descripcionEs:
      'Santiago llega a la barbería. Aprenderás a ofrecerle café o agua, '
      'a preguntarle si quiere algo más y a entender sus respuestas.',
  motivacionEs:
      '¡Con estas 5 frases atiendes a tu cliente como un profesional! ☕',
  exercises: [

    // ── EJ 01 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Claro"?',
      'traduccion_pregunta': 'Of course = Claro',
      'respuesta_correcta': 'Of course',
      'opciones': ['Of course', 'Wait', 'Welcome', 'Minutes'],
      'contexto_es': 'Of course [ of KORS ]',
    },

    // ── EJ 02 · PAREJAS (repaso) ──────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Welcome',
        'Please wait',
        'No problem',
        'Of course',
      ],
      'parejas_espanol': [
        'Bienvenido',
        'Espera por favor',
        'No hay problema',
        'Claro',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Repaso — pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': 'Please wait.',
      'respuesta_correcta': 'Please wait.',
      'fonetica': '[ plis UEIT ]',
      'traduccion_pregunta': 'Espera por favor.',
      'contexto_es': 'El cliente espera su turno',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 frase 1 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Can I get you a coffee?',
      'respuesta_correcta': 'Can I get you a coffee?',
      'fonetica': '[ kan ai GET iu a KO-fi ]',
      'traduccion_pregunta': '¿Te traigo un café?',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Can I get you...? = ¿Te traigo...?',
    },

    // ── EJ 05 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Can I get you a coffee?',
      'traduccion_pregunta': '¿Te traigo un café?',
      'palabras': ['coffee', 'a', 'you', 'get', 'I', 'Can'],
      'respuesta_correcta': 'Can I get you a coffee',
      'contexto_es': 'Can I get you + a coffee',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 frase 2 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Would you like some water?',
      'respuesta_correcta': 'Would you like some water?',
      'fonetica': '[ wud iu LAIK sam UO-ter ]',
      'traduccion_pregunta': '¿Quieres un poco de agua?',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Some water = un poco de agua',
    },

    // ── EJ 07 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Would you like some water?',
      'traduccion_pregunta': '¿Quieres un poco de agua?',
      'palabras': ['water', 'some', 'like', 'you', 'Would'],
      'respuesta_correcta': 'Would you like some water',
      'contexto_es': 'Would you like + some water',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 frase 3 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'That would be great.',
      'respuesta_correcta': 'That would be great.',
      'fonetica': '[ dat wud bi GREIT ]',
      'traduccion_pregunta': 'Sería genial.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: el cliente acepta lo que le ofreces',
    },

    // ── EJ 09 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'That would be great.',
      'traduccion_pregunta': 'Sería genial.',
      'palabras': ['great', 'be', 'would', 'That'],
      'respuesta_correcta': 'That would be great',
      'contexto_es': 'That would be + great',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 frase 4 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': "I'm good, thanks.",
      'respuesta_correcta': "I'm good, thanks.",
      'fonetica': '[ aim GUD zanks ]',
      'traduccion_pregunta': 'Estoy bien, gracias.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: el cliente dice que no necesita nada',
    },

    // ── EJ 11 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': "I'm good, thanks.",
      'traduccion_pregunta': 'Estoy bien, gracias.',
      'palabras': ['thanks', 'good,', "I'm"],
      'respuesta_correcta': "I'm good, thanks",
      'contexto_es': "I'm good + thanks",
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 frase 5 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Can I get you anything else?',
      'respuesta_correcta': 'Can I get you anything else?',
      'fonetica': '[ kan ai GET iu EN-i-zing ELS ]',
      'traduccion_pregunta': '¿Te traigo algo más?',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Anything else = algo más',
    },

    // ── EJ 13 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Can I get you anything else?',
      'traduccion_pregunta': '¿Te traigo algo más?',
      'palabras': ['else', 'anything', 'you', 'get', 'I', 'Can'],
      'respuesta_correcta': 'Can I get you anything else',
      'contexto_es': 'Can I get you + anything else',
    },

    // ── EJ 14 · PAREJAS (las 5 frases nuevas) ─────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Can I get you a coffee?',
        'Would you like some water?',
        'That would be great',
        "I'm good, thanks",
        'Can I get you anything else?',
      ],
      'parejas_espanol': [
        '¿Te traigo un café?',
        '¿Quieres un poco de agua?',
        'Sería genial',
        'Estoy bien, gracias',
        '¿Te traigo algo más?',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 15 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Would you like some water?',
      'respuesta_correcta': 'Would you like some water?',
      'fonetica': '[ wud iu LAIK sam UO-ter ]',
      'traduccion_pregunta': '¿Quieres un poco de agua?',
      'contexto_es': 'Le ofreces agua a Santiago',
    },

    // ── EJ 16 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Can I get you anything else?',
      'traduccion_pregunta': '¿Te traigo algo más?',
      'palabras': ['anything', 'Can', 'else', 'get', 'you', 'I'],
      'respuesta_correcta': 'Can I get you anything else',
      'contexto_es': 'Can I get you + anything else',
    },

    // ── EJ 17 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': "I'm good, thanks.",
      'respuesta_correcta': "I'm good, thanks.",
      'fonetica': '[ aim GUD zanks ]',
      'traduccion_pregunta': 'Estoy bien, gracias.',
      'contexto_es': 'Santiago no necesita nada más',
    },

    // ── EJ 18 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Can I get you anything else?',
      'respuesta_correcta': 'Can I get you anything else?',
      'fonetica': '[ kan ai GET iu EN-i-zing ELS ]',
      'traduccion_pregunta': '¿Te traigo algo más?',
      'contexto_es': 'Le preguntas si quiere algo más',
    },

    // ── EJ 19 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Can I get you a coffee?',
      'respuesta_correcta': 'Can I get you a coffee?',
      'fonetica': '[ kan ai GET iu a KO-fi ]',
      'traduccion_pregunta': '¿Te traigo un café?',
      'contexto_es': 'Le ofreces café a Santiago',
    },

    // ── EJ 20 · DIÁLOGO FINAL ─────────────────────────────────────────────
    {
      'tipo': 'dialogo',
      'instruccion': 'Le ofreces café a Santiago — ¿qué responde?',
      'quien_habla': '¡Tu cliente Santiago! 🏆',
      'frase': 'Good morning! Welcome. Can I get you a coffee?',
      'traduccion_pregunta': '¡Buenos días! Bienvenido. ¿Te traigo un café?',
      'cliente_dice': 'Good morning! Welcome. Can I get you a coffee?',
      'traduccion_cliente': '¡Buenos días! Bienvenido. ¿Te traigo un café?',
      'respuesta_correcta': "I'm good, thanks.",
      'traduccion_respuesta': 'Estoy bien, gracias.',
      'opciones_barbero': [
        "I'm good, thanks.",
        'Would you like some water?',
        'Please wait.',
      ],
      'contexto_es': 'Santiago responde a tu oferta',
    },

  ],
);
