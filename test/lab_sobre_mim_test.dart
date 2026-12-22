import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/models/lesson.dart';
import 'package:barber_english/services/language_config.dart';
import 'package:barber_english/services/pronunciation_text.dart';
import 'package:flutter_test/flutter_test.dart';

const _tiposPermitidos = {'pronunciacion', 'ordenar', 'parejas', 'opciones'};

Lesson _porTitulo(String t) => labLessons.firstWhere((l) => l.title == t);

List<String> _tipos(Lesson l) =>
    l.exercises.map((e) => e['tipo'] as String).toList();

List<int> _lecturas(Lesson l) => [
      for (var i = 0; i < l.exercises.length; i++)
        if (l.exercises[i]['lectura'] == true) i + 1
    ];

/// Igual que en lab_su_di_me_test.dart: número del primer ejercicio que es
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
  group('Sobre mim 1 y 2 (Mi estudio · Portugués A1)', () {
    final uno = _porTitulo('Sobre mim 1');
    final dos = _porTitulo('Sobre mim 2');

    test('24 y 28 ejercicios', () {
      expect(uno.exercises.length, 24);
      expect(dos.exercises.length, 28);
    });

    test('mismo tipo en cada posición que Su di me 1 y 2', () {
      expect(_tipos(uno), _tipos(_porTitulo('Su di me 1')));
      expect(_tipos(dos), _tipos(_porTitulo('Su di me 2')));
    });

    test('lecturas en las mismas posiciones que Su di me', () {
      expect(_lecturas(uno), _lecturas(_porTitulo('Su di me 1')));
      expect(_lecturas(dos), _lecturas(_porTitulo('Su di me 2')));
      expect(_lecturas(uno), [23, 24]);
      expect(_lecturas(dos), [26, 27, 28]);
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
      final signos = RegExp(r'[,.;:!?¿¡]');
      for (final l in [uno, dos]) {
        for (final e in l.exercises.where((e) => e['tipo'] == 'ordenar')) {
          final palabras = List<String>.from(e['palabras']);
          final correcta = e['respuesta_correcta'] as String;
          expect(palabras.any(signos.hasMatch), isFalse, reason: correcta);
          expect(signos.hasMatch(correcta), isFalse);
          expect((List.of(palabras)..sort()).join(' '),
              (correcta.split(' ')..sort()).join(' '));
        }
      }
    });

    test('preguntas de opciones en español, opciones en portugués', () {
      final ex15 = uno.exercises[14];
      expect(ex15['tipo'], 'opciones');
      expect(ex15['pregunta'], '¿Cómo se dice "Vivo en Barcelona"?');
      expect(ex15['respuesta_correcta'], 'Moro em Barcelona');
      expect(ex15['opciones'], contains('Moro em Barcelona'));
    });

    test("idioma 'pt', nivel A1 y primeras de Portugués A1", () {
      for (final l in [uno, dos]) {
        expect(l.idioma, 'pt', reason: l.title);
        expect(l.level, Level.A1, reason: l.title);
      }
      final a1 = labLessonsFor('pt', nivel: Level.A1);
      expect(a1.take(2).map((l) => l.title), ['Sobre mim 1', 'Sobre mim 2']);
    });

    test('inglés, italiano y francés no cambian de sitio', () {
      expect(labLessonsFor('en', nivel: Level.A2).take(2).map((l) => l.title),
          ['About me 1', 'About me 2']);
      expect(labLessonsFor('it', nivel: Level.A1).take(2).map((l) => l.title),
          ['Su di me 1', 'Su di me 2']);
      expect(labLessonsFor('fr', nivel: Level.A1).take(2).map((l) => l.title),
          ['À propos de moi 1', 'À propos de moi 2']);
    });
  });

  group('configuración de portugués de Brasil', () {
    test('Brazilian Portuguese Female, pt-BR (no pt-PT) y Whisper pt', () {
      final pt = languageConfig('pt');
      expect(pt.responsiveVoice, 'Brazilian Portuguese Female');
      expect(pt.webSpeech, 'pt-BR');
      expect(pt.googleTts, 'pt-BR');
      expect(pt.whisper, 'pt');
      expect(pt.numerosAPalabras, isFalse);
    });
  });

  group('comparador en portugués', () {
    double score(String dicho, String objetivo) =>
        scorePronunciation(dicho, objetivo, idioma: 'pt');

    test('acepta Meu nome é Junior con y sin acento y con mayúsculas', () {
      for (final dicho in [
        'Meu nome é Junior',
        'Meu nome e Junior',
        'meu nome e junior',
        'MEU NOME É JUNIOR!',
      ]) {
        expect(score(dicho, 'Meu nome é Junior.'), 100, reason: dicho);
      }
    });

    test('acepta Amo dançar salsa e bachata con y sin cedilla', () {
      for (final dicho in [
        'Amo dançar salsa e bachata',
        'Amo dancar salsa e bachata',
        'amo DANÇAR salsa e bachata.',
      ]) {
        expect(score(dicho, 'Amo dançar salsa e bachata.'), 100,
            reason: dicho);
      }
    });

    test('ignora á à â ã é ê í ó ô õ ú ç', () {
      expect(normalizePronunciation('á à â ã é ê í ó ô õ ú ç', idioma: 'pt'),
          'a a a a e e i o o o u c');
      expect(score('voce', 'Você'), 100);
    });

    test('una palabra distinta sigue fallando', () {
      expect(score('Converso com Deuses', 'Converso com Deus.'), lessThan(90));
    });

    test('números a palabras solo en inglés', () {
      expect(score('Tenho 36 anos', 'Tenho trinta e seis anos'), lessThan(90));
      expect(scorePronunciation("I'm 36 years old", "I'm thirty-six years old"),
          100);
    });
  });
}
