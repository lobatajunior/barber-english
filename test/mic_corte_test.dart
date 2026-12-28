// Cuándo se para la grabación de pronunciación: lógica pura, sin micrófono.
import 'package:barber_english/services/language_config.dart';
import 'package:barber_english/services/mic_config.dart';
import 'package:barber_english/services/pronunciation_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('constantes (mic_config.dart)', () {
    test('valores nuevos', () {
      expect(kMicCorteEnVivo, isTrue);
      expect(kMicMargenFinMs, 500);
      expect(kMicVivoPalabrasParaTolerancia, 6);
      expect(kMicSilencioFraseMs, 1200);
      expect(kMicSilencioListaMs, 1600);
      expect(kMicMsPorPalabraEsperada, 450);
      expect(kMicFraccionTemprana, 0.6);
      expect(kMicSilencioTempranoMs, 1800);
      expect(kMicFraccionAvanzada, 0.8);
      expect(kMicSilencioAvanzadoMs, 900);
    });

    test('reglas que no cambian', () {
      expect(kMicTopeBaseMs, 5000);
      expect(kMicTopePorPalabraMs, 600);
      expect(kMicTopeMaxMs, 12000);
      expect(kMicGrabacionMinMs, 1000);
      expect(kMicSinVozMs, 4000);
      expect(kMicNativoTopeMs, 5000);
    });

    test('coherencia del silencio adaptable', () {
      expect(kMicFraccionTemprana, lessThan(kMicFraccionAvanzada));
      expect(kMicSilencioAvanzadoMs, lessThan(kMicSilencioFraseMs));
      expect(kMicSilencioFraseMs, lessThan(kMicSilencioTempranoMs));
    });
  });

  group('silencio adaptable', () {
    // 6 palabras → duración esperada 6 × 450 = 2700 ms;
    // 60 % = 1620 ms, 80 % = 2160 ms.
    const frase = 'I start my day with gratitude';

    int silencio(int hablado, {bool lista = false}) => micSilencioAdaptableMs(
        habladoMs: hablado, objetivo: frase, listaDePalabras: lista);

    test('duración esperada = palabras × 0,45 s', () {
      expect(micDuracionEsperadaMs(frase), 2700);
      expect(micDuracionEsperadaMs('Yes, No, Hair wash'), 1800);
      expect(micDuracionEsperadaMs(''), 0);
    });

    test('menos del 60 % hablado: espera 1800 ms', () {
      expect(silencio(0), 1800);
      expect(silencio(800), 1800);
      expect(silencio(1619), 1800);
    });

    test('entre el 60 % y el 80 %: silencio base', () {
      expect(silencio(1620), 1200);
      expect(silencio(2000), 1200);
      expect(silencio(2160), 1200);
      expect(silencio(2000, lista: true), 1600);
    });

    test('más del 80 % hablado: 900 ms', () {
      expect(silencio(2161), 900);
      expect(silencio(5000), 900);
    });

    test('sin frase objetivo: silencio base', () {
      expect(
          micSilencioAdaptableMs(
              habladoMs: 0, objetivo: '', listaDePalabras: false),
          1200);
      expect(
          micSilencioAdaptableMs(
              habladoMs: 0, objetivo: '', listaDePalabras: true),
          1600);
    });
  });

  group('frase cubierta (corte en vivo)', () {
    bool cubre(String dicho, String objetivo, [String idioma = 'en']) =>
        fraseCubierta(dicho, objetivo,
            idioma: idioma,
            palabrasParaTolerancia: kMicVivoPalabrasParaTolerancia);

    test('frase completa', () {
      expect(cubre('my name is junior', 'My name is Junior.'), isTrue);
      expect(cubre('My name is Junior and', 'My name is Junior.'), isTrue);
    });

    test('a medias no cubre', () {
      expect(cubre('my name', 'My name is Junior.'), isFalse);
      expect(cubre('', 'My name is Junior.'), isFalse);
      expect(cubre('my name is', 'My name is Junior.'), isFalse);
    });

    test('frase corta (< 6 palabras): no puede faltar ninguna', () {
      expect(cubre('my is junior', 'My name is Junior.'), isFalse);
    });

    test('6 o más palabras: puede faltar una, pero nunca la última', () {
      const objetivo = 'I start my day with gratitude.';
      expect(cubre('I start day with gratitude', objetivo), isTrue);
      expect(cubre('I start my day with', objetivo), isFalse);
      expect(cubre('I start with gratitude', objetivo), isFalse);
    });

    test('acentos, mayúsculas y signos', () {
      expect(cubre('je suis venezuelien', 'Je suis vénézuélien.', 'fr'),
          isTrue);
      expect(cubre('MEU NOME E JUNIOR', 'Meu nome é Junior.', 'pt'), isTrue);
      expect(cubre('ich heisse junior', 'Ich heiße Junior.', 'de'), isTrue);
    });

    test('apóstrofos y guiones', () {
      expect(cubre("Je m'appelle Junior", "Je m'appelle Junior.", 'fr'),
          isTrue);
      expect(cubre('je m appelle junior', "Je m'appelle Junior.", 'fr'),
          isTrue);
      expect(cubre("what's your name", "What's your name?"), isTrue);
      expect(cubre("I'm thirty six years old", "I'm thirty-six years old"),
          isTrue);
    });

    test('números como en el puntaje', () {
      expect(cubre("I'm 36 years old", "I'm thirty-six years old"), isTrue);
      expect(cubre('Ich bin 36 Jahre alt', 'Ich bin sechsunddreißig Jahre alt',
              'de'),
          isTrue);
      expect(
          cubre('Comincio la giornata alle 8:15',
              'Comincio la giornata alle otto e un quarto.', 'it'),
          isTrue);
    });

    test('listas de palabras', () {
      expect(cubre('wait minutes please', 'wait, minutes, please'), isTrue);
      expect(cubre('wait minutes', 'wait, minutes, please'), isFalse);
    });
  });

  group('idioma del reconocimiento en vivo', () {
    test('según la lección; inglés por defecto', () {
      expect(languageConfig('en').webSpeech, 'en-US');
      expect(languageConfig('it').webSpeech, 'it-IT');
      expect(languageConfig('fr').webSpeech, 'fr-FR');
      expect(languageConfig('pt').webSpeech, 'pt-BR');
      expect(languageConfig('de').webSpeech, 'de-DE');
      expect(languageConfig(null).webSpeech, 'en-US');
    });
  });
}
