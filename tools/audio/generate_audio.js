// Genera los mp3 que faltan de assets/audio/manifest_en.json con Google
// Cloud Text-to-Speech (Chirp 3 HD). Node, sin dependencias externas.
//
//   node tools/audio/generate_audio.js          genera los que faltan
//   node tools/audio/generate_audio.js --check  solo cuenta los que faltan
//
// Necesita GOOGLE_TTS_API_KEY en el entorno (salvo --check). La clave solo se
// lee del entorno: nunca se imprime ni se escribe.

const fs = require('fs');
const path = require('path');

// Debe coincidir con kAudiosVelocidad de lib/services/audios_grabados.dart
// (forma parte del id de cada audio).
const SPEAKING_RATE = 0.9;
// Tope de caracteres por ejecución (precaución de coste).
const MAX_CHARS = 300000;

const ROOT = path.join(__dirname, '..', '..');
const MANIFEST = path.join(ROOT, 'assets', 'audio', 'manifest_en.json');
const OUT_DIR = path.join(ROOT, 'assets', 'audio', 'en');
const API = 'https://texttospeech.googleapis.com/v1';
const CHECK = process.argv.includes('--check');

class FatalError extends Error {}

const manifest = JSON.parse(fs.readFileSync(MANIFEST, 'utf8'));
if (manifest.speakingRate !== SPEAKING_RATE) {
  console.error(`speakingRate del manifiesto (${manifest.speakingRate}) ` +
    `!= SPEAKING_RATE (${SPEAKING_RATE}). Regenera el manifiesto.`);
  process.exit(1);
}
fs.mkdirSync(OUT_DIR, { recursive: true });

const missing = manifest.audios.filter(
  (a) => !fs.existsSync(path.join(OUT_DIR, `${a.id}.mp3`)));
const chars = missing.reduce((n, a) => n + a.textoVoz.length, 0);
console.log(`Manifiesto: ${manifest.audios.length} audios. ` +
  `Faltan: ${missing.length} (${chars} caracteres).`);
if (CHECK || missing.length === 0) process.exit(0);
if (chars > MAX_CHARS) {
  console.error(`Más de ${MAX_CHARS} caracteres: no se genera nada.`);
  process.exit(1);
}

const KEY = process.env.GOOGLE_TTS_API_KEY;
if (!KEY) {
  console.error('GOOGLE_TTS_API_KEY no está definida.');
  process.exit(1);
}

async function api(method, endpoint, body) {
  const res = await fetch(`${API}/${endpoint}`, {
    method,
    headers: { 'x-goog-api-key': KEY, 'Content-Type': 'application/json' },
    body: body ? JSON.stringify(body) : undefined,
  });
  const text = await res.text();
  if (!res.ok) {
    let msg = text;
    let reason = '';
    try {
      const err = JSON.parse(text).error;
      msg = err.message;
      reason = JSON.stringify(err.details || '') + ' ' + (err.status || '');
    } catch (_) {}
    const e = new Error(`HTTP ${res.status}: ${msg}`);
    // Facturación o permiso: parar todo.
    if (res.status === 401 || res.status === 403 ||
        /billing|BILLING|PERMISSION_DENIED|API_KEY/.test(msg + reason)) {
      throw new FatalError(e.message);
    }
    throw e;
  }
  return JSON.parse(text);
}

async function main() {
  // Confirma los nombres exactos de las voces.
  const { voices = [] } = await api('GET', 'voices?languageCode=en-US');
  const names = new Set(voices.map((v) => v.name));
  for (const [k, name] of Object.entries(manifest.voces)) {
    if (!names.has(name)) throw new FatalError(`La voz ${name} (${k}) no existe en voices.list.`);
  }

  let ok = 0;
  let done = 0;
  const failures = [];
  for (const a of missing) {
    const req = {
      input: { text: a.textoVoz },
      voice: { languageCode: 'en-US', name: manifest.voces[a.voz] },
      audioConfig: { audioEncoding: 'MP3', speakingRate: SPEAKING_RATE },
    };
    let lastErr;
    for (let intento = 0; intento < 2; intento++) {
      try {
        const data = await api('POST', 'text:synthesize', req);
        fs.writeFileSync(path.join(OUT_DIR, `${a.id}.mp3`),
          Buffer.from(data.audioContent, 'base64'));
        ok++;
        lastErr = null;
        break;
      } catch (e) {
        if (e instanceof FatalError) throw e;
        lastErr = e;
      }
    }
    if (lastErr) failures.push(`${a.id} [${a.voz}] "${a.texto}": ${lastErr.message}`);
    if (++done % 50 === 0) console.log(`  ${done}/${missing.length}…`);
  }
  console.log(`Generados: ${ok}/${missing.length}.`);
  if (failures.length) {
    console.log('Fallos:');
    for (const f of failures) console.log('  ' + f);
  } else {
    console.log('Fallos: ninguno.');
  }
}

main().catch((e) => {
  console.error((e instanceof FatalError ? 'PARADO (facturación/permiso/voz): ' : 'Error: ') + e.message);
  process.exit(1);
});
