// scenery.js - everything that never moves. Drawn ONCE into cached layers (see engine.js),
// so the per-frame cost is a few drawImage calls no matter how detailed the house is.
// All coordinates are in 3840x2160 "design space"; the caller sets the canvas transform.
(function () {
  'use strict';
  const HH = window.HH;
  const { TAU } = HH;
  const S = (HH.scenery = {});
  const OUT = '#0a1230'; // cartoon outline colour

  // ---- House geometry ----
  // The house is authored in "reference units" (axis x=1000, ground line y=975) and mapped into
  // the 3840x2160 design space with the uniform scale K. Windows are listed once here; the static
  // art (frames) and the animated glow (actors.js) both read S.layout.windows.
  const K = 1.9;
  const X = (x) => 1920 + (x - 1000) * K;
  const Y = (y) => 1720 + (y - 975) * K;
  S.TRIM = '#6b78ac';
  S.K = K; S.X = X; S.Y = Y;

  // lit: which windows glow. Flip a flag (or add `dark: false`) to light or darken any window.
  const REF_WINDOWS = [];
  const pair = (w, litRight) => { // left window is always dark; the right-hand twin optionally lit
    REF_WINDOWS.push({ ...w, dark: true });
    REF_WINDOWS.push({ ...w, x: w.shape === 'round' ? w.x : 2000 - w.x - w.w, dark: !litRight });
  };
  pair({ x: 748, y: 650, w: 100, h: 85, shape: 'rect', cols: 2, rows: 2 }, true);   // 2nd floor
  pair({ x: 722, y: 840, w: 156, h: 128, shape: 'rect', cols: 3, rows: 1 }, true);  // wide ground-floor
  pair({ x: 545, y: 848, w: 100, h: 78, shape: 'rect', cols: 2, rows: 2 }, true);   // wing
  pair({ x: 786, y: 508, w: 52, h: 70, shape: 'arch', cols: 1, rows: 1 }, true);    // side dormers
  REF_WINDOWS.push({ x: 945, y: 658, w: 110, h: 92, shape: 'rect', cols: 2, rows: 2, dark: true });  // centre 2nd floor
  REF_WINDOWS.push({ x: 968, y: 470, w: 64, h: 120, shape: 'arch', cols: 1, rows: 1, dark: true, never: true });  // centre dormer (bats emerge here), never lit
  REF_WINDOWS.push({ x: 1000, y: 824, w: 24, h: 24, shape: 'round', cols: 1, rows: 1, dark: false, always: true }); // porch lamp, always on

  S.layout = {
    groundLine: 1720,
    belfry: { x: X(1000), y: Y(530) },   // dark centre-dormer window: the bat burst starts here
    perch: null,                          // set while the right tree is generated (owl sits here)
    refWindows: REF_WINDOWS,
    windows: REF_WINDOWS.map((w) => ({ ...w, x: X(w.x), y: Y(w.y), w: w.w * K, h: (w.h || w.w) * K })),
    pumpkins: [{ x: X(905), y: Y(1070), r: 42 }, { x: X(1095), y: Y(1070), r: 36 }],
  };

  S.shapePath = function (win) {
    const p = new Path2D(), { x, y, w, h } = win;
    if (win.shape === 'round') p.arc(x, y, w / 2, 0, TAU);
    else if (win.shape === 'arch') { p.moveTo(x, y + h); p.lineTo(x, y + w / 2); p.arc(x + w / 2, y + w / 2, w / 2, Math.PI, 0); p.lineTo(x + w, y + h); p.closePath(); }
    else p.rect(x, y, w, h);
    return p;
  };

  // ---- Small drawing helpers ----
  const poly = (pts) => { const p = new Path2D(); p.moveTo(pts[0][0], pts[0][1]); for (let i = 1; i < pts.length; i++) p.lineTo(pts[i][0], pts[i][1]); p.closePath(); return p; };
  const rectPath = (x, y, w, h) => { const p = new Path2D(); p.rect(x, y, w, h); return p; };
  const outline = (g, path, w = 6, col = OUT) => { g.lineWidth = w; g.strokeStyle = col; g.lineJoin = 'round'; g.stroke(path); };
  const bboxOf = (pts) => {
    let x0 = 1e9, y0 = 1e9, x1 = -1e9, y1 = -1e9;
    for (const [x, y] of pts) { x0 = Math.min(x0, x); y0 = Math.min(y0, y); x1 = Math.max(x1, x); y1 = Math.max(y1, y); }
    return { x: x0, y: y0, w: x1 - x0, h: y1 - y0 };
  };

  // ---- House materials (all drawn in reference units, see S.layout above) ----
  const TRIM = S.TRIM, TRIM_HI = '#93a0d6', TRIM_LO = '#434d80';
  let DIM = 0; // extra darkening on the left half so the house reads as lit from the moon side

  const thinOutline = (g, path) => { g.lineWidth = 1.8; g.lineJoin = 'round'; g.strokeStyle = 'rgba(8,12,38,0.8)'; g.stroke(path); };

  /** Pale grey clapboard siding: every board is its own strip with a lit top edge, a shadow line below it and staggered end joints. */
  function siding(g, path, bb) {
    g.save(); g.clip(path);
    const gr = g.createLinearGradient(0, bb.y, 0, bb.y + bb.h);
    gr.addColorStop(0, '#b6bcd9'); gr.addColorStop(1, '#787ea3');
    g.fillStyle = gr; g.fillRect(bb.x, bb.y, bb.w, bb.h);
    const bh = 8.5, rj = HH.rng((bb.x * 31 + bb.y * 17) | 0);
    for (let yy = bb.y + 4, i = 0; yy < bb.y + bb.h; yy += bh, i++) {
      g.fillStyle = i & 1 ? 'rgba(255,255,255,0.045)' : 'rgba(10,14,50,0.05)'; g.fillRect(bb.x, yy, bb.w, bh);          // alternate board tone
      const bg = g.createLinearGradient(0, yy, 0, yy + bh); bg.addColorStop(0, 'rgba(255,255,255,0.10)'); bg.addColorStop(0.55, 'rgba(255,255,255,0)'); bg.addColorStop(1, 'rgba(10,14,60,0.20)');
      g.fillStyle = bg; g.fillRect(bb.x, yy, bb.w, bh);                                                                      // each board is lit on top, shaded underneath
      g.fillStyle = 'rgba(24,30,72,0.42)'; g.fillRect(bb.x, yy + bh - 1.5, bb.w, 1.5);                                       // shadow line under the board
      g.fillStyle = 'rgba(255,255,255,0.2)'; g.fillRect(bb.x, yy, bb.w, 0.7);                                                // highlight on the lip
      for (let jx = bb.x + rj() * 90; jx < bb.x + bb.w; jx += 78 + rj() * 60) { g.fillStyle = 'rgba(20,26,64,0.22)'; g.fillRect(jx, yy, 0.8, bh - 1.5); }   // staggered butt joints
    }
    if (DIM) { g.fillStyle = `rgba(4,8,30,${DIM})`; g.fillRect(bb.x, bb.y, bb.w, bb.h); }
    g.restore();
    thinOutline(g, path);
  }

  /** Blue-grey painted trim / cornice. */
  function trim(g, path, bb) {
    g.save(); g.clip(path);
    const gr = g.createLinearGradient(0, bb.y, 0, bb.y + bb.h);
    gr.addColorStop(0, TRIM_HI); gr.addColorStop(0.5, TRIM); gr.addColorStop(1, TRIM_LO);
    g.fillStyle = gr; g.fillRect(bb.x, bb.y, bb.w, bb.h);
    g.fillStyle = 'rgba(255,255,255,0.32)'; g.fillRect(bb.x, bb.y, bb.w, Math.min(1.3, bb.h / 3));                  // bevel: lit top edge
    g.fillStyle = 'rgba(0,0,40,0.38)'; g.fillRect(bb.x, bb.y + bb.h - Math.min(1.3, bb.h / 3), bb.w, Math.min(1.3, bb.h / 3));   // and shaded bottom edge
    if (DIM) { g.fillStyle = `rgba(4,8,30,${DIM})`; g.fillRect(bb.x, bb.y, bb.w, bb.h); }
    g.restore();
    thinOutline(g, path);
  }
  /** A row of dentils (small blocks) under a cornice. */
  function dentils(g, x, y, w, h) {
    for (let dx = x + 2; dx + 5 < x + w; dx += 9) {
      g.fillStyle = TRIM_HI; g.fillRect(dx, y, 5, h);
      g.fillStyle = 'rgba(0,0,40,0.3)'; g.fillRect(dx, y + h - 1.4, 5, 1.4); g.fillRect(dx + 4.2, y, 0.8, h);
      g.strokeStyle = 'rgba(8,12,38,0.6)'; g.lineWidth = 0.6; g.strokeRect(dx, y, 5, h);
    }
  }
  const trimRect = (g, x, y, w, h) => trim(g, rectPath(x, y, w, h), { x, y, w, h });

  /** Dark slate roof with fish-scale shingles. */
  function slate(g, path, bb, r) {
    g.save(); g.clip(path);
    const gr = g.createLinearGradient(bb.x, 0, bb.x + bb.w, 0);
    gr.addColorStop(0, '#1e2340'); gr.addColorStop(1, '#333a5a');
    g.fillStyle = gr; g.fillRect(bb.x, bb.y, bb.w, bb.h);
    const rowH = 6, colW = 11;
    g.lineWidth = 1;
    for (let y = bb.y - rowH, ri = 0; y < bb.y + bb.h + rowH; y += rowH, ri++) {
      const off = ri & 1 ? colW / 2 : 0;
      for (let x = bb.x - colW; x < bb.x + bb.w + colW; x += colW) {
        g.beginPath(); g.arc(x + off, y, colW / 2, 0, Math.PI); g.closePath();
        g.fillStyle = `hsla(226,${16 + ((r() * 8) | 0)}%,${17 + r() * 9}%,0.55)`; g.fill();
        g.strokeStyle = 'rgba(128,140,214,0.24)'; g.stroke();
      }
    }
    g.strokeStyle = 'rgba(140,152,225,0.5)'; g.lineWidth = 1.6; g.stroke(path);                                    // lead flashing along the roof edges
    const sh = g.createLinearGradient(0, bb.y, 0, bb.y + bb.h); // soft shadow under the cornice above
    sh.addColorStop(0, 'rgba(0,0,20,0.35)'); sh.addColorStop(0.25, 'rgba(0,0,20,0)');
    g.fillStyle = sh; g.fillRect(bb.x, bb.y, bb.w, bb.h);
    g.restore();
    thinOutline(g, path);
  }

  // =====================================================================================
  //  SKY: gradient, stars, moon + glow
  // =====================================================================================
  S.drawSky = function (g, world, moonSprite, glowSprite) {
    const cfg = HH.config, m = cfg.moon;
    const W = world.x1 - world.x0, H = world.y1 - world.y0;
    let gr = g.createLinearGradient(0, world.y0, 0, 1760);
    gr.addColorStop(0, '#000000'); gr.addColorStop(0.6, '#000001'); gr.addColorStop(0.9, '#010104'); gr.addColorStop(1, '#02030a');   // black sky, like the classic
    g.fillStyle = gr; g.fillRect(world.x0, world.y0, W, H);

    // Static stars (the twinkling ones are animated separately in actors.js)
    const r = HH.rng(4242), n = Math.round((W * H) / 42000);   // classic Mystery: a black sky with just a scattering of stars
    for (let i = 0; i < n; i++) {
      const x = world.x0 + r() * W, y = world.y0 + r() * (1600 - world.y0);
      const fade = HH.clamp((1600 - y) / 500, 0.15, 1), k = Math.pow(r(), 3);
      const a = (0.25 + 0.75 * k) * fade, sz = 0.9 + k * 2.2;
      const tint = r() < 0.2 ? '255,236,200' : r() < 0.5 ? '200,220,255' : '255,255,255';
      g.fillStyle = `rgba(${tint},${a.toFixed(3)})`;
      g.fillRect(x, y, sz, sz);
    }

    // (the moon and its glow are animated - see Engine.drawMoon)
  };

  // =====================================================================================
  //  GROUND + HOUSE  (transparent layer that sits in front of the sky)
  // =====================================================================================
  S.groundY = (x) => 1706 + 16 * Math.sin(x / 260) + 9 * Math.sin(x / 71 + 2);

  // =====================================================================================
  //  LANDSCAPE: soil, leaf litter, dead grass, twigs, faceted rocks (drawn once into cached layers)
  // =====================================================================================
  const AUTUMN = [[8, 55, 24], [14, 60, 27], [20, 62, 26], [26, 58, 28], [34, 52, 26], [42, 48, 24], [5, 45, 20], [24, 35, 20], [30, 30, 16], [12, 40, 17]];   // hue, sat, light of dead leaves at night

  /** One fallen leaf. kind 0 = plain oval, 1 = lobed oak leaf, 2 = five-pointed maple leaf. */
  function leaf(g, x, y, s, rot, kind, col, squash, r) {
    const [h, sa, li] = col, ptsL = [], ptsR = [];
    g.save(); g.translate(x, y); g.scale(1, squash); g.rotate(rot);
    let outline;
    if (kind === 2) {                                                    // maple: alternating outer points and notches
      const P = []; const n = 5, ro = s * 0.55, ri = s * 0.24;
      for (let i = 0; i < n * 2; i++) { const a = -Math.PI / 2 + (i / (n * 2)) * TAU, rr = i % 2 ? ri : ro * (i === 0 ? 1.1 : 1); P.push([Math.cos(a) * rr, Math.sin(a) * rr]); }
      P.push([0, s * 0.5]); outline = P;
    } else {
      const N = 14; const lobes = kind === 1 ? 3 + ((r() * 2) | 0) : 0;
      for (let i = 0; i <= N; i++) {
        const t = i / N, hw = s * 0.36 * Math.sin(Math.PI * Math.pow(t, 0.85)) * (kind === 1 ? 0.72 + 0.28 * Math.cos(t * Math.PI * 2 * lobes) : 1);
        ptsL.push([t * s, -hw]); ptsR.push([t * s, hw]);
      }
      outline = ptsL.concat(ptsR.reverse());
      outline = outline.map((q) => [q[0] - s * 0.5, q[1]]);
    }
    g.beginPath(); outline.forEach((q, i) => { if (i) g.lineTo(q[0], q[1]); else g.moveTo(q[0], q[1]); }); g.closePath();
    g.fillStyle = `hsl(${h + (r() - 0.5) * 8},${sa}%,${li + (r() - 0.5) * 5}%)`; g.fill();
    g.strokeStyle = `hsla(${h},${sa}%,${Math.max(5, li - 12)}%,0.9)`; g.lineWidth = Math.max(0.8, s * 0.045); g.lineJoin = 'round'; g.stroke();
    if (s > 12) {                                                        // midrib and veins
      g.strokeStyle = `hsla(${h + 6},${sa - 8}%,${li + 13}%,0.55)`; g.lineWidth = Math.max(0.6, s * 0.03);
      g.beginPath();
      if (kind === 2) { g.moveTo(0, s * 0.5); g.lineTo(0, -s * 0.5); for (const a of [-0.9, -0.4, 0.4, 0.9]) { g.moveTo(0, s * 0.05); g.lineTo(Math.sin(a) * s * 0.4, -Math.cos(a) * s * 0.4 + s * 0.05); } }
      else { g.moveTo(-s * 0.5, 0); g.lineTo(s * 0.5, 0); for (let k = 1; k < 5; k++) { const vx = -s * 0.5 + (k / 5.2) * s; g.moveTo(vx, 0); g.lineTo(vx + s * 0.1, -s * 0.2 * Math.sin(Math.PI * k / 5.2)); g.moveTo(vx, 0); g.lineTo(vx + s * 0.1, s * 0.2 * Math.sin(Math.PI * k / 5.2)); } }
      g.stroke();
    }
    g.restore();
  }

  /** A tuft of dead grass: a few curved blades. */
  function grassTuft(g, x, y, h, r, tone) {
    const n = 5 + ((r() * 5) | 0);
    g.lineCap = 'round';
    for (let i = 0; i < n; i++) {
      const a = -Math.PI / 2 + (r() - 0.5) * 1.1, len = h * (0.55 + r() * 0.6), bend = (r() - 0.5) * 0.9;
      const x1 = x + (r() - 0.5) * 8, ex = x1 + Math.cos(a + bend) * len, ey = y + Math.sin(a + bend) * len, cx = x1 + Math.cos(a) * len * 0.55, cy = y + Math.sin(a) * len * 0.55;
      g.strokeStyle = `hsl(${38 + tone * 14 - r() * 12},${22 + r() * 18}%,${13 + r() * 14}%)`; g.lineWidth = 1.1 + r() * 1.3;
      g.beginPath(); g.moveTo(x1, y); g.quadraticCurveTo(cx, cy, ex, ey); g.stroke();
    }
  }

  function twigOnGround(g, x, y, len, r) {
    let a = r() * TAU, cx = x, cy = y;
    g.strokeStyle = `hsl(${22 + r() * 10},${20 + r() * 12}%,${10 + r() * 8}%)`; g.lineWidth = 1.2 + r() * 1.6; g.lineCap = 'round';
    g.beginPath(); g.moveTo(cx, cy);
    for (let i = 0; i < 4; i++) { a += (r() - 0.5) * 0.7; cx += Math.cos(a) * len / 4; cy += Math.sin(a) * len / 4 * 0.5; g.lineTo(cx, cy); }
    g.stroke();
    g.lineWidth *= 0.6; g.beginPath(); g.moveTo(x + (cx - x) * 0.5, y + (cy - y) * 0.5); g.lineTo(x + (cx - x) * 0.5 + Math.cos(a + 0.9) * len * 0.3, y + (cy - y) * 0.5 + Math.sin(a + 0.9) * len * 0.15); g.stroke();
  }

  function drawLawn(g, world) {
    const r = HH.rng(99), x0 = world.x0, x1 = world.x1, W = x1 - x0;
    // soil
    g.beginPath(); g.moveTo(x0, world.y1 + 10);
    for (let x = x0; x <= x1; x += 12) g.lineTo(x, S.groundY(x));
    g.lineTo(x1, world.y1 + 10); g.closePath();
    const gr = g.createLinearGradient(0, 1680, 0, 2160);
    gr.addColorStop(0, '#1c1512'); gr.addColorStop(0.35, '#140f0c'); gr.addColorStop(1, '#0b0705');
    g.fillStyle = gr; g.fill();
    // fine soil grain
    for (let i = 0; i < 26000; i++) {
      const x = x0 + r() * W, y = 1735 + r() * 470;
      g.fillStyle = r() < 0.5 ? `rgba(60,44,32,${0.10 + r() * 0.14})` : `rgba(0,0,0,${0.15 + r() * 0.2})`;
      const sz = 1 + r() * 2.6; g.fillRect(x, y, sz, sz * 0.7);
    }
    // twigs and grass tufts (far ones small and dark)
    for (let i = 0; i < 260; i++) { const y = 1730 + Math.pow(r(), 0.9) * 450, d = (y - 1700) / 500; twigOnGround(g, x0 + r() * W, y, 24 + d * 90 * (0.5 + r()), r); }
    // leaf litter, back to front. Denser and bigger toward the viewer.
    const leaves = [], area = W * 500, n = Math.round(area / 140);
    for (let i = 0; i < n; i++) {
      const y = 1738 + Math.pow(r(), 1.3) * 460, x = x0 + r() * W, d = Math.max(0, Math.min(1, (y - 1710) / 480));
      leaves.push({ x, y, d });
    }
    // drifts: leaves pile up around the tree trunks and along the house
    for (const [px, py, pr, pn] of [[230, 1880, 300, 420], [3400, 1870, 260, 380], [1240, 1740, 260, 300], [2600, 1740, 260, 300], [1920, 1990, 700, 520]]) {
      for (let i = 0; i < pn; i++) { const a = r() * TAU, rr = Math.sqrt(r()) * pr; leaves.push({ x: px + Math.cos(a) * rr * 1.5, y: py + Math.sin(a) * rr * 0.4, d: Math.max(0, Math.min(1, (py - 1710) / 480)) }); }
    }
    leaves.sort((a, b) => a.y - b.y);
    for (const L of leaves) {
      const s = (11 + L.d * 40) * (0.6 + r() * 0.85), col = AUTUMN[(r() * AUTUMN.length) | 0];
      const dark = 0.55 + 0.45 * L.d;                                                  // far leaves sink into the dark
      leaf(g, L.x, L.y, s, r() * TAU, r() < 0.5 ? 0 : (r() < 0.6 ? 1 : 2), [col[0], col[1] * (0.7 + 0.3 * L.d), col[2] * dark], 0.5 + 0.12 * L.d, r);
    }
    for (let i = 0; i < 420; i++) { const y = 1725 + Math.pow(r(), 0.85) * 470, d = (y - 1700) / 500; grassTuft(g, x0 + r() * W, y, 14 + d * 46, r, d); }
    // mist of moonlight over the yard, and a fade into the dark at the horizon
    const ml = g.createRadialGradient(1920, 1760, 100, 1920, 1900, 1900); ml.addColorStop(0, 'rgba(120,140,200,0.10)'); ml.addColorStop(1, 'rgba(120,140,200,0)');
    g.fillStyle = ml; g.fillRect(x0, 1740, W, 470);
    const hz = g.createLinearGradient(0, 1690, 0, 1830); hz.addColorStop(0, 'rgba(6,9,26,0.6)'); hz.addColorStop(1, 'rgba(6,9,26,0)');
    g.fillStyle = hz; g.fillRect(x0, 1690, W, 140);
  }

  // ---- realistic rocks: every rock is a little height-field lit pixel by pixel (see drawRock) ----
  const rockHash = (x, y, sd) => { let h = Math.imul(x | 0, 374761393) ^ Math.imul(y | 0, 668265263) ^ Math.imul(sd | 0, 2147483647); h = Math.imul(h ^ (h >>> 13), 1274126177); return ((h ^ (h >>> 16)) >>> 0) / 4294967296; };
  const rockNoise = (x, y, sd) => {
    const ix = Math.floor(x), iy = Math.floor(y), fx = x - ix, fy = y - iy, ux = fx * fx * (3 - 2 * fx), uy = fy * fy * (3 - 2 * fy);
    const a = rockHash(ix, iy, sd), b = rockHash(ix + 1, iy, sd), c = rockHash(ix, iy + 1, sd), d = rockHash(ix + 1, iy + 1, sd);
    return a + (b - a) * ux + (c - a) * uy + (a - b - c + d) * ux * uy;
  };
  const rockFbm = (x, y, sd, oct) => { let t = 0, amp = 0.5, f = 1, n = 0; for (let o = 0; o < oct; o++) { t += amp * rockNoise(x * f, y * f, sd + o * 17); n += amp; f *= 2.07; amp *= 0.5; } return t / n; };
  const ROCK_STONES = [                      // [dark rgb, light rgb]: grey granite, brown sandstone, blue-grey slate, warm limestone
    [[50, 48, 48], [124, 118, 112]], [[58, 44, 34], [138, 108, 78]], [[42, 47, 58], [108, 116, 132]], [[66, 60, 50], [150, 138, 118]],
  ];

  /** A boulder rendered as a height-field: an angular body (intersection of random planes), rough surface, strata, cracks, speckle, moss and lichen,
   *  lit from the upper left with soft ambient occlusion in the crevices. Drawn into a small canvas, then stamped with a contact shadow. */
  function drawRock(g, cx, cy, sz, r) {
    const seed = (r() * 1e6) | 0, stone = ROCK_STONES[(r() * ROCK_STONES.length) | 0], dark = stone[0], light = stone[1];
    const rx = sz * (1.15 + r() * 0.3), ry = sz * (0.7 + r() * 0.18);
    // contact shadow on the ground
    const sh = g.createRadialGradient(cx + sz * 0.12, cy + ry * 0.55, sz * 0.1, cx + sz * 0.12, cy + ry * 0.55, rx * 1.35);
    sh.addColorStop(0, 'rgba(0,0,0,0.62)'); sh.addColorStop(1, 'rgba(0,0,0,0)');
    g.save(); g.translate(cx + sz * 0.12, cy + ry * 0.55); g.scale(1, 0.26); g.translate(-(cx + sz * 0.12), -(cy + ry * 0.55)); g.fillStyle = sh; g.beginPath(); g.arc(cx + sz * 0.12, cy + ry * 0.55, rx * 1.35, 0, TAU); g.fill(); g.restore();

    // angular silhouette: intersection of 7-10 tangent planes
    const planes = [], np = 7 + ((r() * 4) | 0);
    for (let i = 0; i < np; i++) { const a = (i / np) * TAU + (r() - 0.5) * 0.7, d = 0.82 + r() * 0.26; planes.push([Math.cos(a), Math.sin(a), d]); }
    planes.push([0, 1, 0.5 + r() * 0.1]);                                                // flat bed on the ground
    const pad = 6, W = Math.ceil(rx * 2 + pad * 2), H = Math.ceil(ry * 2 + pad * 2), ox = W / 2, oy = H / 2 - ry * 0.12;
    const hgt = new Float32Array(W * H), inside = new Float32Array(W * H);
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      const u = (x - ox) / rx, v = (y - oy) / ry;
      let rho = 0; for (const pl of planes) rho = Math.max(rho, (u * pl[0] + v * pl[1]) / pl[2]);
      const edgeN = (rockFbm(x * 0.07 + seed, y * 0.07, seed, 3) - 0.5) * 0.16;           // chipped, irregular outline
      rho += edgeN;
      const i = y * W + x;
      inside[i] = Math.max(0, Math.min(1, (1 - rho) * Math.min(rx, ry) * 0.5));           // soft 1-2 px antialiased edge
      if (rho >= 1) continue;
      const dome = Math.pow(Math.max(0, 1 - Math.pow(Math.max(rho, 0), 2.4)), 0.55);
      const rough = rockFbm(x * 0.045, y * 0.045, seed + 3, 5) - 0.5;
      const strata = Math.sin((y * 0.11) + rockFbm(x * 0.02, y * 0.02, seed + 9, 2) * 9) * 0.035;
      const crack = Math.pow(1 - Math.abs(2 * rockFbm(x * 0.03 + 40, y * 0.03, seed + 21, 4) - 1), 20);
      hgt[i] = dome * 0.62 + rough * 0.34 + strata - crack * 0.12 + rockNoise(x * 0.5, y * 0.5, seed + 31) * 0.012;
    }
    const cv = HH.makeCanvas(W, H), cg = cv.getContext('2d'), im = cg.createImageData(W, H);
    const Lx = -0.55, Ly = -0.68, Lz = 0.48, K = Math.max(0.8, 55 / sz);                  // light from the upper left; bigger slopes on small rocks
    for (let y = 1; y < H - 1; y++) for (let x = 1; x < W - 1; x++) {
      const i = y * W + x; if (inside[i] <= 0) continue;
      const dx = (hgt[i + 1] - hgt[i - 1]) * K * sz * 0.5, dy = (hgt[i + W] - hgt[i - W]) * K * sz * 0.5;
      const nl = Math.hypot(dx, dy, 1), nx = -dx / nl, ny = -dy / nl, nz = 1 / nl;
      let lam = Math.max(0, nx * Lx + ny * Ly + nz * Lz) / 0.62;
      const grain = rockFbm(x * 0.18, y * 0.18, seed + 5, 3), mott = rockFbm(x * 0.03, y * 0.03, seed + 7, 3);
      const spk = rockHash(x, y, seed);
      const ao = 0.55 + 0.45 * Math.min(1, Math.max(0, (hgt[i] + 0.12) * 1.7));           // crevices and the foot of the rock are darker
      const edge = Math.min(1, inside[i] * 3);
      let t = Math.min(1, Math.max(0, mott * 1.25 - 0.1 + (grain - 0.5) * 0.5));
      let R = dark[0] + (light[0] - dark[0]) * t, G = dark[1] + (light[1] - dark[1]) * t, B = dark[2] + (light[2] - dark[2]) * t;
      if (spk > 0.985) { R *= 1.5; G *= 1.5; B *= 1.5; } else if (spk < 0.012) { R *= 0.5; G *= 0.5; B *= 0.5; }   // mineral grains
      const up = Math.max(0, -ny) * Math.max(0, nz);
      const moss = Math.max(0, rockFbm(x * 0.05 + 80, y * 0.05, seed + 41, 4) - 0.52) * 4.2 * (0.35 + up);   // moss on the shaded, upward faces
      const lichen = Math.max(0, rockFbm(x * 0.12 + 20, y * 0.12, seed + 51, 3) - 0.66) * 6;
      if (moss > 0) { const m = Math.min(0.75, moss); R += (50 - R) * m; G += (66 - G) * m; B += (34 - B) * m; }
      if (lichen > 0) { const m = Math.min(0.6, lichen); R += (158 - R) * m; G += (162 - G) * m; B += (136 - B) * m; }
      const light1 = 0.26 + 0.9 * lam, spec = 0;
      const o = i * 4;
      im.data[o] = Math.min(255, R * light1 * ao * (0.85 + 0.15 * edge) + spec * 150); im.data[o + 1] = Math.min(255, G * light1 * ao * (0.85 + 0.15 * edge) + spec * 160); im.data[o + 2] = Math.min(255, B * light1 * ao * (0.85 + 0.15 * edge) + spec * 190 + 4);
      im.data[o + 3] = Math.min(255, inside[i] * 255 * 1.6);
    }
    cg.putImageData(im, 0, 0);
    g.drawImage(cv, cx - ox, cy - oy);
  }

  function windowFrame(g, w) {
    const p = S.shapePath(w), left = w.shape === 'round' ? w.x - w.w / 2 : w.x, top = w.shape === 'round' ? w.y - w.w / 2 : w.y, h = w.shape === 'round' ? w.w : w.h;
    if (w.shape === 'rect') {                                                       // casing, lintel and cap behind the glass
      trimRect(g, w.x - 8, w.y - 8, w.w + 16, w.h + 12);
      trimRect(g, w.x - 13, w.y - 17, w.w + 26, 8);
      trimRect(g, w.x - 16, w.y - 22, w.w + 32, 5);
    }
    const gl = g.createLinearGradient(left, top, left + w.w, top + h);
    gl.addColorStop(0, '#1b2246'); gl.addColorStop(0.5, '#0a0e24'); gl.addColorStop(1, '#141a38');
    g.fillStyle = gl; g.fill(p);
    if (w.shape !== 'round') {                                                      // panes: inset sash, a glint of reflection in each
      const cw = w.w / w.cols, ch = h / w.rows;
      for (let i = 0; i < w.cols; i++) for (let j = 0; j < w.rows; j++) {
        const cx = left + i * cw, cy = top + j * ch;
        g.save(); g.clip(p);
        g.fillStyle = 'rgba(170,190,255,0.075)'; g.beginPath(); g.moveTo(cx + 3, cy + 3); g.lineTo(cx + cw * 0.62, cy + 3); g.lineTo(cx + 3, cy + ch * 0.66); g.closePath(); g.fill();
        g.fillStyle = 'rgba(170,190,255,0.04)'; g.beginPath(); g.moveTo(cx + cw * 0.7, cy + ch - 3); g.lineTo(cx + cw - 3, cy + ch * 0.55); g.lineTo(cx + cw - 3, cy + ch - 3); g.closePath(); g.fill();
        g.strokeStyle = 'rgba(120,140,215,0.4)'; g.lineWidth = 1; g.strokeRect(cx + 2.5, cy + 2.5, cw - 5, ch - 5);
        g.restore();
      }
    }
    g.strokeStyle = TRIM; g.lineWidth = w.shape === 'round' ? 4 : 7; g.lineJoin = 'round'; g.stroke(p);
    g.strokeStyle = 'rgba(8,12,38,0.7)'; g.lineWidth = 1.5; g.stroke(p);
    g.strokeStyle = TRIM; g.lineWidth = 3.5;
    for (let i = 1; i < w.cols; i++) { g.beginPath(); g.moveTo(left + (w.w * i) / w.cols, top); g.lineTo(left + (w.w * i) / w.cols, top + h); g.stroke(); }
    for (let j = 1; j < w.rows; j++) { g.beginPath(); g.moveTo(left, top + (h * j) / w.rows); g.lineTo(left + w.w, top + (h * j) / w.rows); g.stroke(); }
    g.strokeStyle = 'rgba(180,195,245,0.4)'; g.lineWidth = 0.9;                     // bevel highlight on the bars
    for (let i = 1; i < w.cols; i++) { g.beginPath(); g.moveTo(left + (w.w * i) / w.cols - 1.2, top); g.lineTo(left + (w.w * i) / w.cols - 1.2, top + h); g.stroke(); }
    for (let j = 1; j < w.rows; j++) { g.beginPath(); g.moveTo(left, top + (h * j) / w.rows - 1.2); g.lineTo(left + w.w, top + (h * j) / w.rows - 1.2); g.stroke(); }
    if (w.shape === 'rect') {
      trimRect(g, w.x - 8, w.y + w.h + 2, w.w + 16, 6);                             // sill
      for (const sx of [w.x - 4, w.x + w.w - 2]) { const br = poly([[sx, w.y + w.h + 8], [sx + 6, w.y + w.h + 8], [sx + 3, w.y + w.h + 18]]); g.fillStyle = TRIM_LO; g.fill(br); thinOutline(g, br); }   // sill brackets
    } else if (w.shape === 'arch') {                                                // voussoirs round the arch head
      const cx = w.x + w.w / 2, cy = w.y + w.w / 2, r0 = w.w / 2 + 3, r1 = w.w / 2 + 9;
      g.strokeStyle = TRIM_HI; g.lineWidth = 1.4;
      for (let a = 1; a < 12; a++) { const t = Math.PI + (a / 12) * Math.PI; g.beginPath(); g.moveTo(cx + Math.cos(t) * r0, cy + Math.sin(t) * r0); g.lineTo(cx + Math.cos(t) * r1, cy + Math.sin(t) * r1); g.stroke(); }
      g.strokeStyle = 'rgba(8,12,38,0.55)'; g.lineWidth = 1; g.beginPath(); g.arc(cx, cy, r1, Math.PI, 0); g.stroke();
      g.fillStyle = TRIM_HI; const ks = poly([[cx - 4, cy - r1 - 2], [cx + 4, cy - r1 - 2], [cx + 6, cy - r0 + 2], [cx - 6, cy - r0 + 2]]); g.fill(ks); thinOutline(g, ks);   // keystone
    }
  }

  S.drawHouse = function (g, world) {
    const r = HH.rng(77);
    drawLawn(g, world);

    g.save();
    g.translate(1920, 1720); g.scale(K, K); g.translate(-1000, -975); // reference units from here on
    g.lineJoin = 'round';

    // Draw fn(i) for the right-hand half, then mirrored (and slightly dimmed) for the left half.
    const sides = (fn) => {
      g.save(); g.translate(2000, 0); g.scale(-1, 1); DIM = 0.15; fn(); DIM = 0; g.restore();
      fn();
    };

    // ---- Wings + side blocks (walls) ----
    sides(() => {
      // wing
      const ww = { x: 1306, y: 795, w: 200, h: 180 };
      siding(g, rectPath(ww.x, ww.y, ww.w, ww.h), ww);
      const wr = [[1306, 706], [1448, 706], [1490, 772], [1306, 772]];
      slate(g, poly(wr), bboxOf(wr), r);
      trimRect(g, 1306, 690, 160, 16);
      trimRect(g, 1306, 770, 222, 26);
      trimRect(g, 1306, 958, 200, 17);
      trimRect(g, 1499, 796, 7, 162);                                   // corner boards
      dentils(g, 1306, 796, 222, 5);
      trimRect(g, 1493, 708, 5, 250);                                   // downspout
      trimRect(g, 1490, 700, 11, 8);
      for (const dy of [740, 800, 870, 930]) trimRect(g, 1490, dy, 11, 3);   // its brackets
      // main side block
      const sb = { x: 1102, y: 612, w: 204, h: 363 };
      siding(g, rectPath(sb.x, sb.y, sb.w, sb.h), sb);
      trimRect(g, 1102, 958, 204, 17);
      trimRect(g, 1299, 612, 7, 346);                                   // corner boards
      trimRect(g, 1102, 640, 7, 318);
      const ao = g.createLinearGradient(1102, 0, 1136, 0); ao.addColorStop(0, 'rgba(0,0,24,0.33)'); ao.addColorStop(1, 'rgba(0,0,24,0)');
      g.fillStyle = ao; g.fillRect(1109, 640, 27, 318);                 // shadow where the bay projects
      // stone foundation course
      const fr = HH.rng(313);
      for (let fx = 1102, row = 0; fx < 1506; row++) {
        const fw = 22 + fr() * 26, fh = 9, x0 = fx, x1 = Math.min(1506, fx + fw);
        const sp = poly([[x0 + 1, 975], [x1 - 1, 975], [x1 - 2, 975 + fh - 1], [x0 + 2, 975 + fh]]);
        g.fillStyle = `hsl(228,${7 + fr() * 6}%,${26 + fr() * 12}%)`; g.fill(sp);
        g.strokeStyle = 'rgba(5,6,22,0.85)'; g.lineWidth = 1; g.stroke(sp);
        g.strokeStyle = 'rgba(190,200,240,0.18)'; g.beginPath(); g.moveTo(x0 + 2, 976.2); g.lineTo(x1 - 2, 976.2); g.stroke();
        fx = x1;
      }
    });

    // ---- Centre bay (projects forward: darker edges, shadow under its cornice) ----
    {
      const cb = { x: 898, y: 640, w: 204, h: 342 };
      siding(g, rectPath(cb.x, cb.y, cb.w, cb.h), cb);
      g.save(); g.clip(rectPath(cb.x, cb.y, cb.w, cb.h));
      let sh = g.createLinearGradient(cb.x, 0, cb.x + cb.w, 0);
      sh.addColorStop(0, 'rgba(4,8,30,0.4)'); sh.addColorStop(0.08, 'rgba(4,8,30,0)'); sh.addColorStop(0.92, 'rgba(4,8,30,0)'); sh.addColorStop(1, 'rgba(4,8,30,0.4)');
      g.fillStyle = sh; g.fillRect(cb.x, cb.y, cb.w, cb.h);
      sh = g.createLinearGradient(0, cb.y, 0, cb.y + 70);
      sh.addColorStop(0, 'rgba(0,0,20,0.5)'); sh.addColorStop(1, 'rgba(0,0,20,0)');
      g.fillStyle = sh; g.fillRect(cb.x, cb.y, cb.w, 70);
      g.restore();
      trimRect(g, 898, 962, 204, 20);
      trimRect(g, 898, 640, 7, 322);                                    // corner boards on the projecting bay
      trimRect(g, 1095, 640, 7, 322);
    }

    // ---- Mansard roof, cornices ----
    {
      const mr = [[694, 592], [728, 462], [1272, 462], [1306, 592]];
      slate(g, poly(mr), bboxOf(mr), r);
      trimRect(g, 672, 585, 656, 27);          // lower cornice
      trimRect(g, 866, 606, 268, 34);          // bay cornice (in front)
      trimRect(g, 726, 438, 548, 24);          // top cornice
      trimRect(g, 718, 430, 564, 9);           // lip
      dentils(g, 672, 612, 656, 6);            // dentils under the cornices
      dentils(g, 866, 640, 268, 6);
      dentils(g, 726, 462, 548, 5);
      for (let bx = 690; bx < 1320; bx += 30) { if (bx > 858 && bx < 1140) continue; const br = poly([[bx, 618], [bx + 8, 618], [bx + 4, 625]]); g.fillStyle = TRIM_LO; g.fill(br); thinOutline(g, br); }   // eave brackets
      for (const gx of [694, 1306]) trimRect(g, gx - 3, 592, 6, 20);   // gutter ends
    }

    // ---- Dormers ----
    const dormer = (cx, w, top, bottom, winW, winTop, winH, hoodW) => {
      const roofP = [[cx - w / 2 - 12, bottom + 4], [cx - w / 2 + 2, top - 12], [cx + w / 2 - 2, top - 12], [cx + w / 2 + 12, bottom + 4]];
      slate(g, poly(roofP), bboxOf(roofP), r);
      const sur = { shape: 'arch', x: cx - w / 2, y: top, w, h: bottom - top };
      const sp = S.shapePath(sur);
      siding(g, sp, { x: sur.x, y: sur.y, w: sur.w, h: sur.h });
      g.strokeStyle = TRIM; g.lineWidth = 6; g.stroke(sp);
      trimRect(g, cx - hoodW / 2, top - 30, hoodW, 18);   // hood cornice
      trimRect(g, cx - hoodW / 2 - 6, top - 36, hoodW + 12, 7);
    };
    sides(() => dormer(1188, 86, 486, 588, 52, 508, 70, 106));
    dormer(1000, 112, 446, 600, 64, 470, 120, 182);

    // ---- Window frames (glass, trim, mullions) ----
    for (const w of S.layout.refWindows) windowFrame(g, w);

    // ---- Front door with arched surround ----
    {
      trimRect(g, 896, 788, 208, 30);            // hood band above the door
      trimRect(g, 890, 782, 220, 8);
      const ring = S.shapePath({ shape: 'arch', x: 950, y: 830, w: 100, h: 152 });
      g.strokeStyle = TRIM_HI; g.lineWidth = 9; g.stroke(ring); thinOutline(g, ring);
      const door = { shape: 'arch', x: 962, y: 842, w: 76, h: 140 };
      const dp = S.shapePath(door);
      g.fillStyle = '#05060f'; g.fill(dp);            // dark opening; the door leaf itself is animated (actors.js Door)
      g.strokeStyle = TRIM_HI; g.lineWidth = 6; g.stroke(dp); thinOutline(g, dp);
      trimRect(g, 938, 834, 10, 148); trimRect(g, 1052, 834, 10, 148);                              // pilasters
      trimRect(g, 934, 826, 18, 7); trimRect(g, 1048, 826, 18, 7);                                   // their capitals
      const key = poly([[991, 822], [1009, 822], [1013, 841], [987, 841]]); g.fillStyle = TRIM_HI; g.fill(key); thinOutline(g, key);   // keystone
      for (const rx of [968, 1032]) { g.fillStyle = TRIM_LO; g.beginPath(); g.arc(rx, 838, 2.6, 0, TAU); g.fill(); }
    }

    // ---- Steps ----
    for (let i = 0; i < 4; i++) {
      const half = 50 + i * 4.5, y = 982 + i * 21;
      const st = rectPath(1000 - half, y, half * 2, 21);
      const gr = g.createLinearGradient(0, y, 0, y + 21); gr.addColorStop(0, '#8b91ae'); gr.addColorStop(1, '#4a506f');
      g.fillStyle = gr; g.fill(st); thinOutline(g, st);
    }

    // ---- Porch railing with slanted end posts ----
    sides(() => {
      const rail = (y, h) => trimRect(g, 1106, y, 326, h);
      rail(982, 6); rail(1012, 5);
      g.fillStyle = '#8f97b8';
      for (let x = 1112; x < 1424; x += 9.5) {
        const bp = poly([[x + 0.8, 988], [x + 2.2, 988], [x + 2.4, 992], [x + 3.6, 995], [x + 3.6, 1000], [x + 2.6, 1003], [x + 2.6, 1008], [x + 3.2, 1012], [x - 0.2, 1012], [x + 0.4, 1008], [x + 0.4, 1003], [x - 0.6, 1000], [x - 0.6, 995], [x + 0.6, 992]]);
        g.fill(bp);
      }
      g.fillStyle = '#5f6890';
      g.beginPath(); g.moveTo(1422, 966); g.lineTo(1438, 958); g.lineTo(1438, 1026); g.lineTo(1422, 1026); g.closePath(); g.fill(); thinOutline(g, new Path2D('M1422 966 L1438 958 L1438 1026 L1422 1026 Z'));
      trimRect(g, 1100, 972, 10, 54);
    });

    g.restore();
  };

  // =====================================================================================
  //  FOREGROUND: fence, gravestones, dead trees, rocks, vignette
  // =====================================================================================
  function drawFence(g, x0, x1, baseY, seed) {
    const r = HH.rng(seed);
    g.lineJoin = 'round';
    for (const ry of [baseY - 95, baseY - 45]) { const rail = rectPath(x0, ry, x1 - x0, 12); g.fillStyle = '#7d8fae'; g.fill(rail); outline(g, rail, 3); }
    for (let x = x0; x < x1; x += 40) {
      if (r() < 0.13) continue; // missing picket
      const tilt = (r() - 0.5) * 0.22, h = 120 + r() * 26;
      g.save(); g.translate(x, baseY); g.rotate(tilt);
      const p = poly([[-13, 0], [-13, -h + 16], [0, -h], [13, -h + 16], [13, 0]]);
      const gr = g.createLinearGradient(-13, 0, 13, 0); gr.addColorStop(0, '#8a9cbb'); gr.addColorStop(1, '#c9d6ea');
      g.fillStyle = gr; g.fill(p); outline(g, p, 4); g.restore();
    }
  }

  function drawTombstone(g, x, y, w, h, tilt, kind) {
    g.save(); g.translate(x, y); g.rotate(tilt);
    const p = new Path2D(); p.moveTo(-w / 2, 0); p.lineTo(-w / 2, -h + w / 2); p.arc(0, -h + w / 2, w / 2, Math.PI, 0); p.lineTo(w / 2, 0); p.closePath();
    const gr = g.createLinearGradient(-w / 2, 0, w / 2, 0); gr.addColorStop(0, '#5b6788'); gr.addColorStop(1, '#a1afcc');
    g.fillStyle = gr; g.fill(p); outline(g, p, 5);
    g.strokeStyle = 'rgba(10,18,50,0.55)'; g.lineWidth = 5; g.lineCap = 'round';
    if (kind === 0) { g.beginPath(); g.moveTo(0, -h + 26); g.lineTo(0, -h + 76); g.moveTo(-16, -h + 44); g.lineTo(16, -h + 44); g.stroke(); }
    else { for (let i = 0; i < 3; i++) { g.beginPath(); g.moveTo(-w * 0.28, -h + 34 + i * 20); g.lineTo(w * (i === 2 ? 0.1 : 0.28), -h + 34 + i * 20); g.stroke(); } }
    g.restore();
  }

  // ---- procedural bark: a tileable, relief-lit texture (elongated furrows, plates, cross cracks, grain) ----
  let BARK = null;
  function barkTexture() {
    if (BARK) return BARK;
    const W = 512, H = 1024, rr = HH.rng(4141);
    const perm = (n) => { const a = new Float32Array(n * n); for (let i = 0; i < a.length; i++) a[i] = rr(); return a; };
    const tabs = []; for (let i = 0; i < 12; i++) tabs.push(perm(256));
    // periodic value noise: cu x cv lattice cells that wrap, so the texture tiles in both directions
    const vn = (t, u, v, cu, cv) => {
      const x = u * cu, y = v * cv, ix = Math.floor(x), iy = Math.floor(y), fx = x - ix, fy = y - iy, ux = fx * fx * (3 - 2 * fx), uy = fy * fy * (3 - 2 * fy);
      const T = tabs[t], g = (i, j) => T[(((j % cv) + cv) % cv) * 256 + (((i % cu) + cu) % cu)];
      const a = g(ix, iy), b = g(ix + 1, iy), c = g(ix, iy + 1), d = g(ix + 1, iy + 1);
      return a + (b - a) * ux + (c - a) * uy + (a - b - c + d) * ux * uy;
    };
    const fbm = (t, u, v, cu, cv, oct) => { let s = 0, amp = 0.5, tot = 0; for (let o = 0; o < oct; o++) { s += amp * vn(t + o, u, v, cu << o, cv << o); tot += amp; amp *= 0.5; } return s / tot; };
    const hgt = new Float32Array(W * H), grain = new Float32Array(W * H);
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      const u = x / W, v = y / H;
      const warp = (fbm(0, u, v, 3, 3, 3) - 0.5) * 0.09;                                     // furrows wander
      const nA = fbm(1, (u + warp) % 1, v, 9, 4, 4), rid = 1 - Math.abs(2 * nA - 1);
      const furrow = Math.pow(rid, 6.5);                                                     // thin deep furrows between plates
      const nB = fbm(5, u, v, 22, 30, 3), crack = Math.pow(1 - Math.abs(2 * nB - 1), 18) * 0.35;   // short cross cracks
      const plate = fbm(7, u, v, 30, 20, 4);                                                 // plate surface undulation
      hgt[y * W + x] = Math.max(0, 1 - furrow * 1.15 - crack) * (0.82 + 0.18 * plate);
      grain[y * W + x] = fbm(9, u, v, 90, 60, 2);
    }
    const c = HH.makeCanvas(W, H), cx = c.getContext('2d'), im = cx.createImageData(W, H);
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      const i = y * W + x, h = hgt[i];
      const hl = hgt[((y + H - 2) % H) * W + ((x + W - 2) % W)], hr = hgt[((y + 2) % H) * W + ((x + 2) % W)];
      const emboss = (hl - hr) * 1.6;                                                        // relief lit from the upper left
      const gr = grain[i], k = 0.2 + 1.1 * h + emboss * 0.75 + (gr - 0.5) * 0.3;
      const j = i * 4;
      im.data[j] = Math.max(0, Math.min(255, 82 * k + 3)); im.data[j + 1] = Math.max(0, Math.min(255, 58 * k + 2)); im.data[j + 2] = Math.max(0, Math.min(255, 40 * k + 1)); im.data[j + 3] = 255;
    }
    cx.putImageData(im, 0, 0);
    return (BARK = c);
  }

  function makeTree(g, seed, o) {
    const r = HH.rng(seed), segs = [];
    function grow(px, py, ang, len, w, depth) {
      if (depth > o.maxDepth || w < 1.15) return;
      const n = Math.max(3, Math.round(len / 34)), step = len / n, uOff = (r() - 0.5) * 300;
      let cx = px, cy = py, a = ang, ww = w, arc = r() * 900;
      for (let i = 0; i < n; i++) {
        a += (r() - 0.5) * o.gnarl * (depth === 0 ? 0.5 : 1) * 0.42;
        if (depth >= 2 && Math.sin(a) > 0.3) a = Math.cos(a) >= 0 ? -0.2 : -Math.PI + 0.2; // dead limbs don't point at the ground
        const nx = cx + Math.cos(a) * step, ny = cy + Math.sin(a) * step, nw = ww * (1 - 0.30 / n);
        segs.push({ x0: cx, y0: cy, x1: nx, y1: ny, w0: ww, w1: nw, d: depth, a, u: uOff, arc0: arc });
        cx = nx; cy = ny; ww = nw; arc += step;
        if (depth <= o.sideDepth && i > 0 && i < n - 1 && r() < o.sideChance * 0.6) {
          const side = r() < 0.5 ? -1 : 1;
          grow(cx, cy, a + side * (0.7 + r() * 0.7), len * (0.42 + r() * 0.2), ww * 0.6, depth + 1);
        }
      }
      const nb = depth === 0 ? 2 : (r() < 0.35 ? 3 : 2);
      for (let k = 0; k < nb; k++) {
        const spread = (k - (nb - 1) / 2) * (0.7 + r() * 0.5) + (r() - 0.5) * 0.3;
        grow(cx, cy, a + spread, len * (o.shrink + r() * 0.15), ww * (0.6 + r() * 0.1), depth + 1);
      }
    }
    grow(o.x, o.y, -Math.PI / 2 + o.lean, o.len, o.w, 0);

    // fine twigs: every thin branch sprouts little forked twigs, so the crown ends in a lace of fine lines
    const baseCount = segs.length;
    for (let i = 0; i < baseCount; i++) {
      const sg = segs[i];
      if (sg.d < 3 || sg.w0 > 9 || r() > 0.3) continue;
      const nt = 1 + (r() < 0.35 ? 1 : 0);
      for (let k = 0; k < nt; k++) {
        let a = sg.a + (r() < 0.5 ? -1 : 1) * (0.45 + r() * 0.7), cx = sg.x1, cy = sg.y1, w = Math.max(0.7, sg.w1 * 0.55);
        if (Math.sin(a) > 0.35) a = -a * 0.6;
        const cnt = 2 + ((r() * 3) | 0);
        for (let j = 0; j < cnt; j++) {
          a += (r() - 0.5) * 0.7; const L = 12 + r() * 20, nx = cx + Math.cos(a) * L, ny = cy + Math.sin(a) * L;
          segs.push({ x0: cx, y0: cy, x1: nx, y1: ny, w0: w, w1: w * 0.82, d: sg.d + 2, a, twig: true });
          if (j === 1 && r() < 0.5) {                                                   // a fork
            const fa = a + (r() < 0.5 ? -1 : 1) * (0.6 + r() * 0.5), fx = nx + Math.cos(fa) * (10 + r() * 14), fy = ny + Math.sin(fa) * (10 + r() * 14);
            segs.push({ x0: nx, y0: ny, x1: fx, y1: fy, w0: w * 0.7, w1: w * 0.5, d: sg.d + 3, a: fa, twig: true });
          }
          cx = nx; cy = ny; w *= 0.82;
        }
      }
    }

    if (o.perch) { // choose a fat, near-horizontal limb around y~1150 for the owl
      let best = null, bd = 1e9;
      for (const s of segs) {
        if (s.d < 1 || s.d > 3 || Math.abs(Math.cos(s.a)) < 0.7 || s.w0 < 12) continue;
        const my = (s.y0 + s.y1) / 2, dd = Math.abs(my - 1150);
        if (dd < bd) { bd = dd; best = s; }
      }
      if (best) S.layout.perch = { x: (best.x0 + best.x1) / 2, y: (best.y0 + best.y1) / 2 - (best.w0 + best.w1) / 4, w: best.w0 };
    }

    // roots: tapered, textured, spreading from the trunk foot
    const roots = [];
    for (let i = 0; i < 7; i++) roots.push({ dir: i < 4 ? -1 : 1, len: 90 + r() * 190, dy: r() * 30, k: i % 3, u: (r() - 0.5) * 300 });
    const rootPt = (rt, u) => [o.x + rt.dir * (o.w * 0.15 + rt.len * u), o.y - 14 + Math.pow(u, 0.7) * (26 + rt.dy)];
    const LX = -0.55, LY = -0.83;                                                      // direction the moonlight comes from
    const bark = g.createPattern(barkTexture(), 'repeat');

    /** A tapered piece of limb filled with bark, shaded round like a cylinder. (ux,uy) = its start point, arc = distance along the branch. */
    const limb = (x0, y0, x1, y1, w0, w1, uOff, arc0) => {
      const dx = x1 - x0, dy = y1 - y0, L = Math.hypot(dx, dy) || 1, ex = dx / L, ey = dy / L, nx = -ey, ny = ex, wm = (w0 + w1) / 2;
      const k = Math.max(0.32, Math.min(1.5, 0.42 + wm / 105)), tx = 256 + uOff;
      bark.setTransform(new DOMMatrix([nx * k, ny * k, ex * k, ey * k, x0 - nx * k * tx - ex * k * arc0, y0 - ny * k * tx - ey * k * arc0]));
      g.fillStyle = bark;
      g.beginPath();
      g.moveTo(x0 + nx * w0 / 2, y0 + ny * w0 / 2); g.lineTo(x1 + nx * w1 / 2, y1 + ny * w1 / 2);
      g.arc(x1, y1, w1 / 2, Math.atan2(ny, nx), Math.atan2(ny, nx) + Math.PI, false);
      g.lineTo(x0 - nx * w0 / 2, y0 - ny * w0 / 2); g.closePath(); g.fill();
      g.beginPath(); g.arc(x0, y0, w0 / 2, 0, TAU); g.fill();                              // round joint
      if (wm >= 6) {                                                                        // cylinder shading with round-capped strokes, so it stays continuous through bends
        const side = nx * LX + ny * LY >= 0 ? 1 : -1, hw0 = w0 / 2, hw1 = w1 / 2;
        g.lineCap = 'round';
        g.strokeStyle = 'rgba(8,4,0,0.30)'; g.lineWidth = wm * 0.42;                        // shaded far half
        g.beginPath(); g.moveTo(x0 - nx * side * hw0 * 0.55, y0 - ny * side * hw0 * 0.55); g.lineTo(x1 - nx * side * hw1 * 0.55, y1 - ny * side * hw1 * 0.55); g.stroke();
        g.strokeStyle = 'rgba(200,170,130,0.30)'; g.lineWidth = Math.max(1.6, wm * 0.09);  // lit edge
        g.beginPath(); g.moveTo(x0 + nx * side * (hw0 - 1.4), y0 + ny * side * (hw0 - 1.4)); g.lineTo(x1 + nx * side * (hw1 - 1.4), y1 + ny * side * (hw1 - 1.4)); g.stroke();
        g.strokeStyle = 'rgba(6,3,0,0.55)'; g.lineWidth = Math.max(1.6, wm * 0.08);         // dark rim on the shadow edge
        g.beginPath(); g.moveTo(x0 - nx * side * (hw0 - 1.2), y0 - ny * side * (hw0 - 1.2)); g.lineTo(x1 - nx * side * (hw1 - 1.2), y1 - ny * side * (hw1 - 1.2)); g.stroke();
      }
    };

    segs.sort((a, b) => a.d - b.d);
    // moonlit halo behind everything
    g.strokeStyle = o.rim; g.lineCap = 'round';
    for (const s of segs) { g.lineWidth = (s.w0 + s.w1) / 2 + (s.twig ? 1.0 : 2.4); g.beginPath(); g.moveTo(s.x0 + o.rimDx * 0.6, s.y0 - 1.5); g.lineTo(s.x1 + o.rimDx * 0.6, s.y1 - 1.5); g.stroke(); }
    // thin branches: dark wood; thick ones: textured bark
    g.strokeStyle = '#1d130c';
    for (const s of segs) { if (!s.twig && (s.w0 + s.w1) / 2 >= 5) continue; g.lineWidth = (s.w0 + s.w1) / 2; g.beginPath(); g.moveTo(s.x0, s.y0); g.lineTo(s.x1, s.y1); g.stroke(); }
    for (const rt of roots) {
      for (let t = 0; t < 10; t++) {
        const a = t / 10, b = (t + 1) / 10, p0 = rootPt(rt, a), p1 = rootPt(rt, b);
        limb(p0[0], p0[1], p1[0], p1[1], Math.max(5, o.w * 0.44 * (1 - a) * (1 - rt.k * 0.22)), Math.max(4, o.w * 0.44 * (1 - b) * (1 - rt.k * 0.22)), rt.u, t * rt.len / 10);
      }
    }
    for (const s of segs) { if (s.twig || (s.w0 + s.w1) / 2 < 5) continue; limb(s.x0, s.y0, s.x1, s.y1, s.w0, s.w1, s.u, s.arc0); }
    // root flare: a wide textured base where the trunk meets the ground
    bark.setTransform(new DOMMatrix([0.9, 0, 0, 0.9, o.x - 230, o.y - 500]));
    g.fillStyle = bark; g.beginPath(); g.ellipse(o.x, o.y - 16, o.w * 0.62, o.w * 0.34, 0, 0, TAU); g.fill();
    const gd = g.createRadialGradient(o.x, o.y - 16, 4, o.x, o.y - 16, o.w * 0.66); gd.addColorStop(0, 'rgba(6,3,0,0.1)'); gd.addColorStop(1, 'rgba(6,3,0,0.6)');
    g.fillStyle = gd; g.beginPath(); g.ellipse(o.x, o.y - 16, o.w * 0.62, o.w * 0.34, 0, 0, TAU); g.fill();

    // weathering on the trunk and big limbs: moss on the shaded side, pale lichen, dark knots
    for (const sg of segs) {
      if (sg.twig || sg.w0 < 16) continue;
      const nx = -Math.sin(sg.a), ny = Math.cos(sg.a), side = nx * LX + ny * LY >= 0 ? -1 : 1;
      for (let k = 0; k < 2; k++) {
        if (r() > 0.3) continue;
        const t = r(), px = sg.x0 + (sg.x1 - sg.x0) * t + nx * side * sg.w0 * (0.15 + r() * 0.2), py = sg.y0 + (sg.y1 - sg.y0) * t + ny * side * sg.w0 * (0.15 + r() * 0.2), ms = sg.w0 * (0.05 + r() * 0.08);
        g.fillStyle = r() < 0.65 ? 'rgba(36,52,30,0.38)' : 'rgba(150,158,140,0.16)';
        g.beginPath(); g.ellipse(px, py, ms * 0.8, ms * 1.7, sg.a + Math.PI / 2 + (r() - 0.5) * 0.4, 0, TAU); g.fill();
      }
      if (sg.d === 0 && r() < 0.12) {
        const kx = (sg.x0 + sg.x1) / 2 + (r() - 0.5) * sg.w0 * 0.5, ky = (sg.y0 + sg.y1) / 2, kr = sg.w0 * (0.03 + r() * 0.03);
        g.fillStyle = 'rgba(0,0,4,0.75)'; g.beginPath(); g.ellipse(kx, ky, kr, kr * 1.6, sg.a + Math.PI / 2, 0, TAU); g.fill();
        g.strokeStyle = 'rgba(190,160,120,0.35)'; g.lineWidth = 1.5; g.beginPath(); g.ellipse(kx, ky, kr * 1.25, kr * 1.85, sg.a + Math.PI / 2, 0.3, Math.PI * 1.1); g.stroke();
      }
    }
  }

  S.drawForeground = function (g, world) {
    const r = HH.rng(2024);
    // gravestones + fence sit behind the trees

    // dead trees, one either side of the house
    S.layout.perch = null;
    makeTree(g, 31, { x: 220, y: 1850, lean: -0.03, len: 560, w: 150, maxDepth: 7, gnarl: 0.55, shrink: 0.5, sideDepth: 1, sideChance: 0.5, rim: '#3b2d22', rimDx: 4 });
    makeTree(g, 58, { x: 3400, y: 1836, lean: -0.07, len: 420, w: 112, maxDepth: 7, gnarl: 0.55, shrink: 0.5, sideDepth: 1, sideChance: 0.5, rim: '#3b2d22', rimDx: -4, perch: true });

    // boulders and stones, back to front, with leaves drifted against their bases
    const rocks = [];
    for (let i = 0; i < 46; i++) {
      const cy = 1850 + Math.pow(r(), 1.25) * 330, cx = world.x0 + r() * (world.x1 - world.x0);
      if (cy > 1835 && cx > 1250 && cx < 2560) continue;           // keep the path clear
      const sz = 46 + (cy - 1830) * 0.5 * (0.4 + r() * 1.0);
      rocks.push({ cx, cy, sz });
    }
    for (let i = 0; i < 90; i++) {                                 // small stones
      const cy = 1860 + Math.pow(r(), 1.1) * 330, cx = world.x0 + r() * (world.x1 - world.x0);
      if (cy > 1835 && cx > 1250 && cx < 2560) continue;
      rocks.push({ cx, cy, sz: 9 + (cy - 1830) * 0.05 * (0.4 + r()) });
    }
    rocks.sort((a, b) => a.cy - b.cy);
    for (const k of rocks) {
      drawRock(g, k.cx, k.cy, k.sz, r);
      const nl = Math.round(k.sz / 5);
      for (let i = 0; i < nl; i++) {                               // leaves caught at the foot of the rock
        const a2 = r() * Math.PI, ls = (9 + (k.cy - 1830) * 0.05) * (0.7 + r() * 0.8), col = AUTUMN[(r() * AUTUMN.length) | 0];
        leaf(g, k.cx + Math.cos(a2) * k.sz * (1.05 + r() * 0.5), k.cy + k.sz * 0.28 + Math.sin(a2) * k.sz * 0.16 + r() * 4, ls, r() * TAU, r() < 0.5 ? 0 : (r() < 0.5 ? 1 : 2), [col[0], col[1], col[2] * 0.95], 0.55, r);
      }
    }
    for (let i = 0; i < 260; i++) {                                // big leaves right in front of the viewer
      const y = 2010 + Math.pow(r(), 0.9) * 170, x = world.x0 + r() * (world.x1 - world.x0), col = AUTUMN[(r() * AUTUMN.length) | 0];
      leaf(g, x, y, 34 + (y - 2000) * 0.32 * (0.6 + r()), r() * TAU, r() < 0.45 ? 0 : (r() < 0.5 ? 1 : 2), [col[0], col[1], col[2] * 1.05], 0.6, r);
    }
    for (let i = 0; i < 60; i++) grassTuft(g, world.x0 + r() * (world.x1 - world.x0), 2040 + r() * 130, 50 + r() * 50, r, 1);

    // vignette
    const cx = (world.x0 + world.x1) / 2, cy = (world.y0 + world.y1) / 2, rad = Math.hypot(world.x1 - world.x0, world.y1 - world.y0) / 2;
    const vg = g.createRadialGradient(cx, cy, rad * 0.5, cx, cy, rad);
    vg.addColorStop(0, 'rgba(0,0,10,0)'); vg.addColorStop(1, 'rgba(0,0,6,0.5)');
    g.fillStyle = vg; g.fillRect(world.x0, world.y0, world.x1 - world.x0, world.y1 - world.y0);
  };
})();
