import '../../../models/lesson.dart';

// MI ESTUDIO · About me 1 (A2 · presentarte)
// Orden y contenido fijados por Junior. Formato de 'Can I get you...?'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   My name is Junior                            [ mai NEIM is YU-nier ]
//   I'm thirty-six years old                     [ aim ZER-ti SIKS yirs OULD ]
//   I'm Venezuelan                               [ aim ve-ne-SUEI-lan ]
//   I live in Barcelona                          [ ai LIV in bar-se-LO-na ]
//   I work as a barber                           [ ai UERK as a BAR-ber ]
//
// Repaso (fonéticas existentes): Nice to meet you [ nais tu miit IU ] ·
// My name is [ mai NEIM is ] · What's your name? [ wots ior NEIM ] ·
// Welcome [ WEL-kom ] · Of course [ of KORS ] · Please wait [ plis UEIT ].

const labLessonAboutMe1 = Lesson(
  id: 8,
  title: 'About me 1',
  voz: 'hombre',
  description: 'Preséntate: nombre, edad, origen y trabajo',
  emoji: '🙋',
  level: Level.A2,
  escuchaPrevia: true,
  descripcionEs:
      'Aprenderás a presentarte en inglés: tu nombre, tu edad, de dónde eres, '
      'dónde vives y en qué trabajas.',
  motivacionEs: '¡Con estas 5 frases ya puedes presentarte! 🙋',
  exercises: [

    // ── EJ 01 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Mucho gusto"?',
      'traduccion_pregunta': 'Nice to meet you = Mucho gusto',
      'respuesta_correcta': 'Nice to meet you',
      'opciones': [
        'Nice to meet you',
        'Welcome',
        'Of course',
        'Please wait',
      ],
      'contexto_es': 'Nice to meet you [ nais tu miit IU ]',
    },

    // ── EJ 02 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'My name is',
        "What's your name?",
        'Nice to meet you',
        'Welcome',
      ],
      'parejas_espanol': [
        'Me llamo',
        '¿Cómo te llamas?',
        'Mucho gusto',
        'Bienvenido',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Nice to meet you.',
      'respuesta_correcta': 'Nice to meet you.',
      'fonetica': '[ nais tu miit IU ]',
      'traduccion_pregunta': 'Mucho gusto.',
      'contexto_es': 'Saludas a alguien nuevo',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'My name is Junior.',
      'respuesta_correcta': 'My name is Junior.',
      'fonetica': '[ mai NEIM is YU-nier ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me llamo Junior',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'My name is Junior.',
      'traduccion_pregunta': 'Me llamo Junior.',
      'palabras': [
        'Junior',
        'is',
        'name',
        'My',
      ],
      'respuesta_correcta': 'My name is Junior',
      'contexto_es': 'Me llamo Junior',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm thirty-six years old.",
      'respuesta_correcta': "I'm thirty-six years old.",
      'fonetica': '[ aim ZER-ti SIKS yirs OULD ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Tengo treinta y seis años',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm thirty-six years old.",
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'old',
        'years',
        'thirty-six',
        "I'm",
      ],
      'respuesta_correcta': "I'm thirty-six years old",
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm Venezuelan.",
      'respuesta_correcta': "I'm Venezuelan.",
      'fonetica': '[ aim ve-ne-SUEI-lan ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Soy venezolano',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm Venezuelan.",
      'traduccion_pregunta': 'Soy venezolano.',
      'palabras': [
        'Venezuelan',
        "I'm",
      ],
      'respuesta_correcta': "I'm Venezuelan",
      'contexto_es': 'Soy venezolano',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I live in Barcelona.',
      'respuesta_correcta': 'I live in Barcelona.',
      'fonetica': '[ ai LIV in bar-se-LO-na ]',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Vivo en Barcelona',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I live in Barcelona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcelona',
        'in',
        'live',
        'I',
      ],
      'respuesta_correcta': 'I live in Barcelona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I work as a barber.',
      'respuesta_correcta': 'I work as a barber.',
      'fonetica': '[ ai UERK as a BAR-ber ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Trabajo como barbero',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I work as a barber.',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'palabras': [
        'barber',
        'a',
        'as',
        'work',
        'I',
      ],
      'respuesta_correcta': 'I work as a barber',
      'contexto_es': 'Trabajo como barbero',
    },

    // ── EJ 14 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'My name is Junior',
        "I'm thirty-six years old",
        "I'm Venezuelan",
        'I live in Barcelona',
        'I work as a barber',
      ],
      'parejas_espanol': [
        'Me llamo Junior',
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 15 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Vivo en Barcelona"?',
      'traduccion_pregunta': 'I live in Barcelona = Vivo en Barcelona',
      'respuesta_correcta': 'I live in Barcelona',
      'opciones': [
        'I live in Barcelona',
        'I work as a barber',
        "I'm Venezuelan",
        "I'm thirty-six years old",
      ],
      'contexto_es': 'I live in Barcelona [ ai LIV in bar-se-LO-na ]',
    },

    // ── EJ 16 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I work as a barber.',
      'respuesta_correcta': 'I work as a barber.',
      'fonetica': '[ ai UERK as a BAR-ber ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 17 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm thirty-six years old.",
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        "I'm",
        'old',
        'thirty-six',
        'years',
      ],
      'respuesta_correcta': "I'm thirty-six years old",
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm Venezuelan.",
      'respuesta_correcta': "I'm Venezuelan.",
      'fonetica': '[ aim ve-ne-SUEI-lan ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'My name is Junior.',
      'respuesta_correcta': 'My name is Junior.',
      'fonetica': '[ mai NEIM is YU-nier ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 20 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I live in Barcelona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcelona',
        'I',
        'in',
        'live',
      ],
      'respuesta_correcta': 'I live in Barcelona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "I'm thirty-six years old.",
      'respuesta_correcta': "I'm thirty-six years old.",
      'fonetica': '[ aim ZER-ti SIKS yirs OULD ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Trabajo como barbero"?',
      'traduccion_pregunta': 'I work as a barber = Trabajo como barbero',
      'respuesta_correcta': 'I work as a barber',
      'opciones': [
        'I work as a barber',
        'My name is Junior',
        "I'm Venezuelan",
        'I live in Barcelona',
      ],
      'contexto_es': 'I work as a barber [ ai UERK as a BAR-ber ]',
    },

    // ── EJ 23 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "My name is Junior, I'm thirty-six years old, I'm Venezuelan and I live in Barcelona.",
      'respuesta_correcta': "My name is Junior, I'm thirty-six years old, I'm Venezuelan and I live in Barcelona.",
      'fonetica': '[ mai NEIM is YU-nier · aim ZER-ti SIKS yirs OULD · aim ve-ne-SUEI-lan and ai LIV in bar-se-LO-na ]',
      'traduccion_pregunta': 'Me llamo Junior, tengo treinta y seis años, soy venezolano y vivo en Barcelona.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

    // ── EJ 24 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "I'm Venezuelan and I live in Barcelona. I work as a barber.",
      'respuesta_correcta': "I'm Venezuelan and I live in Barcelona. I work as a barber.",
      'fonetica': '[ aim ve-ne-SUEI-lan and ai LIV in bar-se-LO-na · ai UERK as a BAR-ber ]',
      'traduccion_pregunta': 'Soy venezolano y vivo en Barcelona. Trabajo como barbero.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

  ],
);
