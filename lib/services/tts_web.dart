// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
// ignore: avoid_web_libraries_in_flutter
import 'dart:js' as js;
import 'dart:async';

void setupWebTtsComplete(StreamController<void> controller) {
  html.window.on['rvSpeechEnd'].listen((_) {
    controller.add(null);
  });
}

String _js(String s) => s
    .replaceAll('\\', '\\\\')
    .replaceAll("'", "\\'")
    .replaceAll('\n', ' ');

/// [voice] = voz de ResponsiveVoice; [lang] y [preferidas] = Web Speech si
/// ResponsiveVoice no está (valores en language_config.dart).
void speakOnWeb(String text,
    {String voice = 'US English Female',
    String lang = 'en-US',
    List<String> preferidas = const ['Google', 'Samantha', 'Daniel']}) {
  final escaped = _js(text);
  final v = _js(voice);
  final l = _js(lang);
  final prefs = preferidas.map((p) => "'${_js(p)}'").join(', ');
  // Usa ResponsiveVoice si está cargado; si no, cae en Web Speech API nativa
  js.context.callMethod('eval', ["""
    (function() {
      var onEnd = function() {
        window.dispatchEvent(new CustomEvent('rvSpeechEnd'));
      };
      // ResponsiveVoice solo si tiene la voz pedida; si no, Web Speech.
      var rvOk = typeof responsiveVoice !== 'undefined' && (function() {
        try {
          var vs = responsiveVoice.getVoices();
          return !vs || !vs.length || vs.some(function(x) { return x.name === '$v'; });
        } catch (e) { return true; }
      })();
      if (rvOk) {
        responsiveVoice.speak('$escaped', '$v', {
          pitch: 1,
          rate: 0.85,
          volume: 1,
          onend: onEnd
        });
      } else {
        speechSynthesis.cancel();
        var u = new SpeechSynthesisUtterance('$escaped');
        u.lang = '$l';
        u.rate = 0.85;
        u.pitch = 1.0;
        u.onend = onEnd;
        var voices = speechSynthesis.getVoices();
        var prefs = [$prefs];
        var sameLang = voices.filter(function(v) {
          return v.lang.replace('_', '-') === '$l';
        });
        // Sin voz exacta (p. ej. solo en-GB): otra del mismo idioma antes que
        // la voz por defecto del navegador, que puede ser la del sistema
        // (española en un móvil en español).
        var base = '$l'.split('-')[0].toLowerCase();
        var sameBase = voices.filter(function(v) {
          return v.lang.replace('_', '-').toLowerCase().split('-')[0] === base;
        });
        var preferred = sameLang.find(function(v) {
          return prefs.some(function(p) { return v.name.indexOf(p) >= 0; });
        }) || sameLang[0] || sameBase[0];
        if (preferred) u.voice = preferred;
        speechSynthesis.speak(u);
      }
    })();
  """]);
}

void stopSpeakingOnWeb() {
  js.context.callMethod('eval', ["""
    if (typeof responsiveVoice !== 'undefined') responsiveVoice.cancel();
    // También Web Speech: se usa si ResponsiveVoice no tiene la voz.
    if (typeof speechSynthesis !== 'undefined') speechSynthesis.cancel();
  """]);
}

bool isSafariBrowser() {
  final ua = html.window.navigator.userAgent.toLowerCase();
  final isIOS = ua.contains('iphone') || ua.contains('ipad') || ua.contains('ipod');
  final isSafari = ua.contains('safari') && !ua.contains('chrome') && !ua.contains('crios');
  return isIOS || isSafari;
}
