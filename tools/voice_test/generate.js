// Voice comparator generator (private, not part of the app). Kept to compare
// voices for other languages; the page it creates (web/voice-test/) was
// removed from the site, so delete that folder again after listening.
// Generates mp3s in web/voice-test/ with Google Cloud Text-to-Speech
// (Chirp 3 HD, en-US) and writes web/voice-test/index.html.
//
// Usage: GOOGLE_TTS_API_KEY must be set in the environment.
//   node tools/voice_test/generate.js
// The key is only read from the environment; it is never printed or written.

const fs = require('fs');
const path = require('path');

const KEY = process.env.GOOGLE_TTS_API_KEY;
if (!KEY) {
  console.error('GOOGLE_TTS_API_KEY is not set. Aborting.');
  process.exit(1);
}

const OUT_DIR = path.join(__dirname, '..', '..', 'web', 'voice-test');
const API = 'https://texttospeech.googleapis.com/v1';

const PHRASES = [
  'Good morning! Welcome.',
  'Can I get you a coffee?',
  'Just a trim. Don\'t take too much off.',
  'How long does it take?',
  'Do you feel like going out?',
  'I\'m running ten minutes late.',
];

// Preferred voices; if one is missing from the API list, another
// Chirp 3 HD voice of the same gender fills the slot.
const PREFERRED = {
  FEMALE: ['Aoede', 'Kore', 'Leda'],
  MALE: ['Charon', 'Puck', 'Fenrir'],
};
const PER_GENDER = 3;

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

function shortName(voiceName) {
  // en-US-Chirp3-HD-Aoede -> Aoede
  return voiceName.split('-').pop();
}

async function pickVoices() {
  const { voices = [] } = await api('GET', 'voices?languageCode=en-US');
  const chirp = voices.filter((v) => v.name.startsWith('en-US-Chirp3-HD-'));
  const picked = [];
  for (const gender of ['FEMALE', 'MALE']) {
    const ofGender = chirp.filter((v) => v.ssmlGender === gender);
    const chosen = [];
    for (const n of PREFERRED[gender]) {
      const v = ofGender.find((x) => shortName(x.name) === n);
      if (v) chosen.push(v);
    }
    for (const v of ofGender) {
      if (chosen.length >= PER_GENDER) break;
      if (!chosen.includes(v)) chosen.push(v);
    }
    for (const v of chosen.slice(0, PER_GENDER)) {
      picked.push({ name: v.name, short: shortName(v.name), gender });
    }
  }
  return picked;
}

function slug(i) {
  return `f${i + 1}`;
}

function esc(s) {
  return s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

function buildHtml(results) {
  const groups = [
    ['FEMALE', 'Voces de mujer'],
    ['MALE', 'Voces de hombre'],
  ];
  let body = '';
  for (const [gender, label] of groups) {
    const voices = results.filter((r) => r.gender === gender && r.files.length);
    if (!voices.length) continue;
    body += `<h2>${label}</h2>\n`;
    for (const v of voices) {
      body += `<section class="voice">\n<h3>${esc(v.short)} <span>${esc(v.name)}</span></h3>\n`;
      for (const f of v.files) {
        body += `<div class="phrase"><p>${esc(f.text)}</p>` +
          `<audio controls preload="none" src="${esc(f.file)}"></audio></div>\n`;
      }
      body += '</section>\n';
    }
  }
  return `<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex, nofollow">
<title>Comparador de voces (privado)</title>
<style>
  body { margin: 0; background: #080808; color: #EDEDED;
         font-family: system-ui, -apple-system, Roboto, sans-serif; line-height: 1.4; }
  main { max-width: 640px; margin: 0 auto; padding: 20px 16px 60px; }
  h1 { font-size: 1.5rem; margin: 0 0 4px; }
  .sub { color: #9A9A9A; margin: 0 0 16px; font-size: .95rem; }
  h2 { color: #00E676; font-size: 1.25rem; margin: 32px 0 8px;
       border-bottom: 1px solid #00E67655; padding-bottom: 6px; }
  .voice { background: #141414; border: 1px solid #222; border-radius: 14px;
           padding: 14px; margin: 14px 0; }
  h3 { margin: 0 0 8px; font-size: 1.15rem; }
  h3 span { color: #8A8A8A; font-weight: 400; font-size: .8rem; margin-left: 6px; }
  .phrase { padding: 10px 0; border-top: 1px solid #222; }
  .phrase:first-of-type { border-top: 0; }
  .phrase p { margin: 0 0 8px; font-size: 1.05rem; }
  audio { width: 100%; height: 54px; accent-color: #00E676; }
</style>
</head>
<body>
<main>
<h1>Comparador de voces (privado)</h1>
<p class="sub">Google Cloud TTS · Chirp 3 HD · inglés de EE. UU.</p>
${body}</main>
</body>
</html>
`;
}

async function main() {
  fs.mkdirSync(OUT_DIR, { recursive: true });
  const voices = await pickVoices();
  const results = [];
  const failures = [];
  let count = 0;

  for (const v of voices) {
    const r = { ...v, files: [] };
    results.push(r);
    for (let i = 0; i < PHRASES.length; i++) {
      const file = `${v.short.toLowerCase()}_${slug(i)}.mp3`;
      try {
        const data = await api('POST', 'text:synthesize', {
          input: { text: PHRASES[i] },
          voice: { languageCode: 'en-US', name: v.name },
          audioConfig: { audioEncoding: 'MP3' },
        });
        fs.writeFileSync(path.join(OUT_DIR, file), Buffer.from(data.audioContent, 'base64'));
        r.files.push({ text: PHRASES[i], file });
        count++;
      } catch (e) {
        failures.push(`${v.name} / "${PHRASES[i]}": ${e.message}`);
      }
    }
  }

  fs.writeFileSync(path.join(OUT_DIR, 'index.html'), buildHtml(results));

  console.log('Voices:');
  for (const r of results) {
    console.log(`  ${r.name} (${r.gender === 'FEMALE' ? 'mujer' : 'hombre'}): ${r.files.length}/${PHRASES.length}`);
  }
  console.log(`Audios generated: ${count}`);
  if (failures.length) {
    console.log('Failures:');
    for (const f of failures) console.log('  ' + f);
  } else {
    console.log('Failures: none');
  }
}

main().catch((e) => {
  console.error('Fatal: ' + e.message);
  process.exit(1);
});
