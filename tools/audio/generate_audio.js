// Genera los mp3 que faltan de assets/audio/manifest_<idioma>.json con
// Google Cloud Text-to-Speech (Chirp 3 HD). Node, sin dependencias externas.
//
//   node tools/audio/generate_audio.js it            un idioma
//   node tools/audio/generate_audio.js en it fr      varios
//   node tools/audio/generate_audio.js               todos los manifiestos
//   node tools/audio/generate_audio.js it --check    solo cuenta lo que falta
//
// Tras generar, borra los mp3 de la carpeta del idioma que ya no estén en su
// manifiesto (huérfanos). Necesita GOOGLE_TTS_API_KEY en el entorno (salvo
// --check). La clave solo se lee del entorno: nunca se imprime ni se escribe.

const fs = require('fs');
const path = require('path');

// Debe coincidir con kAudiosVelocidad de lib/services/audios_grabados.dart
// (forma parte del id de cada audio).
const SPEAKING_RATE = 0.9;
// Tope de caracteres por ejecución (precaución de coste).
const MAX_CHARS = 300000;
// La API limita las peticiones por minuto (200): dos a la vez, una cada
// PAUSA_MS como mucho, y tras un 429 se espera antes del reintento.
const EN_PARALELO = 2;
const PAUSA_MS = 360;
const ESPERA_429_MS = 60000;
const esperar = (ms) => new Promise((ok) => setTimeout(ok, ms));

const AUDIO = path.join(__dirname, '..', '..', 'assets', 'audio');
const API = 'https://texttospeech.googleapis.com/v1';
const CHECK = process.argv.includes('--check');

class FatalError extends Error {}

let idiomas = process.argv.slice(2).filter((a) => !a.startsWith('--'));
if (!idiomas.length) {
  idiomas = fs.readdirSync(AUDIO)
    .map((f) => /^manifest_(\w+)\.json$/.exec(f))
    .filter(Boolean).map((m) => m[1]);
}

const trabajos = [];
for (const idioma of idiomas) {
  const file = path.join(AUDIO, `manifest_${idioma}.json`);
  if (!fs.existsSync(file)) {
    console.error(`No existe ${path.relative(process.cwd(), file)}. Genera antes el manifiesto.`);
    process.exit(1);
  }
  const manifest = JSON.parse(fs.readFileSync(file, 'utf8'));
  if (manifest.speakingRate !== SPEAKING_RATE) {
    console.error(`${idioma}: speakingRate del manifiesto (${manifest.speakingRate}) ` +
      `!= SPEAKING_RATE (${SPEAKING_RATE}). Regenera el manifiesto.`);
    process.exit(1);
  }
  const dir = path.join(AUDIO, idioma);
  fs.mkdirSync(dir, { recursive: true });
  const missing = manifest.audios.filter(
    (a) => !fs.existsSync(path.join(dir, `${a.id}.mp3`)));
  const chars = missing.reduce((n, a) => n + a.textoVoz.length, 0);
  console.log(`${idioma}: ${manifest.audios.length} audios en el manifiesto, ` +
    `faltan ${missing.length} (${chars} caracteres).`);
  trabajos.push({ idioma, manifest, dir, missing, chars });
}
const total = trabajos.reduce((n, t) => n + t.chars, 0);
console.log(`Total que falta: ${total} caracteres.`);
if (CHECK) process.exit(0);
if (total > MAX_CHARS) {
  console.error(`Más de ${MAX_CHARS} caracteres: no se genera nada.`);
  process.exit(1);
}

const KEY = process.env.GOOGLE_TTS_API_KEY;
if (total > 0 && !KEY) {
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

async function generar({ idioma, manifest, dir, missing }) {
  if (!missing.length) return { ok: 0, failures: [] };
  // Confirma los nombres exactos de las voces del idioma.
  const { voices = [] } = await api('GET', `voices?languageCode=${manifest.languageCode}`);
  const names = new Set(voices.map((v) => v.name));
  for (const [k, name] of Object.entries(manifest.voces)) {
    if (!names.has(name)) throw new FatalError(`La voz ${name} (${idioma}, ${k}) no existe en voices.list.`);
  }
  let ok = 0;
  let done = 0;
  const failures = [];
  let siguiente = 0;
  let turno = 0;
  const trabajador = async () => {
    while (siguiente < missing.length) {
      const a = missing[siguiente++];
      const req = {
        input: { text: a.textoVoz },
        voice: { languageCode: manifest.languageCode, name: a.vozApi },
        audioConfig: { audioEncoding: 'MP3', speakingRate: SPEAKING_RATE },
      };
      let lastErr;
      for (let intento = 0; intento < 2; intento++) {
        try {
          const ahora = Date.now();
          turno = Math.max(turno + PAUSA_MS, ahora);
          await esperar(turno - ahora);
          const data = await api('POST', 'text:synthesize', req);
          fs.writeFileSync(path.join(dir, `${a.id}.mp3`),
            Buffer.from(data.audioContent, 'base64'));
          ok++;
          lastErr = null;
          break;
        } catch (e) {
          if (e instanceof FatalError) throw e;
          lastErr = e;
          if (intento === 0 && /HTTP 429/.test(e.message)) await esperar(ESPERA_429_MS);
        }
      }
      if (lastErr) failures.push(`${idioma} ${a.id} [${a.voz}] "${a.texto}": ${lastErr.message}`);
      if (++done % 50 === 0) console.log(`  ${idioma}: ${done}/${missing.length}…`);
    }
  };
  await Promise.all(Array.from({ length: EN_PARALELO }, trabajador));
  return { ok, failures };
}

// Borra los mp3 que el manifiesto del idioma ya no usa.
function borrarHuerfanos({ idioma, manifest, dir }) {
  if (!manifest.audios.length) return 0;
  const usados = new Set(manifest.audios.map((a) => `${a.id}.mp3`));
  let n = 0;
  for (const f of fs.readdirSync(dir)) {
    if (f.endsWith('.mp3') && !usados.has(f)) {
      fs.unlinkSync(path.join(dir, f));
      n++;
    }
  }
  if (n) console.log(`${idioma}: ${n} mp3 huérfanos borrados.`);
  return n;
}

async function main() {
  const failures = [];
  for (const t of trabajos) {
    const r = await generar(t);
    if (t.missing.length) console.log(`${t.idioma}: generados ${r.ok}/${t.missing.length}.`);
    failures.push(...r.failures);
    borrarHuerfanos(t);
  }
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
