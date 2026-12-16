import '../../../models/lesson.dart';

// MI ESTUDIO · L6 Take a little off (A2 · barbería · cliente: Santiago)
// Orden y contenido fijados por Junior. Formato de 'Can I get you...?'
// (que copia BARBER ZONE A1 · L13).
//
// Frases NUEVAS (5) — es_palabra_nueva en EJ 04, 06, 08, 10 y 12:
//   1. Take a little off          [ TEIK a LI-tel OF ]
//   2. Leave it longer on top     [ LIIV it LONG-er on TOP ]
//   3. Just a trim                [ YAST a TRIM ]
//   4. Keep the same length       [ KIIP de SEIM LENKZ ]
//   5. Don't take too much off    [ DOUNT TEIK tu MACH OF ]
//
// Repaso (fonéticas existentes): Take a seat [ teik a SIIT ] (tabla de
// lib/CLAUDE.md) · Haircut [ JER-kat ] · Sides [ SAIDS ] · Top [ TOP ] ·
// Longer [ LONG-er ] (lecciones A1).

const labLessonTakeALittleOff = Lesson(
  id: 7,
  title: 'Take a little off',
  description: 'Entiende cuánto quiere cortarse el cliente',
  emoji: '✂️',
  level: Level.A2,
  descripcionEs:
      'Santiago se sienta en tu silla. Aprenderás a entender cuánto quiere '
      'cortarse: un poco, solo un recorte, el mismo largo o no demasiado.',
  motivacionEs: '¡Con estas 5 frases cortas justo lo que pide tu cliente! ✂️',
  exercises: [

    // ── EJ 01 · OPCIONES (repaso) ─────────────────────────────────────────
    {
      'tipo': 'opciones',
      'instruccion': 'Repaso — elige cómo se dice en inglés',
      'quien_habla': 'Practica',
      'pregunta': '¿Cómo se dice "Siéntate"?',
      'traduccion_pregunta': 'Take a seat = Siéntate',
      'respuesta_correcta': 'Take a seat',
      'opciones': ['Take a seat', 'Of course', 'Welcome', 'Longer'],
      'contexto_es': 'Take a seat [ teik a SIIT ]',
    },

    // ── EJ 02 · PAREJAS (repaso) ──────────────────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Repaso — une cada palabra con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Haircut',
        'Sides',
        'Top',
        'Longer',
      ],
      'parejas_espanol': [
        'Corte de pelo',
        'Los lados',
        'Arriba',
        'Más largo',
      ],
      'contexto_es': 'Toca cada palabra en inglés para escucharla',
    },

    // ── EJ 03 · PRONUNCIACIÓN (repaso) ────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Repaso — pronuncia la frase',
      'quien_habla': 'Tú le dices',
      'frase': 'Take a seat.',
      'respuesta_correcta': 'Take a seat.',
      'fonetica': '[ teik a SIIT ]',
      'traduccion_pregunta': 'Siéntate.',
      'contexto_es': 'Santiago llega a tu silla',
    },

    // ── EJ 04 · PRONUNCIACIÓN 🆕 frase 1 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Take a little off.',
      'respuesta_correcta': 'Take a little off.',
      'fonetica': '[ TEIK a LI-tel OF ]',
      'traduccion_pregunta': 'Quita un poco.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Take off = quitar',
    },

    // ── EJ 05 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Take a little off.',
      'traduccion_pregunta': 'Quita un poco.',
      'palabras': ['off', 'little', 'a', 'Take'],
      'respuesta_correcta': 'Take a little off',
      'contexto_es': 'Take + a little + off',
    },

    // ── EJ 06 · PRONUNCIACIÓN 🆕 frase 2 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Leave it longer on top.',
      'respuesta_correcta': 'Leave it longer on top.',
      'fonetica': '[ LIIV it LONG-er on TOP ]',
      'traduccion_pregunta': 'Déjalo más largo arriba.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Leave it = déjalo',
    },

    // ── EJ 07 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Leave it longer on top.',
      'traduccion_pregunta': 'Déjalo más largo arriba.',
      'palabras': ['top', 'on', 'longer', 'it', 'Leave'],
      'respuesta_correcta': 'Leave it longer on top',
      'contexto_es': 'Leave it longer + on top',
    },

    // ── EJ 08 · PRONUNCIACIÓN 🆕 frase 3 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Just a trim.',
      'respuesta_correcta': 'Just a trim.',
      'fonetica': '[ YAST a TRIM ]',
      'traduccion_pregunta': 'Solo un recorte.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Trim = recorte',
    },

    // ── EJ 09 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Just a trim.',
      'traduccion_pregunta': 'Solo un recorte.',
      'palabras': ['trim', 'a', 'Just'],
      'respuesta_correcta': 'Just a trim',
      'contexto_es': 'Just + a trim',
    },

    // ── EJ 10 · PRONUNCIACIÓN 🆕 frase 4 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Keep the same length.',
      'respuesta_correcta': 'Keep the same length.',
      'fonetica': '[ KIIP de SEIM LENKZ ]',
      'traduccion_pregunta': 'Mantén el mismo largo.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Length = largo',
    },

    // ── EJ 11 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Keep the same length.',
      'traduccion_pregunta': 'Mantén el mismo largo.',
      'palabras': ['length', 'same', 'the', 'Keep'],
      'respuesta_correcta': 'Keep the same length',
      'contexto_es': 'Keep + the same length',
    },

    // ── EJ 12 · PRONUNCIACIÓN 🆕 frase 5 ──────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': "Don't take too much off.",
      'respuesta_correcta': "Don't take too much off.",
      'fonetica': '[ DOUNT TEIK tu MACH OF ]',
      'traduccion_pregunta': 'No quites demasiado.',
      'es_palabra_nueva': true,
      'contexto_es': 'Nueva: Too much = demasiado',
    },

    // ── EJ 13 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': "Don't take too much off.",
      'traduccion_pregunta': 'No quites demasiado.',
      'palabras': ['off', 'much', 'too', 'take', "Don't"],
      'respuesta_correcta': "Don't take too much off",
      'contexto_es': "Don't take + too much + off",
    },

    // ── EJ 14 · PAREJAS (las 5 frases nuevas) ─────────────────────────────
    {
      'tipo': 'parejas',
      'instruccion': 'Une cada frase con su traducción',
      'quien_habla': 'Practica',
      'parejas_ingles': [
        'Take a little off',
        'Leave it longer on top',
        'Just a trim',
        'Keep the same length',
        "Don't take too much off",
      ],
      'parejas_espanol': [
        'Quita un poco',
        'Déjalo más largo arriba',
        'Solo un recorte',
        'Mantén el mismo largo',
        'No quites demasiado',
      ],
      'contexto_es': 'Toca cada frase en inglés para escucharla',
    },

    // ── EJ 15 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Leave it longer on top.',
      'respuesta_correcta': 'Leave it longer on top.',
      'fonetica': '[ LIIV it LONG-er on TOP ]',
      'traduccion_pregunta': 'Déjalo más largo arriba.',
      'contexto_es': 'Santiago quiere volumen arriba',
    },

    // ── EJ 16 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Keep the same length.',
      'traduccion_pregunta': 'Mantén el mismo largo.',
      'palabras': ['same', 'Keep', 'length', 'the'],
      'respuesta_correcta': 'Keep the same length',
      'contexto_es': 'Keep + the same length',
    },

    // ── EJ 17 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': "Don't take too much off.",
      'respuesta_correcta': "Don't take too much off.",
      'fonetica': '[ DOUNT TEIK tu MACH OF ]',
      'traduccion_pregunta': 'No quites demasiado.',
      'contexto_es': 'Santiago no quiere el pelo muy corto',
    },

    // ── EJ 18 · ORDENAR ───────────────────────────────────────────────────
    {
      'tipo': 'ordenar',
      'instruccion': 'Ordena la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Take a little off.',
      'traduccion_pregunta': 'Quita un poco.',
      'palabras': ['little', 'Take', 'off', 'a'],
      'respuesta_correcta': 'Take a little off',
      'contexto_es': 'Take + a little + off',
    },

    // ── EJ 19 · PRONUNCIACIÓN ─────────────────────────────────────────────
    {
      'tipo': 'pronunciacion',
      'instruccion': 'Pronuncia la frase',
      'quien_habla': 'Santiago dice',
      'frase': 'Just a trim.',
      'respuesta_correcta': 'Just a trim.',
      'fonetica': '[ YAST a TRIM ]',
      'traduccion_pregunta': 'Solo un recorte.',
      'contexto_es': 'Santiago solo quiere un recorte',
    },

    // ── EJ 20 · DIÁLOGO FINAL ─────────────────────────────────────────────
    {
      'tipo': 'dialogo',
      'instruccion': 'Le preguntas a Santiago por el largo — ¿qué responde?',
      'quien_habla': '¡Tu cliente Santiago! 🏆',
      'frase': 'Keep the same length?',
      'traduccion_pregunta': '¿Mantengo el mismo largo?',
      'cliente_dice': 'Keep the same length?',
      'traduccion_cliente': '¿Mantengo el mismo largo?',
      'respuesta_correcta': 'No, take a little off.',
      'traduccion_respuesta': 'No, quita un poco.',
      'opciones_barbero': [
        'No, take a little off.',
        'Welcome.',
        'Please wait.',
        'Minutes.',
      ],
      'contexto_es': 'Santiago te dice cuánto cortar',
    },

  ],
);
