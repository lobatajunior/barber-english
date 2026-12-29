import '../../../models/lesson.dart';

// MI ESTUDIO · Über mich 1 (A1 · alemán · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   Ich heiße Junior                             [ ij JAI-se YU-nior ]
//   Ich bin sechsunddreißig Jahre alt            [ ij bin SEKS-unt-drai-sij YA-re ALT ]
//   Ich bin Venezolaner                          [ ij bin ve-ne-so-LA-ner ]
//   Ich wohne in Barcelona                       [ ij VO-ne in bar-se-LO-na ]
//   Ich arbeite als Barbier                      [ ij AR-bai-te als bar-BIR ]
//
// Molde directo: 'Su di me 1' (italiano). EJ 01-03 anticipan frases de
// esta lección (alemán empieza desde cero: no hay lecciones anteriores).

const labLessonUberMich1 = Lesson(
  id: 16,
  title: 'Über mich 1',
  voz: 'hombre',
  description: 'Preséntate en alemán: nombre, edad, origen y trabajo',
  emoji: '🙋',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'de',
  descripcionEs:
      'Aprenderás a presentarte en alemán: tu nombre, tu edad, de dónde '
      'eres, dónde vives y en qué trabajas.',
  motivacionEs: '¡Con estas 5 frases ya puedes presentarte en alemán! 🙋',
  exercises: [

    // ── EJ 01 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me llamo Junior"?',
      'traduccion_pregunta': 'Ich heiße Junior = Me llamo Junior',
      'respuesta_correcta': 'Ich heiße Junior',
      'opciones': [
        'Ich heiße Junior',
        'Ich wohne in Barcelona',
        'Ich arbeite als Barbier',
        'Ich bin Venezolaner',
      ],
      'contexto_es': 'Ich heiße Junior [ ij JAI-se YU-nior ]',
    },

    // ── EJ 02 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ich bin sechsunddreißig Jahre alt',
        'Ich bin Venezolaner',
        'Ich wohne in Barcelona',
        'Ich arbeite als Barbier',
      ],
      'parejas_espanol': [
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en alemán para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich arbeite als Barbier.',
      'respuesta_correcta': 'Ich arbeite als Barbier.',
      'fonetica': '[ ij AR-bai-te als bar-BIR ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich heiße Junior.',
      'respuesta_correcta': 'Ich heiße Junior.',
      'fonetica': '[ ij JAI-se YU-nior ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me llamo Junior',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich heiße Junior.',
      'traduccion_pregunta': 'Me llamo Junior.',
      'palabras': [
        'Junior',
        'heiße',
        'Ich',
      ],
      'respuesta_correcta': 'Ich heiße Junior',
      'contexto_es': 'Me llamo Junior',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin sechsunddreißig Jahre alt.',
      'respuesta_correcta': 'Ich bin sechsunddreißig Jahre alt.',
      'fonetica': '[ ij bin SEKS-unt-drai-sij YA-re ALT ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Tengo treinta y seis años',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin sechsunddreißig Jahre alt.',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'alt',
        'Jahre',
        'sechsunddreißig',
        'bin',
        'Ich',
      ],
      'respuesta_correcta': 'Ich bin sechsunddreißig Jahre alt',
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin Venezolaner.',
      'respuesta_correcta': 'Ich bin Venezolaner.',
      'fonetica': '[ ij bin ve-ne-so-LA-ner ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Soy venezolano',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin Venezolaner.',
      'traduccion_pregunta': 'Soy venezolano.',
      'palabras': [
        'Venezolaner',
        'bin',
        'Ich',
      ],
      'respuesta_correcta': 'Ich bin Venezolaner',
      'contexto_es': 'Soy venezolano',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich wohne in Barcelona.',
      'respuesta_correcta': 'Ich wohne in Barcelona.',
      'fonetica': '[ ij VO-ne in bar-se-LO-na ]',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Vivo en Barcelona',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich wohne in Barcelona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcelona',
        'in',
        'wohne',
        'Ich',
      ],
      'respuesta_correcta': 'Ich wohne in Barcelona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich arbeite als Barbier.',
      'respuesta_correcta': 'Ich arbeite als Barbier.',
      'fonetica': '[ ij AR-bai-te als bar-BIR ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Trabajo como barbero',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich arbeite als Barbier.',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'palabras': [
        'Barbier',
        'als',
        'arbeite',
        'Ich',
      ],
      'respuesta_correcta': 'Ich arbeite als Barbier',
      'contexto_es': 'Trabajo como barbero',
    },

    // ── EJ 14 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ich heiße Junior',
        'Ich bin sechsunddreißig Jahre alt',
        'Ich bin Venezolaner',
        'Ich wohne in Barcelona',
        'Ich arbeite als Barbier',
      ],
      'parejas_espanol': [
        'Me llamo Junior',
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada frase en alemán para escucharla',
    },

    // ── EJ 15 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Vivo en Barcelona"?',
      'traduccion_pregunta': 'Ich wohne in Barcelona = Vivo en Barcelona',
      'respuesta_correcta': 'Ich wohne in Barcelona',
      'opciones': [
        'Ich wohne in Barcelona',
        'Ich arbeite als Barbier',
        'Ich bin Venezolaner',
        'Ich bin sechsunddreißig Jahre alt',
      ],
      'contexto_es': 'Ich wohne in Barcelona [ ij VO-ne in bar-se-LO-na ]',
    },

    // ── EJ 16 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich arbeite als Barbier.',
      'respuesta_correcta': 'Ich arbeite als Barbier.',
      'fonetica': '[ ij AR-bai-te als bar-BIR ]',
      'traduccion_pregunta': 'Trabajo como barbero.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 17 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin sechsunddreißig Jahre alt.',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'palabras': [
        'alt',
        'bin',
        'Ich',
        'Jahre',
        'sechsunddreißig',
      ],
      'respuesta_correcta': 'Ich bin sechsunddreißig Jahre alt',
      'contexto_es': 'Tengo treinta y seis años',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin Venezolaner.',
      'respuesta_correcta': 'Ich bin Venezolaner.',
      'fonetica': '[ ij bin ve-ne-so-LA-ner ]',
      'traduccion_pregunta': 'Soy venezolano.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich heiße Junior.',
      'respuesta_correcta': 'Ich heiße Junior.',
      'fonetica': '[ ij JAI-se YU-nior ]',
      'traduccion_pregunta': 'Me llamo Junior.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 20 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich wohne in Barcelona.',
      'traduccion_pregunta': 'Vivo en Barcelona.',
      'palabras': [
        'Barcelona',
        'Ich',
        'in',
        'wohne',
      ],
      'respuesta_correcta': 'Ich wohne in Barcelona',
      'contexto_es': 'Vivo en Barcelona',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin sechsunddreißig Jahre alt.',
      'respuesta_correcta': 'Ich bin sechsunddreißig Jahre alt.',
      'fonetica': '[ ij bin SEKS-unt-drai-sij YA-re ALT ]',
      'traduccion_pregunta': 'Tengo treinta y seis años.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Trabajo como barbero"?',
      'traduccion_pregunta': 'Ich arbeite als Barbier = Trabajo como barbero',
      'respuesta_correcta': 'Ich arbeite als Barbier',
      'opciones': [
        'Ich arbeite als Barbier',
        'Ich heiße Junior',
        'Ich bin Venezolaner',
        'Ich wohne in Barcelona',
      ],
      'contexto_es': 'Ich arbeite als Barbier [ ij AR-bai-te als bar-BIR ]',
    },

    // ── EJ 23 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich heiße Junior und bin sechsunddreißig Jahre alt. Ich bin Venezolaner und wohne in Barcelona.',
      'respuesta_correcta': 'Ich heiße Junior und bin sechsunddreißig Jahre alt. Ich bin Venezolaner und wohne in Barcelona.',
      'fonetica': '[ ij JAI-se YU-nior unt bin SEKS-unt-drai-sij YA-re ALT · ij bin ve-ne-so-LA-ner unt VO-ne in bar-se-LO-na ]',
      'traduccion_pregunta': 'Me llamo Junior y tengo treinta y seis años. Soy venezolano y vivo en Barcelona.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

    // ── EJ 24 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich bin Venezolaner und wohne in Barcelona. Ich arbeite als Barbier.',
      'respuesta_correcta': 'Ich bin Venezolaner und wohne in Barcelona. Ich arbeite als Barbier.',
      'fonetica': '[ ij bin ve-ne-so-LA-ner unt VO-ne in bar-se-LO-na · ij AR-bai-te als bar-BIR ]',
      'traduccion_pregunta': 'Soy venezolano y vivo en Barcelona. Trabajo como barbero.',
      'lectura': true,
      'contexto_es': 'Te presentas de corrido',
    },

  ],
);
