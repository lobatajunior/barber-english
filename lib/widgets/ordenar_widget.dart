import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/app_colors.dart';
import '../core/screen_size.dart';
import '../providers/progress_provider.dart';

class OrdenarWidget extends ConsumerStatefulWidget {
  final Map<String, dynamic> ejercicio;
  final VoidCallback onResuelto;
  final VoidCallback? onFallo;

  /// Mi estudio: cada ficha suena al ponerla en la respuesta (tal cual está
  /// escrita, con la voz del idioma de la lección). La ficha que completa
  /// una frase correcta no suena sola: suena la frase completa, como hoy.
  /// Por defecto false: Barber Zone, Street English y el repaso, sin cambios.
  final bool sonarFichas;

  /// Para tests: voz falsa. Por defecto SpeechService.speak / stopSpeaking.
  @visibleForTesting
  final Future<void> Function(String texto)? hablar;
  @visibleForTesting
  final Future<void> Function()? callar;

  const OrdenarWidget({
    super.key,
    required this.ejercicio,
    required this.onResuelto,
    this.onFallo,
    this.sonarFichas = false,
    this.hablar,
    this.callar,
  });

  @override
  ConsumerState<OrdenarWidget> createState() => _OrdenarWidgetState();
}

class _OrdenarWidgetState extends ConsumerState<OrdenarWidget> {
  late List<String> _bank;
  final List<String> _placed = [];
  bool _resolved = false;
  bool _wrongFlash = false;
  // Lo último que sonó fue una ficha (no la frase completa): al salir del
  // ejercicio se corta. La frase completa sigue sonando como hoy.
  bool _sonandoFicha = false;
  late final Future<void> Function(String) _hablar;
  late final Future<void> Function() _callar;

  String get _correcta => widget.ejercicio['respuesta_correcta'].toString();
  String? get _traduccion => widget.ejercicio['traduccion_pregunta']?.toString();

  @override
  void initState() {
    super.initState();
    _bank = List<String>.from(widget.ejercicio['palabras'])..shuffle();
    if (widget.hablar != null) {
      _hablar = widget.hablar!;
      _callar = widget.callar ?? () async {};
    } else {
      final speech = ref.read(speechServiceProvider);
      _hablar = speech.speak;
      _callar = speech.stopSpeaking;
    }
  }

  @override
  void dispose() {
    if (_sonandoFicha) _sinError(_callar);
    super.dispose();
  }

  /// La voz nunca rompe el ejercicio ni muestra errores.
  void _sinError(Future<void> Function() accion) {
    try {
      accion().catchError((_) {});
    } catch (_) {}
  }

  /// Suena una ficha cortando la anterior (no se solapan ni se acumulan).
  void _sonarFicha(String ficha) {
    _sonandoFicha = true;
    _sinError(() async {
      await _callar();
      await _hablar(ficha);
    });
  }

  void _placeWord(String word) {
    if (_resolved || _wrongFlash) return;
    final idx = _bank.indexOf(word);
    setState(() {
      _bank.removeAt(idx);
      _placed.add(word);
    });
    if (_bank.isEmpty) {
      // Frase correcta: suena la frase completa (en _checkAnswer, como hoy).
      // Incorrecta: suena solo la ficha.
      if (widget.sonarFichas && _placed.join(' ') != _correcta) {
        _sonarFicha(word);
      }
      _checkAnswer();
    } else if (widget.sonarFichas) {
      _sonarFicha(word);
    }
  }

  void _returnWord(int idx) {
    if (_resolved || _wrongFlash) return;
    final word = _placed[idx];
    setState(() {
      _placed.removeAt(idx);
      _bank.add(word);
    });
  }

  void _checkAnswer() {
    if (_placed.join(' ') == _correcta) {
      setState(() => _resolved = true);
      _sonandoFicha = false;
      _sinError(() => _hablar(_correcta));
      widget.onResuelto();
    } else {
      setState(() => _wrongFlash = true);
      widget.onFallo?.call();
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) {
          setState(() {
            _bank = [..._placed, ..._bank]..shuffle();
            _placed.clear();
            _wrongFlash = false;
          });
        }
      });
    }
  }

  Color get _zoneColor =>
      _resolved ? AppColors.success : _wrongFlash ? AppColors.error : Colors.white24;

  Color get _chipColor =>
      _resolved ? AppColors.success : _wrongFlash ? AppColors.error : AppColors.primary;

  @override
  Widget build(BuildContext context) {
    final short = isShortScreen(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Zona de respuesta ────────────────────────────────────────────────
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: double.infinity,
          constraints: BoxConstraints(minHeight: short ? 56 : 72),
          padding: EdgeInsets.all(short ? 10 : 14),
          decoration: BoxDecoration(
            color: _resolved
                ? AppColors.success.withValues(alpha: 0.08)
                : _wrongFlash
                    ? AppColors.error.withValues(alpha: 0.08)
                    : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _zoneColor, width: 2),
          ),
          child: _placed.isEmpty
              ? Center(
                  child: Text(
                    'Toca las palabras para ordenarlas aquí',
                    style: GoogleFonts.outfit(color: Colors.white30, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                )
              : Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _placed.asMap().entries.map((e) {
                    return GestureDetector(
                      onTap: (_resolved || _wrongFlash) ? null : () => _returnWord(e.key),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: _chipColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: _chipColor, width: 2),
                        ),
                        child: Text(
                          e.value,
                          style: GoogleFonts.outfit(
                            color: _chipColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
        ),

        if (_resolved && _traduccion != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
            ),
            child: Text(
              _traduccion!,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: AppColors.success,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],

        SizedBox(height: short ? 8 : 14),

        // ── Banco de palabras ────────────────────────────────────────────────
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(short ? 10 : 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white12),
          ),
          child: _bank.isEmpty
              ? Center(
                  child: Text(
                    _resolved ? '✅ ¡Correcto!' : '⏳ Comprobando...',
                    style: GoogleFonts.outfit(
                      color: _resolved ? AppColors.success : Colors.white38,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _bank.map((word) {
                    return GestureDetector(
                      onTap: () => _placeWord(word),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white30, width: 1.5),
                        ),
                        child: Text(
                          word,
                          style: GoogleFonts.outfit(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
        ),
      ],
    );
  }
}
