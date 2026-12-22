// Idiomas de voz y reconocimiento. Todos los valores por idioma viven aquí.
// La lección declara su idioma (Lesson.idioma, 'en' por defecto) y
// ExerciseScreen se lo pasa a SpeechService, que lo usa en la voz (TTS), en
// Whisper y en el comparador. Dart puro para poder probarlo.

class LanguageConfig {
  /// Código de la lección ('en', 'it', 'pt', 'fr').
  final String code;

  /// Parámetro `language` de Whisper (ISO-639-1).
  final String whisper;

  /// Voz de ResponsiveVoice.
  final String responsiveVoice;

  /// `lang` de Web Speech API si ResponsiveVoice no está.
  final String webSpeech;

  /// Nombres de voces preferidas en Web Speech (si existen en el navegador).
  final List<String> webSpeechPreferidas;

  /// `tl` de Google Translate TTS (Android/iOS).
  final String googleTts;

  /// Dígitos → palabras al comparar: inglés "36" = "thirty six" (0-999),
  /// alemán "36" = "sechsunddreißig" (0-99). El resto de idiomas, no.
  final bool numerosAPalabras;

  /// Contracciones inglesas (what's → what is) al comparar. Solo inglés.
  final bool contracciones;

  const LanguageConfig({
    required this.code,
    required this.whisper,
    required this.responsiveVoice,
    required this.webSpeech,
    this.webSpeechPreferidas = const ['Google'],
    required this.googleTts,
    this.numerosAPalabras = false,
    this.contracciones = false,
  });
}

const kIdiomaPorDefecto = 'en';

const kIdiomas = <String, LanguageConfig>{
  'en': LanguageConfig(
    code: 'en',
    whisper: 'en',
    responsiveVoice: 'US English Female',
    webSpeech: 'en-US',
    webSpeechPreferidas: ['Google', 'Samantha', 'Daniel'],
    googleTts: 'en',
    numerosAPalabras: true,
    contracciones: true,
  ),
  'it': LanguageConfig(
    code: 'it',
    whisper: 'it',
    responsiveVoice: 'Italian Female',
    webSpeech: 'it-IT',
    webSpeechPreferidas: ['Google', 'Alice', 'Elsa'],
    googleTts: 'it',
  ),
  'pt': LanguageConfig(
    code: 'pt',
    whisper: 'pt',
    responsiveVoice: 'Brazilian Portuguese Female',
    webSpeech: 'pt-BR',
    webSpeechPreferidas: ['Google', 'Luciana', 'Maria'],
    googleTts: 'pt-BR',
  ),
  'fr': LanguageConfig(
    code: 'fr',
    whisper: 'fr',
    responsiveVoice: 'French Female',
    webSpeech: 'fr-FR',
    webSpeechPreferidas: ['Google', 'Amelie', 'Thomas'],
    googleTts: 'fr',
  ),
  'de': LanguageConfig(
    code: 'de',
    whisper: 'de',
    responsiveVoice: 'Deutsch Female',
    webSpeech: 'de-DE',
    webSpeechPreferidas: ['Google', 'Anna', 'Helena'],
    googleTts: 'de',
    numerosAPalabras: true,
  ),
};

/// Configuración de [code]; un código desconocido usa inglés.
LanguageConfig languageConfig(String? code) =>
    kIdiomas[code] ?? kIdiomas[kIdiomaPorDefecto]!;
