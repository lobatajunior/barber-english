import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/progress_provider.dart';

// 'Mi estudio': pantalla de escucha (solo audio, sin texto) al abrir y al
// terminar una lección con Lesson.escuchaPrevia. Suenan las frases nuevas de
// la lección en orden, con la voz del idioma de la lección (SpeechService ya
// lo tiene: lo pone ExerciseScreen) y la misma velocidad que los ejercicios.
// No es un ejercicio: no da XP ni progreso.

const _kVerde = Color(0xFF00E676);
const _kFondo = Color(0xFF080808);
const _kTarjeta = Color(0xFF111111);
const _kGris = Color(0xFF888888);

/// Pausa entre frase y frase.
const kEscuchaPausaEntreFrases = Duration(milliseconds: 600);

/// Si la voz no avisa de que terminó, se pasa a la siguiente frase tras este
/// tiempo estimado (base + por carácter), para no quedarse colgado.
Duration escuchaTopeFrase(String frase) =>
    Duration(milliseconds: 2500 + 110 * frase.length);

class EscuchaPreviaView extends ConsumerStatefulWidget {
  final String titulo;
  /// Texto gris pequeño bajo el botón de play.
  final String subtitulo;
  final String boton;
  final List<String> frases;
  final VoidCallback onContinuar;
  final VoidCallback? onCerrar;

  /// Para tests: dice una frase y termina cuando acaba de sonar. Por defecto,
  /// SpeechService.speak + onPlayComplete.
  final Future<void> Function(String frase)? decir;

  /// Para tests: corta la voz. Por defecto, SpeechService.stopSpeaking.
  final void Function()? parar;

  const EscuchaPreviaView({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.boton,
    required this.frases,
    required this.onContinuar,
    this.onCerrar,
    this.decir,
    this.parar,
  });

  @override
  ConsumerState<EscuchaPreviaView> createState() => _EscuchaPreviaViewState();
}

class _EscuchaPreviaViewState extends ConsumerState<EscuchaPreviaView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _aro;
  late final Future<void> Function(String) _decir;
  late final void Function() _parar;
  bool _sonando = false;
  // Cada reproducción tiene su número: al parar se incrementa y la secuencia
  // en curso deja de avanzar.
  int _turno = 0;

  @override
  void initState() {
    super.initState();
    _aro = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400));
    if (widget.decir != null && widget.parar != null) {
      _decir = widget.decir!;
      _parar = widget.parar!;
    } else {
      final speech = ref.read(speechServiceProvider);
      _decir = (frase) async {
        final fin = Completer<void>();
        final sub = speech.onPlayComplete.listen((_) {
          if (!fin.isCompleted) fin.complete();
        });
        try {
          await speech.speak(frase);
          await fin.future.timeout(escuchaTopeFrase(frase), onTimeout: () {});
        } finally {
          await sub.cancel();
        }
      };
      _parar = () {
        speech.stopSpeaking().catchError((_) {});
      };
    }
  }

  @override
  void dispose() {
    _detener(actualizar: false);
    _aro.dispose();
    super.dispose();
  }

  void _detener({bool actualizar = true}) {
    final sonaba = _sonando;
    _turno++;
    _sonando = false;
    if (sonaba) {
      try {
        _parar();
      } catch (_) {}
    }
    _aro.stop();
    _aro.reset();
    if (actualizar && mounted) setState(() {});
  }

  Future<void> _reproducir() async {
    if (_sonando) {
      _detener();
      return;
    }
    final turno = ++_turno;
    setState(() => _sonando = true);
    _aro.repeat();
    try {
      for (var i = 0; i < widget.frases.length; i++) {
        if (turno != _turno) return;
        await _decir(widget.frases[i]);
        if (turno != _turno) return;
        if (i < widget.frases.length - 1) {
          await Future<void>.delayed(kEscuchaPausaEntreFrases);
        }
      }
    } catch (_) {
      // La voz falló: sin error técnico, el botón vuelve a su estado.
    }
    if (turno == _turno && mounted) {
      _sonando = false;
      _aro.stop();
      _aro.reset();
      setState(() {});
    }
  }

  void _continuar() {
    _detener();
    widget.onContinuar();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _kFondo,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 8, 28, 32),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: widget.onCerrar == null
                    ? const SizedBox(height: 48)
                    : IconButton(
                        tooltip: 'Cerrar',
                        icon: const Icon(Icons.close_rounded,
                            color: Colors.white38),
                        onPressed: () {
                          _detener();
                          widget.onCerrar!();
                        },
                      ),
              ),
              const Spacer(flex: 2),
              // Una sola tarjeta: título, botón de play y texto gris. Aparece
              // con un fundido corto; el botón responde desde el primer
              // instante (el fundido no bloquea los toques).
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOut,
                builder: (context, t, child) =>
                    Opacity(opacity: t, child: child),
                child: Container(
                  key: const ValueKey('escucha-tarjeta'),
                  width: double.infinity,
                  constraints: const BoxConstraints(maxWidth: 420),
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
                  decoration: BoxDecoration(
                    color: _kTarjeta,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _kVerde.withValues(alpha: 0.35),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.titulo,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFF5F5F5),
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _BotonEscuchar(
                        sonando: _sonando,
                        aro: _aro,
                        onTap: widget.frases.isEmpty ? null : _reproducir,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.subtitulo,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          color: _kGris,
                          fontSize: 14,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 3),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: TextButton(
                  key: const ValueKey('escucha-continuar'),
                  onPressed: _continuar,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.06),
                    foregroundColor: const Color(0xFFBDBDBD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    widget.boton,
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BotonEscuchar extends StatelessWidget {
  final bool sonando;
  final Animation<double> aro;
  final VoidCallback? onTap;

  const _BotonEscuchar({
    required this.sonando,
    required this.aro,
    required this.onTap,
  });

  static const _tam = 124.0;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: sonando ? 'Parar' : 'Escuchar',
      child: SizedBox(
        width: _tam * 1.62,
        height: _tam * 1.62,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Aro que pulsa mientras suena.
            AnimatedBuilder(
              animation: aro,
              builder: (context, _) {
                if (!sonando) return const SizedBox.shrink();
                final t = Curves.easeOut.transform(aro.value);
                return Container(
                  width: _tam * (1 + 0.6 * t),
                  height: _tam * (1 + 0.6 * t),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _kVerde.withValues(alpha: 0.55 * (1 - t)),
                      width: 3,
                    ),
                  ),
                );
              },
            ),
            Material(
              color: _kVerde,
              shape: const CircleBorder(),
              elevation: 4,
              shadowColor: _kVerde.withValues(alpha: 0.25),
              child: InkWell(
                key: const ValueKey('escucha-play'),
                customBorder: const CircleBorder(),
                onTap: onTap,
                child: SizedBox(
                  width: _tam,
                  height: _tam,
                  child: Icon(
                    sonando ? Icons.stop_rounded : Icons.play_arrow_rounded,
                    color: _kFondo,
                    size: 68,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
