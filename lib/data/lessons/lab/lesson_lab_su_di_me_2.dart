import '../../../models/lesson.dart';

// MI ESTUDIO · Su di me 2 (A1 · italiano · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Amo ballare salsa e bachata                  [ A-mo ba-LA-re SAL-sa e ba-CHA-ta ]
//   Mi piace conoscere gente nuova               [ mi PIA-che ko-NO-she-re YEN-te NUO-va ]
//   Ogni giorno alleno corpo e mente             [ O-ñi YOR-no al-LE-no KOR-po e MEN-te ]
//   Parlo con Dio                                [ PAR-lo kon DI-o ]
//   Cerco di migliorarmi aiutando gli altri      [ CHER-ko di mi-llo-RAR-mi a-iu-TAN-do lli AL-tri ]
//   Amo mangiare bene e condividere sorrisi      [ A-mo man-YA-re BE-ne e kon-di-VI-de-re sor-RI-si ]
//
// Repaso (EJ 01-03): frases de Su di me 1 (mismas fonéticas).

const labLessonSuDiMe2 = Lesson(
  id: 11,
  title: 'Su di me 2',
  voz: 'hombre',
  description: 'Cuenta en italiano qué te gusta y cómo vives',
  emoji: '💬',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'it',
  descripcionEs:
      'Aprenderás a hablar en italiano de lo que te gusta: bailar, conocer '
      'gente, entrenar, tu fe, ayudar a otros y compartir.',
  motivacionEs: '¡Con estas 6 frases ya puedes hablar de ti en italiano! 💬',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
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
      'contexto_es': 'Toca cada expresión en italiano para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Soy venezolano"?',
      'traduccion_pregunta': 'Sono venezuelano = Soy venezolano',
      'respuesta_correcta': 'Sono venezuelano',
      'opciones': [
        'Sono venezuelano',
        'Vivo a Barcellona',
        'Lavoro come barbiere',
        'Mi chiamo Junior',
      ],
      'contexto_es': 'Sono venezuelano [ SO-no ve-ne-sue-LA-no ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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
      'frase': 'Amo ballare salsa e bachata.',
      'respuesta_correcta': 'Amo ballare salsa e bachata.',
      'fonetica': '[ A-mo ba-LA-re SAL-sa e ba-CHA-ta ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta bailar salsa y bachata',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo ballare salsa e bachata.',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'bachata',
        'e',
        'salsa',
        'ballare',
        'Amo',
      ],
      'respuesta_correcta': 'Amo ballare salsa e bachata',
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi piace conoscere gente nuova.',
      'respuesta_correcta': 'Mi piace conoscere gente nuova.',
      'fonetica': '[ mi PIA-che ko-NO-she-re YEN-te NUO-va ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me gusta conocer gente nueva',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi piace conoscere gente nuova.',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'palabras': [
        'nuova',
        'gente',
        'conoscere',
        'piace',
        'Mi',
      ],
      'respuesta_correcta': 'Mi piace conoscere gente nuova',
      'contexto_es': 'Me gusta conocer gente nueva',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ogni giorno alleno corpo e mente.',
      'respuesta_correcta': 'Ogni giorno alleno corpo e mente.',
      'fonetica': '[ O-ñi YOR-no al-LE-no KOR-po e MEN-te ]',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Cada día entreno cuerpo y mente',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ogni giorno alleno corpo e mente.',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'palabras': [
        'mente',
        'e',
        'corpo',
        'alleno',
        'giorno',
        'Ogni',
      ],
      'respuesta_correcta': 'Ogni giorno alleno corpo e mente',
      'contexto_es': 'Cada día entreno cuerpo y mente',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Parlo con Dio.',
      'respuesta_correcta': 'Parlo con Dio.',
      'fonetica': '[ PAR-lo kon DI-o ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con Dios',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Parlo con Dio.',
      'traduccion_pregunta': 'Hablo con Dios.',
      'palabras': [
        'Dio',
        'con',
        'Parlo',
      ],
      'respuesta_correcta': 'Parlo con Dio',
      'contexto_es': 'Hablo con Dios',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Cerco di migliorarmi aiutando gli altri.',
      'respuesta_correcta': 'Cerco di migliorarmi aiutando gli altri.',
      'fonetica': '[ CHER-ko di mi-llo-RAR-mi a-iu-TAN-do lli AL-tri ]',
      'traduccion_pregunta': 'Busco mejorarme ayudando a los demás.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Busco mejorarme ayudando a los demás',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Cerco di migliorarmi aiutando gli altri.',
      'traduccion_pregunta': 'Busco mejorarme ayudando a los demás.',
      'palabras': [
        'altri',
        'gli',
        'aiutando',
        'migliorarmi',
        'di',
        'Cerco',
      ],
      'respuesta_correcta': 'Cerco di migliorarmi aiutando gli altri',
      'contexto_es': 'Busco mejorarme ayudando a los demás',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo mangiare bene e condividere sorrisi.',
      'respuesta_correcta': 'Amo mangiare bene e condividere sorrisi.',
      'fonetica': '[ A-mo man-YA-re BE-ne e kon-di-VI-de-re sor-RI-si ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo mangiare bene e condividere sorrisi.',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'palabras': [
        'sorrisi',
        'condividere',
        'e',
        'bene',
        'mangiare',
        'Amo',
      ],
      'respuesta_correcta': 'Amo mangiare bene e condividere sorrisi',
      'contexto_es': 'Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Amo ballare salsa e bachata',
        'Mi piace conoscere gente nuova',
        'Ogni giorno alleno corpo e mente',
        'Parlo con Dio',
        'Cerco di migliorarmi aiutando gli altri',
        'Amo mangiare bene e condividere sorrisi',
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Cada día entreno cuerpo y mente',
        'Hablo con Dios',
        'Busco mejorarme ayudando a los demás',
        'Me encanta comer bien y compartir sonrisas',
      ],
      'contexto_es': 'Toca cada frase en italiano para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Hablo con Dios"?',
      'traduccion_pregunta': 'Parlo con Dio = Hablo con Dios',
      'respuesta_correcta': 'Parlo con Dio',
      'opciones': [
        'Parlo con Dio',
        'Mi piace conoscere gente nuova',
        'Amo ballare salsa e bachata',
        'Amo mangiare bene e condividere sorrisi',
      ],
      'contexto_es': 'Parlo con Dio [ PAR-lo kon DI-o ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Cerco di migliorarmi aiutando gli altri.',
      'respuesta_correcta': 'Cerco di migliorarmi aiutando gli altri.',
      'fonetica': '[ CHER-ko di mi-llo-RAR-mi a-iu-TAN-do lli AL-tri ]',
      'traduccion_pregunta': 'Busco mejorarme ayudando a los demás.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ogni giorno alleno corpo e mente.',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'palabras': [
        'alleno',
        'corpo',
        'e',
        'giorno',
        'mente',
        'Ogni',
      ],
      'respuesta_correcta': 'Ogni giorno alleno corpo e mente',
      'contexto_es': 'Cada día entreno cuerpo y mente',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi piace conoscere gente nuova.',
      'respuesta_correcta': 'Mi piace conoscere gente nuova.',
      'fonetica': '[ mi PIA-che ko-NO-she-re YEN-te NUO-va ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo mangiare bene e condividere sorrisi.',
      'respuesta_correcta': 'Amo mangiare bene e condividere sorrisi.',
      'fonetica': '[ A-mo man-YA-re BE-ne e kon-di-VI-de-re sor-RI-si ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo ballare salsa e bachata.',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'Amo',
        'bachata',
        'ballare',
        'e',
        'salsa',
      ],
      'respuesta_correcta': 'Amo ballare salsa e bachata',
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ogni giorno alleno corpo e mente.',
      'respuesta_correcta': 'Ogni giorno alleno corpo e mente.',
      'fonetica': '[ O-ñi YOR-no al-LE-no KOR-po e MEN-te ]',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': 'Mi piace conoscere gente nuova = Me gusta conocer gente nueva',
      'respuesta_correcta': 'Mi piace conoscere gente nuova',
      'opciones': [
        'Mi piace conoscere gente nuova',
        'Amo ballare salsa e bachata',
        'Amo mangiare bene e condividere sorrisi',
        'Parlo con Dio',
      ],
      'contexto_es': 'Mi piace conoscere gente nuova [ mi PIA-che ko-NO-she-re YEN-te NUO-va ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Parlo con Dio.',
      'respuesta_correcta': 'Parlo con Dio.',
      'fonetica': '[ PAR-lo kon DI-o ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Amo ballare salsa e bachata, e mi piace conoscere gente nuova.',
      'respuesta_correcta': 'Amo ballare salsa e bachata, e mi piace conoscere gente nuova.',
      'fonetica': '[ A-mo ba-LA-re SAL-sa e ba-CHA-ta · e mi PIA-che ko-NO-she-re YEN-te NUO-va ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata, y me gusta conocer gente nueva.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ogni giorno alleno corpo e mente, parlo con Dio, e cerco di migliorarmi aiutando gli altri.',
      'respuesta_correcta': 'Ogni giorno alleno corpo e mente, parlo con Dio, e cerco di migliorarmi aiutando gli altri.',
      'fonetica': '[ O-ñi YOR-no al-LE-no KOR-po e MEN-te · PAR-lo kon DI-o · e CHER-ko di mi-llo-RAR-mi a-iu-TAN-do lli AL-tri ]',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente, hablo con Dios y busco mejorarme ayudando a los demás.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Amo mangiare bene e condividere sorrisi.',
      'respuesta_correcta': 'Amo mangiare bene e condividere sorrisi.',
      'fonetica': '[ A-mo man-YA-re BE-ne e kon-di-VI-de-re sor-RI-si ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

  ],
);
