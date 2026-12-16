import '../../../models/lesson.dart';

// MI ESTUDIO · L4 Are you up for it? (A2 · calle / social · personaje: Ana)
// Orden y contenido fijados por Junior. Formato de 'Can I get you...?'
// (que copia BARBER ZONE A1 · L13).
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   1. Do you feel like going out?   [ du iu FIIL laik GOU-in AUT ]
//   2. Are you up for it?            [ ar iu AP for it ]
//   3. I'm down                      [ aim DAUN ]
//   4. Maybe another time            [ MEI-bi a-NO-der TAIM ]
//   5. Sounds good                   [ SAUNDS gud ]
//
// Repaso (fonéticas existentes): No problem [ nou PROB-lem ] · Of course
// [ of KORS ] · Welcome [ WEL-kom ] · Nice to meet you [ nais tu miit IU ].

const labLessonUpForIt = Lesson(
  id: 5,
  title: 'Are you up for it?',
  description: 'Invita a Ana a salir y responde a una invitación',
  emoji: '🎉',
  level: Level.A2,
  descripcionEs:
      'Ana y tú hacen planes. Aprenderás a invitar a salir, preguntar si se '
      'anima, aceptar o dejarlo para otra ocasión.',
  motivacionEs: '¡Con estas 5 frases ya puedes hacer planes en inglés! 🎉',
  exercises: [

    // ── EJ 01 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "No hay problema"?',
      'traduccion_pregunta': 'No problem = No hay problema',
      'respuesta_correcta': 'No problem',
      'opciones': ['No problem', 'Wait', 'Welcome', 'Minutes'],
      'contexto_es': 'No problem [ nou PROB-lem ]',
    },

    // ── EJ 02 · PAREJAS (repaso) ──────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Of course',
        'No problem',
        'Welcome',
        'Nice to meet you',
      ],
      'parejas_espanol': [
        'Claro',
        'No hay problema',
        'Bienvenido',
        'Mucho gusto',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Repaso — pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': 'Nice to meet you.',
      'respuesta_correcta': 'Nice to meet you.',
      'fonetica': '[ nais tu miit IU ]',
      'traduccion_pregunta': 'Mucho gusto.',
      'contexto_es': 'Saludas a Ana',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 frase 1 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Do you feel like going out?',
      'respuesta_correcta': 'Do you feel like going out?',
      'fonetica': '[ du iu FIIL laik GOU-in AUT ]',
      'traduccion_pregunta': '¿Te apetece salir?',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Feel like = tener ganas de',
    },

    // ── EJ 05 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Do you feel like going out?',
      'traduccion_pregunta': '¿Te apetece salir?',
      'palabras': ['out', 'going', 'like', 'feel', 'you', 'Do'],
      'respuesta_correcta': 'Do you feel like going out',
      'contexto_es': 'Do you feel like + going out',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 frase 2 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Are you up for it?',
      'respuesta_correcta': 'Are you up for it?',
      'fonetica': '[ ar iu AP for it ]',
      'traduccion_pregunta': '¿Te animas?',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Up for it = con ganas de hacerlo',
    },

    // ── EJ 07 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Are you up for it?',
      'traduccion_pregunta': '¿Te animas?',
      'palabras': ['it', 'for', 'up', 'you', 'Are'],
      'respuesta_correcta': 'Are you up for it',
      'contexto_es': 'Are you + up for it',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 frase 3 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': "I'm down.",
      'respuesta_correcta': "I'm down.",
      'fonetica': '[ aim DAUN ]',
      'traduccion_pregunta': 'Me apunto.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Ana acepta el plan',
    },

    // ── EJ 09 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Ana dice',
      'frase': "I'm down.",
      'traduccion_pregunta': 'Me apunto.',
      'palabras': ['down', "I'm"],
      'respuesta_correcta': "I'm down",
      'contexto_es': "I'm + down",
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 frase 4 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': 'Maybe another time.',
      'respuesta_correcta': 'Maybe another time.',
      'fonetica': '[ MEI-bi a-NO-der TAIM ]',
      'traduccion_pregunta': 'Quizás en otra ocasión.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: para rechazar un plan con amabilidad',
    },

    // ── EJ 11 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Ana dice',
      'frase': 'Maybe another time.',
      'traduccion_pregunta': 'Quizás en otra ocasión.',
      'palabras': ['time', 'another', 'Maybe'],
      'respuesta_correcta': 'Maybe another time',
      'contexto_es': 'Maybe + another time',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 frase 5 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sounds good.',
      'respuesta_correcta': 'Sounds good.',
      'fonetica': '[ SAUNDS gud ]',
      'traduccion_pregunta': 'Me parece bien.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: para decir que estás de acuerdo',
    },

    // ── EJ 13 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sounds good.',
      'traduccion_pregunta': 'Me parece bien.',
      'palabras': ['good', 'Sounds'],
      'respuesta_correcta': 'Sounds good',
      'contexto_es': 'Sounds + good',
    },

    // ── EJ 14 · PAREJAS (las 5 frases nuevas) ─────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Do you feel like going out?',
        'Are you up for it?',
        "I'm down",
        'Maybe another time',
        'Sounds good',
      ],
      'parejas_espanol': [
        '¿Te apetece salir?',
        '¿Te animas?',
        'Me apunto',
        'Quizás en otra ocasión',
        'Me parece bien',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 15 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': 'Maybe another time.',
      'respuesta_correcta': 'Maybe another time.',
      'fonetica': '[ MEI-bi a-NO-der TAIM ]',
      'traduccion_pregunta': 'Quizás en otra ocasión.',
      'contexto_es': 'Ana no puede hoy',
    },

    // ── EJ 16 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Do you feel like going out?',
      'traduccion_pregunta': '¿Te apetece salir?',
      'palabras': ['like', 'Do', 'out', 'you', 'going', 'feel'],
      'respuesta_correcta': 'Do you feel like going out',
      'contexto_es': 'Do you feel like + going out',
    },

    // ── EJ 17 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Are you up for it?',
      'respuesta_correcta': 'Are you up for it?',
      'fonetica': '[ ar iu AP for it ]',
      'traduccion_pregunta': '¿Te animas?',
      'contexto_es': 'Le preguntas a Ana si se anima',
    },

    // ── EJ 18 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Ana dice',
      'frase': 'Maybe another time.',
      'traduccion_pregunta': 'Quizás en otra ocasión.',
      'palabras': ['another', 'Maybe', 'time'],
      'respuesta_correcta': 'Maybe another time',
      'contexto_es': 'Maybe + another time',
    },

    // ── EJ 19 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sounds good.',
      'respuesta_correcta': 'Sounds good.',
      'fonetica': '[ SAUNDS gud ]',
      'traduccion_pregunta': 'Me parece bien.',
      'contexto_es': 'Estás de acuerdo con Ana',
    },

    // ── EJ 20 · DIÁLOGO FINAL ─────────────────────────────────────────────
    {
      'tipo': 'dialogo',
      'instruccion': 'Invitas a Ana a salir — ¿qué responde?',
      'quien_habla': '¡Tus planes con Ana! 🏆',
      'frase': 'Do you feel like going out?',
      'traduccion_pregunta': '¿Te apetece salir?',
      'cliente_dice': 'Do you feel like going out?',
      'traduccion_cliente': '¿Te apetece salir?',
      'respuesta_correcta': 'Maybe another time.',
      'traduccion_respuesta': 'Quizás en otra ocasión.',
      'opciones_barbero': [
        'Maybe another time.',
        'Welcome.',
        'Please wait.',
        'Minutes.',
      ],
      'contexto_es': 'Ana responde a tu invitación',
    },

  ],
);
