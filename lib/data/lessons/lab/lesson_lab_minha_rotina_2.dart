import '../../../models/lesson.dart';

// MI ESTUDIO · Minha rotina 2 (A1 · portugués · rutina de la tarde)
// Orden y contenido fijados por Junior. Molde de 'About me 2' (28 ejercicios).
// Sin 'escuchar': cada frase nueva se presenta con una pronunciacion
// (es_palabra_nueva) seguida de un ordenar de la misma frase.
//
// Frases NUEVAS (6) — es_palabra_nueva en EJ 04, 06, 08, 10, 12 y 14:
//   Escuto boa música                            [ es-KU-tu BO-a MU-zi-ka ]
//   Vou para a aula de salsa                     [ VOU PA-ra a AU-la dyi SAL-sa ]
//   Faço um treino intenso de peito e ombros     [ FA-su un TREI-nu in-TEN-su dyi PEI-tu i ON-brus ]
//   Chego em casa e tomo um suco fresco          [ SHE-gu ein KA-za i TO-mu un SU-ku FRES-ku ]
//   Como uma arepa saborosa                      [ KO-mu U-ma a-RE-pa sa-bo-RO-za ]
//   Depois descanso                              [ de-POIS des-KAN-su ]
//
// Repaso (EJ 01-03): R2-R5 de 'Minha rotina 1' (mismas fonéticas).
// Lecturas (EJ 26-28): frases nuevas en pares consecutivos.

const labLessonMinhaRotina2 = Lesson(
  id: 25,
  title: 'Minha rotina 2',
  voz: 'hombre',
  description: 'Cuenta en portugués qué haces al terminar el día',
  emoji: '🌙',
  level: Level.A1,
  escuchaPrevia: true,
  idioma: 'pt',
  descripcionEs:
      'Aprenderás a contar en portugués qué haces después: música, clase de '
      'salsa, entrenamiento, un jugo, una arepa y descanso.',
  motivacionEs: '¡Con estas 6 frases ya puedes contar tu tarde en portugués! 🌙',
  exercises: [

    // ── EJ 01 · PAREJAS (repaso) ────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada expresión con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Começo o dia com gratidão',
        'Caminho até o ponto de ônibus',
        'Aproveito a brisa da manhã',
        'Converso com meus clientes em inglês e espanhol',
      ],
      'parejas_espanol': [
        'Empiezo el día con gratitud',
        'Camino hasta la parada del autobús',
        'Disfruto de la brisa de la mañana',
        'Hablo con mis clientes en inglés y en español',
      ],
      'contexto_es': 'Toca cada expresión en portugués para escucharla',
    },

    // ── EJ 02 · OPCIONES (repaso) ───────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Camino hasta la parada del autobús"?',
      'traduccion_pregunta': 'Caminho até o ponto de ônibus = Camino hasta la parada del autobús',
      'respuesta_correcta': 'Caminho até o ponto de ônibus',
      'opciones': [
        'Caminho até o ponto de ônibus',
        'Aproveito a brisa da manhã',
        'Converso com meus clientes em inglês e espanhol',
        'Começo o dia com gratidão',
      ],
      'contexto_es': 'Caminho até o ponto de ônibus [ ka-MI-ñu a-TE u PON-tu dyi Ô-ni-bus ]',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ──────────────────────────────────────────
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

    // ── EJ 04 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Escuto boa música.',
      'respuesta_correcta': 'Escuto boa música.',
      'fonetica': '[ es-KU-tu BO-a MU-zi-ka ]',
      'traduccion_pregunta': 'Escucho buena música.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Escucho buena música',
    },

    // ── EJ 05 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Escuto boa música.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'música',
        'boa',
        'Escuto',
      ],
      'respuesta_correcta': 'Escuto boa música',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vou para a aula de salsa.',
      'respuesta_correcta': 'Vou para a aula de salsa.',
      'fonetica': '[ VOU PA-ra a AU-la dyi SAL-sa ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Voy a la clase de salsa',
    },

    // ── EJ 07 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vou para a aula de salsa.',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'palabras': [
        'salsa',
        'de',
        'aula',
        'a',
        'para',
        'Vou',
      ],
      'respuesta_correcta': 'Vou para a aula de salsa',
      'contexto_es': 'Voy a la clase de salsa',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faço um treino intenso de peito e ombros.',
      'respuesta_correcta': 'Faço um treino intenso de peito e ombros.',
      'fonetica': '[ FA-su un TREI-nu in-TEN-su dyi PEI-tu i ON-brus ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 09 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faço um treino intenso de peito e ombros.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'ombros',
        'e',
        'peito',
        'de',
        'intenso',
        'treino',
        'um',
        'Faço',
      ],
      'respuesta_correcta': 'Faço um treino intenso de peito e ombros',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Chego em casa e tomo um suco fresco.',
      'respuesta_correcta': 'Chego em casa e tomo um suco fresco.',
      'fonetica': '[ SHE-gu ein KA-za i TO-mu un SU-ku FRES-ku ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 11 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Chego em casa e tomo um suco fresco.',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'palabras': [
        'fresco',
        'suco',
        'um',
        'tomo',
        'e',
        'casa',
        'em',
        'Chego',
      ],
      'respuesta_correcta': 'Chego em casa e tomo um suco fresco',
      'contexto_es': 'Llego a casa y tomo un jugo fresco',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Como uma arepa saborosa.',
      'respuesta_correcta': 'Como uma arepa saborosa.',
      'fonetica': '[ KO-mu U-ma a-RE-pa sa-bo-RO-za ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Como una arepa sabrosa',
    },

    // ── EJ 13 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Como uma arepa saborosa.',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'palabras': [
        'saborosa',
        'arepa',
        'uma',
        'Como',
      ],
      'respuesta_correcta': 'Como uma arepa saborosa',
      'contexto_es': 'Como una arepa sabrosa',
    },

    // ── EJ 14 · PRONUNCIACIÓN 🆕 ────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Depois descanso.',
      'respuesta_correcta': 'Depois descanso.',
      'fonetica': '[ de-POIS des-KAN-su ]',
      'traduccion_pregunta': 'Después descanso.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Después descanso',
    },

    // ── EJ 15 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Depois descanso.',
      'traduccion_pregunta': 'Después descanso.',
      'palabras': [
        'descanso',
        'Depois',
      ],
      'respuesta_correcta': 'Depois descanso',
      'contexto_es': 'Después descanso',
    },

    // ── EJ 16 · PAREJAS ─────────────────────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Escuto boa música',
        'Vou para a aula de salsa',
        'Faço um treino intenso de peito e ombros',
        'Chego em casa e tomo um suco fresco',
        'Como uma arepa saborosa',
        'Depois descanso',
      ],
      'parejas_espanol': [
        'Escucho buena música',
        'Voy a la clase de salsa',
        'Hago un entrenamiento intenso de pecho y hombros',
        'Llego a casa y tomo un jugo fresco',
        'Como una arepa sabrosa',
        'Después descanso',
      ],
      'contexto_es': 'Toca cada frase en portugués para escucharla',
    },

    // ── EJ 17 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Llego a casa y tomo un jugo fresco"?',
      'traduccion_pregunta': 'Chego em casa e tomo um suco fresco = Llego a casa y tomo un jugo fresco',
      'respuesta_correcta': 'Chego em casa e tomo um suco fresco',
      'opciones': [
        'Chego em casa e tomo um suco fresco',
        'Vou para a aula de salsa',
        'Escuto boa música',
        'Depois descanso',
      ],
      'contexto_es': 'Chego em casa e tomo um suco fresco [ SHE-gu ein KA-za i TO-mu un SU-ku FRES-ku ]',
    },

    // ── EJ 18 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Como uma arepa saborosa.',
      'respuesta_correcta': 'Como uma arepa saborosa.',
      'fonetica': '[ KO-mu U-ma a-RE-pa sa-bo-RO-za ]',
      'traduccion_pregunta': 'Como una arepa sabrosa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 19 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faço um treino intenso de peito e ombros.',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'palabras': [
        'de',
        'e',
        'Faço',
        'intenso',
        'ombros',
        'peito',
        'treino',
        'um',
      ],
      'respuesta_correcta': 'Faço um treino intenso de peito e ombros',
      'contexto_es': 'Hago un entrenamiento intenso de pecho y hombros',
    },

    // ── EJ 20 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Vou para a aula de salsa.',
      'respuesta_correcta': 'Vou para a aula de salsa.',
      'fonetica': '[ VOU PA-ra a AU-la dyi SAL-sa ]',
      'traduccion_pregunta': 'Voy a la clase de salsa.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 21 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Depois descanso.',
      'respuesta_correcta': 'Depois descanso.',
      'fonetica': '[ de-POIS des-KAN-su ]',
      'traduccion_pregunta': 'Después descanso.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 22 · ORDENAR ─────────────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Escuto boa música.',
      'traduccion_pregunta': 'Escucho buena música.',
      'palabras': [
        'boa',
        'Escuto',
        'música',
      ],
      'respuesta_correcta': 'Escuto boa música',
      'contexto_es': 'Escucho buena música',
    },

    // ── EJ 23 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Faço um treino intenso de peito e ombros.',
      'respuesta_correcta': 'Faço um treino intenso de peito e ombros.',
      'fonetica': '[ FA-su un TREI-nu in-TEN-su dyi PEI-tu i ON-brus ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 24 · OPCIONES ────────────────────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Elige cómo se dice en portugués',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Voy a la clase de salsa"?',
      'traduccion_pregunta': 'Vou para a aula de salsa = Voy a la clase de salsa',
      'respuesta_correcta': 'Vou para a aula de salsa',
      'opciones': [
        'Vou para a aula de salsa',
        'Escuto boa música',
        'Depois descanso',
        'Chego em casa e tomo um suco fresco',
      ],
      'contexto_es': 'Vou para a aula de salsa [ VOU PA-ra a AU-la dyi SAL-sa ]',
    },

    // ── EJ 25 · PRONUNCIACIÓN ───────────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Tú dices',
      'frase': 'Chego em casa e tomo um suco fresco.',
      'respuesta_correcta': 'Chego em casa e tomo um suco fresco.',
      'fonetica': '[ SHE-gu ein KA-za i TO-mu un SU-ku FRES-ku ]',
      'traduccion_pregunta': 'Llego a casa y tomo un jugo fresco.',
      'contexto_es': 'Hablas de ti',
    },

    // ── EJ 26 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Escuto boa música. Vou para a aula de salsa.',
      'respuesta_correcta': 'Escuto boa música. Vou para a aula de salsa.',
      'fonetica': '[ es-KU-tu BO-a MU-zi-ka · VOU PA-ra a AU-la dyi SAL-sa ]',
      'traduccion_pregunta': 'Escucho buena música. Voy a la clase de salsa.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 27 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Faço um treino intenso de peito e ombros. Chego em casa e tomo um suco fresco.',
      'respuesta_correcta': 'Faço um treino intenso de peito e ombros. Chego em casa e tomo um suco fresco.',
      'fonetica': '[ FA-su un TREI-nu in-TEN-su dyi PEI-tu i ON-brus · SHE-gu ein KA-za i TO-mu un SU-ku FRES-ku ]',
      'traduccion_pregunta': 'Hago un entrenamiento intenso de pecho y hombros. Llego a casa y tomo un jugo fresco.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

    // ── EJ 28 · PRONUNCIACIÓN (lectura) ─────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Lee en voz alta',
      'quien_habla': 'Tú dices',
      'frase': 'Como uma arepa saborosa. Depois descanso.',
      'respuesta_correcta': 'Como uma arepa saborosa. Depois descanso.',
      'fonetica': '[ KO-mu U-ma a-RE-pa sa-bo-RO-za · de-POIS des-KAN-su ]',
      'traduccion_pregunta': 'Como una arepa sabrosa. Después descanso.',
      'lectura': true,
      'contexto_es': 'Cuentas tu rutina de corrido',
    },

  ],
);
