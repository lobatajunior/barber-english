import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/models/lesson.dart';
import 'package:barber_english/services/pronunciation_text.dart';
import 'package:flutter_test/flutter_test.dart';

const _tiposPermitidos = {'pronunciacion', 'ordenar', 'parejas', 'opciones'};

Lesson _porTitulo(String t) => labLessons.firstWhere((l) => l.title == t);

/// Número de ejercicio (desde 1) del primero que es el 3º seguido del mismo
/// tipo, o null si no hay ninguno. Excepción aprobada por Junior: las
/// pronunciaciones de lectura del final (`'lectura': true`) no cuentan.
int? _tresSeguidos(Lesson l) {
  final tipos = l.exercises
      .where((e) => e['lectura'] != true)
      .map((e) => e['tipo'] as String)
      .toList();
  for (var i = 2; i < tipos.length; i++) {
    if (tipos[i] == tipos[i - 1] && tipos[i] == tipos[i - 2]) return i + 1;
  }
  return null;
}

void main() {
  group('About me 1 y 2 (Mi estudio)', () {
    final uno = _porTitulo('About me 1');
    final dos = _porTitulo('About me 2');

    test('24 y 28 ejercicios', () {
      expect(uno.exercises.length, 24);
      expect(dos.exercises.length, 28);
    });

    test('solo pronunciacion, ordenar, parejas y opciones', () {
      for (final l in [uno, dos]) {
        for (final e in l.exercises) {
          expect(_tiposPermitidos, contains(e['tipo']), reason: l.title);
        }
      }
    });

    test('nunca 3 ejercicios seguidos del mismo tipo', () {
      for (final l in [uno, dos]) {
        expect(_tresSeguidos(l), isNull,
            reason: '${l.title}: 3 seguidos del mismo tipo hasta el EJ '
                '${_tresSeguidos(l)}');
      }
    });

    test('son las dos primeras del Nivel A2 de Inglés', () {
      final a2 = labLessonsFor('en', nivel: Level.A2);
      expect(a2.take(2).map((l) => l.title), ['About me 1', 'About me 2']);
    });

    test('los ordenar no llevan comas y forman la respuesta', () {
      for (final l in [uno, dos]) {
        for (final e in l.exercises.where((e) => e['tipo'] == 'ordenar')) {
          final palabras = List<String>.from(e['palabras']);
          expect(palabras.any((p) => p.contains(',')), isFalse);
          expect((List.of(palabras)..sort()).join(' '),
              (e['respuesta_correcta'].split(' ')..sort()).join(' '));
        }
      }
    });
  });

  group("comparación de 'thirty-six'", () {
    const objetivo = "I'm thirty-six years old.";
    test('Whisper puede devolver dígitos, guion o espacio', () {
      for (final dicho in [
        "I'm thirty-six years old.",
        "I'm thirty six years old.",
        "I'm 36 years old.",
        'I am 36 years old',
      ]) {
        expect(scorePronunciation(dicho, objetivo), 100, reason: dicho);
      }
    });

    test('un número distinto sigue fallando esa palabra', () {
      expect(scorePronunciation("I'm 35 years old.", objetivo), lessThan(90));
      expect(wordDiffs("I'm 35 years old.", objetivo).map((d) => d.texto),
          ['escuché "five", era "six"']);
    });
  });
}
