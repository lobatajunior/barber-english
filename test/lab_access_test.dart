import 'package:barber_english/core/lab_access.dart';
import 'package:barber_english/screens/main_shell.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

class _FakeUser extends Fake implements User {
  @override
  final String? email;
  @override
  final bool isAnonymous;

  _FakeUser({this.email, this.isAnonymous = false});
}

final _miCuenta = _FakeUser(email: kLabEmails.first);
final _otraCuenta = _FakeUser(email: 'otro.barbero@example.com');

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('isLabUser', () {
    test('correo en la lista → true', () {
      expect(isLabUser(_miCuenta), isTrue);
    });

    test('mismo correo con mayúsculas → true', () {
      expect(
          isLabUser(_FakeUser(email: kLabEmails.first.toUpperCase())), isTrue);
    });

    test('otro correo → false', () {
      expect(isLabUser(_otraCuenta), isFalse);
    });

    test('invitado (anónimo) → false, aunque tuviera el correo', () {
      expect(isLabUser(_FakeUser(isAnonymous: true)), isFalse);
      expect(
          isLabUser(_FakeUser(email: kLabEmails.first, isAnonymous: true)),
          isFalse);
    });

    test('sin sesión → false', () {
      expect(isLabUser(null), isFalse);
    });

    test('la lista está en minúsculas', () {
      for (final e in kLabEmails) {
        expect(e, e.toLowerCase());
      }
    });
  });

  group('barra inferior', () {
    Future<void> pump(WidgetTester tester, User? user) =>
        tester.pumpWidget(MaterialApp(
          home: Scaffold(
            bottomNavigationBar: BarraInferior(
              actual: 0,
              onTap: (_) {},
              conEstudio: isLabUser(user),
            ),
          ),
        ));

    testWidgets('otra cuenta: 3 pestañas, sin Estudio', (tester) async {
      await pump(tester, _otraCuenta);
      for (final t in ['Inicio', 'Práctica', 'Perfil']) {
        expect(find.text(t), findsOneWidget);
      }
      expect(find.text('Estudio'), findsNothing);
      expect(find.byType(InkWell), findsNWidgets(3));
    });

    testWidgets('invitado: 3 pestañas', (tester) async {
      await pump(tester, _FakeUser(isAnonymous: true));
      expect(find.byType(InkWell), findsNWidgets(3));
      expect(find.text('Estudio'), findsNothing);
    });

    testWidgets('mi cuenta: 4 pestañas, Estudio la última', (tester) async {
      await pump(tester, _miCuenta);
      expect(find.byType(InkWell), findsNWidgets(4));
      expect(find.text('Estudio'), findsOneWidget);
      expect(find.byIcon(Icons.menu_book_rounded), findsOneWidget);
      expect(tester.getCenter(find.text('Estudio')).dx,
          greaterThan(tester.getCenter(find.text('Perfil')).dx));
    });
  });
}
