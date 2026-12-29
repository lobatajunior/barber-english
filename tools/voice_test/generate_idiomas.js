// Voice comparator for other languages (private, not part of the app).
// Generates mp3s in web/voice-test/ with Google Cloud Text-to-Speech and
// writes web/voice-test/idiomas.html. Chirp 3 HD voices, 3 female + 3 male
// per language; if a language lacks them, fills with Neural2, then Studio.
//
//   node tools/voice_test/generate_idiomas.js
//
// GOOGLE_TTS_API_KEY must be set; it is only read from the environment and
// is never printed or written. Kept to compare voices again: the page was
// removed from the site, so delete web/voice-test/ after listening (or
// git-ignore its mp3s and copy them to build/web/voice-test/ to publish).

const fs = require('fs');
const path = require('path');

const KEY = process.env.GOOGLE_TTS_API_KEY;
if (!KEY) {
  console.error('GOOGLE_TTS_API_KEY is not set. Aborting.');
  process.exit(1);
}

const OUT_DIR = path.join(__dirname, '..', '..', 'web', 'voice-test');
const API = 'https://texttospeech.googleapis.com/v1';
// Same speed as the English lesson audios (tools/audio/generate_audio.js).
const SPEAKING_RATE = 0.9;
const PER_GENDER = 3;

const IDIOMAS = [
  {
    code: 'it-IT', nombre: 'Italiano',
    frases: ['Mi chiamo Junior.', 'Vivo a Barcellona.',
      'Amo mangiare bene e condividere sorrisi.'],
  },
  {
    code: 'fr-FR', nombre: 'Francés',
    frases: ["Je m'appelle Junior.", "J'habite à Barcelone.",
      "J'adore bien manger et partager des sourires."],
  },
  {
    // Portugués de Brasil (nunca pt-PT).
    code: 'pt-BR', nombre: 'Portugués (Brasil)',
    frases: ['Meu nome é Junior.', 'Moro em Barcelona.',
      'Amo comer bem e compartilhar sorrisos.'],
  },
  {
    code: 'de-DE', nombre: 'Alemán',
    frases: ['Ich heiße Junior.', 'Ich wohne in Barcelona.',
      'Ich liebe gutes Essen und teile gern ein Lächeln.'],
  },
];

// Preferred Chirp 3 HD voices (Leda and Puck = the English app voices).
const PREFERRED = {
  FEMALE: ['Leda', 'Aoede', 'Kore'],
  MALE: ['Puck', 'Charon', 'Fenrir'],
};
// Fallback families, most natural first.
const FAMILIAS = ['Chirp3-HD', 'Neural2', 'Studio'];

async function api(method, endpoint, body) {
  const res = await fetch(`${API}/${endpoint}`, {
    method,
    headers: { 'x-goog-api-key': KEY, 'Content-Type': 'application/json' },
    body: body ? JSON.stringify(body) : undefined,
  });
  const text = await res.text();
  if (!res.ok) {
    let msg = text;
    try { msg = JSON.parse(text).error.message; } catch (_) {}
    throw new Error(`HTTP ${res.status}: ${msg}`);
  }
  return JSON.parse(text);
}

const familia = (name) => FAMILIAS.find((f) => name.includes(`-${f}-`));
const corto = (name) => name.split('-').pop();

async function elegirVoces(code, notas) {
  const { voices = [] } = await api('GET', `voices?languageCode=${code}`);
  const delIdioma = voices.filter((v) => v.languageCodes.includes(code) &&
    v.name.startsWith(`${code}-`) && familia(v.name));
  const elegidas = [];
  for (const gender of ['FEMALE', 'MALE']) {
    const deGenero = delIdioma.filter((v) => v.ssmlGender === gender);
    const out = [];
    for (const n of PREFERRED[gender]) {
      const v = deGenero.find((x) => familia(x.name) === 'Chirp3-HD' && corto(x.name) === n);
      if (v) out.push(v);
    }
    for (const f of FAMILIAS) {
      for (const v of deGenero.filter((x) => familia(x.name) === f)) {
        if (out.length >= PER_GENDER) break;
        if (!out.includes(v)) out.push(v);
      }
    }
    const nc = out.filter((v) => familia(v.name) !== 'Chirp3-HD');
    if (nc.length) notas.push(`${code} ${gender}: sin bastantes Chirp 3 HD, se usan ${nc.map((v) => v.name).join(', ')}`);
    if (out.length < PER_GENDER) notas.push(`${code} ${gender}: solo ${out.length} voces disponibles`);
    for (const v of out) elegidas.push({ name: v.name, gender });
  }
  return elegidas;
}

function esc(s) {
  return s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

function buildHtml(resultados) {
  let body = '';
  for (const idioma of resultados) {
    body += `<h2>${esc(idioma.nombre)} <span>${esc(idioma.code)}</span></h2>\n`;
    for (const [gender, label] of [['FEMALE', 'Mujer'], ['MALE', 'Hombre']]) {
      for (const v of idioma.voces.filter((x) => x.gender === gender && x.files.length)) {
        body += `<section class="voice">\n<h3>${esc(corto(v.name))} · ${label}` +
          ` <span>${esc(v.name)}</span></h3>\n`;
        for (const f of v.files) {
          body += `<div class="phrase"><p>${esc(f.text)}</p>` +
            `<audio controls preload="none" src="${esc(f.file)}"></audio></div>\n`;
        }
        body += '</section>\n';
      }
    }
  }
  return `<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex, nofollow">
<title>Comparador de voces: otros idiomas (privado)</title>
<style>
  body { margin: 0; background: #080808; color: #EDEDED;
         font-family: system-ui, -apple-system, Roboto, sans-serif; line-height: 1.4; }
  main { max-width: 640px; margin: 0 auto; padding: 20px 16px 60px; }
  h1 { font-size: 1.5rem; margin: 0 0 4px; }
  .sub { color: #9A9A9A; margin: 0 0 16px; font-size: .95rem; }
  h2 { color: #00E676; font-size: 1.3rem; margin: 36px 0 8px;
       border-bottom: 1px solid #00E67655; padding-bottom: 6px; }
  h2 span { color: #8A8A8A; font-weight: 400; font-size: .85rem; }
  .voice { background: #141414; border: 1px solid #222; border-radius: 14px;
           padding: 14px; margin: 14px 0; }
  h3 { margin: 0 0 8px; font-size: 1.1rem; }
  h3 span { display: block; color: #8A8A8A; font-weight: 400; font-size: .8rem; }
  .phrase { padding: 10px 0; border-top: 1px solid #222; }
  .phrase:first-of-type { border-top: 0; }
  .phrase p { margin: 0 0 8px; font-size: 1.05rem; }
  audio { width: 100%; height: 54px; accent-color: #00E676; }
</style>
</head>
<body>
<main>
<h1>Comparador de voces: otros idiomas (privado)</h1>
<p class="sub">Google Cloud TTS · velocidad ${SPEAKING_RATE}</p>
${body}</main>
</body>
</html>
`;
}

async function main() {
  fs.mkdirSync(OUT_DIR, { recursive: true });
  const notas = [];
  const fallos = [];
  const resultados = [];
  let count = 0;

  for (const idioma of IDIOMAS) {
    let voces = [];
    try {
      voces = await elegirVoces(idioma.code, notas);
    } catch (e) {
      fallos.push(`${idioma.code} voices.list: ${e.message}`);
    }
    const r = { ...idioma, voces: [] };
    resultados.push(r);
    for (const v of voces) {
      const rv = { ...v, files: [] };
      r.voces.push(rv);
      for (let i = 0; i < idioma.frases.length; i++) {
        const file = `${idioma.code.toLowerCase()}_${corto(v.name).toLowerCase()}_f${i + 1}.mp3`;
        try {
          const data = await api('POST', 'text:synthesize', {
            input: { text: idioma.frases[i] },
            voice: { languageCode: idioma.code, name: v.name },
            audioConfig: { audioEncoding: 'MP3', speakingRate: SPEAKING_RATE },
          });
          fs.writeFileSync(path.join(OUT_DIR, file), Buffer.from(data.audioContent, 'base64'));
          rv.files.push({ text: idioma.frases[i], file });
          count++;
        } catch (e) {
          fallos.push(`${v.name} / "${idioma.frases[i]}": ${e.message}`);
        }
      }
    }
  }

  fs.writeFileSync(path.join(OUT_DIR, 'idiomas.html'), buildHtml(resultados));

  for (const r of resultados) {
    console.log(`${r.code}:`);
    for (const v of r.voces) {
      console.log(`  ${v.name} (${v.gender === 'FEMALE' ? 'mujer' : 'hombre'}): ${v.files.length}/${r.frases.length}`);
    }
  }
  console.log(`Audios: ${count}`);
  console.log(notas.length ? 'Notas:\n  ' + notas.join('\n  ') : 'Notas: todas Chirp 3 HD');
  console.log(fallos.length ? 'Fallos:\n  ' + fallos.join('\n  ') : 'Fallos: ninguno');
}

main().catch((e) => {
  console.error('Fatal: ' + e.message);
  process.exit(1);
});
