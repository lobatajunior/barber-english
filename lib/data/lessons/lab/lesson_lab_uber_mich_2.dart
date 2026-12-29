import '../../../models/lesson.dart';

// MI ESTUDIO · Über mich 2 (A1 · alemán · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Ich tanze gern Salsa und Bachata             [ ij TAN-tse GERN SAL-sa unt ba-CHA-ta ]
//   Ich lerne gern neue Menschen kennen          [ ij LER-ne GERN NOI-e MEN-shen KE-nen ]
//   Jeden Tag trainiere ich meinen Körper und meinen Geist [ YE-den TAK tre-NI-re ij MAI-nen KÖR-per unt MAI-nen GAIST ]
//   Ich spreche mit Gott                         [ ij SHPRE-je mit GOT ]
//   Ich möchte mich verbessern und anderen helfen [ ij MÖJ-te mij fer-BE-sern unt AN-de-ren JEL-fen ]
//   Ich liebe gutes Essen und teile gern ein Lächeln [ ij LI-be GU-tes E-sen unt TAI-le GERN ain LE-jeln ]
//
// Molde directo: 'Su di me 2'. Repaso (EJ 01-03): frases de Über mich 1
// (mismas fonéticas).

const labLessonUberMich2 = Lesson(
  id: 17,
  title: 'Über mich 2',
  voz: 'hombre',
  description: 'Cuenta en alemán qué te gusta y cómo vives',
  emoji: '💬',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'de',
  descripcionEs:
      'Aprenderás a hablar en alemán de lo que te gusta: bailar, conocer '
      'gente, entrenar, tu fe, ayudar a otros y compartir.',
  motivacionEs: '¡Con estas 6 frases ya puedes hablar de ti en alemán! 💬',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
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
      'contexto_es': 'Toca cada expresión en alemán para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Soy venezolano"?',
      'traduccion_pregunta': 'Ich bin Venezolaner = Soy venezolano',
      'respuesta_correcta': 'Ich bin Venezolaner',
      'opciones': [
        'Ich bin Venezolaner',
        'Ich wohne in Barcelona',
        'Ich arbeite als Barbier',
        'Ich heiße Junior',
      ],
      'contexto_es': 'Ich bin Venezolaner [ ij bin ve-ne-so-LA-ner ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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
      'frase': 'Ich tanze gern Salsa und Bachata.',
      'respuesta_correcta': 'Ich tanze gern Salsa und Bachata.',
      'fonetica': '[ ij TAN-tse GERN SAL-sa unt ba-CHA-ta ]',
      'traduccion_pregunta': 'Me gusta bailar salsa y bachata.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me gusta bailar salsa y bachata',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich tanze gern Salsa und Bachata.',
      'traduccion_pregunta': 'Me gusta bailar salsa y bachata.',
      'palabras': [
        'Bachata',
        'und',
        'Salsa',
        'gern',
        'tanze',
        'Ich',
      ],
      'respuesta_correcta': 'Ich tanze gern Salsa und Bachata',
      'contexto_es': 'Me gusta bailar salsa y bachata',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich lerne gern neue Menschen kennen.',
      'respuesta_correcta': 'Ich lerne gern neue Menschen kennen.',
      'fonetica': '[ ij LER-ne GERN NOI-e MEN-shen KE-nen ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me gusta conocer gente nueva',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich lerne gern neue Menschen kennen.',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'palabras': [
        'kennen',
        'Menschen',
        'neue',
        'gern',
        'lerne',
        'Ich',
      ],
      'respuesta_correcta': 'Ich lerne gern neue Menschen kennen',
      'contexto_es': 'Me gusta conocer gente nueva',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Jeden Tag trainiere ich meinen Körper und meinen Geist.',
      'respuesta_correcta': 'Jeden Tag trainiere ich meinen Körper und meinen Geist.',
      'fonetica': '[ YE-den TAK tre-NI-re ij MAI-nen KÖR-per unt MAI-nen GAIST ]',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Cada día entreno mi cuerpo y mi mente',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Jeden Tag trainiere ich meinen Körper und meinen Geist.',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'palabras': [
        'Geist',
        'meinen',
        'und',
        'Körper',
        'meinen',
        'ich',
        'trainiere',
        'Tag',
        'Jeden',
      ],
      'respuesta_correcta': 'Jeden Tag trainiere ich meinen Körper und meinen Geist',
      'contexto_es': 'Cada día entreno mi cuerpo y mi mente',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit Gott.',
      'respuesta_correcta': 'Ich spreche mit Gott.',
      'fonetica': '[ ij SHPRE-je mit GOT ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con Dios',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit Gott.',
      'traduccion_pregunta': 'Hablo con Dios.',
      'palabras': [
        'Gott',
        'mit',
        'spreche',
        'Ich',
      ],
      'respuesta_correcta': 'Ich spreche mit Gott',
      'contexto_es': 'Hablo con Dios',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich möchte mich verbessern und anderen helfen.',
      'respuesta_correcta': 'Ich möchte mich verbessern und anderen helfen.',
      'fonetica': '[ ij MÖJ-te mij fer-BE-sern unt AN-de-ren JEL-fen ]',
      'traduccion_pregunta': 'Quiero mejorarme y ayudar a los demás.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Quiero mejorarme y ayudar a los demás',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich möchte mich verbessern und anderen helfen.',
      'traduccion_pregunta': 'Quiero mejorarme y ayudar a los demás.',
      'palabras': [
        'helfen',
        'anderen',
        'und',
        'verbessern',
        'mich',
        'möchte',
        'Ich',
      ],
      'respuesta_correcta': 'Ich möchte mich verbessern und anderen helfen',
      'contexto_es': 'Quiero mejorarme y ayudar a los demás',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich liebe gutes Essen und teile gern ein Lächeln.',
      'respuesta_correcta': 'Ich liebe gutes Essen und teile gern ein Lächeln.',
      'fonetica': '[ ij LI-be GU-tes E-sen unt TAI-le GERN ain LE-jeln ]',
      'traduccion_pregunta': 'Me encanta la buena comida y compartir sonrisas.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta la buena comida y compartir sonrisas',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich liebe gutes Essen und teile gern ein Lächeln.',
      'traduccion_pregunta': 'Me encanta la buena comida y compartir sonrisas.',
      'palabras': [
        'Lächeln',
        'ein',
        'gern',
        'teile',
        'und',
        'Essen',
        'gutes',
        'liebe',
        'Ich',
      ],
      'respuesta_correcta': 'Ich liebe gutes Essen und teile gern ein Lächeln',
      'contexto_es': 'Me encanta la buena comida y compartir sonrisas',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ich tanze gern Salsa und Bachata',
        'Ich lerne gern neue Menschen kennen',
        'Jeden Tag trainiere ich meinen Körper und meinen Geist',
        'Ich spreche mit Gott',
        'Ich möchte mich verbessern und anderen helfen',
        'Ich liebe gutes Essen und teile gern ein Lächeln',
      ],
      'parejas_espanol': [
        'Me gusta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Cada día entreno mi cuerpo y mi mente',
        'Hablo con Dios',
        'Quiero mejorarme y ayudar a los demás',
        'Me encanta la buena comida y compartir sonrisas',
      ],
      'contexto_es': 'Toca cada frase en alemán para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Hablo con Dios"?',
      'traduccion_pregunta': 'Ich spreche mit Gott = Hablo con Dios',
      'respuesta_correcta': 'Ich spreche mit Gott',
      'opciones': [
        'Ich spreche mit Gott',
        'Ich lerne gern neue Menschen kennen',
        'Ich tanze gern Salsa und Bachata',
        'Ich liebe gutes Essen und teile gern ein Lächeln',
      ],
      'contexto_es': 'Ich spreche mit Gott [ ij SHPRE-je mit GOT ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich möchte mich verbessern und anderen helfen.',
      'respuesta_correcta': 'Ich möchte mich verbessern und anderen helfen.',
      'fonetica': '[ ij MÖJ-te mij fer-BE-sern unt AN-de-ren JEL-fen ]',
      'traduccion_pregunta': 'Quiero mejorarme y ayudar a los demás.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Jeden Tag trainiere ich meinen Körper und meinen Geist.',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'palabras': [
        'Geist',
        'ich',
        'Jeden',
        'Körper',
        'meinen',
        'meinen',
        'Tag',
        'trainiere',
        'und',
      ],
      'respuesta_correcta': 'Jeden Tag trainiere ich meinen Körper und meinen Geist',
      'contexto_es': 'Cada día entreno mi cuerpo y mi mente',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich lerne gern neue Menschen kennen.',
      'respuesta_correcta': 'Ich lerne gern neue Menschen kennen.',
      'fonetica': '[ ij LER-ne GERN NOI-e MEN-shen KE-nen ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich liebe gutes Essen und teile gern ein Lächeln.',
      'respuesta_correcta': 'Ich liebe gutes Essen und teile gern ein Lächeln.',
      'fonetica': '[ ij LI-be GU-tes E-sen unt TAI-le GERN ain LE-jeln ]',
      'traduccion_pregunta': 'Me encanta la buena comida y compartir sonrisas.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich tanze gern Salsa und Bachata.',
      'traduccion_pregunta': 'Me gusta bailar salsa y bachata.',
      'palabras': [
        'Bachata',
        'gern',
        'Ich',
        'Salsa',
        'tanze',
        'und',
      ],
      'respuesta_correcta': 'Ich tanze gern Salsa und Bachata',
      'contexto_es': 'Me gusta bailar salsa y bachata',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Jeden Tag trainiere ich meinen Körper und meinen Geist.',
      'respuesta_correcta': 'Jeden Tag trainiere ich meinen Körper und meinen Geist.',
      'fonetica': '[ YE-den TAK tre-NI-re ij MAI-nen KÖR-per unt MAI-nen GAIST ]',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': 'Ich lerne gern neue Menschen kennen = Me gusta conocer gente nueva',
      'respuesta_correcta': 'Ich lerne gern neue Menschen kennen',
      'opciones': [
        'Ich lerne gern neue Menschen kennen',
        'Ich tanze gern Salsa und Bachata',
        'Ich liebe gutes Essen und teile gern ein Lächeln',
        'Ich spreche mit Gott',
      ],
      'contexto_es': 'Ich lerne gern neue Menschen kennen [ ij LER-ne GERN NOI-e MEN-shen KE-nen ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit Gott.',
      'respuesta_correcta': 'Ich spreche mit Gott.',
      'fonetica': '[ ij SHPRE-je mit GOT ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich tanze gern Salsa und Bachata und lerne gern neue Menschen kennen.',
      'respuesta_correcta': 'Ich tanze gern Salsa und Bachata und lerne gern neue Menschen kennen.',
      'fonetica': '[ ij TAN-tse GERN SAL-sa unt ba-CHA-ta unt LER-ne GERN NOI-e MEN-shen KE-nen ]',
      'traduccion_pregunta': 'Me gusta bailar salsa y bachata y me gusta conocer gente nueva.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Jeden Tag trainiere ich meinen Körper und meinen Geist. Ich spreche mit Gott und möchte mich verbessern und anderen helfen.',
      'respuesta_correcta': 'Jeden Tag trainiere ich meinen Körper und meinen Geist. Ich spreche mit Gott und möchte mich verbessern und anderen helfen.',
      'fonetica': '[ YE-den TAK tre-NI-re ij MAI-nen KÖR-per unt MAI-nen GAIST · ij SHPRE-je mit GOT unt MÖJ-te mij fer-BE-sern unt AN-de-ren JEL-fen ]',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente. Hablo con Dios y quiero mejorarme y ayudar a los demás.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich liebe gutes Essen und teile gern ein Lächeln.',
      'respuesta_correcta': 'Ich liebe gutes Essen und teile gern ein Lächeln.',
      'fonetica': '[ ij LI-be GU-tes E-sen unt TAI-le GERN ain LE-jeln ]',
      'traduccion_pregunta': 'Me encanta la buena comida y compartir sonrisas.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

  ],
);
