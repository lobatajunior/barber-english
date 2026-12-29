import '../../../models/lesson.dart';

// MI ESTUDIO · Meine Routine 1 (A1 · alemán · rutina de la mañana)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Ich beginne meinen Tag um Viertel nach acht  [ ij be-GI-ne MAI-nen TAK um FIR-tel naj AJT ]
//   Ich beginne meinen Tag mit Dankbarkeit       [ ij be-GI-ne MAI-nen TAK mit DANK-bar-kait ]
//   Ich gehe zur Bushaltestelle                  [ ij GE-e tsur BUS-hal-te-shte-le ]
//   Ich genieße die frische Morgenluft           [ ij ge-NI-se di FRI-she MOR-gen-luft ]
//   Ich spreche mit meinen Kunden Englisch und Spanisch [ ij SHPRE-je mit MAI-nen KUN-den EN-glish unt SPA-nish ]
//   In meiner Pause meditiere ich und bete       [ in MAI-ner PAU-se me-di-TI-re ij unt BE-te ]
//
// Repaso (EJ 01-03): P6-P9 de 'Über mich 2' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMeineRoutine1 = Lesson(
  id: 26,
  title: 'Meine Routine 1',
  voz: 'hombre',
  description: 'Cuenta en alemán cómo empieza tu día',
  emoji: '⏰',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'de',
  descripcionEs:
      'Aprenderás a contar en alemán cómo empiezas el día: la hora, la '
      'gratitud, el camino al autobús, la brisa, tus clientes y tu descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu mañana en alemán! ⏰',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ich tanze gern Salsa und Bachata',
        'Ich lerne gern neue Menschen kennen',
        'Jeden Tag trainiere ich meinen Körper und meinen Geist',
        'Ich spreche mit Gott',
      ],
      'parejas_espanol': [
        'Me gusta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Cada día entreno mi cuerpo y mi mente',
        'Hablo con Dios',
      ],
      'contexto_es': 'Toca cada expresión en alemán para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': 'Ich lerne gern neue Menschen kennen = Me gusta conocer gente nueva',
      'respuesta_correcta': 'Ich lerne gern neue Menschen kennen',
      'opciones': [
        'Ich lerne gern neue Menschen kennen',
        'Jeden Tag trainiere ich meinen Körper und meinen Geist',
        'Ich spreche mit Gott',
        'Ich tanze gern Salsa und Bachata',
      ],
      'contexto_es': 'Ich lerne gern neue Menschen kennen [ ij LER-ne GERN NOI-e MEN-shen KE-nen ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich beginne meinen Tag um Viertel nach acht.',
      'respuesta_correcta': 'Ich beginne meinen Tag um Viertel nach acht.',
      'fonetica': '[ ij be-GI-ne MAI-nen TAK um FIR-tel naj AJT ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich beginne meinen Tag um Viertel nach acht.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'acht',
        'nach',
        'Viertel',
        'um',
        'Tag',
        'meinen',
        'beginne',
        'Ich',
      ],
      'respuesta_correcta': 'Ich beginne meinen Tag um Viertel nach acht',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich beginne meinen Tag mit Dankbarkeit.',
      'respuesta_correcta': 'Ich beginne meinen Tag mit Dankbarkeit.',
      'fonetica': '[ ij be-GI-ne MAI-nen TAK mit DANK-bar-kait ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo el día con gratitud',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich beginne meinen Tag mit Dankbarkeit.',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'palabras': [
        'Dankbarkeit',
        'mit',
        'Tag',
        'meinen',
        'beginne',
        'Ich',
      ],
      'respuesta_correcta': 'Ich beginne meinen Tag mit Dankbarkeit',
      'contexto_es': 'Empiezo el día con gratitud',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zur Bushaltestelle.',
      'respuesta_correcta': 'Ich gehe zur Bushaltestelle.',
      'fonetica': '[ ij GE-e tsur BUS-hal-te-shte-le ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Camino hasta la parada del autobús',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zur Bushaltestelle.',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'Bushaltestelle',
        'zur',
        'gehe',
        'Ich',
      ],
      'respuesta_correcta': 'Ich gehe zur Bushaltestelle',
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich genieße die frische Morgenluft.',
      'respuesta_correcta': 'Ich genieße die frische Morgenluft.',
      'fonetica': '[ ij ge-NI-se di FRI-she MOR-gen-luft ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Disfruto de la brisa de la mañana',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich genieße die frische Morgenluft.',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'palabras': [
        'Morgenluft',
        'frische',
        'die',
        'genieße',
        'Ich',
      ],
      'respuesta_correcta': 'Ich genieße die frische Morgenluft',
      'contexto_es': 'Disfruto de la brisa de la mañana',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit meinen Kunden Englisch und Spanisch.',
      'respuesta_correcta': 'Ich spreche mit meinen Kunden Englisch und Spanisch.',
      'fonetica': '[ ij SHPRE-je mit MAI-nen KUN-den EN-glish unt SPA-nish ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit meinen Kunden Englisch und Spanisch.',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'palabras': [
        'Spanisch',
        'und',
        'Englisch',
        'Kunden',
        'meinen',
        'mit',
        'spreche',
        'Ich',
      ],
      'respuesta_correcta': 'Ich spreche mit meinen Kunden Englisch und Spanisch',
      'contexto_es': 'Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'In meiner Pause meditiere ich und bete.',
      'respuesta_correcta': 'In meiner Pause meditiere ich und bete.',
      'fonetica': '[ in MAI-ner PAU-se me-di-TI-re ij unt BE-te ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: En mi descanso medito y oro',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'In meiner Pause meditiere ich und bete.',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'palabras': [
        'bete',
        'und',
        'ich',
        'meditiere',
        'Pause',
        'meiner',
        'In',
      ],
      'respuesta_correcta': 'In meiner Pause meditiere ich und bete',
      'contexto_es': 'En mi descanso medito y oro',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ich beginne meinen Tag um Viertel nach acht',
        'Ich beginne meinen Tag mit Dankbarkeit',
        'Ich gehe zur Bushaltestelle',
        'Ich genieße die frische Morgenluft',
        'Ich spreche mit meinen Kunden Englisch und Spanisch',
        'In meiner Pause meditiere ich und bete',
      ],
      'parejas_espanol': [
        'Empiezo mi día a las ocho y cuarto',
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
        'En mi descanso medito y oro',
      ],
      'contexto_es': 'Toca cada frase en alemán para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Disfruto de la brisa de la mañana"?',
      'traduccion_pregunta': 'Ich genieße die frische Morgenluft = Disfruto de la brisa de la mañana',
      'respuesta_correcta': 'Ich genieße die frische Morgenluft',
      'opciones': [
        'Ich genieße die frische Morgenluft',
        'Ich beginne meinen Tag mit Dankbarkeit',
        'Ich beginne meinen Tag um Viertel nach acht',
        'In meiner Pause meditiere ich und bete',
      ],
      'contexto_es': 'Ich genieße die frische Morgenluft [ ij ge-NI-se di FRI-she MOR-gen-luft ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit meinen Kunden Englisch und Spanisch.',
      'respuesta_correcta': 'Ich spreche mit meinen Kunden Englisch und Spanisch.',
      'fonetica': '[ ij SHPRE-je mit MAI-nen KUN-den EN-glish unt SPA-nish ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zur Bushaltestelle.',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'Bushaltestelle',
        'gehe',
        'Ich',
        'zur',
      ],
      'respuesta_correcta': 'Ich gehe zur Bushaltestelle',
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich beginne meinen Tag mit Dankbarkeit.',
      'respuesta_correcta': 'Ich beginne meinen Tag mit Dankbarkeit.',
      'fonetica': '[ ij be-GI-ne MAI-nen TAK mit DANK-bar-kait ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'In meiner Pause meditiere ich und bete.',
      'respuesta_correcta': 'In meiner Pause meditiere ich und bete.',
      'fonetica': '[ in MAI-ner PAU-se me-di-TI-re ij unt BE-te ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich beginne meinen Tag um Viertel nach acht.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'acht',
        'beginne',
        'Ich',
        'meinen',
        'nach',
        'Tag',
        'um',
        'Viertel',
      ],
      'respuesta_correcta': 'Ich beginne meinen Tag um Viertel nach acht',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zur Bushaltestelle.',
      'respuesta_correcta': 'Ich gehe zur Bushaltestelle.',
      'fonetica': '[ ij GE-e tsur BUS-hal-te-shte-le ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en alemán',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Empiezo el día con gratitud"?',
      'traduccion_pregunta': 'Ich beginne meinen Tag mit Dankbarkeit = Empiezo el día con gratitud',
      'respuesta_correcta': 'Ich beginne meinen Tag mit Dankbarkeit',
      'opciones': [
        'Ich beginne meinen Tag mit Dankbarkeit',
        'Ich beginne meinen Tag um Viertel nach acht',
        'In meiner Pause meditiere ich und bete',
        'Ich genieße die frische Morgenluft',
      ],
      'contexto_es': 'Ich beginne meinen Tag mit Dankbarkeit [ ij be-GI-ne MAI-nen TAK mit DANK-bar-kait ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ich genieße die frische Morgenluft.',
      'respuesta_correcta': 'Ich genieße die frische Morgenluft.',
      'fonetica': '[ ij ge-NI-se di FRI-she MOR-gen-luft ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich beginne meinen Tag um Viertel nach acht. Ich beginne meinen Tag mit Dankbarkeit.',
      'respuesta_correcta': 'Ich beginne meinen Tag um Viertel nach acht. Ich beginne meinen Tag mit Dankbarkeit.',
      'fonetica': '[ ij be-GI-ne MAI-nen TAK um FIR-tel naj AJT · ij be-GI-ne MAI-nen TAK mit DANK-bar-kait ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto. Empiezo el día con gratitud.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich gehe zur Bushaltestelle. Ich genieße die frische Morgenluft.',
      'respuesta_correcta': 'Ich gehe zur Bushaltestelle. Ich genieße die frische Morgenluft.',
      'fonetica': '[ ij GE-e tsur BUS-hal-te-shte-le · ij ge-NI-se di FRI-she MOR-gen-luft ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús. Disfruto de la brisa de la mañana.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ich spreche mit meinen Kunden Englisch und Spanisch. In meiner Pause meditiere ich und bete.',
      'respuesta_correcta': 'Ich spreche mit meinen Kunden Englisch und Spanisch. In meiner Pause meditiere ich und bete.',
      'fonetica': '[ ij SHPRE-je mit MAI-nen KUN-den EN-glish unt SPA-nish · in MAI-ner PAU-se me-di-TI-re ij unt BE-te ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español. En mi descanso medito y oro.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
