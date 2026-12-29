import 'dart:convert';
import 'dart:io';

import 'package:barber_english/data/lecciones_curso.dart';
import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/models/lesson.dart';
import 'package:barber_english/services/audios_grabados.dart';
import 'package:barber_english/services/language_config.dart';
import 'package:flutter_test/flutter_test.dart';

const _idiomas = ['en', 'it', 'fr', 'pt', 'de'];

/// Lecciones de presentación y rutina: voz de hombre.
const _titulosHombre = {
  'About me 1', 'About me 2', 'My routine 1', 'My routine 2',
  'Su di me 1', 'Su di me 2', 'La mia routine 1', 'La mia routine 2',
  'À propos de moi 1', 'À propos de moi 2', 'Ma routine 1', 'Ma routine 2',
  'Sobre mim 1', 'Sobre mim 2', 'Minha rotina 1', 'Minha rotina 2',
  'Über mich 1', 'Über mich 2', 'Meine Routine 1', 'Meine Routine 2',
};

void main() {
  final json = {
    for (final i in _idiomas) i: File(manifestAsset(i)).readAsStringSync()
  };
  final ids = {for (final i in _idiomas) i: leerManifiesto(json[i]!)};

  Lesson leccion(String idioma, {String voz = ''}) =>
      labLessonsFor(idioma).firstWhere((l) => l.voz == voz);

  AudiosGrabados abierto(Lesson l, {bool lab = true}) => AudiosGrabados()
    ..cargar(l.idioma, json[l.idioma]!)
    ..abrirLeccion(l, lab: lab);

  /// Un texto hablado de [l] con audio, y su asset.
  ({String texto, String asset}) unTexto(Lesson l) {
    final t = textosHablados(l)
        .firstWhere((t) => ids[l.idioma]!.containsKey('${t.voz}|${t.texto}'));
    final id = ids[l.idioma]!['${t.voz}|${t.texto}']!;
    return (texto: t.texto, asset: '${audiosCarpeta(l.idioma)}/$id.mp3');
  }

  group('(a) manifiestos', () {
    for (final idioma in _idiomas) {
      test('$idioma: sin duplicados, toda entrada con voz y su mp3', () {
        final m = ids[idioma]!;
        final audios = (jsonDecode(json[idioma]!) as Map)['audios'] as List;
        expect(m, isNotEmpty);
        expect(m.length, audios.length, reason: 'clave voz|texto repetida');
        expect(m.values.toSet().length, m.length, reason: 'id repetido');
        for (final k in m.keys) {
          expect([kVozMujer, kVozHombre], contains(k.split('|').first),
              reason: k);
        }
        for (final id in m.values) {
          expect(File('${audiosCarpeta(idioma)}/$id.mp3').existsSync(), isTrue,
              reason: '$idioma/$id');
        }
        expect(json[idioma], contains('"speakingRate": $kAudiosVelocidad'));
        expect(json[idioma],
            contains('"languageCode": "${kVocesAudio[idioma]!.codigoApi}"'));
      });

      // Solo avisa: una lección nueva se puede publicar sin sus audios (suena
      // la voz de siempre).
      test('$idioma: aviso de textos sin audio', () {
        final m = ids[idioma]!;
        final entradas =
            entradasManifiesto(labLessons, idioma, curso: leccionesCurso);
        final esperado = {for (final e in entradas) e.id};
        final faltan = [
          for (final e in entradas)
            if (m['${e.voz}|${e.texto}'] != e.id) '[${e.voz}] ${e.texto}'
        ];
        final sobran = m.values.where((id) => !esperado.contains(id)).length;
        if (faltan.isNotEmpty || sobran > 0) {
          // ignore: avoid_print
          print('AVISO $idioma: ${faltan.length} textos sin audio y $sobran '
              'audios sin usar (tools/audio/README.md)'
              '${faltan.map((t) => '\n  $t').join()}');
        }
      });
    }

    test('portugués de Brasil, nunca pt-PT', () {
      expect(kVocesAudio['pt']!.codigoApi, 'pt-BR');
      expect(json['pt'], isNot(contains('pt-PT')));
    });

    test('sin mp3 huérfanos', () {
      for (final idioma in _idiomas) {
        final usados = ids[idioma]!.values.map((id) => '$id.mp3').toSet();
        final archivos = Directory(audiosCarpeta(idioma))
            .listSync()
            .map((f) => f.uri.pathSegments.last)
            .where((f) => f.endsWith('.mp3'));
        expect(archivos.where((f) => !usados.contains(f)), isEmpty,
            reason: idioma);
      }
    });
  });

  group('(b) voz por lección', () {
    test("las 20 lecciones de presentación y rutina llevan voz 'hombre'", () {
      final hombre = labLessons.where((l) => l.voz == kVozHombre);
      expect(hombre.map((l) => l.title).toSet(), _titulosHombre);
      for (final l
          in labLessons.where((l) => !_titulosHombre.contains(l.title))) {
        expect(l.voz, '', reason: l.title);
      }
    });

    test("lección 'hombre': todos sus textos con la voz de hombre", () {
      for (final l in labLessons.where((l) => l.voz == kVozHombre)) {
        final m = ids[l.idioma]!;
        for (final t in textosHablados(l)) {
          expect(t.voz, kVozHombre, reason: '${l.title}: ${t.texto}');
        }
        // La escucha previa también.
        final a = abierto(l);
        for (final f in l.frasesNuevas) {
          final id = m['$kVozHombre|$f'];
          if (id == null) continue; // sin audio aún: solo es un aviso
          expect(
              a.assetPara(f, l.idioma), '${audiosCarpeta(l.idioma)}/$id.mp3');
        }
      }
    });

    test('las demás: mujer, y hombre solo en la línea de un personaje masculino',
        () {
      for (final l in labLessons.where((l) => l.voz != kVozHombre)) {
        for (final e in l.exercises) {
          for (final t in textosDeEjercicio(e)) {
            final linea = e['tipo'] == 'dialogo' &&
                e['respuesta_correcta'] == t &&
                e['quien_habla'].toString().contains('Santiago');
            expect(vozPara(l.voz, e, t), linea ? kVozHombre : kVozMujer,
                reason: '${l.title}: $t');
          }
        }
      }
    });

    test('reglas de personajes', () {
      Map<String, dynamic> dialogo(String quien) => {
            'tipo': 'dialogo',
            'quien_habla': quien,
            'respuesta_correcta': 'Sure.',
          };
      expect(vozPara('', dialogo('¡Tu cliente Santiago! 🏆'), 'Sure.'),
          kVozHombre);
      expect(
          vozPara('', dialogo('¡Tus planes con Ana! 🏆'), 'Sure.'), kVozMujer);
      expect(vozPara('', dialogo('Tú le dices'), 'Sure.'), kVozMujer);
      expect(vozPara(kVozHombre, dialogo('¡Tus planes con Ana! 🏆'), 'Sure.'),
          kVozMujer);
      expect(vozPara(kVozHombre, dialogo('Tú le dices'), 'Sure.'), kVozHombre);
      expect(vozPara(kVozHombre, null, 'Sure.'), kVozHombre);
      expect(vozPara('', null, 'Sure.'), kVozMujer);
      // Solo la línea del personaje; otro texto del ejercicio, no.
      expect(vozPara('', dialogo('¡Tu cliente Santiago! 🏆'), 'Welcome.'),
          kVozMujer);
    });

    test('un mismo texto puede tener audio de mujer y de hombre', () {
      final m = ids['en']!;
      final ambos = m.keys
          .where((k) => k.startsWith('$kVozHombre|'))
          .map((k) => k.substring(kVozHombre.length + 1))
          .where((t) => m.containsKey('$kVozMujer|$t'));
      expect(ambos, isNotEmpty);
      final t = ambos.first;
      expect(m['$kVozHombre|$t'], isNot(m['$kVozMujer|$t']));
    });

    test('voces de cada idioma (Chirp 3 HD)', () {
      expect(kVocesAudio['en']!.mujer, 'en-US-Chirp3-HD-Leda');
      expect(kVocesAudio['en']!.hombre, 'en-US-Chirp3-HD-Puck');
      expect(kVocesAudio['it']!.mujer, 'it-IT-Chirp3-HD-Aoede');
      expect(kVocesAudio['it']!.hombre, 'it-IT-Chirp3-HD-Charon');
      expect(kVocesAudio['fr']!.mujer, 'fr-FR-Chirp3-HD-Leda');
      expect(kVocesAudio['fr']!.hombre, 'fr-FR-Chirp3-HD-Charon');
      expect(kVocesAudio['pt']!.mujer, 'pt-BR-Chirp3-HD-Kore');
      expect(kVocesAudio['pt']!.hombre, 'pt-BR-Chirp3-HD-Fenrir');
      expect(kVocesAudio['de']!.mujer, 'de-DE-Chirp3-HD-Aoede');
      expect(kVocesAudio['de']!.hombre, 'de-DE-Chirp3-HD-Charon');
    });
  });

  test("la 'I' suelta se manda a la API como 'eye' (solo inglés)", () {
    final e = AudioEntrada.de('I', kVozHombre, 'en');
    expect(e.texto, 'I');
    expect(e.textoVoz, 'eye');
    expect(json['en'], contains('"texto": "I"'));
    expect(json['en'], contains('"textoVoz": "eye"'));
    expect(AudioEntrada.de("I'm good, thanks.", kVozMujer, 'en').textoVoz,
        "I'm good, thanks.");
    expect(AudioEntrada.de('I', kVozHombre, 'it').textoVoz, 'I');
  });

  group('(c) mp3 o voz de siempre', () {
    for (final idioma in _idiomas) {
      test('$idioma: con audio en el manifiesto pide el mp3', () {
        final l = leccion(idioma, voz: kVozHombre);
        final t = unTexto(l);
        final pedidos = <String>[], voz = <String>[];
        abierto(l).decir(t.texto, idioma,
            mp3: (a, _) => pedidos.add(a), tts: voz.add);
        expect(pedidos, [t.asset]);
        expect(voz, isEmpty);
      });
    }

    test('sin audio cae en la voz de siempre (con textoParaVoz)', () {
      final pedidos = <String>[], voz = <String>[];
      abierto(leccion('it', voz: kVozHombre)).decir(
          'Testo che non è in nessuna lezione', 'it',
          mp3: (x, _) => pedidos.add(x), tts: voz.add);
      expect(pedidos, isEmpty);
      expect(voz, ['Testo che non è in nessuna lezione']);
      final sinManifiesto = AudiosGrabados()
        ..abrirLeccion(leccion('en'), lab: true);
      expect(sinManifiesto.assetPara(unTexto(leccion('en')).texto, 'en'),
          isNull);
    });

    test('la voz sale de la lección abierta', () {
      // Texto con audio de mujer (lección normal) y de hombre (About me).
      final m = ids['en']!;
      final hombre = labLessonsFor('en').firstWhere((l) =>
          l.voz == kVozHombre &&
          textosHablados(l)
              .any((t) => m.containsKey('$kVozMujer|${t.texto}')));
      final texto = textosHablados(hombre)
          .map((t) => t.texto)
          .firstWhere((t) => m.containsKey('$kVozMujer|$t'));
      final normal = labLessonsFor('en').firstWhere((l) =>
          l.voz != kVozHombre &&
          textosHablados(l).any((t) => t.texto == texto));
      final a = AudiosGrabados()..cargar('en', json['en']!);
      a.abrirLeccion(hombre, lab: true);
      expect(a.assetPara(texto, 'en'), contains(m['$kVozHombre|$texto']!));
      a.abrirLeccion(normal, lab: true);
      expect(a.assetPara(texto, 'en'), contains(m['$kVozMujer|$texto']!));
    });
  });

  group('(d) un fallo de audio no rompe nada', () {
    late Lesson l;
    late String texto;
    setUp(() {
      l = leccion('fr', voz: kVozHombre);
      texto = unTexto(l).texto;
    });

    test('si el reproductor lanza, suena la voz de siempre', () {
      final voz = <String>[];
      expect(
          () => abierto(l).decir(texto, 'fr',
              mp3: (_, _) => throw Exception('no carga'), tts: voz.add),
          returnsNormally);
      expect(voz, [texto]);
    });

    test('si el audio no carga, una sola vez la voz de siempre', () {
      final voz = <String>[];
      late void Function() fallo;
      abierto(l).decir(texto, 'fr', mp3: (_, f) => fallo = f, tts: voz.add);
      fallo();
      fallo();
      expect(voz, [texto]);
    });

    test('el fallo de un audio ya cortado no suena', () {
      final voz = <String>[];
      final a = abierto(l);
      late void Function() viejo;
      a.decir(texto, 'fr', mp3: (_, f) => viejo = f, tts: voz.add);
      a.decir(texto, 'fr', mp3: (_, _) {}, tts: voz.add);
      viejo();
      a.parar();
      expect(voz, isEmpty);
    });

    test('la voz de respaldo que falla tampoco rompe', () {
      late void Function() fallo;
      abierto(l).decir(texto, 'fr',
          mp3: (_, f) => fallo = f, tts: (_) => throw Exception('sin voz'));
      expect(fallo, returnsNormally);
    });

    test('un manifiesto roto deja la voz de siempre', () {
      final a = AudiosGrabados()
        ..cargar('fr', 'no es json')
        ..abrirLeccion(l, lab: true);
      final voz = <String>[];
      a.decir(texto, 'fr', mp3: (_, _) => fail('sin mp3'), tts: voz.add);
      expect(voz, [texto]);
    });
  });

  group('(e) Barber Zone y Street English', () {
    AudiosGrabados curso(Lesson l) => AudiosGrabados()
      ..cargar('en', json['en']!)
      ..abrirLeccion(l, lab: false, curso: true);

    test('secciones que usan los audios', () {
      expect(kSeccionesCurso,
          {'barber_zone', 'street_english', 'street_english_vocab'});
      expect(leccionesCurso.every((l) => l.idioma == 'en' && l.voz == ''), isTrue);
    });

    test('el manifiesto de inglés incluye sus textos con la voz que toca', () {
      final hablados = [
        for (final l in leccionesCurso) ...textosHablados(l, curso: true)
      ];
      final con =
          hablados.where((t) => ids['en']!.containsKey('${t.voz}|${t.texto}'));
      // Los que falten salen en el aviso; aquí, que la gran mayoría esté.
      expect(con.length, greaterThan(hablados.length * 0.5));
    });

    test('con audio pide el mp3, con la voz de cada ejercicio', () {
      for (final l in leccionesCurso) {
        final a = curso(l);
        for (final e in l.exercises) {
          a.ejercicioActual = e;
          for (final t in textosDeEjercicio(e)) {
            final id = ids['en']!['${vozCurso(e, t)}|$t'];
            if (id == null) continue;
            final pedidos = <String>[];
            a.decir(t, 'en',
                mp3: (x, _) => pedidos.add(x),
                tts: (_) => fail('no debe usar la voz de siempre'));
            expect(pedidos, ['assets/audio/en/$id.mp3'], reason: t);
          }
        }
      }
    });

    test('sin audio, o si falla, la voz de siempre', () {
      final l = leccionesCurso.first;
      final voz = <String>[];
      final a = curso(l)..ejercicioActual = l.exercises.first;
      a.decir('Not in any lesson', 'en',
          mp3: (_, _) => fail('sin mp3'), tts: voz.add);
      expect(voz, ['Not in any lesson']);
      final t = textosDeEjercicio(l.exercises.first)
          .firstWhere((t) => a.assetPara(t, 'en') != null);
      expect(
          () => a.decir(t, 'en',
              mp3: (_, _) => throw Exception('no carga'), tts: voz.add),
          returnsNormally);
      expect(voz.last, textoParaVoz(t, 'en'));
    });

    test('voz: Puck salvo la frase de un personaje femenino', () {
      Map<String, dynamic> e(String tipo, String quien,
              {String instruccion = 'Pronuncia la frase', String contexto = ''}) =>
          {
            'tipo': tipo,
            'quien_habla': quien,
            'instruccion': instruccion,
            'contexto_es': contexto,
            'respuesta_correcta': 'Yes, please.',
          };
      String v(Map<String, dynamic>? e, [String t = 'Yes, please.']) =>
          vozCurso(e, t);
      expect(v(null), kVozHombre);
      expect(v(e('pronunciacion', 'Tú dices')), kVozHombre);
      expect(v(e('pronunciacion', 'El cliente dice')), kVozHombre);
      expect(v(e('pronunciacion', 'Practica')), kVozHombre);
      expect(v(e('dialogo', '¡Tu cliente Santiago! 🏆')), kVozHombre);
      expect(v(e('pronunciacion', 'La madre dice')), kVozMujer);
      expect(v(e('completar', 'La mamá dice')), kVozMujer);
      expect(v(e('dialogo', '¡Tus planes con Ana! 🏆')), kVozMujer);
      // Habla el barbero, aunque sea a la mamá; o hablan los dos.
      expect(v(e('completar', 'Tú le dices a la mamá')), kVozHombre);
      expect(v(e('pronunciacion', 'Tú le preguntas y la mamá responde')),
          kVozHombre);
      expect(
          v(e('dialogo', '¡Tu primer cliente niño! 🏆',
              instruccion: 'La madre llega con su hijo — ¿qué le respondes?')),
          kVozHombre);
      // Opciones y diálogo: solo la respuesta correcta es de la mamá.
      for (final x in [
        e('opciones', 'Practica', instruccion: 'Elige la respuesta de la mamá'),
        e('opciones', 'Practica', contexto: 'La madre quiere algo moderno'),
        e('dialogo', '¡Tu cliente niño y su mamá! 🏆',
            instruccion: 'El barbero termina — ¿qué responde la mamá?'),
      ]) {
        expect(v(x), kVozMujer);
        expect(v(x, 'Do not move.'), kVozHombre);
      }
    });

    test('voz de mujer solo en las lecciones con la madre', () {
      final con = {
        for (final l in leccionesCurso)
          if (textosHablados(l, curso: true).any((t) => t.voz == kVozMujer))
            l.title
      };
      expect(con.length, 3, reason: '$con');
    });

    test('un texto de Mi estudio con Leda suena con Puck en el curso', () {
      final m = ids['en']!;
      final mujerLab = {
        for (final l in labLessonsFor('en'))
          for (final t in textosHablados(l))
            if (t.voz == kVozMujer) t.texto
      };
      final comunes = {
        for (final l in leccionesCurso)
          for (final t in textosHablados(l, curso: true))
            if (t.voz == kVozHombre && mujerLab.contains(t.texto)) t.texto
      };
      expect(comunes, isNotEmpty);
      for (final t in comunes) {
        expect(m, contains('$kVozMujer|$t'));
        expect(m, contains('$kVozHombre|$t'));
      }
    });

    test('la precarga del curso no incluye las fichas de ordenar', () {
      final l = leccionesCurso.firstWhere(
          (l) => l.exercises.any((e) => e['tipo'] == 'ordenar'));
      final sin = textosHablados(l, curso: true, fichas: false);
      expect(sin.length, lessThan(textosHablados(l, curso: true).length));
      final a = curso(l);
      expect(a.assetsDeLeccion(l), isNotEmpty);
      expect(a.assetsDeLeccion(l).length,
          lessThanOrEqualTo(sin.map((t) => '${t.voz}|${t.texto}').toSet().length));
    });

    void sinMp3(AudiosGrabados a, String texto, String idioma) {
      final voz = <String>[];
      a.decir(texto, idioma,
          mp3: (_, _) => fail('no debe usar mp3'), tts: voz.add);
      expect(voz, [texto]);
    }

    test('fuera de esas secciones (repaso de Práctica), sin audios', () {
      final texto = unTexto(leccion('en')).texto;
      final a = AudiosGrabados()
        ..cargar('en', json['en']!)
        ..abrirLeccion(leccionesCurso.first, lab: false);
      expect(a.activo, isFalse);
      sinMp3(a, texto, 'en');
      sinMp3(abierto(leccion('en'))..cerrarLeccion(), texto, 'en');
      sinMp3(curso(leccionesCurso.first)..cerrarLeccion(), texto, 'en');
    });

    test('texto pedido en otro idioma que el de la lección', () {
      final l = leccion('de', voz: kVozHombre);
      sinMp3(abierto(l), unTexto(l).texto, 'en');
    });
  });
}
