// Inventario de los textos hablados de las lecciones de 'Mi estudio',
// Barber Zone y Street English →
// assets/audio/manifest_<idioma>.json (en, it, fr, pt, de).
//
//   flutter test tools/audio/build_manifest_test.dart                 todos
//   flutter test tools/audio/build_manifest_test.dart --dart-define=IDIOMA=it
//
// (Se ejecuta con `flutter test` porque los datos de las lecciones importan
// Flutter.) Las reglas (qué suena y con qué voz) están en
// lib/services/audios_grabados.dart.

import 'dart:io';

import 'package:barber_english/data/lecciones_curso.dart';
import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/services/audios_grabados.dart';
import 'package:flutter_test/flutter_test.dart';

const _idioma = String.fromEnvironment('IDIOMA');

void main() {
  final idiomas = _idioma.isEmpty ? kVocesAudio.keys.toList() : [_idioma];
  for (final idioma in idiomas) {
    test('genera ${manifestAsset(idioma)}', () {
      expect(kVocesAudio, contains(idioma), reason: 'idioma sin voces');
      final entradas = entradasManifiesto(labLessons, idioma, curso: leccionesCurso);
      File(manifestAsset(idioma))
          .writeAsStringSync('${manifiestoJson(idioma, entradas)}\n');
      final hombre = entradas.where((e) => e.voz == kVozHombre).length;
      final chars = entradas.fold<int>(0, (n, e) => n + e.textoVoz.length);
      // ignore: avoid_print
      print('$idioma: ${entradas.length} audios (${entradas.length - hombre} '
          'mujer, $hombre hombre), $chars caracteres');
      expect(entradas, isNotEmpty);
    });
  }
}
