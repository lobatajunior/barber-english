import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/lab_access.dart';
import '../data/lessons/lab/lab_data.dart';
import '../models/lesson.dart';
import '../providers/progress_provider.dart';
import 'exercise_screen.dart';

// 'Mi estudio' (pestaña 'Estudio', solo para isLabUser):
//   StudyScreen (idiomas) → LabIdiomaScreen (niveles) → LabNivelScreen
//   (lecciones). Todo sale de labIdiomas y labLessons (lab_data.dart). Las
//   lecciones se abren sin suscripción, no dan XP y su progreso va a
//   users/{uid}/progress/lab.

const _kFondo = Color(0xFF080808);
const _kTarjeta = Color(0xFF111111);
const _kVerde = Color(0xFF00E676);
const _kGold = Color(0xFFFFD600);
const _kTexto = Color(0xFFF5F5F5);
const _kGris = Color(0xFF888888);

Set<int> _completadas(WidgetRef ref) =>
    ref.watch(labProgressProvider).valueOrNull ?? const {};

void _proximamente(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text('Próximamente', style: GoogleFonts.outfit()),
      backgroundColor: const Color(0xFF121212),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    ));
}

String _etiqueta(({int hechas, int total}) c) =>
    c.total == 0 ? 'Próximamente' : '${c.hechas}/${c.total}';

// ── Pantalla 1 · Idiomas ────────────────────────────────────────────────────

class StudyScreen extends ConsumerWidget {
  const StudyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completadas = _completadas(ref);

    return Container(
      color: _kFondo,
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Flexible(
                      child: Text('Mi estudio',
                          style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(width: 10),
                    const _SoloTu(),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              sliver: SliverGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.05,
                children: [
                  for (final idioma in labIdiomas)
                    Builder(builder: (context) {
                      final c = labContador(
                          labLessonsFor(idioma.code), completadas);
                      return StudyCard(
                        key: ValueKey('idioma-${idioma.code}'),
                        cabecera: Text(idioma.bandera,
                            style: const TextStyle(fontSize: 40)),
                        nombre: idioma.nombre,
                        etiqueta: _etiqueta(c),
                        activa: c.total > 0,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => LabIdiomaScreen(idioma: idioma),
                          ),
                        ),
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SoloTu extends StatelessWidget {
  const _SoloTu();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _kVerde.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _kVerde.withValues(alpha: 0.4)),
      ),
      child: Text('Solo tú',
          style: GoogleFonts.outfit(
              color: _kVerde, fontSize: 11, fontWeight: FontWeight.w800)),
    );
  }
}

// ── Pantalla 2 · Niveles ────────────────────────────────────────────────────

class LabIdiomaScreen extends ConsumerWidget {
  final LabIdioma idioma;

  const LabIdiomaScreen({super.key, required this.idioma});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completadas = _completadas(ref);

    return _PantallaConCabecera(
      titulo: idioma.nombreCabecera,
      emoji: idioma.bandera,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            sliver: SliverGrid.count(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 1.05,
              children: [
                for (final nivel in idioma.niveles)
                  Builder(builder: (context) {
                    final lecciones =
                        labLessonsFor(idioma.code, nivel: nivel);
                    final c = labContador(lecciones, completadas);
                    return StudyCard(
                      key: ValueKey('nivel-${nivel.name}'),
                      cabecera: _CirculoNivel(nivel: nivel, activo: c.total > 0),
                      nombre: 'Nivel ${nivel.name}',
                      etiqueta: _etiqueta(c),
                      activa: c.total > 0,
                      onTap: c.total == 0
                          ? () => _proximamente(context)
                          : () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => LabNivelScreen(
                                      idioma: idioma, nivel: nivel),
                                ),
                              ),
                    );
                  }),
              ],
            ),
          ),
          if (idioma.canciones)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              sliver: SliverToBoxAdapter(
                child: _TarjetaCanciones(onTap: () => _proximamente(context)),
              ),
            ),
        ],
      ),
    );
  }
}

class _CirculoNivel extends StatelessWidget {
  final Level nivel;
  final bool activo;

  const _CirculoNivel({required this.nivel, required this.activo});

  @override
  Widget build(BuildContext context) {
    final color = activo ? _kVerde : Colors.white30;
    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color, width: 2),
      ),
      child: Text(nivel.name,
          style: GoogleFonts.outfit(
              color: color, fontSize: 17, fontWeight: FontWeight.w900)),
    );
  }
}

class _TarjetaCanciones extends StatelessWidget {
  final VoidCallback onTap;

  const _TarjetaCanciones({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      key: const ValueKey('canciones'),
      color: _kTarjeta,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border:
                Border.all(color: _kGold.withValues(alpha: 0.6), width: 1.5),
          ),
          child: Row(
            children: [
              const Icon(Icons.music_note_rounded, color: _kGold, size: 34),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Canciones',
                        style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1)),
                    const SizedBox(height: 2),
                    Text('Lectura y pronunciación',
                        style:
                            GoogleFonts.outfit(color: _kGris, fontSize: 12)),
                  ],
                ),
              ),
              Text('0/0',
                  style: GoogleFonts.outfit(
                      color: _kGold,
                      fontSize: 12,
                      fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Pantalla 3 · Lecciones ──────────────────────────────────────────────────

class LabNivelScreen extends ConsumerWidget {
  final LabIdioma idioma;
  final Level nivel;

  const LabNivelScreen({super.key, required this.idioma, required this.nivel});

  void _abrir(BuildContext context, Lesson lesson) {
    if (lesson.exercises.isEmpty) return;
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExerciseScreen(lesson: lesson, sectionId: kLabSectionId),
    ));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completadas = _completadas(ref);
    final lecciones = labLessonsFor(idioma.code, nivel: nivel);

    return _PantallaConCabecera(
      titulo: '${idioma.nombreCabecera} · Nivel ${nivel.name}',
      emoji: idioma.bandera,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          for (final l in lecciones)
            _FilaLeccion(
              lesson: l,
              completada: completadas.contains(l.id),
              onTap: () => _abrir(context, l),
            ),
        ],
      ),
    );
  }
}

// ── Piezas comunes ──────────────────────────────────────────────────────────

/// Cabecera con flecha atrás y título, como el submenú de Street English.
class _PantallaConCabecera extends StatelessWidget {
  final String titulo;
  final String emoji;
  final Widget child;

  const _PantallaConCabecera({
    required this.titulo,
    required this.emoji,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kFondo,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Atrás',
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(emoji, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      titulo,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

/// Tarjeta de la cuadrícula (mismo estilo que las de Street English): borde
/// verde suave si tiene lecciones, gris y 'Próximamente' si no.
class StudyCard extends StatelessWidget {
  final Widget cabecera;
  final String nombre;
  final String etiqueta;
  final bool activa;
  final VoidCallback onTap;

  const StudyCard({
    super.key,
    required this.cabecera,
    required this.nombre,
    required this.etiqueta,
    required this.activa,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _kTarjeta,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: activa
                  ? _kVerde.withValues(alpha: 0.45)
                  : Colors.white.withValues(alpha: 0.12),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              cabecera,
              const SizedBox(height: 10),
              Text(
                nombre,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: activa ? Colors.white : Colors.white54,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                etiqueta,
                style: GoogleFonts.outfit(
                  color: activa ? _kVerde : Colors.white30,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilaLeccion extends StatelessWidget {
  final Lesson lesson;
  final bool completada;
  final VoidCallback onTap;

  const _FilaLeccion({
    required this.lesson,
    required this.completada,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: _kTarjeta,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: completada
                      ? _kVerde.withValues(alpha: 0.5)
                      : const Color(0xFF222222)),
            ),
            child: Row(
              children: [
                Text(lesson.emoji, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lesson.title,
                          style: GoogleFonts.outfit(
                              color: _kTexto,
                              fontSize: 16,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text('${lesson.exerciseCount} ejercicios',
                          style:
                              GoogleFonts.outfit(color: _kGris, fontSize: 13)),
                    ],
                  ),
                ),
                Icon(
                  completada
                      ? Icons.check_circle_rounded
                      : Icons.play_circle_outline_rounded,
                  color: completada ? _kVerde : _kGris,
                  semanticLabel: completada ? 'Completada' : 'Pendiente',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
