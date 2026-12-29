import '../../../models/lesson.dart';

// MI ESTUDIO · La mia routine 1 (A1 · italiano · rutina de la mañana)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Comincio la giornata alle otto e un quarto   [ ko-MIN-cho la yor-NA-ta AL-le OT-to e un KUAR-to ]
//   Comincio la giornata con gratitudine         [ ko-MIN-cho la yor-NA-ta kon gra-ti-TU-di-ne ]
//   Cammino verso la fermata dell'autobus        [ kam-MI-no VER-so la fer-MA-ta del-AU-to-bus ]
//   Mi godo la brezza del mattino                [ mi GO-do la BRET-sa del mat-TI-no ]
//   Parlo con i miei clienti in inglese e in spagnolo [ PAR-lo kon i MIEI KLIEN-ti in in-GLE-se e in spa-ÑO-lo ]
//   Nella pausa medito e prego                   [ NEL-la PAU-sa ME-di-to e PRE-go ]
//
// Repaso (EJ 01-03): P6-P9 de 'Su di me 2' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonLaMiaRoutine1 = Lesson(
  id: 20,
  title: 'La mia routine 1',
  voz: 'hombre',
  description: 'Cuenta en italiano cómo empieza tu día',
  emoji: '⏰',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'it',
  descripcionEs:
      'Aprenderás a contar en italiano cómo empiezas el día: la hora, la '
      'gratitud, el camino al autobús, la brisa, tus clientes y tu descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu mañana en italiano! ⏰',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Amo ballare salsa e bachata',
        'Mi piace conoscere gente nuova',
        'Ogni giorno alleno corpo e mente',
        'Parlo con Dio',
      ],
      'parejas_espanol': [
        'Me encanta bailar salsa y bachata',
        'Me gusta conocer gente nueva',
        'Cada día entreno cuerpo y mente',
        'Hablo con Dios',
      ],
      'contexto_es': 'Toca cada expresión en italiano para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Me gusta conocer gente nueva"?',
      'traduccion_pregunta': 'Mi piace conoscere gente nuova = Me gusta conocer gente nueva',
      'respuesta_correcta': 'Mi piace conoscere gente nuova',
      'opciones': [
        'Mi piace conoscere gente nuova',
        'Ogni giorno alleno corpo e mente',
        'Parlo con Dio',
        'Amo ballare salsa e bachata',
      ],
      'contexto_es': 'Mi piace conoscere gente nuova [ mi PIA-che ko-NO-she-re YEN-te NUO-va ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Comincio la giornata alle otto e un quarto.',
      'respuesta_correcta': 'Comincio la giornata alle otto e un quarto.',
      'fonetica': '[ ko-MIN-cho la yor-NA-ta AL-le OT-to e un KUAR-to ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Comincio la giornata alle otto e un quarto.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'quarto',
        'un',
        'e',
        'otto',
        'alle',
        'giornata',
        'la',
        'Comincio',
      ],
      'respuesta_correcta': 'Comincio la giornata alle otto e un quarto',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Comincio la giornata con gratitudine.',
      'respuesta_correcta': 'Comincio la giornata con gratitudine.',
      'fonetica': '[ ko-MIN-cho la yor-NA-ta kon gra-ti-TU-di-ne ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Empiezo el día con gratitud',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Comincio la giornata con gratitudine.',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'palabras': [
        'gratitudine',
        'con',
        'giornata',
        'la',
        'Comincio',
      ],
      'respuesta_correcta': 'Comincio la giornata con gratitudine',
      'contexto_es': 'Empiezo el día con gratitud',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Cammino verso la fermata dell'autobus.",
      'respuesta_correcta': "Cammino verso la fermata dell'autobus.",
      'fonetica': '[ kam-MI-no VER-so la fer-MA-ta del-AU-to-bus ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Camino hasta la parada del autobús',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Cammino verso la fermata dell'autobus.",
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        "dell'autobus",
        'fermata',
        'la',
        'verso',
        'Cammino',
      ],
      'respuesta_correcta': "Cammino verso la fermata dell'autobus",
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi godo la brezza del mattino.',
      'respuesta_correcta': 'Mi godo la brezza del mattino.',
      'fonetica': '[ mi GO-do la BRET-sa del mat-TI-no ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Disfruto de la brisa de la mañana',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi godo la brezza del mattino.',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'palabras': [
        'mattino',
        'del',
        'brezza',
        'la',
        'godo',
        'Mi',
      ],
      'respuesta_correcta': 'Mi godo la brezza del mattino',
      'contexto_es': 'Disfruto de la brisa de la mañana',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Parlo con i miei clienti in inglese e in spagnolo.',
      'respuesta_correcta': 'Parlo con i miei clienti in inglese e in spagnolo.',
      'fonetica': '[ PAR-lo kon i MIEI KLIEN-ti in in-GLE-se e in spa-ÑO-lo ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Parlo con i miei clienti in inglese e in spagnolo.',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'palabras': [
        'spagnolo',
        'in',
        'e',
        'inglese',
        'in',
        'clienti',
        'miei',
        'i',
        'con',
        'Parlo',
      ],
      'respuesta_correcta': 'Parlo con i miei clienti in inglese e in spagnolo',
      'contexto_es': 'Hablo con mis clientes en inglés y en español',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Nella pausa medito e prego.',
      'respuesta_correcta': 'Nella pausa medito e prego.',
      'fonetica': '[ NEL-la PAU-sa ME-di-to e PRE-go ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: En mi descanso medito y oro',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Nella pausa medito e prego.',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'palabras': [
        'prego',
        'e',
        'medito',
        'pausa',
        'Nella',
      ],
      'respuesta_correcta': 'Nella pausa medito e prego',
      'contexto_es': 'En mi descanso medito y oro',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Comincio la giornata alle otto e un quarto',
        'Comincio la giornata con gratitudine',
        "Cammino verso la fermata dell'autobus",
        'Mi godo la brezza del mattino',
        'Parlo con i miei clienti in inglese e in spagnolo',
        'Nella pausa medito e prego',
      ],
      'parejas_espanol': [
        'Empiezo mi día a las ocho y cuarto',
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
        'En mi descanso medito y oro',
      ],
      'contexto_es': 'Toca cada frase en italiano para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Disfruto de la brisa de la mañana"?',
      'traduccion_pregunta': 'Mi godo la brezza del mattino = Disfruto de la brisa de la mañana',
      'respuesta_correcta': 'Mi godo la brezza del mattino',
      'opciones': [
        'Mi godo la brezza del mattino',
        'Comincio la giornata con gratitudine',
        'Comincio la giornata alle otto e un quarto',
        'Nella pausa medito e prego',
      ],
      'contexto_es': 'Mi godo la brezza del mattino [ mi GO-do la BRET-sa del mat-TI-no ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Parlo con i miei clienti in inglese e in spagnolo.',
      'respuesta_correcta': 'Parlo con i miei clienti in inglese e in spagnolo.',
      'fonetica': '[ PAR-lo kon i MIEI KLIEN-ti in in-GLE-se e in spa-ÑO-lo ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Cammino verso la fermata dell'autobus.",
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'palabras': [
        'Cammino',
        "dell'autobus",
        'fermata',
        'la',
        'verso',
      ],
      'respuesta_correcta': "Cammino verso la fermata dell'autobus",
      'contexto_es': 'Camino hasta la parada del autobús',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Comincio la giornata con gratitudine.',
      'respuesta_correcta': 'Comincio la giornata con gratitudine.',
      'fonetica': '[ ko-MIN-cho la yor-NA-ta kon gra-ti-TU-di-ne ]',
      'traduccion_pregunta': 'Empiezo el día con gratitud.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Nella pausa medito e prego.',
      'respuesta_correcta': 'Nella pausa medito e prego.',
      'fonetica': '[ NEL-la PAU-sa ME-di-to e PRE-go ]',
      'traduccion_pregunta': 'En mi descanso medito y oro.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Comincio la giornata alle otto e un quarto.',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto.',
      'palabras': [
        'alle',
        'Comincio',
        'e',
        'giornata',
        'la',
        'otto',
        'quarto',
        'un',
      ],
      'respuesta_correcta': 'Comincio la giornata alle otto e un quarto',
      'contexto_es': 'Empiezo mi día a las ocho y cuarto',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Cammino verso la fermata dell'autobus.",
      'respuesta_correcta': "Cammino verso la fermata dell'autobus.",
      'fonetica': '[ kam-MI-no VER-so la fer-MA-ta del-AU-to-bus ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Empiezo el día con gratitud"?',
      'traduccion_pregunta': 'Comincio la giornata con gratitudine = Empiezo el día con gratitud',
      'respuesta_correcta': 'Comincio la giornata con gratitudine',
      'opciones': [
        'Comincio la giornata con gratitudine',
        'Comincio la giornata alle otto e un quarto',
        'Nella pausa medito e prego',
        'Mi godo la brezza del mattino',
      ],
      'contexto_es': 'Comincio la giornata con gratitudine [ ko-MIN-cho la yor-NA-ta kon gra-ti-TU-di-ne ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Mi godo la brezza del mattino.',
      'respuesta_correcta': 'Mi godo la brezza del mattino.',
      'fonetica': '[ mi GO-do la BRET-sa del mat-TI-no ]',
      'traduccion_pregunta': 'Disfruto de la brisa de la mañana.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Comincio la giornata alle otto e un quarto. Comincio la giornata con gratitudine.',
      'respuesta_correcta': 'Comincio la giornata alle otto e un quarto. Comincio la giornata con gratitudine.',
      'fonetica': '[ ko-MIN-cho la yor-NA-ta AL-le OT-to e un KUAR-to · ko-MIN-cho la yor-NA-ta kon gra-ti-TU-di-ne ]',
      'traduccion_pregunta': 'Empiezo mi día a las ocho y cuarto. Empiezo el día con gratitud.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "Cammino verso la fermata dell'autobus. Mi godo la brezza del mattino.",
      'respuesta_correcta': "Cammino verso la fermata dell'autobus. Mi godo la brezza del mattino.",
      'fonetica': '[ kam-MI-no VER-so la fer-MA-ta del-AU-to-bus · mi GO-do la BRET-sa del mat-TI-no ]',
      'traduccion_pregunta': 'Camino hasta la parada del autobús. Disfruto de la brisa de la mañana.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Parlo con i miei clienti in inglese e in spagnolo. Nella pausa medito e prego.',
      'respuesta_correcta': 'Parlo con i miei clienti in inglese e in spagnolo. Nella pausa medito e prego.',
      'fonetica': '[ PAR-lo kon i MIEI KLIEN-ti in in-GLE-se e in spa-ÑO-lo · NEL-la PAU-sa ME-di-to e PRE-go ]',
      'traduccion_pregunta': 'Hablo con mis clientes en inglés y en español. En mi descanso medito y oro.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
