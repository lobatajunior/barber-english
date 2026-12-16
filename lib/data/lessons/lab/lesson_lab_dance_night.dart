import '../../../models/lesson.dart';

// MI ESTUDIO · Dance Night (A2 · calle / social · cliente: Ana)
// Estructura de BARBER ZONE A1 · L13 (la más reciente con palabras nuevas):
// pronunciación de frase completa + opciones (3, en inglés), ordenar,
// completar (3 opciones), parejas y diálogo final de un intercambio.
// Sin 'escuchar' ni 'traducir' (A1 no los usa).
//
// Frases NUEVAS (5):
//   1. I'm more into salsa               [ aim MOR IN-tu SAL-sa ]
//   2. I also enjoy bachata              [ ai OL-sou en-YOI ba-CHA-ta ]
//   3. What about you?                   [ uat a-BAUT iu ]
//   4. Do you prefer salsa or bachata?   [ du iu pri-FER SAL-sa or ba-CHA-ta ]
//   5. I haven't been here before        [ ai JAV-ent BIN JIER bi-FOR ]
//
// Repaso (fonéticas existentes): Nice to meet you [ nais tu miit IU ] ·
// What's your name? [ wots ior NEIM ] (tabla de lib/CLAUDE.md) ·
// Welcome [ WEL-kom ] · Of course [ of KORS ] · My name is [ mai NEIM is ]
// (lecciones A1). "Ana" es nombre propio.
//
// Diálogo de la escena (EJ 20 practica el intercambio 3, formato A1):
//   Ana: I haven't been here before.        — No había estado aquí antes.
//   You: Welcome! What's your name?         — ¡Bienvenida! ¿Cómo te llamas?
//   Ana: My name is Ana.                    — Me llamo Ana.
//   You: Nice to meet you! Do you prefer salsa or bachata?
//                                           — ¡Mucho gusto! ¿Prefieres salsa o bachata?
//   Ana: I'm more into salsa. What about you?
//                                           — Me gusta más la salsa. ¿Y tú?
//   You: I also enjoy bachata.              — Yo también disfruto la bachata.

const labLessonDanceNight = Lesson(
  id: 2,
  title: 'Dance Night',
  description: 'Habla de salsa y bachata en una noche de baile',
  emoji: '💃',
  level: Level.A2,
  descripcionEs:
      'Estás en una noche de baile y conoces a Ana. Aprenderás a decir qué '
      'música prefieres, a devolver la pregunta y a contar que es tu primera '
      'vez en el lugar.',
  motivacionEs:
      '¡Con estas 5 frases ya puedes conversar en la pista de baile! 💃',
  exercises: [

    // ── EJ 01 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Mucho gusto"?',
      'traduccion_pregunta': 'Nice to meet you = Mucho gusto',
      'respuesta_correcta': 'Nice to meet you',
      'opciones': ['Nice to meet you', 'Welcome', 'Of course'],
      'contexto_es': 'Nice to meet you [ nais tu miit IU ]',
    },

    // ── EJ 02 · PAREJAS (repaso) ──────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Welcome',
        'Of course',
        'My name is',
        "What's your name?",
      ],
      'parejas_espanol': [
        'Bienvenido',
        'Claro',
        'Me llamo',
        '¿Cómo te llamas?',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 03 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "¿Cómo te llamas?"?',
      'traduccion_pregunta': "What's your name? = ¿Cómo te llamas?",
      'respuesta_correcta': "What's your name?",
      'opciones': ["What's your name?", 'My name is', 'Nice to meet you'],
      'contexto_es': "What's your name? [ wots ior NEIM ]",
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 frase 1 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': "My name is Ana. I'm more into salsa.",
      'respuesta_correcta': "My name is Ana. I'm more into salsa.",
      'fonetica': '[ mai NEIM is A-na · aim MOR IN-tu SAL-sa ]',
      'traduccion_pregunta': 'Me llamo Ana. Me gusta más la salsa.',
      'es_palabra_nueva': true,
      'contexto_es': "Nueva: I'm more into salsa = Me gusta más la salsa",
    },

    // ── EJ 05 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta más la salsa"?',
      'traduccion_pregunta': "I'm more into salsa = Me gusta más la salsa",
      'respuesta_correcta': "I'm more into salsa",
      'opciones': ["I'm more into salsa", 'Nice to meet you', 'Of course'],
      'contexto_es': 'More into = te gusta más',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 frase 2 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm more into salsa. I also enjoy bachata.",
      'respuesta_correcta': "I'm more into salsa. I also enjoy bachata.",
      'fonetica': '[ aim MOR IN-tu SAL-sa · ai OL-sou en-YOI ba-CHA-ta ]',
      'traduccion_pregunta':
          'Me gusta más la salsa. Yo también disfruto la bachata.',
      'es_palabra_nueva': true,
      'contexto_es':
          'Nueva: I also enjoy bachata = Yo también disfruto la bachata',
    },

    // ── EJ 07 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Yo también disfruto la bachata"?',
      'traduccion_pregunta':
          'I also enjoy bachata = Yo también disfruto la bachata',
      'respuesta_correcta': 'I also enjoy bachata',
      'opciones': ['I also enjoy bachata', "I'm more into salsa", 'Welcome'],
      'contexto_es': 'Also = también · Enjoy = disfrutar',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 frase 3 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I also enjoy bachata. What about you?',
      'respuesta_correcta': 'I also enjoy bachata. What about you?',
      'fonetica': '[ ai OL-sou en-YOI ba-CHA-ta · uat a-BAUT iu ]',
      'traduccion_pregunta': 'Yo también disfruto la bachata. ¿Y tú?',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: What about you? = ¿Y tú?',
    },

    // ── EJ 09 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "¿Y tú?"?',
      'traduccion_pregunta': 'What about you? = ¿Y tú?',
      'respuesta_correcta': 'What about you?',
      'opciones': ['What about you?', "What's your name?", 'My name is'],
      'contexto_es': 'Para devolver la pregunta',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 frase 4 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Nice to meet you! Do you prefer salsa or bachata?',
      'respuesta_correcta': 'Nice to meet you! Do you prefer salsa or bachata?',
      'fonetica':
          '[ nais tu miit IU · du iu pri-FER SAL-sa or ba-CHA-ta ]',
      'traduccion_pregunta': '¡Mucho gusto! ¿Prefieres salsa o bachata?',
      'es_palabra_nueva': true,
      'contexto_es':
          'Nueva: Do you prefer salsa or bachata? = ¿Prefieres salsa o bachata?',
    },

    // ── EJ 11 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "¿Prefieres salsa o bachata?"?',
      'traduccion_pregunta':
          'Do you prefer salsa or bachata? = ¿Prefieres salsa o bachata?',
      'respuesta_correcta': 'Do you prefer salsa or bachata?',
      'opciones': [
        'Do you prefer salsa or bachata?',
        'What about you?',
        'I also enjoy bachata',
      ],
      'contexto_es': 'Prefer = preferir · Or = o',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 frase 5 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Ana dice',
      'frase': "I haven't been here before.",
      'respuesta_correcta': "I haven't been here before.",
      'fonetica': '[ ai JAV-ent BIN JIER bi-FOR ]',
      'traduccion_pregunta': 'No había estado aquí antes.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Ana cuenta que es su primera vez en el lugar',
    },

    // ── EJ 13 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige la respuesta',
      'quien_habla': 'Practica',
      'pregunta':
          'Ana: "I haven\'t been here before." ¿Qué le respondes?',
      'traduccion_pregunta':
          'No había estado aquí antes. — ¡Bienvenida! ¿Cómo te llamas?',
      'respuesta_correcta': "Welcome! What's your name?",
      'opciones': [
        "Welcome! What's your name?",
        "I'm more into salsa.",
        'Of course.',
      ],
      'contexto_es': 'Recibes a Ana en la pista',
    },

    // ── EJ 14 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta más la salsa"?',
      'traduccion_pregunta': "I'm more into salsa = Me gusta más la salsa",
      'respuesta_correcta': "I'm more into salsa",
      'opciones': [
        "I'm more into salsa",
        'I also enjoy bachata',
        'What about you?',
      ],
      'contexto_es': "I'm more into = me gusta más",
    },

    // ── EJ 15 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'What about you?',
      'traduccion_pregunta': '¿Y tú?',
      'palabras': ['you', 'about', 'What'],
      'respuesta_correcta': 'What about you',
      'contexto_es': 'What about + you',
    },

    // ── EJ 16 · COMPLETAR ─────────────────────────────────────────────────
    {
      'tipo': 'completar',
      'instruccion': 'Completa la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Do you ___ salsa or bachata?',
      'traduccion_pregunta': '¿Prefieres salsa o bachata?',
      'respuesta_correcta': 'prefer',
      'opciones': ['prefer', 'enjoy', 'into'],
      'contexto_es': 'Prefer = preferir',
    },

    // ── EJ 17 · ORDENAR (traduce al inglés) ───────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Traduce al inglés ordenando las palabras',
      'quien_habla': 'Tú dices',
      'frase': 'I also enjoy bachata.',
      'traduccion_pregunta': 'Yo también disfruto la bachata.',
      'palabras': ['bachata', 'enjoy', 'also', 'I'],
      'respuesta_correcta': 'I also enjoy bachata',
      'contexto_es': 'I + also + enjoy + bachata',
    },

    // ── EJ 18 · PAREJAS (las 5 frases nuevas) ─────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "I'm more into salsa",
        'I also enjoy bachata',
        'What about you?',
        'Do you prefer salsa or bachata?',
        "I haven't been here before",
      ],
      'parejas_espanol': [
        'Me gusta más la salsa',
        'Yo también disfruto la bachata',
        '¿Y tú?',
        '¿Prefieres salsa o bachata?',
        'No había estado aquí antes',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 19 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Ana dice',
      'frase': "I haven't been here before.",
      'traduccion_pregunta': 'No había estado aquí antes.',
      'palabras': ['before', 'here', 'been', "haven't", 'I'],
      'respuesta_correcta': "I haven't been here before",
      'contexto_es': "I haven't been + here + before",
    },

    // ── EJ 20 · DIÁLOGO FINAL ─────────────────────────────────────────────
    {
      'tipo': 'dialogo',
      'instruccion': 'Ana te devuelve la pregunta — ¿qué le respondes?',
      'quien_habla': '¡Tu noche de baile con Ana! 🏆',
      'frase': "I'm more into salsa. What about you?",
      'traduccion_pregunta': 'Me gusta más la salsa. ¿Y tú?',
      'cliente_dice': "I'm more into salsa. What about you?",
      'traduccion_cliente': 'Me gusta más la salsa. ¿Y tú?',
      'respuesta_correcta': 'I also enjoy bachata.',
      'traduccion_respuesta': 'Yo también disfruto la bachata.',
      'opciones_barbero': [
        'I also enjoy bachata.',
        "I haven't been here before.",
        'Do you prefer salsa or bachata?',
      ],
      'contexto_es': 'Ana y tú hablan de la música que les gusta',
    },

  ],
);
