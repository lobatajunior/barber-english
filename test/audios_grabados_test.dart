import 'dart:io';

import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/services/audios_grabados.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final json = File(kManifestAsset).readAsStringSync();
  final ids = leerManifiesto(json);

  AudiosGrabados abierto({bool lab = true, String idioma = 'en'}) =>
      AudiosGrabados()
        ..cargar(json)
        ..abrirLeccion(lab: lab, idioma: idioma);

  group('(a) manifiesto', () {
    test('sin duplicados y todo texto con una voz conocida', () {
      final audios = json;
      final entradas = entradasManifiesto(labLessons);
      expect(ids.length, entradas.length, reason: 'clave voz|texto repetida');
      expect(ids.values.toSet().length, ids.length, reason: 'id repetido');
      for (final k in ids.keys) {
        expect(kVocesApi.keys, contains(k.split('|').first), reason: k);
      }
      expect(audios, contains('"speakingRate": $kAudiosVelocidad'));
    });

    test('al día con las lecciones de inglés de Mi estudio', () {
      final esperado = {
        for (final e in entradasManifiesto(labLessons)) '${e.voz}|${e.texto}': e.id
      };
      expect(ids, esperado,
          reason: 'Regenera el manifiesto (tools/audio/README.md)');
      for (final l in labLessonsFor('en')) {
        for (final t in textosHablados(l)) {
          expect(ids['${t.voz}|${t.texto}'], isNotNull, reason: t.texto);
        }
      }
    });

    test('cada entrada tiene su mp3', () {
      for (final id in ids.values) {
        expect(File('$kAudiosCarpeta/$id.mp3').existsSync(), isTrue, reason: id);
      }
    });

    test('Puck solo en diálogos de un personaje masculino', () {
      const santiago = {
        'tipo': 'dialogo',
        'quien_habla': '¡Tu cliente Santiago! 🏆',
        'respuesta_correcta': "I'm good, thanks.",
      };
      const ana = {
        'tipo': 'dialogo',
        'quien_habla': '¡Tu noche de baile con Ana! 🏆',
        'respuesta_correcta': 'Sure.',
      };
      expect(vozPara(santiago, "I'm good, thanks."), kVozPuck);
      expect(vozPara(ana, 'Sure.'), kVozLeda);
      expect(vozPara(null, "I'm good, thanks."), kVozLeda);
      expect(
          vozPara({...santiago, 'tipo': 'pronunciacion'}, "I'm good, thanks."),
          kVozLeda);
      expect(ids.keys.where((k) => k.startsWith('$kVozPuck|')), isNotEmpty);
    });
  });

  test("(b) la 'I' suelta se manda a la API como 'eye'", () {
    final e = AudioEntrada.de('I', kVozLeda);
    expect(e.texto, 'I');
    expect(e.textoVoz, 'eye');
    expect(json, contains('"texto": "I"'));
    expect(json, contains('"textoVoz": "eye"'));
    // Dentro de una frase no cambia.
    expect(AudioEntrada.de("I'm good, thanks.", kVozLeda).textoVoz,
        "I'm good, thanks.");
  });

  group('(c) mp3 o voz de siempre', () {
    final conAudio = ids.keys.first.split('|').sublist(1).join('|');

    test('con audio en el manifiesto pide el mp3', () {
      final pedidos = <String>[], voz = <String>[];
      abierto().decir(conAudio, 'en',
          mp3: (a, _) => pedidos.add(a), tts: voz.add);
      expect(pedidos, ['$kAudiosCarpeta/${ids.values.first}.mp3']);
      expect(voz, isEmpty);
    });

    test('sin audio cae en la voz de siempre (con textoParaVoz)', () {
      final pedidos = <String>[], voz = <String>[];
      final a = abierto();
      a.decir('Texto que no está en ninguna lección', 'en',
          mp3: (x, _) => pedidos.add(x), tts: voz.add);
      expect(pedidos, isEmpty);
      expect(voz, ['Texto que no está en ninguna lección']);
      expect(AudiosGrabados().assetPara('I', 'en'), isNull,
          reason: 'sin manifiesto cargado');
    });
  });

  group('(d) un fallo de audio no rompe nada', () {
    final texto = ids.keys.first.split('|').sublist(1).join('|');

    test('si el reproductor lanza, suena la voz de siempre', () {
      final voz = <String>[];
      expect(
          () => abierto().decir(texto, 'en',
              mp3: (_, _) => throw Exception('no carga'), tts: voz.add),
          returnsNormally);
      expect(voz, [texto]);
    });

    test('si el audio no carga, una sola vez la voz de siempre', () {
      final voz = <String>[];
      late void Function() fallo;
      abierto().decir(texto, 'en', mp3: (_, f) => fallo = f, tts: voz.add);
      fallo();
      fallo();
      expect(voz, [texto]);
    });

    test('el fallo de un audio ya cortado no suena', () {
      final voz = <String>[];
      final a = abierto();
      late void Function() viejo;
      a.decir(texto, 'en', mp3: (_, f) => viejo = f, tts: voz.add);
      a.decir(texto, 'en', mp3: (_, _) {}, tts: voz.add);
      viejo();
      a.parar();
      expect(voz, isEmpty);
    });

    test('la voz de respaldo que falla tampoco rompe', () {
      late void Function() fallo;
      abierto().decir(texto, 'en',
          mp3: (_, f) => fallo = f, tts: (_) => throw Exception('sin voz'));
      expect(fallo, returnsNormally);
    });

    test('un manifiesto roto deja la voz de siempre', () {
      final a = AudiosGrabados()
        ..cargar('no es json')
        ..abrirLeccion(lab: true, idioma: 'en');
      final voz = <String>[];
      a.decir(texto, 'en', mp3: (_, _) => fail('sin mp3'), tts: voz.add);
      expect(voz, [texto]);
    });
  });

  group('(e) solo Mi estudio en inglés', () {
    final texto = ids.keys.first.split('|').sublist(1).join('|');

    void sinMp3(AudiosGrabados a, String idioma) {
      final voz = <String>[];
      a.decir(texto, idioma, mp3: (_, _) => fail('no debe usar mp3'),
          tts: voz.add);
      expect(voz, [texto]);
    }

    test('Barber Zone y Street English (no lab) no usan los audios', () {
      sinMp3(abierto(lab: false), 'en');
      sinMp3(abierto()..cerrarLeccion(), 'en');
      expect(AudiosGrabados().activo, isFalse);
    });

    test('otros idiomas no usan los audios', () {
      for (final idioma in ['it', 'pt', 'fr', 'de']) {
        sinMp3(abierto(idioma: idioma), idioma);
        expect(entradasManifiesto(labLessonsFor(idioma)), isEmpty);
      }
      // Lección en inglés abierta, pero texto pedido en otro idioma.
      sinMp3(abierto(), 'it');
    });
  });
}
