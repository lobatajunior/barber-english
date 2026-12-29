# Audios grabados de las lecciones

Los usan 'Mi estudio' (todos los idiomas) y Barber Zone y Street English, gramática y vocab (inglés). El repaso de Práctica no.

Voces Google Cloud TTS Chirp 3 HD a velocidad 0.9 (`kAudiosVelocidad` en `lib/services/audios_grabados.dart` y `SPEAKING_RATE` en `generate_audio.js`, iguales). Cada idioma tiene su manifiesto `assets/audio/manifest_<idioma>.json` y sus mp3 en `assets/audio/<idioma>/<id>.mp3`. Los mp3 van a git, así que el build no necesita la clave.

## Voces

| Idioma | Mujer | Hombre |
|---|---|---|
| en (en-US) | en-US-Chirp3-HD-Leda | en-US-Chirp3-HD-Puck |
| it (it-IT) | it-IT-Chirp3-HD-Aoede | it-IT-Chirp3-HD-Charon |
| fr (fr-FR) | fr-FR-Chirp3-HD-Leda | fr-FR-Chirp3-HD-Charon |
| pt (pt-BR, nunca pt-PT) | pt-BR-Chirp3-HD-Kore | pt-BR-Chirp3-HD-Fenrir |
| de (de-DE) | de-DE-Chirp3-HD-Aoede | de-DE-Chirp3-HD-Charon |

Para cambiarlas, edita `kVocesAudio` en `lib/services/audios_grabados.dart` y regenera el manifiesto y los audios (los ids incluyen la voz).

## Barber Zone y Street English

Habla el barbero: todo va con la voz de hombre (Puck), también cuando no se sabe quién habla. Solo la frase de un personaje femenino identificable usa la de mujer (Leda): `quien_habla` 'La madre dice', `instruccion` '¿qué responde la mamá?' o `contexto_es` que empieza por 'La mamá …'; en `opciones` y `dialogo`, solo la respuesta correcta. La regla es `vozCurso` en `lib/services/audios_grabados.dart`; un personaje femenino nuevo se añade ahí. No usan `Lesson.voz`. Las fichas de `ordenar` tienen audio, pero hoy solo suenan al tocarlas en Mi estudio.

## El campo `voz` de la lección (Mi estudio)

`Lesson.voz` puede valer `'hombre'`, `'mujer'` o `''` (vacío, el valor por defecto):

- **`'hombre'`** (las lecciones de presentación y de rutina): todos los textos usan la voz de hombre del idioma, también la escucha previa. La única excepción es la línea de diálogo de un personaje femenino (`kPersonajesFemeninos`).
- **`''` o `'mujer'`**: todo usa la voz de mujer, salvo la línea de diálogo de un personaje masculino (`kPersonajesMasculinos`).

El personaje se busca en `quien_habla`, y la línea de diálogo es la `respuesta_correcta` de un `dialogo`. Un mismo texto puede tener un audio de mujer y otro de hombre.

## Lecciones nuevas o un idioma nuevo

1. Regenera el manifiesto: `flutter test tools/audio/build_manifest_test.dart` (todos los idiomas) o `flutter test tools/audio/build_manifest_test.dart --dart-define=IDIOMA=it` (uno solo).
2. Mira qué falta, sin clave y sin llamar a la API: `node tools/audio/generate_audio.js it --check`. Sin idioma, revisa todos.
3. Genera solo los audios nuevos, con la variable GOOGLE_TTS_API_KEY puesta: `node tools/audio/generate_audio.js it` (o `en it fr pt de`, o sin argumentos para todos). Para si el total pasa de 300000 caracteres o si hay un error de facturación o de permiso. Después borra los mp3 que ya no están en el manifiesto.
4. Comprueba: `flutter test test/audios_grabados_test.dart` avisa (sin fallar) de los textos de las lecciones que aún no tienen audio: suenan con la voz de siempre. Falla si hay duplicados, si una entrada no tiene voz, si falta un mp3 que el manifiesto nombra o si sobra alguno.

Un idioma nuevo necesita además su entrada en `kVocesAudio` y su carpeta en `pubspec.yaml`.
