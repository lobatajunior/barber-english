import '../../../models/lesson.dart';

// MI ESTUDIO · Su di me 1 (A1 · italiano · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   Mi chiamo Junior                             [ mi KIA-mo YU-nior ]
//   Ho trentasei anni                            [ o tren-ta-SEI AN-ni ]
//   Sono venezuelano                             [ SO-no ve-ne-sue-LA-no ]
//   Vivo a Barcellona                            [ VI-vo a bar-chel-LO-na ]
//   Lavoro come barbiere                         [ la-VO-ro KO-me bar-BIE-re ]
//
// EJ 01-03: mismo tipo que en About me 1, pero anticipan frases de esta
// lección (italiano empieza desde cero: no hay lecciones anteriores).

const labLessonSuDiMe1 = Lesson(
  id: 10,
  title: 'Su di me 1',
  voz: 'hombre',
  description: 'Preséntate en italiano: nombre, edad, origen y trabajo',
  emoji: '🙋',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'it',
  descripcionEs:
      'Aprenderás a presentarte en italiano: tu nombre, tu edad, de dónde '
      'eres, dónde vives y en qué trabajas.',
  motivacionEs: '¡Con estas 5 frases ya puedes presentarte en italiano! 🙋',
  exercises: [

    // ── EJ 01 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me llamo Junior"?',
      'traduccion_pregunta': 'Mi chiamo Junior = Me llamo Junior',
      'respuesta_correcta': 'Mi chiamo Junior',
      'opciones': [
        'Mi chiamo Junior',
        'Vivo a Barcellona',
        'Lavoro come barbiere',
        'Sono venezuelano',
      ],
      'contexto_es': 'Mi chiamo Junior [ mi KIA-mo YU-nior ]',
    },

    // ── EJ 02 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ho trentasei anni',
        'Sono venezuelano',
        'Vivo a Barcellona',
        'Lavoro come barbiere',
      ],
      'parejas_espanol': [
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en italiano para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Lavoro come barbiere.',
      'respuesta_correcta': 'Lavoro come barbiere.',
      'fonetica': '[ la-VO-ro KO-me bar-BIE-re ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi chiamo Junior.',
      'respuesta_correcta': 'Mi chiamo Junior.',
      'fonetica': '[ mi KIA-mo YU-nior ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me llamo Junior',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi chiamo Junior.',
      'traduccion_pregunta': 'Me llamo Junior.',
      'palabras': [
        'Junior',
        'chiamo',
        'Mi',
      ],
      'respuesta_correcta': 'Mi chiamo Junior',
      'contexto_es': 'Me llamo Junior',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ho trentasei anni.',
      'respuesta_correcta': 'Ho trentasei anni.',
      'fonetica': '[ o tren-ta-SEI AN-ni ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Tengo treinta y seis años',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ho trentasei anni.',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'anni',
        'trentasei',
        'Ho',
      ],
      'respuesta_correcta': 'Ho trentasei anni',
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sono venezuelano.',
      'respuesta_correcta': 'Sono venezuelano.',
      'fonetica': '[ SO-no ve-ne-sue-LA-no ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Soy venezolano',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sono venezuelano.',
      'traduccion_pregunta': 'Soy venezolano.',
      'palabras': [
        'venezuelano',
        'Sono',
      ],
      'respuesta_correcta': 'Sono venezuelano',
      'contexto_es': 'Soy venezolano',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vivo a Barcellona.',
      'respuesta_correcta': 'Vivo a Barcellona.',
      'fonetica': '[ VI-vo a bar-chel-LO-na ]',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Vivo en Barcelona',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vivo a Barcellona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcellona',
        'a',
        'Vivo',
      ],
      'respuesta_correcta': 'Vivo a Barcellona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Lavoro come barbiere.',
      'respuesta_correcta': 'Lavoro come barbiere.',
      'fonetica': '[ la-VO-ro KO-me bar-BIE-re ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Trabajo como barbero',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Lavoro come barbiere.',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'palabras': [
        'barbiere',
        'come',
        'Lavoro',
      ],
      'respuesta_correcta': 'Lavoro come barbiere',
      'contexto_es': 'Trabajo como barbero',
    },

    // ── EJ 14 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Mi chiamo Junior',
        'Ho trentasei anni',
        'Sono venezuelano',
        'Vivo a Barcellona',
        'Lavoro come barbiere',
      ],
      'parejas_espanol': [
        'Me llamo Junior',
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en italiano para escucharla',
    },

    // ── EJ 15 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Vivo en Barcelona"?',
      'traduccion_pregunta': 'Vivo a Barcellona = Vivo en Barcelona',
      'respuesta_correcta': 'Vivo a Barcellona',
      'opciones': [
        'Vivo a Barcellona',
        'Lavoro come barbiere',
        'Sono venezuelano',
        'Ho trentasei anni',
      ],
      'contexto_es': 'Vivo a Barcellona [ VI-vo a bar-chel-LO-na ]',
    },

    // ── EJ 16 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Lavoro come barbiere.',
      'respuesta_correcta': 'Lavoro come barbiere.',
      'fonetica': '[ la-VO-ro KO-me bar-BIE-re ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 17 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ho trentasei anni.',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'anni',
        'Ho',
        'trentasei',
      ],
      'respuesta_correcta': 'Ho trentasei anni',
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sono venezuelano.',
      'respuesta_correcta': 'Sono venezuelano.',
      'fonetica': '[ SO-no ve-ne-sue-LA-no ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi chiamo Junior.',
      'respuesta_correcta': 'Mi chiamo Junior.',
      'fonetica': '[ mi KIA-mo YU-nior ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 20 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vivo a Barcellona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'a',
        'Barcellona',
        'Vivo',
      ],
      'respuesta_correcta': 'Vivo a Barcellona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ho trentasei anni.',
      'respuesta_correcta': 'Ho trentasei anni.',
      'fonetica': '[ o tren-ta-SEI AN-ni ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Trabajo como barbero"?',
      'traduccion_pregunta': 'Lavoro come barbiere = Trabajo como barbero',
      'respuesta_correcta': 'Lavoro come barbiere',
      'opciones': [
        'Lavoro come barbiere',
        'Mi chiamo Junior',
        'Sono venezuelano',
        'Vivo a Barcellona',
      ],
      'contexto_es': 'Lavoro come barbiere [ la-VO-ro KO-me bar-BIE-re ]',
    },

    // ── EJ 23 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Mi chiamo Junior, ho trentasei anni, sono venezuelano e vivo a Barcellona.',
      'respuesta_correcta': 'Mi chiamo Junior, ho trentasei anni, sono venezuelano e vivo a Barcellona.',
      'fonetica': '[ mi KIA-mo YU-nior · o tren-ta-SEI AN-ni · SO-no ve-ne-sue-LA-no e VI-vo a bar-chel-LO-na ]',
      'traduccion_pregunta': 'Me llamo Junior, tengo treinta y seis años, soy venezolano y vivo en Barcelona.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

    // ── EJ 24 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Sono venezuelano e vivo a Barcellona. Lavoro come barbiere.',
      'respuesta_correcta': 'Sono venezuelano e vivo a Barcellona. Lavoro come barbiere.',
      'fonetica': '[ SO-no ve-ne-sue-LA-no e VI-vo a bar-chel-LO-na · la-VO-ro KO-me bar-BIE-re ]',
      'traduccion_pregunta': 'Soy venezolano y vivo en Barcelona. Trabajo como barbero.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

  ],
);
