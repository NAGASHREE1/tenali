import { mkdir, readFile, readdir, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const OUT_DIR = path.join(ROOT, 'dist');
const OUT_FILE = path.join(OUT_DIR, 'tenali-tots.html');
const AUDIO_DIR = path.join(ROOT, 'assets', 'audio');

const [html, css, js, audioFiles] = await Promise.all([
  readFile(path.join(ROOT, 'index.html'), 'utf8'),
  readFile(path.join(ROOT, 'styles.css'), 'utf8'),
  readFile(path.join(ROOT, 'app.js'), 'utf8'),
  readdir(AUDIO_DIR),
]);

const audioMap = {};
for (const file of audioFiles.filter((name) => name.endsWith('.wav')).sort()) {
  const key = file.replace(/\.wav$/, '');
  const data = await readFile(path.join(AUDIO_DIR, file));
  audioMap[key] = `data:audio/wav;base64,${data.toString('base64')}`;
}

if (css.includes('</style')) throw new Error('styles.css contains a closing style tag');
if (js.includes('</script')) throw new Error('app.js contains a closing script tag');

const audioScript = `window.__BEAT_BUDDY_AUDIO__ = ${JSON.stringify(audioMap)};`;

let out = html;
if (!out.includes('<link rel="stylesheet" href="styles.css">')) {
  throw new Error('Could not find stylesheet link in index.html');
}
if (!out.includes('<script src="app.js" defer></script>')) {
  throw new Error('Could not find app script tag in index.html');
}

out = out.replace(
  '<link rel="stylesheet" href="styles.css">',
  `<style>\n${css}\n</style>`
);
out = out.replace(
  '<script src="app.js" defer></script>',
  `<script>\n${audioScript}\n</script>\n<script>\n${js}\n</script>`
);

if (out.includes('href="styles.css"') || out.includes('src="app.js"')) {
  throw new Error('External references were not fully inlined');
}

await mkdir(OUT_DIR, { recursive: true });
await writeFile(OUT_FILE, out, 'utf8');

const sizeMb = (Buffer.byteLength(out) / (1024 * 1024)).toFixed(2);
console.log(`Built ${path.relative(ROOT, OUT_FILE)} (${sizeMb} MB, ${Object.keys(audioMap).length} audio clips embedded)`);
console.log('No audio is played during this build — clips are only read and embedded.');
console.log('Open the HTML directly in a browser, or zip and send it to reviewers.');
