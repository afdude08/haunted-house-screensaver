// assets.js - procedurally generated sprites. No image files needed: the moon, glows,
// fog and clouds are all painted into offscreen canvases once and then re-used.
(function () {
  'use strict';
  const HH = window.HH;
  const { TAU } = HH;
  const A = (HH.assets = {});

  // ---- shared noise helpers for the pixel-rendered sprites (moon, clouds) ----
  const nh = (x, y, sd) => { let h = Math.imul(x | 0, 374761393) ^ Math.imul(y | 0, 668265263) ^ Math.imul(sd | 0, 2147483647); h = Math.imul(h ^ (h >>> 13), 1274126177); return ((h ^ (h >>> 16)) >>> 0) / 4294967296; };
  const nz = (x, y, sd) => {
    const ix = Math.floor(x), iy = Math.floor(y), fx = x - ix, fy = y - iy, ux = fx * fx * (3 - 2 * fx), uy = fy * fy * (3 - 2 * fy);
    const a = nh(ix, iy, sd), b = nh(ix + 1, iy, sd), c = nh(ix, iy + 1, sd), d = nh(ix + 1, iy + 1, sd);
    return a + (b - a) * ux + (c - a) * uy + (a - b - c + d) * ux * uy;
  };
  const fb = (x, y, sd, oct) => { let t = 0, amp = 0.5, f = 1, n = 0; for (let o = 0; o < oct; o++) { t += amp * nz(x * f, y * f, sd + o * 17); n += amp; f *= 2.03; amp *= 0.5; } return t / n; };
  const sstep = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };

  /** The full moon, rendered pixel by pixel: dark basalt seas with ragged shores, thousands of craters of every size (bowl, raised rim,
   *  shadowed wall), bright ray systems, regolith grain and a gentle limb darkening. Slow (~2 s), so tools/bake.ps1 stores the result. */
  A.moonRender = function (d) {
    const R = d / 2, seed = 1337, rr = HH.rng(seed);
    const hgt = new Float32Array(d * d);
    // --- craters: power-law sizes, bowl + raised rim + gently terraced wall
    const NC = 5200;
    for (let i = 0; i < NC; i++) {
      const a = rr() * TAU, k = Math.sqrt(rr()) * 0.965, cx = R + Math.cos(a) * k * R, cy = R + Math.sin(a) * k * R;
      const rad = R * (0.0024 + 0.034 * Math.pow(rr(), 6)), depth = rad * (0.08 + rr() * 0.08), rim = rad * (0.03 + rr() * 0.03);
      const x0 = Math.max(0, Math.floor(cx - rad * 1.6)), x1 = Math.min(d - 1, Math.ceil(cx + rad * 1.6)), y0 = Math.max(0, Math.floor(cy - rad * 1.6)), y1 = Math.min(d - 1, Math.ceil(cy + rad * 1.6));
      for (let y = y0; y <= y1; y++) for (let x = x0; x <= x1; x++) {
        const q = Math.hypot(x - cx, y - cy) / rad;
        let h = 0;
        if (q < 1) h = -depth * (1 - q * q) * (0.85 + 0.15 * Math.cos(q * 9));
        h += rim * Math.exp(-Math.pow((q - 1.02) / 0.16, 2));                                   // raised rim
        if (q > 1.1) h += rim * 0.25 * Math.exp(-(q - 1.1) * 3);                                 // ejecta blanket
        hgt[y * d + x] += h;
      }
    }
    const cv = HH.makeCanvas(d, d), cg = cv.getContext('2d'), im = cg.createImageData(d, d);
    const maria = [[-.15, -.4, .34, .26], [.28, -.3, .2, .2], [.42, 0, .22, .18], [.78, -.22, .1, .09], [.62, .28, .15, .13], [-.2, .38, .22, .18], [-.62, -.05, .36, .3], [.1, -.05, .14, .12]];
    const tx = -0.12, ty = 0.62;                                                            // Tycho, the source of the big ray system
    const Lx = -0.28, Ly = -0.32, Lz = 0.9;                                                 // a full moon is lit nearly head-on
    for (let y = 1; y < d - 1; y++) for (let x = 1; x < d - 1; x++) {
      const u = (x - R) / R, v = (y - R) / R, rho = Math.hypot(u, v);
      if (rho > 1.004) continue;
      const i = y * d + x, edge = Math.min(1, (1.004 - rho) * R * 0.7);
      // seas (maria): elliptical regions with ragged, noisy shores
      let mm = 0;
      const warp = (fb(x * 0.007 + 9, y * 0.007, seed + 6, 4) - 0.5) * 0.5, warp2 = (fb(x * 0.02, y * 0.02 + 5, seed + 7, 4) - 0.5) * 0.28;
      for (const [mx, my, rx, ry] of maria) {
        const e = Math.hypot((u - mx + warp * 0.3) / rx, (v - my + warp2 * 0.3) / ry);
        mm = Math.max(mm, sstep(1.18, 0.55, e + warp + warp2 * 0.6));
      }
      const hi = fb(x * 0.006, y * 0.006, seed + 2, 5), mid = fb(x * 0.03, y * 0.03, seed + 3, 4), grain = fb(x * 0.35, y * 0.35, seed + 4, 2);
      let alb = 0.86 + (hi - 0.5) * 0.2 + (mid - 0.5) * 0.2 + (grain - 0.5) * 0.18 + (fb(x * 0.09, y * 0.09, seed + 12, 3) - 0.5) * 0.16;
      alb *= 1 - 0.36 * mm * (0.8 + 0.5 * mid);                                              // dark seas
      // bright rays radiating from Tycho
      const ang = Math.atan2(v - ty, u - tx), dist = Math.hypot(u - tx, v - ty);
      const ray = Math.pow(Math.max(0, nz(ang * 9 + 50, dist * 3, seed + 5) - 0.42) * 1.9, 1.7) * Math.exp(-dist * 1.15);
      alb += ray * 0.22 + Math.exp(-dist * 38) * 0.18;
      // relief lighting from the height-field
      const dx = (hgt[i + 1] - hgt[i - 1]) * 0.7, dy = (hgt[i + d] - hgt[i - d]) * 0.7, nl = Math.hypot(dx, dy, 1);
      const lam = Math.max(0, (-dx * Lx - dy * Ly + Lz) / nl);
      const shade = 0.78 + 0.3 * lam;
      const limb = 1 - 0.42 * Math.pow(rho, 3.2);
      let c = alb * shade * limb;
      const o = i * 4;
      im.data[o] = Math.min(255, 250 * c * 1.0); im.data[o + 1] = Math.min(255, 247 * c * 1.0); im.data[o + 2] = Math.min(255, 238 * c * 1.04 + 5);
      im.data[o + 3] = edge * 255;
    }
    cg.putImageData(im, 0, 0);
    return cv;
  };

  /** Puffy night cumulus: a flat-bottomed heap of overlapping domes with small bumps on top, eroded by noise, lit from the upper left by the moon.
   *  kind: 'big' (towering), 'mid', 'wisp' (low, streaky). Returns a canvas (900x400, premultiplied-free RGBA). */
  A.cloudRender = function (seed, kind) {
    const W = 900, H = 400, r = HH.rng(seed), big = kind === 'big', wisp = kind === 'wisp';
    const base = H * (wisp ? 0.62 : 0.8), blobs = [];
    const n = big ? 22 : wisp ? 12 : 14, hs = big ? 1.0 : wisp ? 0.42 : 0.7;
    for (let i = 0; i < n; i++) {
      const t = (i + r() * 0.8) / n, env = Math.pow(Math.sin(Math.PI * Math.min(0.999, Math.max(0.001, t))), 0.75);
      const rad = H * hs * (0.09 + 0.2 * env * (0.65 + 0.35 * r())) * (wisp ? 1.5 : 1);
      blobs.push({ x: W * (0.09 + 0.82 * t) + (r() - 0.5) * 24, y: base - rad * (0.5 + r() * 0.8) - env * H * 0.12 * hs * r(), r: rad });
    }
    const top = [];                                                                          // smaller cauliflower bumps on the crowns
    for (const b of blobs) if (!wisp || r() < 0.4) for (let k = 0; k < (big ? 3 : 2); k++) { const a = -Math.PI / 2 + (r() - 0.5) * 2.2; top.push({ x: b.x + Math.cos(a) * b.r * 0.78, y: b.y + Math.sin(a) * b.r * 0.78, r: b.r * (0.3 + r() * 0.28) }); }
    const all = blobs.concat(top), D = new Float32Array(W * H);
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      let dsum = 0;
      for (const b of all) {
        const dx = x - b.x, dy = (y - b.y) * (wisp ? 1.9 : 1), q2 = (dx * dx + dy * dy) / (b.r * b.r);
        if (q2 < 1) { const w = 1 - q2; dsum += w * w; }
      }
      const nzv = fb(x * 0.011, y * 0.015, seed + 3, 5) - 0.5, fine = fb(x * 0.045, y * 0.05, seed + 8, 3) - 0.5;
      D[y * W + x] = (dsum * 1.25 + nzv * 0.4 + fine * 0.16) * (1 - sstep(base - 5, base + 18, y));
    }
    for (let pass = 0; pass < 2; pass++) {                                                  // soften the density a little so the lighting is smooth
      const T = new Float32Array(D);
      for (let y = 1; y < H - 1; y++) for (let x = 1; x < W - 1; x++) { const i = y * W + x; D[i] = (T[i] * 4 + T[i - 1] + T[i + 1] + T[i - W] + T[i + W]) / 8; }
    }
    const cv = HH.makeCanvas(W, H), cg = cv.getContext('2d'), im = cg.createImageData(W, H);
    const Lx = -0.62, Ly = -0.78;
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      const i = y * W + x, dn = D[i], al = wisp ? sstep(0.2, 0.7, dn) * 0.62 : sstep(0.07, 0.42, dn);
      if (al <= 0.004) continue;
      const sx = Math.min(W - 1, Math.max(0, Math.round(x + Lx * 24))), sy = Math.min(H - 1, Math.max(0, Math.round(y + Ly * 24)));
      const toLight = D[sy * W + sx], lit = Math.min(1, Math.max(0, 0.5 + (dn - toLight) * 1.15));      // rims facing the moon catch its light
      const under = sstep(base - H * 0.36, base + 6, y), body = Math.min(1, dn * 0.9);                  // the underside and the dense core stay dark
      const t = Math.min(1, Math.max(0, 0.28 + 0.52 * lit - 0.38 * under - 0.12 * body));
      const o = i * 4;
      im.data[o] = 12 + 138 * t; im.data[o + 1] = 16 + 150 * t; im.data[o + 2] = 34 + 160 * t; im.data[o + 3] = al * 255;
    }
    cg.putImageData(im, 0, 0);
    return cv;
  };

  /** Moon sprite: the pre-baked image when available (HH.bakedImgs.moon), otherwise rendered now. */
  A.moon = function (d) {
    const B = HH.bakedImgs;
    if (B && B.moon && B.moon.naturalWidth) { const c = HH.makeCanvas(d, d), g = c.getContext('2d'); g.imageSmoothingQuality = 'high'; g.drawImage(B.moon, 0, 0, d, d); return c; }
    return A.moonRender(d);
  };
  A.MOON_BAKE = 1400;

  /** Cloud sprite number `index` of the standard set (see actors.js Clouds); {base, glow, w, h}. `glow` = the same cloud brightened for lightning flashes. */
  A.CLOUD_SET = ['big', 'mid', 'big', 'mid', 'big', 'mid'];
  A.cloud = function (index) {
    const kind = A.CLOUD_SET[index % A.CLOUD_SET.length], B = HH.bakedImgs;
    let base;
    if (B && B.clouds && B.clouds.naturalWidth) { base = HH.makeCanvas(900, 400); base.getContext('2d').drawImage(B.clouds, 0, (index % A.CLOUD_SET.length) * 400, 900, 400, 0, 0, 900, 400); }
    else base = A.cloudRender(11 + (index % A.CLOUD_SET.length) * 11, kind);
    const glow = HH.makeCanvas(900, 400), gg = glow.getContext('2d');
    gg.filter = 'brightness(3.2) saturate(0.7)'; gg.drawImage(base, 0, 0); gg.filter = 'none';
    return { base, glow, w: 900, h: 400, kind };
  };

  /** Soft round glow. rgb = [r,g,b]; a = peak alpha. */
  A.glow = function (size, rgb, a) {
    const c = HH.makeCanvas(size, size), g = c.getContext('2d'), h = size / 2;
    const gr = g.createRadialGradient(h, h, 0, h, h, h);
    const col = (k) => `rgba(${rgb[0]},${rgb[1]},${rgb[2]},${(a * k).toFixed(4)})`;
    gr.addColorStop(0, col(1)); gr.addColorStop(0.2, col(0.6)); gr.addColorStop(0.5, col(0.2));
    gr.addColorStop(0.8, col(0.04)); gr.addColorStop(1, col(0));
    g.fillStyle = gr; g.fillRect(0, 0, size, size);
    return c;
  };

  /** Wide, soft ground fog bank (many overlapping feathered blobs). */
  A.fog = function (seed) {
    const r = HH.rng(seed), w = 1400, h = 320;
    const c = HH.makeCanvas(w, h), g = c.getContext('2d');
    for (let i = 0; i < 26; i++) {
      const px = 200 + r() * (w - 400), py = h * (0.35 + r() * 0.35);
      const rx = 130 + r() * 200, ry = 40 + r() * 70;
      g.save(); g.translate(px, py); g.scale(1, ry / rx);
      const gr = g.createRadialGradient(0, 0, 0, 0, 0, rx);
      gr.addColorStop(0, 'rgba(176,196,232,0.22)'); gr.addColorStop(0.6, 'rgba(150,172,214,0.08)'); gr.addColorStop(1, 'rgba(150,172,214,0)');
      g.fillStyle = gr; g.fillRect(-rx, -rx, rx * 2, rx * 2); g.restore();
    }
    return c;
  };

})();
