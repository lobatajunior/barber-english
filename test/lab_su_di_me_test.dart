import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/models/lesson.dart';
import 'package:barber_english/services/language_config.dart';
import 'package:barber_english/services/pronunciation_text.dart';
import 'package:flutter_test/flutter_test.dart';

const _tiposPermitidos = {'pronunciacion', 'ordenar', 'parejas', 'opciones'};

Lesson _porTitulo(String t) => labLessons.firstWhere((l) => l.title == t);

List<String> _tipos(Lesson l) =>
    l.exercises.map((e) => e['tipo'] as String).toList();

/// Igual que en lab_about_me_test.dart: número del primer ejercicio que es
/// el 3º seguido del mismo tipo, o null. Las lecturas del final
/// (`'lectura': true`) no cuentan (excepción aprobada por Junior).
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
  group('Su di me 1 y 2 (Mi estudio · Italiano A1)', () {
    final uno = _porTitulo('Su di me 1');
    final dos = _porTitulo('Su di me 2');

    test('24 y 28 ejercicios', () {
      expect(uno.exercises.length, 24);
      expect(dos.exercises.length, 28);
    });

    test('mismo tipo en cada posición que About me 1 y 2', () {
      expect(_tipos(uno), _tipos(_porTitulo('About me 1')));
      expect(_tipos(dos), _tipos(_porTitulo('About me 2')));
    });

    test('lecturas en las mismas posiciones que About me', () {
      List<int> lecturas(Lesson l) => [
            for (var i = 0; i < l.exercises.length; i++)
              if (l.exercises[i]['lectura'] == true) i + 1
          ];
      expect(lecturas(uno), lecturas(_porTitulo('About me 1')));
      expect(lecturas(dos), lecturas(_porTitulo('About me 2')));
      expect(lecturas(uno), [23, 24]);
      expect(lecturas(dos), [26, 27, 28]);
    });

    test('solo pronunciacion, ordenar, parejas y opciones', () {
      for (final l in [uno, dos]) {
        for (final e in l.exercises) {
          expect(_tiposPermitidos, contains(e['tipo']), reason: l.title);
        }
      }
    });

    test('nunca 3 ejercicios seguidos del mismo tipo (salvo lecturas)', () {
      for (final l in [uno, dos]) {
        expect(_tresSeguidos(l), isNull,
            reason: '${l.title}: 3 seguidos hasta el EJ ${_tresSeguidos(l)}');
      }
    });

    test('los ordenar no llevan puntuación y forman su frase', () {
      for (final l in [uno, dos]) {
        for (final e in l.exercises.where((e) => e['tipo'] == 'ordenar')) {
          final palabras = List<String>.from(e['palabras']);
          final correcta = e['respuesta_correcta'] as String;
          expect(palabras.any((p) => RegExp(r'[,.;:!?¿¡]').hasMatch(p)),
              isFalse,
              reason: correcta);
          expect(RegExp(r'[,.;:!?¿¡]').hasMatch(correcta), isFalse);
          expect((List.of(palabras)..sort()).join(' '),
              (correcta.split(' ')..sort()).join(' '));
        }
      }
    });

    test("idioma 'it', nivel A1 y primeras de Italiano A1", () {
      for (final l in [uno, dos]) {
        expect(l.idioma, 'it', reason: l.title);
        expect(l.level, Level.A1, reason: l.title);
      }
      final a1 = labLessonsFor('it', nivel: Level.A1);
      expect(a1.take(2).map((l) => l.title), ['Su di me 1', 'Su di me 2']);
    });

    test('las lecciones de inglés siguen en inglés', () {
      expect(_porTitulo('About me 1').idioma, 'en');
      expect(labLessonsFor('en', nivel: Level.A2).take(2).map((l) => l.title),
          ['About me 1', 'About me 2']);
    });
  });

  group('configuración de idioma', () {
    test('voz, Web Speech y Whisper por idioma', () {
      expect(languageConfig('it').responsiveVoice, 'Italian Female');
      expect(languageConfig('it').webSpeech, 'it-IT');
      expect(languageConfig('it').whisper, 'it');
      expect(languageConfig('fr').responsiveVoice, 'French Female');
      expect(languageConfig('fr').webSpeech, 'fr-FR');
      expect(languageConfig('pt').responsiveVoice,
          'Brazilian Portuguese Female');
      expect(languageConfig('pt').webSpeech, 'pt-BR');
    });

    test('inglés por defecto y para códigos desconocidos', () {
      expect(kIdiomaPorDefecto, 'en');
      expect(languageConfig('en').responsiveVoice, 'US English Female');
      expect(languageConfig('en').webSpeech, 'en-US');
      expect(languageConfig(null).code, 'en');
      expect(languageConfig('xx').code, 'en');
    });
  });

  group('comparador en italiano', () {
    const objetivo = 'Mi chiamo Junior.';

    test("acepta 'Mi chiamo Junior' sin acento, con acento y con mayúsculas",
        () {
      for (final dicho in [
        'mi chiamo junior',
        'Mi chiamo Junior.',
        'Mì chiamo Junior',
        'Mí chiàmo Júnior!',
        'MI CHIAMO JUNIOR',
      ]) {
        expect(scorePronunciation(dicho, objetivo, idioma: 'it'), 100,
            reason: dicho);
      }
    });

    test('acentos y apóstrofos en el objetivo', () {
      expect(scorePronunciation('perche', 'Perché?', idioma: 'it'), 100);
      expect(scorePronunciation("l'altro", "L'altro", idioma: 'it'), 100);
      expect(scorePronunciation('l altro', "L'altro", idioma: 'it'), 100);
    });

    test('una palabra distinta sigue fallando', () {
      expect(scorePronunciation('Mi chiama Junior', objetivo, idioma: 'it'),
          lessThan(90));
      expect(
          wordDiffs('Mi chiama Junior', objetivo, idioma: 'it')
              .map((d) => d.texto),
          ['escuché "chiama", era "chiamo"']);
    });

    test('números a palabras solo en inglés', () {
      expect(scorePronunciation("I'm 36 years old", "I'm thirty-six years old"),
          100);
      expect(
          scorePronunciation('Ho 36 anni', 'Ho trentasei anni', idioma: 'it'),
          lessThan(90));
    });

    test('las contracciones inglesas no se aplican en italiano', () {
      expect(normalizePronunciation("what's", idioma: 'it'), 'whats');
      expect(normalizePronunciation("what's"), 'what is');
    });
  });
}
