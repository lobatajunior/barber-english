import 'package:barber_english/data/lessons/lab/lab_data.dart';
import 'package:barber_english/models/lesson.dart';
import 'package:barber_english/providers/progress_provider.dart';
import 'package:barber_english/screens/study_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

LabIdioma _idioma(String code) => labIdiomas.firstWhere((i) => i.code == code);

Lesson _leccion(int id, Level nivel, {String idioma = 'en'}) => Lesson(
      id: id,
      title: 'L$id',
      description: '',
      emoji: '📘',
      level: nivel,
      idioma: idioma,
    );

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('datos de Mi estudio', () {
    test('5 idiomas en orden: en, pt, it, fr, de', () {
      expect(labIdiomas.map((i) => i.code), ['en', 'pt', 'it', 'fr', 'de']);
      expect(labIdiomas.map((i) => i.bandera),
          ['🇺🇸', '🇧🇷', '🇮🇹', '🇫🇷', '🇩🇪']);
      expect(_idioma('de').nombre, 'Alemán');
      expect(_idioma('pt').nombreCabecera, 'Portugués (Brasil)');
    });

    test('inglés: niveles A2 y B1 y Canciones', () {
      final en = _idioma('en');
      expect(en.niveles, [Level.A2, Level.B1]);
      expect(en.canciones, isTrue);
    });

    test('pt, it, fr y de: A1, A2, B1 y B2 y sin Canciones', () {
      for (final code in ['pt', 'it', 'fr', 'de']) {
        final i = _idioma(code);
        expect(i.niveles, [Level.A1, Level.A2, Level.B1, Level.B2],
            reason: code);
        expect(i.canciones, isFalse, reason: code);
      }
    });

    test('cada lección queda bajo su idioma y un nivel de ese idioma', () {
      expect(labLessons, isNotEmpty);
      for (final l in labLessons) {
        expect(['en', 'it', 'fr', 'pt', 'de'], contains(l.idioma),
            reason: l.title);
        expect(_idioma(l.idioma).niveles, contains(l.level), reason: l.title);
      }
      expect(
          labLessonsFor('en').length +
              labLessonsFor('it').length +
              labLessonsFor('fr').length +
              labLessonsFor('pt').length +
              labLessonsFor('de').length,
          labLessons.length);
      expect(labLessonsFor('de'), isNotEmpty);
      expect(labLessonsFor('it'), isNotEmpty);
      expect(labLessonsFor('fr'), isNotEmpty);
      expect(labLessonsFor('pt'), isNotEmpty);
      final ids = labLessons.map((l) => l.id).toList();
      expect(ids.toSet().length, ids.length, reason: 'ids únicos');
    });

    test('contadores con y sin lecciones completadas', () {
      final lecciones = [
        _leccion(10, Level.A2),
        _leccion(11, Level.A2),
        _leccion(12, Level.B1),
        _leccion(13, Level.A1, idioma: 'pt'),
      ];
      final a2 = labLessonsFor('en', nivel: Level.A2, lessons: lecciones);
      final en = labLessonsFor('en', lessons: lecciones);
      final pt = labLessonsFor('pt', lessons: lecciones);

      expect(labContador(en, const {}), (hechas: 0, total: 3));
      expect(labContador(a2, const {}), (hechas: 0, total: 2));
      expect(labContador(a2, {10, 12, 99}), (hechas: 1, total: 2));
      expect(labContador(en, {10, 11, 12}), (hechas: 3, total: 3));
      expect(labContador(pt, {10}), (hechas: 0, total: 1));
      expect(
          labContador(labLessonsFor('fr', lessons: lecciones), {10}),
          (hechas: 0, total: 0));
    });
  });

  group('pantallas de Mi estudio', () {
    Future<void> pump(WidgetTester tester, Set<int> completadas) async {
      tester.view.physicalSize = const Size(420, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(ProviderScope(
        overrides: [
          labProgressProvider.overrideWith((ref) => Stream.value(completadas)),
        ],
        child: const MaterialApp(home: Scaffold(body: StudyScreen())),
      ));
      await tester.pumpAndSettle();
    }

    final total = labLessonsFor('en').length;
    final totalIt = labLessonsFor('it').length;
    final totalFr = labLessonsFor('fr').length;
    final totalPt = labLessonsFor('pt').length;
    final totalDe = labLessonsFor('de').length;
    // Contador dentro de la tarjeta de un idioma (varios idiomas pueden
    // tener el mismo total).
    Finder enTarjeta(String code, String texto) => find.descendant(
        of: find.byKey(ValueKey('idioma-$code')), matching: find.text(texto));

    testWidgets('idiomas: contadores sin nada completado', (tester) async {
      await pump(tester, const {});
      expect(find.text('Mi estudio'), findsOneWidget);
      expect(find.text('Solo tú'), findsOneWidget);
      for (final n in ['Inglés', 'Portugués', 'Italiano', 'Francés', 'Alemán']) {
        expect(find.text(n), findsOneWidget);
      }
      expect(find.text('0/$total'), findsOneWidget);
      expect(enTarjeta('de', '0/$totalDe'), findsOneWidget);
      expect(enTarjeta('it', '0/$totalIt'), findsOneWidget);
      expect(enTarjeta('fr', '0/$totalFr'), findsOneWidget);
      expect(enTarjeta('pt', '0/$totalPt'), findsOneWidget);
      // Los 5 idiomas ya tienen lecciones.
      expect(find.text('Próximamente'), findsNothing);
    });

    testWidgets('Inglés → niveles → lecciones, y atrás', (tester) async {
      final en = labLessonsFor('en');
      final hechas = {en[0].id, en[1].id};
      await pump(tester, hechas);
      expect(find.text('2/$total'), findsOneWidget);

      await tester.tap(find.text('Inglés'));
      await tester.pumpAndSettle();
      expect(find.text('Nivel A2'), findsOneWidget);
      expect(find.text('Nivel B1'), findsOneWidget);
      expect(find.text('Nivel A1'), findsNothing);
      expect(find.text('Canciones'), findsOneWidget);
      expect(find.text('Lectura y pronunciación'), findsOneWidget);
      final a2 = labLessonsFor('en', nivel: Level.A2);
      final hechasA2 = a2.where((l) => hechas.contains(l.id)).length;
      expect(find.text('$hechasA2/${a2.length}'), findsOneWidget);

      await tester.tap(find.text('Canciones'));
      await tester.pump();
      expect(find.text('Próximamente'), findsWidgets);
      await tester.pumpAndSettle(const Duration(seconds: 3));

      await tester.tap(find.text('Nivel A2'));
      await tester.pumpAndSettle();
      for (final l in a2) {
        expect(find.text(l.title), findsOneWidget);
      }
      expect(find.byIcon(Icons.check_circle_rounded), findsNWidgets(hechasA2));

      await tester.tap(find.byTooltip('Atrás'));
      await tester.pumpAndSettle();
      expect(find.text('Nivel A2'), findsOneWidget);

      await tester.tap(find.byTooltip('Atrás'));
      await tester.pumpAndSettle();
      expect(find.text('Mi estudio'), findsOneWidget);
    });

    testWidgets('Italiano: A1 abre Su di me 1 y 2; A2-B2 Próximamente',
        (tester) async {
      await pump(tester, const {});
      await tester.tap(find.text('Italiano'));
      await tester.pumpAndSettle();
      final a1 = labLessonsFor('it', nivel: Level.A1);
      expect(find.text('0/${a1.length}'), findsOneWidget);
      expect(find.text('Próximamente'), findsNWidgets(3));
      expect(find.text('Canciones'), findsNothing);

      await tester.tap(find.text('Nivel A1'));
      await tester.pumpAndSettle();
      expect(find.text('Su di me 1'), findsOneWidget);
      expect(find.text('Su di me 2'), findsOneWidget);
    });

    testWidgets('Francés: A1 abre À propos de moi 1 y 2; A2-B2 Próximamente',
        (tester) async {
      await pump(tester, const {});
      await tester.tap(find.text('Francés'));
      await tester.pumpAndSettle();
      final a1 = labLessonsFor('fr', nivel: Level.A1);
      expect(find.text('0/${a1.length}'), findsOneWidget);
      expect(find.text('Próximamente'), findsNWidgets(3));
      expect(find.text('Canciones'), findsNothing);

      await tester.tap(find.text('Nivel A1'));
      await tester.pumpAndSettle();
      expect(find.text('À propos de moi 1'), findsOneWidget);
      expect(find.text('À propos de moi 2'), findsOneWidget);
    });

    testWidgets('Alemán: A1 abre Über mich 1 y 2; A2-B2 Próximamente',
        (tester) async {
      await pump(tester, const {});
      await tester.tap(find.text('Alemán'));
      await tester.pumpAndSettle();
      for (final n in ['A1', 'A2', 'B1', 'B2']) {
        expect(find.text('Nivel $n'), findsOneWidget);
      }
      final a1 = labLessonsFor('de', nivel: Level.A1);
      expect(find.text('0/${a1.length}'), findsOneWidget);
      expect(find.text('Próximamente'), findsNWidgets(3));
      expect(find.text('Canciones'), findsNothing);

      await tester.tap(find.text('Nivel A1'));
      await tester.pumpAndSettle();
      expect(find.text('Über mich 1'), findsOneWidget);
      expect(find.text('Über mich 2'), findsOneWidget);
    });

    testWidgets('Portugués: A1 abre Sobre mim 1 y 2; A2-B2 Próximamente',
        (tester) async {
      await pump(tester, const {});
      await tester.tap(find.text('Portugués'));
      await tester.pumpAndSettle();
      expect(find.text('Portugués (Brasil)'), findsOneWidget);
      for (final n in ['A1', 'A2', 'B1', 'B2']) {
        expect(find.text('Nivel $n'), findsOneWidget);
      }
      final a1 = labLessonsFor('pt', nivel: Level.A1);
      expect(find.text('0/${a1.length}'), findsOneWidget);
      expect(find.text('Próximamente'), findsNWidgets(3));
      expect(find.text('Canciones'), findsNothing);

      // Un nivel vacío no abre nada.
      await tester.tap(find.text('Nivel A2'));
      await tester.pumpAndSettle(const Duration(seconds: 3));
      expect(find.text('Portugués (Brasil)'), findsOneWidget);

      await tester.tap(find.text('Nivel A1'));
      await tester.pumpAndSettle();
      expect(find.text('Sobre mim 1'), findsOneWidget);
      expect(find.text('Sobre mim 2'), findsOneWidget);
    });
  });
}
