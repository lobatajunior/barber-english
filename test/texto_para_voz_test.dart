import 'package:barber_english/services/language_config.dart';
import 'package:barber_english/services/pronunciation_text.dart';
import 'package:barber_english/widgets/ordenar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('texto para la voz', () {
    test("(a) 'I' sola en inglés se manda a la voz como 'eye'", () {
      expect(textoParaVoz('I', 'en'), 'eye');
      expect(textoParaVoz(' I ', 'en'), 'eye');
      // Inglés también por defecto (Barber Zone, Street English).
      expect(textoParaVoz('I', null), 'eye');
      expect(languageConfig('en').textoParaVoz, {'I': 'eye'});
    });

    test("(b) 'I' dentro de una frase no se modifica", () {
      for (final frase in [
        'I start my day',
        'I start my day at eight fifteen.',
        "I'm Venezuelan.",
        'I,',
        'I.',
      ]) {
        expect(textoParaVoz(frase, 'en'), frase, reason: frase);
      }
    });

    test("solo EXACTAMENTE 'I': otras fichas no cambian", () {
      for (final t in ['i', 'a', 'A', 'my name is', 'It', 'In']) {
        expect(textoParaVoz(t, 'en'), t, reason: t);
      }
    });

    test("(c) 'I' en otro idioma no se modifica", () {
      for (final idioma in ['it', 'fr', 'pt', 'de']) {
        expect(textoParaVoz('I', idioma), 'I', reason: idioma);
        expect(languageConfig(idioma).textoParaVoz, isEmpty, reason: idioma);
      }
      expect(textoParaVoz('i', 'it'), 'i');
    });
  });

  group("(d) lo que se muestra y se compara no cambia", () {
    test("el puntaje compara 'I', no 'eye'", () {
      expect(scorePronunciation('I', 'I'), 100);
      expect(scorePronunciation('eye', 'I'), lessThan(90));
      expect(scorePronunciation('I start my day', 'I start my day.'), 100);
      expect(normalizePronunciation('I'), 'i');
    });

    testWidgets("la ficha 'I' se ve como 'I' y la respuesta sigue igual",
        (tester) async {
      final dichos = <String>[];
      final resuelto = <bool>[];
      await tester.pumpWidget(ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: OrdenarWidget(
              ejercicio: const {
                'tipo': 'ordenar',
                'palabras': ['I', 'rest'],
                'respuesta_correcta': 'I rest',
              },
              onResuelto: () => resuelto.add(true),
              sonarFichas: true,
              hablar: (t) async => dichos.add(t),
              callar: () async {},
            ),
          ),
        ),
      ));
      expect(find.text('I'), findsOneWidget);
      expect(find.text('eye'), findsNothing);
      await tester.tap(find.text('I'));
      await tester.pump();
      // El widget pide 'I' a la voz; la traducción a 'eye' la hace solo
      // SpeechService.speak, justo antes de sonar.
      expect(dichos, ['I']);
      expect(find.text('I'), findsOneWidget);
      expect(find.text('eye'), findsNothing);
      await tester.tap(find.text('rest'));
      await tester.pump();
      expect(resuelto, [true]);
      expect(dichos.last, 'I rest');
    });
  });
}
