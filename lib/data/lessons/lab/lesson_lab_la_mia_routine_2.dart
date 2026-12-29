import '../../../models/lesson.dart';

// MI ESTUDIO · La mia routine 2 (A1 · italiano · rutina de la tarde)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Ascolto buona musica                         [ as-KOL-to BUO-na MU-si-ka ]
//   Vado a lezione di salsa                      [ VA-do a let-SIO-ne di SAL-sa ]
//   Faccio un allenamento intenso di petto e spalle [ FA-cho un al-le-na-MEN-to in-TEN-so di PET-to e SPAL-le ]
//   Arrivo a casa e bevo un succo fresco         [ ar-RI-vo a KA-sa e BE-vo un SUK-ko FRES-ko ]
//   Mangio un'arepa saporita                     [ MAN-yo u-na-RE-pa sa-po-RI-ta ]
//   Poi mi riposo                                [ POI mi ri-PO-so ]
//
// Repaso (EJ 01-03): R2-R5 de 'La mia routine 1' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonLaMiaRoutine2 = Lesson(
  id: 21,
  title: 'La mia routine 2',
  voz: 'hombre',
  description: 'Cuenta en italiano qué haces al terminar el día',
  emoji: '🌙',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'it',
  descripcionEs:
      'Aprenderás a contar en italiano qué haces después: música, clase de '
      'salsa, entrenamiento, un jugo, una arepa y descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu tarde en italiano! 🌙',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Comincio la giornata con gratitudine',
        "Cammino verso la fermata dell'autobus",
        'Mi godo la brezza del mattino',
        'Parlo con i miei clienti in inglese e in spagnolo',
      ],
      'parejas_espanol': [
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
      ],
      'contexto_es': 'Toca cada expresión en italiano para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Camino hasta la parada del autobús"?',
      'traduccion_pregunta': "Cammino verso la fermata dell'autobus = Camino hasta la parada del autobús",
      'respuesta_correcta': "Cammino verso la fermata dell'autobus",
      'opciones': [
        "Cammino verso la fermata dell'autobus",
        'Mi godo la brezza del mattino',
        'Parlo con i miei clienti in inglese e in spagnolo',
        'Comincio la giornata con gratitudine',
      ],
      'contexto_es': "Cammino verso la fermata dell'autobus [ kam-MI-no VER-so la fer-MA-ta del-AU-to-bus ]",
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ascolto buona musica.',
      'respuesta_correcta': 'Ascolto buona musica.',
      'fonetica': '[ as-KOL-to BUO-na MU-si-ka ]',
      'traduccion_pregunta': 'Escucho buena música.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Escucho buena música',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ascolto buona musica.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'musica',
        'buona',
        'Ascolto',
      ],
      'respuesta_correcta': 'Ascolto buona musica',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vado a lezione di salsa.',
      'respuesta_correcta': 'Vado a lezione di salsa.',
      'fonetica': '[ VA-do a let-SIO-ne di SAL-sa ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Voy a la clase de salsa',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vado a lezione di salsa.',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'palabras': [
        'salsa',
        'di',
        'lezione',
        'a',
        'Vado',
      ],
      'respuesta_correcta': 'Vado a lezione di salsa',
      'contexto_es': 'Voy a la clase de salsa',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faccio un allenamento intenso di petto e spalle.',
      'respuesta_correcta': 'Faccio un allenamento intenso di petto e spalle.',
      'fonetica': '[ FA-cho un al-le-na-MEN-to in-TEN-so di PET-to e SPAL-le ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faccio un allenamento intenso di petto e spalle.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'spalle',
        'e',
        'petto',
        'di',
        'intenso',
        'allenamento',
        'un',
        'Faccio',
      ],
      'respuesta_correcta': 'Faccio un allenamento intenso di petto e spalle',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Arrivo a casa e bevo un succo fresco.',
      'respuesta_correcta': 'Arrivo a casa e bevo un succo fresco.',
      'fonetica': '[ ar-RI-vo a KA-sa e BE-vo un SUK-ko FRES-ko ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Arrivo a casa e bevo un succo fresco.',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'palabras': [
        'fresco',
        'succo',
        'un',
        'bevo',
        'e',
        'casa',
        'a',
        'Arrivo',
      ],
      'respuesta_correcta': 'Arrivo a casa e bevo un succo fresco',
      'contexto_es': 'Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Mangio un'arepa saporita.",
      'respuesta_correcta': "Mangio un'arepa saporita.",
      'fonetica': '[ MAN-yo u-na-RE-pa sa-po-RI-ta ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Como una arepa sabrosa',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': "Mangio un'arepa saporita.",
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'palabras': [
        'saporita',
        "un'arepa",
        'Mangio',
      ],
      'respuesta_correcta': "Mangio un'arepa saporita",
      'contexto_es': 'Como una arepa sabrosa',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Poi mi riposo.',
      'respuesta_correcta': 'Poi mi riposo.',
      'fonetica': '[ POI mi ri-PO-so ]',
      'traduccion_pregunta': 'Después descanso.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Después descanso',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Poi mi riposo.',
      'traduccion_pregunta': 'Después descanso.',
      'palabras': [
        'riposo',
        'mi',
        'Poi',
      ],
      'respuesta_correcta': 'Poi mi riposo',
      'contexto_es': 'Después descanso',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Ascolto buona musica',
        'Vado a lezione di salsa',
        'Faccio un allenamento intenso di petto e spalle',
        'Arrivo a casa e bevo un succo fresco',
        "Mangio un'arepa saporita",
        'Poi mi riposo',
      ],
      'parejas_espanol': [
        'Escucho buena música',
        'Voy a la clase de salsa',
        'Hago un entrenamiento intenso de pecho y hombros',
        'Llego a casa y tomo un jugo fresco',
        'Como una arepa sabrosa',
        'Después descanso',
      ],
      'contexto_es': 'Toca cada frase en italiano para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Llego a casa y tomo un jugo fresco"?',
      'traduccion_pregunta': 'Arrivo a casa e bevo un succo fresco = Llego a casa y tomo un jugo fresco',
      'respuesta_correcta': 'Arrivo a casa e bevo un succo fresco',
      'opciones': [
        'Arrivo a casa e bevo un succo fresco',
        'Vado a lezione di salsa',
        'Ascolto buona musica',
        'Poi mi riposo',
      ],
      'contexto_es': 'Arrivo a casa e bevo un succo fresco [ ar-RI-vo a KA-sa e BE-vo un SUK-ko FRES-ko ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': "Mangio un'arepa saporita.",
      'respuesta_correcta': "Mangio un'arepa saporita.",
      'fonetica': '[ MAN-yo u-na-RE-pa sa-po-RI-ta ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faccio un allenamento intenso di petto e spalle.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'allenamento',
        'di',
        'e',
        'Faccio',
        'intenso',
        'petto',
        'spalle',
        'un',
      ],
      'respuesta_correcta': 'Faccio un allenamento intenso di petto e spalle',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vado a lezione di salsa.',
      'respuesta_correcta': 'Vado a lezione di salsa.',
      'fonetica': '[ VA-do a let-SIO-ne di SAL-sa ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Poi mi riposo.',
      'respuesta_correcta': 'Poi mi riposo.',
      'fonetica': '[ POI mi ri-PO-so ]',
      'traduccion_pregunta': 'Después descanso.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Ascolto buona musica.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'musica',
        'buona',
        'Ascolto',
      ],
      'respuesta_correcta': 'Ascolto buona musica',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faccio un allenamento intenso di petto e spalle.',
      'respuesta_correcta': 'Faccio un allenamento intenso di petto e spalle.',
      'fonetica': '[ FA-cho un al-le-na-MEN-to in-TEN-so di PET-to e SPAL-le ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en italiano',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Voy a la clase de salsa"?',
      'traduccion_pregunta': 'Vado a lezione di salsa = Voy a la clase de salsa',
      'respuesta_correcta': 'Vado a lezione di salsa',
      'opciones': [
        'Vado a lezione di salsa',
        'Ascolto buona musica',
        'Poi mi riposo',
        'Arrivo a casa e bevo un succo fresco',
      ],
      'contexto_es': 'Vado a lezione di salsa [ VA-do a let-SIO-ne di SAL-sa ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Arrivo a casa e bevo un succo fresco.',
      'respuesta_correcta': 'Arrivo a casa e bevo un succo fresco.',
      'fonetica': '[ ar-RI-vo a KA-sa e BE-vo un SUK-ko FRES-ko ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Ascolto buona musica. Vado a lezione di salsa.',
      'respuesta_correcta': 'Ascolto buona musica. Vado a lezione di salsa.',
      'fonetica': '[ as-KOL-to BUO-na MU-si-ka · VA-do a let-SIO-ne di SAL-sa ]',
      'traduccion_pregunta': 'Escucho buena música. Voy a la clase de salsa.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Faccio un allenamento intenso di petto e spalle. Arrivo a casa e bevo un succo fresco.',
      'respuesta_correcta': 'Faccio un allenamento intenso di petto e spalle. Arrivo a casa e bevo un succo fresco.',
      'fonetica': '[ FA-cho un al-le-na-MEN-to in-TEN-so di PET-to e SPAL-le · ar-RI-vo a KA-sa e BE-vo un SUK-ko FRES-ko ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros. Llego a casa y tomo un jugo fresco.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': "Mangio un'arepa saporita. Poi mi riposo.",
      'respuesta_correcta': "Mangio un'arepa saporita. Poi mi riposo.",
      'fonetica': '[ MAN-yo u-na-RE-pa sa-po-RI-ta · POI mi ri-PO-so ]',
      'traduccion_pregunta': 'Como una arepa sabrosa. Después descanso.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
