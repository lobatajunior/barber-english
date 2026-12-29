import '../../../models/lesson.dart';

// MI ESTUDIO · Sobre mim 2 (A1 · portugués · presentarte)
// Orden y contenido fijados por Junior. Molde de 'About me 1' y 'About me 2'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Amo dançar salsa e bachata                   [ A-mu dan-SAR SAL-sa i ba-SHA-ta ]
//   Gosto de conhecer pessoas novas              [ GOS-tu dyi ko-ñe-SER pe-SO-as NO-vas ]
//   Todos os dias treino meu corpo e mente       [ TO-dus us DYI-as TREI-nu meu KOR-pu i MEN-ti ]
//   Converso com Deus                            [ kon-VER-su kon DEUS ]
//   Busco me superar ajudando os outros          [ BUS-ku mi su-pe-RAR a-yu-DAN-du us OU-trus ]
//   Amo comer bem e compartilhar sorrisos        [ A-mu ko-MER BEIN i kom-par-chi-LYAR so-RRI-zus ]
//
// Molde directo: 'Su di me 2'. Repaso (EJ 01-03): frases de Sobre mim 1
// (mismas fonéticas).

const labLessonSobreMim2 = Lesson(
  id: 15,
  title: 'Sobre mim 2',
  voz: 'hombre',
  description: 'Cuenta en portugués qué te gusta y cómo vives',
  emoji: '💬',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'pt',
  descripcionEs:
      'Aprenderás a hablar en portugués de lo que te gusta: bailar, conocer '
      'gente, entrenar, tu fe, ayudar a otros y compartir.',
  motivacionEs: '¡Con estas 6 frases ya puedes hablar de ti en portugués! 💬',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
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
      'contexto_es': 'Toca cada expresión en portugués para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Soy venezolano"?',
      'traduccion_pregunta': 'Sou venezuelano = Soy venezolano',
      'respuesta_correcta': 'Sou venezuelano',
      'opciones': [
        'Sou venezuelano',
        'Moro em Barcelona',
        'Trabalho como barbeiro',
        'Meu nome é Junior',
      ],
      'contexto_es': 'Sou venezuelano [ SOU ve-ne-sue-LA-nu ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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
      'frase': 'Amo dançar salsa e bachata.',
      'respuesta_correcta': 'Amo dançar salsa e bachata.',
      'fonetica': '[ A-mu dan-SAR SAL-sa i ba-SHA-ta ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta bailar salsa y bachata',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo dançar salsa e bachata.',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'bachata',
        'e',
        'salsa',
        'dançar',
        'Amo',
      ],
      'respuesta_correcta': 'Amo dançar salsa e bachata',
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Gosto de conhecer pessoas novas.',
      'respuesta_correcta': 'Gosto de conhecer pessoas novas.',
      'fonetica': '[ GOS-tu dyi ko-ñe-SER pe-SO-as NO-vas ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me gusta conocer gente nueva',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Gosto de conhecer pessoas novas.',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'palabras': [
        'novas',
        'pessoas',
        'conhecer',
        'de',
        'Gosto',
      ],
      'respuesta_correcta': 'Gosto de conhecer pessoas novas',
      'contexto_es': 'Me gusta conocer gente nueva',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Todos os dias treino meu corpo e mente.',
      'respuesta_correcta': 'Todos os dias treino meu corpo e mente.',
      'fonetica': '[ TO-dus us DYI-as TREI-nu meu KOR-pu i MEN-ti ]',
      'traduccion_pregunta': 'Todos los días entreno mi cuerpo y mi mente.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Todos los días entreno mi cuerpo y mi mente',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Todos os dias treino meu corpo e mente.',
      'traduccion_pregunta': 'Todos los días entreno mi cuerpo y mi mente.',
      'palabras': [
        'mente',
        'e',
        'corpo',
        'meu',
        'treino',
        'dias',
        'os',
        'Todos',
      ],
      'respuesta_correcta': 'Todos os dias treino meu corpo e mente',
      'contexto_es': 'Todos los días entreno mi cuerpo y mi mente',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Converso com Deus.',
      'respuesta_correcta': 'Converso com Deus.',
      'fonetica': '[ kon-VER-su kon DEUS ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con Dios',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Converso com Deus.',
      'traduccion_pregunta': 'Hablo con Dios.',
      'palabras': [
        'Deus',
        'com',
        'Converso',
      ],
      'respuesta_correcta': 'Converso com Deus',
      'contexto_es': 'Hablo con Dios',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Busco me superar ajudando os outros.',
      'respuesta_correcta': 'Busco me superar ajudando os outros.',
      'fonetica': '[ BUS-ku mi su-pe-RAR a-yu-DAN-du us OU-trus ]',
      'traduccion_pregunta': 'Busco superarme ayudando a los demás.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Busco superarme ayudando a los demás',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Busco me superar ajudando os outros.',
      'traduccion_pregunta': 'Busco superarme ayudando a los demás.',
      'palabras': [
        'outros',
        'os',
        'ajudando',
        'superar',
        'me',
        'Busco',
      ],
      'respuesta_correcta': 'Busco me superar ajudando os outros',
      'contexto_es': 'Busco superarme ayudando a los demás',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo comer bem e compartilhar sorrisos.',
      'respuesta_correcta': 'Amo comer bem e compartilhar sorrisos.',
      'fonetica': '[ A-mu ko-MER BEIN i kom-par-chi-LYAR so-RRI-zus ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo comer bem e compartilhar sorrisos.',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'palabras': [
        'sorrisos',
        'compartilhar',
        'e',
        'bem',
        'comer',
        'Amo',
      ],
      'respuesta_correcta': 'Amo comer bem e compartilhar sorrisos',
      'contexto_es': 'Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Amo dançar salsa e bachata',
        'Gosto de conhecer pessoas novas',
        'Todos os dias treino meu corpo e mente',
        'Converso com Deus',
        'Busco me superar ajudando os outros',
        'Amo comer bem e compartilhar sorrisos',
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Todos los días entreno mi cuerpo y mi mente',
        'Hablo con Dios',
        'Busco superarme ayudando a los demás',
        'Me encanta comer bien y compartir sonrisas',
      ],
      'contexto_es': 'Toca cada frase en portugués para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Hablo con Dios"?',
      'traduccion_pregunta': 'Converso com Deus = Hablo con Dios',
      'respuesta_correcta': 'Converso com Deus',
      'opciones': [
        'Converso com Deus',
        'Gosto de conhecer pessoas novas',
        'Amo dançar salsa e bachata',
        'Amo comer bem e compartilhar sorrisos',
      ],
      'contexto_es': 'Converso com Deus [ kon-VER-su kon DEUS ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Busco me superar ajudando os outros.',
      'respuesta_correcta': 'Busco me superar ajudando os outros.',
      'fonetica': '[ BUS-ku mi su-pe-RAR a-yu-DAN-du us OU-trus ]',
      'traduccion_pregunta': 'Busco superarme ayudando a los demás.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Todos os dias treino meu corpo e mente.',
      'traduccion_pregunta': 'Todos los días entreno mi cuerpo y mi mente.',
      'palabras': [
        'corpo',
        'dias',
        'e',
        'mente',
        'meu',
        'os',
        'Todos',
        'treino',
      ],
      'respuesta_correcta': 'Todos os dias treino meu corpo e mente',
      'contexto_es': 'Todos los días entreno mi cuerpo y mi mente',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Gosto de conhecer pessoas novas.',
      'respuesta_correcta': 'Gosto de conhecer pessoas novas.',
      'fonetica': '[ GOS-tu dyi ko-ñe-SER pe-SO-as NO-vas ]',
      'traduccion_pregunta': 'Me gusta conocer gente nueva.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo comer bem e compartilhar sorrisos.',
      'respuesta_correcta': 'Amo comer bem e compartilhar sorrisos.',
      'fonetica': '[ A-mu ko-MER BEIN i kom-par-chi-LYAR so-RRI-zus ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Amo dançar salsa e bachata.',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'Amo',
        'bachata',
        'dançar',
        'e',
        'salsa',
      ],
      'respuesta_correcta': 'Amo dançar salsa e bachata',
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Todos os dias treino meu corpo e mente.',
      'respuesta_correcta': 'Todos os dias treino meu corpo e mente.',
      'fonetica': '[ TO-dus us DYI-as TREI-nu meu KOR-pu i MEN-ti ]',
      'traduccion_pregunta': 'Todos los días entreno mi cuerpo y mi mente.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': 'Gosto de conhecer pessoas novas = Me gusta conocer gente nueva',
      'respuesta_correcta': 'Gosto de conhecer pessoas novas',
      'opciones': [
        'Gosto de conhecer pessoas novas',
        'Amo dançar salsa e bachata',
        'Amo comer bem e compartilhar sorrisos',
        'Converso com Deus',
      ],
      'contexto_es': 'Gosto de conhecer pessoas novas [ GOS-tu dyi ko-ñe-SER pe-SO-as NO-vas ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Converso com Deus.',
      'respuesta_correcta': 'Converso com Deus.',
      'fonetica': '[ kon-VER-su kon DEUS ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Amo dançar salsa e bachata, e gosto de conhecer pessoas novas.',
      'respuesta_correcta': 'Amo dançar salsa e bachata, e gosto de conhecer pessoas novas.',
      'fonetica': '[ A-mu dan-SAR SAL-sa i ba-SHA-ta · i GOS-tu dyi ko-ñe-SER pe-SO-as NO-vas ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata, y me gusta conocer gente nueva.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Todos os dias treino meu corpo e mente, converso com Deus e busco me superar ajudando os outros.',
      'respuesta_correcta': 'Todos os dias treino meu corpo e mente, converso com Deus e busco me superar ajudando os outros.',
      'fonetica': '[ TO-dus us DYI-as TREI-nu meu KOR-pu i MEN-ti · kon-VER-su kon DEUS · i BUS-ku mi su-pe-RAR a-yu-DAN-du us OU-trus ]',
      'traduccion_pregunta': 'Todos los días entreno mi cuerpo y mi mente, hablo con Dios y busco superarme ayudando a los demás.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Amo comer bem e compartilhar sorrisos.',
      'respuesta_correcta': 'Amo comer bem e compartilhar sorrisos.',
      'fonetica': '[ A-mu ko-MER BEIN i kom-par-chi-LYAR so-RRI-zus ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

  ],
);
