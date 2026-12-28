// Audios grabados (Google Cloud TTS, Chirp 3 HD) de las lecciones de INGLÉS
// de 'Mi estudio'. Se generan una sola vez con tools/audio/ y viven en
// assets/audio/en/<id>.mp3; el manifiesto (assets/audio/manifest_en.json)
// dice qué texto y qué voz tiene cada archivo.
//
// Este archivo es la única fuente de las reglas: qué textos suenan en una
// lección y con qué voz. Lo usan el script del manifiesto
// (tools/audio/build_manifest_test.dart) y SpeechService al hablar.
// Para otros idiomas, Barber Zone y Street English no hace nada: la voz
// sigue siendo ResponsiveVoice como siempre.

import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../models/lesson.dart';
import 'language_config.dart';

/// Idioma con audios grabados.
const kAudiosIdioma = 'en';

/// speakingRate con que se generaron (forma parte del id). Debe coincidir
/// con SPEAKING_RATE de tools/audio/generate_audio.js.
const kAudiosVelocidad = 0.9;

/// Voz por defecto de todo.
const kVozLeda = 'leda';

/// Solo en los diálogos, en lo que dice un personaje masculino.
const kVozPuck = 'puck';

/// Nombre de la voz en la API para cada clave.
const kVocesApi = {
  kVozLeda: 'en-US-Chirp3-HD-Leda',
  kVozPuck: 'en-US-Chirp3-HD-Puck',
};

/// Personajes masculinos de las lecciones (se buscan en 'quien_habla').
/// Ana es mujer (Leda). Para un personaje nuevo masculino, añadirlo aquí.
const kPersonajesMasculinos = {'Santiago'};

/// Manifiesto dentro de los assets de la app.
const kManifestAsset = 'assets/audio/manifest_en.json';

/// Carpeta de los mp3 (relativa a la raíz del proyecto, como en pubspec).
const kAudiosCarpeta = 'assets/audio/en';

/// Identificador estable: hash de texto + voz + velocidad.
String audioId(String texto, String voz, {double velocidad = kAudiosVelocidad}) {
  final digest = sha1.convert(utf8.encode('$voz|$velocidad|$texto'));
  return digest.toString().substring(0, 16);
}

/// Voz con que suena [texto] dentro de [ejercicio] (null = fuera de un
/// ejercicio, p. ej. la escucha previa): Puck solo para la respuesta del
/// personaje en un 'dialogo' cuyo 'quien_habla' nombra a un personaje
/// masculino; Leda en todo lo demás.
String vozPara(Map<String, dynamic>? ejercicio, String texto) {
  if (ejercicio == null || ejercicio['tipo'] != 'dialogo') return kVozLeda;
  if (ejercicio['respuesta_correcta']?.toString() != texto) return kVozLeda;
  final quien = ejercicio['quien_habla']?.toString() ?? '';
  return kPersonajesMasculinos.any(quien.contains) ? kVozPuck : kVozLeda;
}

/// Un texto que suena en una lección.
typedef TextoHablado = ({String texto, String voz});

List<String> _lista(Object? v) =>
    v is List ? [for (final x in v) x.toString()] : const [];

/// Todo lo que la app dice en voz alta en [ejercicio], tal como lo pasa a
/// SpeechService.speak (mismo campo que lee cada widget).
List<String> textosDeEjercicio(Map<String, dynamic> e) {
  final out = <String>[];
  void add(Object? t) {
    final s = t?.toString() ?? '';
    if (s.trim().isNotEmpty) out.add(s);
  }

  switch (e['tipo']) {
    case 'escuchar':
      add(e['frase'] ?? e['palabra']);
    case 'pronunciacion': // también las lecturas ('lectura': true)
      add(e['respuesta_correcta']);
    case 'parejas':
      _lista(e['parejas_ingles']).forEach(add);
    case 'opciones':
      _lista(e['opciones']).forEach(add);
    case 'completar':
      // Suena la frase completa con la opción correcta.
      final correcta = e['respuesta_correcta']?.toString().toLowerCase();
      for (final o in _lista(e['opciones'])) {
        if (o.toLowerCase() == correcta) {
          add(e['frase']?.toString().replaceAll('___', o));
        }
      }
    case 'ordenar':
      _lista(e['palabras']).forEach(add); // cada ficha al tocarla
      add(e['respuesta_correcta']); // la frase completa
    case 'dialogo':
    case 'traducir':
      add(e['respuesta_correcta']);
    case 'dialogo_completo':
      final inter = e['intercambios'];
      if (inter is List) {
        for (final x in inter) {
          if (x is Map) {
            add(x['cliente']);
            add(x['tu_respuesta']);
          }
        }
      }
  }
  return out;
}

/// Todos los textos hablados de [lesson] con su voz (con repetidos).
List<TextoHablado> textosHablados(Lesson lesson) => [
      // Escucha previa y final (fuera de los ejercicios).
      for (final f in lesson.frasesNuevas) (texto: f, voz: vozPara(null, f)),
      for (final e in lesson.exercises)
        for (final t in textosDeEjercicio(e)) (texto: t, voz: vozPara(e, t)),
    ];

/// Una entrada del manifiesto.
class AudioEntrada {
  final String id;
  /// Texto original, tal como está en la lección.
  final String texto;
  final String voz;
  /// Lo que se manda a la API (pasa por textoParaVoz: 'I' → 'eye').
  final String textoVoz;

  const AudioEntrada({
    required this.id,
    required this.texto,
    required this.voz,
    required this.textoVoz,
  });

  factory AudioEntrada.de(String texto, String voz) => AudioEntrada(
        id: audioId(texto, voz),
        texto: texto,
        voz: voz,
        textoVoz: textoParaVoz(texto, kAudiosIdioma),
      );

  Map<String, dynamic> toJson() =>
      {'id': id, 'texto': texto, 'voz': voz, 'textoVoz': textoVoz};
}

/// Entradas sin duplicados (mismo texto + voz) de [lessons] en inglés.
List<AudioEntrada> entradasManifiesto(Iterable<Lesson> lessons) {
  final vistos = <String>{};
  final out = <AudioEntrada>[];
  for (final l in lessons) {
    if (l.idioma != kAudiosIdioma) continue;
    for (final t in textosHablados(l)) {
      final e = AudioEntrada.de(t.texto, t.voz);
      if (vistos.add(e.id)) out.add(e);
    }
  }
  return out;
}

/// JSON del manifiesto.
String manifiestoJson(List<AudioEntrada> entradas) =>
    const JsonEncoder.withIndent('  ').convert({
      'idioma': kAudiosIdioma,
      'speakingRate': kAudiosVelocidad,
      'voces': kVocesApi,
      'audios': [for (final e in entradas) e.toJson()],
    });

/// Ids del manifiesto, por clave '$voz|$texto'.
Map<String, String> leerManifiesto(String json) {
  final data = jsonDecode(json) as Map<String, dynamic>;
  return {
    for (final a in (data['audios'] as List).cast<Map<String, dynamic>>())
      '${a['voz']}|${a['texto']}': a['id'] as String,
  };
}

/// Decide si [SpeechService.speak] usa un mp3 grabado o la voz de siempre.
///
/// Solo está activo con una lección de 'Mi estudio' en inglés abierta
/// ([abrirLeccion]); [ejercicioActual] dice qué ejercicio se ve (null fuera
/// de los ejercicios) para elegir la voz.
class AudiosGrabados {
  Map<String, String>? _ids;
  bool _activo = false;
  int _turno = 0;

  /// Ejercicio en pantalla (para la voz de los diálogos); null fuera.
  Map<String, dynamic>? ejercicioActual;

  bool get activo => _activo;

  /// Carga el manifiesto (una vez; si falla, nada cambia).
  void cargar(String json) {
    try {
      _ids = leerManifiesto(json);
    } catch (_) {
      _ids = null;
    }
  }

  bool get cargado => _ids != null;

  /// [lab] = la lección es de 'Mi estudio'. Solo entonces, y en inglés, se
  /// usan los audios.
  void abrirLeccion({required bool lab, required String idioma}) {
    _activo = lab && idioma == kAudiosIdioma;
    ejercicioActual = null;
  }

  void cerrarLeccion() {
    _activo = false;
    ejercicioActual = null;
  }

  /// Ruta del asset (p. ej. `assets/audio/en/<id>.mp3`) de [texto] con la
  /// voz que toca, o null si no hay audio (o no está activo).
  String? assetPara(String texto, String idioma) {
    final ids = _ids;
    if (!_activo || idioma != kAudiosIdioma || ids == null) return null;
    final id = ids['${vozPara(ejercicioActual, texto)}|$texto'];
    return id == null ? null : '$kAudiosCarpeta/$id.mp3';
  }

  /// Ids de los audios de [lesson] (para precargarlos).
  List<String> assetsDeLeccion(Lesson lesson) {
    final ids = _ids;
    if (ids == null) return const [];
    final out = <String>{};
    for (final t in textosHablados(lesson)) {
      final id = ids['${t.voz}|${t.texto}'];
      if (id != null) out.add('$kAudiosCarpeta/$id.mp3');
    }
    return out.toList();
  }

  /// Dice [texto]: con el mp3 si existe ([mp3] recibe la ruta y a quién
  /// llamar si falla); si no, o si falla, con [tts] y textoParaVoz, como
  /// siempre. Un fallo de un audio ya sustituido por otro no suena.
  void decir(
    String texto,
    String idioma, {
    required void Function(String asset, void Function() alFallar) mp3,
    required void Function(String textoVoz) tts,
  }) {
    final turno = ++_turno;
    final voz = textoParaVoz(texto, idioma);
    final asset = assetPara(texto, idioma);
    if (asset == null) {
      tts(voz);
      return;
    }
    var caido = false;
    void alFallar() {
      if (caido || turno != _turno) return;
      caido = true;
      try {
        tts(voz);
      } catch (_) {}
    }

    try {
      mp3(asset, alFallar);
    } catch (_) {
      alFallar();
    }
  }

  /// Corta: un fallo de lo que sonaba ya no cae en la voz de siempre.
  void parar() => _turno++;
}
