import 'package:barber_english/widgets/ordenar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Voz falsa: registra lo que se pide, en orden ('callar' = cortar la voz).
class _Voz {
  final eventos = <String>[];
  bool falla = false;

  Future<void> hablar(String t) async {
    if (falla) throw Exception('sin voz');
    eventos.add(t);
  }

  Future<void> callar() async {
    if (falla) throw Exception('sin voz');
    eventos.add('callar');
  }

  List<String> get dichos => eventos.where((e) => e != 'callar').toList();
}

const _ejercicio = {
  'tipo': 'ordenar',
  'palabras': ["J'habite", 'à', 'Barcelone'],
  'respuesta_correcta': "J'habite à Barcelone",
};

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<({_Voz voz, List<String> eventos})> pump(WidgetTester tester,
      {bool sonarFichas = true,
      Map<String, dynamic> ejercicio = _ejercicio}) async {
    final voz = _Voz();
    final eventos = <String>[];
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        home: Scaffold(
          body: OrdenarWidget(
            ejercicio: ejercicio,
            onResuelto: () => eventos.add('resuelto'),
            onFallo: () => eventos.add('fallo'),
            sonarFichas: sonarFichas,
            hablar: voz.hablar,
            callar: voz.callar,
          ),
        ),
      ),
    ));
    return (voz: voz, eventos: eventos);
  }

  Future<void> tocar(WidgetTester tester, String ficha) async {
    await tester.tap(find.text(ficha).last);
    await tester.pump();
  }

  testWidgets('(a) cada toque de ficha pide su texto a la voz, tal cual',
      (tester) async {
    final r = await pump(tester);
    await tocar(tester, "J'habite");
    expect(r.voz.dichos, ["J'habite"]);
    await tocar(tester, 'à');
    expect(r.voz.dichos, ["J'habite", 'à']);
  });

  testWidgets('una ficha de varias palabras suena entera', (tester) async {
    final r = await pump(tester, ejercicio: {
      'tipo': 'ordenar',
      'palabras': ['my name is', 'Junior'],
      'respuesta_correcta': 'my name is Junior',
    });
    await tocar(tester, 'my name is');
    expect(r.voz.dichos, ['my name is']);
  });

  testWidgets('(b) un toque nuevo corta el anterior', (tester) async {
    final r = await pump(tester);
    await tocar(tester, "J'habite");
    await tocar(tester, 'à');
    expect(r.voz.eventos, ['callar', "J'habite", 'callar', 'à']);
  });

  testWidgets('(c) la ficha que completa la frase correcta: suena la frase',
      (tester) async {
    final r = await pump(tester);
    await tocar(tester, "J'habite");
    await tocar(tester, 'à');
    await tocar(tester, 'Barcelone');
    expect(r.voz.dichos, ["J'habite", 'à', "J'habite à Barcelone"]);
    expect(r.voz.dichos, isNot(contains('Barcelone')));
    expect(r.eventos, ['resuelto']);
  });

  testWidgets('frase incorrecta: suena solo la ficha, no la frase',
      (tester) async {
    final r = await pump(tester);
    await tocar(tester, 'Barcelone');
    await tocar(tester, 'à');
    await tocar(tester, "J'habite");
    expect(r.voz.dichos, ['Barcelone', 'à', "J'habite"]);
    expect(r.eventos, ['fallo']);
    await tester.pump(const Duration(milliseconds: 700));
  });

  testWidgets('quitar una ficha de la respuesta no suena nada',
      (tester) async {
    final r = await pump(tester);
    await tocar(tester, "J'habite");
    final antes = List.of(r.voz.eventos);
    // Ahora la ficha está en la respuesta: tocarla la devuelve al banco.
    await tester.tap(find.text("J'habite"));
    await tester.pump();
    expect(r.voz.eventos, antes);
  });

  testWidgets('(d) con sonarFichas false no suena ninguna ficha, como hoy',
      (tester) async {
    final r = await pump(tester, sonarFichas: false);
    await tocar(tester, "J'habite");
    await tocar(tester, 'à');
    expect(r.voz.eventos, isEmpty);
    // Al completar suena la frase completa, igual que hoy.
    await tocar(tester, 'Barcelone');
    expect(r.voz.eventos, ["J'habite à Barcelone"]);
    expect(r.eventos, ['resuelto']);
  });

  testWidgets('(e) un fallo de voz no rompe el ejercicio', (tester) async {
    final r = await pump(tester);
    r.voz.falla = true;
    await tocar(tester, "J'habite");
    await tocar(tester, 'à');
    await tocar(tester, 'Barcelone');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(r.eventos, ['resuelto']);
  });

  testWidgets('al salir del ejercicio se corta la ficha que suena',
      (tester) async {
    final r = await pump(tester);
    await tocar(tester, "J'habite");
    await tester.pumpWidget(const SizedBox());
    expect(r.voz.eventos.last, 'callar');
  });

  testWidgets('tras la frase completa, salir no la corta (como hoy)',
      (tester) async {
    final r = await pump(tester);
    for (final f in ["J'habite", 'à', 'Barcelone']) {
      await tocar(tester, f);
    }
    await tester.pumpWidget(const SizedBox());
    expect(r.voz.eventos.last, "J'habite à Barcelone");
  });
}
