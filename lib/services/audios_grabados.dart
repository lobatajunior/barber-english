// Audios grabados (Google Cloud TTS, Chirp 3 HD) de las lecciones de
// 'Mi estudio' (inglés, italiano, francés, portugués de Brasil y alemán) y
// de Barber Zone y Street English (inglés).
// Se generan una sola vez con tools/audio/ y viven en
// assets/audio/<idioma>/<id>.mp3; el manifiesto de cada idioma
// (assets/audio/manifest_<idioma>.json) dice qué texto y qué voz tiene cada
// archivo.
//
// Este archivo es la única fuente de las reglas: qué textos suenan en una
// lección y con qué voz. Lo usan el script del manifiesto
// (tools/audio/build_manifest_test.dart) y SpeechService al hablar.
// Si un texto no tiene audio, o falla, suena la voz de siempre
// (ResponsiveVoice / Web Speech).

import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../models/lesson.dart';
import 'language_config.dart';

/// speakingRate con que se generan (forma parte del id). Debe coincidir
/// con SPEAKING_RATE de tools/audio/generate_audio.js.
const kAudiosVelocidad = 0.9;

/// Claves de voz del manifiesto (y valores de Lesson.voz).
const kVozMujer = 'mujer';
const kVozHombre = 'hombre';

/// Voces de un idioma en la API.
class VocesIdioma {
  /// languageCode de la API (pt = pt-BR, nunca pt-PT).
  final String codigoApi;
  final String mujer;
  final String hombre;
  const VocesIdioma(this.codigoApi, this.mujer, this.hombre);

  String nombre(String voz) => voz == kVozHombre ? hombre : mujer;
}

/// Idiomas con audios grabados y sus voces (todas Chirp 3 HD).
const kVocesAudio = <String, VocesIdioma>{
  'en': VocesIdioma('en-US', 'en-US-Chirp3-HD-Leda', 'en-US-Chirp3-HD-Puck'),
  'it': VocesIdioma('it-IT', 'it-IT-Chirp3-HD-Aoede', 'it-IT-Chirp3-HD-Charon'),
  'fr': VocesIdioma('fr-FR', 'fr-FR-Chirp3-HD-Leda', 'fr-FR-Chirp3-HD-Charon'),
  'pt': VocesIdioma('pt-BR', 'pt-BR-Chirp3-HD-Kore', 'pt-BR-Chirp3-HD-Fenrir'),
  'de': VocesIdioma('de-DE', 'de-DE-Chirp3-HD-Aoede', 'de-DE-Chirp3-HD-Charon'),
};

/// Personajes de las lecciones (se buscan, como palabra, en 'quien_habla').
/// Para un personaje nuevo, añadirlo a su lista.
const kPersonajesMasculinos = {'Santiago'};
const kPersonajesFemeninos = {'Ana'};

/// Secciones (sectionId de ExerciseScreen) de Barber Zone y Street English:
/// usan los audios con la regla de [vozCurso].
const kSeccionesCurso = {'barber_zone', 'street_english', 'street_english_vocab'};

/// Manifiesto de [idioma] dentro de los assets de la app.
String manifestAsset(String idioma) => 'assets/audio/manifest_$idioma.json';

/// Carpeta de los mp3 de [idioma] (relativa a la raíz, como en pubspec).
String audiosCarpeta(String idioma) => 'assets/audio/$idioma';

/// Identificador estable: hash de texto + voz (nombre en la API) + idioma +
/// velocidad.
String audioId(String texto, String idioma, String vozApi,
    {double velocidad = kAudiosVelocidad}) {
  final digest = sha1.convert(utf8.encode('$idioma|$vozApi|$velocidad|$texto'));
  return digest.toString().substring(0, 16);
}

bool _nombra(String quien, Set<String> nombres) =>
    nombres.any((n) => RegExp('\\b${RegExp.escape(n)}\\b').hasMatch(quien));

/// Voz ([kVozMujer] o [kVozHombre]) con que suena [texto] en una lección
/// con Lesson.voz = [vozLeccion], dentro de [ejercicio] (null = fuera de
/// los ejercicios: la escucha previa y final).
///
/// - Lección 'hombre': todo con voz de hombre, salvo la línea de diálogo de
///   un personaje femenino.
/// - Si no ('' o 'mujer'): todo con voz de mujer, salvo la línea de diálogo
///   de un personaje masculino.
///
/// Línea de diálogo = la respuesta del personaje en un 'dialogo'.
String vozPara(String vozLeccion, Map<String, dynamic>? ejercicio, String texto) {
  final esLinea = ejercicio != null &&
      ejercicio['tipo'] == 'dialogo' &&
      ejercicio['respuesta_correcta']?.toString() == texto;
  final quien = esLinea ? ejercicio['quien_habla']?.toString() ?? '' : '';
  if (vozLeccion == kVozHombre) {
    return esLinea && _nombra(quien, kPersonajesFemeninos) ? kVozMujer : kVozHombre;
  }
  return esLinea && _nombra(quien, kPersonajesMasculinos) ? kVozHombre : kVozMujer;
}

const _mujer = r'(?:la madre|la mamá)';
final _quienMujer = RegExp('^$_mujer dice', caseSensitive: false);
final _instruccionMujer = RegExp(
    '(?:responde|dice|respuesta de|frase de) $_mujer',
    caseSensitive: false);
final _contextoMujer = RegExp('^$_mujer ', caseSensitive: false);

/// Los datos de [e] dicen que su frase la dice un personaje femenino: 'La
/// madre dice', '¿qué responde la mamá?', 'La mamá se despide contenta'…
/// 'Tú le dices a la mamá' no: ahí habla el barbero.
bool _hablaMujer(Map<String, dynamic> e) {
  final quien = e['quien_habla']?.toString() ?? '';
  if (_quienMujer.hasMatch(quien)) return true;
  if (quien.startsWith('Tú')) return false;
  if (e['tipo'] == 'dialogo' && _nombra(quien, kPersonajesFemeninos)) {
    return true;
  }
  return _instruccionMujer.hasMatch(e['instruccion']?.toString() ?? '') ||
      _contextoMujer.hasMatch(e['contexto_es']?.toString() ?? '');
}

/// Voz de [texto] en Barber Zone y Street English: habla el barbero, así que
/// todo va con voz de hombre salvo la frase de un personaje femenino
/// identificable en los datos. En 'opciones' y 'dialogo' su frase es solo la
/// respuesta correcta. Si no se sabe quién habla, voz de hombre.
String vozCurso(Map<String, dynamic>? ejercicio, String texto) {
  if (ejercicio == null || !_hablaMujer(ejercicio)) return kVozHombre;
  final tipo = ejercicio['tipo'];
  if ((tipo == 'opciones' || tipo == 'dialogo') &&
      ejercicio['respuesta_correcta']?.toString() != texto) {
    return kVozHombre;
  }
  return kVozMujer;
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
      _lista(e['palabras']).forEach(add); // cada ficha al tocarla, tal cual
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

String _voz(Lesson l, Map<String, dynamic>? e, String t, bool curso) =>
    curso ? vozCurso(e, t) : vozPara(l.voz, e, t);

/// Todos los textos hablados de [lesson] con su voz (con repetidos).
/// [curso] = lección de Barber Zone o Street English ([vozCurso]). Sin
/// [fichas] se omiten las fichas de 'ordenar'.
List<TextoHablado> textosHablados(Lesson lesson,
        {bool curso = false, bool fichas = true}) =>
    [
      // Escucha previa y final (fuera de los ejercicios; solo Mi estudio).
      if (!curso)
        for (final f in lesson.frasesNuevas)
          (texto: f, voz: _voz(lesson, null, f, curso)),
      for (final e in lesson.exercises)
        for (final t in !fichas && e['tipo'] == 'ordenar'
            ? [e['respuesta_correcta'].toString()]
            : textosDeEjercicio(e))
          (texto: t, voz: _voz(lesson, e, t, curso)),
    ];

/// Una entrada del manifiesto.
class AudioEntrada {
  final String id;
  /// Texto original, tal como está en la lección.
  final String texto;
  /// [kVozMujer] o [kVozHombre].
  final String voz;
  /// Nombre de la voz en la API.
  final String vozApi;
  /// Lo que se manda a la API (pasa por textoParaVoz: 'I' → 'eye').
  final String textoVoz;

  const AudioEntrada({
    required this.id,
    required this.texto,
    required this.voz,
    required this.vozApi,
    required this.textoVoz,
  });

  factory AudioEntrada.de(String texto, String voz, String idioma) {
    final vozApi = kVocesAudio[idioma]!.nombre(voz);
    return AudioEntrada(
      id: audioId(texto, idioma, vozApi),
      texto: texto,
      voz: voz,
      vozApi: vozApi,
      textoVoz: textoParaVoz(texto, idioma),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'texto': texto,
        'voz': voz,
        'vozApi': vozApi,
        'textoVoz': textoVoz,
      };
}

/// Entradas sin duplicados (mismo texto + voz) de las lecciones de [idioma]:
/// [lessons] de Mi estudio y [curso] de Barber Zone y Street English.
List<AudioEntrada> entradasManifiesto(Iterable<Lesson> lessons, String idioma,
    {Iterable<Lesson> curso = const []}) {
  final vistos = <String>{};
  final out = <AudioEntrada>[];
  void add(Lesson l, bool curso) {
    if (l.idioma != idioma) return;
    for (final t in textosHablados(l, curso: curso)) {
      final e = AudioEntrada.de(t.texto, t.voz, idioma);
      if (vistos.add(e.id)) out.add(e);
    }
  }

  for (final l in lessons) {
    add(l, false);
  }
  for (final l in curso) {
    add(l, true);
  }
  return out;
}

/// JSON del manifiesto de [idioma].
String manifiestoJson(String idioma, List<AudioEntrada> entradas) {
  final v = kVocesAudio[idioma]!;
  return const JsonEncoder.withIndent('  ').convert({
    'idioma': idioma,
    'languageCode': v.codigoApi,
    'speakingRate': kAudiosVelocidad,
    'voces': {kVozMujer: v.mujer, kVozHombre: v.hombre},
    'audios': [for (final e in entradas) e.toJson()],
  });
}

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
/// Solo está activo con una lección de 'Mi estudio', Barber Zone o Street
/// English abierta en un idioma con audios ([abrirLeccion]); la voz sale de
/// esa lección y de [ejercicioActual] (null fuera de los ejercicios).
class AudiosGrabados {
  final Map<String, Map<String, String>> _ids = {};
  Lesson? _leccion;
  bool _curso = false;
  int _turno = 0;

  /// Ejercicio en pantalla (para las líneas de diálogo); null fuera.
  Map<String, dynamic>? ejercicioActual;

  bool get activo => _leccion != null;

  /// Carga el manifiesto de [idioma] (si falla, ese idioma no cambia).
  void cargar(String idioma, String json) {
    try {
      _ids[idioma] = leerManifiesto(json);
    } catch (_) {
      _ids.remove(idioma);
    }
  }

  bool cargado(String idioma) => _ids.containsKey(idioma);

  /// [lab] = la lección es de 'Mi estudio'; [curso] = de Barber Zone o
  /// Street English. Solo entonces, y en un idioma con audios, se usan.
  void abrirLeccion(Lesson lesson, {required bool lab, bool curso = false}) {
    _curso = curso && !lab;
    _leccion = (lab || curso) && kVocesAudio.containsKey(lesson.idioma) ? lesson : null;
    ejercicioActual = null;
  }

  void cerrarLeccion() {
    _leccion = null;
    ejercicioActual = null;
  }

  /// Ruta del asset (`assets/audio/<idioma>/<id>.mp3`) de [texto] con la
  /// voz que toca en la lección abierta, o null si no hay audio.
  String? assetPara(String texto, String idioma) {
    final l = _leccion;
    final ids = _ids[idioma];
    if (l == null || l.idioma != idioma || ids == null) return null;
    final id = ids['${_voz(l, ejercicioActual, texto, _curso)}|$texto'];
    return id == null ? null : '${audiosCarpeta(idioma)}/$id.mp3';
  }

  /// Audios de [lesson], la lección abierta (para precargarlos). Las fichas
  /// de 'ordenar' solo suenan al tocarlas en Mi estudio.
  List<String> assetsDeLeccion(Lesson lesson) {
    final ids = _ids[lesson.idioma];
    if (ids == null) return const [];
    final out = <String>{};
    for (final t in textosHablados(lesson, curso: _curso, fichas: !_curso)) {
      final id = ids['${t.voz}|${t.texto}'];
      if (id != null) out.add('${audiosCarpeta(lesson.idioma)}/$id.mp3');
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
