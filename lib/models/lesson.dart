// ignore_for_file: constant_identifier_names
import 'package:flutter/material.dart';

enum Level { A1, A2, B1, B2 }

extension LevelX on Level {
  bool get isFree => this == Level.A1;

  Color get color {
    switch (this) {
      case Level.A1:
        return const Color(0xFF00C853);
      case Level.A2:
        return const Color(0xFF00BCD4);
      case Level.B1:
        return const Color(0xFF7C4DFF);
      case Level.B2:
        return const Color(0xFFFFD600);
    }
  }

  String get badge {
    switch (this) {
      case Level.A1:
        return 'A1 · GRATIS';
      case Level.A2:
        return 'A2 · PRO';
      case Level.B1:
        return 'B1 · PRO';
      case Level.B2:
        return 'B2 · PRO';
    }
  }
}

class Lesson {
  final int id;
  final String title;
  final String description;
  final String emoji;
  final Level level;
  final List<Map<String, dynamic>> exercises;
  final String? descripcionEs;
  final String? motivacionEs;
  /// Idioma que enseña la lección (código: 'en', 'pt', 'it', 'fr'). Solo lo
  /// usa 'Mi estudio'; por defecto inglés.
  final String idioma;
  /// Solo 'Mi estudio': pantalla de escucha (solo audio) al abrir la lección
  /// y al terminarla, con sus frases nuevas ([frasesNuevas]). No es un
  /// ejercicio: no cuenta en los ejercicios, ni da XP, ni progreso.
  final bool escuchaPrevia;
  /// Solo 'Mi estudio': voz de los audios grabados de la lección ('hombre' o
  /// 'mujer'; vacío = la regla por defecto: mujer, y hombre solo en las
  /// líneas de diálogo de un personaje masculino). Barber Zone y Street
  /// English no lo usan (vozCurso). Ver audios_grabados.dart.
  final String voz;

  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.level,
    this.exercises = const [],
    this.descripcionEs,
    this.motivacionEs,
    this.idioma = 'en',
    this.escuchaPrevia = false,
    this.voz = '',
  });

  bool get isFree => level == Level.A1;
  bool get isPremiumLocked => !isFree;
  int get exerciseCount => exercises.length;

  /// Frases nuevas de la lección, en orden y tal como están en los datos: la
  /// 'frase' de cada ejercicio con es_palabra_nueva. Es lo que suena en la
  /// pantalla de escucha.
  List<String> get frasesNuevas => [
        for (final e in exercises)
          if (e['es_palabra_nueva'] == true &&
              (e['frase']?.toString().trim().isNotEmpty ?? false))
            e['frase'].toString(),
      ];
}
