import '../../../models/lesson.dart';

// MI ESTUDIO · Running Late (A2 · barbería · cliente: Santiago)
// Estructura de BARBER ZONE A1 · L13 (la más reciente con palabras nuevas):
// pronunciación de frase completa + opciones (3, en inglés), ordenar,
// completar (3 opciones), parejas y diálogo final de un intercambio.
// Sin 'escuchar' ni 'traducir' (A1 no los usa). Números con letras.
//
// Frases NUEVAS (5):
//   1. I'm running late               [ aim RA-nin LEIT ]
//   2. I'm running ten minutes late   [ aim RA-nin TEN MI-nets LEIT ]
//   3. No worries                     [ nou UO-ris ]
//   4. I'll be there soon             [ ail bi DER SUUN ]
//   5. I'll text you                  [ ail TEKST iu ]
//
// Repaso (fonéticas de las lecciones A1): Wait [ UEIT ] · Minutes [ MI-nets ]
// · No problem [ nou PROB-lem ] · Please wait [ plis UEIT ] · Of course
// [ of KORS ] · Good morning [ gud MOR-ning ] · Thank you [ ZANK iu ].
// "Santiago" es nombre propio.
//
// Diálogo de la escena (EJ 20 practica el intercambio 2, formato A1):
//   Santiago: Hello! Good morning.          — ¡Hola! Buenos días.
//   You: Good morning! Sorry, I'm running late.
//                                           — ¡Buenos días! Perdón, voy retrasado.
//   Santiago: No worries.                   — No pasa nada.
//   You: I'm running ten minutes late. I'll be there soon. I'll text you.
//        — Voy diez minutos retrasado. Llegaré pronto. Te escribiré.
//   Santiago: Of course.                    — Claro.

const labLessonRunningLate = Lesson(
  id: 3,
  title: 'Running Late',
  description: 'Avisa a tu cliente de que vas retrasado',
  emoji: '⏰',
  level: Level.A2,
  descripcionEs:
      'Vas tarde a la cita con Santiago. Aprenderás a avisar de que vas '
      'retrasado, decir cuántos minutos, tranquilizar y prometer que '
      'escribirás.',
  motivacionEs:
      '¡Con estas 5 frases avisas a tiempo y tu cliente te espera tranquilo! ⏰',
  exercises: [

    // ── EJ 01 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Minutos"?',
      'traduccion_pregunta': 'Minutes = Minutos',
      'respuesta_correcta': 'Minutes',
      'opciones': ['Minutes', 'Wait', 'Of course'],
      'contexto_es': 'Minutes [ MI-nets ]',
    },

    // ── EJ 02 · PAREJAS (repaso) ──────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Wait',
        'Minutes',
        'No problem',
        'Please wait',
      ],
      'parejas_espanol': [
        'Esperar',
        'Minutos',
        'No hay problema',
        'Espere, por favor',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 03 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Claro"?',
      'traduccion_pregunta': 'Of course = Claro',
      'respuesta_correcta': 'Of course',
      'opciones': ['Of course', 'No problem', 'Please wait'],
      'contexto_es': 'Of course [ of KORS ]',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 frase 1 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': "Good morning! I'm running late.",
      'respuesta_correcta': "Good morning! I'm running late.",
      'fonetica': '[ gud MOR-ning · aim RA-nin LEIT ]',
      'traduccion_pregunta': '¡Buenos días! Voy retrasado.',
      'es_palabra_nueva': true,
      'contexto_es': "Nueva: I'm running late = Voy retrasado",
    },

    // ── EJ 05 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Voy retrasado"?',
      'traduccion_pregunta': "I'm running late = Voy retrasado",
      'respuesta_correcta': "I'm running late",
      'opciones': ["I'm running late", 'Please wait', 'No problem'],
      'contexto_es': 'Running late = ir retrasado',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 frase 2 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': "Please wait. I'm running ten minutes late.",
      'respuesta_correcta': "Please wait. I'm running ten minutes late.",
      'fonetica': '[ plis UEIT · aim RA-nin TEN MI-nets LEIT ]',
      'traduccion_pregunta': 'Espere, por favor. Voy diez minutos retrasado.',
      'es_palabra_nueva': true,
      'contexto_es':
          "Nueva: I'm running ten minutes late = Voy diez minutos retrasado",
    },

    // ── EJ 07 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Voy diez minutos retrasado"?',
      'traduccion_pregunta':
          "I'm running ten minutes late = Voy diez minutos retrasado",
      'respuesta_correcta': "I'm running ten minutes late",
      'opciones': [
        "I'm running ten minutes late",
        "I'm running late",
        'Minutes',
      ],
      'contexto_es': 'Ten minutes = diez minutos',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 frase 3 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'No worries. Thank you!',
      'respuesta_correcta': 'No worries. Thank you!',
      'fonetica': '[ nou UO-ris · ZANK iu ]',
      'traduccion_pregunta': 'No pasa nada. ¡Gracias!',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: No worries = No pasa nada',
    },

    // ── EJ 09 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige la respuesta del cliente',
      'quien_habla': 'Practica',
      'pregunta': 'Tú: "I\'m running late." ¿Qué responde Santiago?',
      'traduccion_pregunta': 'Voy retrasado. — No pasa nada.',
      'respuesta_correcta': 'No worries.',
      'opciones': ['No worries.', 'Minutes.', "I'm running late."],
      'contexto_es': 'Santiago te tranquiliza',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 frase 4 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': "No worries. I'll be there soon.",
      'respuesta_correcta': "No worries. I'll be there soon.",
      'fonetica': '[ nou UO-ris · ail bi DER SUUN ]',
      'traduccion_pregunta': 'No pasa nada. Llegaré pronto.',
      'es_palabra_nueva': true,
      'contexto_es': "Nueva: I'll be there soon = Llegaré pronto",
    },

    // ── EJ 11 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Llegaré pronto"?',
      'traduccion_pregunta': "I'll be there soon = Llegaré pronto",
      'respuesta_correcta': "I'll be there soon",
      'opciones': ["I'll be there soon", 'No worries', "I'm running late"],
      'contexto_es': 'Soon = pronto',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 frase 5 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': "I'll be there soon. I'll text you.",
      'respuesta_correcta': "I'll be there soon. I'll text you.",
      'fonetica': '[ ail bi DER SUUN · ail TEKST iu ]',
      'traduccion_pregunta': 'Llegaré pronto. Te escribiré.',
      'es_palabra_nueva': true,
      'contexto_es': "Nueva: I'll text you = Te escribiré",
    },

    // ── EJ 13 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Te escribiré"?',
      'traduccion_pregunta': "I'll text you = Te escribiré",
      'respuesta_correcta': "I'll text you",
      'opciones': ["I'll text you", "I'll be there soon", 'Thank you'],
      'contexto_es': 'Text = escribir un mensaje',
    },

    // ── EJ 14 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "No pasa nada"?',
      'traduccion_pregunta': 'No worries = No pasa nada',
      'respuesta_correcta': 'No worries',
      'opciones': ['No worries', "I'll text you", "I'm running late"],
      'contexto_es': 'No worries = no pasa nada',
    },

    // ── EJ 15 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le dices',
      'frase': "I'm running late.",
      'traduccion_pregunta': 'Voy retrasado.',
      'palabras': ['late', 'running', "I'm"],
      'respuesta_correcta': "I'm running late",
      'contexto_es': "I'm running + late",
    },

    // ── EJ 16 · COMPLETAR ─────────────────────────────────────────────────
    {
      'tipo': 'completar',
      'instruccion': 'Completa la frase',
      'quien_habla': 'Tú le dices',
      'frase': "I'll be ___ soon.",
      'traduccion_pregunta': 'Llegaré pronto.',
      'respuesta_correcta': 'there',
      'opciones': ['there', 'late', 'text'],
      'contexto_es': "I'll be there = llegaré",
    },

    // ── EJ 17 · ORDENAR (traduce al inglés) ───────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Traduce al inglés ordenando las palabras',
      'quien_habla': 'Tú le dices',
      'frase': "I'll text you.",
      'traduccion_pregunta': 'Te escribiré.',
      'palabras': ['you', 'text', "I'll"],
      'respuesta_correcta': "I'll text you",
      'contexto_es': "I'll + text + you",
    },

    // ── EJ 18 · PAREJAS (las 5 frases nuevas) ─────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "I'm running late",
        "I'm running ten minutes late",
        'No worries',
        "I'll be there soon",
        "I'll text you",
      ],
      'parejas_espanol': [
        'Voy retrasado',
        'Voy diez minutos retrasado',
        'No pasa nada',
        'Llegaré pronto',
        'Te escribiré',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 19 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le dices',
      'frase': "I'm running ten minutes late.",
      'traduccion_pregunta': 'Voy diez minutos retrasado.',
      'palabras': ['late', 'minutes', 'ten', 'running', "I'm"],
      'respuesta_correcta': "I'm running ten minutes late",
      'contexto_es': "I'm running + ten minutes + late",
    },

    // ── EJ 20 · DIÁLOGO FINAL ─────────────────────────────────────────────
    {
      'tipo': 'dialogo',
      'instruccion': 'Santiago te tranquiliza — ¿qué le respondes?',
      'quien_habla': '¡Tu cliente Santiago! 🏆',
      'frase': 'No worries.',
      'traduccion_pregunta': 'No pasa nada.',
      'cliente_dice': 'No worries.',
      'traduccion_cliente': 'No pasa nada.',
      'respuesta_correcta':
          "I'm running ten minutes late. I'll be there soon. I'll text you.",
      'traduccion_respuesta':
          'Voy diez minutos retrasado. Llegaré pronto. Te escribiré.',
      'opciones_barbero': [
        "I'm running ten minutes late. I'll be there soon. I'll text you.",
        'Of course. Please wait.',
        'Minutes. Thank you!',
      ],
      'contexto_es': 'Avisas a Santiago de cuánto vas a tardar',
    },

  ],
);
