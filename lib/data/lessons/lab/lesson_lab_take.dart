import '../../../models/lesson.dart';

// MI ESTUDIO · L5 Take (A2 · calle / social · personaje: Ana)
// Orden y contenido fijados por Junior. Formato de 'Can I get you...?'
// (que copia BARBER ZONE A1 · L13). Números con letras.
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   1. It takes twenty minutes            [ it TEIKS TUEN-ti MI-nets ]
//   2. I'll take the metro                [ ail TEIK de ME-tro ]
//   3. How long does it take?             [ jau LONG das it TEIK ]
//   4. I'm on my way                      [ aim on mai UEI ]
//   5. It takes ten minutes to get there  [ it TEIKS ten MI-nets tu get DER ]
//
// Repaso (fonéticas existentes): Minutes [ MI-nets ] · Wait [ UEIT ] ·
// Please wait [ plis UEIT ] · No problem [ nou PROB-lem ].

const labLessonTake = Lesson(
  id: 6,
  title: 'Take',
  description: 'Di cuánto tardas y cómo vas a llegar',
  emoji: '🚇',
  level: Level.A2,
  descripcionEs:
      'Quedas con Ana. Aprenderás a usar "take" para decir cuánto se tarda, '
      'en qué vas a ir y que ya estás de camino.',
  motivacionEs: '¡Con "take" ya puedes organizar cualquier trayecto! 🚇',
  exercises: [

    // ── EJ 01 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Minutos"?',
      'traduccion_pregunta': 'Minutes = Minutos',
      'respuesta_correcta': 'Minutes',
      'opciones': ['Minutes', 'Wait', 'Welcome', 'Please wait'],
      'contexto_es': 'Minutes [ MI-nets ]',
    },

    // ── EJ 02 · PAREJAS (repaso) ──────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Minutes',
        'Wait',
        'Please wait',
        'No problem',
      ],
      'parejas_espanol': [
        'Minutos',
        'Esperar',
        'Espera por favor',
        'No hay problema',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Repaso — pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': 'No problem.',
      'respuesta_correcta': 'No problem.',
      'fonetica': '[ nou PROB-lem ]',
      'traduccion_pregunta': 'No hay problema.',
      'contexto_es': 'Le dices a Ana que no pasa nada',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 frase 1 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': 'It takes twenty minutes.',
      'respuesta_correcta': 'It takes twenty minutes.',
      'fonetica': '[ it TEIKS TUEN-ti MI-nets ]',
      'traduccion_pregunta': 'Tarda veinte minutos.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: It takes + tiempo = tarda + tiempo',
    },

    // ── EJ 05 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Ana dice',
      'frase': 'It takes twenty minutes.',
      'traduccion_pregunta': 'Tarda veinte minutos.',
      'palabras': ['minutes', 'twenty', 'takes', 'It'],
      'respuesta_correcta': 'It takes twenty minutes',
      'contexto_es': 'It takes + twenty minutes',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 frase 2 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'll take the metro.",
      'respuesta_correcta': "I'll take the metro.",
      'fonetica': '[ ail TEIK de ME-tro ]',
      'traduccion_pregunta': 'Iré en metro.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Take the metro = ir en metro',
    },

    // ── EJ 07 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'll take the metro.",
      'traduccion_pregunta': 'Iré en metro.',
      'palabras': ['metro', 'the', 'take', "I'll"],
      'respuesta_correcta': "I'll take the metro",
      'contexto_es': "I'll take + the metro",
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 frase 3 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'How long does it take?',
      'respuesta_correcta': 'How long does it take?',
      'fonetica': '[ jau LONG das it TEIK ]',
      'traduccion_pregunta': '¿Cuánto se tarda?',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: How long = cuánto tiempo',
    },

    // ── EJ 09 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'How long does it take?',
      'traduccion_pregunta': '¿Cuánto se tarda?',
      'palabras': ['take', 'it', 'does', 'long', 'How'],
      'respuesta_correcta': 'How long does it take',
      'contexto_es': 'How long + does it take',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 frase 4 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm on my way.",
      'respuesta_correcta': "I'm on my way.",
      'fonetica': '[ aim on mai UEI ]',
      'traduccion_pregunta': 'Estoy de camino.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: On my way = de camino',
    },

    // ── EJ 11 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm on my way.",
      'traduccion_pregunta': 'Estoy de camino.',
      'palabras': ['way', 'my', 'on', "I'm"],
      'respuesta_correcta': "I'm on my way",
      'contexto_es': "I'm + on my way",
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 frase 5 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': 'It takes ten minutes to get there.',
      'respuesta_correcta': 'It takes ten minutes to get there.',
      'fonetica': '[ it TEIKS ten MI-nets tu get DER ]',
      'traduccion_pregunta': 'Se tarda diez minutos en llegar.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: To get there = en llegar',
    },

    // ── EJ 13 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Ana dice',
      'frase': 'It takes ten minutes to get there.',
      'traduccion_pregunta': 'Se tarda diez minutos en llegar.',
      'palabras': ['there', 'get', 'to', 'minutes', 'ten', 'takes', 'It'],
      'respuesta_correcta': 'It takes ten minutes to get there',
      'contexto_es': 'It takes ten minutes + to get there',
    },

    // ── EJ 14 · PAREJAS (las 5 frases nuevas) ─────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'It takes twenty minutes',
        "I'll take the metro",
        'How long does it take?',
        "I'm on my way",
        'It takes ten minutes to get there',
      ],
      'parejas_espanol': [
        'Tarda veinte minutos',
        'Iré en metro',
        '¿Cuánto se tarda?',
        'Estoy de camino',
        'Se tarda diez minutos en llegar',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 15 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'How long does it take?',
      'respuesta_correcta': 'How long does it take?',
      'fonetica': '[ jau LONG das it TEIK ]',
      'traduccion_pregunta': '¿Cuánto se tarda?',
      'contexto_es': 'Le preguntas a Ana cuánto se tarda',
    },

    // ── EJ 16 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Ana dice',
      'frase': 'It takes ten minutes to get there.',
      'traduccion_pregunta': 'Se tarda diez minutos en llegar.',
      'palabras': ['minutes', 'It', 'get', 'ten', 'there', 'takes', 'to'],
      'respuesta_correcta': 'It takes ten minutes to get there',
      'contexto_es': 'It takes ten minutes + to get there',
    },

    // ── EJ 17 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm on my way.",
      'respuesta_correcta': "I'm on my way.",
      'fonetica': '[ aim on mai UEI ]',
      'traduccion_pregunta': 'Estoy de camino.',
      'contexto_es': 'Avisas a Ana de que ya vas',
    },

    // ── EJ 18 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'll take the metro.",
      'traduccion_pregunta': 'Iré en metro.',
      'palabras': ['take', 'metro', "I'll", 'the'],
      'respuesta_correcta': "I'll take the metro",
      'contexto_es': "I'll take + the metro",
    },

    // ── EJ 19 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': 'It takes ten minutes to get there.',
      'respuesta_correcta': 'It takes ten minutes to get there.',
      'fonetica': '[ it TEIKS ten MI-nets tu get DER ]',
      'traduccion_pregunta': 'Se tarda diez minutos en llegar.',
      'contexto_es': 'Ana te dice cuánto se tarda',
    },

    // ── EJ 20 · DIÁLOGO FINAL ─────────────────────────────────────────────
    {
      'tipo': 'dialogo',
      'instruccion': 'Le preguntas a Ana cuánto se tarda — ¿qué responde?',
      'quien_habla': '¡Tu trayecto con Ana! 🏆',
      'frase': 'How long does it take?',
      'traduccion_pregunta': '¿Cuánto se tarda?',
      'cliente_dice': 'How long does it take?',
      'traduccion_cliente': '¿Cuánto se tarda?',
      'respuesta_correcta': 'It takes twenty minutes.',
      'traduccion_respuesta': 'Tarda veinte minutos.',
      'opciones_barbero': [
        'It takes twenty minutes.',
        'Welcome.',
        'Nice to meet you.',
        'Of course.',
      ],
      'contexto_es': 'Ana te dice cuánto se tarda',
    },

  ],
);
