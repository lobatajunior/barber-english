import '../../../models/lesson.dart';

// MI ESTUDIO · About me 2 (A2 · presentarte)
// Orden y contenido fijados por Junior. Formato de 'Can I get you...?'.
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   I love dancing salsa and bachata             [ ai LAV DAN-sin SAL-sa and ba-CHA-ta ]
//   I enjoy meeting new people                   [ ai en-YOI MI-tin niu PI-pol ]
//   Every day I train my body and mind           [ E-vri dei ai TREIN mai BA-di and MAIND ]
//   I talk to God                                [ ai TOK tu GAD ]
//   I try to improve myself by helping others    [ ai TRAI tu im-PRUV mai-SELF bai JEL-pin O-ders ]
//   I love eating good food and sharing smiles   [ ai LAV I-tin GUD FUD and SHE-rin SMAILS ]
//
// Repaso: P2-P5 de About me 1 (mismas fonéticas).

const labLessonAboutMe2 = Lesson(
  id: 9,
  title: 'About me 2',
  voz: 'hombre',
  description: 'Cuenta qué te gusta y cómo vives',
  emoji: '💬',
  level: Level.A2,
  escuchaPrevia: true,
  descripcionEs:
      'Aprenderás a hablar de lo que te gusta: bailar, conocer gente, entrenar, '
      'tu fe, ayudar a otros y compartir.',
  motivacionEs: '¡Con estas 6 frases ya puedes hablar de ti! 💬',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        "I'm thirty-six years old",
        "I'm Venezuelan",
        'I live in Barcelona',
        'I work as a barber',
      ],
      'parejas_espanol': [
        'Tengo treinta y seis años',
        'Soy venezolano',
        'Vivo en Barcelona',
        'Trabajo como barbero',
      ],
      'contexto_es': 'Toca cada expresión en inglés para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Soy venezolano"?',
      'traduccion_pregunta': "I'm Venezuelan = Soy venezolano",
      'respuesta_correcta': "I'm Venezuelan",
      'opciones': [
        "I'm Venezuelan",
        'I live in Barcelona',
        'I work as a barber',
        'My name is Junior',
      ],
      'contexto_es': "I'm Venezuelan [ aim ve-ne-SUEI-lan ]",
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I love dancing salsa and bachata.',
      'respuesta_correcta': 'I love dancing salsa and bachata.',
      'fonetica': '[ ai LAV DAN-sin SAL-sa and ba-CHA-ta ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta bailar salsa y bachata',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I love dancing salsa and bachata.',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'bachata',
        'and',
        'salsa',
        'dancing',
        'love',
        'I',
      ],
      'respuesta_correcta': 'I love dancing salsa and bachata',
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I enjoy meeting new people.',
      'respuesta_correcta': 'I enjoy meeting new people.',
      'fonetica': '[ ai en-YOI MI-tin niu PI-pol ]',
      'traduccion_pregunta': 'Disfruto conocer gente nueva.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Disfruto conocer gente nueva',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I enjoy meeting new people.',
      'traduccion_pregunta': 'Disfruto conocer gente nueva.',
      'palabras': [
        'people',
        'new',
        'meeting',
        'enjoy',
        'I',
      ],
      'respuesta_correcta': 'I enjoy meeting new people',
      'contexto_es': 'Disfruto conocer gente nueva',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Every day I train my body and mind.',
      'respuesta_correcta': 'Every day I train my body and mind.',
      'fonetica': '[ E-vri dei ai TREIN mai BA-di and MAIND ]',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Cada día entreno cuerpo y mente',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Every day I train my body and mind.',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'palabras': [
        'mind',
        'and',
        'body',
        'my',
        'train',
        'I',
        'day',
        'Every',
      ],
      'respuesta_correcta': 'Every day I train my body and mind',
      'contexto_es': 'Cada día entreno cuerpo y mente',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I talk to God.',
      'respuesta_correcta': 'I talk to God.',
      'fonetica': '[ ai TOK tu GAD ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con Dios',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I talk to God.',
      'traduccion_pregunta': 'Hablo con Dios.',
      'palabras': [
        'God',
        'to',
        'talk',
        'I',
      ],
      'respuesta_correcta': 'I talk to God',
      'contexto_es': 'Hablo con Dios',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I try to improve myself by helping others.',
      'respuesta_correcta': 'I try to improve myself by helping others.',
      'fonetica': '[ ai TRAI tu im-PRUV mai-SELF bai JEL-pin O-ders ]',
      'traduccion_pregunta': 'Busco superarme ayudando a otros.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Busco superarme ayudando a otros',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I try to improve myself by helping others.',
      'traduccion_pregunta': 'Busco superarme ayudando a otros.',
      'palabras': [
        'others',
        'helping',
        'by',
        'myself',
        'improve',
        'to',
        'try',
        'I',
      ],
      'respuesta_correcta': 'I try to improve myself by helping others',
      'contexto_es': 'Busco superarme ayudando a otros',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I love eating good food and sharing smiles.',
      'respuesta_correcta': 'I love eating good food and sharing smiles.',
      'fonetica': '[ ai LAV I-tin GUD FUD and SHE-rin SMAILS ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I love eating good food and sharing smiles.',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'palabras': [
        'smiles',
        'sharing',
        'and',
        'food',
        'good',
        'eating',
        'love',
        'I',
      ],
      'respuesta_correcta': 'I love eating good food and sharing smiles',
      'contexto_es': 'Me encanta comer bien y compartir sonrisas',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'I love dancing salsa and bachata',
        'I enjoy meeting new people',
        'Every day I train my body and mind',
        'I talk to God',
        'I try to improve myself by helping others',
        'I love eating good food and sharing smiles',
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Disfruto conocer gente nueva',
        'Cada día entreno cuerpo y mente',
        'Hablo con Dios',
        'Busco superarme ayudando a otros',
        'Me encanta comer bien y compartir sonrisas',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Hablo con Dios"?',
      'traduccion_pregunta': 'I talk to God = Hablo con Dios',
      'respuesta_correcta': 'I talk to God',
      'opciones': [
        'I talk to God',
        'I enjoy meeting new people',
        'I love dancing salsa and bachata',
        'I love eating good food and sharing smiles',
      ],
      'contexto_es': 'I talk to God [ ai TOK tu GAD ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I try to improve myself by helping others.',
      'respuesta_correcta': 'I try to improve myself by helping others.',
      'fonetica': '[ ai TRAI tu im-PRUV mai-SELF bai JEL-pin O-ders ]',
      'traduccion_pregunta': 'Busco superarme ayudando a otros.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Every day I train my body and mind.',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'palabras': [
        'and',
        'body',
        'day',
        'Every',
        'I',
        'mind',
        'my',
        'train',
      ],
      'respuesta_correcta': 'Every day I train my body and mind',
      'contexto_es': 'Cada día entreno cuerpo y mente',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I enjoy meeting new people.',
      'respuesta_correcta': 'I enjoy meeting new people.',
      'fonetica': '[ ai en-YOI MI-tin niu PI-pol ]',
      'traduccion_pregunta': 'Disfruto conocer gente nueva.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I love eating good food and sharing smiles.',
      'respuesta_correcta': 'I love eating good food and sharing smiles.',
      'fonetica': '[ ai LAV I-tin GUD FUD and SHE-rin SMAILS ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I love dancing salsa and bachata.',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata.',
      'palabras': [
        'and',
        'bachata',
        'dancing',
        'I',
        'love',
        'salsa',
      ],
      'respuesta_correcta': 'I love dancing salsa and bachata',
      'contexto_es': 'Me encanta bailar salsa y bachata',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Every day I train my body and mind.',
      'respuesta_correcta': 'Every day I train my body and mind.',
      'fonetica': '[ E-vri dei ai TREIN mai BA-di and MAIND ]',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Disfruto conocer gente nueva"?',
      'traduccion_pregunta': 'I enjoy meeting new people = Disfruto conocer gente nueva',
      'respuesta_correcta': 'I enjoy meeting new people',
      'opciones': [
        'I enjoy meeting new people',
        'I love dancing salsa and bachata',
        'I love eating good food and sharing smiles',
        'I talk to God',
      ],
      'contexto_es': 'I enjoy meeting new people [ ai en-YOI MI-tin niu PI-pol ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'I talk to God.',
      'respuesta_correcta': 'I talk to God.',
      'fonetica': '[ ai TOK tu GAD ]',
      'traduccion_pregunta': 'Hablo con Dios.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I love dancing salsa and bachata, and I enjoy meeting new people.',
      'respuesta_correcta': 'I love dancing salsa and bachata, and I enjoy meeting new people.',
      'fonetica': '[ ai LAV DAN-sin SAL-sa and ba-CHA-ta · and ai en-YOI MI-tin niu PI-pol ]',
      'traduccion_pregunta': 'Me encanta bailar salsa y bachata, y disfruto conocer gente nueva.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Every day I train my body and mind, I talk to God, and I try to improve myself by helping others.',
      'respuesta_correcta': 'Every day I train my body and mind, I talk to God, and I try to improve myself by helping others.',
      'fonetica': '[ E-vri dei ai TREIN mai BA-di and MAIND · ai TOK tu GAD · and ai TRAI tu im-PRUV mai-SELF bai JEL-pin O-ders ]',
      'traduccion_pregunta': 'Cada día entreno cuerpo y mente, hablo con Dios y busco superarme ayudando a otros.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'I love eating good food and sharing smiles.',
      'respuesta_correcta': 'I love eating good food and sharing smiles.',
      'fonetica': '[ ai LAV I-tin GUD FUD and SHE-rin SMAILS ]',
      'traduccion_pregunta': 'Me encanta comer bien y compartir sonrisas.',
      'lectura': true,
      'contexto_es': 'Hablas de ti de corrido',
    },

  ],
);
