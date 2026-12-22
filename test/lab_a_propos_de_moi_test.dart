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
  group('À propos de moi 1 y 2 (Mi estudio · Francés A1)', () {
    final uno = _porTitulo('À propos de moi 1');
    final dos = _porTitulo('À propos de moi 2');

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

    test("el apóstrofo queda pegado a su palabra en los ordenar", () {
      final fichas = [
        for (final l in [uno, dos])
          for (final e in l.exercises.where((e) => e['tipo'] == 'ordenar'))
            ...List<String>.from(e['palabras'])
      ];
      expect(fichas, containsAll(["m'appelle", "J'ai", "J'habite"]));
      expect(fichas.where((f) => f.startsWith("'") || f.endsWith("'")),
          isEmpty);
    });

    test('preguntas de opciones en español, opciones en francés', () {
      final ex15 = uno.exercises[14];
      expect(ex15['tipo'], 'opciones');
      expect(ex15['pregunta'], '¿Cómo se dice "Vivo en Barcelona"?');
      expect(ex15['respuesta_correcta'], "J'habite à Barcelone");
      expect(ex15['opciones'], contains("J'habite à Barcelone"));
    });

    test("idioma 'fr', nivel A1 y primeras de Francés A1", () {
      for (final l in [uno, dos]) {
        expect(l.idioma, 'fr', reason: l.title);
        expect(l.level, Level.A1, reason: l.title);
      }
      final a1 = labLessonsFor('fr', nivel: Level.A1);
      expect(a1.take(2).map((l) => l.title),
          ['À propos de moi 1', 'À propos de moi 2']);
    });

    test('inglés e italiano no cambian de sitio', () {
      expect(labLessonsFor('en', nivel: Level.A2).take(2).map((l) => l.title),
          ['About me 1', 'About me 2']);
      expect(labLessonsFor('it', nivel: Level.A1).take(2).map((l) => l.title),
          ['Su di me 1', 'Su di me 2']);
    });
  });

  group('configuración de francés', () {
    test('French Female, fr-FR y Whisper fr', () {
      final fr = languageConfig('fr');
      expect(fr.responsiveVoice, 'French Female');
      expect(fr.webSpeech, 'fr-FR');
      expect(fr.whisper, 'fr');
      expect(fr.numerosAPalabras, isFalse);
    });
  });

  group('comparador en francés', () {
    double score(String dicho, String objetivo) =>
        scorePronunciation(dicho, objetivo, idioma: 'fr');

    test("acepta Je m'appelle Junior con y sin apóstrofo", () {
      for (final dicho in [
        "Je m'appelle Junior",
        'Je m appelle Junior',
        'je mappelle junior',
        'Je m’appelle Junior.',
      ]) {
        expect(score(dicho, "Je m'appelle Junior."), 100, reason: dicho);
      }
    });

    test("acepta J'ai trente-six ans con y sin apóstrofo y guion", () {
      for (final dicho in [
        "J'ai trente-six ans",
        'j ai trente six ans',
        'jai trente-six ans',
      ]) {
        expect(score(dicho, "J'ai trente-six ans."), 100, reason: dicho);
      }
    });

    test('ignora acentos, mayúsculas y signos', () {
      expect(score('je suis venezuelien', 'Je suis vénézuélien.'), 100);
      expect(score('JE PARLE A DIEU!', 'Je parle à Dieu.'), 100);
      expect(score("chaque jour j'entraine", "Chaque jour j'entraîne"), 100);
      expect(normalizePronunciation('àâéèêëîïôûùüçœ', idioma: 'fr'),
          'aaeeeeiiouuucoe');
    });

    test('una palabra distinta sigue fallando', () {
      expect(score('Je parle a Dieux', 'Je parle à Dieu.'), lessThan(90));
    });

    test('números a palabras solo en inglés', () {
      expect(score("J'ai 36 ans", "J'ai trente-six ans"), lessThan(90));
      expect(scorePronunciation("I'm 36 years old", "I'm thirty-six years old"),
          100);
    });
  });
}
