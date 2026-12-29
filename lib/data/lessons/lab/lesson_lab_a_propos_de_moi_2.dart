import '../../../models/lesson.dart';

// MI ESTUDIO · À propos de moi 2 (A1 · francés · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   J'adore danser la salsa et la bachata        [ ya-DOR dan-SE la SAL-sa e la ba-CHA-ta ]
//   J'aime rencontrer de nouvelles personnes     [ yem ran-kon-TRE de nu-VEL per-SON ]
//   Chaque jour j'entraîne mon corps et mon esprit [ shak YUR yan-TREN mon KOR e mon es-PRI ]
//   Je parle à Dieu                              [ ye parl a DIÖ ]
//   Je cherche à me surpasser en aidant les autres [ ye SHERSH a me sür-pa-SE an e-DAN le-ZOTR ]
//   J'adore bien manger et partager des sourires [ ya-DOR bien man-YE e par-ta-YE de su-RIR ]
//
// Molde directo: 'Su di me 2'. Repaso (EJ 01-03): frases de À propos de
// moi 1 (mismas fonéticas).

const labLessonAProposDeMoi2 = Lesson(
  id: 13,
  title: 'À propos de moi 2',
  voz: 'hombre',
  description: 'Cuenta en francés qué te gusta y cómo vives',
  emoji: '💬',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'fr',
  descripcionEs:
      'Aprenderás a hablar en francés de lo que te gusta: bailar, conocer '
      'gente, entrenar, tu fe, ayudar a otros y compartir.',
  motivacionEs: '¡Con estas 6 frases ya puedes hablar de ti en francés! 💬',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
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
      'contexto_es': 'Toca cada expresión en francés para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Soy venezolano"?',
      'traduccion_pregunta': 'Je suis vénézuélien = Soy venezolano',
      'respuesta_correcta': 'Je suis vénézuélien',
      'opciones': [
        'Je suis vénézuélien',
        "J'habite à Barcelone",
        'Je travaille comme barbier',
        "Je m'appelle Junior",
      ],
      'contexto_es': 'Je suis vénézuélien [ ye SUI ve-ne-sue-LIEN ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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
      'frase': "J'adore danser la salsa et la bachata.",
      'respuesta_correcta': "J'adore danser la salsa et la bachata.",
      'fonetica': '[ ya-DOR dan-SE la SAL-sa e la ba-CHA-ta ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta bailar salsa y bachata',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'adore danser la salsa et la bachata.",
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'bachata',
        'la',
        'et',
        'salsa',
        'la',
        'danser',
        "J'adore",
      ],
      'respuesta_correcta': "J'adore danser la salsa et la bachata",
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'aime rencontrer de nouvelles personnes.",
      'respuesta_correcta': "J'aime rencontrer de nouvelles personnes.",
      'fonetica': '[ yem ran-kon-TRE de nu-VEL per-SON ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me gusta conocer gente nueva',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'aime rencontrer de nouvelles personnes.",
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'palabras': [
        'personnes',
        'nouvelles',
        'de',
        'rencontrer',
        "J'aime",
      ],
      'respuesta_correcta': "J'aime rencontrer de nouvelles personnes",
      'contexto_es': 'Me gusta conocer gente nueva',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Chaque jour j'entraîne mon corps et mon esprit.",
      'respuesta_correcta': "Chaque jour j'entraîne mon corps et mon esprit.",
      'fonetica': '[ shak YUR yan-TREN mon KOR e mon es-PRI ]',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Cada día entreno mi cuerpo y mi mente',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Chaque jour j'entraîne mon corps et mon esprit.",
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'palabras': [
        'esprit',
        'mon',
        'et',
        'corps',
        'mon',
        "j'entraîne",
        'jour',
        'Chaque',
      ],
      'respuesta_correcta': "Chaque jour j'entraîne mon corps et mon esprit",
      'contexto_es': 'Cada día entreno mi cuerpo y mi mente',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle à Dieu.',
      'respuesta_correcta': 'Je parle à Dieu.',
      'fonetica': '[ ye parl a DIÖ ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con Dios',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle à Dieu.',
      'traduccion_pregunta': 'Hablo con Dios.',
      'palabras': [
        'Dieu',
        'à',
        'parle',
        'Je',
      ],
      'respuesta_correcta': 'Je parle à Dieu',
      'contexto_es': 'Hablo con Dios',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je cherche à me surpasser en aidant les autres.',
      'respuesta_correcta': 'Je cherche à me surpasser en aidant les autres.',
      'fonetica': '[ ye SHERSH a me sür-pa-SE an e-DAN le-ZOTR ]',
      'traduccion_pregunta': 'Busco superarme ayudando a los demás.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Busco superarme ayudando a los demás',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je cherche à me surpasser en aidant les autres.',
      'traduccion_pregunta': 'Busco superarme ayudando a los demás.',
      'palabras': [
        'autres',
        'les',
        'aidant',
        'en',
        'surpasser',
        'me',
        'à',
        'cherche',
        'Je',
      ],
      'respuesta_correcta': 'Je cherche à me surpasser en aidant les autres',
      'contexto_es': 'Busco superarme ayudando a los demás',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'adore bien manger et partager des sourires.",
      'respuesta_correcta': "J'adore bien manger et partager des sourires.",
      'fonetica': '[ ya-DOR bien man-YE e par-ta-YE de su-RIR ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'adore bien manger et partager des sourires.",
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'palabras': [
        'sourires',
        'des',
        'partager',
        'et',
        'manger',
        'bien',
        "J'adore",
      ],
      'respuesta_correcta': "J'adore bien manger et partager des sourires",
      'contexto_es': 'Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "J'adore danser la salsa et la bachata",
        "J'aime rencontrer de nouvelles personnes",
        "Chaque jour j'entraîne mon corps et mon esprit",
        'Je parle à Dieu',
        'Je cherche à me surpasser en aidant les autres',
        "J'adore bien manger et partager des sourires",
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Cada día entreno mi cuerpo y mi mente',
        'Hablo con Dios',
        'Busco superarme ayudando a los demás',
        'Me encanta comer bien y compartir sonrisas',
      ],
      'contexto_es': 'Toca cada frase en francés para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Hablo con Dios"?',
      'traduccion_pregunta': 'Je parle à Dieu = Hablo con Dios',
      'respuesta_correcta': 'Je parle à Dieu',
      'opciones': [
        'Je parle à Dieu',
        "J'aime rencontrer de nouvelles personnes",
        "J'adore danser la salsa et la bachata",
        "J'adore bien manger et partager des sourires",
      ],
      'contexto_es': 'Je parle à Dieu [ ye parl a DIÖ ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je cherche à me surpasser en aidant les autres.',
      'respuesta_correcta': 'Je cherche à me surpasser en aidant les autres.',
      'fonetica': '[ ye SHERSH a me sür-pa-SE an e-DAN le-ZOTR ]',
      'traduccion_pregunta': 'Busco superarme ayudando a los demás.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Chaque jour j'entraîne mon corps et mon esprit.",
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'palabras': [
        'Chaque',
        'corps',
        'esprit',
        'et',
        "j'entraîne",
        'jour',
        'mon',
        'mon',
      ],
      'respuesta_correcta': "Chaque jour j'entraîne mon corps et mon esprit",
      'contexto_es': 'Cada día entreno mi cuerpo y mi mente',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'aime rencontrer de nouvelles personnes.",
      'respuesta_correcta': "J'aime rencontrer de nouvelles personnes.",
      'fonetica': '[ yem ran-kon-TRE de nu-VEL per-SON ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'adore bien manger et partager des sourires.",
      'respuesta_correcta': "J'adore bien manger et partager des sourires.",
      'fonetica': '[ ya-DOR bien man-YE e par-ta-YE de su-RIR ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "J'adore danser la salsa et la bachata.",
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'bachata',
        'danser',
        'et',
        "J'adore",
        'la',
        'la',
        'salsa',
      ],
      'respuesta_correcta': "J'adore danser la salsa et la bachata",
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Chaque jour j'entraîne mon corps et mon esprit.",
      'respuesta_correcta': "Chaque jour j'entraîne mon corps et mon esprit.",
      'fonetica': '[ shak YUR yan-TREN mon KOR e mon es-PRI ]',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en francés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': "J'aime rencontrer de nouvelles personnes = Me gusta conocer gente nueva",
      'respuesta_correcta': "J'aime rencontrer de nouvelles personnes",
      'opciones': [
        "J'aime rencontrer de nouvelles personnes",
        "J'adore danser la salsa et la bachata",
        "J'adore bien manger et partager des sourires",
        'Je parle à Dieu',
      ],
      'contexto_es': "J'aime rencontrer de nouvelles personnes [ yem ran-kon-TRE de nu-VEL per-SON ]",
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Je parle à Dieu.',
      'respuesta_correcta': 'Je parle à Dieu.',
      'fonetica': '[ ye parl a DIÖ ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "J'adore danser la salsa et la bachata, et j'aime rencontrer de nouvelles personnes.",
      'respuesta_correcta': "J'adore danser la salsa et la bachata, et j'aime rencontrer de nouvelles personnes.",
      'fonetica': '[ ya-DOR dan-SE la SAL-sa e la ba-CHA-ta · e yem ran-kon-TRE de nu-VEL per-SON ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata, y me gusta conocer gente nueva.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "Chaque jour, j'entraîne mon corps et mon esprit, je parle à Dieu et je cherche à me surpasser en aidant les autres.",
      'respuesta_correcta': "Chaque jour, j'entraîne mon corps et mon esprit, je parle à Dieu et je cherche à me surpasser en aidant les autres.",
      'fonetica': '[ shak YUR yan-TREN mon KOR e mon es-PRI · ye parl a DIÖ · e ye SHERSH a me sür-pa-SE an e-DAN le-ZOTR ]',
      'traduccion_pregunta': 'Cada día entreno mi cuerpo y mi mente, hablo con Dios y busco superarme ayudando a los demás.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "J'adore bien manger et partager des sourires.",
      'respuesta_correcta': "J'adore bien manger et partager des sourires.",
      'fonetica': '[ ya-DOR bien man-YE e par-ta-YE de su-RIR ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

  ],
);
