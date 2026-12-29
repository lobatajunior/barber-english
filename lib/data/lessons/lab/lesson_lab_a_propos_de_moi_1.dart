import '../../../models/lesson.dart';

// MI ESTUDIO · À propos de moi 1 (A1 · francés · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   Je m'appelle Junior                          [ ye ma-PEL yu-NIOR ]
//   J'ai trente-six ans                          [ ye trant-si-ZAN ]
//   Je suis vénézuélien                          [ ye SUI ve-ne-sue-LIEN ]
//   J'habite à Barcelone                         [ ya-BIT a bar-se-LON ]
//   Je travaille comme barbier                   [ ye tra-VAI kom bar-BIE ]
//
// Molde directo: 'Su di me 1' (italiano). EJ 01-03 anticipan frases de
// esta lección (francés empieza desde cero: no hay lecciones anteriores).

const labLessonAProposDeMoi1 = Lesson(
  id: 12,
  title: 'À propos de moi 1',
  voz: 'hombre',
  description: 'Preséntate en francés: nombre, edad, origen y trabajo',
  emoji: '🙋',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'fr',
  descripcionEs:
      'Aprenderás a presentarte en francés: tu nombre, tu edad, de dónde '
      'eres, dónde vives y en qué trabajas.',
  motivacionEs: '¡Con estas 5 frases ya puedes presentarte en francés! 🙋',
  exercises: [

    // ── EJ 01 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me llamo Junior"?',
      'traduccion_pregunta': "Je m'appelle Junior = Me llamo Junior",
      'respuesta_correcta': "Je m'appelle Junior",
      'opciones': [
        "Je m'appelle Junior",
        "J'habite à Barcelone",
        'Je travaille comme barbier',
        'Je suis vénézuélien',
      ],
      'contexto_es': "Je m'appelle Junior [ ye ma-PEL yu-NIOR ]",
    },

    // ── EJ 02 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "J'ai trente-six ans",
        'Je suis vénézuélien',
        "J'habite à Barcelone",
        'Je travaille comme barbier',
      ],
      'parejas_espanol': [
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en francés para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je travaille comme barbier.',
      'respuesta_correcta': 'Je travaille comme barbier.',
      'fonetica': '[ ye tra-VAI kom bar-BIE ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Je m'appelle Junior.",
      'respuesta_correcta': "Je m'appelle Junior.",
      'fonetica': '[ ye ma-PEL yu-NIOR ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me llamo Junior',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Je m'appelle Junior.",
      'traduccion_pregunta': 'Me llamo Junior.',
      'palabras': [
        'Junior',
        "m'appelle",
        'Je',
      ],
      'respuesta_correcta': "Je m'appelle Junior",
      'contexto_es': 'Me llamo Junior',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'ai trente-six ans.",
      'respuesta_correcta': "J'ai trente-six ans.",
      'fonetica': '[ ye trant-si-ZAN ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Tengo treinta y seis años',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'ai trente-six ans.",
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'ans',
        'trente-six',
        "J'ai",
      ],
      'respuesta_correcta': "J'ai trente-six ans",
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je suis vénézuélien.',
      'respuesta_correcta': 'Je suis vénézuélien.',
      'fonetica': '[ ye SUI ve-ne-sue-LIEN ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Soy venezolano',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je suis vénézuélien.',
      'traduccion_pregunta': 'Soy venezolano.',
      'palabras': [
        'vénézuélien',
        'suis',
        'Je',
      ],
      'respuesta_correcta': 'Je suis vénézuélien',
      'contexto_es': 'Soy venezolano',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'habite à Barcelone.",
      'respuesta_correcta': "J'habite à Barcelone.",
      'fonetica': '[ ya-BIT a bar-se-LON ]',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Vivo en Barcelona',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'habite à Barcelone.",
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcelone',
        'à',
        "J'habite",
      ],
      'respuesta_correcta': "J'habite à Barcelone",
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je travaille comme barbier.',
      'respuesta_correcta': 'Je travaille comme barbier.',
      'fonetica': '[ ye tra-VAI kom bar-BIE ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Trabajo como barbero',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je travaille comme barbier.',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'palabras': [
        'barbier',
        'comme',
        'travaille',
        'Je',
      ],
      'respuesta_correcta': 'Je travaille comme barbier',
      'contexto_es': 'Trabajo como barbero',
    },

    // ── EJ 14 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "Je m'appelle Junior",
        "J'ai trente-six ans",
        'Je suis vénézuélien',
        "J'habite à Barcelone",
        'Je travaille comme barbier',
      ],
      'parejas_espanol': [
        'Me llamo Junior',
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en francés para escucharla',
    },

    // ── EJ 15 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Vivo en Barcelona"?',
      'traduccion_pregunta': "J'habite à Barcelone = Vivo en Barcelona",
      'respuesta_correcta': "J'habite à Barcelone",
      'opciones': [
        "J'habite à Barcelone",
        'Je travaille comme barbier',
        'Je suis vénézuélien',
        "J'ai trente-six ans",
      ],
      'contexto_es': "J'habite à Barcelone [ ya-BIT a bar-se-LON ]",
    },

    // ── EJ 16 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je travaille comme barbier.',
      'respuesta_correcta': 'Je travaille comme barbier.',
      'fonetica': '[ ye tra-VAI kom bar-BIE ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 17 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'ai trente-six ans.",
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'ans',
        "J'ai",
        'trente-six',
      ],
      'respuesta_correcta': "J'ai trente-six ans",
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je suis vénézuélien.',
      'respuesta_correcta': 'Je suis vénézuélien.',
      'fonetica': '[ ye SUI ve-ne-sue-LIEN ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Je m'appelle Junior.",
      'respuesta_correcta': "Je m'appelle Junior.",
      'fonetica': '[ ye ma-PEL yu-NIOR ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 20 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'habite à Barcelone.",
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'à',
        'Barcelone',
        "J'habite",
      ],
      'respuesta_correcta': "J'habite à Barcelone",
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'ai trente-six ans.",
      'respuesta_correcta': "J'ai trente-six ans.",
      'fonetica': '[ ye trant-si-ZAN ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Trabajo como barbero"?',
      'traduccion_pregunta': 'Je travaille comme barbier = Trabajo como barbero',
      'respuesta_correcta': 'Je travaille comme barbier',
      'opciones': [
        'Je travaille comme barbier',
        "Je m'appelle Junior",
        'Je suis vénézuélien',
        "J'habite à Barcelone",
      ],
      'contexto_es': 'Je travaille comme barbier [ ye tra-VAI kom bar-BIE ]',
    },

    // ── EJ 23 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "Je m'appelle Junior, j'ai trente-six ans, je suis vénézuélien et j'habite à Barcelone.",
      'respuesta_correcta': "Je m'appelle Junior, j'ai trente-six ans, je suis vénézuélien et j'habite à Barcelone.",
      'fonetica': '[ ye ma-PEL yu-NIOR · ye trant-si-ZAN · ye SUI ve-ne-sue-LIEN e ya-BIT a bar-se-LON ]',
      'traduccion_pregunta': 'Me llamo Junior, tengo treinta y seis años, soy venezolano y vivo en Barcelona.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

    // ── EJ 24 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "Je suis vénézuélien et j'habite à Barcelone. Je travaille comme barbier.",
      'respuesta_correcta': "Je suis vénézuélien et j'habite à Barcelone. Je travaille comme barbier.",
      'fonetica': '[ ye SUI ve-ne-sue-LIEN e ya-BIT a bar-se-LON · ye tra-VAI kom bar-BIE ]',
      'traduccion_pregunta': 'Soy venezolano y vivo en Barcelona. Trabajo como barbero.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

  ],
);
