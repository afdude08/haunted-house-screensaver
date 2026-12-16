// Runs the JS port with the same virtual clock/seed as the reference host and prints a trace in the host's log format.
// usage: node test-trace.js <data.json> <bmpdir> <seconds> <stepMs> <W> <H> <seed> > out.txt
const fs = require('fs'), path = require('path');
const { Engine, Scene } = require('./mystery-core.js');
const [dataPath, bmpDir, seconds, stepMs, W, H, seed] = process.argv.slice(2);
const data = JSON.parse(fs.readFileSync(dataPath, 'utf8'));
const sizeCache = {};
const bmpSize = (id) => sizeCache[id] || (sizeCache[id] = (() => { const b = fs.readFileSync(path.join(bmpDir, id + '.bmp')); return { w: b.readInt32LE(18), h: Math.abs(b.readInt32LE(22)) }; })());

let vt = +seed; const t0 = +seed;
const clock = () => vt;
const out = [];
const L = (s) => out.push(String(vt - t0).padStart(8) + ' ' + s);
const hooks = {
  onCreate: (s) => L(`CREATE id=${s.id}`),
  onShow: (s, v) => L(`${v ? 'SHOW' : 'HIDE'} id=${s.id}`),
  onSetSeq: (s, q) => L(`SETSEQ id=${s.id} seq=${q}`),
  onPlaceStep: (s, st, x, y, fr) => L(`PLACE id=${s.id} step=${st} at (${x},${y}) frame=${fr}`),
  onMove: (s, x, y) => L(`MOVE id=${s.id} to (${x},${y}) vis=${s.vis ? 'True' : 'False'}`),
  onDelete: (s) => L(`DELETE id=${s.id}`),
  onSound: (n, s) => L(`SOUND ${n} by id=${s.id}`),
};
const engine = new Engine(data, bmpSize, clock, hooks);
L('--- Initialize');
const scene = new Scene(data, { engine, drawStatic: (id, x, y) => L(`STATIC id=${id} at (${x},${y})`) }, +W, +H, clock, +seed);
L('--- DoDraw loop');
for (let t = 0; t < seconds * 1000; t += +stepMs) { vt += +stepMs; scene.tick(); }
process.stdout.write(out.join('\n') + '\n');
