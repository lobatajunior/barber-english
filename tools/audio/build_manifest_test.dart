// Inventario de los textos hablados de las lecciones de INGLÉS de
// 'Mi estudio' → assets/audio/manifest_en.json.
//
//   flutter test tools/audio/build_manifest_test.dart
//
// (Se ejecuta con `flutter test` porque los datos de las lecciones importan
// Flutter.) Las reglas (qué suena y con qué voz) están en
// lib/services/audios_grabados.dart.

import 'dart:io';

import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/services/audios_grabados.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('genera assets/audio/manifest_en.json', () {
    final entradas = entradasManifiesto(labLessons);
    File(kManifestAsset).writeAsStringSync('${manifiestoJson(entradas)}\n');
    final puck = entradas.where((e) => e.voz == kVozPuck).length;
    final chars = entradas.fold<int>(0, (n, e) => n + e.textoVoz.length);
    // ignore: avoid_print
    print('Manifiesto: ${entradas.length} audios '
        '(${entradas.length - puck} leda, $puck puck), $chars caracteres');
    expect(entradas, isNotEmpty);
  });
}
