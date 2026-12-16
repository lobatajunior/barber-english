import '../../../models/lesson.dart';

// MI ESTUDIO · Dance Night (A2 · calle / social)
// Formato copiado de BARBER ZONE · L14 (lesson_14_classic_cut.dart).
//
// Frases NUEVAS (5):
//   1. I'm more into salsa                [ aim MOR IN-tu SAL-sa ]
//   2. I also enjoy bachata               [ ai OL-sou en-YOI ba-CHA-ta ]
//   3. What about you?                    [ uat a-BAUT iu ]
//   4. Do you prefer salsa or bachata?    [ du iu pri-FER SAL-sa or ba-CHA-ta ]
//   5. I haven't been here before         [ ai JAV-ent BIN JIER bi-FOR ]
//
// Repaso (fonéticas reutilizadas de lib/CLAUDE.md y Barber Zone):
//   Nice to meet you [ nais tu miit IU ] · Good morning [ gud MOR-ning ]
//   My name is [ mai NEIM is ] · Of course [ of KORS ] · Welcome [ WEL-kom ]
//   What's your name? [ wots ior NEIM ]
//
// Diálogo completo de la escena (EJ 20 practica el primer intercambio):
//   Ana: Hi! Do you prefer salsa or bachata?
//   You: I'm more into salsa. I also enjoy bachata. What about you?
//   Ana: I'm more into bachata.
//   You: Nice! I haven't been here before.
//   Ana: Welcome!

const labLessonDanceNight = Lesson(
  id: 2,
  title: 'Dance Night',
  description: 'Habla de salsa y bachata en una noche de baile',
  emoji: '💃',
  level: Level.A2,
  descripcionEs:
      'Estás en una noche de baile. Aprenderás a decir qué música prefieres, '
      'a devolver la pregunta y a contar que es tu primera vez en el lugar.',
  motivacionEs:
      '¡Con estas 5 frases ya puedes conversar en la pista de baile! 💃',
  exercises: [

    // ── EJ 01 · ESCUCHAR (repaso) ─────────────────────────────────────────
    {
      'tipo': 'escuchar',
      'instruccion': 'Repaso — escucha la frase',
      'quien_habla': 'Escucha',
      'frase': 'Nice to meet you',
      'fonetica': '[ nais tu miit IU ]',
      'traduccion_pregunta': 'Mucho gusto',
      'contexto_es': 'Lo dices al conocer a alguien',
    },

    // ── EJ 02 · PAREJAS (repaso) ──────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Good morning',
        'My name is',
        'Of course',
        'Welcome',
      ],
      'parejas_espanol': [
        'Buenos días',
        'Mi nombre es',
        'Claro',
        'Bienvenido',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 03 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "¿Cómo te llamas?"?',
      'traduccion_pregunta': "What's your name? = ¿Cómo te llamas?",
      'respuesta_correcta': "What's your name?",
      'opciones': ["What's your name?", 'My name is', 'Good morning'],
      'contexto_es': "What's your name? [ wots ior NEIM ]",
    },

    // ── EJ 04 · ESCUCHAR 🆕 frase 1 ───────────────────────────────────────
    {
      'tipo': 'escuchar',
      'instruccion': 'Escucha la frase nueva',
      'quien_habla': 'Escucha',
      'frase': "I'm more into salsa",
      'fonetica': '[ aim MOR IN-tu SAL-sa ]',
      'traduccion_pregunta': 'Me gusta más la salsa',
      'es_palabra_nueva': true,
      'contexto_es': 'More into = te gusta más',
    },

    // ── EJ 05 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm more into salsa.",
      'respuesta_correcta': "I'm more into salsa.",
      'fonetica': '[ aim MOR IN-tu SAL-sa ]',
      'traduccion_pregunta': 'Me gusta más la salsa.',
      'contexto_es': 'Dices qué música te gusta más',
    },

    // ── EJ 06 · ESCUCHAR 🆕 frase 2 ───────────────────────────────────────
    {
      'tipo': 'escuchar',
      'instruccion': 'Escucha la frase nueva',
      'quien_habla': 'Escucha',
      'frase': 'I also enjoy bachata',
      'fonetica': '[ ai OL-sou en-YOI ba-CHA-ta ]',
      'traduccion_pregunta': 'También disfruto la bachata',
      'es_palabra_nueva': true,
      'contexto_es': 'Also = también · Enjoy = disfrutar',
    },

    // ── EJ 07 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I also enjoy bachata.',
      'respuesta_correcta': 'I also enjoy bachata.',
      'fonetica': '[ ai OL-sou en-YOI ba-CHA-ta ]',
      'traduccion_pregunta': 'También disfruto la bachata.',
      'contexto_es': 'Añades otra música que te gusta',
    },

    // ── EJ 08 · ESCUCHAR 🆕 frase 3 ───────────────────────────────────────
    {
      'tipo': 'escuchar',
      'instruccion': 'Escucha la frase nueva',
      'quien_habla': 'Escucha',
      'frase': 'What about you?',
      'fonetica': '[ uat a-BAUT iu ]',
      'traduccion_pregunta': '¿Y tú?',
      'es_palabra_nueva': true,
      'contexto_es': 'Para devolver la pregunta',
    },

    // ── EJ 09 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'What about you?',
      'respuesta_correcta': 'What about you?',
      'fonetica': '[ uat a-BAUT iu ]',
      'traduccion_pregunta': '¿Y tú?',
      'contexto_es': 'Le devuelves la pregunta a Ana',
    },

    // ── EJ 10 · ESCUCHAR 🆕 frase 4 ───────────────────────────────────────
    {
      'tipo': 'escuchar',
      'instruccion': 'Escucha la frase nueva',
      'quien_habla': 'Escucha',
      'frase': 'Do you prefer salsa or bachata?',
      'fonetica': '[ du iu pri-FER SAL-sa or ba-CHA-ta ]',
      'traduccion_pregunta': '¿Prefieres salsa o bachata?',
      'es_palabra_nueva': true,
      'contexto_es': 'Prefer = preferir · Or = o',
    },

    // ── EJ 11 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Do you prefer salsa or bachata?',
      'respuesta_correcta': 'Do you prefer salsa or bachata?',
      'fonetica': '[ du iu pri-FER SAL-sa or ba-CHA-ta ]',
      'traduccion_pregunta': '¿Prefieres salsa o bachata?',
      'contexto_es': 'Preguntas qué música prefiere',
    },

    // ── EJ 12 · ESCUCHAR 🆕 frase 5 ───────────────────────────────────────
    {
      'tipo': 'escuchar',
      'instruccion': 'Escucha la frase nueva',
      'quien_habla': 'Escucha',
      'frase': "I haven't been here before",
      'fonetica': '[ ai JAV-ent BIN JIER bi-FOR ]',
      'traduccion_pregunta': 'No había venido aquí antes',
      'es_palabra_nueva': true,
      'contexto_es': 'Before = antes · Here = aquí',
    },

    // ── EJ 13 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I haven't been here before.",
      'respuesta_correcta': "I haven't been here before.",
      'fonetica': '[ ai JAV-ent BIN JIER bi-FOR ]',
      'traduccion_pregunta': 'No había venido aquí antes.',
      'contexto_es': 'Cuentas que es tu primera vez en el lugar',
    },

    // ── EJ 14 · OPCIONES ──────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "¿Y tú?"?',
      'traduccion_pregunta': 'What about you? = ¿Y tú?',
      'respuesta_correcta': 'What about you?',
      'opciones': [
        "I'm more into salsa",
        'I also enjoy bachata',
        'What about you?',
        'Do you prefer salsa or bachata?',
      ],
      'contexto_es': 'What about you? = ¿y tú?',
    },

    // ── EJ 15 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm more into salsa.",
      'traduccion_pregunta': 'Me gusta más la salsa.',
      'palabras': ['salsa', 'into', 'more', "I'm"],
      'respuesta_correcta': "I'm more into salsa",
      'contexto_es': "I'm more into + la música",
    },

    // ── EJ 16 · COMPLETAR ─────────────────────────────────────────────────
    {
      'tipo': 'completar',
      'instruccion': 'Completa la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm more ___ salsa.",
      'traduccion_pregunta': 'Me gusta más la salsa.',
      'respuesta_correcta': 'into',
      'opciones': ['into', 'enjoy', 'prefer', 'before'],
      'contexto_es': 'More into = te gusta más',
    },

    // ── EJ 17 · TRADUCIR ──────────────────────────────────────────────────
    {
      'tipo': 'traducir',
      'instruccion': 'Traduce al inglés',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Do you prefer salsa or bachata?',
      'frase_espanol': '¿Prefieres salsa o bachata?',
      'traduccion_pregunta': '¿Prefieres salsa o bachata?',
      'respuesta_correcta': 'Do you prefer salsa or bachata?',
      'fonetica': '[ du iu pri-FER SAL-sa or ba-CHA-ta ]',
      'contexto_es': 'Do you prefer + A + or + B?',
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
        'También disfruto la bachata',
        '¿Y tú?',
        '¿Prefieres salsa o bachata?',
        'No había venido aquí antes',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 19 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú le preguntas',
      'frase': 'Do you prefer salsa or bachata?',
      'traduccion_pregunta': '¿Prefieres salsa o bachata?',
      'palabras': ['bachata', 'or', 'salsa', 'prefer', 'you', 'Do'],
      'respuesta_correcta': 'Do you prefer salsa or bachata',
      'contexto_es': 'Do you prefer + salsa + or + bachata',
    },

    // ── EJ 20 · DIÁLOGO FINAL ─────────────────────────────────────────────
    {
      'tipo': 'dialogo',
      'instruccion': 'Ana te pregunta en la pista — ¿qué le respondes?',
      'quien_habla': '¡Tu noche de baile! 🏆',
      'frase': 'Hi! Do you prefer salsa or bachata?',
      'traduccion_pregunta': '¡Hola! ¿Prefieres salsa o bachata?',
      'cliente_dice': 'Hi! Do you prefer salsa or bachata?',
      'traduccion_cliente': '¡Hola! ¿Prefieres salsa o bachata?',
      'respuesta_correcta':
          "I'm more into salsa. I also enjoy bachata. What about you?",
      'traduccion_respuesta':
          'Me gusta más la salsa. También disfruto la bachata. ¿Y tú?',
      'opciones_barbero': [
        "I'm more into salsa. I also enjoy bachata. What about you?",
        "I haven't been here before.",
        'Of course. Welcome!',
      ],
      'contexto_es':
          'Ana: "I\'m more into bachata." (Me gusta más la bachata.) · '
          'Tú: "Nice! I haven\'t been here before." (¡Qué bien! No había '
          'venido aquí antes.) · Ana: "Welcome!" (¡Bienvenido!)',
    },

  ],
);
