import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/models/lesson.dart';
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

/// Por idioma: nivel, lecciones de presentación y de rutina, y cómo puede
/// devolver Whisper la frase R1 con cifras ("8" y "8:15").
class _Idioma {
  final String code;
  final Level nivel;
  final List<String> presentacion;
  final List<String> rutina;
  final String r1;
  final List<String> r1EnCifras;
  const _Idioma(this.code, this.nivel, this.presentacion, this.rutina, this.r1,
      this.r1EnCifras);
}

const _idiomas = [
  _Idioma('en', Level.A2, ['About me 1', 'About me 2'],
      ['My routine 1', 'My routine 2'], 'I start my day at eight fifteen', [
    'I start my day at 8:15',
    'I start my day at 8 fifteen',
    'I start my day at 8h15',
    'I start my day at 8.15',
  ]),
  _Idioma('it', Level.A1, ['Su di me 1', 'Su di me 2'],
      ['La mia routine 1', 'La mia routine 2'],
      'Comincio la giornata alle otto e un quarto', [
    'Comincio la giornata alle 8:15',
    'Comincio la giornata alle 8 e un quarto',
    'Comincio la giornata alle 8h15',
    'Comincio la giornata alle 8.15',
  ]),
  _Idioma('fr', Level.A1, ['À propos de moi 1', 'À propos de moi 2'],
      ['Ma routine 1', 'Ma routine 2'],
      'Je commence ma journée à huit heures et quart', [
    'Je commence ma journée à 8:15',
    'Je commence ma journée à 8 heures et quart',
    'Je commence ma journée à 8h15',
    'Je commence ma journée à 8.15',
  ]),
  _Idioma('pt', Level.A1, ['Sobre mim 1', 'Sobre mim 2'],
      ['Minha rotina 1', 'Minha rotina 2'], 'Começo o dia às oito e quinze', [
    'Começo o dia às 8:15',
    'Começo o dia às 8 e quinze',
    'Começo o dia às 8h15',
    'Começo o dia às 8.15',
  ]),
  _Idioma('de', Level.A1, ['Über mich 1', 'Über mich 2'],
      ['Meine Routine 1', 'Meine Routine 2'],
      'Ich beginne meinen Tag um Viertel nach acht', [
    'Ich beginne meinen Tag um 8:15',
    'Ich beginne meinen Tag um Viertel nach 8',
    'Ich beginne meinen Tag um 8h15',
    'Ich beginne meinen Tag um 8.15 Uhr',
  ]),
];

void main() {
  final aboutMe2 = _porTitulo('About me 2');

  for (final idioma in _idiomas) {
    group('rutina · ${idioma.code}', () {
      final lecciones = idioma.rutina.map(_porTitulo).toList();

      test('28 ejercicios, mismo tipo en cada posición que About me 2', () {
        for (final l in lecciones) {
          expect(l.exercises.length, 28, reason: l.title);
          expect(_tipos(l), _tipos(aboutMe2), reason: l.title);
        }
      });

      test('3 lecturas finales (26-28), como About me 2', () {
        for (final l in lecciones) {
          expect(_lecturas(l), [26, 27, 28], reason: l.title);
          expect(_lecturas(l), _lecturas(aboutMe2), reason: l.title);
        }
      });

      test('6 frases nuevas, en EJ 04, 06, 08, 10, 12 y 14', () {
        for (final l in lecciones) {
          final nuevas = [
            for (var i = 0; i < l.exercises.length; i++)
              if (l.exercises[i]['es_palabra_nueva'] == true) i + 1
          ];
          expect(nuevas, [4, 6, 8, 10, 12, 14], reason: l.title);
        }
      });

      test('las lecturas unen las frases nuevas de dos en dos', () {
        for (final l in lecciones) {
          String nueva(int ej) =>
              (l.exercises[ej - 1]['frase'] as String).replaceAll('.', '');
          final pares = [(4, 6), (8, 10), (12, 14)];
          for (var i = 0; i < 3; i++) {
            final (a, b) = pares[i];
            expect(l.exercises[25 + i]['frase'], '${nueva(a)}. ${nueva(b)}.',
                reason: '${l.title} EJ ${26 + i}');
          }
        }
      });

      test('el repaso de la rutina 2 son las frases R2-R5 de la rutina 1', () {
        final uno = lecciones[0];
        final dos = lecciones[1];
        final r2r5 = [6, 8, 10, 12]
            .map((ej) => (uno.exercises[ej - 1]['frase'] as String)
                .replaceAll('.', ''))
            .toList();
        expect(dos.exercises[0]['parejas_ingles'], r2r5);
      });

      test('solo pronunciacion, ordenar, parejas y opciones', () {
        for (final l in lecciones) {
          for (final e in l.exercises) {
            expect(_tiposPermitidos, contains(e['tipo']), reason: l.title);
          }
        }
      });

      test('nunca 3 ejercicios seguidos del mismo tipo (salvo lecturas)', () {
        for (final l in lecciones) {
          expect(_tresSeguidos(l), isNull,
              reason: '${l.title}: 3 seguidos hasta el EJ ${_tresSeguidos(l)}');
        }
      });

      test('los ordenar no llevan signos y forman su frase', () {
        final signos = RegExp(r'[,.;:!?¿¡]');
        for (final l in lecciones) {
          for (final e in l.exercises.where((e) => e['tipo'] == 'ordenar')) {
            final palabras = List<String>.from(e['palabras']);
            final correcta = e['respuesta_correcta'] as String;
            expect(palabras.any(signos.hasMatch), isFalse, reason: correcta);
            expect(signos.hasMatch(correcta), isFalse);
            expect(palabras.any((p) => p.startsWith("'") || p.endsWith("'")),
                isFalse,
                reason: 'apóstrofo pegado a su palabra: $correcta');
            expect((List.of(palabras)..sort()).join(' '),
                (correcta.split(' ')..sort()).join(' '));
          }
        }
      });

      test('idioma, nivel y justo después de las de presentación', () {
        for (final l in lecciones) {
          expect(l.idioma, idioma.code, reason: l.title);
          expect(l.level, idioma.nivel, reason: l.title);
        }
        final lista = labLessonsFor(idioma.code, nivel: idioma.nivel)
            .map((l) => l.title)
            .toList();
        expect(lista.take(4), [...idioma.presentacion, ...idioma.rutina]);
      });

      test('el comparador acepta la hora de R1 en cifras', () {
        final ej04 = lecciones[0].exercises[3];
        expect(ej04['frase'], '${idioma.r1}.');
        for (final dicho in idioma.r1EnCifras) {
          expect(scorePronunciation(dicho, ej04['frase'], idioma: idioma.code),
              100,
              reason: dicho);
        }
        // También en la lectura que contiene R1 (EJ 26).
        final lectura = lecciones[0].exercises[25]['frase'] as String;
        final dicho = lectura.replaceFirst(idioma.r1, idioma.r1EnCifras[0]);
        expect(scorePronunciation(dicho, lectura, idioma: idioma.code), 100);
      });
    });
  }

  group('regla de la hora: solo en la frase R1', () {
    test('en otras frases un 8 no se convierte', () {
      expect(scorePronunciation('Vado a 8', 'Vado a otto', idioma: 'it'),
          lessThan(90));
      expect(normalizePronunciation('8:15', idioma: 'pt'), '815');
    });

    test('la hora pedida tiene que ser la de la frase', () {
      expect(
          scorePronunciation('Comincio la giornata alle 9:15',
              'Comincio la giornata alle otto e un quarto.',
              idioma: 'it'),
          lessThan(90));
    });

    test('la regla de 36 sigue igual', () {
      expect(scorePronunciation("I'm 36 years old", "I'm thirty-six years old"),
          100);
      expect(
          scorePronunciation('Ich bin 36 Jahre alt',
              'Ich bin sechsunddreißig Jahre alt',
              idioma: 'de'),
          100);
      expect(scorePronunciation('Ho 36 anni', 'Ho trentasei anni', idioma: 'it'),
          lessThan(90));
    });
  });
}
