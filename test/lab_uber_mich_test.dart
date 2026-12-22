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
  group('Über mich 1 y 2 (Mi estudio · Alemán A1)', () {
    final uno = _porTitulo('Über mich 1');
    final dos = _porTitulo('Über mich 2');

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

    test('los ordenar no llevan comas, puntos ni signos y forman su frase', () {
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

    test('preguntas de opciones en español, opciones en alemán', () {
      final ex15 = uno.exercises[14];
      expect(ex15['tipo'], 'opciones');
      expect(ex15['pregunta'], '¿Cómo se dice "Vivo en Barcelona"?');
      expect(ex15['respuesta_correcta'], 'Ich wohne in Barcelona');
      expect(ex15['opciones'], contains('Ich wohne in Barcelona'));
    });

    test("idioma 'de', nivel A1 y primeras de Alemán A1", () {
      for (final l in [uno, dos]) {
        expect(l.idioma, 'de', reason: l.title);
        expect(l.level, Level.A1, reason: l.title);
      }
      final a1 = labLessonsFor('de', nivel: Level.A1);
      expect(a1.take(2).map((l) => l.title), ['Über mich 1', 'Über mich 2']);
    });

    test('existe la tarjeta Alemán con A1, A2, B1 y B2; solo A1 con lecciones',
        () {
      final de = labIdiomas.firstWhere((i) => i.code == 'de');
      expect(de.nombre, 'Alemán');
      expect(de.bandera, '🇩🇪');
      expect(de.niveles, [Level.A1, Level.A2, Level.B1, Level.B2]);
      expect(labIdiomas.last.code, 'de', reason: 'quinto idioma');
      for (final nivel in [Level.A2, Level.B1, Level.B2]) {
        expect(labLessonsFor('de', nivel: nivel), isEmpty, reason: '$nivel');
      }
    });

    test('los otros idiomas no cambian de sitio', () {
      expect(labLessonsFor('en', nivel: Level.A2).take(2).map((l) => l.title),
          ['About me 1', 'About me 2']);
      expect(labLessonsFor('it', nivel: Level.A1).take(2).map((l) => l.title),
          ['Su di me 1', 'Su di me 2']);
      expect(labLessonsFor('fr', nivel: Level.A1).take(2).map((l) => l.title),
          ['À propos de moi 1', 'À propos de moi 2']);
      expect(labLessonsFor('pt', nivel: Level.A1).take(2).map((l) => l.title),
          ['Sobre mim 1', 'Sobre mim 2']);
    });
  });

  group('configuración de alemán', () {
    test('Deutsch Female, de-DE y Whisper de', () {
      final de = languageConfig('de');
      expect(de.responsiveVoice, 'Deutsch Female');
      expect(de.webSpeech, 'de-DE');
      expect(de.googleTts, 'de');
      expect(de.whisper, 'de');
    });
  });

  group('comparador en alemán', () {
    double score(String dicho, String objetivo) =>
        scorePronunciation(dicho, objetivo, idioma: 'de');

    test('acepta Ich heiße Junior con ß, con ss y con mayúsculas', () {
      for (final dicho in [
        'Ich heiße Junior',
        'Ich heisse Junior',
        'ich heisse junior.',
        'ICH HEISSE JUNIOR',
        'ICH HEIẞE JUNIOR',
      ]) {
        expect(score(dicho, 'Ich heiße Junior.'), 100, reason: dicho);
      }
    });

    test('acepta Ich liebe gutes Essen ... Lächeln con y sin ä', () {
      const objetivo = 'Ich liebe gutes Essen und teile gern ein Lächeln.';
      for (final dicho in [
        'Ich liebe gutes Essen und teile gern ein Lächeln',
        'ich liebe gutes essen und teile gern ein lacheln',
      ]) {
        expect(score(dicho, objetivo), 100, reason: dicho);
      }
    });

    test('ö y ü: con y sin diéresis', () {
      expect(score('Ich mochte mich verbessern', 'Ich möchte mich verbessern'),
          100);
      expect(score('uber mich', 'Über mich'), 100);
      expect(score('meinen Korper', 'meinen Körper'), 100);
    });

    test('"36" y "sechsunddreißig" puntúan igual en alemán', () {
      const objetivo = 'Ich bin sechsunddreißig Jahre alt.';
      final esperado = score('Ich bin sechsunddreißig Jahre alt', objetivo);
      expect(esperado, 100);
      for (final dicho in [
        'Ich bin 36 Jahre alt',
        'Ich bin sechs und dreißig Jahre alt',
        'Ich bin sechsunddreissig Jahre alt',
        'ich bin sechs und dreissig jahre alt.',
      ]) {
        expect(score(dicho, objetivo), esperado, reason: dicho);
      }
      // Un número distinto sigue fallando.
      expect(score('Ich bin 35 Jahre alt', objetivo), lessThan(90));
    });

    test('números alemanes de 0 a 99', () {
      for (final (cifra, palabra) in [
        ('0', 'null'),
        ('1', 'eins'),
        ('12', 'zwölf'),
        ('17', 'siebzehn'),
        ('20', 'zwanzig'),
        ('21', 'einundzwanzig'),
        ('36', 'sechsunddreißig'),
        ('99', 'neunundneunzig'),
      ]) {
        expect(score(cifra, palabra), 100, reason: cifra);
      }
    });

    test('"36" no cambia nada en los otros idiomas', () {
      // Inglés: sigue siendo thirty six.
      expect(scorePronunciation("I'm 36 years old", "I'm thirty-six years old"),
          100);
      expect(
          scorePronunciation('Ich bin 36 Jahre alt',
              'Ich bin sechsunddreißig Jahre alt'),
          lessThan(90));
      // Italiano, francés y portugués: la cifra no se convierte.
      expect(scorePronunciation('Ho 36 anni', 'Ho trentasei anni', idioma: 'it'),
          lessThan(90));
      expect(
          scorePronunciation("J'ai 36 ans", "J'ai trente-six ans", idioma: 'fr'),
          lessThan(90));
      expect(
          scorePronunciation('Tenho 36 anos', 'Tenho trinta e seis anos',
              idioma: 'pt'),
          lessThan(90));
      expect(normalizePronunciation('36', idioma: 'it'), '36');
    });
  });
}
