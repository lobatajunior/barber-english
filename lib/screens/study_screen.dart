import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/lab_access.dart';
import '../data/lessons/lab/lab_data.dart';
import '../models/lesson.dart';
import '../providers/progress_provider.dart';
import '../widgets/stats_widgets.dart';
import 'exercise_screen.dart';

/// Pestaña 'Estudio' (solo para isLabUser): lecciones de lab/ agrupadas por
/// nivel. Se abren sin suscripción y no dan XP.
class StudyScreen extends ConsumerWidget {
  const StudyScreen({super.key});

  static const _niveles = [Level.A2, Level.B1];

  void _abrir(BuildContext context, Lesson lesson) {
    if (lesson.exercises.isEmpty) return;
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExerciseScreen(lesson: lesson, sectionId: kLabSectionId),
    ));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completadas = ref.watch(labProgressProvider).valueOrNull ?? const {};

    return Container(
      color: kStatsFondo,
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            Row(
              children: [
                Flexible(
                    child: Text('Mi estudio', style: estiloTituloPantalla())),
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: kStatsVerde.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: kStatsVerde.withValues(alpha: 0.4)),
                  ),
                  child: Text('Solo tú',
                      style: GoogleFonts.outfit(
                          color: kStatsVerde,
                          fontSize: 11,
                          fontWeight: FontWeight.w800)),
                ),
              ],
            ),
            for (final nivel in _niveles) ...[
              if (labLessons.any((l) => l.level == nivel)) ...[
                const SizedBox(height: 20),
                Text(nivel.name,
                    style: GoogleFonts.outfit(
                        color: nivel.color,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2)),
                const SizedBox(height: 8),
                for (final l in labLessons.where((l) => l.level == nivel))
                  _FilaLeccion(
                    lesson: l,
                    completada: completadas.contains(l.id),
                    onTap: () => _abrir(context, l),
                  ),
              ],
            ],
          ],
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
        color: kStatsTarjeta,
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
                      ? kStatsVerde.withValues(alpha: 0.5)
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
                              color: const Color(0xFFF5F5F5),
                              fontSize: 16,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text('${lesson.exerciseCount} ejercicios',
                          style: GoogleFonts.outfit(
                              color: const Color(0xFF888888), fontSize: 13)),
                    ],
                  ),
                ),
                Icon(
                  completada
                      ? Icons.check_circle_rounded
                      : Icons.play_circle_outline_rounded,
                  color: completada ? kStatsVerde : const Color(0xFF888888),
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
