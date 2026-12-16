import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/lab_access.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';
import 'practice_screen.dart';
import 'profile_screen.dart';
import 'study_screen.dart';

const _kBarraFondo = Color(0xFF0D0D0D);
const _kVerde = Color(0xFF00E676);
const _kGris = Color(0xFF8A8A8A);

/// Inicio, Práctica y Perfil con la barra inferior (más 'Estudio' solo para
/// isLabUser). Las lecciones y los
/// ejercicios se abren con Navigator.push encima de esta pantalla, así que
/// ahí la barra no se ve.
class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final estudio = isLabUser(ref.watch(currentUserProvider));
    // Si cambia la cuenta y ya no hay pestaña Estudio, vuelve a Inicio.
    if (!estudio && _tab > 2) _tab = 0;
    return Scaffold(
      backgroundColor: const Color(0xFF080808),
      // IndexedStack conserva el estado (y animaciones) de cada pestaña.
      body: IndexedStack(
        index: _tab,
        children: [
          const HomeScreen(),
          const PracticeScreen(),
          const ProfileScreen(),
          if (estudio) const StudyScreen(),
        ],
      ),
      bottomNavigationBar: BarraInferior(
        actual: _tab,
        conEstudio: estudio,
        onTap: (i) => setState(() => _tab = i),
      ),
    );
  }
}

/// Barra inferior. [conEstudio] añade la 4ª pestaña 'Estudio' (isLabUser).
class BarraInferior extends StatelessWidget {
  final int actual;
  final bool conEstudio;
  final ValueChanged<int> onTap;

  const BarraInferior({
    super.key,
    required this.actual,
    required this.onTap,
    this.conEstudio = false,
  });

  static const _base = [
    (Icons.home_rounded, 'Inicio'),
    (Icons.fitness_center_rounded, 'Práctica'),
    (Icons.person_rounded, 'Perfil'),
  ];
  static const _estudio = (Icons.menu_book_rounded, 'Estudio');

  List<(IconData, String)> get _items =>
      conEstudio ? [..._base, _estudio] : _base;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: _kBarraFondo,
        border: Border(top: BorderSide(color: Color(0xFF222222), width: 1)),
      ),
      // Respeta el área segura de abajo (barra de gestos).
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              for (final (i, (icono, texto)) in _items.indexed)
                Expanded(
                  child: _BotonBarra(
                    icono: icono,
                    texto: texto,
                    activo: i == actual,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BotonBarra extends StatelessWidget {
  final IconData icono;
  final String texto;
  final bool activo;
  final VoidCallback onTap;

  const _BotonBarra({
    required this.icono,
    required this.texto,
    required this.activo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = activo ? _kVerde : _kGris;
    return Semantics(
      button: true,
      selected: activo,
      label: texto,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, color: color, size: 24),
            const SizedBox(height: 3),
            Text(
              texto,
              style: GoogleFonts.outfit(
                color: color,
                fontSize: 11,
                fontWeight: activo ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
