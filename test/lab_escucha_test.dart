import 'dart:async';

import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/models/lesson.dart';
import 'package:barber_english/widgets/escucha_previa_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

const _conEscucha = {
  'About me 1', 'About me 2', 'My routine 1', 'My routine 2',
  'Su di me 1', 'Su di me 2', 'La mia routine 1', 'La mia routine 2',
  'À propos de moi 1', 'À propos de moi 2', 'Ma routine 1', 'Ma routine 2',
  'Sobre mim 1', 'Sobre mim 2', 'Minha rotina 1', 'Minha rotina 2',
  'Über mich 1', 'Über mich 2', 'Meine Routine 1', 'Meine Routine 2',
};

Lesson _porTitulo(String t) => labLessons.firstWhere((l) => l.title == t);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('datos: escuchaPrevia', () {
    test('true en las 20 lecciones pedidas y false en las demás', () {
      expect(_conEscucha.length, 20);
      for (final l in labLessons) {
        expect(l.escuchaPrevia, _conEscucha.contains(l.title), reason: l.title);
      }
      expect(labLessons.where((l) => l.escuchaPrevia).length, 20);
      for (final t in ['Dance Night', 'Running Late']) {
        expect(_porTitulo(t).escuchaPrevia, isFalse, reason: t);
      }
    });

    test('por defecto false', () {
      const l = Lesson(
          id: 999, title: 'x', description: '', emoji: '', level: Level.A1);
      expect(l.escuchaPrevia, isFalse);
      expect(l.frasesNuevas, isEmpty);
    });
  });

  group('lo que suena: las frases nuevas, en orden', () {
    test('son las frase de los ejercicios con es_palabra_nueva, en orden', () {
      for (final t in _conEscucha) {
        final l = _porTitulo(t);
        final esperadas = [
          for (final e in l.exercises)
            if (e['es_palabra_nueva'] == true) e['frase'] as String
        ];
        expect(l.frasesNuevas, esperadas, reason: t);
        expect(l.frasesNuevas.length, anyOf(5, 6), reason: t);
      }
    });

    test('ejemplos concretos', () {
      expect(_porTitulo('About me 1').frasesNuevas, [
        'My name is Junior.',
        "I'm thirty-six years old.",
        "I'm Venezuelan.",
        'I live in Barcelona.',
        'I work as a barber.',
      ]);
      final rutina = _porTitulo('Meine Routine 1').frasesNuevas;
      expect(rutina.length, 6);
      expect(rutina.first, 'Ich beginne meinen Tag um Viertel nach acht.');
      expect(rutina.last, 'In meiner Pause meditiere ich und bete.');
    });
  });

  group('no es un ejercicio', () {
    test('los ejercicios y su número no cambian', () {
      for (final t in _conEscucha) {
        final l = _porTitulo(t);
        expect(l.exerciseCount, anyOf(24, 28), reason: t);
        expect(l.exercises.every((e) => e['tipo'] != 'escucha'), isTrue);
        expect(
            l.exercises.map((e) => e['tipo']).toSet(),
            everyElement(
                isIn({'pronunciacion', 'ordenar', 'parejas', 'opciones'})));
      }
      expect(_porTitulo('About me 1').exerciseCount, 24);
      expect(_porTitulo('About me 2').exerciseCount, 28);
      expect(_porTitulo('My routine 1').exerciseCount, 28);
    });
  });

  group('pantalla de escucha', () {
    const frases = ['First phrase.', 'Second phrase.', 'Third phrase.'];

    Future<({List<String> dichas, List<String> eventos})> pump(
        WidgetTester tester,
        {String titulo = 'Escucha este audio primero',
        String subtitulo = 'Esto es lo que aprenderás hoy.',
        String boton = 'Empezar',
        Completer<void> Function()? bloqueo}) async {
      final dichas = <String>[];
      final eventos = <String>[];
      await tester.pumpWidget(ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: EscuchaPreviaView(
              titulo: titulo,
              subtitulo: subtitulo,
              boton: boton,
              frases: frases,
              onContinuar: () => eventos.add('continuar'),
              decir: (f) {
                dichas.add(f);
                return bloqueo == null ? Future.value() : bloqueo().future;
              },
              parar: () => eventos.add('parar'),
            ),
          ),
        ),
      ));
      return (dichas: dichas, eventos: eventos);
    }

    testWidgets('solo título, subtítulo y botones: sin el texto de las frases',
        (tester) async {
      await pump(tester);
      expect(find.text('Escucha este audio primero'), findsOneWidget);
      expect(find.text('Esto es lo que aprenderás hoy.'), findsOneWidget);
      // Título, play y texto gris dentro de una sola tarjeta; Empezar fuera.
      final tarjeta = find.byKey(const ValueKey('escucha-tarjeta'));
      expect(tarjeta, findsOneWidget);
      for (final dentro in [
        find.text('Escucha este audio primero'),
        find.text('Esto es lo que aprenderás hoy.'),
        find.byKey(const ValueKey('escucha-play')),
      ]) {
        expect(find.descendant(of: tarjeta, matching: dentro), findsOneWidget);
      }
      expect(
          find.descendant(
              of: tarjeta,
              matching: find.byKey(const ValueKey('escucha-continuar'))),
          findsNothing);
      expect(find.text('Empezar'), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      for (final f in frases) {
        expect(find.textContaining(f), findsNothing);
      }
    });

    testWidgets('cabe en una pantalla baja (360 x 560) sin desbordarse',
        (tester) async {
      tester.view.physicalSize = const Size(360, 560);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pump(tester);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('escucha-tarjeta')), findsOneWidget);
    });

    testWidgets('al terminar: Ahora escucha todo junto + Terminar',
        (tester) async {
      await pump(tester,
          titulo: 'Ahora escucha todo junto',
          subtitulo: 'Mira cuánto ya entiendes.',
          boton: 'Terminar');
      expect(find.text('Ahora escucha todo junto'), findsOneWidget);
      expect(find.text('Mira cuánto ya entiendes.'), findsOneWidget);
      expect(find.text('Terminar'), findsOneWidget);
      expect(find.text('Empezar'), findsNothing);
    });

    testWidgets('Escuchar dice las frases en orden, con pausa de 600 ms',
        (tester) async {
      final r = await pump(tester);
      await tester.tap(find.byKey(const ValueKey('escucha-play')));
      await tester.pump();
      expect(r.dichas, ['First phrase.']);
      expect(find.byIcon(Icons.stop_rounded), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 599));
      expect(r.dichas, ['First phrase.']);
      await tester.pump(const Duration(milliseconds: 2));
      expect(r.dichas, ['First phrase.', 'Second phrase.']);
      await tester.pump(kEscuchaPausaEntreFrases);
      expect(r.dichas, frases);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
    });

    testWidgets('tocar mientras suena: para', (tester) async {
      final pendientes = <Completer<void>>[];
      final r = await pump(tester, bloqueo: () {
        final c = Completer<void>();
        pendientes.add(c);
        return c;
      });
      await tester.tap(find.byKey(const ValueKey('escucha-play')));
      await tester.pump();
      expect(r.dichas, ['First phrase.']);
      await tester.tap(find.byKey(const ValueKey('escucha-play')));
      await tester.pump();
      expect(r.eventos, ['parar']);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      // Aunque la frase en curso termine, no sigue con la siguiente.
      pendientes.single.complete();
      await tester.pumpAndSettle();
      expect(r.dichas, ['First phrase.']);
    });

    testWidgets('Empezar no está bloqueado y corta el audio', (tester) async {
      final r = await pump(tester, bloqueo: Completer<void>.new);
      // Sin escuchar.
      await tester.tap(find.byKey(const ValueKey('escucha-continuar')));
      await tester.pump();
      expect(r.eventos, ['continuar']);
      // Escuchando.
      await tester.tap(find.byKey(const ValueKey('escucha-play')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('escucha-continuar')));
      await tester.pump();
      expect(r.eventos, ['continuar', 'parar', 'continuar']);
    });

    testWidgets('si la voz falla no rompe nada', (tester) async {
      await tester.pumpWidget(ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: EscuchaPreviaView(
              titulo: 'Escucha este audio primero',
              subtitulo: 'Esto es lo que aprenderás hoy.',
              boton: 'Empezar',
              frases: frases,
              onContinuar: () {},
              decir: (_) => Future.error(Exception('sin voz')),
              parar: () {},
            ),
          ),
        ),
      ));
      await tester.tap(find.byKey(const ValueKey('escucha-play')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
    });

    testWidgets('al salir de la pantalla el audio se detiene', (tester) async {
      final r = await pump(tester, bloqueo: Completer<void>.new);
      await tester.tap(find.byKey(const ValueKey('escucha-play')));
      await tester.pump();
      await tester.pumpWidget(const SizedBox());
      expect(r.eventos, ['parar']);
    });
  });
}
