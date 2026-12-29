import '../../../models/lesson.dart';

// MI ESTUDIO · Sobre mim 1 (A1 · portugués · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   Meu nome é Junior                            [ MEU NO-mi É YU-nior ]
//   Tenho trinta e seis anos                     [ TE-ñu TRIN-ta i SEIS A-nus ]
//   Sou venezuelano                              [ SOU ve-ne-sue-LA-nu ]
//   Moro em Barcelona                            [ MO-ru EIN bar-se-LO-na ]
//   Trabalho como barbeiro                       [ tra-BA-llu KO-mu bar-BEI-ru ]
//
// Molde directo: 'Su di me 1' (italiano). EJ 01-03 anticipan frases de
// esta lección (portugués empieza desde cero: no hay lecciones anteriores).

const labLessonSobreMim1 = Lesson(
  id: 14,
  title: 'Sobre mim 1',
  voz: 'hombre',
  description: 'Preséntate en portugués: nombre, edad, origen y trabajo',
  emoji: '🙋',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'pt',
  descripcionEs:
      'Aprenderás a presentarte en portugués: tu nombre, tu edad, de dónde '
      'eres, dónde vives y en qué trabajas.',
  motivacionEs: '¡Con estas 5 frases ya puedes presentarte en portugués! 🙋',
  exercises: [

    // ── EJ 01 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me llamo Junior"?',
      'traduccion_pregunta': 'Meu nome é Junior = Me llamo Junior',
      'respuesta_correcta': 'Meu nome é Junior',
      'opciones': [
        'Meu nome é Junior',
        'Moro em Barcelona',
        'Trabalho como barbeiro',
        'Sou venezuelano',
      ],
      'contexto_es': 'Meu nome é Junior [ MEU NO-mi É YU-nior ]',
    },

    // ── EJ 02 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Tenho trinta e seis anos',
        'Sou venezuelano',
        'Moro em Barcelona',
        'Trabalho como barbeiro',
      ],
      'parejas_espanol': [
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en portugués para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Trabalho como barbeiro.',
      'respuesta_correcta': 'Trabalho como barbeiro.',
      'fonetica': '[ tra-BA-llu KO-mu bar-BEI-ru ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Meu nome é Junior.',
      'respuesta_correcta': 'Meu nome é Junior.',
      'fonetica': '[ MEU NO-mi É YU-nior ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me llamo Junior',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Meu nome é Junior.',
      'traduccion_pregunta': 'Me llamo Junior.',
      'palabras': [
        'Junior',
        'é',
        'nome',
        'Meu',
      ],
      'respuesta_correcta': 'Meu nome é Junior',
      'contexto_es': 'Me llamo Junior',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Tenho trinta e seis anos.',
      'respuesta_correcta': 'Tenho trinta e seis anos.',
      'fonetica': '[ TE-ñu TRIN-ta i SEIS A-nus ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Tengo treinta y seis años',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Tenho trinta e seis anos.',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'anos',
        'seis',
        'e',
        'trinta',
        'Tenho',
      ],
      'respuesta_correcta': 'Tenho trinta e seis anos',
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sou venezuelano.',
      'respuesta_correcta': 'Sou venezuelano.',
      'fonetica': '[ SOU ve-ne-sue-LA-nu ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Soy venezolano',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sou venezuelano.',
      'traduccion_pregunta': 'Soy venezolano.',
      'palabras': [
        'venezuelano',
        'Sou',
      ],
      'respuesta_correcta': 'Sou venezuelano',
      'contexto_es': 'Soy venezolano',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Moro em Barcelona.',
      'respuesta_correcta': 'Moro em Barcelona.',
      'fonetica': '[ MO-ru EIN bar-se-LO-na ]',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Vivo en Barcelona',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Moro em Barcelona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcelona',
        'em',
        'Moro',
      ],
      'respuesta_correcta': 'Moro em Barcelona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Trabalho como barbeiro.',
      'respuesta_correcta': 'Trabalho como barbeiro.',
      'fonetica': '[ tra-BA-llu KO-mu bar-BEI-ru ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Trabajo como barbero',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Trabalho como barbeiro.',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'palabras': [
        'barbeiro',
        'como',
        'Trabalho',
      ],
      'respuesta_correcta': 'Trabalho como barbeiro',
      'contexto_es': 'Trabajo como barbero',
    },

    // ── EJ 14 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Meu nome é Junior',
        'Tenho trinta e seis anos',
        'Sou venezuelano',
        'Moro em Barcelona',
        'Trabalho como barbeiro',
      ],
      'parejas_espanol': [
        'Me llamo Junior',
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en portugués para escucharla',
    },

    // ── EJ 15 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Vivo en Barcelona"?',
      'traduccion_pregunta': 'Moro em Barcelona = Vivo en Barcelona',
      'respuesta_correcta': 'Moro em Barcelona',
      'opciones': [
        'Moro em Barcelona',
        'Trabalho como barbeiro',
        'Sou venezuelano',
        'Tenho trinta e seis anos',
      ],
      'contexto_es': 'Moro em Barcelona [ MO-ru EIN bar-se-LO-na ]',
    },

    // ── EJ 16 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Trabalho como barbeiro.',
      'respuesta_correcta': 'Trabalho como barbeiro.',
      'fonetica': '[ tra-BA-llu KO-mu bar-BEI-ru ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 17 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Tenho trinta e seis anos.',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'anos',
        'e',
        'seis',
        'Tenho',
        'trinta',
      ],
      'respuesta_correcta': 'Tenho trinta e seis anos',
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Sou venezuelano.',
      'respuesta_correcta': 'Sou venezuelano.',
      'fonetica': '[ SOU ve-ne-sue-LA-nu ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Meu nome é Junior.',
      'respuesta_correcta': 'Meu nome é Junior.',
      'fonetica': '[ MEU NO-mi É YU-nior ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 20 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Moro em Barcelona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcelona',
        'em',
        'Moro',
      ],
      'respuesta_correcta': 'Moro em Barcelona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Tenho trinta e seis anos.',
      'respuesta_correcta': 'Tenho trinta e seis anos.',
      'fonetica': '[ TE-ñu TRIN-ta i SEIS A-nus ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Trabajo como barbero"?',
      'traduccion_pregunta': 'Trabalho como barbeiro = Trabajo como barbero',
      'respuesta_correcta': 'Trabalho como barbeiro',
      'opciones': [
        'Trabalho como barbeiro',
        'Meu nome é Junior',
        'Sou venezuelano',
        'Moro em Barcelona',
      ],
      'contexto_es': 'Trabalho como barbeiro [ tra-BA-llu KO-mu bar-BEI-ru ]',
    },

    // ── EJ 23 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Meu nome é Junior, tenho trinta e seis anos, sou venezuelano e moro em Barcelona.',
      'respuesta_correcta': 'Meu nome é Junior, tenho trinta e seis anos, sou venezuelano e moro em Barcelona.',
      'fonetica': '[ MEU NO-mi É YU-nior · TE-ñu TRIN-ta i SEIS A-nus · SOU ve-ne-sue-LA-nu i MO-ru EIN bar-se-LO-na ]',
      'traduccion_pregunta': 'Me llamo Junior, tengo treinta y seis años, soy venezolano y vivo en Barcelona.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

    // ── EJ 24 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Sou venezuelano e moro em Barcelona. Trabalho como barbeiro.',
      'respuesta_correcta': 'Sou venezuelano e moro em Barcelona. Trabalho como barbeiro.',
      'fonetica': '[ SOU ve-ne-sue-LA-nu i MO-ru EIN bar-se-LO-na · tra-BA-llu KO-mu bar-BEI-ru ]',
      'traduccion_pregunta': 'Soy venezolano y vivo en Barcelona. Trabajo como barbero.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

  ],
);
