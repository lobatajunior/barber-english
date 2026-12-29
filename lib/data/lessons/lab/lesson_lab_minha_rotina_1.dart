import '../../../models/lesson.dart';

// MI ESTUDIO · Minha rotina 1 (A1 · portugués · rutina de la mañana)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Começo o dia às oito e quinze                [ ko-ME-su u DYI-a as OI-tu i KIN-zi ]
//   Começo o dia com gratidão                    [ ko-ME-su u DYI-a kon gra-chi-DAUN ]
//   Caminho até o ponto de ônibus                [ ka-MI-ñu a-TE u PON-tu dyi Ô-ni-bus ]
//   Aproveito a brisa da manhã                   [ a-pro-VEI-tu a BRI-za da ma-ÑAN ]
//   Converso com meus clientes em inglês e espanhol [ kon-VER-su kon MEUS kli-EN-chis ein in-GLES i es-pa-ÑOL ]
//   No intervalo eu medito e rezo                [ nu in-ter-VA-lu EU ME-di-tu i JE-zu ]
//
// Repaso (EJ 01-03): P6-P9 de 'Sobre mim 2' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMinhaRotina1 = Lesson(
  id: 24,
  title: 'Minha rotina 1',
  voz: 'hombre',
  description: 'Cuenta en portugués cómo empieza tu día',
  emoji: '⏰',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'pt',
  descripcionEs:
      'Aprenderás a contar en portugués cómo empiezas el día: la hora, la '
      'gratitud, el camino al autobús, la brisa, tus clientes y tu descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu mañana en portugués! ⏰',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Amo dançar salsa e bachata',
        'Gosto de conhecer pessoas novas',
        'Todos os dias treino meu corpo e mente',
        'Converso com Deus',
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Todos los días entreno mi cuerpo y mi mente',
        'Hablo con Dios',
      ],
      'contexto_es': 'Toca cada expresión en portugués para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': 'Gosto de conhecer pessoas novas = Me gusta conocer gente nueva',
      'respuesta_correcta': 'Gosto de conhecer pessoas novas',
      'opciones': [
        'Gosto de conhecer pessoas novas',
        'Todos os dias treino meu corpo e mente',
        'Converso com Deus',
        'Amo dançar salsa e bachata',
      ],
      'contexto_es': 'Gosto de conhecer pessoas novas [ GOS-tu dyi ko-ñe-SER pe-SO-as NO-vas ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Começo o dia às oito e quinze.',
      'respuesta_correcta': 'Começo o dia às oito e quinze.',
      'fonetica': '[ ko-ME-su u DYI-a as OI-tu i KIN-zi ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Começo o dia às oito e quinze.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'quinze',
        'e',
        'oito',
        'às',
        'dia',
        'o',
        'Começo',
      ],
      'respuesta_correcta': 'Começo o dia às oito e quinze',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Começo o dia com gratidão.',
      'respuesta_correcta': 'Começo o dia com gratidão.',
      'fonetica': '[ ko-ME-su u DYI-a kon gra-chi-DAUN ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo el día con gratitud',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Começo o dia com gratidão.',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'palabras': [
        'gratidão',
        'com',
        'dia',
        'o',
        'Começo',
      ],
      'respuesta_correcta': 'Começo o dia com gratidão',
      'contexto_es': 'Empiezo el día con gratitud',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Caminho até o ponto de ônibus.',
      'respuesta_correcta': 'Caminho até o ponto de ônibus.',
      'fonetica': '[ ka-MI-ñu a-TE u PON-tu dyi Ô-ni-bus ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Camino hasta la parada del autobús',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Caminho até o ponto de ônibus.',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'ônibus',
        'de',
        'ponto',
        'o',
        'até',
        'Caminho',
      ],
      'respuesta_correcta': 'Caminho até o ponto de ônibus',
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Aproveito a brisa da manhã.',
      'respuesta_correcta': 'Aproveito a brisa da manhã.',
      'fonetica': '[ a-pro-VEI-tu a BRI-za da ma-ÑAN ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Disfruto de la brisa de la mañana',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Aproveito a brisa da manhã.',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'palabras': [
        'manhã',
        'da',
        'brisa',
        'a',
        'Aproveito',
      ],
      'respuesta_correcta': 'Aproveito a brisa da manhã',
      'contexto_es': 'Disfruto de la brisa de la mañana',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Converso com meus clientes em inglês e espanhol.',
      'respuesta_correcta': 'Converso com meus clientes em inglês e espanhol.',
      'fonetica': '[ kon-VER-su kon MEUS kli-EN-chis ein in-GLES i es-pa-ÑOL ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Converso com meus clientes em inglês e espanhol.',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'palabras': [
        'espanhol',
        'e',
        'inglês',
        'em',
        'clientes',
        'meus',
        'com',
        'Converso',
      ],
      'respuesta_correcta': 'Converso com meus clientes em inglês e espanhol',
      'contexto_es': 'Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'No intervalo eu medito e rezo.',
      'respuesta_correcta': 'No intervalo eu medito e rezo.',
      'fonetica': '[ nu in-ter-VA-lu EU ME-di-tu i JE-zu ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: En mi descanso medito y oro',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'No intervalo eu medito e rezo.',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'palabras': [
        'rezo',
        'e',
        'medito',
        'eu',
        'intervalo',
        'No',
      ],
      'respuesta_correcta': 'No intervalo eu medito e rezo',
      'contexto_es': 'En mi descanso medito y oro',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Começo o dia às oito e quinze',
        'Começo o dia com gratidão',
        'Caminho até o ponto de ônibus',
        'Aproveito a brisa da manhã',
        'Converso com meus clientes em inglês e espanhol',
        'No intervalo eu medito e rezo',
      ],
      'parejas_espanol': [
        'Empiezo mi día a las ocho y cuarto',
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
        'En mi descanso medito y oro',
      ],
      'contexto_es': 'Toca cada frase en portugués para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Disfruto de la brisa de la mañana"?',
      'traduccion_pregunta': 'Aproveito a brisa da manhã = Disfruto de la brisa de la mañana',
      'respuesta_correcta': 'Aproveito a brisa da manhã',
      'opciones': [
        'Aproveito a brisa da manhã',
        'Começo o dia com gratidão',
        'Começo o dia às oito e quinze',
        'No intervalo eu medito e rezo',
      ],
      'contexto_es': 'Aproveito a brisa da manhã [ a-pro-VEI-tu a BRI-za da ma-ÑAN ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Converso com meus clientes em inglês e espanhol.',
      'respuesta_correcta': 'Converso com meus clientes em inglês e espanhol.',
      'fonetica': '[ kon-VER-su kon MEUS kli-EN-chis ein in-GLES i es-pa-ÑOL ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Caminho até o ponto de ônibus.',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'até',
        'Caminho',
        'de',
        'o',
        'ônibus',
        'ponto',
      ],
      'respuesta_correcta': 'Caminho até o ponto de ônibus',
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Começo o dia com gratidão.',
      'respuesta_correcta': 'Começo o dia com gratidão.',
      'fonetica': '[ ko-ME-su u DYI-a kon gra-chi-DAUN ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'No intervalo eu medito e rezo.',
      'respuesta_correcta': 'No intervalo eu medito e rezo.',
      'fonetica': '[ nu in-ter-VA-lu EU ME-di-tu i JE-zu ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Começo o dia às oito e quinze.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'às',
        'Começo',
        'dia',
        'e',
        'o',
        'oito',
        'quinze',
      ],
      'respuesta_correcta': 'Começo o dia às oito e quinze',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Caminho até o ponto de ônibus.',
      'respuesta_correcta': 'Caminho até o ponto de ônibus.',
      'fonetica': '[ ka-MI-ñu a-TE u PON-tu dyi Ô-ni-bus ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Empiezo el día con gratitud"?',
      'traduccion_pregunta': 'Começo o dia com gratidão = Empiezo el día con gratitud',
      'respuesta_correcta': 'Começo o dia com gratidão',
      'opciones': [
        'Começo o dia com gratidão',
        'Começo o dia às oito e quinze',
        'No intervalo eu medito e rezo',
        'Aproveito a brisa da manhã',
      ],
      'contexto_es': 'Começo o dia com gratidão [ ko-ME-su u DYI-a kon gra-chi-DAUN ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Aproveito a brisa da manhã.',
      'respuesta_correcta': 'Aproveito a brisa da manhã.',
      'fonetica': '[ a-pro-VEI-tu a BRI-za da ma-ÑAN ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Começo o dia às oito e quinze. Começo o dia com gratidão.',
      'respuesta_correcta': 'Começo o dia às oito e quinze. Começo o dia com gratidão.',
      'fonetica': '[ ko-ME-su u DYI-a as OI-tu i KIN-zi · ko-ME-su u DYI-a kon gra-chi-DAUN ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto. Empiezo el día con gratitud.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Caminho até o ponto de ônibus. Aproveito a brisa da manhã.',
      'respuesta_correcta': 'Caminho até o ponto de ônibus. Aproveito a brisa da manhã.',
      'fonetica': '[ ka-MI-ñu a-TE u PON-tu dyi Ô-ni-bus · a-pro-VEI-tu a BRI-za da ma-ÑAN ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús. Disfruto de la brisa de la mañana.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Converso com meus clientes em inglês e espanhol. No intervalo eu medito e rezo.',
      'respuesta_correcta': 'Converso com meus clientes em inglês e espanhol. No intervalo eu medito e rezo.',
      'fonetica': '[ kon-VER-su kon MEUS kli-EN-chis ein in-GLES i es-pa-ÑOL · nu in-ter-VA-lu EU ME-di-tu i JE-zu ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español. En mi descanso medito y oro.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
