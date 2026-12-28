# Audios grabados de 'Mi estudio' (inglés, Google Cloud TTS Chirp 3 HD: Leda; Puck en diálogos de personajes masculinos)

1. Regenerar el manifiesto (assets/audio/manifest_en.json) tras cambiar o añadir lecciones de inglés: `flutter test tools/audio/build_manifest_test.dart`
2. Generar solo los audios nuevos en assets/audio/en/ (con la variable GOOGLE_TTS_API_KEY puesta): `node tools/audio/generate_audio.js`
3. Comprobar cuántos faltan (sin clave ni llamadas a la API): `node tools/audio/generate_audio.js --check`; `flutter test test/audios_grabados_test.dart` falla si el manifiesto no está al día o falta algún mp3.
